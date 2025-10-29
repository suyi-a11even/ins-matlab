function Data = readData1_PureINS()
    % 读取Data1_PureINS.bin
    filepath = 'Data1_PureINS.bin';
    binfile = fopen(filepath, 'rb');  % 打开二进制文件
    size = fread(binfile, 1, 'double');  % 读取文件大小
    num_entries = floor(size / 8 / 15);
    
    Data1 = zeros(num_entries, 15);
    
    for j = 1:num_entries
        for i = 1:15
            num = fread(binfile, 1, 'double');  % 读取一个双精度浮点数
            Data1(j, i) = num;
        end
    end
    
    fclose(binfile);
    
    % 保存为文本文件
    dlmwrite('Data1_PureINS.txt', Data1, 'precision', '%.15f');
    
    Data = Data1;  % 返回数据
end
