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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 pixel;
in highp vec2 invscale;
in highp vec2 scale;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 pixel_borders = vec4(floor(pixel), ceil(pixel));
    highp vec4 texel_borders = floor(invscale.xyxy * pixel_borders);
    highp vec2 same_texel = step(vec2(9.9999997473787516355514526367188e-06), abs(texel_borders.xy - texel_borders.zw));
    highp vec2 mod_texel = (texel_borders.zw + vec2(0.5)) - (((scale * texel_borders.zw) - pixel_borders.xy) * same_texel);
    FragColor = vec4(texture(Source, mod_texel * params.SourceSize.zw).xyz, 1.0);
}

