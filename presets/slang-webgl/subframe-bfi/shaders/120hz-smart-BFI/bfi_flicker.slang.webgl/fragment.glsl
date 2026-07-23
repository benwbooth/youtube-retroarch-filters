#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 FinalViewportSize;
    uint FrameCount;
    uint FrameDirection;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    uint Rotation;
};

uniform UBO global;

struct Push
{
    highp float debug_toggle;
};

uniform Push params;

uniform highp sampler2D bfiRefPass;
uniform highp sampler2D calcPass;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int debug;

void main()
{
    debug = int(params.debug_toggle);
    highp vec3 img = texture(bfiRefPass, vTexCoord).xyz;
    highp vec4 _47;
    if (global.TotalSubFrames < 2u)
    {
        _47 = vec4(1.0);
    }
    else
    {
        _47 = texture(calcPass, vec2(0.5));
    }
    highp vec4 calc = _47;
    FragColor = vec4(img * calc.z, 1.0);
    if (debug == 1)
    {
        highp vec3 _79 = calc.xxx / vec3(3600.0);
        FragColor.x = _79.x;
        FragColor.y = _79.y;
        FragColor.z = _79.z;
    }
    if (debug == 2)
    {
        FragColor.x = calc.yyy.x;
        FragColor.y = calc.yyy.y;
        FragColor.z = calc.yyy.z;
    }
    if (debug == 3)
    {
        FragColor.x = calc.zzz.x;
        FragColor.y = calc.zzz.y;
        FragColor.z = calc.zzz.z;
    }
    if (debug == 4)
    {
        FragColor.x = calc.www.x;
        FragColor.y = calc.www.y;
        FragColor.z = calc.www.z;
    }
}

