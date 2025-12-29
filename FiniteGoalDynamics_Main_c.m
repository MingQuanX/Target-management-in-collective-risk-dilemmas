% 计算有限群体选择梯度
clear all;
Z=50;beta=5;
N=6;M=3;M1=4;M2=2;c=0.1;b=1;r=0.7;w=0.8;s=2;
[i_c,deltaic] = FiniteGoalDynamics_Fun(Z,N,M,M1,M2,c,b,r,w,s,beta);
M2=3;
[i_c,deltaic_2] = FiniteGoalDynamics_Fun(Z,N,M,M1,M2,c,b,r,w,s,beta);
M2=4;
[i_c,deltaic_3] = FiniteGoalDynamics_Fun(Z,N,M,M1,M2,c,b,r,w,s,beta);
M2=5;
[i_c,deltaic_4] = FiniteGoalDynamics_Fun(Z,N,M,M1,M2,c,b,r,w,s,beta);
%%
figure( 'Name', 'Dynamics' );
plot(i_c,deltaic);hold on;%
plot(i_c,deltaic_2,'d-','MarkerSize',3,'MarkerFaceColor',[0.85, 0.33, 0.10],'LineWidth',1,'Color',[0.85, 0.33, 0.10]);hold on;
plot(i_c,deltaic_3,'s-','MarkerSize',3,'MarkerFaceColor',[0.46, 0.67, 0.19],'LineWidth',1,'Color',[0.46, 0.67, 0.19]);hold on;
plot(i_c,deltaic_4,'^-', 'MarkerSize', 3, 'MarkerFaceColor',[0.49, 0.18, 0.56],'LineWidth',1,'Color',[0.49, 0.18, 0.56]);hold on;
ttt=zeros(size(i_c));plot(i_c,ttt,'LineWidth',1.5,'Color','k');hold on;
legend({'M2 = 2','M2 = 3','M2 = 4','M2 = 5'},'Location', 'South', 'FontSize',16,'fontname','Times New Roman','box','off'); % 'Location', 'NorthEast',,'M=5','M2=2'
set(gca, 'LineWidth', 1, 'FontSize',18,'fontname','Times New Roman'); 
xlabel( 'Number of cooperators, iC','FontSize',20,'Fontname','Times New Roman','Color','k'); % ,'FontWeight', 'bold',{\itt}
ylabel( 'Gradient of selection','FontSize',20,'Fontname','Times New Roman' ,'Color','k');
