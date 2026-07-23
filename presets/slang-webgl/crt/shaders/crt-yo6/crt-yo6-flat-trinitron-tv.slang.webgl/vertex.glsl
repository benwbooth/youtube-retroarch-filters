#version 300 es

const vec4 _117[13] = vec4[](vec4(2.0, 3.0, 0.0, 0.0), vec4(3.0, 4.0, 1.0, 3.0), vec4(3.0, 5.0, 1.0, 7.0), vec4(4.0, 6.0, 1.0, 12.0), vec4(5.0, 7.0, 1.0, 18.0), vec4(5.0, 8.0, 1.0, 25.0), vec4(6.0, 9.0, 2.0, 33.0), vec4(7.0, 10.0, 2.0, 42.0), vec4(7.0, 11.0, 2.0, 52.0), vec4(8.0, 12.0, 2.0, 63.0), vec4(9.0, 13.0, 3.0, 75.0), vec4(9.0, 14.0, 3.0, 88.0), vec4(10.0, 15.0, 3.0, 102.0));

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
    float TVL;
    float VSIZE;
    float VZOOM;
    float VOFF;
    float VOFFC;
    float GAMMA;
};

uniform Push params;

out vec2 vXY;
layout(location = 1) in vec2 TexCoord;
out vec4 patNFO;
out vec4 crtSize;
out float vOff;
layout(location = 0) in vec4 Position;

void main()
{
    float _23;
    if (int(params.VSIZE) <= 0)
    {
        _23 = params.SourceSize.y;
    }
    else
    {
        _23 = params.VSIZE;
    }
    float vsize = _23;
    float _39;
    if (int(params.TVL) <= 0)
    {
        _39 = vsize * 2.0;
    }
    else
    {
        _39 = params.TVL;
    }
    float tvl = _39;
    vec2 crt_sz = vec2(tvl, vsize);
    int zoom = int(params.VZOOM) - 3;
    if (zoom < 0)
    {
        zoom = 0;
        for (int level = 1; level < 13; level++)
        {
            vec2 out_sz = _117[level].xy * crt_sz;
            bool _133 = out_sz.x > params.OutputSize.x;
            bool _142;
            if (!_133)
            {
                _142 = out_sz.y > params.OutputSize.y;
            }
            else
            {
                _142 = _133;
            }
            if (_142)
            {
                break;
            }
            zoom = level;
        }
    }
    vec2 out_sz_1 = _117[zoom].xy * crt_sz;
    vXY = (TexCoord * params.OutputSize.xy) - floor((params.OutputSize.xy - out_sz_1) / vec2(2.0));
    patNFO = _117[zoom];
    crtSize = vec4(out_sz_1, crt_sz);
    float _200;
    if (int(params.VOFFC) == 1)
    {
        _200 = floor((params.SourceSize.y - crt_sz.y) / 2.0);
    }
    else
    {
        _200 = 0.0;
    }
    vOff = params.VOFF + _200;
    gl_Position = global.MVP * Position;
}

