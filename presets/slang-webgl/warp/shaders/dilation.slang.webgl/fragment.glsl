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
    highp float DILATION_STRENGTH;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec3 B = texture(Source, t2.yw).xyz;
    highp vec3 D = texture(Source, t3.xw).xyz;
    highp vec3 E = texture(Source, t3.yw).xyz;
    highp vec3 F = texture(Source, t3.zw).xyz;
    highp vec3 H = texture(Source, t4.yw).xyz;
    highp vec4 b = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625) * mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
    highp float e = dot(E, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp float di = max(max(b.x, b.y), max(b.z, max(b.w, e)));
    highp vec3 _109;
    if (di == b.x)
    {
        _109 = B;
    }
    else
    {
        highp vec3 _118;
        if (di == b.y)
        {
            _118 = D;
        }
        else
        {
            highp vec3 _127;
            if (di == b.z)
            {
                _127 = H;
            }
            else
            {
                bvec3 _139 = bvec3(di == b.w);
                _127 = vec3(_139.x ? F.x : E.x, _139.y ? F.y : E.y, _139.z ? F.z : E.z);
            }
            _118 = _127;
        }
        _109 = _118;
    }
    highp vec3 color = _109;
    color = mix(E, color, vec3(params.DILATION_STRENGTH));
    FragColor = vec4(color, 1.0);
}

