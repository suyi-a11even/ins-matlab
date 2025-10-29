classdef insState
    properties
        sec = 0;
        lat = 0;
        lon = 0;
        height = 0;
        vn = 0;
        ve = 0;
        vd = 0;
        roll = 0;
        pitch = 0;
        heading = 0;
    end
    methods
        function obj = insState(sec, lat, lon, height, vn, ve, vd, roll, pitch, heading)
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
