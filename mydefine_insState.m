classdef mydefine_insState
    properties
        sec
        lat
        lon
        height
        vn
        ve
        vd
        roll
        pitch
        heading
    end
    
    methods
        function obj = mydefine_insState(sec, lat, lon, height, vn, ve, vd, roll, pitch, heading)
            if nargin < 10
                heading = 0; 
            end
            if nargin < 9
                pitch = 0; 
            end
            if nargin < 8
                roll = 0; 
            end
            if nargin < 7
                vd = 0; 
            end
            if nargin < 6
                ve = 0; 
            end
            if nargin < 5
                vn = 0; 
            end
            if nargin < 4
                height = 0; 
            end
            if nargin < 3
                lon = 0; 
            end
            if nargin < 2
                lat = 0; 
            end
            if nargin < 1
                sec = 0; 
            end
            
            obj.sec = sec;
            obj.lat = lat;
            obj.lon = lon;
            obj.height = height;
            obj.vn = vn;
            obj.ve = ve;
            obj.vd = vd;
            obj.roll = roll;
            obj.pitch = pitch;
            obj.heading = heading;
        end
    end
end
