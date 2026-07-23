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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 c = texture(Source, t1.yw).xyz;
    highp vec3 final;
    if (params.SourceSize.x < 500.0)
    {
        final = c;
    }
    else
    {
        highp float fp = round(fract((0.5 * vTexCoord.x) * params.SourceSize.x));
        highp vec3 l = texture(Source, t1.xw).xyz;
        highp vec3 r = texture(Source, t1.zw).xyz;
        bool _71 = l.x == c.x;
        bool _80;
        if (!_71)
        {
            _80 = r.x == c.x;
        }
        else
        {
            _80 = _71;
        }
        bool _98;
        if (_80)
        {
            bool _88 = l.y == c.y;
            bool _97;
            if (!_88)
            {
                _97 = r.y == c.y;
            }
            else
            {
                _97 = _88;
            }
            _98 = _97;
        }
        else
        {
            _98 = _80;
        }
        bool _116;
        if (_98)
        {
            bool _106 = l.z == c.z;
            bool _115;
            if (!_106)
            {
                _115 = r.z == c.z;
            }
            else
            {
                _115 = _106;
            }
            _116 = _115;
        }
        else
        {
            _116 = _98;
        }
        highp vec3 _117;
        if (_116)
        {
            _117 = c;
        }
        else
        {
            highp vec3 _124;
            if (fp > 0.5)
            {
                _124 = mix(c, r, vec3(0.5));
            }
            else
            {
                _124 = mix(c, l, vec3(0.5));
            }
            _117 = _124;
        }
        final = _117;
    }
    FragColor = vec4(final, 1.0);
}

