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
    float CONTRAST;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;
out vec4 t5;
out vec4 t6;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 ps = params.SourceSize.zw;
    float dx = 0.5 * ps.x;
    float dy = 0.5 * ps.y;
    float sx = 0.5 * dx;
    float sy = 0.5 * dy;
    t1 = vec4(vTexCoord.xyxy) + vec4(-dx, 0.0, 0.0, -dy);
    t2 = vec4(vTexCoord.xyxy) + vec4(dx, 0.0, 0.0, dy);
    t3 = vec4(vTexCoord.xyxy) + vec4(-sx, 0.0, 0.0, -sy);
    t4 = vec4(vTexCoord.xyxy) + vec4(sx, 0.0, 0.0, sy);
    t5 = vec4(vTexCoord.xyxy) + vec4(-sx, sy, sx, -sy);
    t6 = vec4(vTexCoord.xyxy) + vec4(-sx, -sy, sx, sy);
}

