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
    float ScanlineWidth;
    float ScreenWidth;
    float ScreenHeight;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float Scale;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 ScreenSize = max(params.OutputSize.xy, vec2(params.ScreenWidth, params.ScreenHeight));
    bool _61 = params.SourceSize.x > ScreenSize.x;
    bool _70;
    if (!_61)
    {
        _70 = params.SourceSize.y > ScreenSize.y;
    }
    else
    {
        _70 = _61;
    }
    if (_70)
    {
        Scale = 1.0;
    }
    else
    {
        float ScaleFactor = 2.0;
        for (;;)
        {
            bool _90 = (params.SourceSize.x * ScaleFactor) <= ScreenSize.x;
            bool _100;
            if (_90)
            {
                _100 = (params.SourceSize.y * ScaleFactor) <= ScreenSize.y;
            }
            else
            {
                _100 = _90;
            }
            if (_100)
            {
                ScaleFactor += 1.0;
                continue;
            }
            else
            {
                break;
            }
        }
        Scale = ScaleFactor - 1.0;
    }
}

