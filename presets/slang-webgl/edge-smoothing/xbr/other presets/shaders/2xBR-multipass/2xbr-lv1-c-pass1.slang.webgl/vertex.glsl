#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 xBR_lv1_mp_refpassSize;
    vec4 SourceSize;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;

void main()
{
    gl_Position = global.MVP * Position;
    float dx = global.SourceSize.z;
    float dy = global.SourceSize.w;
    vTexCoord = TexCoord;
    t1 = vec4(dx, 0.0, 0.0, dy);
}

