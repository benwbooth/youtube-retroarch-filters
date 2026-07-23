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
    highp vec4 conv2d_6Size;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D conv2d_6;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

ivec2 artcnn_output_pixel(highp vec2 output_size)
{
    ivec2 size_i = ivec2(output_size);
    ivec2 pixel = ivec2(floor(gl_FragCoord.xy));
    return clamp(pixel, ivec2(0), size_i - ivec2(1));
}

bool artcnn_in_bounds(ivec2 coord, highp vec2 texture_size)
{
    ivec2 size_i = ivec2(texture_size);
    bool _59 = all(greaterThanEqual(coord, ivec2(0)));
    bool _66;
    if (_59)
    {
        _66 = all(lessThan(coord, size_i));
    }
    else
    {
        _66 = _59;
    }
    return _66;
}

highp vec4 artcnn_fetch4(highp sampler2D tex, highp vec4 tex_size, ivec2 pos)
{
    ivec2 param = pos;
    highp vec2 param_1 = tex_size.xy;
    highp vec4 _75;
    if (artcnn_in_bounds(param, param_1))
    {
        _75 = texelFetch(tex, pos, 0);
    }
    else
    {
        _75 = vec4(0.0);
    }
    return _75;
}

void main()
{
    highp vec2 param = params.OutputSize.xy;
    ivec2 output_pixel = artcnn_output_pixel(param);
    ivec2 base = output_pixel >> ivec2(1);
    ivec2 phase = output_pixel & ivec2(1);
    highp vec4 param_1 = params.conv2d_6Size;
    ivec2 param_2 = base;
    highp vec4 _packed = artcnn_fetch4(conv2d_6, param_1, param_2);
    highp float value = _packed[(phase.y * 2) + phase.x];
    FragColor = vec4(clamp(value, 0.0, 1.0), 0.0, 0.0, 1.0);
}

