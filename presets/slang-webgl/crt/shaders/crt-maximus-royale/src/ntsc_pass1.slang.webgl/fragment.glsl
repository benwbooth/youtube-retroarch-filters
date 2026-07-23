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
};

uniform UBO global;

struct Push
{
    highp float h2x;
    highp float CVBS_SVIDEO_RGB;
    highp float CVBS_RES;
    highp float CVBS_PHASE;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 pix_no;
layout(location = 0) out highp vec4 FragColor;
highp mat3 mix_matCVBS;
highp mat3 mix_matSVIDEO;

highp vec3 rgb2yiq(highp vec3 col)
{
    return col * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

void main()
{
    mix_matCVBS = mat3(vec3(1.0, params.h2x + params.CVBS_RES, params.h2x + params.CVBS_RES), vec3(params.h2x + params.CVBS_RES, 2.0, 0.0), vec3(params.h2x + params.CVBS_RES, 0.0, 2.0));
    mix_matSVIDEO = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, 2.0, 0.0), vec3(0.0, 0.0, 2.0));
    highp vec3 col = texture(Source, vTexCoord).xyz;
    if (params.CVBS_SVIDEO_RGB < 2.0)
    {
        highp vec3 param = col;
        highp vec3 yiq = rgb2yiq(param);
        highp float CHROMA_MOD_FREQ;
        if (params.CVBS_PHASE == 2.0)
        {
            CHROMA_MOD_FREQ = 0.83775806427001953125;
        }
        if (params.CVBS_PHASE >= 3.0)
        {
            CHROMA_MOD_FREQ = 1.0471975803375244140625;
        }
        highp float PHASE_MOD_FREQ;
        if (params.CVBS_PHASE == 4.0)
        {
            PHASE_MOD_FREQ = 2.0;
        }
        else
        {
            PHASE_MOD_FREQ = 3.0;
        }
        highp float chroma_phase = 2.0944998264312744140625 * (mod(pix_no.y, PHASE_MOD_FREQ) + float(global.FrameCount));
        highp float mod_phase = chroma_phase + (pix_no.x * CHROMA_MOD_FREQ);
        highp float i_mod = cos(mod_phase);
        highp float q_mod = sin(mod_phase);
        highp vec3 _158 = yiq;
        highp vec2 _160 = _158.yz * vec2(i_mod, q_mod);
        yiq.y = _160.x;
        yiq.z = _160.y;
        if (params.CVBS_SVIDEO_RGB == 0.0)
        {
            yiq *= mix_matCVBS;
        }
        if (params.CVBS_SVIDEO_RGB == 1.0)
        {
            yiq *= mix_matSVIDEO;
        }
        highp vec3 _185 = yiq;
        highp vec2 _187 = _185.yz * vec2(i_mod, q_mod);
        yiq.y = _187.x;
        yiq.z = _187.y;
        col = yiq;
    }
    FragColor = vec4(col, 1.0);
}

