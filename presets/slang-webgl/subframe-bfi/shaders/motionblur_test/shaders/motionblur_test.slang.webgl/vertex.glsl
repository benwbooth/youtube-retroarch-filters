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
    uint TotalSubFrames;
    uint CurrentSubFrame;
    vec4 FinalViewportSize;
    float inv_speed;
    float OriginalAspect;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 noSubCoord;
out vec2 fullSubCoord;
out vec2 halfSubCoord;
float speed;

void main()
{
    speed = float(params.FrameCount) * params.inv_speed;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    noSubCoord = (vTexCoord * params.OutputSize.xy) - vec2(ivec2(int(mod(speed * float(params.TotalSubFrames), params.OutputSize.x)), 100));
    fullSubCoord = (vTexCoord * params.OutputSize.xy) - vec2(ivec2(int(mod(((speed * float(params.TotalSubFrames)) + float(params.CurrentSubFrame)) - 1.0, params.OutputSize.x)), 400));
    halfSubCoord = (vTexCoord * params.OutputSize.xy) - vec2(ivec2(int(mod((speed * float(params.TotalSubFrames)) + float(int((float(params.CurrentSubFrame) - 1.0) / 2.0)), params.OutputSize.x)), 250));
}

