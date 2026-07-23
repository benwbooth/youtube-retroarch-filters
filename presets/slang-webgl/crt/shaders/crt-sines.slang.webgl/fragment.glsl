#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float beam_max;
    highp float beam_min;
    highp float scan_max;
    highp float scan_min;
    highp float CURVATURE_X;
    highp float CURVATURE_Y;
    highp float CURVATURE_SCALE;
    highp float u_vignette;
    highp float MSK_BRI;
    highp float mask_type;
    highp float boost_bright;
    highp float boost_dark;
    highp float glow_str;
    highp float color_sat;
    highp float deconv;
    highp float glass_refl;
    highp float MSK_WIDTH;
    highp float MSK_HEIGHT;
    highp float MSK_STAG;
    highp float glass_refl_pos;
    highp float profiler;
    highp float crt_colors;
    highp float filt;
    highp float corner_cut;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 invDims;
in highp vec2 vTexCoord;
in highp vec2 maskpos;
layout(location = 0) out highp vec4 FragColor;
highp mat3 crt;
highp float kernel[5];

highp vec2 applyCurvature(highp vec2 uv)
{
    highp vec2 p = (uv * 2.0) - vec2(1.0);
    highp vec2 original = p;
    p.x += (((original.y * original.y) * original.x) * params.CURVATURE_X);
    p.y += (((original.x * original.x) * original.y) * params.CURVATURE_Y);
    highp float r = dot(original, original);
    p *= (1.0 - (params.CURVATURE_SCALE * 0.100000001490116119384765625));
    return (p * 0.5) + vec2(0.5);
}

highp vec3 mask(highp vec2 maskpos_1)
{
    int m = int(mod(floor(maskpos_1.x) + (mod(floor(maskpos_1.y), 2.0) * params.MSK_STAG), (params.mask_type == 1.0) ? 3.0 : 2.0));
    highp vec3 _213;
    if (m == 0)
    {
        _213 = vec3(params.MSK_BRI);
    }
    else
    {
        _213 = vec3(1.0);
    }
    highp vec3 mask_ = _213;
    return mask_;
}

highp vec3 glow(highp vec2 uv)
{
    highp vec3 final = vec3(0.0);
    for (int x = -2; x < 3; x++)
    {
        for (int y = -1; y < 2; y++)
        {
            highp float w = kernel[x + 2] + kernel[y + 2];
            highp float n = float(x);
            highp float a = float(y);
            final += (texture(Source, uv + (invDims * vec2(n, a * 1.25))).xyz * w);
        }
    }
    return final / vec3(1.875);
}

void main()
{
    crt = mat3(vec3(1.0499999523162841796875, 0.100000001490116119384765625, -0.100000001490116119384765625), vec3(-0.0500000007450580596923828125, 0.89999997615814208984375, 0.0), vec3(0.0500000007450580596923828125, 0.0, 1.10000002384185791015625));
    kernel = float[](0.0625, 0.25, 0.375, 0.25, 0.0625);
    highp vec2 param = vTexCoord;
    highp vec2 uv = applyCurvature(param);
    highp vec2 p = uv * global.SourceSize.xy;
    highp float scanpos = p.y;
    highp vec2 i = floor(p) + vec2(0.5);
    highp float y = p.y - i.y;
    highp float x = fract(p.x) - ((params.filt != 0.0) ? 0.5 : 0.0);
    highp float sig = sign(x);
    highp float _272;
    if (params.filt == 0.0)
    {
        _272 = (i.x + ((x * x) * (2.0 - x))) * invDims.x;
    }
    else
    {
        highp float _292;
        if (params.filt == 1.0)
        {
            _292 = (i.x + (((sig * 2.0) * x) * x)) * invDims.x;
        }
        else
        {
            _292 = (i.x + (((4.0 * x) * x) * x)) * invDims.x;
        }
        _272 = _292;
    }
    p.x = _272;
    p.y = (i.y + (((((16.0 * y) * y) * y) * y) * y)) * invDims.y;
    highp vec3 colour = texture(Source, p).xyz;
    if (params.deconv == 1.0)
    {
        colour.x = texture(Source, p + vec2(0.001000000047497451305389404296875, 0.0)).x;
        colour.z = texture(Source, p - vec2(0.001000000047497451305389404296875, 0.0)).z;
    }
    colour *= 0.949999988079071044921875;
    if (params.crt_colors == 1.0)
    {
        colour *= crt;
        colour = clamp(colour, vec3(0.0), vec3(1.0));
    }
    highp float glass = (pow(1.0 - distance(uv, vec2(params.glass_refl_pos)), 6.0) * params.glass_refl) / 10.0;
    colour += vec3(glass);
    highp float _407;
    if (params.profiler == 0.0)
    {
        _407 = max(max(colour.x, colour.y), colour.z);
    }
    else
    {
        _407 = dot(vec3(0.300000011920928955078125), colour);
    }
    highp float l = _407;
    highp float beam = mix(params.beam_min, params.beam_max, l);
    highp float scan = mix(params.scan_min, params.scan_max, l);
    colour *= exp((((-beam) * y) * y) * scan);
    highp vec2 param_1 = maskpos;
    colour *= mix(mask(param_1), vec3(params.boost_bright), vec3(l * 0.5));
    colour *= mix(vec3(params.boost_dark), vec3(1.0), vec3(l));
    colour = sqrt(colour);
    highp vec2 param_2 = p;
    colour += (glow(param_2) * params.glow_str);
    highp float dist = distance(uv, vec2(0.5));
    highp float vig = 1.0 - (params.u_vignette * dist);
    colour *= vig;
    highp vec3 gray = vec3(dot(vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625), colour));
    colour = mix(gray, colour, vec3(params.color_sat));
    if ((params.corner_cut == 1.0) && (dist > 0.699999988079071044921875))
    {
        colour *= 0.0;
    }
    FragColor.x = colour.x;
    FragColor.y = colour.y;
    FragColor.z = colour.z;
}

