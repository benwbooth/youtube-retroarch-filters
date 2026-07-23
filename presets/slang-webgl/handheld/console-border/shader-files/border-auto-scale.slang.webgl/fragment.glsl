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
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp float border_texture_scale;
    highp float border_brightness;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;

in highp vec2 vTexCoord;
in highp vec2 tex_border;
layout(location = 0) out highp vec4 FragColor;
highp vec2 middle;
highp vec2 screen_ratio;
highp vec2 border_scale;

void main()
{
    middle = vec2(0.5);
    screen_ratio = params.OutputSize.xy * params.SourceSize.zw;
    border_scale = (vec2(3200.0, 1600.0) * (params.SourceSize.y / params.OriginalSize.y)) / vec2(params.border_texture_scale);
    highp vec4 frame = texture(Source, vTexCoord);
    highp vec4 border = texture(BORDER, tex_border);
    FragColor = mix(frame, border * params.border_brightness, vec4(border.w));
}

