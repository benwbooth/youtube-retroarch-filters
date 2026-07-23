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
    float USE_DYNAMIC_SHARPNESS;
    float USE_SHARPENING_BIAS;
    float DYNAMIC_SHARPNESS_MIN;
    float DYNAMIC_SHARPNESS_MAX;
    float STATIC_SHARPNESS;
    float DDT_THRESHOLD;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec2 loc;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    vec2 ps = vec2(params.SourceSize.z, params.SourceSize.w);
    float dx = ps.x;
    float dy = ps.y;
    vec2 _61 = vec2(dx, 0.0);
    t1.x = _61.x;
    t1.y = _61.y;
    vec2 _68 = vec2(0.0, dy);
    t1.z = _68.x;
    t1.w = _68.y;
    loc = vTexCoord * params.SourceSize.xy;
}

