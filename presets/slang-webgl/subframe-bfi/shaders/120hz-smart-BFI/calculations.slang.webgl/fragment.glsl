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
};

uniform Push params;

uniform highp sampler2D calcPassFeedback;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    if (global.TotalSubFrames < 2u)
    {
        return;
    }
    else
    {
        highp vec4 stored = texture(calcPassFeedback, vec2(0.5));
        highp float counter = stored.x;
        highp float cadence = stored.y;
        highp float rollover = 3600.0 * params.deadline;
        highp vec3 img = texture(Source, vTexCoord, 9.0).xyz;
        highp float luma = dot(img, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
        bool _75 = luma < 0.0500000007450580596923828125;
        bool _82;
        if (_75)
        {
            _82 = counter > (0.5 * rollover);
        }
        else
        {
            _82 = _75;
        }
        counter = _82 ? 0.0 : counter;
        counter = mod(counter, rollover);
        highp float _93;
        if (int(counter) < 1)
        {
            _93 = float(!(cadence != 0.0));
        }
        else
        {
            _93 = cadence;
        }
        cadence = _93;
        highp float flickerTicker = clamp(float(global.CurrentSubFrame - 1u), 0.0, 1.0);
        highp float _113;
        if (cadence != 0.0)
        {
            _113 = flickerTicker;
        }
        else
        {
            _113 = float(!(flickerTicker != 0.0));
        }
        flickerTicker = _113;
        counter += 1.0;
        FragColor.x = counter;
        FragColor.y = cadence;
        FragColor.z = flickerTicker;
        FragColor.w = luma;
    }
}

