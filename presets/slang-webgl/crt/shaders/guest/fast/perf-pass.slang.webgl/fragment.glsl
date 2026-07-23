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
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float fcompat;
    highp float fbenchmode;
};

uniform Push params;

uniform highp sampler2D PerfPassFeedback;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

bool same_line(highp vec2 coord, highp vec2 dx, highp vec2 xx)
{
    highp vec3 ol3 = texture(PerfPassFeedback, coord - xx).xyz;
    highp vec3 ol2 = texture(PerfPassFeedback, coord - dx).xyz;
    highp vec3 ol1 = texture(PerfPassFeedback, coord).xyz;
    highp vec3 or1 = texture(PerfPassFeedback, coord + dx).xyz;
    highp vec3 or2 = texture(PerfPassFeedback, coord + xx).xyz;
    highp vec3 cl3 = texture(Source, coord - xx).xyz;
    highp vec3 cl2 = texture(Source, coord - dx).xyz;
    highp vec3 cl1 = texture(Source, coord).xyz;
    highp vec3 cr1 = texture(Source, coord + dx).xyz;
    highp vec3 cr2 = texture(Source, coord + xx).xyz;
    highp vec3 res = (((abs(ol3 - cl3) + abs(ol2 - cl2)) + abs(ol1 - cl1)) + abs(or1 - cr1)) + abs(or2 - cr2);
    bool result = false;
    if (((res.x + res.y) + res.z) < 0.02500000037252902984619140625)
    {
        result = true;
    }
    return result;
}

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    highp vec2 dx = vec2(params.OriginalSize.z, 0.0);
    highp vec2 xx = dx + dx;
    highp vec2 dy = vec2(0.0, params.OriginalSize.w);
    highp float result = 0.0;
    highp vec2 param = vTexCoord - dy;
    highp vec2 param_1 = dx;
    highp vec2 param_2 = xx;
    bool _175 = same_line(param, param_1, param_2);
    bool _185;
    if (_175)
    {
        highp vec2 param_3 = vTexCoord;
        highp vec2 param_4 = dx;
        highp vec2 param_5 = xx;
        _185 = same_line(param_3, param_4, param_5);
    }
    else
    {
        _185 = _175;
    }
    bool _197;
    if (_185)
    {
        highp vec2 param_6 = vTexCoord + dy;
        highp vec2 param_7 = dx;
        highp vec2 param_8 = xx;
        _197 = same_line(param_6, param_7, param_8);
    }
    else
    {
        _197 = _185;
    }
    if (_197)
    {
        result = 1.0;
    }
    if (params.fcompat > 0.5)
    {
        result = 0.0;
    }
    highp float refresh1 = 120.0;
    highp float refresh2 = round(vTexCoord.y * 119.0);
    bool frames = abs(floor(mod(float(params.FrameCount), refresh1)) - refresh2) < 1.5;
    if (frames)
    {
        result = 0.0;
    }
    FragColor = vec4(color, result);
}

