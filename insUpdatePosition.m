function state = insUpdatePosition(data, dedata, state, last)
    % 更新Height
    dh = -0.5 * (state.vd + last.vd) * state.dt;
    h_bar = state.height + 0.5 * dh;
    state.height = state.height + dh;

    % 更新Lat
    dlat = 0.5 * (state.vn + last.vn) / (state.rm + h_bar) * state.dt;
    lat_bar = state.lat + 0.5 * dlat;
    state.lat = state.lat + dlat;

    % 更新rn
    state.rn = mydefine.EA / sqrt(1.0 - (mydefine.EE * sin(lat_bar)^2));

    % 更新Lon
    dlon = 0.5 * (state.ve + last.ve) / ((state.rn + h_bar) * cos(lat_bar)) * state.dt;
    state.lon = state.lon + dlon;

    % 更新sec
    state.sec = data.sec;  % 假设 data 是 mydefine_insData 类型
end
