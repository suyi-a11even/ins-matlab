classdef mydefine_insData
    properties
        sec
        gx
        gy
        gz
        ax
        ay
        az
    end
    
    methods
        function obj = mydefine_insData(sec, gx, gy, gz, ax, ay, az)
            if nargin < 7
                az = 0; 
            end
            if nargin < 6
                ay = 0; 
            end
            if nargin < 5
                ax = 0; 
            end
            if nargin < 4
                gz = 0; 
            end
            if nargin < 3
                gy = 0; 
            end
            if nargin < 2
                gx = 0; 
            end
            if nargin < 1
                sec = 0; 
            end
            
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
