% 角度转方向余弦矩阵(DCM)的完整实现 (ZYX顺序：yaw-pitch-roll)
% 无需依赖Aerospace Toolbox

% 定义示例角度 (单位：弧度)
yaw = 0.1;   % 偏航角 (Z轴)
pitch = 0.2; % 俯仰角 (Y轴)
roll = 0.3;  % 滚转角 (X轴)

% 调用自定义函数计算方向余弦矩阵
dcm = angle2dcm_zyx(yaw, pitch, roll);

% 显示结果
disp('方向余弦矩阵(DCM)：');
disp(dcm);

% 定义ZYX顺序的角度转DCM函数
function dcm = angle2dcm_zyx(yaw, pitch, roll)
    % 计算各个轴的旋转矩阵
    % Z轴旋转 (偏航角)
    Rz = [cos(yaw)   -sin(yaw)    0;
          sin(yaw)    cos(yaw)    0;
               0         0        1];
               
    % Y轴旋转 (俯仰角)
    Ry = [cos(pitch)    0    sin(pitch);
               0        1        0;
          -sin(pitch)   0    cos(pitch)];
           
    % X轴旋转 (滚转角)
    Rx = [1        0             0;
          0    cos(roll)    -sin(roll);
          0    sin(roll)     cos(roll)];
           
    % ZYX顺序的旋转矩阵是Rx*Ry*Rz
    dcm = Rx * Ry * Rz;
end
