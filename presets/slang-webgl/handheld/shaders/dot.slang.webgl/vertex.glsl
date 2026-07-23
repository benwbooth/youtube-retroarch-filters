#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    float gamma;
    float shine;
    float blend;
    float soft;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 pixel_no;
out vec4 c00_10;
out vec4 c20_01;
out vec4 c21_02;
out vec4 c12_22;
out vec2 c11;
out vec4 c00_01;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    pixel_no = vTexCoord * global.OriginalSize.xy;
    vec2 d = global.OriginalSize.zw;
    c00_10 = vec4((pixel_no + (vec2(-1.0) * global.soft)) * d, (pixel_no + (vec2(0.0, -1.0) * global.soft)) * d);
    c20_01 = vec4((pixel_no + (vec2(1.0, -1.0) * global.soft)) * d, (pixel_no + (vec2(-1.0, 0.0) * global.soft)) * d);
    c21_02 = vec4((pixel_no + (vec2(1.0, 0.0) * global.soft)) * d, (pixel_no + (vec2(-1.0, 1.0) * global.soft)) * d);
    c12_22 = vec4((pixel_no + (vec2(0.0, 1.0) * global.soft)) * d, (pixel_no + (vec2(1.0) * global.soft)) * d);
    c11 = pixel_no * d;
}

