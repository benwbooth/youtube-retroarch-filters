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
    highp float ntsc_artifacting_rainbow;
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
            _68 = 3.1415927410125732421875 * (mod(pix_no.y, mod1) + mod(float(global.FrameCount + 1u), 2.0));
        }
        else
        {
            _68 = 2.0944998264312744140625 * (mod(pix_no.y, mod2) + mod(float(global.FrameCount + 1u), 2.0));
        }
        highp float chroma_phase2 = _68;
        highp float mod_phase2 = ((global.ntsc_artifacting_rainbow + 1.0) * chroma_phase2) + (pix_no.x * CHROMA_MOD_FREQ);
        highp float i_mod2 = cos(mod_phase2);
        highp float q_mod2 = sin(mod_phase2);
        highp vec3 _132 = yiq2;
        highp vec2 _134 = _132.yz * vec2(i_mod2, q_mod2);
        yiq2.y = _134.x;
        yiq2.z = _134.y;
        yiq2 *= mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION));
        highp vec3 _162 = yiq2;
        highp vec2 _164 = _162.yz * vec2(i_mod2, q_mod2);
        yiq2.y = _164.x;
        yiq2.z = _164.y;
    }
    highp float _172;
    if (phase < 2.5)
    {
        _172 = 3.1415927410125732421875 * (mod(pix_no.y, mod1) + mod(float(global.FrameCount), 2.0));
    }
    else
    {
        _172 = 2.0944998264312744140625 * (mod(pix_no.y, mod2) + mod(float(global.FrameCount), 2.0));
    }
    highp float chroma_phase = _172;
    highp float mod_phase = ((global.ntsc_artifacting_rainbow + 1.0) * chroma_phase) + (pix_no.x * CHROMA_MOD_FREQ);
    highp float i_mod = cos(mod_phase);
    highp float q_mod = sin(mod_phase);
    highp vec3 _217 = yiq;
    highp vec2 _219 = _217.yz * vec2(i_mod, q_mod);
    yiq.y = _219.x;
    yiq.z = _219.y;
    yiq *= mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION));
    highp vec3 _241 = yiq;
    highp vec2 _243 = _241.yz * vec2(i_mod, q_mod);
    yiq.y = _243.x;
    yiq.z = _243.y;
    highp vec3 _250;
    if (MERGE < 0.5)
    {
        _250 = yiq;
    }
    else
    {
        _250 = (yiq + yiq2) * 0.5;
    }
    yiq = _250;
    FragColor = vec4(yiq, 1.0);
}

