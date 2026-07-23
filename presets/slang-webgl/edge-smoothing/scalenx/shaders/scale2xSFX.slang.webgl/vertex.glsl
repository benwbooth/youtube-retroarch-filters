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
    float YTR;
    float UTR;
    float VTR;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 texCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;
out vec4 t5;
vec3 thresh;

void main()
{
    thresh = vec3(params.YTR, params.UTR, params.VTR) / vec3(255.0);
    gl_Position = global.MVP * Position;
    texCoord = TexCoord;
    vec2 ps = vec2(params.SourceSize.z, params.SourceSize.w);
    float dx = ps.x;
    float dy = ps.y;
    t1 = texCoord.xxxy + vec4(-dx, 0.0, dx, -dy);
    t2 = texCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
    t3 = texCoord.xxxy + vec4(-dx, 0.0, dx, dy);
    t4 = texCoord.xyxy + vec4(0.0, (-2.0) * dy, (-2.0) * dx, 0.0);
    t5 = texCoord.xyxy + vec4(2.0 * dx, 0.0, 0.0, 2.0 * dy);
}

