#version 300 es
precision highp float;
precision highp int;

struct FrameGeometry
{
    highp float h_pixels;
    highp float v_lines_per_field;
    highp float v_lines_per_frame;
    highp float is_interlaced;
    highp float field;
};

struct UBO
{
    highp mat4 MVP;
    highp float H_FREQ;
    highp float H_BLANK_FUZZ;
    highp float S_CORRECTION_H;
    highp float S_CORRECTION_V;
    highp float ASPECT;
    uint FrameCount;
    highp float H_FREQ_MODE;
    highp float OriginalFPS;
    highp float PIXEL_CLOCK;
    highp float PIXEL_CLOCK_MODE;
    highp float SC_FREQ;
    highp float SC_FREQ_MODE;
    highp float V_FREQ;
    highp float V_FREQ_MODE;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 FrameHSize;
    highp vec4 FrameVSize;
    highp float OriginalAspect;
    highp float BEAM_FOCUS;
    highp float CORNER_CORRECTION;
    highp float DEFLECTION_ANGLE;
    highp float MAGNETIC_CORRECTION;
    highp float TRAPEZOIDAL_CORRECTION;
    highp float UNDERSCAN;
    highp float USER_H_POS;
    highp float USER_H_SIZE;
    highp float USER_UNDERSCAN_TOGGLE;
    highp float USER_V_POS;
    highp float USER_V_SIZE;
};

uniform Push config;

uniform highp sampler2D Source;

in highp float geom_h_pixels;
in highp float geom_v_lines_per_field;
in highp float geom_v_lines_per_frame;
in highp float geom_is_interlaced;
in highp float geom_field;
in highp vec2 vTexCoord;
in highp float maskAR;
layout(location = 0) out highp vec4 FragColor;

highp vec2 pincushion_theta(highp vec2 uv, highp float theta_h, highp float theta_v)
{
    if ((theta_h < 1.1920928955078125e-07) && (theta_v < 1.1920928955078125e-07))
    {
        return uv;
    }
    highp float safe_theta_h = max(theta_h, 0.001000000047497451305389404296875);
    highp float safe_theta_v = max(theta_v, 0.001000000047497451305389404296875);
    highp vec2 t = uv * vec2(safe_theta_h, safe_theta_v);
    highp float x = t.x;
    highp float y = t.y;
    highp float dx = atan(x * cos(y));
    highp float dy = atan(y * cos(x));
    highp vec2 out_uv = vec2(dx / safe_theta_h, dy / safe_theta_v);
    return out_uv;
}

highp vec2 pincushion_nl_theta(highp vec2 uv, highp float theta_h, highp float theta_v)
{
    if ((theta_h < 1.1920928955078125e-07) && (theta_v < 1.1920928955078125e-07))
    {
        return uv;
    }
    highp float safe_theta_h = max(theta_h, 0.001000000047497451305389404296875);
    highp float safe_theta_v = max(theta_v, 0.001000000047497451305389404296875);
    highp vec2 t = uv * vec2(safe_theta_h, safe_theta_v);
    highp float x = t.x;
    highp float y = t.y;
    highp float blend_x = smoothstep(0.0500000007450580596923828125, 0.300000011920928955078125, abs(x));
    highp float blend_y = smoothstep(0.0500000007450580596923828125, 0.300000011920928955078125, abs(y));
    highp float dx_safe = atan(x * cos(y));
    highp float dy_safe = atan(y * cos(x));
    highp float dx_nl = atan(asin(clamp(x, -1.0, 1.0)) * cos(asin(clamp(y, -1.0, 1.0))));
    highp float dy_nl = atan(asin(clamp(y, -1.0, 1.0)) * cos(asin(clamp(x, -1.0, 1.0))));
    highp float dx = mix(dx_safe, dx_nl, blend_x);
    highp float dy = mix(dy_safe, dy_nl, blend_y);
    highp vec2 out_uv = vec2(dx / safe_theta_h, dy / safe_theta_v);
    return out_uv;
}

highp vec2 magnetic_correction(highp vec2 uv, highp float strength, highp float THETA)
{
    highp float effective_theta = THETA * strength;
    if (effective_theta < 0.001000000047497451305389404296875)
    {
        return uv;
    }
    highp vec2 uv_corrected = uv * effective_theta;
    uv_corrected.x = tan(uv_corrected.x) / cos(uv_corrected.y);
    uv_corrected.y = tan(uv_corrected.y) / cos(uv_corrected.x);
    return uv_corrected / vec2(effective_theta);
}

highp vec2 trapezoid(inout highp vec2 uv, highp float strength)
{
    highp float scale = 1.0 + ((strength * uv.y) * uv.y);
    uv.x *= scale;
    return uv;
}

highp vec2 s_correction(inout highp vec2 uv, highp float h_strength, highp float v_strength)
{
    uv.x *= (1.0 + ((h_strength * uv.y) * uv.y));
    uv.y *= (1.0 + ((v_strength * uv.x) * uv.x));
    return uv;
}

highp vec2 corner_correction(inout highp vec2 uv, highp float strength)
{
    highp float x2 = uv.x * uv.x;
    highp float y2 = uv.y * uv.y;
    highp float corner_factor = x2 * y2;
    uv.x *= (1.0 + (strength * corner_factor));
    uv.y *= (1.0 + (strength * corner_factor));
    return uv;
}

highp vec2 geometric_correction(inout highp vec2 uv, highp float trap_strength, highp float corner_strength, highp float s_h_strength, highp float s_v_strength)
{
    bool _208 = abs(trap_strength) < 0.001000000047497451305389404296875;
    bool _213;
    if (_208)
    {
        _213 = abs(corner_strength) < 0.001000000047497451305389404296875;
    }
    else
    {
        _213 = _208;
    }
    bool _218;
    if (_213)
    {
        _218 = abs(s_h_strength) < 0.001000000047497451305389404296875;
    }
    else
    {
        _218 = _213;
    }
    bool _223;
    if (_218)
    {
        _223 = abs(s_v_strength) < 0.001000000047497451305389404296875;
    }
    else
    {
        _223 = _218;
    }
    if (_223)
    {
        return uv;
    }
    if (abs(trap_strength) > 0.001000000047497451305389404296875)
    {
        highp vec2 param = uv;
        highp vec2 _234 = trapezoid(param, trap_strength);
        uv = _234;
    }
    bool _236 = abs(s_h_strength) > 0.001000000047497451305389404296875;
    bool _242;
    if (!_236)
    {
        _242 = abs(s_v_strength) > 0.001000000047497451305389404296875;
    }
    else
    {
        _242 = _236;
    }
    if (_242)
    {
        highp vec2 param_1 = uv;
        highp vec2 _247 = s_correction(param_1, s_h_strength, s_v_strength);
        uv = _247;
    }
    if (abs(corner_strength) > 0.001000000047497451305389404296875)
    {
        highp vec2 param_2 = uv;
        highp vec2 _254 = corner_correction(param_2, corner_strength);
        uv = _254;
    }
    return uv;
}

void apply_geometry_pipeline(highp vec2 uv, highp float dar, out highp vec2 input_tex)
{
    highp vec2 uv_screen = (uv * 2.0) - vec2(1.0);
    highp vec2 sq = vec2(uv_screen.x, uv_screen.y / dar);
    highp float theta_defl = radians(config.DEFLECTION_ANGLE / 4.0);
    if (config.DEFLECTION_ANGLE > 4.0)
    {
        if (config.DEFLECTION_ANGLE <= 60.0)
        {
            highp vec2 param = sq;
            sq = pincushion_theta(param, theta_defl, theta_defl);
        }
        else
        {
            highp vec2 param_1 = sq;
            sq = pincushion_nl_theta(param_1, theta_defl, theta_defl);
        }
    }
    highp float mag_corr = config.MAGNETIC_CORRECTION * 0.00999999977648258209228515625;
    if (mag_corr > 0.0)
    {
        highp vec2 param_2 = sq;
        sq = magnetic_correction(param_2, mag_corr, 2.0 * theta_defl);
    }
    highp float sx = config.USER_H_SIZE / 50.0;
    highp float sy = config.USER_V_SIZE / 50.0;
    highp float ox = (config.USER_H_POS - 50.0) / 50.0;
    highp float oy = (config.USER_V_POS - 50.0) / 50.0;
    highp float _882;
    if (config.USER_UNDERSCAN_TOGGLE > 0.5)
    {
        _882 = 1.0 - (config.UNDERSCAN * 0.00999999977648258209228515625);
    }
    else
    {
        _882 = 1.0;
    }
    highp float underscan_scale = _882;
    sq = (sq - vec2(ox * dar, oy)) / (vec2(sx, sy) * underscan_scale);
    highp float trap = config.TRAPEZOIDAL_CORRECTION * 0.00999999977648258209228515625;
    highp float corner = config.CORNER_CORRECTION * 0.00999999977648258209228515625;
    highp float s_h = global.S_CORRECTION_H * 0.00999999977648258209228515625;
    highp float s_v = global.S_CORRECTION_V * 0.00999999977648258209228515625;
    bool _933 = abs(trap) > 9.9999997473787516355514526367188e-05;
    bool _940;
    if (!_933)
    {
        _940 = abs(corner) > 9.9999997473787516355514526367188e-05;
    }
    else
    {
        _940 = _933;
    }
    bool _947;
    if (!_940)
    {
        _947 = abs(s_h) > 9.9999997473787516355514526367188e-05;
    }
    else
    {
        _947 = _940;
    }
    bool _954;
    if (!_947)
    {
        _954 = abs(s_v) > 9.9999997473787516355514526367188e-05;
    }
    else
    {
        _954 = _947;
    }
    if (_954)
    {
        highp vec2 param_3 = sq;
        highp vec2 _963 = geometric_correction(param_3, trap, corner, s_h, s_v);
        sq = _963;
    }
    highp vec2 uv_full = vec2(sq.x, sq.y * dar);
    input_tex = (uv_full * 0.5) + vec2(0.5);
}

highp float cb(highp float x)
{
    return (x * x) * x;
}

highp float sq(highp float x)
{
    return x * x;
}

highp float bicubic(highp float x, highp float B, highp float C)
{
    highp float dx = abs(x);
    if (dx < 1.0)
    {
        highp float P1 = (2.0 - (1.5 * B)) - C;
        highp float P2 = ((-3.0) + (2.0 * B)) + C;
        highp float P3 = 1.0 - (0.3333333432674407958984375 * B);
        return ((P1 * cb(dx)) + (P2 * sq(dx))) + P3;
    }
    else
    {
        if ((dx >= 1.0) && (dx < 2.0))
        {
            highp float P1_1 = ((-0.16666667163372039794921875) * B) - C;
            highp float P2_1 = B + (5.0 * C);
            highp float P3_1 = ((-2.0) * B) - (8.0 * C);
            highp float P4 = (1.33333337306976318359375 * B) + (4.0 * C);
            return (((P1_1 * cb(dx)) + (P2_1 * sq(dx))) + (P3_1 * dx)) + P4;
        }
        else
        {
            return 0.0;
        }
    }
}

highp vec4 bicubic4(highp float x, highp float B, highp float C)
{
    return vec4(bicubic(x - 2.0, B, C), bicubic(x - 1.0, B, C), bicubic(x, B, C), bicubic(x + 1.0, B, C));
}

highp vec3 sample_bicubic(highp sampler2D source, highp vec2 uv, highp vec2 stepxy, highp float B, highp float C)
{
    highp vec2 pos = uv + (stepxy / vec2(2.0));
    highp vec2 f = fract(pos / stepxy);
    highp vec4 xtaps = bicubic4(1.0 - f.x, B, C);
    highp vec4 ytaps = bicubic4(1.0 - f.y, B, C);
    xtaps /= vec4(((xtaps.x + xtaps.y) + xtaps.z) + xtaps.w);
    ytaps /= vec4(((ytaps.x + ytaps.y) + ytaps.z) + ytaps.w);
    highp vec2 xystart = ((vec2(-1.5) - f) * stepxy) + pos;
    highp vec4 xpos = vec4(xystart.x, xystart.x + stepxy.x, xystart.x + (stepxy.x * 2.0), xystart.x + (stepxy.x * 3.0));
    highp vec3 col = vec3(0.0);
    highp float y0 = xystart.y;
    col += (((((texture(source, vec2(xpos.x, y0)).xyz * xtaps.x) + (texture(source, vec2(xpos.y, y0)).xyz * xtaps.y)) + (texture(source, vec2(xpos.z, y0)).xyz * xtaps.z)) + (texture(source, vec2(xpos.w, y0)).xyz * xtaps.w)) * ytaps.x);
    highp float y1 = xystart.y + stepxy.y;
    col += (((((texture(source, vec2(xpos.x, y1)).xyz * xtaps.x) + (texture(source, vec2(xpos.y, y1)).xyz * xtaps.y)) + (texture(source, vec2(xpos.z, y1)).xyz * xtaps.z)) + (texture(source, vec2(xpos.w, y1)).xyz * xtaps.w)) * ytaps.y);
    highp float y2 = xystart.y + (stepxy.y * 2.0);
    col += (((((texture(source, vec2(xpos.x, y2)).xyz * xtaps.x) + (texture(source, vec2(xpos.y, y2)).xyz * xtaps.y)) + (texture(source, vec2(xpos.z, y2)).xyz * xtaps.z)) + (texture(source, vec2(xpos.w, y2)).xyz * xtaps.w)) * ytaps.z);
    highp float y3 = xystart.y + (stepxy.y * 3.0);
    col += (((((texture(source, vec2(xpos.x, y3)).xyz * xtaps.x) + (texture(source, vec2(xpos.y, y3)).xyz * xtaps.y)) + (texture(source, vec2(xpos.z, y3)).xyz * xtaps.z)) + (texture(source, vec2(xpos.w, y3)).xyz * xtaps.w)) * ytaps.w);
    return col;
}

void main()
{
    highp float total_h_pixels = geom_h_pixels;
    highp float _988;
    if (geom_is_interlaced < 0.5)
    {
        _988 = geom_v_lines_per_field;
    }
    else
    {
        _988 = geom_v_lines_per_frame;
    }
    highp float total_v_lines = _988;
    highp float original_dar = config.OriginalAspect;
    highp float original_sar = config.OriginalSize.x * config.OriginalSize.w;
    highp float original_par = original_dar / max(original_sar, 1.1920928955078125e-07);
    highp float full_dar = (original_par * total_h_pixels) / max(total_v_lines, 1.0);
    highp float full_sar = total_h_pixels / max(total_v_lines, 1.0);
    highp float full_par = full_dar / max(full_sar, 1.1920928955078125e-07);
    highp float h_scale1 = floor(config.FrameHSize.x / total_h_pixels);
    highp float v_scale1 = floor(config.FrameVSize.y / total_v_lines);
    highp float h_scale2 = floor(config.SourceSize.x / (total_h_pixels * h_scale1));
    highp float v_scale2 = floor(config.SourceSize.y / (total_v_lines * v_scale1));
    highp float h_scale = max(h_scale1 * h_scale2, 1.0);
    highp float v_scale = max(v_scale1 * v_scale2, 1.0);
    highp float active_width = floor(total_h_pixels) * h_scale;
    highp float active_height = floor(total_v_lines) * v_scale;
    highp float source_sar = config.SourceSize.x * config.SourceSize.w;
    highp float active_sar = active_width / max(active_height, 1.0);
    highp float source_dar = (full_dar * source_sar) / active_sar;
    highp float active_left = ((config.SourceSize.x - active_width) * 0.5) * config.SourceSize.z;
    highp float active_right = ((config.SourceSize.x + active_width) * 0.5) * config.SourceSize.z;
    highp float active_top = ((config.SourceSize.y - active_height) * 0.5) * config.SourceSize.w;
    highp float active_bottom = ((config.SourceSize.y + active_height) * 0.5) * config.SourceSize.w;
    highp float norm_x = (vTexCoord.x - active_left) / max(active_right - active_left, 1.1920928955078125e-07);
    highp float norm_y = (vTexCoord.y - active_top) / max(active_bottom - active_top, 1.1920928955078125e-07);
    highp vec2 active_uv = vec2(norm_x, norm_y);
    highp vec2 uv_zoom = (active_uv * 2.0) - vec2(1.0);
    highp float content_aspect = source_dar;
    highp float target_aspect = maskAR;
    highp vec2 scale = vec2(1.0);
    if (content_aspect > target_aspect)
    {
        scale.x = content_aspect / target_aspect;
        scale *= (config.SourceSize.y / active_height);
    }
    else
    {
        scale.y = target_aspect / content_aspect;
        scale *= (config.SourceSize.x / active_width);
    }
    uv_zoom /= scale;
    active_uv = (uv_zoom + vec2(1.0)) * 0.5;
    highp vec2 param = active_uv;
    highp float param_1 = maskAR;
    highp vec2 param_2;
    apply_geometry_pipeline(param, param_1, param_2);
    highp vec2 geometry_uv = param_2;
    highp vec2 input_uv = vec2(active_left + (geometry_uv.x * (active_right - active_left)), active_top + (geometry_uv.y * (active_bottom - active_top)));
    highp float focus = clamp(config.BEAM_FOCUS * 0.00999999977648258209228515625, 0.0, 1.0);
    highp float C = (((-0.3333333432674407958984375) * focus) * focus) + (0.833333313465118408203125 * focus);
    highp float B = 1.0 - (2.0 * C);
    highp float alpha = texture(Source, clamp(input_uv, vec2(0.0), vec2(0.99999988079071044921875))).w;
    highp vec2 param_3 = input_uv;
    highp vec2 param_4 = config.SourceSize.zw;
    highp float param_5 = B;
    highp float param_6 = C;
    highp vec3 color = sample_bicubic(Source, param_3, param_4, param_5, param_6);
    FragColor = vec4(max(color, vec3(0.0)), alpha);
}

