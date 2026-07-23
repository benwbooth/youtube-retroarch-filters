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
    float RESOLUTION_X;
    float RESOLUTION_Y;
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
    float _25;
    if (params.RESOLUTION_X == 0.0)
    {
        _25 = params.SourceSize.x;
    }
    else
    {
        _25 = params.RESOLUTION_X;
    }
    float _41;
    if (params.RESOLUTION_Y == 0.0)
    {
        _41 = params.SourceSize.y;
    }
    else
    {
        _41 = params.RESOLUTION_Y;
    }
    vec2 ps = vec2(1.0 / _25, 1.0 / _41);
    float dx = ps.x;
    float dy = ps.y;
    float sx = ps.x * 0.5;
    float sy = ps.y * 0.5;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    t1 = vec4(vTexCoord.xyxy) + vec4(-dx, -dy, dx, -dy);
    t2 = vec4(vTexCoord.xyxy) + vec4(dx, dy, -dx, dy);
    t3 = vec4(vTexCoord.xyxy) + vec4(-sx, -sy, sx, -sy);
    t4 = vec4(vTexCoord.xyxy) + vec4(sx, sy, -sx, sy);
    t5 = vec4(vTexCoord.xyxy) + vec4(-dx, 0.0, dx, 0.0);
    t6 = vec4(vTexCoord.xyxy) + vec4(0.0, -dy, 0.0, dy);
}

