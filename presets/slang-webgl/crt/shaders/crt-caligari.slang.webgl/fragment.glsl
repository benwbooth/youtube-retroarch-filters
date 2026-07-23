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
    highp float SPOT_WIDTH;
    highp float SPOT_HEIGHT;
    highp float COLOR_BOOST;
    highp float InputGamma;
    highp float OutputGamma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 onex;
in highp vec2 oney;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 coords = vTexCoord * params.SourceSize.xy;
    highp vec2 pixel_center = floor(coords) + vec2(0.5);
    highp vec2 texture_coords = pixel_center * params.SourceSize.zw;
    highp vec4 color = pow(texture(Source, texture_coords), vec4(params.InputGamma));
    highp float dx = coords.x - pixel_center.x;
    highp float h_weight_00 = dx / params.SPOT_WIDTH;
    if (h_weight_00 > 1.0)
    {
        h_weight_00 = 1.0;
    }
    h_weight_00 = 1.0 - (h_weight_00 * h_weight_00);
    h_weight_00 *= h_weight_00;
    color *= vec4(h_weight_00);
    highp vec2 coords01;
    if (dx > 0.0)
    {
        coords01 = onex;
        dx = 1.0 - dx;
    }
    else
    {
        coords01 = -onex;
        dx = 1.0 + dx;
    }
    highp vec4 colorNB = pow(texture(Source, texture_coords + coords01), vec4(params.InputGamma));
    highp float h_weight_01 = dx / params.SPOT_WIDTH;
    if (h_weight_01 > 1.0)
    {
        h_weight_01 = 1.0;
    }
    h_weight_01 = 1.0 - (h_weight_01 * h_weight_01);
    h_weight_01 *= h_weight_01;
    color += (colorNB * vec4(h_weight_01));
    highp float dy = coords.y - pixel_center.y;
    highp float v_weight_00 = dy / params.SPOT_HEIGHT;
    if (v_weight_00 > 1.0)
    {
        v_weight_00 = 1.0;
    }
    v_weight_00 = 1.0 - (v_weight_00 * v_weight_00);
    v_weight_00 *= v_weight_00;
    color *= vec4(v_weight_00);
    highp vec2 coords10;
    if (dy > 0.0)
    {
        coords10 = oney;
        dy = 1.0 - dy;
    }
    else
    {
        coords10 = -oney;
        dy = 1.0 + dy;
    }
    colorNB = pow(texture(Source, texture_coords + coords10), vec4(params.InputGamma));
    highp float v_weight_10 = dy / params.SPOT_HEIGHT;
    if (v_weight_10 > 1.0)
    {
        v_weight_10 = 1.0;
    }
    v_weight_10 = 1.0 - (v_weight_10 * v_weight_10);
    v_weight_10 *= v_weight_10;
    color += (colorNB * vec4(v_weight_10 * h_weight_00, v_weight_10 * h_weight_00, v_weight_10 * h_weight_00, v_weight_10 * h_weight_00));
    colorNB = pow(texture(Source, (texture_coords + coords01) + coords10), vec4(params.InputGamma));
    color += (colorNB * vec4(v_weight_10 * h_weight_01, v_weight_10 * h_weight_01, v_weight_10 * h_weight_01, v_weight_10 * h_weight_01));
    color *= vec4(params.COLOR_BOOST);
    FragColor = clamp(pow(color, vec4(1.0 / params.OutputGamma)), vec4(0.0), vec4(1.0));
}

