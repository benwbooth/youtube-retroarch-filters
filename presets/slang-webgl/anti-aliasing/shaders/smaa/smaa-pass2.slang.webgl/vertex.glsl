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
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 offset;

void SMAANeighborhoodBlendingVS(vec2 texcoord, out vec4 offset_1)
{
    offset_1 = vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy * vec4(1.0, 0.0, 0.0, 1.0) + texcoord.xyxy;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 param = TexCoord;
    vec4 param_1;
    SMAANeighborhoodBlendingVS(param, param_1);
    offset = param_1;
}

