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
    highp float bordersize;
    highp float bordercolor;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 sindenBorder;
in highp vec4 borderCol;
int col;

void main()
{
    col = int(params.bordercolor);
    bool _34 = vTexCoord.x < sindenBorder.x;
    bool _44;
    if (!_34)
    {
        _44 = vTexCoord.x > sindenBorder.y;
    }
    else
    {
        _44 = _34;
    }
    bool _54;
    if (!_44)
    {
        _54 = vTexCoord.y < sindenBorder.z;
    }
    else
    {
        _54 = _44;
    }
    bool _64;
    if (!_54)
    {
        _64 = vTexCoord.y > sindenBorder.w;
    }
    else
    {
        _64 = _54;
    }
    highp vec4 _66;
    if (_64)
    {
        _66 = borderCol;
    }
    else
    {
        _66 = texture(Source, vTexCoord);
    }
    FragColor = _66;
}

