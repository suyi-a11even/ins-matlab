% Calibration for IMU

g = 9.7936174;  % 重力
CalibrationData = [];

% 读取重力数据
fileID = fopen('Calibration_Data.txt', 'r', 'n', 'UTF-8');
data = textscan(fileID, '%f%f%f%f%f%f%f', 'Delimiter', '\t');
fclose(fileID);

Time = data{1};
Xgyro = data{2};
Ygyro = data{3};
Zgyro = data{4};
Xacc = data{5};
Yacc = data{6};
Zacc = data{7};

% 绘制加速度图形
figure;
plot(Time, Xacc, 'DisplayName', 'Xacc');
hold on;
plot(Time, Yacc, 'DisplayName', 'Yacc');
plot(Time, Zacc, 'DisplayName', 'Zacc');
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
legend show;
title('Acceleration Data');
hold off;

% 选择两个时间戳
startTime = input('请输入开始时间戳：');
endTime = input('请输入结束时间戳：');

% 初始化
xsum = zeros(1, 6);
ysum = zeros(1, 6);
zsum = zeros(1, 6);
icount = zeros(1, 6);

% 六个位置的加速度计算
for i = 1:length(Time)
    % Xacc
    if Time(i) >= 109580 && Time(i) <= 109850
        xsum(1) = xsum(1) + Xacc(i);
        ysum(1) = ysum(1) + Yacc(i);
        zsum(1) = zsum(1) + Zacc(i);
        icount(1) = icount(1) + 1;
    % -Xacc
    elseif Time(i) >= 109875 && Time(i) <= 110100
        xsum(2) = xsum(2) + Xacc(i);
        ysum(2) = ysum(2) + Yacc(i);
        zsum(2) = zsum(2) + Zacc(i);
        icount(2) = icount(2) + 1;
    % Yacc
    elseif Time(i) >= 110525 && Time(i) <= 110750
        xsum(3) = xsum(3) + Xacc(i);
        ysum(3) = ysum(3) + Yacc(i);
        zsum(3) = zsum(3) + Zacc(i);
        icount(3) = icount(3) + 1;
    % -Yacc
    elseif Time(i) >= 110125 && Time(i) <= 110500
        xsum(4) = xsum(4) + Xacc(i);
        ysum(4) = ysum(4) + Yacc(i);
        zsum(4) = zsum(4) + Zacc(i);
        icount(4) = icount(4) + 1;
    % Zacc
    elseif Time(i) >= 109160 && Time(i) <= 109550
        xsum(5) = xsum(5) + Xacc(i);
        ysum(5) = ysum(5) + Yacc(i);
        zsum(5) = zsum(5) + Zacc(i);
        icount(5) = icount(5) + 1;
    % -Zacc
    elseif Time(i) >= 108650 && Time(i) <= 109000
        xsum(6) = xsum(6) + Xacc(i);
        ysum(6) = ysum(6) + Yacc(i);
        zsum(6) = zsum(6) + Zacc(i);
        icount(6) = icount(6) + 1;
    end
end

% 计算平均值
xResult = xsum ./ icount;
yResult = ysum ./ icount;
zResult = zsum ./ icount;

% 构造矩阵 A (3 x 4)
AT = [g, 0, 0; -g, 0, 0; 0, g, 0; 0, -g, 0; 0, 0, g; 0, 0, -g];
A = AT';

% 构造矩阵 L (3 x 6)
LT = [200*xResult(1), 200*xResult(2), 200*xResult(3), 200*xResult(4), 200*xResult(5), 200*xResult(6);
      200*yResult(1), 200*yResult(2), 200*yResult(3), 200*yResult(4), 200*yResult(5), 200*yResult(6);
      200*zResult(1), 200*zResult(2), 200*zResult(3), 200*zResult(4), 200*zResult(5), 200*zResult(6)];
L = LT;

% 确保 A 的维度为 3 x 6
AAT_1 = inv(A * A');
M = L * A' * AAT_1;

disp('Matrix M:');
disp(M);



% Calibration for IMU

g = 9.7936174;  % 重力
CalibrationData = [];

% 读取重力数据
fileID = fopen('Calibration_Data.txt', 'r', 'n', 'UTF-8');
data = textscan(fileID, '%f%f%f%f%f%f%f', 'Delimiter', '\t');
fclose(fileID);

Time = data{1};
Xgyro = data{2};
Ygyro = data{3};
Zgyro = data{4};
Xacc = data{5};
Yacc = data{6};
Zacc = data{7};

% 绘制加速度图形
figure;
hold on;
plot(Time, Xacc, 'DisplayName', 'Xacc', 'LineWidth', 1.5);
plot(Time, Yacc, 'DisplayName', 'Yacc', 'LineWidth', 1.5);
plot(Time, Zacc, 'DisplayName', 'Zacc', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Acceleration Data');
legend show;
grid on;

% 添加数据提示功能
dcm = datacursormode(gcf);
set(dcm, 'UpdateFcn', @(src, event) myUpdateFcn(src, event, Time, Xacc, Yacc, Zacc));

hold off;

% 选择两个时间戳
startTime = input('请输入开始时间戳：');
endTime = input('请输入结束时间戳：');

% 初始化
xsum = zeros(1, 6);
ysum = zeros(1, 6);
zsum = zeros(1, 6);
icount = zeros(1, 6);

% 六个位置的加速度计算
for i = 1:length(Time)
    % Xacc
    if Time(i) >= 109581 && Time(i) <= 109851
        xsum(1) = xsum(1) + Xacc(i);
        ysum(1) = ysum(1) + Yacc(i);
        zsum(1) = zsum(1) + Zacc(i);
        icount(1) = icount(1) + 1;
    % -Xacc
    elseif Time(i) >= 109875 && Time(i) <= 110100
        xsum(2) = xsum(2) + Xacc(i);
        ysum(2) = ysum(2) + Yacc(i);
        zsum(2) = zsum(2) + Zacc(i);
        icount(2) = icount(2) + 1;
    % Yacc
    elseif Time(i) >= 110525 && Time(i) <= 110750
        xsum(3) = xsum(3) + Xacc(i);
        ysum(3) = ysum(3) + Yacc(i);
        zsum(3) = zsum(3) + Zacc(i);
        icount(3) = icount(3) + 1;
    % -Yacc
    elseif Time(i) >= 110125 && Time(i) <= 110500
        xsum(4) = xsum(4) + Xacc(i);
        ysum(4) = ysum(4) + Yacc(i);
        zsum(4) = zsum(4) + Zacc(i);
        icount(4) = icount(4) + 1;
    % Zacc
    elseif Time(i) >= 109160 && Time(i) <= 109550
        xsum(5) = xsum(5) + Xacc(i);
        ysum(5) = ysum(5) + Yacc(i);
        zsum(5) = zsum(5) + Zacc(i);
        icount(5) = icount(5) + 1;
    % -Zacc
    elseif Time(i) >= 108650 && Time(i) <= 109000
        xsum(6) = xsum(6) + Xacc(i);
        ysum(6) = ysum(6) + Yacc(i);
        zsum(6) = zsum(6) + Zacc(i);
        icount(6) = icount(6) + 1;
    end
end

% 计算平均值
xResult = xsum ./ icount;
yResult = ysum ./ icount;
zResult = zsum ./ icount;

% 构造矩阵 A (3 x 4)
AT = [g, 0, 0; -g, 0, 0; 0, g, 0; 0, -g, 0; 0, 0, g; 0, 0, -g];
A = AT';

% 构造矩阵 L (3 x 6)
LT = [200*xResult(1), 200*xResult(2), 200*xResult(3), 200*xResult(4), 200*xResult(5), 200*xResult(6);
      200*yResult(1), 200*yResult(2), 200*yResult(3), 200*yResult(4), 200*yResult(5), 200*yResult(6);
      200*zResult(1), 200*zResult(2), 200*zResult(3), 200*zResult(4), 200*zResult(5), 200*zResult(6)];
L = LT;

% 确保 A 的维度为 3 x 6
AAT_1 = inv(A * A');
M = L * A' * AAT_1;

disp('Matrix M:');
disp(M);

% 自定义数据提示函数
function output_txt = myUpdateFcn(~, event, Time, Xacc, Yacc, Zacc)
    % 获取当前点击的点的索引
    pos = get(event, 'Position');
    timeIndex = find(Time == pos(1));
    
    % 提取对应的加速度值
    xValue = Xacc(timeIndex);
    yValue = Yacc(timeIndex);
    zValue = Zacc(timeIndex);
    
    % 显示信息
    output_txt = {['Time: ', num2str(pos(1))], ...
                   ['Xacc: ', num2str(xValue)], ...
                   ['Yacc: ', num2str(yValue)], ...
                   ['Zacc: ', num2str(zValue)]};
end
