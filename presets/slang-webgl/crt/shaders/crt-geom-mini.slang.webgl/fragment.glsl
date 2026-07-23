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
    highp float CURV;
    highp float scanlines;
    highp float MASK;
    highp float INTERL;
    highp float SAT;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float maskpos;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Warp(inout highp vec2 coord)
{
    highp vec2 CURVATURE_DISTORTION = vec2(0.119999997317790985107421875, 0.25);
    highp vec2 barrelScale = vec2(0.9700000286102294921875, 0.944999992847442626953125);
    coord -= vec2(0.5);
    highp float rsq = (coord.x * coord.x) + (coord.y * coord.y);
    coord += (coord * (CURVATURE_DISTORTION * rsq));
    coord *= barrelScale;
    bool _55 = abs(coord.x) >= 0.5;
    bool _63;
    if (!_55)
    {
        _63 = abs(coord.y) >= 0.5;
    }
    else
    {
        _63 = _55;
    }
    if (_63)
    {
        coord = vec2(-1.0);
    }
    else
    {
        coord += vec2(0.5);
    }
    return coord;
}

void main()
{
    highp vec3 res = vec3(0.0);
    highp vec2 dx = vec2(params.SourceSize.z * 0.5, 0.0);
    highp vec2 pos;
    highp vec2 corn;
    if (params.CURV == 1.0)
    {
        highp vec2 param = vTexCoord;
        highp vec2 _104 = Warp(param);
        pos = _104;
        corn = min(pos, vec2(1.0) - pos);
        corn.x = 9.9999997473787516355514526367188e-05 / corn.x;
    }
    else
    {
        pos = vTexCoord;
    }
    highp vec2 xy = pos;
    xy -= (dx * 2.0);
    highp vec2 near = floor(pos * params.SourceSize.xy) + vec2(0.5);
    highp vec2 f = (pos * params.SourceSize.xy) - near;
    xy.y = (near.y + (((((16.0 * f.y) * f.y) * f.y) * f.y) * f.y)) * params.SourceSize.w;
    res += (texture(Source, xy).xyz * (-1.60000002384185791015625));
    res += (texture(Source, xy + (dx * 2.0)).xyz * 3.2999999523162841796875);
    res += (texture(Source, xy + (dx * 3.0)).xyz * 5.599999904632568359375);
    res += (texture(Source, xy + (dx * 4.0)).xyz * (-1.5));
    res /= vec3(5.80000019073486328125);
    highp float a = dot(vec3(0.25), res);
    highp float s = mix(params.scanlines, params.scanlines * 0.60000002384185791015625, a);
    highp float texsize = 1.0;
    highp float fp = 0.25;
    if (params.OriginalSize.y > 400.0)
    {
        texsize = 0.5;
    }
    bool _244 = params.INTERL == 1.0;
    bool _250;
    if (_244)
    {
        _250 = params.OriginalSize.y > 400.0;
    }
    else
    {
        _250 = _244;
    }
    if (_250)
    {
        highp float _260;
        if (mod(float(params.FrameCount), 2.0) < 1.0)
        {
            _260 = 0.5 + fp;
        }
        else
        {
            _260 = fp;
        }
        fp = _260;
    }
    highp float scan = ((s * sin((((pos.y * params.SourceSize.y) * texsize) - fp) * 6.28318500518798828125)) + 1.0) - s;
    highp float mask = ((params.MASK * sin(maskpos)) + 1.0) - params.MASK;
    res *= (scan * mask);
    res *= mix(1.4500000476837158203125, 1.0499999523162841796875, a);
    highp float l = dot(vec3(0.2899999916553497314453125, 0.60000002384185791015625, 0.10999999940395355224609375), res);
    res = mix(vec3(l), res, vec3(params.SAT));
    res = clamp(res, vec3(0.0), vec3(1.0));
    bool _332 = corn.y <= corn.x;
    bool _338;
    if (_332)
    {
        _338 = params.CURV == 1.0;
    }
    else
    {
        _338 = _332;
    }
    bool _351;
    if (!_338)
    {
        bool _344 = corn.x < 9.9999997473787516355514526367188e-05;
        bool _350;
        if (_344)
        {
            _350 = params.CURV == 1.0;
        }
        else
        {
            _350 = _344;
        }
        _351 = _350;
    }
    else
    {
        _351 = _338;
    }
    if (_351)
    {
        res = vec3(0.0);
    }
    highp vec3 _357 = sqrt(res);
    FragColor.x = _357.x;
    FragColor.y = _357.y;
    FragColor.z = _357.z;
}

