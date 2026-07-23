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
    highp float ub_border_top;
    highp float border_scale;
    highp float border_center_x;
    highp float border_center_y;
};

uniform Push params;

uniform highp sampler2D ambi_temporal_pass;
uniform highp sampler2D CRTPass;

in highp vec2 border_uv;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 border = texture(ambi_temporal_pass, border_uv);
    highp vec4 frame = texture(CRTPass, vTexCoord);
    highp vec4 color = mix(mix(border, frame, vec4(frame.w)), mix(frame, border, vec4(border.w)), vec4(params.ub_border_top));
    FragColor = color;
}

