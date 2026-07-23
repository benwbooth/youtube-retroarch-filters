#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float data_pix_no;
out float data_one;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    data_pix_no = vTexCoord.x * global.SourceSize.x;
    data_one = global.SourceSize.z;
}

