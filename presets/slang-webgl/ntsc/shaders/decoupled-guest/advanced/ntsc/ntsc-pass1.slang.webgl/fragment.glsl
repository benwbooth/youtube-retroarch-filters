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
    highp float ntsc_rainbow1;
    highp float ntsc_taps;
    highp float ntsc_pseudo;
    highp float auto_res;
    highp float ntsc_charp;
    highp float ntsc_charp3;
    highp float speedup;
};

uniform Push params;

uniform highp sampler2D Source;

in highp float BRIGHTNESS;
in highp float FRINGING;
in highp float ARTIFACTING;
in highp float SATURATION;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp float phase;
in highp float MERGE;
in highp vec2 pix_no;
in highp float CHROMA_MOD_FREQ;
highp float FrameCount;
highp float auto_rez;
highp mat3 mix_mat;

highp float smothstep(highp float e0, highp float e1, highp float x)
{
    return clamp((x - e0) / (e1 - e0), 0.0, 1.0);
}

highp vec3 rgb2yiq(highp vec3 col)
{
    return col * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

highp float get_luma(highp vec3 c)
{
    return dot(c, vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625));
}

void main()
{
    FrameCount = float(params.FrameCount);
    highp float _45;
    if (params.ntsc_pseudo == 1.0)
    {
        _45 = mix(1.0, 0.5, clamp((0.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
    }
    else
    {
        bool _65 = params.ntsc_pseudo == 2.0;
        bool _75;
        if (_65)
        {
            _75 = (params.OriginalSize.x / params.OriginalSize.y) >= 2.0;
        }
        else
        {
            _75 = _65;
        }
        bool _90;
        if (!_75)
        {
            bool _82 = params.ntsc_pseudo == 3.0;
            bool _89;
            if (_82)
            {
                _89 = params.OriginalSize.x >= 480.0;
            }
            else
            {
                _89 = _82;
            }
            _90 = _89;
        }
        else
        {
            _90 = _75;
        }
        highp float _91;
        if (_90)
        {
            _91 = mix(1.0, 0.5, clamp((1.0 * round(params.OriginalSize.x / 300.0)) - 1.0, 0.0, 1.0));
        }
        else
        {
            _91 = 1.0;
        }
        _45 = _91;
    }
    auto_rez = _45;
    mix_mat = mat3(vec3(BRIGHTNESS, FRINGING, FRINGING), vec3(ARTIFACTING, 2.0 * SATURATION, 0.0), vec3(ARTIFACTING, 0.0, 2.0 * SATURATION));
    if (vTexCoord.x > 1.0)
    {
        FragColor = vec4(0.0);
    }
    else
    {
        highp float res = params.ntsc_scale * auto_rez;
        highp float mit = params.ntsc_taps;
        bool _182 = params.ntsc_charp > 0.25;
        bool _188;
        if (_182)
        {
            _188 = phase == 2.0;
        }
        else
        {
            _188 = _182;
        }
        if (_188)
        {
            mit = clamp(mit, 8.0, min(params.ntsc_taps, 14.0));
        }
        highp float param = 16.0;
        highp float param_1 = 8.0;
        highp float param_2 = mit;
        mit = smothstep(param, param_1, param_2) * 0.324999988079071044921875;
        highp vec3 col = texture(Source, vTexCoord).xyz;
        highp vec3 param_3 = col;
        highp vec3 yiq = rgb2yiq(param_3);
        yiq.x = pow(yiq.x, params.ntsc_gamma);
        highp float lum = yiq.x;
        if (params.ntsc_phase == 4.0)
        {
            highp vec2 dx = vec2(params.OriginalSize.z / auto_rez, 0.0);
            highp vec3 param_4 = texture(Source, vTexCoord - dx).xyz;
            highp float c1 = get_luma(param_4);
            highp vec3 param_5 = texture(Source, vTexCoord + dx).xyz;
            highp float c2 = get_luma(param_5);
            highp float mix01 = min(5.0 * abs(c1 - c2), 1.0);
            c1 = pow(c1, params.ntsc_gamma);
            c2 = pow(c2, params.ntsc_gamma);
            yiq.x = mix(min(0.5 * (yiq.x + max(c1, c2)), max(yiq.x, min(c1, c2))), yiq.x, mix01);
        }
        highp vec3 tmp = yiq;
        highp vec3 yiq2 = yiq;
        highp vec3 yiqs = yiq;
        highp vec3 yiqz = yiq;
        if (MERGE > 0.5)
        {
            highp float _314;
            if (phase < 2.5)
            {
                _314 = 3.1415927410125732421875 * (mod(pix_no.y, 2.0) + mod(FrameCount + 1.0, 2.0));
            }
            else
            {
                _314 = 2.0944998264312744140625 * (mod(pix_no.y, 3.0) + mod(FrameCount + 1.0, 2.0));
            }
            highp float chroma_phase2 = _314;
            highp float mod_phase2 = chroma_phase2 + (pix_no.x * CHROMA_MOD_FREQ);
            highp float i_mod2 = cos(mod_phase2);
            highp float q_mod2 = sin(mod_phase2);
            highp vec3 _355 = yiq2;
            highp vec2 _357 = _355.yz * vec2(i_mod2, q_mod2);
            yiq2.y = _357.x;
            yiq2.z = _357.y;
            yiq2 *= mix_mat;
            highp vec3 _368 = yiq2;
            highp vec2 _370 = _368.yz * vec2(i_mod2, q_mod2);
            yiq2.y = _370.x;
            yiq2.z = _370.y;
            highp vec3 _375 = yiq2;
            highp vec2 _381 = mix(_375.yz, tmp.yz, vec2(mit));
            yiq2.y = _381.x;
            yiq2.z = _381.y;
            if (res > 1.02499997615814208984375)
            {
                mod_phase2 = chroma_phase2 + ((pix_no.x * CHROMA_MOD_FREQ) * res);
                i_mod2 = cos(mod_phase2);
                q_mod2 = sin(mod_phase2);
                highp vec3 _406 = yiqs;
                highp vec2 _408 = _406.yz * vec2(i_mod2, q_mod2);
                yiqs.y = _408.x;
                yiqs.z = _408.y;
                yiq2.x = dot(yiqs, mix_mat[0]);
            }
        }
        highp float _423;
        if (phase < 2.5)
        {
            _423 = 3.1415927410125732421875 * (mod(pix_no.y, 2.0) + mod(FrameCount, 2.0));
        }
        else
        {
            _423 = 2.0944998264312744140625 * (mod(pix_no.y, 3.0) + mod(FrameCount, 2.0));
        }
        highp float chroma_phase = _423;
        highp float mod_phase = chroma_phase + (pix_no.x * CHROMA_MOD_FREQ);
        highp float i_mod = cos(mod_phase);
        highp float q_mod = sin(mod_phase);
        highp vec3 _458 = yiq;
        highp vec2 _460 = _458.yz * vec2(i_mod, q_mod);
        yiq.y = _460.x;
        yiq.z = _460.y;
        yiq *= mix_mat;
        highp vec3 _471 = yiq;
        highp vec2 _473 = _471.yz * vec2(i_mod, q_mod);
        yiq.y = _473.x;
        yiq.z = _473.y;
        highp vec3 _478 = yiq;
        highp vec2 _484 = mix(_478.yz, tmp.yz, vec2(mit));
        yiq.y = _484.x;
        yiq.z = _484.y;
        if (res > 1.02499997615814208984375)
        {
            mod_phase = chroma_phase + ((pix_no.x * CHROMA_MOD_FREQ) * res);
            i_mod = cos(mod_phase);
            q_mod = sin(mod_phase);
            highp vec3 _508 = yiqz;
            highp vec2 _510 = _508.yz * vec2(i_mod, q_mod);
            yiqz.y = _510.x;
            yiqz.z = _510.y;
            yiq.x = dot(yiqz, mix_mat[0]);
        }
        if (params.ntsc_phase == 4.0)
        {
            yiq.x = lum;
            yiq2.x = lum;
        }
        if (MERGE > 0.5)
        {
            bool _536 = params.ntsc_rainbow1 < 0.5;
            bool _542;
            if (!_536)
            {
                _542 = phase > 2.5;
            }
            else
            {
                _542 = _536;
            }
            if (_542)
            {
                yiq = (yiq + yiq2) * 0.5;
            }
            else
            {
                yiq.x = 0.5 * (yiq.x + yiq2.x);
            }
        }
        FragColor = vec4(yiq, lum);
    }
}

