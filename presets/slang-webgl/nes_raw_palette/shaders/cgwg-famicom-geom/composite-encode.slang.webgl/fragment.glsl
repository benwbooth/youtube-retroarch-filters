#version 300 es
precision highp float;
precision highp int;

const float _64[8] = float[](0.3499999940395355224609375, 0.51800000667572021484375, 0.96200001239776611328125, 1.5499999523162841796875, 1.09399998188018798828125, 1.506000041961669921875, 1.96200001239776611328125, 1.96200001239776611328125);

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 c = texture(Source, vTexCoord);
    int color = int(floor((c.x * 15.0) + 0.5));
    int level = int(floor((c.y * 3.0) + 0.5));
    int emphasis = int(floor((c.z * 7.0) + 0.5));
    highp float lo_hi[2] = float[](_64[uint(level) + (4u * uint(uint(color) == 0u))], _64[uint(level) + (4u * uint(uint(color) < 13u))]);
    uint x = uint(floor((vTexCoord.x * params.SourceSize.x) * 2.0));
    uint y = uint(floor(vTexCoord.y * params.SourceSize.y));
    highp float frag[4];
    for (uint i = 0u; i < 4u; i++)
    {
        uint p = ((((x * 4u) + i) + (y * 4u)) + (params.FrameCount * 4u)) % 12u;
        highp float spot = lo_hi[uint((((uint(color) + p) + 8u) % 12u) < 6u)];
        bool _156 = (uint(emphasis) & 1u) == 1u;
        bool _164;
        if (_156)
        {
            _164 = (((12u + p) + 8u) % 12u) < 6u;
        }
        else
        {
            _164 = _156;
        }
        bool _180;
        if (!_164)
        {
            bool _171 = (uint(emphasis) & 2u) == 1u;
            bool _179;
            if (_171)
            {
                _179 = (((4u + p) + 8u) % 12u) < 6u;
            }
            else
            {
                _179 = _171;
            }
            _180 = _179;
        }
        else
        {
            _180 = _164;
        }
        bool _196;
        if (!_180)
        {
            bool _187 = (uint(emphasis) & 4u) == 1u;
            bool _195;
            if (_187)
            {
                _195 = (((8u + p) + 8u) % 12u) < 6u;
            }
            else
            {
                _195 = _187;
            }
            _196 = _195;
        }
        else
        {
            _196 = _180;
        }
        if (_196)
        {
            spot *= 0.745999991893768310546875;
        }
        frag[i] = spot;
    }
    FragColor = (vec4(frag[0], frag[1], frag[2], frag[3]) - vec4(0.261099994182586669921875)) / vec4(1.70089995861053466796875);
}

