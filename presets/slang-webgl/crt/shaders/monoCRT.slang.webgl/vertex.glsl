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
    float scanMax;
    float horzSharp;
    float brightBoost;
    float gammaIn;
    float gammaOut;
    float monoColParam;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec3 monoCol;
out vec2 scale;
int horzSharp;

void main()
{
    horzSharp = int(params.horzSharp);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord + vec2(0.00999999977648258209228515625, 0.0);
    int monoColSel = int(params.monoColParam);
    if (monoColSel == 1)
    {
        monoCol = vec3(0.97647058963775634765625, 0.5137255191802978515625, 0.0);
    }
    else
    {
        if (monoColSel == 2)
        {
            monoCol = vec3(0.980392158031463623046875, 0.607843101024627685546875, 0.4117647111415863037109375);
        }
        else
        {
            if (monoColSel == 3)
            {
                monoCol = vec3(0.4470588266849517822265625, 0.933332979679107666015625, 0.007843130268156528472900390625);
            }
            else
            {
                if (monoColSel == 4)
                {
                    monoCol = vec3(0.0, 0.933332979679107666015625, 0.4117647111415863037109375);
                }
                else
                {
                    monoCol = vec3(1.0);
                }
            }
        }
    }
    scale = params.OutputSize.xy * params.SourceSize.zw;
}

