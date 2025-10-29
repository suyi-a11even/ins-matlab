function main
    icount = 0;
    flag = false;
    data = insData();
    ref = insState();
    state = insResult(91620.0, 23.1373950708 * D2R, 113.3713651222 * D2R, ...
                      2.175, 0.0, 0.0, 0.0, ...
                      0.0107951084511778 * D2R, -2.14251290749072 * D2R, ...
                      -75.7498049314083 * D2R);
    last = state;
     
    [Data1, ~] = readData1();
    PureIns = readData1_PureINS();
    
    fileID = fopen('results.txt', 'w');
    data = zeros(1, 7);
    for i = 1:size(Data1, 1)
        data = Data1{i, :};
        if icount == 0
            if data(1) == 91620.0
                icount = icount + 1;
                data = data;
            end
            continue;
        end
        
        insUpdateState(data, state, last);
        insUpdateAttitude(data, data, state, last);
        insUpdateVelocity(data, data, state, last);
        insUpdatePosition(data, data, state, last);
        
        fprintf(fileID, '%11.5f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f, %20.15f\n', ...
            state.sec, state.lat / D2R, state.lon / D2R, state.height, ...
            state.vn, state.ve, state.vd, state.roll / D2R, state.pitch / D2R, state.heading / D2R);
        last = state;
        data = data;
    end
    fclose(fileID);
end

% 调用主函数
main
 