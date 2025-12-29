function [i_c, deltaic] = FiniteGoalDynamics_Fun(Z,N,M,M1,M2,c,b,r,w,ro,beta)
% 计算有限群体选择梯度
i_c=0:1:Z;F=1/(1-w);mu=1/Z;
deltaic=[];
for i=1:length(i_c)
  Pd=0;  
  Pc=0;
    for Nc=0:N-1        
       if Nc>i_c(i)-1
            E1=0;
       else
            E1=nchoosek(i_c(i)-1, Nc);
       end
       
       if (N-Nc-1)>(Z-i_c(i))
            E2=0;
       else
            E2=nchoosek(Z-i_c(i), N-Nc-1);
       end
       
       if Nc>i_c(i)
            E3=0;
       else
            E3=nchoosek(i_c(i), Nc);
       end
       
       if (N-Nc-1)>(Z-i_c(i)-1)
            E4=0;
       else
            E4=nchoosek(Z-i_c(i)-1, N-Nc-1);
       end
       %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
        if Nc+1<M
            theta1=0;
        else
            theta1=1;
        end
        if Nc<M
            theta2=0;
        else
            theta2=1;
        end
        if Nc+1<M2
            theta3=0;
        else 
            theta3=1;
        end
        if Nc<M2
            theta4=0;
        else 
            theta4=1;
        end
        if Nc+1<M1
            theta5=0;
        else 
            theta5=1;
        end
        if Nc<M1
            theta6=0;
        else 
            theta6=1;
        end

      pi_c = ((-c+b)*theta1+(1-r)*(-c+b)*(1-theta1))*(ro-1)+(F-ro+1)*(((-c+b)*theta3+(-c+b)*(1-r)*(1-theta3))*theta1+((-c+b)*theta5+(1-r)*(-c+b)*(1-theta5))*(1-theta1));
      pi_d = (b*theta2+(1-r)*b*(1-theta2))*(ro-1)+(F-ro+1)*(((b*theta4+(1-r)*b*(1-theta4))*theta2+(b*theta6+(1-r)*b*(1-theta6))*(1-theta2)));



       temp1=E1*E2/nchoosek(Z-1, N-1);
       temp2=E3*E4/nchoosek(Z-1, N-1);
       
        Pc=Pc+temp1*pi_c;
        Pd=Pd+temp2*pi_d;
    end   
    deltaic(i)=(1-mu)*(i_c(i)/Z)*((Z-i_c(i))/(Z))*(1/(1+exp(beta*(Pd-Pc)))-1/(1+exp(beta*(Pc-Pd))))+mu*((Z-2*i_c(i))/Z);
end