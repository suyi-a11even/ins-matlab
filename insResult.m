classdef insResult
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
        sin_lat = 0;
        cos_lat = 0;
        sin_lon = 0;
        cos_lon = 0;
        gg = 0;
        dt = 0;
        sin_roll = 0;
        cos_roll = 0;
        sin_pitch = 0;
        cos_pitch = 0;
        sin_heading = 0;
        cos_heading = 0;
        sin_half_roll = 0;
        cos_half_roll = 0;
        sin_half_pitch = 0;
        cos_half_pitch = 0;
        sin_half_heading = 0;
        cos_half_heading = 0;
        rm = 0;
        rn = 0;
        w_ie_n = [0, 0, 0];
        w_en_n = [0, 0, 0];
        zeta_k = [0, 0, 0];
    end
    methods
        function obj = insResult(sec, lat, lon, height, vn, ve, vd, roll, pitch, heading, sin_lat, cos_lat, sin_lon, cos_lon, gg, dt, sin_roll, cos_roll, sin_pitch, cos_pitch, sin_heading, cos_heading, sin_half_roll, cos_half_roll, sin_half_pitch, cos_half_pitch, sin_half_heading, cos_half_heading, rm, rn, w_ie_n, w_en_n, zeta_k)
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
            obj.sin_lat = sin_lat;
            obj.cos_lat = cos_lat;
            obj.sin_lon = sin_lon;
            obj.cos_lon = cos_lon;
            obj.gg = gg;
            obj.dt = dt;
            obj.sin_roll = sin_roll;
            obj.cos_roll = cos_roll;
            obj.sin_pitch = sin_pitch;
            obj.cos_pitch = cos_pitch;
            obj.sin_heading = sin_heading;
            obj.cos_heading = cos_heading;
            obj.sin_half_roll = sin_half_roll;
            obj.cos_half_roll = cos_half_roll;
            obj.sin_half_pitch = sin_half_pitch;
            obj.cos_half_pitch = cos_half_pitch;
            obj.sin_half_heading = sin_half_heading;
            obj.cos_half_heading = cos_half_heading;
            obj.rm = rm;
            obj.rn = rn;
            obj.w_ie_n = w_ie_n;
            obj.w_en_n = w_en_n;
            obj.zeta_k = zeta_k;
        end
    end
end

