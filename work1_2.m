% % Calibration for IMU
% clc;
% clear;
% 
% g = 9.7936174; % 重力加速度
% 
% % 读取数据
% filename = 'D:\Calibration_Data.txt';
% fileID = fopen(filename, 'r');
% if fileID == -1
%     error('File cannot be opened');
% end
% CalibrationData = textscan(fileID, '%f%f%f%f%f%f%f');
% fclose(fileID);
% CalibrationData = cell2mat(CalibrationData);
% 
% % 初始化变量
% Time = CalibrationData(:, 1);
% Xacc = CalibrationData(:, 2);
% Yacc = CalibrationData(:, 3);
% Zacc = CalibrationData(:, 4);
% 
% xsum = zeros(1, 6);
% ysum = zeros(1, 6);
% zsum = zeros(1, 6);
% icount = zeros(1, 6);
% 
% % 六位置数据处理
% for i = 1:size(CalibrationData, 1)
%     if Time(i) >= 109580 && Time(i) <= 109850
%         xsum(1) = xsum(1) + Xacc(i);
%         ysum(1) = ysum(1) + Yacc(i);
%         zsum(1) = zsum(1) + Zacc(i);
%         icount(1) = icount(1) + 1;
%     elseif Time(i) >= 109875 && Time(i) <= 110100
%         xsum(2) = xsum(2) + Xacc(i);
%         ysum(2) = ysum(2) + Yacc(i);
%         zsum(2) = zsum(2) + Zacc(i);
%         icount(2) = icount(2) + 1;
%     elseif Time(i) >= 110525 && Time(i) <= 110750
%         xsum(3) = xsum(3) + Xacc(i);
%         ysum(3) = ysum(3) + Yacc(i);
%         zsum(3) = zsum(3) + Zacc(i);
%         icount(3) = icount(3) + 1;
%     elseif Time(i) >= 110125 && Time(i) <= 110500
%         xsum(4) = xsum(4) + Xacc(i);
%         ysum(4) = ysum(4) + Yacc(i);
%         zsum(4) = zsum(4) + Zacc(i);
%         icount(4) = icount(4) + 1;
%     elseif Time(i) >= 109160 && Time(i) <= 109550
%         xsum(5) = xsum(5) + Xacc(i);
%         ysum(5) = ysum(5) + Yacc(i);
%         zsum(5) = zsum(5) + Zacc(i);
%         icount(5) = icount(5) + 1;
%     elseif Time(i) >= 108650 && Time(i) <= 109000
%         xsum(6) = xsum(6) + Xacc(i);
%         ysum(6) = ysum(6) + Yacc(i);
%         zsum(6) = zsum(6) + Zacc(i);
%         icount(6) = icount(6) + 1;
%     end
% end
% 
% % 计算平均值
% xResult = xsum ./ icount;
% yResult = ysum ./ icount;
% zResult = zsum ./ icount;
% 
% % 构建矩阵
% AT = [g, 0, 0, 1; -g, 0, 0, 1; 0, g, 0, 1; 0, -g, 0, 1; 0, 0, g, 1; 0, 0, -g, 1];
% A = AT';  % A is now 4x6
% L = [200 * xResult; 200 * yResult; 200 * zResult];  % L is now 3x6
% 
% % 计算校准矩阵
% AAT_1 = inv(A * A');
% M = L * A' * AAT_1;  % Correct multiplication
% 
% % 显示矩阵M
% disp(M);
% 
% % 绘制图形并选择时间戳
% figure;
% plot(Time, Xacc, 'r', Time, Yacc, 'g', Time, Zacc, 'b');
% xlabel('Time');
% ylabel('Acceleration');
% legend('Xacc', 'Yacc', 'Zacc');
% title('Select Two Time Stamps');
% [x, y] = ginput(2); % 用户选择两个点
% indices = round(x); % 获取时间戳对应的索引
% 
% % 计算选定时间戳间的数据
% selectedData = CalibrationData(indices(1):indices(2), :);
% selectedTime = selectedData(:, 1);
% selectedXacc = selectedData(:, 2);
% selectedYacc = selectedData(:, 3);
% selectedZacc = selectedData(:, 4);
% 
% % 重新计算校准矩阵
% xsum = zeros(1, 6);
% ysum = zeros(1, 6);
% zsum = zeros(1, 6);
% icount = zeros(1, 6);
% 
% for i = indices(1):indices(2)
%     if selectedTime(i) >= 109580 && selectedTime(i) <= 109850
%         xsum(1) = xsum(1) + selectedXacc(i);
%         ysum(1) = ysum(1) + selectedYacc(i);
%         zsum(1) = zsum(1) + selectedZacc(i);
%         icount(1) = icount(1) + 1;
%     elseif selectedTime(i) >= 109875 && selectedTime(i) <= 110100
%         xsum(2) = xsum(2) + selectedXacc(i);
%         ysum(2) = ysum(2) + selectedYacc(i);
%         zsum(2) = zsum(2) + selectedZacc(i);
%         icount(2) = icount(2) + 1;
%     elseif selectedTime(i) >= 110525 && selectedTime(i) <= 110750
%         xsum(3) = xsum(3) + selectedXacc(i);
%         ysum(3) = ysum(3) + selectedYacc(i);
%         zsum(3) = zsum(3) + selectedZacc(i);
%         icount(3) = icount(3) + 1;
%     elseif selectedTime(i) >= 110125 && selectedTime(i) <= 110500
%         xsum(4) = xsum(4) + selectedXacc(i);
%         ysum(4) = ysum(4) + selectedYacc(i);
%         zsum(4) = zsum(4) + selectedZacc(i);
%         icount(4) = icount(4) + 1;
%     elseif selectedTime(i) >= 109160 && selectedTime(i) <= 109550
%         xsum(5) = xsum(5) + selectedXacc(i);
%         ysum(5) = ysum(5) + selectedYacc(i);
%         zsum(5) = zsum(5) + selectedZacc(i);
%         icount(5) = icount(5) + 1;
%     elseif selectedTime(i) >= 108650 && selectedTime(i) <= 109000
%         xsum(6) = xsum(6) + selectedXacc(i);
%         ysum(6) = ysum(6) + selectedYacc(i);
%         zsum(6) = zsum(6) + selectedZacc(i);
%         icount(6) = icount(6) + 1;
%     end
% end
% 
% % 计算平均值
% xResult = xsum ./ icount;
% yResult = ysum ./ icount;
% zResult = zsum ./ icount;
% 
% % 重新构建 L 矩阵
% L = [200 * xResult; 200 * yResult; 200 * zResult];  % L is 3x6
% 
% % 重新计算校准矩阵 M
% AAT_1 = inv(A * A');
% M_selected = L * A' * AAT_1;  % Correct multiplication
% 
% % 显示选定时间戳的校准矩阵
% disp(M_selected);


% Calibration for IMU
clc;
clear;

g = 9.7936174; % 重力加速度

% 读取数据
filename = 'D:\Calibration_Data.txt';
fileID = fopen(filename, 'r');
if fileID == -1
    error('File cannot be opened');
end
CalibrationData = textscan(fileID, '%f%f%f%f%f%f%f');
fclose(fileID);
CalibrationData = cell2mat(CalibrationData);

% 初始化变量
Time = CalibrationData(:, 1);
Xacc = CalibrationData(:, 2);
Yacc = CalibrationData(:, 3);
Zacc = CalibrationData(:, 4);

xsum = zeros(1, 6);
ysum = zeros(1, 6);
zsum = zeros(1, 6);
icount = zeros(1, 6);

% 六位置数据处理
for i = 1:size(CalibrationData, 1)
    if Time(i) >= 109580 && Time(i) <= 109850
        xsum(1) = xsum(1) + Xacc(i);
        ysum(1) = ysum(1) + Yacc(i);
        zsum(1) = zsum(1) + Zacc(i);
        icount(1) = icount(1) + 1;
    elseif Time(i) >= 109875 && Time(i) <= 110100
        xsum(2) = xsum(2) + Xacc(i);
        ysum(2) = ysum(2) + Yacc(i);
        zsum(2) = zsum(2) + Zacc(i);
        icount(2) = icount(2) + 1;
    elseif Time(i) >= 110525 && Time(i) <= 110750
        xsum(3) = xsum(3) + Xacc(i);
        ysum(3) = ysum(3) + Yacc(i);
        zsum(3) = zsum(3) + Zacc(i);
        icount(3) = icount(3) + 1;
    elseif Time(i) >= 110125 && Time(i) <= 110500
        xsum(4) = xsum(4) + Xacc(i);
        ysum(4) = ysum(4) + Yacc(i);
        zsum(4) = zsum(4) + Zacc(i);
        icount(4) = icount(4) + 1;
    elseif Time(i) >= 109160 && Time(i) <= 109550
        xsum(5) = xsum(5) + Xacc(i);
        ysum(5) = ysum(5) + Yacc(i);
        zsum(5) = zsum(5) + Zacc(i);
        icount(5) = icount(5) + 1;
    elseif Time(i) >= 108650 && Time(i) <= 109000
        xsum(6) = xsum(6) + Xacc(i);
        ysum(6) = ysum(6) + Yacc(i);
        zsum(6) = zsum(6) + Zacc(i);
        icount(6) = icount(6) + 1;
    end
end

% 计算平均值，跳过 icount 为 0 的情况
xResult = xsum;
yResult = ysum;
zResult = zsum;
for j = 1:6
    if icount(j) > 0
        xResult(j) = xsum(j) / icount(j);
        yResult(j) = ysum(j) / icount(j);
        zResult(j) = zsum(j) / icount(j);
    else
        xResult(j) = 0; % 或者其他合适的值
        yResult(j) = 0;
        zResult(j) = 0;
    end
end

% 构建矩阵
AT = [g, 0, 0, 1; -g, 0, 0, 1; 0, g, 0, 1; 0, -g, 0, 1; 0, 0, g, 1; 0, 0, -g, 1];
A = AT';  % A is now 4x6
L = [200 * xResult; 200 * yResult; 200 * zResult];  % L is now 3x6

% 检查是否有 NaN，这可能是由于除以零造成的
if any(isnan(L))
    warning('NaN values found in L matrix, check icount and data ranges.');
else
    % 计算校准矩阵
    AAT_1 = inv(A * A');
    M = L * A' * AAT_1;  % Correct multiplication

    % 显示矩阵M
    disp(M);
end

% 绘制图形并选择时间戳
figure;
plot(Time, Xacc, 'r', Time, Yacc, 'g', Time, Zacc, 'b');
xlabel('Time');
ylabel('Acceleration');
legend('Xacc', 'Yacc', 'Zacc');
title('Select Two Time Stamps');
[x, y] = ginput(2); % 用户选择两个点
indices = round(x); % 获取时间戳对应的索引

% 确保索引在有效范围内
indices(1) = max(min(indices(1), length(Time)), 1);
indices(2) = min(indices(2), length(Time));

% 计算选定时间戳间的数据
selectedData = CalibrationData(indices(1):indices(2), :);
selectedTime = selectedData(:, 1);
selectedXacc = selectedData(:, 2);
selectedYacc = selectedData(:, 3);
selectedZacc = selectedData(:, 4);

% 重新计算校准矩阵
xsum = zeros(1, 6);
ysum = zeros(1, 6);
zsum = zeros(1, 6);
icount = zeros(1, 6);

for i = 1:size(selectedData, 1)
    time = selectedTime(i);
    if time >= 109580 && time <= 109850
        xsum(1) = xsum(1) + selectedXacc(i);
        ysum(1) = ysum(1) + selectedYacc(i);
        zsum(1) = zsum(1) + selectedZacc(i);
        icount(1) = icount(1) + 1;
    elseif time >= 109875 && time <= 110100
        xsum(2) = xsum(2) + selectedXacc(i);
        ysum(2) = ysum(2) + selectedYacc(i);
        zsum(2) = zsum(2) + selectedZacc(i);
        icount(2) = icount(2) + 1;
    elseif time >= 110525 && time <= 110750
        xsum(3) = xsum(3) + selectedXacc(i);
        ysum(3) = ysum(3) + selectedYacc(i);
        zsum(3) = zsum(3) + selectedZacc(i);
        icount(3) = icount(3) + 1;
    elseif time >= 110125 && time <= 110500
        xsum(4) = xsum(4) + selectedXacc(i);
        ysum(4) = ysum(4) + selectedYacc(i);
        zsum(4) = zsum(4) + selectedZacc(i);
        icount(4) = icount(4) + 1;
    elseif time >= 109160 && time <= 109550
        xsum(5) = xsum(5) + selectedXacc(i);
        ysum(5) = ysum(5) + selectedYacc(i);
        zsum(5) = zsum(5) + selectedZacc(i);
        icount(5) = icount(5) + 1;
    elseif time >= 108650 && time <= 109000
        xsum(6) = xsum(6) + selectedXacc(i);
        ysum(6) = ysum(6) + selectedYacc(i);
        zsum(6) = zsum(6) + selectedZacc(i);
        icount(6) = icount(6) + 1;
    end
end

% 计算平均值，跳过 icount 为 0 的情况
xResult = xsum;
yResult = ysum;
zResult = zsum;
for j = 1:6
    if icount(j) > 0
        xResult(j) = xsum(j) / icount(j);
        yResult(j) = ysum(j) / icount(j);
        zResult(j) = zsum(j) / icount(j);
    else
        xResult(j) = 0; % 或者其他合适的值
        yResult(j) = 0;
zResult(j) = 0;
end
end

% 检查是否有 NaN，这可能是由于除以零造成的
if any(isnan(xResult)) || any(isnan(yResult)) || any(isnan(zResult))
warning('NaN values found in results, check icount and data ranges.');
else
% 重新构建 L 矩阵
L = [200 * xResult; 200 * yResult; 200 * zResult];  % L is 3x6

% 重新计算校准矩阵 M
AAT_1 = inv(A * A');
M_selected = L * A' * AAT_1;

% 显示选定时间戳的校准矩阵
disp(M_selected);
end