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
    uint FrameCount;
    highp float quality;
    highp float ntsc_sat;
    highp float cust_fringing;
    highp float cust_artifacting;
    highp float ntsc_bright;
    highp float ntsc_scale;
    highp float ntsc_fields;
    highp float ntsc_phase;
    highp float ntsc_gamma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float MERGE;
in highp float phase;
in highp vec2 pix_no;
in highp float CHROMA_MOD_FREQ;
in highp float BRIGHTNESS;
in highp float FRINGING;
in highp float ARTIFACTING;
in highp float SATURATION;
layout(location = 0) out highp vec4 FragColor;

highp vec3 rgb2yiq(highp vec3 col)
{
    return col * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

void main()
{
    highp float res = params.ntsc_scale;
    highp vec3 col = texture(Source, vTexCoord).xyz;
    highp vec3 param = col;
    highp vec3 yiq = rgb2yiq(param);
    yiq.x = pow(yiq.x, params.ntsc_gamma);
    highp float lum = yiq.x;
    if (params.ntsc_phase == 4.0)
    {
        highp vec2 dx = vec2(params.OriginalSize.z, 0.0);
        highp vec3 c1 = texture(Source, vTexCoord - dx).xyz;
        highp vec3 c2 = texture(Source, vTexCoord + dx).xyz;
        highp vec3 param_1 = c1;
        c1 = rgb2yiq(param_1);
        c1.x = pow(c1.x, params.ntsc_gamma);
        highp vec3 param_2 = c2;
        c2 = rgb2yiq(param_2);
        c2.x = pow(c2.x, params.ntsc_gamma);
        yiq.x = mix(min(0.5 * (yiq.x + max(c1.x, c2.x)), max(yiq.x, min(c1.x, c2.x))), yiq.x, 5.0 * min(abs(c1.x - c2.x), 1.0));
    }
    highp vec3 yiq2 = yiq;
    highp vec3 yiqs = yiq;
    highp vec3 yiqz = yiq;
    highp float mod1 = 2.0;
    highp float mod2 = 3.0;
    if (MERGE > 0.5)
    {
        highp float _172;
        if (phase < 2.5)
        {
            _172 = 3.1415927410125732421875 * (mod(pix_no.y, mod1) + mod(float(params.FrameCount + 1u), 2.0));
        }
        else
        {
            _172 = 2.0944998264312744140625 * (mod(pix_no.y, mod2) + mod(float(params.FrameCount + 1u), 2.0));
        }
        highp float chroma_phase2 = _172;
        highp float mod_phase2 = chroma_phase2 + (pix_no.x * CHROMA_MOD_FREQ);
        highp float i_mod2 = cos(mod_phase2);
        highp float q_mod2 = sin(mod_phase2);
        highp vec3 _222 = yiq2;
        highp vec2 _224 = _222.yz * vec2(i_mod2, q_mod2);
        yiq2.y = _224.x;
        yiq2.z = _224.y;
        yiq2 *= mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION));
        highp vec3 _250 = yiq2;
        highp vec2 _252 = _250.yz * vec2(i_mod2, q_mod2);
        yiq2.y = _252.x;
        yiq2.z = _252.y;
        if (res > 1.02499997615814208984375)
        {
            mod_phase2 = chroma_phase2 + ((pix_no.x * CHROMA_MOD_FREQ) * res);
            i_mod2 = cos(mod_phase2);
            q_mod2 = sin(mod_phase2);
            highp vec3 _277 = yiqs;
            highp vec2 _279 = _277.yz * vec2(i_mod2, q_mod2);
            yiqs.y = _279.x;
            yiqs.z = _279.y;
            yiq2.x = dot(yiqs, mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION))[0]);
        }
    }
    highp float _304;
    if (phase < 2.5)
    {
        _304 = 3.1415927410125732421875 * (mod(pix_no.y, mod1) + mod(float(params.FrameCount), 2.0));
    }
    else
    {
        _304 = 2.0944998264312744140625 * (mod(pix_no.y, mod2) + mod(float(params.FrameCount), 2.0));
    }
    highp float chroma_phase = _304;
    highp float mod_phase = chroma_phase + (pix_no.x * CHROMA_MOD_FREQ);
    highp float i_mod = cos(mod_phase);
    highp float q_mod = sin(mod_phase);
    highp vec3 _345 = yiq;
    highp vec2 _347 = _345.yz * vec2(i_mod, q_mod);
    yiq.y = _347.x;
    yiq.z = _347.y;
    yiq *= mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION));
    highp vec3 _369 = yiq;
    highp vec2 _371 = _369.yz * vec2(i_mod, q_mod);
    yiq.y = _371.x;
    yiq.z = _371.y;
    if (res > 1.02499997615814208984375)
    {
        mod_phase = chroma_phase + ((pix_no.x * CHROMA_MOD_FREQ) * res);
        i_mod = cos(mod_phase);
        q_mod = sin(mod_phase);
        highp vec3 _395 = yiqz;
        highp vec2 _397 = _395.yz * vec2(i_mod, q_mod);
        yiqz.y = _397.x;
        yiqz.z = _397.y;
        yiq.x = dot(yiqz, mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION))[0]);
    }
    if (params.ntsc_phase == 4.0)
    {
        yiq.x = lum;
        yiq2.x = lum;
    }
    highp vec3 _429;
    if (MERGE < 0.5)
    {
        _429 = yiq;
    }
    else
    {
        _429 = (yiq + yiq2) * 0.5;
    }
    yiq = _429;
    FragColor = vec4(yiq, lum);
}

