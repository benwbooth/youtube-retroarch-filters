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
    float border;
    float mute_colors;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord[9];
layout(location = 1) in vec2 TexCoord;
vec2 OGL2Param;

void main()
{
    OGL2Param = vec2(params.border, params.border);
    gl_Position = global.MVP * Position;
    vTexCoord[0] = TexCoord;
    float x = (params.SourceSize.z / 8.0) * OGL2Param.x;
    float y = (params.SourceSize.w / 8.0) * OGL2Param.y;
    vec2 dg1 = vec2(x, y);
    vec2 dg2 = vec2(-x, y);
    vec2 dx = vec2(x, 0.0);
    vec2 dy = vec2(0.0, y);
    vTexCoord[1] = vTexCoord[0] - dy;
    vTexCoord[2] = vTexCoord[0] + dy;
    vTexCoord[3] = vTexCoord[0] - dx;
    vTexCoord[4] = vTexCoord[0] + dx;
    vTexCoord[5] = vTexCoord[0] - dg1;
    vTexCoord[6] = vTexCoord[0] + dg1;
    vTexCoord[7] = vTexCoord[0] - dg2;
    vTexCoord[8] = vTexCoord[0] + dg2;
}

