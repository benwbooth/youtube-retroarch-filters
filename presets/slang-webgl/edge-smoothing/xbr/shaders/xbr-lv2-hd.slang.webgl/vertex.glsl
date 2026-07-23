#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float XBR_Y_WEIGHT;
    float XBR_EQ_THRESHOLD;
    float XBR_LV1_COEFFICIENT;
    float XBR_LV2_COEFFICIENT;
    float XBR_RES;
    float XBR_SCALE;
    float XBR_TEX;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
vec4 delta;
vec4 delta_l;
vec4 delta_u;

void main()
{
    delta = vec4(1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 1.0 / params.XBR_SCALE);
    delta_l = vec4(0.5 / params.XBR_SCALE, 1.0 / params.XBR_SCALE, 0.5 / params.XBR_SCALE, 1.0 / params.XBR_SCALE);
    delta_u = delta_l.yxwz;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 ps = vec2(params.XBR_RES) / params.SourceSize.xy;
    float dx = ps.x;
    float dy = ps.y;
    t1 = vec4(dx, 0.0, 0.0, dy);
}

