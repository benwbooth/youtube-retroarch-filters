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
    highp float curvature;
    highp float vignette;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 curve(inout highp vec2 uv)
{
    uv -= vec2(0.5);
    uv *= vec2(0.925000011920928955078125, 1.0950000286102294921875);
    uv *= params.curvature;
    uv.x *= (1.0 + pow(abs(uv.y) / 4.0, 2.0));
    uv.y *= (1.0 + pow(abs(uv.x) / 3.0, 2.0));
    uv /= vec2(params.curvature);
    uv += vec2(0.5);
    uv = (uv * 0.920000016689300537109375) + vec2(0.039999999105930328369140625);
    return uv;
}

highp vec3 tsample(highp sampler2D samp, inout highp vec2 tc, highp float offs, highp vec2 resolution)
{
    tc = (tc * vec2(1.02499997615814208984375, 0.920000016689300537109375)) + vec2(-0.012500000186264514923095703125, 0.039999999105930328369140625);
    highp vec3 s = pow(abs(texture(samp, vec2(tc.x, 1.0 - tc.y)).xyz), vec3(2.2000000476837158203125));
    return s * vec3(1.25);
}

highp vec3 filmic(highp vec3 LinearColor)
{
    highp vec3 x = max(vec3(0.0), LinearColor - vec3(0.0040000001899898052215576171875));
    return (x * ((x * 6.19999980926513671875) + vec3(0.5))) / ((x * ((x * 6.19999980926513671875) + vec3(1.7000000476837158203125))) + vec3(0.0599999986588954925537109375));
}

void main()
{
    highp vec2 uv = vTexCoord;
    highp vec2 param = uv;
    highp vec2 _156 = curve(param);
    highp vec2 curved_uv = mix(_156, uv, vec2(0.4000000059604644775390625));
    highp float scale = -0.101000003516674041748046875;
    highp vec2 scuv = ((curved_uv * (1.0 - scale)) + vec2(scale / 2.0)) + vec2(0.0030000000260770320892333984375, -0.001000000047497451305389404296875);
    uv = scuv;
    highp float o = sin((vTexCoord * params.OutputSize.xy).y * 1.5) / params.OutputSize.x;
    highp float x = o * 0.25;
    highp vec2 param_1 = vec2((x + scuv.x) + 0.000899999984540045261383056640625, scuv.y + 0.000899999984540045261383056640625);
    highp float param_2 = params.OutputSize.y / 800.0;
    highp vec2 param_3 = params.OutputSize.xy;
    highp vec3 _218 = tsample(Source, param_1, param_2, param_3);
    highp vec3 col;
    col.x = _218.x + 0.0199999995529651641845703125;
    highp vec2 param_4 = vec2((x + scuv.x) + 0.0, scuv.y - 0.0010999999940395355224609375);
    highp float param_5 = params.OutputSize.y / 800.0;
    highp vec2 param_6 = params.OutputSize.xy;
    highp vec3 _242 = tsample(Source, param_4, param_5, param_6);
    col.y = _242.y + 0.0199999995529651641845703125;
    highp vec2 param_7 = vec2((x + scuv.x) - 0.00150000001303851604461669921875, scuv.y + 0.0);
    highp float param_8 = params.OutputSize.y / 800.0;
    highp vec2 param_9 = params.OutputSize.xy;
    highp vec3 _265 = tsample(Source, param_7, param_8, param_9);
    col.z = _265.z + 0.0199999995529651641845703125;
    col = clamp((col + (col * col)) + ((((col * col) * col) * col) * col), vec3(0.0), vec3(10.0));
    highp float vig = (1.0 - (0.9900000095367431640625 * params.vignette)) + ((((4.0 * curved_uv.x) * curved_uv.y) * (1.0 - curved_uv.x)) * (1.0 - curved_uv.y));
    vig = 1.2999999523162841796875 * pow(vig, 0.5);
    col *= vig;
    highp float scans = clamp(0.3499999940395355224609375 + (0.180000007152557373046875 * sin((curved_uv.y * params.OutputSize.y) * 1.5)), 0.0, 1.0);
    highp float s = pow(scans, 0.89999997615814208984375);
    col *= vec3(s);
    col *= (1.0 - (0.23000000417232513427734375 * clamp(mod((vTexCoord * params.OutputSize.xy).x, 3.0) / 2.0, 0.0, 1.0)));
    highp vec3 param_10 = col;
    col = filmic(param_10);
    uv = curved_uv;
    FragColor = vec4(col, 1.0);
}

