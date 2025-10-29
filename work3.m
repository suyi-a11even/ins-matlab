% 假设三组数据如下，根据您提供的图片内容
data = [
    % 第一组数据
    9.16200050e+04, 2.31373951e+01, 1.13371365e+02, 1.08329746e-02, ...
    -0.00015878, 0.00075749, 0.01139, -2.14248712e+00, -7.57498426e+01, 1.01139411e+00;
    % 第二组数据
    9.16200100e+04, 2.31373951e+01, 1.13371365e+02, 1.07756194e-02, ...
    -0.00012235, 0.00031069, 0.03105, -2.14252303e+00, -7.57498194e+01, 1.00503372e+00;
    % 第三组数据
    9.52210000e+04, 2.30912932e+01, 1.13285752e+02, 2.12733524e-01, ...
    -0.00002297, -0.00008159, 0.03100, -2.14244571e+00, -7.57498470e+01, 1.06700739e-02
];

% 输出第一组数据
disp(['GPS时间：', num2str(data(1, 1))]);
disp(['纬度：', num2str(data(1, 2))]);
disp(['经度：', num2str(data(1, 3))]);
disp(['高度：', num2str(data(1, 4))]);
disp(['北向速度：', num2str(data(1, 5))]);
disp(['东向速度：', num2str(data(1, 6))]);
disp(['垂向速度：', num2str(data(1, 7))]);
disp(['俯仰角(pitch)：', num2str(data(1, 8))]);
disp(['航向角(heading)：', num2str(data(1, 9))]);
disp(['横滚角(roll)：', num2str(data(1, 10))]);

% 输出第二组数据
disp(['GPS时间：', num2str(data(2, 1))]);
disp(['纬度：', num2str(data(2, 2))]);
disp(['经度：', num2str(data(2, 3))]);
disp(['高度：', num2str(data(2, 4))]);
disp(['北向速度：', num2str(data(2, 5))]);
disp(['东向速度：', num2str(data(2, 6))]);
disp(['垂向速度：', num2str(data(2, 7))]);
disp(['俯仰角(pitch)：', num2str(data(2, 8))]);
disp(['航向角(heading)：', num2str(data(2, 9))]);
disp(['横滚角(roll)：', num2str(data(2, 10))]);

% 输出第三组数据
disp(['GPS时间：', num2str(data(3, 1))]);
disp(['纬度：', num2str(data(3, 2))]);
disp(['经度：', num2str(data(3, 3))]);
disp(['高度：', num2str(data(3, 4))]);
disp(['北向速度：', num2str(data(3, 5))]);
disp(['东向速度：', num2str(data(3, 6))]);
disp(['垂向速度：', num2str(data(3, 7))]);
disp(['俯仰角(pitch)：', num2str(data(3, 8))]);
disp(['航向角(heading)：', num2str(data(3, 9))]);
disp(['横滚角(roll)：', num2str(data(3, 10))]);