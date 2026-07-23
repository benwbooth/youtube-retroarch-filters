#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float SCREEN_FOCUS;
    highp float ZOOM;
    highp float ASPECT;
    highp float SCREEN_ANGLE_H;
    highp float SCREEN_ANGLE_V;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 barrel_theta(highp vec2 uv, highp float theta_h, highp float theta_v)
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
    highp float dx = tan(x) / cos(y);
    highp float dy = tan(y) / cos(x);
    highp vec2 out_uv = vec2(dx / safe_theta_h, dy / safe_theta_v);
    return out_uv;
}

highp float curve_zoom_factor()
{
    highp float zoom = clamp(config.ZOOM, 50.0, 200.0) / 100.0;
    return zoom;
}

highp vec2 apply_curve_zoom(highp vec2 tex)
{
    return ((tex - vec2(0.5)) / vec2(curve_zoom_factor())) + vec2(0.5);
}

void curve_filter_coefficients(out highp float B, inout highp float C)
{
    highp float focus = clamp(config.SCREEN_FOCUS * 0.00999999977648258209228515625, 0.0, 1.0);
    C = (((-0.3333333432674407958984375) * focus) * focus) + (0.833333313465118408203125 * focus);
    B = 1.0 - (2.0 * C);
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

highp vec3 sample_curve_source(highp sampler2D source, highp vec2 tex, highp float B, highp float C)
{
    highp vec2 param = tex;
    highp vec2 param_1 = config.SourceSize.zw;
    highp float param_2 = B;
    highp float param_3 = C;
    return sample_bicubic(source, param, param_1, param_2, param_3);
}

highp vec3 apply_curve_debug(highp vec3 color, highp vec2 tex)
{
    return color;
}

void main()
{
    highp float _601;
    if (config.ASPECT < 0.5)
    {
        _601 = 1.33333337306976318359375;
    }
    else
    {
        highp float _608;
        if (config.ASPECT < 1.5)
        {
            _608 = 1.77777779102325439453125;
        }
        else
        {
            _608 = (config.ASPECT < 2.5) ? 1.25 : 1.60000002384185791015625;
        }
        _601 = _608;
    }
    highp float maskAR = _601;
    highp vec2 uv = (vTexCoord * 2.0) - vec2(1.0);
    highp vec2 sq_1 = vec2(uv.x * maskAR, uv.y);
    highp float theta_h = radians(config.SCREEN_ANGLE_H / 2.0);
    highp float theta_v = radians(config.SCREEN_ANGLE_V / 2.0);
    highp vec2 param = sq_1;
    sq_1 = barrel_theta(param, theta_h, theta_v);
    highp vec2 uv2 = vec2(sq_1.x / maskAR, sq_1.y);
    highp vec2 tex = (uv2 * 0.5) + vec2(0.5);
    highp vec2 param_1 = tex;
    tex = apply_curve_zoom(param_1);
    highp float param_2;
    highp float param_3;
    curve_filter_coefficients(param_2, param_3);
    highp float B = param_2;
    highp float C = param_3;
    highp float alpha = texture(Source, clamp(tex, vec2(0.0), vec2(0.99999988079071044921875))).w;
    highp vec2 param_4 = tex;
    highp float param_5 = B;
    highp float param_6 = C;
    highp vec3 color = sample_curve_source(Source, param_4, param_5, param_6);
    highp vec3 param_7 = color;
    highp vec2 param_8 = tex;
    color = apply_curve_debug(param_7, param_8);
    FragColor = vec4(max(color, vec3(0.0)), alpha);
}

