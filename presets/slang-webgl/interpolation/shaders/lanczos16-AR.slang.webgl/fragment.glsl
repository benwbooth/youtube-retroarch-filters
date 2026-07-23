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
    highp float AR_STRENGTH;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 l(highp vec4 x)
{
    highp float _22;
    if (x.x == 0.0)
    {
        _22 = 4.93480205535888671875;
    }
    else
    {
        _22 = (sin(x.x * 1.57079637050628662109375) * sin(x.x * 3.1415927410125732421875)) / (x.x * x.x);
    }
    highp vec4 res;
    res.x = _22;
    highp float _50;
    if (x.y == 0.0)
    {
        _50 = 4.93480205535888671875;
    }
    else
    {
        _50 = (sin(x.y * 1.57079637050628662109375) * sin(x.y * 3.1415927410125732421875)) / (x.y * x.y);
    }
    res.y = _50;
    highp float _75;
    if (x.z == 0.0)
    {
        _75 = 4.93480205535888671875;
    }
    else
    {
        _75 = (sin(x.z * 1.57079637050628662109375) * sin(x.z * 3.1415927410125732421875)) / (x.z * x.z);
    }
    res.z = _75;
    highp float _100;
    if (x.w == 0.0)
    {
        _100 = 4.93480205535888671875;
    }
    else
    {
        _100 = (sin(x.w * 1.57079637050628662109375) * sin(x.w * 3.1415927410125732421875)) / (x.w * x.w);
    }
    res.w = _100;
    return res;
}

void main()
{
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 tex = (vTexCoord * params.SourceSize.xy) - vec2(0.5);
    highp vec2 fraction = fract(tex);
    highp vec4 param = vec4(1.0 + fraction.x, fraction.x, 1.0 - fraction.x, 2.0 - fraction.x);
    highp vec4 abcd = l(param);
    highp vec4 param_1 = vec4(1.0 + fraction.y, fraction.y, 1.0 - fraction.y, 2.0 - fraction.y);
    highp vec4 pqrs = l(param_1);
    highp vec2 base = (floor(tex) + vec2(0.5)) * ps;
    highp vec3 c00 = texture(Source, base + vec2(-ps.x, -ps.y)).xyz;
    highp vec3 c10 = texture(Source, base + vec2(0.0, -ps.y)).xyz;
    highp vec3 c20 = texture(Source, base + vec2(ps.x, -ps.y)).xyz;
    highp vec3 c30 = texture(Source, base + vec2(2.0 * ps.x, -ps.y)).xyz;
    highp vec3 c01 = texture(Source, base + vec2(-ps.x, 0.0)).xyz;
    highp vec3 c11 = texture(Source, base + vec2(0.0)).xyz;
    highp vec3 c21 = texture(Source, base + vec2(ps.x, 0.0)).xyz;
    highp vec3 c31 = texture(Source, base + vec2(2.0 * ps.x, 0.0)).xyz;
    highp vec3 c02 = texture(Source, base + vec2(-ps.x, ps.y)).xyz;
    highp vec3 c12 = texture(Source, base + vec2(0.0, ps.y)).xyz;
    highp vec3 c22 = texture(Source, base + vec2(ps.x, ps.y)).xyz;
    highp vec3 c32 = texture(Source, base + vec2(2.0 * ps.x, ps.y)).xyz;
    highp vec3 c03 = texture(Source, base + vec2(-ps.x, 2.0 * ps.y)).xyz;
    highp vec3 c13 = texture(Source, base + vec2(0.0, 2.0 * ps.y)).xyz;
    highp vec3 c23 = texture(Source, base + vec2(ps.x, 2.0 * ps.y)).xyz;
    highp vec3 c33 = texture(Source, base + vec2(2.0 * ps.x, 2.0 * ps.y)).xyz;
    highp mat4x3 pix;
    pix[0] = mat4x3(vec3(-c00), vec3(c10), vec3(c20), vec3(-c30)) * abcd;
    pix[1] = mat4x3(vec3(c01), vec3(c11), vec3(c21), vec3(c31)) * abcd;
    pix[2] = mat4x3(vec3(c02), vec3(c12), vec3(c22), vec3(c32)) * abcd;
    pix[3] = mat4x3(vec3(-c03), vec3(c13), vec3(c23), vec3(-c33)) * abcd;
    highp float sumx = dot(abcd, vec4(1.0));
    highp float sumy = dot(pqrs, vec4(1.0));
    highp float denom = (sumx * sumy) - ((2.0 * (abcd.x + abcd.w)) * (pqrs.x + pqrs.w));
    highp vec3 col_tmp = (pix * pqrs) / vec3(max(denom, 9.9999999392252902907785028219223e-09));
    highp vec3 cmin = min(min(min(c00, c01), min(c02, c03)), min(min(c10, c11), min(c12, c13)));
    cmin = min(cmin, min(min(c20, c21), min(c22, c23)));
    cmin = min(cmin, min(min(c30, c31), min(c32, c33)));
    highp vec3 cmax = max(max(max(c00, c01), max(c02, c03)), max(max(c10, c11), max(c12, c13)));
    cmax = max(cmax, max(max(c20, c21), max(c22, c23)));
    cmax = max(cmax, max(max(c30, c31), max(c32, c33)));
    col_tmp = mix(col_tmp, clamp(col_tmp, cmin, cmax), vec3(clamp(params.AR_STRENGTH, 0.0, 1.0)));
    FragColor = vec4(col_tmp, 1.0);
}

