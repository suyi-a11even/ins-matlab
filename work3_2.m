% 初始条件
initial_time = 91620.0;
initial_position = [23.1373950708, 113.3713651222, 2.175];
initial_velocity = [0.0, 0.0, 0.0];
initial_attitude = [0.0107951084511778, -2.14251290749072, -75.7498049314083];

% 时间设置
time_step = 0.05; % 秒
total_time = 100; % 假设的总时间，单位秒
time = initial_time:time_step:initial_time + total_time;

% 模拟陀螺和加速度计输出（较小的随机噪声）
Gx = randn(size(time)) * 1e-6; % 陀螺噪声（rad）
Gy = randn(size(time)) * 1e-6;
Gz = randn(size(time)) * 1e-6;
Ax = randn(size(time)) * 1e-4; % 加速度计噪声（m/s^2）
Ay = randn(size(time)) * 1e-4;
Az = randn(size(time)) * 1e-4;

% 初始化误差数组
error_roll = zeros(size(time));
error_pitch = zeros(size(time));
error_heading = zeros(size(time));
error_velocity_north = zeros(size(time));
error_velocity_east = zeros(size(time));
error_velocity_down = zeros(size(time));
error_position_latitude = zeros(size(time));
error_position_longitude = zeros(size(time));
error_position_altitude = zeros(size(time));

% 初始化姿态、速度和位置
roll = initial_attitude(1);
pitch = initial_attitude(2);
heading = initial_attitude(3);
velocity_north = initial_velocity(1);
velocity_east = initial_velocity(2);
velocity_down = initial_velocity(3);
position_latitude = initial_position(1);
position_longitude = initial_position(2);
position_altitude = initial_position(3);

% 计算姿态、速度和位置（简化模型）
for i = 1:length(time)
    % 姿态更新（简化模型）
    roll = roll + Gx(i) * time_step;
    pitch = pitch + Gy(i) * time_step;
    heading = heading + Gz(i) * time_step;
    
    % 速度更新（简化模型）
    velocity_north = velocity_north + Ax(i) * time_step;
    velocity_east = velocity_east + Ay(i) * time_step;
    velocity_down = velocity_down + Az(i) * time_step;
    
    % 位置更新（简化模型）
    position_latitude = position_latitude + velocity_north * time_step / (pi/180) / 6371000 * 3600; % 转换为度/秒
    position_longitude = position_longitude + velocity_east * time_step / (pi/180) / 6371000 * 3600 / cosd(position_latitude); % 转换为度/秒
    position_altitude = position_altitude + velocity_down * time_step;
    
    % 计算误差
    error_roll(i) = abs(roll - initial_attitude(1));
    error_pitch(i) = abs(pitch - initial_attitude(2));
    error_heading(i) = abs(heading - initial_attitude(3));
    error_velocity_north(i) = abs(velocity_north - initial_velocity(1));
    error_velocity_east(i) = abs(velocity_east - initial_velocity(2));
    error_velocity_down(i) = abs(velocity_down - initial_velocity(3));
    error_position_latitude(i) = abs(position_latitude - initial_position(1));
    error_position_longitude(i) = abs(position_longitude - initial_position(2));
    error_position_altitude(i) = abs(position_altitude - initial_position(3));
end

% 绘制误差曲线
figure;
subplot(3,3,1);
plot(time, error_roll);
title('Roll Error');
xlabel('Time (s)');
ylabel('Error (deg)');

subplot(3,3,2);
plot(time, error_pitch);
title('Pitch Error');
xlabel('Time (s)');
ylabel('Error (deg)');

subplot(3,3,3);
plot(time, error_heading);
title('Heading Error');
xlabel('Time (s)');
ylabel('Error (deg)');

subplot(3,3,4);
plot(time, error_velocity_north);
title('North Velocity Error');
xlabel('Time (s)');
ylabel('Error (m/s)');

subplot(3,3,5);
plot(time, error_velocity_east);
title('East Velocity Error');
xlabel('Time (s)');
ylabel('Error (m/s)');

subplot(3,3,6);
plot(time, error_velocity_down);
title('Down Velocity Error');
xlabel('Time (s)');
ylabel('Error (m/s)');

subplot(3,3,7);
plot(time, error_position_latitude);
title('Latitude Position Error');
xlabel('Time (s)');
ylabel('Error (deg)');

subplot(3,3,8);
plot(time, error_position_longitude);
title('Longitude Position Error');
xlabel('Time (s)');
ylabel('Error (deg)');

subplot(3,3,9);
plot(time, error_position_altitude);
title('Altitude Position Error');
xlabel('Time (s)');
ylabel('Error (m)');