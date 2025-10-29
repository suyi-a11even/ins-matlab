classdef mydefine
    properties (Constant)
        PI = 3.1415926535897932384626433832795;
        INS_MAX_IN_LINE = 1024;
        EA = 6378137.0;  % 长半径
        EB = 6356752.3141;  % 短半径
        EE = 0.0818191910428;  % 偏心率
        EGM = 3.986005E14;  % 重力常数
        EF = 1 / 298.257222101;  % 扁率
        EGA = 9.7803267715;  % 赤道重力加速度
        EGB = 9.8321863685;  % 两极重力加速度
        EW = 0.00007292115;  % 地球自转角速度
    end
    methods (Static)
        function d2r = getD2R()
            d2r = mydefine.PI / 180.0;
        end
        function ewm = getEWM()
            ewm = mydefine.EW * mydefine.EW * mydefine.EA * mydefine.EA * mydefine.EB / mydefine.EGM;
        end
    end
end