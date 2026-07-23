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
    highp float cell_scale;
    highp float triad_color_0_r;
    highp float triad_color_0_g;
    highp float triad_color_0_b;
    highp float triad_color_1_r;
    highp float triad_color_1_g;
    highp float triad_color_1_b;
    highp float triad_color_2_r;
    highp float triad_color_2_g;
    highp float triad_color_2_b;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float three_dX;
in highp float dX;
in highp float two_dX;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float modX = mod(vTexCoord.x, params.cell_scale * three_dX);
    highp vec3 _41;
    if (modX < (params.cell_scale * dX))
    {
        _41 = vec3(params.triad_color_0_r, params.triad_color_0_g, params.triad_color_0_b);
    }
    else
    {
        highp vec3 _62;
        if (modX < (params.cell_scale * two_dX))
        {
            _62 = vec3(params.triad_color_1_r, params.triad_color_1_g, params.triad_color_1_b);
        }
        else
        {
            _62 = vec3(params.triad_color_2_r, params.triad_color_2_g, params.triad_color_2_b);
        }
        _41 = _62;
    }
    highp vec3 subpixel_color = _41;
    highp vec4 out_color = texture(Source, vTexCoord);
    highp float _98 = out_color.x;
    highp float _104 = out_color.y;
    highp float _110 = out_color.z;
    highp vec3 _114 = vec3(min(_98, subpixel_color.x), min(_104, subpixel_color.y), min(_110, subpixel_color.z));
    out_color.x = _114.x;
    out_color.y = _114.y;
    out_color.z = _114.z;
    FragColor = out_color;
}

