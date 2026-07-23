#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float BOOST;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 data_pix_no;
in highp float data_one;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 beam(highp vec3 color, highp float dist)
{
    highp vec3 wid = vec3(2.0) + (pow(color, vec3(4.0)) * 2.0);
    highp vec3 weights = vec3(abs(dist) * 3.3333332538604736328125);
    return ((color * 2.0) * exp(-pow(weights * inversesqrt(wid * 0.5), wid))) / (vec3(0.60000002384185791015625) + (wid * 0.20000000298023223876953125));
}

void main()
{
    highp vec2 texel = floor(data_pix_no);
    highp float phase = data_pix_no.y - texel.y;
    highp vec2 tex = (texel + vec2(0.5)) * global.SourceSize.zw;
    highp vec3 top = texture(Source, tex + vec2(0.0, 0.0 * data_one)).xyz;
    highp vec3 bottom = texture(Source, tex + vec2(0.0, 1.0 * data_one)).xyz;
    highp float dist0 = phase;
    highp float dist1 = 1.0 - phase;
    highp vec3 scanline = vec3(0.0);
    highp vec3 param = top;
    highp float param_1 = dist0;
    scanline += beam(param, param_1);
    highp vec3 param_2 = bottom;
    highp float param_3 = dist1;
    scanline += beam(param_2, param_3);
    FragColor = vec4((scanline * params.BOOST) * 0.869565188884735107421875, 1.0);
}

