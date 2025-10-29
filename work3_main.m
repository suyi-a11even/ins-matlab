% 主程序，更新载体坐标系的姿态、速度、位置
clear; clc;

% 初始化计数器
icount = 0;

% 创建数据和状态实例
data = mydefine_insData();
ref = mydefine_insState();

% 设置初值
initial_sec = 91620.0;
initial_lat = 23.1373950708 * mydefine.getD2R();
initial_lon = 113.3713651222 * mydefine.getD2R();
initial_height = 2.175;
initial_vn = 0.0;
initial_ve = 0.0;
initial_vd = 0.0;
initial_roll = 0.0107951084511778 * mydefine.getD2R();
initial_pitch = -2.14251290749072 * mydefine.getD2R();
initial_heading = -75.7498049314083 * mydefine.getD2R();

% 打印参数以调试
disp('Initial Parameters:');
disp(initial_sec);
disp(initial_lat);
disp(initial_lon);
disp(initial_height);
disp(initial_vn);
disp(initial_ve);
disp(initial_vd);
disp(initial_roll);
disp(initial_pitch);
disp(initial_heading);

% 尝试创建 state
state = mydefine_insResult(initial_sec, ...
    initial_lat, ...
    initial_lon, ...
    initial_height, ...
    initial_vn, ...
    initial_ve, ...
    initial_vd, ...
    initial_roll, ...
    initial_pitch, ...
    initial_heading);

last = state;

% 读取数据
[Data1, cnt] = readData1(); % 修改以接收两个输出参数
PureInsData = readData1_PureINS(); % 如果需要使用这个数据，应该存储在变量中

% 打开文件以写入结果
fileID = fopen('results.txt', 'w');

% 初始化数据数组
dedata = zeros(1, 7);  

for i = 1:size(Data1, 1)
    data = Data1(i, :);  % 获取当前数据

    if icount == 0
        if data(1) == 91620.0
            icount = icount + 1;
            dedata = data;  % 存储数据
        end
        continue;
    end

    % 更新每一历元载体系的状态和计算中反复使用的数据
    [state, last] = insUpdateState(data, state, last); % 修改以接收两个输出参数
    
    % 更新每一历元载体系的姿态
    insUpdateAttitude(data, dedata, state, last);
    
    % 更新每一历元载体系的速度
    insUpdateVelocity(data, dedata, state, last);
    
    % 更新每一历元载体系的位置
    insUpdatePosition(data, dedata, state, last);

    % 输出解算结果
    output = sprintf('%11.5f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f\n', ...
        state.sec, ...
        state.lat / mydefine.D2R, ...
        state.lon / mydefine.D2R, ...
        state.height, ...
        state.vn, ...
        state.ve, ...
        state.vd, ...
        state.roll / mydefine.D2R, ...
        state.pitch / mydefine.D2R, ...
        state.heading / mydefine.D2R);
    
    fprintf(fileID, output);  % 写入文件

    last = state;  % 更新 last
    dedata = data;  % 更新 dedata
end

% 关闭文件
fclose(fileID);

% 读取 results.txt 文件并输出结果
fileID = fopen('results.txt', 'r');
if fileID == -1
    error('无法打开文件 results.txt');
end
data = textscan(fileID, '%f %f %f %f %f %f %f %f %f %f', 'Delimiter', ',');
fclose(fileID);

% 输出结果
disp(['GPS时间：', num2str(data{1}(end))]);
disp(['纬度：', num2str(data{2}(end))]);
disp(['经度：', num2str(data{3}(end))]);
disp(['高度：', num2str(data{4}(end))]);
disp(['北向速度：', num2str(data{5}(end))]);
disp(['东向速度：', num2str(data{6}(end))]);
disp(['垂向速度：', num2str(data{7}(end))]);
disp(['俯仰角(pitch)：', num2str(data{8}(end))]);
disp(['航向角(heading)：', num2str(data{9}(end))]);
disp(['横滚角(roll)：', num2str(data{10}(end))]);