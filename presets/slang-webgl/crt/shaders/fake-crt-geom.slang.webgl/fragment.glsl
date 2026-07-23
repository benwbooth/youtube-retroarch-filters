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
    highp float warpx;
    highp float warpy;
    highp float a_vignette;
    highp float a_vigstr;
    highp float a_col_temp;
    highp float a_sat;
    highp float a_boostd;
    highp float a_boostb;
    highp float a_interlace;
    highp float scanl;
    highp float scanh;
    highp float a_MASK;
    highp float a_MSIZE;
    highp float a_MTYPE;
    highp float a_corner;
    highp float bsmooth;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 ps;
in highp float maskpos;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.warpx), 1.0 + ((pos.x * pos.x) * params.warpy));
    pos = (pos * 0.5) + vec2(0.5);
    return pos;
}

highp float corner(inout highp vec2 coord)
{
    coord = min(coord, vec2(1.0) - coord);
    highp vec2 cdist = vec2(params.a_corner);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * params.bsmooth, 0.0, 1.0);
}

void main()
{
    highp vec2 param = vTexCoord * (params.SourceSize.xy / params.OriginalSize.xy);
    highp vec2 _112 = Warp(param);
    highp vec2 pos = _112;
    highp vec2 cpos = pos;
    pos /= (params.SourceSize.xy / params.OriginalSize.xy);
    highp vec2 ogl2pos = pos * params.SourceSize.xy;
    highp vec2 ratio_scale = ogl2pos - vec2(0.5);
    highp vec2 uv_ratio = fract(ratio_scale);
    highp vec2 xy = (floor(ratio_scale) + vec2(0.5)) * ps;
    highp vec4 coeffs = vec4(1.0 + uv_ratio.x, uv_ratio.x, 1.0 - uv_ratio.x, 2.0 - uv_ratio.x) * 3.1415920257568359375;
    coeffs = max(abs(coeffs), vec4(9.9999997473787516355514526367188e-06));
    coeffs = ((sin(coeffs) * 2.0) * sin(coeffs * 0.5)) / (coeffs * coeffs);
    coeffs /= vec4(dot(coeffs, vec4(1.0)));
    highp vec4 c0 = texture(Source, xy + vec2(-ps.x, 0.0));
    highp vec4 c1 = texture(Source, xy + vec2(0.0));
    highp vec4 c2 = texture(Source, xy + vec2(ps.x, 0.0));
    highp vec4 c3 = texture(Source, xy + vec2(2.0 * ps.x, 0.0));
    highp vec4 res = clamp(mat4(vec4(c0), vec4(c1), vec4(c2), vec4(c3)) * coeffs, vec4(0.0), vec4(1.0));
    highp float w = dot(vec3(0.3300000131130218505859375), res.xyz);
    highp vec4 _271 = res;
    highp vec3 _273 = _271.xyz * vec3(1.0 + params.a_col_temp, 1.0 - (params.a_col_temp * 0.20000000298023223876953125), 1.0 - params.a_col_temp);
    res.x = _273.x;
    res.y = _273.y;
    res.z = _273.z;
    highp float scan = mix(params.scanl, params.scanh, w);
    highp float sz = 1.0;
    highp float m_m = maskpos;
    if (params.a_MTYPE == 1.0)
    {
        sz = 0.6665999889373779296875;
    }
    if (params.a_MTYPE == 2.0)
    {
        m_m = (ogl2pos.x * 2.0) * 3.1415920257568359375;
    }
    res *= (((params.a_MASK * sin(m_m * sz)) + 1.0) - params.a_MASK);
    highp float vig = 0.0;
    if (params.a_vignette == 1.0)
    {
        vig = cpos.x - 0.5;
        vig = (vig * vig) * params.a_vigstr;
    }
    if (params.OriginalSize.y > 400.0)
    {
        ogl2pos /= vec2(2.0);
        bool _357 = mod(float(params.FrameCount), 2.0) > 0.0;
        bool _364;
        if (_357)
        {
            _364 = params.a_interlace == 1.0;
        }
        else
        {
            _364 = _357;
        }
        if (_364)
        {
            ogl2pos += vec2(0.5);
        }
    }
    res *= (((scan + vig) * sin(((ogl2pos.y + 0.25) * 2.0) * 3.1415920257568359375)) + ((1.0 - scan) - vig));
    highp float l = dot(res.xyz, vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625));
    highp vec4 _398 = res;
    highp vec3 _404 = mix(vec3(l), _398.xyz, vec3(params.a_sat));
    res.x = _404.x;
    res.y = _404.y;
    res.z = _404.z;
    res *= mix(params.a_boostd, params.a_boostb, l);
    highp vec2 param_1 = cpos;
    highp float _428 = corner(param_1);
    highp vec3 _429 = sqrt(res.xyz) * _428;
    FragColor.x = _429.x;
    FragColor.y = _429.y;
    FragColor.z = _429.z;
}

