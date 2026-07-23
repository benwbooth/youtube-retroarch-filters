#version 300 es

struct UBO
{
    mat4 MVP;
    float AMBI_STRETCH;
    float AMBI_INT_OFFSET;
    float DO_AMBILIGHT;
    float AMBI_FALLOFF;
    float AMBI_POWER;
    float AMBI_GAMMA;
    float AMBI_STEPS;
};

uniform UBO global;

struct Push
{
    mat4 MVP;
    vec4 SourceSize;
    uint FrameCount;
    vec4 FinalViewportSize;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 vPre_pass_coords;
out float vSmpBorder_min;
out float vSmpBorder_max;
out float vLedBorder_min;
out float vLedBorder_max;
out float vLed_step;
out float vSmp_step;
out float lod;
out float vAMBI_POWER;

vec2 get_scaled_coords_aspect(vec2 pTexCoord, vec4 destsize, float in_aspect, bool is_rotated)
{
    float scale_x = 1.0;
    float scale_y = 1.0;
    float offset_x = 0.0;
    float offset_y = 0.0;
    if (is_rotated)
    {
        scale_y = destsize.x / (destsize.y / in_aspect);
        offset_y = (0.5 * scale_y) - 0.5;
    }
    else
    {
        scale_x = destsize.x / (destsize.y * in_aspect);
        offset_x = (0.5 * scale_x) - 0.5;
    }
    vec2 scale_coord = vec2((pTexCoord.x * scale_x) - offset_x, (pTexCoord.y * scale_y) - offset_y);
    return scale_coord;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 param = TexCoord;
    vec4 param_1 = params.FinalViewportSize;
    float param_2 = 1.33333003520965576171875;
    bool param_3 = false;
    vPre_pass_coords = get_scaled_coords_aspect(param, param_1, param_2, param_3);
    vSmpBorder_min = 0.070000000298023223876953125;
    vSmpBorder_max = 0.930000007152557373046875;
    float led_internalness = global.AMBI_INT_OFFSET + (global.AMBI_STRETCH * 0.02500000037252902984619140625);
    vLedBorder_min = led_internalness;
    vLedBorder_max = 1.0 - led_internalness;
    vLed_step = (vLedBorder_max - vLedBorder_min) / 7.0;
    vSmp_step = (vSmpBorder_max - vSmpBorder_min) / 7.0;
    lod = log2(params.SourceSize.y / 8.0);
    vAMBI_POWER = global.AMBI_POWER - 1.0;
}

