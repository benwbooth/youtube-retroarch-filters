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
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

ivec2 cunny_output_pixel(highp vec2 output_size)
{
    ivec2 size_i = ivec2(output_size);
    ivec2 pixel = ivec2(floor(gl_FragCoord.xy));
    return clamp(pixel, ivec2(0), size_i - ivec2(1));
}

ivec2 cunny_clamp_coord(ivec2 coord, highp vec2 texture_size)
{
    ivec2 size_i = ivec2(texture_size);
    return clamp(coord, ivec2(0), size_i - ivec2(1));
}

void main()
{
    highp vec2 param = params.OutputSize.xy;
    ivec2 pixel = cunny_output_pixel(param);
    ivec2 param_1 = pixel;
    highp vec2 param_2 = params.SourceSize.xy;
    FragColor = texelFetch(Source, cunny_clamp_coord(param_1, param_2), 0);
}

