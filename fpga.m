
% 小波变换完整示例（图像分解与重构）
% 需确保安装了 Wavelet Toolbox

%% 1. 读取图像并预处理
clc; clear; close all;

% 读取图像（替换为你的图像路径）
img_path ="C:\Users\速佑选\Pictures\Screenshots\屏幕截图 2024-01-01 212838.png";  % 示例图像，可替换为其他灰度图或彩色图
img = imread(img_path);

% 转换为灰度图（若为彩色图）
if size(img, 3) == 3
    img_gray = rgb2gray(img);  % 彩色转灰度
else
    img_gray = img;  % 已为灰度图
end

% 转换为double类型（便于小波变换计算）
img_double = im2double(img_gray);


%% 2. 二维小波分解（以db4小波为例，分解2层）
wavelet = 'db4';  % 选择小波函数（如'db4'、'haar'、'sym8'等）
level = 2;        % 分解层数

% 执行小波分解
[C, S] = wavedec2(img_double, level, wavelet);

% C：所有小波系数的一维向量
% S：各层系数的尺寸信息（用于重构）


%% 3. 提取各层系数（近似分量+细节分量）
% 第1层分解结果（高频细节）
[H1, V1, D1] = detcoef2('all', C, S, 1);  % H:水平细节, V:垂直细节, D:对角细节
A1 = appcoef2(C, S, wavelet, 1);          % 第1层近似分量（低频）

% 第2层分解结果（更高频细节，基于第1层近似分量进一步分解）
[H2, V2, D2] = detcoef2('all', C, S, 2);
A2 = appcoef2(C, S, wavelet, 2);          % 第2层近似分量（更低频）


%% 4. 重构各分量（单独显示每个分量的图像）
% 重构第2层近似分量（低频）
A2_recon = wrcoef2('a', C, S, wavelet, 2);

% 重构第2层细节分量
H2_recon = wrcoef2('h', C, S, wavelet, 2);  % 水平细节
V2_recon = wrcoef2('v', C, S, wavelet, 2);  % 垂直细节
D2_recon = wrcoef2('d', C, S, wavelet, 2);  % 对角细节

% 重构第1层细节分量（基于第2层近似分量的进一步分解）
H1_recon = wrcoef2('h', C, S, wavelet, 1);
V1_recon = wrcoef2('v', C, S, wavelet, 1);
D1_recon = wrcoef2('d', C, S, wavelet, 1);


%% 5. 显示结果
% 原图
figure('Name', '小波变换结果对比', 'Position', [100 100 1000 800]);
subplot(3, 3, 1);
imshow(img_gray);
title('原始灰度图像');

% 第2层近似分量（低频，保留图像主要轮廓）
subplot(3, 3, 2);
imshow(A2_recon, []);  % [] 自动归一化显示范围
title('第2层近似分量（低频）');

% 第2层细节分量（高频，边缘和纹理）
subplot(3, 3, 3);
imshow(H2_recon, []);
title('第2层水平细节');

subplot(3, 3, 4);
imshow(V2_recon, []);
title('第2层垂直细节');

subplot(3, 3, 5);
imshow(D2_recon, []);
title('第2层对角细节');

% 第1层细节分量（更高频，更细微的边缘）
subplot(3, 3, 6);
imshow(H1_recon, []);
title('第1层水平细节');

subplot(3, 3, 7);
imshow(V1_recon, []);
title('第1层垂直细节');

subplot(3, 3, 8);
imshow(D1_recon, []);
title('第1层对角细节');

% 从系数重构原图（验证正确性）
img_recon = waverec2(C, S, wavelet);  % 完整重构
subplot(3, 3, 9);
imshow(img_recon, []);
title('从系数重构的图像');

