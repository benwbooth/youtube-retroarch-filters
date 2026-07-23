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
    highp float CURVATURE;
    highp float SCANLINES;
    highp float CURVED_SCANLINES;
    highp float LIGHT;
    highp float light;
    highp float blur;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 gaussian(highp vec2 uv, highp sampler2D tex, highp vec2 iResolution)
{
    highp float b = params.blur / (iResolution.x / iResolution.y);
    highp vec3 col = texture(tex, vec2(uv.x - (b / iResolution.x), uv.y - (b / iResolution.y))).xyz * 0.077846996486186981201171875;
    col += (texture(tex, vec2(uv.x - (b / iResolution.x), uv.y)).xyz * 0.1233170032501220703125);
    col += (texture(tex, vec2(uv.x - (b / iResolution.x), uv.y + (b / iResolution.y))).xyz * 0.077846996486186981201171875);
    col += (texture(tex, vec2(uv.x, uv.y - (b / iResolution.y))).xyz * 0.1233170032501220703125);
    col += (texture(tex, vec2(uv.x, uv.y)).xyz * 0.19534599781036376953125);
    col += (texture(tex, vec2(uv.x, uv.y + (b / iResolution.y))).xyz * 0.1233170032501220703125);
    col += (texture(tex, vec2(uv.x + (b / iResolution.x), uv.y - (b / iResolution.y))).xyz * 0.077846996486186981201171875);
    col += (texture(tex, vec2(uv.x + (b / iResolution.x), uv.y)).xyz * 0.1233170032501220703125);
    col += (texture(tex, vec2(uv.x + (b / iResolution.x), uv.y + (b / iResolution.y))).xyz * 0.077846996486186981201171875);
    return col;
}

void main()
{
    highp vec2 st = vTexCoord - vec2(0.5);
    highp float d = length(((st * 0.5) * st) * 0.5);
    highp vec2 uv;
    if (params.CURVATURE > 0.5)
    {
        uv = (st * d) + (st * 0.935000002384185791015625);
    }
    else
    {
        uv = st;
    }
    highp vec2 param = uv + vec2(0.5);
    highp vec2 param_1 = params.SourceSize.xy * 2.0;
    highp vec3 color = gaussian(param, Source, param_1);
    if (params.LIGHT > 0.5)
    {
        highp float l = 1.0 - min(1.0, d * params.light);
        color *= l;
    }
    highp float y;
    if (params.CURVED_SCANLINES > 0.5)
    {
        y = uv.y;
    }
    else
    {
        y = st.y;
    }
    highp float showScanlines = 1.0;
    if (params.SCANLINES > 0.5)
    {
        highp float s = 2.5 + (params.OutputSize.y * params.SourceSize.w);
        highp float j = cos((y * params.SourceSize.y) * s) * 0.25;
        color = (color * abs(showScanlines - 1.0)) + ((color - (color * j)) * showScanlines);
    }
    if (params.CURVATURE > 0.5)
    {
        highp float m = max(0.0, 1.0 - (2.0 * max(abs(uv.x), abs(uv.y))));
        m = min(m * 200.0, 1.0);
        color *= m;
    }
    FragColor = vec4(color, 1.0);
}

