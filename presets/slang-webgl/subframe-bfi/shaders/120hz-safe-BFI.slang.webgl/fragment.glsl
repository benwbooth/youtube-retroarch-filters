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
    highp float deadline;
    highp float debug_toggle;
};

uniform Push params;

uniform highp sampler2D PassFeedback0;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
bool debug;

void main()
{
    debug = params.debug_toggle != 0.0;
    highp float cadence = texture(PassFeedback0, vec2(0.5)).w;
    highp float timer = mod(float(global.FrameCount), 3600.0 * params.deadline);
    highp float _54;
    if (int(timer) == 0)
    {
        _54 = float(!(cadence != 0.0));
    }
    else
    {
        _54 = cadence;
    }
    cadence = _54;
    highp float bfiTick = clamp(float(global.CurrentSubFrame - 1u), 0.0, 1.0);
    highp float _75;
    if (cadence != 0.0)
    {
        _75 = bfiTick;
    }
    else
    {
        _75 = float(!(bfiTick != 0.0));
    }
    bfiTick = _75;
    highp vec3 img = texture(Source, vTexCoord).xyz;
    highp vec3 _99 = img * bfiTick;
    FragColor.x = _99.x;
    FragColor.y = _99.y;
    FragColor.z = _99.z;
    FragColor.w = cadence;
    if (debug)
    {
        highp vec4 _114 = FragColor;
        FragColor.x = _114.www.x;
        FragColor.y = _114.www.y;
        FragColor.z = _114.www.z;
    }
}

