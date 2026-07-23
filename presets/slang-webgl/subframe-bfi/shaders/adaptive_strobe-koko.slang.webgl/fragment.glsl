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
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    highp float _ADPT_STROBE_STR;
    highp float _ADPT_STROBE_GAIN_ADJ;
    highp float _ADPT_STROBE_GAMMA_ADJ;
    highp float _ADPT_STROBE_ADAPTIVE;
    highp float _ADPT_LCD_RETENTION_FIX;
    highp float _ADPT_STROBE_GAIN_ADJ_NODARK;
    highp float _ADPT_DEBUG_ONOFF;
    highp float _ADPT_STROBE_CEIL;
};

uniform Push params;

uniform highp sampler2D adaptive_strobe_pass0Feedback;
uniform highp sampler2D adaptive_strobe_pass0;

in highp vec2 vTexCoord;
in highp float vOsc;
layout(location = 0) out highp vec4 FragColor;

highp vec3 adaptive_strobe(inout highp vec3 c)
{
    if (params._ADPT_DEBUG_ONOFF != 0.0)
    {
        if (mod(float(params.FrameCount), params._ADPT_DEBUG_ONOFF * 2.0) > params._ADPT_DEBUG_ONOFF)
        {
            return c;
        }
    }
    c = clamp(c, vec3(0.0), vec3(1.0));
    highp float str_adjusted = params._ADPT_STROBE_STR;
    if (params._ADPT_STROBE_ADAPTIVE == 1.0)
    {
        highp vec3 f = texture(adaptive_strobe_pass0Feedback, vTexCoord).xyz;
        highp float diff = dot(abs(f - c), vec3(1.0));
        str_adjusted *= diff;
        str_adjusted = clamp(str_adjusted, 0.0, 1.0);
    }
    highp float gain_adj = mix(1.0, params._ADPT_STROBE_GAIN_ADJ, str_adjusted);
    highp vec3 osc = vec3(vOsc);
    if (vOsc > 0.0)
    {
        osc = mix(osc * gain_adj, (osc * gain_adj) * c, vec3(params._ADPT_STROBE_GAIN_ADJ_NODARK));
    }
    highp vec3 room = vec3(0.5) - abs(vec3(0.5) - c);
    room = min(room, vec3(params._ADPT_STROBE_CEIL));
    c += ((room * osc) * str_adjusted);
    highp float gamma_adj = mix(1.0, params._ADPT_STROBE_GAMMA_ADJ, str_adjusted);
    c = pow(c, vec3(gamma_adj));
    return c;
}

void main()
{
    highp vec3 c = texture(adaptive_strobe_pass0, vTexCoord).xyz;
    highp vec3 param = c;
    highp vec3 _156 = adaptive_strobe(param);
    FragColor.x = _156.x;
    FragColor.y = _156.y;
    FragColor.z = _156.z;
}

