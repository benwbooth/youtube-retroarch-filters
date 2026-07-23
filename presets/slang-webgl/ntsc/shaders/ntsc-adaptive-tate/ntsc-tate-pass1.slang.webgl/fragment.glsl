#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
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
};

uniform UBO global;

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
    highp vec3 col = texture(Source, vTexCoord).xyz;
    highp vec3 param = col;
    highp vec3 yiq = rgb2yiq(param);
    highp vec3 yiq2 = yiq;
    highp float mod1 = 2.0;
    highp float mod2 = 3.0;
    if (MERGE > 0.5)
    {
        highp float _68;
        if (phase < 2.5)
        {
            _68 = 3.1415927410125732421875 * (mod(pix_no.x, mod1) + mod(float(global.FrameCount + 1u), 2.0));
        }
        else
        {
            _68 = 2.0944998264312744140625 * (mod(pix_no.x, mod2) + mod(float(global.FrameCount + 1u), 2.0));
        }
        highp float chroma_phase2 = _68;
        highp float mod_phase2 = chroma_phase2 + (pix_no.y * CHROMA_MOD_FREQ);
        highp float i_mod2 = cos(mod_phase2);
        highp float q_mod2 = sin(mod_phase2);
        highp vec3 _125 = yiq2;
        highp vec2 _127 = _125.yz * vec2(i_mod2, q_mod2);
        yiq2.y = _127.x;
        yiq2.z = _127.y;
        yiq2 *= mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION));
        highp vec3 _156 = yiq2;
        highp vec2 _158 = _156.yz * vec2(i_mod2, q_mod2);
        yiq2.y = _158.x;
        yiq2.z = _158.y;
    }
    highp float _166;
    if (phase < 2.5)
    {
        _166 = 3.1415927410125732421875 * (mod(pix_no.x, mod1) + mod(float(global.FrameCount), 2.0));
    }
    else
    {
        _166 = 2.0944998264312744140625 * (mod(pix_no.x, mod2) + mod(float(global.FrameCount), 2.0));
    }
    highp float chroma_phase = _166;
    highp float mod_phase = chroma_phase + (pix_no.y * CHROMA_MOD_FREQ);
    highp float i_mod = cos(mod_phase);
    highp float q_mod = sin(mod_phase);
    highp vec3 _207 = yiq;
    highp vec2 _209 = _207.yz * vec2(i_mod, q_mod);
    yiq.y = _209.x;
    yiq.z = _209.y;
    yiq *= mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION));
    highp vec3 _231 = yiq;
    highp vec2 _233 = _231.yz * vec2(i_mod, q_mod);
    yiq.y = _233.x;
    yiq.z = _233.y;
    highp vec3 _240;
    if (MERGE < 0.5)
    {
        _240 = yiq;
    }
    else
    {
        _240 = (yiq + yiq2) * 0.5;
    }
    yiq = _240;
    FragColor = vec4(yiq, 1.0);
}

