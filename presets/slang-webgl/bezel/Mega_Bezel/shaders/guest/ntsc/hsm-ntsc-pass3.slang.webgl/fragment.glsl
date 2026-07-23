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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float auto_res;
    highp float ntsc_sharp;
    highp float ntsc_shape;
    highp float ntsc_gamma;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D NPass1;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 yiq2rgb(highp vec3 yiq)
{
    return yiq * mat3(vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875), vec3(1.0, -0.272000014781951904296875, -0.64740002155303955078125), vec3(1.0, -1.10599994659423828125, 1.70459997653961181640625));
}

void main()
{
    highp vec2 offsetx = vec2(0.5 * params.OriginalSize.z, 0.0);
    highp vec2 dx = vec2(0.25 * params.OriginalSize.z, 0.0) / vec2(4.0);
    highp vec2 texcoord = vTexCoord + dx;
    highp vec3 l1 = texture(Source, texcoord + offsetx).xyz;
    highp vec3 l2 = texture(Source, texcoord - offsetx).xyz;
    highp vec3 l3 = texture(Source, texcoord + (offsetx * 0.5)).xyz;
    highp vec3 l4 = texture(Source, texcoord - (offsetx * 0.5)).xyz;
    highp vec3 ref = texture(Source, texcoord).xyz;
    highp float lum1 = min(texture(Source, vTexCoord - dx).w, texture(Source, vTexCoord + dx).w);
    highp float lum2 = max(ref.x, 0.0);
    highp float dif = max(max(abs(l1.x - l2.x), abs(l1.y - l2.y)), max(abs(l1.z - l2.z), abs((l1.x * l1.x) - (l2.x * l2.x))));
    highp float dff = max(max(abs(l3.x - l4.x), abs(l3.y - l4.y)), max(abs(l3.z - l4.z), abs((l3.x * l3.x) - (l4.x * l4.x))));
    highp float lc = (1.0 - smoothstep(0.100000001490116119384765625, 0.20000000298023223876953125, abs(lum2 - lum1))) * pow(dff, 0.125);
    highp float sweight = smoothstep(0.0500000007450580596923828125 - (0.02999999932944774627685546875 * lc), 0.449999988079071044921875 - (0.4000000059604644775390625 * lc), dif);
    highp vec3 signal = ref;
    if (abs(params.ntsc_sharp) > (-0.100000001490116119384765625))
    {
        highp float lummix = mix(lum2, lum1, 0.100000001490116119384765625 * abs(params.ntsc_sharp));
        highp float lm1 = mix(lum2 * lum2, lum1 * lum1, 0.100000001490116119384765625 * abs(params.ntsc_sharp));
        lm1 = sqrt(lm1);
        highp float lm2 = mix(sqrt(lum2), sqrt(lum1), 0.100000001490116119384765625 * abs(params.ntsc_sharp));
        lm2 *= lm2;
        highp float k1 = abs(lummix - lm1) + 9.9999997473787516355514526367188e-06;
        highp float k2 = abs(lummix - lm2) + 9.9999997473787516355514526367188e-06;
        lummix = min(((k2 * lm1) + (k1 * lm2)) / (k1 + k2), 1.0);
        signal.x = mix(lum2, lummix, smoothstep(0.25, 0.4000000059604644775390625, pow(dff, 0.125)));
        signal.x = min(signal.x, max(params.ntsc_shape * signal.x, lum2));
    }
    else
    {
        signal.x = clamp(signal.x, 0.0, 1.0);
    }
    highp vec3 rgb = signal;
    if (params.ntsc_sharp < (-0.100000001490116119384765625))
    {
        rgb.x = mix(ref.x, rgb.x, sweight);
    }
    rgb.x = pow(rgb.x, 1.0 / params.ntsc_gamma);
    highp vec3 param = rgb;
    rgb = clamp(yiq2rgb(param), vec3(0.0), vec3(1.0));
    FragColor = vec4(rgb, 1.0);
}

