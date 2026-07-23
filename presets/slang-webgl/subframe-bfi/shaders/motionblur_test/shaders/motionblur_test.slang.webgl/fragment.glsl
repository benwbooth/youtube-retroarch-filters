#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    uint TotalSubFrames;
    uint CurrentSubFrame;
    highp vec4 FinalViewportSize;
    highp float inv_speed;
    highp float OriginalAspect;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D base;
uniform highp sampler2D twoSub;
uniform highp sampler2D threeSub;
uniform highp sampler2D fourSub;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 noSubCoord;
in highp vec2 fullSubCoord;
in highp vec2 halfSubCoord;
highp float speed;

void main()
{
    speed = float(params.FrameCount) * params.inv_speed;
    FragColor = texture(Source, vTexCoord);
    if (params.TotalSubFrames == 2u)
    {
        FragColor = vec4(0.0);
        highp vec4 invader60 = texelFetch(base, ivec2(noSubCoord), 0);
        FragColor = mix(FragColor, invader60, vec4(invader60.w));
        highp vec4 invader120 = texelFetch(twoSub, ivec2(fullSubCoord), 0);
        FragColor = mix(FragColor, invader120, vec4(invader120.w));
    }
    else
    {
        if (params.TotalSubFrames == 3u)
        {
            FragColor = vec4(0.0);
            highp vec4 invader60_1 = texelFetch(base, ivec2(noSubCoord), 0);
            FragColor = mix(FragColor, invader60_1, vec4(invader60_1.w));
            highp vec4 invader180 = texelFetch(threeSub, ivec2(fullSubCoord), 0);
            FragColor = mix(FragColor, invader180, vec4(invader180.w));
        }
        else
        {
            if (params.TotalSubFrames == 4u)
            {
                FragColor = vec4(0.0);
                highp vec4 invader60_2 = texelFetch(base, ivec2(noSubCoord), 0);
                FragColor = mix(FragColor, invader60_2, vec4(invader60_2.w));
                highp vec4 invader120_1 = texelFetch(twoSub, ivec2(halfSubCoord), 0);
                FragColor = mix(FragColor, invader120_1, vec4(invader120_1.w));
                highp vec4 invader240 = texelFetch(fourSub, ivec2(fullSubCoord), 0);
                FragColor = mix(FragColor, invader240, vec4(invader240.w));
            }
            else
            {
                return;
            }
        }
    }
}

