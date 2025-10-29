classdef insData
    properties
        sec = 0;
        gx = 0;
        gy = 0;
        gz = 0;
        ax = 0;
        ay = 0;
        az = 0;
    end
    methods
        function obj = insData(sec, gx, gy, gz, ax, ay, az)
            obj.sec = sec;
            obj.gx = gx;
            obj.gy = gy;
            obj.gz = gz;
            obj.ax = ax;
            obj.ay = ay;
            obj.az = az;
        end
    end
end

