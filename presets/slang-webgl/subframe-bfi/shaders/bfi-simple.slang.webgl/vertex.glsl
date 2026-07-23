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
    uint CurrentSubFrame;
    uint TotalSubFrames;
    float bfi_mode;
    float bfidummy0;
    float bfidummy1;
    float bfidummy2;
    float bfidummy3;
    float bfidummy4;
    float bfidummy5;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 bfi;
int mode;

void main()
{
    mode = int(params.bfi_mode);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    switch (mode)
    {
        case 0:
        {
            bfi = vec4(1.0);
            break;
        }
        case 1:
        {
            bfi = vec4(mod(float((params.FrameCount * params.TotalSubFrames) + params.CurrentSubFrame), 2.0));
            break;
        }
        case 2:
        {
            bfi = vec4(bvec4(params.CurrentSubFrame == 1u));
            break;
        }
        case 3:
        {
            bvec4 _89 = bvec4(params.CurrentSubFrame == params.TotalSubFrames);
            bfi = vec4(_89.x ? vec4(0.0).x : vec4(1.0).x, _89.y ? vec4(0.0).y : vec4(1.0).y, _89.z ? vec4(0.0).z : vec4(1.0).z, _89.w ? vec4(0.0).w : vec4(1.0).w);
            break;
        }
        case 4:
        {
            bfi = vec4(1.0 - (float(params.CurrentSubFrame - 1u) / float(params.TotalSubFrames)));
            break;
        }
        case 5:
        {
            bfi = vec4(bvec4(float(params.CurrentSubFrame) > (0.5 * float(params.TotalSubFrames))));
            break;
        }
    }
}

