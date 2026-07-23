#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 MMJ_BlurPass_VSize;
    float OutlineWeight;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 TEX0;
out vec4 TEX1;
out vec4 TEX5;
out vec4 TEX2;
out vec4 TEX3;
out vec4 TEX4;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    TEX0 = vTexCoord.xyxy;
    vec2 _48 = vec2(params.MMJ_BlurPass_VSize.z, 0.0);
    vec4 offset;
    offset.z = _48.x;
    offset.w = _48.y;
    vec2 _55 = -_48;
    offset.x = _55.x;
    offset.y = _55.y;
    TEX1 = TEX0 + offset;
    TEX5 = TEX1 + offset;
    vec2 _71 = vec2(0.0, params.MMJ_BlurPass_VSize.w);
    offset.z = _71.x;
    offset.w = _71.y;
    vec2 _76 = -_71;
    offset.x = _76.x;
    offset.y = _76.y;
    TEX2 = TEX0 + offset;
    TEX3 = TEX1 + offset;
    TEX4 = TEX2 + offset;
}

