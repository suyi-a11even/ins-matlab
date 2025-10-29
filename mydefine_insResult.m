% 定义一个函数，接收初始参数，返回包含状态信息的结构体
function state = mydefine_insResult(initial_sec, initial_lat, initial_lon, ...
                                   initial_height, initial_vn, initial_ve, ...
                                   initial_vd, initial_roll, initial_pitch, initial_heading)
    % 初始化状态结构体，存储时间、位置、速度、姿态等信息
    state.sec = initial_sec;       % 时间（秒）
    state.lat = initial_lat;       % 纬度（弧度）
    state.lon = initial_lon;       % 经度（弧度）
    state.height = initial_height; % 高度（米）
    state.vn = initial_vn;         % 北向速度（m/s）
    state.ve = initial_ve;         % 东向速度（m/s）
    state.vd = initial_vd;         % 垂向速度（m/s）
    state.roll = initial_roll;     % 横滚角（弧度）
    state.pitch = initial_pitch;   % 俯仰角（弧度）
    state.heading = initial_heading; % 航向角（弧度）
end