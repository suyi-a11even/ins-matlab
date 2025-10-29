function [Data, size] = readData1()
    % 读取Data1.bin文件
    filepath = 'Data1.bin';
    binfile = fopen(filepath, 'rb');  % 打开二进制文件
    
    % 获取文件大小并计算数据条目数
    size = filesize(filepath) / 8 / 7;
    
    % 初始化数据存储数组
    Data1 = zeros(floor(size), 7);
    
    % 读取数据
    for j = 1:floor(size)
        for i = 1:7
            data = fread(binfile, 1, 'double');  % 读取一个双精度浮点数
            Data1(j, i) = data;
        end
    end
    
    fclose(binfile);  % 关闭文件
    
    % 保存为文本文件
    dlmwrite('Data1.txt', Data1, 'precision', '%20.15f');
    
    % 将Data1转换为double类型数组
    Data = double(Data1);
end