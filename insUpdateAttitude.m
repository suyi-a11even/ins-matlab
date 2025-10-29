function insUpdateAttitude(dedata, prev_data, state, result)
    % 初始化四元数
    q_b_b_k_k_1 = zeros(1, 4);
    q_n_n_k_k_1 = zeros(1, 4);
    q_b_n_k_1_k_1 = zeros(1, 4);
    q_b_b_k_k = zeros(1, 4);

    % 更新四元数
    updateAttitudeB(dedata, prev_data, q_b_b_k_k_1);
    updateAttitudeN(state, q_n_n_k_k_1);
    updateAttitudeBN(state, q_b_n_k_1_k_1);

    % 计算当前四元数
    tmp1 = quaternionMultiply(q_n_n_k_k_1, q_b_n_k_1_k_1);
    q_b_b_k_k = quaternionMultiply(tmp1, q_b_b_k_k_1);
    q_b_b_k_k = quaternionNormalize(q_b_b_k_k);

    % 更新状态
    state.roll = atan2(2.0 * (q_b_b_k_k(1) * q_b_b_k_k(2) + q_b_b_k_k(3) * q_b_b_k_k(4)), ...
        1.0 - 2.0 * (q_b_b_k_k(2)^2 + q_b_b_k_k(3)^2));
    state.pitch = asin(2.0 * (q_b_b_k_k(1) * q_b_b_k_k(3) - q_b_b_k_k(2) * q_b_b_k_k(4)));
    state.heading = atan2(2.0 * (q_b_b_k_k(1) * q_b_b_k_k(4) + q_b_b_k_k(2) * q_b_b_k_k(3)), ...
        1.0 - 2.0 * (q_b_b_k_k(3)^2 + q_b_b_k_k(4)^2));

    % 更新结果
    result.roll = state.roll;
    result.pitch = state.pitch;
    result.heading = state.heading;
end

function updateAttitudeB(dedata, prev_data, q_b_b_k_k_1)
    theta_k = [dedata.gx, dedata.gy, dedata.gz];
    theta_k_1 = [prev_data.gx, prev_data.gy, prev_data.gz];

    temp1 = cross(theta_k, theta_k_1);
    temp2 = temp1 * (1.0 / 12.0);
    phi_k = theta_k + temp2;

    tmpd1 = norm(phi_k);
    tmpd2 = sin(0.5 * tmpd1) / (0.5 * tmpd1) * 0.5;

    q_b_b_k_k_1(1) = cos(0.5 * tmpd1);
    tempQ = phi_k * tmpd2;
    q_b_b_k_k_1(2:4) = tempQ;
end

function updateAttitudeN(state, q_n_n_k_k_1)
    state.zeta_k = state.w_ie_n + state.w_en_n;
    state.zeta_k = state.zeta_k * state.dt;

    tmpd1 = norm(state.zeta_k);
    tmpd2 = -sin(0.5 * tmpd1) / (0.5 * tmpd1) * 0.5;

    q_n_n_k_k_1(1) = cos(0.5 * tmpd1);
    q_n_n_k_k_1(2:4) = state.zeta_k * tmpd2;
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

function m = quaternionMultiply(p, q)
    m = zeros(1, 4);
    m(1) = p(1) * q(1) - p(2) * q(2) - p(3) * q(3) - p(4) * q(4);
    m(2) = p(1) * q(2) + p(2) * q(1) + p(3) * q(4) - p(4) * q(3);
    m(3) = p(1) * q(3) + p(3) * q(1) + p(4) * q(2) - p(2) * q(4);
    m(4) = p(1) * q(4) + p(4) * q(1) + p(2) * q(3) - p(3) * q(2);
end

function m = quaternionNormalize(a)
    sum = sum(a .^ 2);
    sum = sqrt(sum);
    m = a / sum;
end
