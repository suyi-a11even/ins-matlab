function all_zero = all_zero(d)
    for i = 1:length(d)
        if abs(d(i)) >= 1e-15
            all_zero = 0;
            return;
        end
    end
    all_zero = 1;
end

function [Data1, size] = readData1()
    filepath = 'Data1.bin';
    fid = fopen(filepath, 'r');
    size = filesize(filepath) / 8 / 7;
    Data1 = zeros(size, 7);
    for j = 1:size
        for i = 1:7
            Data1(j, i) = fread(fid, 1, 'double');
        end
    end
    fclose(fid);
    Data1 = num2cell(Data1);
    save('Data1.txt', 'Data1', 'fmt', '%20.15f');
end

function [Data1_PureINS] = readData1_PureINS()
    filepath = 'Data1_PureINS.bin';
    fid = fopen(filepath, 'r');
    size = filesize(filepath) / 8 / 15;
    Data1_PureINS = zeros(size, 15);
    for j = 1:size
        for i = 1:15
            Data1_PureINS(j, i) = fread(fid, 1, 'double');
        end
    end
    fclose(fid);
    Data1_PureINS = num2cell(Data1_PureINS);
    save('Data1_PureINS.txt', 'Data1_PureINS', 'fmt', '%20.15f');
end

function insUpdateState(data, state, last)
    state.sin_lat = sin(state.lat);
    state.sin_lon = sin(state.lon);
    state.cos_lat = cos(state.lat);
    state.cos_lon = cos(state.lon);
    state.sin_roll = sin(state.roll);
    state.cos_roll = cos(state.roll);
    state.sin_pitch = sin(state.pitch);
    state.cos_pitch = cos(state.pitch);
    state.sin_heading = sin(state.heading);
    state.cos_heading = cos(state.heading);
    state.sin_half_roll = sin(0.5 * state.roll);
    state.cos_half_roll = cos(0.5 * state.roll);
    state.sin_half_pitch = sin(0.5 * state.pitch);
    state.cos_half_pitch = cos(0.5 * state.pitch);
    state.sin_half_heading = sin(0.5 * state.heading);
    state.cos_half_heading = cos(0.5 * state.heading);
    state.gg = (EA * EGA * state.cos_lat .^ 2 + EB * EGB * state.sin_lat .^ 2) / ...
               sqrt(EA .^ 2 * state.cos_lat .^ 2 + EB .^ 2 * state.sin_lat .^ 2) * ...
               (1.0 - (2.0 / EA) * (1.0 + EF + EWM - 2.0 * EF * state.sin_lat .^ 2) * state.height + ...
                  3.0 * state.height .^ 2 / (EA .^ 2));
    state.w_ie_n = [EW * state.cos_lat; 0; -EW * state.sin_lat];
    state.rm = EA * (1.0 - EE .^ 2) / (1.0 - (EE * state.sin_lat) .^ 2) ^ 1.5;
    state.rn = EA / sqrt(1.0 - (EE * state.sin_lat) .^ 2);
    state.w_en_n = [state.ve / (state.rn + state.height); -state.vn / (state.rm + state.height); -state.ve * state.sin_lat / state.cos_lat / (state.rn + state.height)];
    
    if last.gg == 0.0 && all_zero(last.w_ie_n) && all_zero(last.w_en_n)
        last = state;
    end
    state.gg = state.gg + (state.gg - last.gg) / 2;
    state.w_ie_n = state.w_ie_n + (state.w_ie_n - last.w_ie_n) / 2;
    state.w_en_n = state.w_en_n + (state.w_en_n - last.w_en_n) / 2;
state.dt = 0.005;
end

function insUpdateAttitude(data, data, state, last)
q_b_b_k_k_1 = [0, 0, 0, 0];
q_n_n_k_k_1 = [0, 0, 0, 0];
q_b_n_k_1_k_1 = [0, 0, 0, 0];
q_b_b_k_k = [0, 0, 0, 0];
tmp1 = [0, 0, 0, 0];
tmp2 = [0, 0, 0, 0];
updateAttitudeB(data, data, state, q_b_b_k_k_1);
updateAttitudeN(state, q_n_n_k_k_1);
updateAttitudeBN(state, q_b_n_k_1_k_1);
quaternionMultiply(q_n_n_k_k_1, q_b_n_k_1_k_1, tmp1);
quaternionMultiply(tmp1, q_b_b_k_k_1, tmp2);
quaternionNormalize(tmp2, 4, q_b_b_k_k);
state.roll = atan2(2.0 * (q_b_b_k_k(1) * q_b_b_k_k(2) + q_b_b_k_k(3) * q_b_b_k_k(4)), 1.0 - 2.0 * (q_b_b_k_k(2)^2 + q_b_b_k_k(3)^2));
state.pitch = asin(2.0 * (q_b_b_k_k(1) * q_b_b_k_k(3) - q_b_b_k_k(2) * q_b_b_k_k(4)));
state.heading = atan2(2.0 * (q_b_b_k_k(1) * q_b_b_k_k(4) + q_b_b_k_k(2) * q_b_b_k_k(3)), 1.0 - 2.0 * (q_b_b_k_k(3)^2 + q_b_b_k_k(4)^2));
end

function updateAttitudeB(data, data_1, state, q_b_b_k_k_1)
theta_k = [data(2), data(3), data(4)];
theta_k_1 = [data_1(2), data_1(3), data_1(4)];
temp1 = cross(theta_k, theta_k_1) * (1.0 / 12.0);
phi_k = theta_k + temp1;
tmpd1 = norm(phi_k);
tmpd2 = sin(0.5 * tmpd1) / (0.5 * tmpd1) * 0.5;
q_b_b_k_k_1(1) = cos(0.5 * tmpd1);
tempQ = phi_k * tmpd2;
q_b_b_k_k_1(2:4) = tempQ;
end

function updateAttitudeN(state, q_n_n_k_k_1)
state.zeta_k = [state.w_ie_n; state.w_en_n] * state.dt;
tmpd1 = norm(state.zeta_k);
tmpd2 = -sin(0.5 * tmpd1) / (0.5 * tmpd1) * 0.5;
q_n_n_k_k_1(1) = cos(0.5 * tmpd1);
q_n_n_k_k_1(2:4) = state.zeta_k .* tmpd2;
end

function updateAttitudeBN(state, q_b_n_k_1_k_1)
q_b_n_k_1_k_1(1) = state.cos_half_heading * state.cos_half_pitch * state.cos_half_roll + ...
state.sin_half_heading * state.sin_half_pitch * state.sin_half_roll;
q_b_n_k_1_k_1(2) = state.cos_half_heading * state.cos_half_pitch * state.sin_half_roll - ...
state.sin_half_heading * state.sin_half_pitch * state.cos_half_roll;
q_b_n_k_1_k_1(3) = state.cos_half_heading * state.sin_half_pitch * state.cos_half_roll + ...
state.sin_half_heading * state.cos_half_pitch * state.sin_half_roll;
q_b_n_k_1_k_1(4) = state.sin_half_heading * state.cos_half_pitch * state.cos_half_roll - ...
state.cos_half_heading * state.sin_half_pitch * state.sin_half_roll;
end

function quaternionMultiply(p, q, m)
m(1) = p(1) * q(1) - p(2) * q(2) - p(3) * q(3) - p(4) * q(4);
m(2) = p(1) * q(2) + p(2) * q(1) + p(3) * q(4) - p(4) * q(3);
m(3) = p(1) * q(3) + p(3) * q(1) + p(4) * q(2) - p(2) * q(4);
m(4) = p(1) * q(4) + p(4) * q(1) + p(2) * q(3) - p(3) * q(2);
end

function quaternionNormalize(a, n, m)
sum = sum(a.^2);
sum = sqrt(sum);
m = a / sum;
end

function insUpdateVelocity(data, data, state, last)
dvel_f_b_k_k_1 = [0, 0, 0];
c_b_n_k_1_k_1 = zeros(3, 3);
dvel_f_n_k_k = [0, 0, 0];
dvel_g_n_k_k = [0, 0, 0];
update_vel_fb(data, data, state, dvel_f_b_k_k_1);
update_vel_bn(state, c_b_n_k_1_k_1);
update_vel_fn(state, dvel_f_b_k_k_1, c_b_n_k_1_k_1, dvel_f_n_k_k);
update_vel_gn(state, last, dvel_g_n_k_k);
state.vn = last.vn + dvel_f_n_k_k(1) + dvel_g_n_k_k(1);
state.ve = last.ve + dvel_f_n_k_k(2) + dvel_g_n_k_k(2);
state.vd = last.vd + dvel_f_n_k_k(3) + dvel_g_n_k_k(3);
end

function update_vel_fb(data, data, state, dvel_f_b_k_k_1)
dvel_k = [data(5), data(6), data(7)];
dvel_k_1 = [data(5), data(6), data(7)];
theta_k = [data(2), data(3), data(4)];
theta_k_1 = [data(2), data(3), data(4)];
tmp1 = cross(theta_k, dvel_k) * 0.5;
tmp2 = cross(theta_k_1, dvel_k);
tmp3 = cross(dvel_k_1, theta_k);
tmp2 = (tmp2 + tmp3) * (1.0 / 12);
tmp1 = dvel_k + tmp1;
dvel_f_b_k_k_1 = tmp1 + tmp2;
end

function update_vel_bn(state, c_b_n_k_1_k_1)
c_b_n_k_1_k_1(1, :) = [state.cos_pitch * state.cos_heading; -state.cos_roll * state.sin_heading + state.sin_roll * state.sin_pitch * state.cos_heading; state.sin_roll * state.sin_heading + state.cos_roll * state.sin_pitch * state.cos_heading];
c_b_n_k_1_k_1(2, :) = [state.cos_pitch * state.sin_heading; state.cos_roll * state.cos_heading + state.sin_roll * state.sin_pitch * state.sin_heading; -state.sin_roll * state.cos_heading + state.cos_roll * state.sin_pitch * state.sin_heading];
c_b_n_k_1_k_1(3, :) = [-state.sin_pitch; state.sin_roll * state.cos_pitch; state.cos_roll * state.cos_pitch];
end

function update_vel_fn(state, dvel_f_b_k_k_1, c_b_n_k_1_k_1, dvel_f_n_k_k)
zeta_k = state.zeta_k;
zeta_k_cross = zeros(3, 3);
for i = 1:3
for j = 1:3
zeta_k_cross(i, j) = -zeta_k(mod(i+j-1, 3) + 1) * 0.5;
end
end
tmp1 = zeta_k_cross * c_b_n_k_1_k_1;
dvel_f_n_k_k = tmp1 * [dvel_f_b_k_k_1; 1];
end

function update_vel_gn(state, last, dvel_g_n_k_k)
g_ln = [0, 0, state.gg];
vel_k_1 = [last.vn, last.ve, last.vd];
_2_w_ie_n = 2 * state.w_ie_n;
tmp = cross(_2_w_ie_n, vel_k_1);
_2_w_ie_n = g_ln - tmp;
dvel_g_n_k_k = _2_w_ie_n .* state.dt;
end

function insUpdatePosition(~, data, state, last)
dh = -0.5 * (state.vd + last.vd) * state.dt;
h_bar = state.height + 0.5 * dh;
state.height = state.height + dh;
dlat = 0.5 * (state.vn + last.vn) / (state.rm + h_bar) * state.dt;
lat_bar = state.lat + 0.5 * dlat;
state.lat = state.lat + dlat;
state.rn = EA / sqrt(1.0 - (EE * sin(lat_bar))^2);
dlon = 0.5 * (state.ve + last.ve) / ((state.rn + h_bar) * cos(lat_bar)) * state.dt;
state.lon = state.lon + dlon;
state.sec = data.sec;
end

