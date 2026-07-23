#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float ia_FLIP_HORZ;
    highp float ia_FLIP_VERT;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    uint FrameCount;
    highp float ia_target_gamma;
    highp float ia_monitor_gamma;
    highp float ia_overscan_percent_x;
    highp float ia_overscan_percent_y;
    highp float ia_saturation;
    highp float ia_contrast;
    highp float ia_luminance;
    highp float ia_black_level;
    highp float ia_bright_boost;
    highp float ia_invert;
    highp float ia_R;
    highp float ia_G;
    highp float ia_B;
    highp float ia_ZOOM;
    highp float ia_XPOS;
    highp float ia_YPOS;
    highp float ia_TOPMASK;
    highp float ia_BOTMASK;
    highp float ia_LMASK;
    highp float ia_RMASK;
    highp float ia_GRAIN_STR;
    highp float ia_SHARPEN;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 filmGrain(highp vec2 uv, highp float strength)
{
    highp float x = ((uv.x + 4.0) * (uv.y + 4.0)) * ((mod(vec2(float(registers.FrameCount), float(registers.FrameCount)).x, 800.0) + 10.0) * 10.0);
    return vec3(mod((mod(x, 13.0) + 1.0) * (mod(x, 123.0) + 1.0), 0.00999999977648258209228515625) - 0.004999999888241291046142578125) * strength;
}

highp vec3 sharp(highp sampler2D tex, highp vec2 texCoord)
{
    highp vec2 p = texCoord;
    p = (p * registers.SourceSize.xy) + vec2(0.5);
    highp vec2 i = floor(p);
    highp vec2 f = p - i;
    f = ((f * f) * f) * ((f * ((f * 6.0) - vec2(15.0))) + vec2(10.0));
    p = i + f;
    p = (p - vec2(0.5)) * registers.SourceSize.zw;
    return texture(tex, p).xyz;
}

highp vec3 RGBtoHSV(highp vec3 c)
{
    highp vec4 K = vec4(0.0, -0.3333333432674407958984375, 0.666666686534881591796875, -1.0);
    highp vec4 _50;
    if (c.y < c.z)
    {
        _50 = vec4(c.zy, K.wz);
    }
    else
    {
        _50 = vec4(c.yz, K.xy);
    }
    highp vec4 p = _50;
    highp vec4 _80;
    if (c.x < p.x)
    {
        _80 = vec4(p.xyw, c.x);
    }
    else
    {
        _80 = vec4(c.x, p.yzx);
    }
    highp vec4 q = _80;
    highp float d = q.x - min(q.w, q.y);
    highp float e = 1.0000000133514319600180897396058e-10;
    return vec3(abs(q.z + ((q.w - q.y) / ((6.0 * d) + e))), d / (q.x + e), q.x);
}

highp vec3 HSVtoRGB(highp vec3 c)
{
    highp vec4 K = vec4(1.0, 0.666666686534881591796875, 0.3333333432674407958984375, 3.0);
    highp vec3 p = abs((fract(c.xxx + K.xyz) * 6.0) - K.www);
    return mix(K.xxx, clamp(p - K.xxx, vec3(0.0), vec3(1.0)), vec3(c.y)) * c.z;
}

void main()
{
    highp vec2 param = vTexCoord;
    highp float param_1 = registers.ia_GRAIN_STR;
    highp vec3 film_grain = filmGrain(param, param_1);
    highp vec3 res = texture(Source, vTexCoord).xyz;
    highp vec2 param_2 = vTexCoord;
    res = mix(res, sharp(Source, param_2), vec3(registers.ia_SHARPEN)) + film_grain;
    highp vec3 gamma = vec3(registers.ia_monitor_gamma / registers.ia_target_gamma);
    highp vec3 param_3 = res;
    highp vec3 param_4 = RGBtoHSV(param_3) * vec3(1.0, registers.ia_saturation, registers.ia_luminance);
    highp vec3 satColor = clamp(HSVtoRGB(param_4), vec3(0.0), vec3(1.0));
    highp vec3 conColor = clamp((((satColor - vec3(0.5)) * registers.ia_contrast) + vec3(0.5)) + vec3(registers.ia_bright_boost), vec3(0.0), vec3(1.0));
    conColor -= vec3(registers.ia_black_level);
    conColor *= (vec3(1.0) / vec3(1.0 - registers.ia_black_level));
    conColor = pow(conColor, vec3(1.0) / gamma);
    conColor *= vec3(registers.ia_R, registers.ia_G, registers.ia_B);
    if (registers.ia_invert > 0.5)
    {
        conColor = vec3(1.0) - conColor;
    }
    bool _388 = vTexCoord.y > registers.ia_TOPMASK;
    bool _398;
    if (_388)
    {
        _398 = vTexCoord.y < (1.0 - registers.ia_BOTMASK);
    }
    else
    {
        _398 = _388;
    }
    if (_398)
    {
        conColor = conColor;
    }
    else
    {
        conColor = vec3(0.0);
    }
    bool _409 = vTexCoord.x > registers.ia_LMASK;
    bool _419;
    if (_409)
    {
        _419 = vTexCoord.x < (1.0 - registers.ia_RMASK);
    }
    else
    {
        _419 = _409;
    }
    if (_419)
    {
        conColor = conColor;
    }
    else
    {
        conColor = vec3(0.0);
    }
    FragColor = vec4(conColor, 1.0);
}

