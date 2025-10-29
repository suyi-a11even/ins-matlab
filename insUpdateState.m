function result = insUpdateState(dedata, state, last)
    % 确保 state 和 last 是 mydefine_insState 类的实例
    if ~isa(state, 'mydefine_insState') || ~isa(last, 'mydefine_insState')
        error('state and last must be instances of the mydefine_insState class.');
    end

    % 初始化结果对象
    result = mydefine_insResult();

    % 更新状态
    result.sec = dedata.sec;
    result.lat = state.lat;
    result.lon = state.lon;
    result.height = state.height;
    result.vn = state.vn;
    result.ve = state.ve;
    result.vd = state.vd;
    result.roll = state.roll;
    result.pitch = state.pitch;
    result.heading = state.heading;

    % 计算三角函数
    result.sin_lat = sin(state.lat);
    result.cos_lat = cos(state.lat);
    result.sin_lon = sin(state.lon);
    result.cos_lon = cos(state.lon);
    
    result.sin_roll = sin(state.roll);
    result.cos_roll = cos(state.roll);
    result.sin_pitch = sin(state.pitch);
    result.cos_pitch = cos(state.pitch);
    result.sin_heading = sin(state.heading);
    result.cos_heading = cos(state.heading);
    
    result.sin_half_roll = sin(0.5 * state.roll);
    result.cos_half_roll = cos(0.5 * state.roll);
    result.sin_half_pitch = sin(0.5 * state.pitch);
    result.cos_half_pitch = cos(0.5 * state.pitch);
    result.sin_half_heading = sin(0.5 * state.heading);
    result.cos_half_heading = cos(0.5 * state.heading);

    % 计算重力加速度
    result.gg = (mydefine.EA * mydefine.EGA * result.cos_lat^2 + mydefine.EB * mydefine.EGB * result.sin_lat^2) / ...
                sqrt(mydefine.EA^2 * result.cos_lat^2 + mydefine.EB^2 * result.sin_lat^2) * ...
                (1.0 - (2.0 / mydefine.EA) * (1.0 + mydefine.EF + mydefine.EWM - 2.0 * mydefine.EF * result.sin_lat^2) * result.height + ...
                 3.0 * result.height^2 / (mydefine.EA^2));

    % 计算地球自转角速度
    result.w_ie_n(1) = mydefine.EW * result.cos_lat;
    result.w_ie_n(2) = 0;
    result.w_ie_n(3) = -mydefine.EW * result.sin_lat;
    
    % 计算曲率半径
    result.rm = mydefine.EA * (1.0 - mydefine.EE^2) / (1.0 - (mydefine.EE * result.sin_lat)^2)^(3/2);
    result.rn = mydefine.EA / sqrt(1.0 - (mydefine.EE * result.sin_lat)^2);
    
    % 计算地面速度
    result.w_en_n(1) = state.ve / (result.rn + result.height);
    result.w_en_n(2) = -state.vn / (result.rm + result.height);
    result.w_en_n(3) = -state.ve * result.sin_lat / result.cos_lat / (result.rn + result.height);
    
    % 更新重力加速度和角速度
    if last.gg == 0.0 && all_zero(last.w_ie_n) && all_zero(last.w_en_n)
        last = state;  % 更新 last
    end
    
    result.gg = result.gg + (result.gg - last.gg) / 2;
    for i = 1:3
        result.w_ie_n(i) = result.w_ie_n(i) + (result.w_ie_n(i) - last.w_ie_n(i)) / 2;
        result.w_en_n(i) = result.w_en_n(i) + (result.w_en_n(i) - last.w_en_n(i)) / 2;
    end
    
    result.dt = 0.005;  % 更新时间步长
end

function result = all_zero(d)
    % 检查数组是否全为零
    result = all(abs(d) < 1e-15);
end
