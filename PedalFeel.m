%% 原始数据 时间轴一致化 滤波 
Force_Pedal=   ;
AX=           ;   AX=-AX*0.1;%单位转换
PTS = ;           PTS=PTS* ;%单位转换


t_Start = max(t0(1), t1(1)); t_End = min(t0(end), t1(end));  % 公共时间范围
t_Set  = linspace(t_Start, t_End, max(numel(AX), numel(Force_Pedal)));  % 或直接用 ta 落在范围内的点

Force_Pedal = interp1(t1, Force_Pedal, t_Set, 'linear', 'extrap');
AX = interp1(t0, AX, t_Set, 'linear', 'extrap');
PTS = interp1(t0, PTS, t_Set, 'linear', 'extrap');
% 取点
% Force_Pedal=Force_Pedal(1:40:end)
% AX=AX(1:40:end)
% PTS=PTS(1:40:end)
AX1=AX;
% 滤波
% 平滑窗口滤波
% win = max(1000, round(0.1*numel(t1)));win=10
% Force_Pedal = smoothdata(Force_Pedal, 'gaussian', win);   % 或 'movmean','sgolay','lowess'
% AX = smoothdata(AX, 'gaussian', win);
% win = max(2000, round(0.1*numel(t1)));win=10
% PTS = smoothdata(PTS, 'gaussian', win);
% AX1 = smoothdata(AX, 'gaussian', win);

% 多项式滤波
% [xData, yData] = prepareCurveData( Force_Pedal, AX );ft = fittype( 'poly9' );
% [fitresult, gof] = fit( xData, yData, ft);
% AX=fitresult(Force_Pedal);
% 
% [xData, yData] = prepareCurveData( PTS, AX1 );ft = fittype( 'poly9' );
% [fitresult, gof] = fit( xData, yData, ft);
% AX1=fitresult(PTS);
% 
% [xData, yData] = prepareCurveData( PTS, Force_Pedal );ft = fittype( 'poly9' );
% [fitresult, gof] = fit( xData, yData, ft);
% % [fitresult, gof] = createFit(PTS, Force_Pedal)
% Force_Pedal1=fitresult(PTS);
%% 踏板力-减速度目标曲线 
figure('Color', 'w'); % 设置白色背景
subplot(1,3,1);
hold on;

% 1. 绘制蓝色虚线（上偏差）：带实心圆点
plot(standard(7,:), standard(1,:), '--o', ...
    'Color', [0.26 0.50 0.80], ... % 柔和的蓝色
    'MarkerFaceColor', [0.26 0.50 0.80], ...
    'MarkerEdgeColor', [0.26 0.50 0.80], ...
    'MarkerSize', 4, ...
    'LineWidth', 1.2);

% 2. 绘制黑色实线（主曲线）：带实心三角形
plot(standard(6,:), standard(1,:), '-^', ...
    'Color', [0 0 0], ... % 纯黑
    'MarkerFaceColor', [0 0 0], ...
    'MarkerEdgeColor', [0 0 0], ...
    'MarkerSize', 6, ...
    'LineWidth', 1.8); % 主线稍微粗一点

% 3. 绘制绿色点划线（下偏差）：带实心三角形
plot(standard(8,:), standard(1,:), '-.^', ...
    'Color', [0.45 0.68 0.25], ... % 柔和的黄绿色
    'MarkerFaceColor', [0.45 0.68 0.25], ...
    'MarkerEdgeColor', [0.45 0.68 0.25], ...
    'MarkerSize', 5, ...
    'LineWidth', 1.2);
% === 坐标轴与网格美化（模仿原图的坐标纸效果） ===
ax = gca;
box on; % 开启四周的边框
ax.LineWidth = 1.2; % 坐标轴边框加粗
ax.TickDir = 'in';  % 刻度线向内

% 设置主网格和次网格（重要！）
grid on;
ax.GridLineStyle = '-';
ax.GridColor = [0.3 0.3 0.3]; % 主网格深灰色
ax.GridAlpha = 0.6;

ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
ax.MinorGridLineStyle = '-';
ax.MinorGridColor = [0.6 0.6 0.6]; % 次网格浅灰色
ax.MinorGridAlpha = 0.4;

% 设置 Y 轴范围（参考原图从 0 到 1.1）
ylim([0 1.02]);
xlim([10 110]);
% 设置刻度（可选，参考原图间隔 0.2）
yticks(0:0.2:1);


%% 实际踏板力曲线
plot(Force_Pedal,AX,'R');

% 标签设置
xlabel('踏板力(N)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('减速度 (g)', 'FontSize', 12, 'FontWeight', 'bold');
legend('上偏差', '目标曲线', '下偏差','实车曲线','Location', 'southeast');
title ("踏板力-减速度")

hold on;
%%  踏板位移-减速度目标曲线 
subplot(1,3,2);
hold on;
% 1. 绘制蓝色虚线（上偏差）：带实心圆点
plot(standard(3,:), standard(1,:), '--o', ...
    'Color', [0.26 0.50 0.80], ... % 柔和的蓝色
    'MarkerFaceColor', [0.26 0.50 0.80], ...
    'MarkerEdgeColor', [0.26 0.50 0.80], ...
    'MarkerSize', 4, ...
    'LineWidth', 1.2);

% 2. 绘制黑色实线（主曲线）：带实心三角形
plot(standard(2,:), standard(1,:), '-^', ...
    'Color', [0 0 0], ... % 纯黑
    'MarkerFaceColor', [0 0 0], ...
    'MarkerEdgeColor', [0 0 0], ...
    'MarkerSize', 6, ...
    'LineWidth', 1.8); % 主线稍微粗一点

% 3. 绘制绿色点划线（下偏差）：带实心三角形
plot(standard(4,:), standard(1,:), '-.^', ...
    'Color', [0.45 0.68 0.25], ... % 柔和的黄绿色
    'MarkerFaceColor', [0.45 0.68 0.25], ...
    'MarkerEdgeColor', [0.45 0.68 0.25], ...
    'MarkerSize', 5, ...
    'LineWidth', 1.2);
% === 坐标轴与网格美化（模仿原图的坐标纸效果） ===
ax = gca;
box on; % 开启四周的边框
ax.LineWidth = 1.2; % 坐标轴边框加粗
ax.TickDir = 'in';  % 刻度线向内

% 设置主网格和次网格（重要！）
grid on;
ax.GridLineStyle = '-';
ax.GridColor = [0.3 0.3 0.3]; % 主网格深灰色
ax.GridAlpha = 0.6;

ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
ax.MinorGridLineStyle = '-';
ax.MinorGridColor = [0.6 0.6 0.6]; % 次网格浅灰色
ax.MinorGridAlpha = 0.4;

% 设置 Y 轴范围（参考原图从 0 到 1.1）
xlim([2 60]);
ylim([0 1.02]);

% 设置刻度（可选，参考原图间隔 0.2）
yticks(0:0.2:1);
hold on;
%% 实际踏板位移曲线
plot(PTS,AX1,'R');

% 标签设置
xlabel('踏板位移(mm)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('减速度 (g)', 'FontSize', 12, 'FontWeight', 'bold');
legend('上偏差', '目标曲线', '下偏差','实车曲线','Location', 'southeast');
title ("踏板位移-减速度")

%%  踏板位移-踏板力目标曲线 
subplot(1,3,3);
hold on;
% 1. 绘制蓝色虚线（上偏差）：带实心圆点
plot(standard(2,:), standard(7,:), '--o', ...
    'Color', [0.26 0.50 0.80], ... % 柔和的蓝色
    'MarkerFaceColor', [0.26 0.50 0.80], ...
    'MarkerEdgeColor', [0.26 0.50 0.80], ...
    'MarkerSize', 4, ...
    'LineWidth', 1.2);

% 2. 绘制黑色实线（主曲线）：带实心三角形
plot(standard(2,:), standard(6,:), '-^', ...
    'Color', [0 0 0], ... % 纯黑
    'MarkerFaceColor', [0 0 0], ...
    'MarkerEdgeColor', [0 0 0], ...
    'MarkerSize', 6, ...
    'LineWidth', 1.8); % 主线稍微粗一点

% 3. 绘制绿色点划线（下偏差）：带实心三角形
plot(standard(2,:), standard(8,:), '-.^', ...
    'Color', [0.45 0.68 0.25], ... % 柔和的黄绿色
    'MarkerFaceColor', [0.45 0.68 0.25], ...
    'MarkerEdgeColor', [0.45 0.68 0.25], ...
    'MarkerSize', 5, ...
    'LineWidth', 1.2);
% === 坐标轴与网格美化（模仿原图的坐标纸效果） ===
ax = gca;
box on; % 开启四周的边框
ax.LineWidth = 1.2; % 坐标轴边框加粗
ax.TickDir = 'in';  % 刻度线向内

% 设置主网格和次网格（重要！）
grid on;
ax.GridLineStyle = '-';
ax.GridColor = [0.3 0.3 0.3]; % 主网格深灰色
ax.GridAlpha = 0.6;

ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
ax.MinorGridLineStyle = '-';
ax.MinorGridColor = [0.6 0.6 0.6]; % 次网格浅灰色
ax.MinorGridAlpha = 0.4;

% 设置 Y 轴范围（参考原图从 0 到 1.1）
ylim([0 110]);
xlim([2 50]);
% 设置刻度（可选，参考原图间隔 0.2）
% yticks(0:0.2:1);
hold on;
%% 实际曲线
plot(PTS2,Force_Pedal2,'-.r');

% 标签设置
xlabel('踏板位移(mm)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('踏板力 (N)', 'FontSize', 12, 'FontWeight', 'bold');
legend('上偏差', '目标曲线', '下偏差','实车曲线','Location', 'southeast');
title ("静态踏板位移-踏板力")

sgtitle("踏板感"); 
hold off;
