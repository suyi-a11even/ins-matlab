% function insUpdateVelocity(data, dedata, state, last)
%     % 更新每一历元载体系的速度
% 
%     dvel_f_b_k_k_1 = zeros(1, 3);
%     c_b_n_k_1_k_1 = zeros(3, 3);
%     dvel_f_n_k_k = zeros(1, 3);
%     dvel_g_n_k_k = zeros(1, 3);
% 
%     updateVelFB(data, dedata, state, dvel_f_b_k_k_1);
%     updateVelBN(state, c_b_n_k_1_k_1);
%     updateVelFN(state, dvel_f_b_k_k_1, c_b_n_k_1_k_1, dvel_f_n_k_k);
%     updateVelGN(state, last, dvel_g_n_k_k);
% 
%     state.vn = last.vn + dvel_f_n_k_k(1) + dvel_g_n_k_k(1);
%     state.ve = last.ve + dvel_f_n_k_k(2) + dvel_g_n_k_k(2);
%     state.vd = last.vd + dvel_f_n_k_k(3) + dvel_g_n_k_k(3);
% end
% 
% function updateVelFB(data, dedata, state, dvel_f_b_k_k_1)
%     % 更新deltav_b(k-1)_f,k
%     dvel_k = [data.ax, data.ay, data.az];  % 使用对象属性
%     dvel_k_1 = [dedata.ax, dedata.ay, dedata.az];
%     theta_k = [data.gx, data.gy, data.gz];  % 使用对象属性
%     theta_k_1 = [dedata.gx, dedata.gy, dedata.gz];
% 
%     tmp1 = cross(theta_k, dvel_k) * 0.5;
%     tmp2 = cross(theta_k_1, dvel_k);
%     tmp3 = cross(dvel_k_1, theta_k);
%     tmp2 = (tmp2 + tmp3) / 12;
%     tmp1 = dvel_k + tmp1;
% 
%     dvel_f_b_k_k_1(1) = tmp1(1) + tmp2(1);
%     dvel_f_b_k_k_1(2) = tmp1(2) + tmp2(2);
%     dvel_f_b_k_k_1(3) = tmp1(3) + tmp2(3);
% end
% 
% function updateVelBN(state, c_b_n_k_1_k_1)
%     % 更新上一历元旋转矩阵C_n(k-1)_b(k-1)
%     c_b_n_k_1_k_1(1, 1) = state.cos_pitch * state.cos_heading;
%     c_b_n_k_1_k_1(1, 2) = -state.cos_roll * state.sin_heading + state.sin_roll * state.sin_pitch * state.cos_heading;
%     c_b_n_k_1_k_1(1, 3) = state.sin_roll * state.sin_heading + state.cos_roll * state.sin_pitch * state.cos_heading;
% 
%     c_b_n_k_1_k_1(2, 1) = state.cos_pitch * state.sin_heading;
%     c_b_n_k_1_k_1(2, 2) = state.cos_roll * state.cos_heading + state.sin_roll * state.sin_pitch * state.sin_heading;
%     c_b_n_k_1_k_1(2, 3) = -state.sin_roll * state.cos_heading + state.cos_roll * state.sin_pitch * state.sin_heading;
% 
%     c_b_n_k_1_k_1(3, 1) = -state.sin_pitch;
%     c_b_n_k_1_k_1(3, 2) = state.sin_roll * state.cos_pitch;
%     c_b_n_k_1_k_1(3, 3) = state.cos_roll * state.cos_pitch;
% end
% 
% function updateVelFN(state, dvel_f_b_k_k_1, c_b_n_k_1_k_1, dvel_f_n_k_k)
%     % 更新快速变化项deltav_n_f,k
%     zeta_k = state.zeta_k;
% 
%     zeta_k_cross = [0, -zeta_k(3), zeta_k(2);
%                     zeta_k(3), 0, -zeta_k(1);
%                     -zeta_k(2), zeta_k(1), 0];
% 
%     _zeta_k_cross = zeta_k_cross * 0.5;
%     identitySubtract(zeta_k_cross, _zeta_k_cross, 1.0);
% 
%     tmp1 = zeta_k_cross * c_b_n_k_1_k_1;
% 
%     dvel_f_n_k_k(1) = tmp1(1, 1) * dvel_f_b_k_k_1(1) + tmp1(1, 2) * dvel_f_b_k_k_1(2) + tmp1(1, 3) * dvel_f_b_k_k_1(3);
%     dvel_f_n_k_k(2) = tmp1(2, 1) * dvel_f_b_k_k_1(1) + tmp1(2, 2) * dvel_f_b_k_k_1(2) + tmp1(2, 3) * dvel_f_b_k_k_1(3);
%     dvel_f_n_k_k(3) = tmp1(3, 1) * dvel_f_b_k_k_1(1) + tmp1(3, 2) * dvel_f_b_k_k_1(2) + tmp1(3, 3) * dvel_f_b_k_k_1(3);
% end
% 
% function updateVelGN(state, last, dvel_g_n_k_k)
%     % 更新缓慢变化项deltav_n_f/cor,k
%     g_ln = [0, 0, state.gg];
%     vel_k_1 = [last.vn, last.ve, last.vd];
%     _2_w_ie_n = 2.0 * state.w_ie_n;
% 
%     tmp = cross(_2_w_ie_n, vel_k_1);
%     _2_w_ie_n = g_ln - tmp;
% 
%     dvel_g_n_k_k(1) = _2_w_ie_n(1) * state.dt;
%     dvel_g_n_k_k(2) = _2_w_ie_n(2) * state.dt;
%     dvel_g_n_k_k(3) = _2_w_ie_n(3) * state.dt;
% end
% 
% function identitySubtract(m, a, n)
%     % 反对称矩阵，用于更新zeta×
%     for i = 1:3
%         for j = 1:3
%             m(i, j) = (n * (i == j)) - a(i, j);
%         end
%     end
% end
% 

function insUpdateVelocity(data, dedata, state, last)
    % 更新每一历元载体系的速度

    dvel_f_b_k_k_1 = zeros(1, 3);
    c_b_n_k_1_k_1 = zeros(3, 3);
    dvel_f_n_k_k = zeros(1, 3);
    dvel_g_n_k_k = zeros(1, 3);

    updateVelFB(data, dedata, state, dvel_f_b_k_k_1);
    updateVelBN(state, c_b_n_k_1_k_1);
    updateVelFN(state, dvel_f_b_k_k_1, c_b_n_k_1_k_1, dvel_f_n_k_k);
    updateVelGN(state, last, dvel_g_n_k_k);

    state.vn = last.vn + dvel_f_n_k_k(1) + dvel_g_n_k_k(1);
    state.ve = last.ve + dvel_f_n_k_k(2) + dvel_g_n_k_k(2);
    state.vd = last.vd + dvel_f_n_k_k(3) + dvel_g_n_k_k(3);
end

function updateVelFB(data, dedata, state, dvel_f_b_k_k_1)
    % 更新deltav_b(k-1)_f,k
    dvel_k = [data.ax, data.ay, data.az];  % 使用对象属性
    dvel_k_1 = [dedata.ax, dedata.ay, dedata.az];
    theta_k = [data.gx, data.gy, data.gz];  % 使用对象属性
    theta_k_1 = [dedata.gx, dedata.gy, dedata.gz];

    tmp1 = cross(theta_k, dvel_k) * 0.5;
    tmp2 = cross(theta_k_1, dvel_k);
    tmp3 = cross(dvel_k_1, theta_k);
    tmp2 = (tmp2 + tmp3) / 12;
    tmp1 = dvel_k + tmp1;

    dvel_f_b_k_k_1(1) = tmp1(1) + tmp2(1);
    dvel_f_b_k_k_1(2) = tmp1(2) + tmp2(2);
    dvel_f_b_k_k_1(3) = tmp1(3) + tmp2(3);
end

function updateVelBN(state, c_b_n_k_1_k_1)
    % 更新上一历元旋转矩阵C_n(k-1)_b(k-1)
    c_b_n_k_1_k_1(1, 1) = state.cos_pitch * state.cos_heading;
    c_b_n_k_1_k_1(1, 2) = -state.cos_roll * state.sin_heading + state.sin_roll * state.sin_pitch * state.cos_heading;
    c_b_n_k_1_k_1(1, 3) = state.sin_roll * state.sin_heading + state.cos_roll * state.sin_pitch * state.cos_heading;

    c_b_n_k_1_k_1(2, 1) = state.cos_pitch * state.sin_heading;
    c_b_n_k_1_k_1(2, 2) = state.cos_roll * state.cos_heading + state.sin_roll * state.sin_pitch * state.sin_heading;
    c_b_n_k_1_k_1(2, 3) = -state.sin_roll * state.cos_heading + state.cos_roll * state.sin_pitch * state.sin_heading;

    c_b_n_k_1_k_1(3, 1) = -state.sin_pitch;
    c_b_n_k_1_k_1(3, 2) = state.sin_roll * state.cos_pitch;
    c_b_n_k_1_k_1(3, 3) = state.cos_roll * state.cos_pitch;
end

function updateVelFN(state, dvel_f_b_k_k_1, c_b_n_k_1_k_1, dvel_f_n_k_k)
    % 更新快速变化项deltav_n_f,k
    zeta_k = state.zeta_k;

    zeta_k_cross = [0, -zeta_k(3), zeta_k(2);
                    zeta_k(3), 0, -zeta_k(1);
                    -zeta_k(2), zeta_k(1), 0];

    de_zeta_k_cross = zeta_k_cross * 0.5;
    identitySubtract(zeta_k_cross, de_zeta_k_cross, 1.0);

    tmp1 = zeta_k_cross * c_b_n_k_1_k_1;

    dvel_f_n_k_k(1) = tmp1(1, 1) * dvel_f_b_k_k_1(1) + tmp1(1, 2) * dvel_f_b_k_k_1(2) + tmp1(1, 3) * dvel_f_b_k_k_1(3);
    dvel_f_n_k_k(2) = tmp1(2, 1) * dvel_f_b_k_k_1(1) + tmp1(2, 2) * dvel_f_b_k_k_1(2) + tmp1(2, 3) * dvel_f_b_k_k_1(3);
    dvel_f_n_k_k(3) = tmp1(3, 1) * dvel_f_b_k_k_1(1) + tmp1(3, 2) * dvel_f_b_k_k_1(2) + tmp1(3, 3) * dvel_f_b_k_k_1(3);
end

function updateVelGN(state, last, dvel_g_n_k_k)
    % 更新缓慢变化项deltav_n_f/cor,k
    g_ln = [0, 0, state.gg];
    vel_k_1 = [last.vn, last.ve, last.vd];
    de_2_w_ie_n = 2.0 * state.w_ie_n;

    tmp = cross(de_2_w_ie_n, vel_k_1);
    de_2_w_ie_n = g_ln - tmp;

    dvel_g_n_k_k(1) = de_2_w_ie_n(1) * state.dt;
    dvel_g_n_k_k(2) = de_2_w_ie_n(2) * state.dt;
    dvel_g_n_k_k(3) = de_2_w_ie_n(3) * state.dt;
end

function identitySubtract(m, a, n)
    % 反对称矩阵，用于更新zeta×
    for i = 1:3
        for j = 1:3
            m(i, j) = (n * (i == j)) - a(i, j);
        end
    end
end
