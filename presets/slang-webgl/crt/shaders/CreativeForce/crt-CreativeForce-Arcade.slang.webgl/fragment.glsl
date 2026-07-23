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
    highp float GBA_MODE_GAMMA;
    highp float V_BLACKS_PER;
    highp float V_STRENGTH;
    highp float V_PHASE;
    highp float AUTO_PHASE;
};

uniform Push pc;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 to_linear(highp vec3 c, highp float g)
{
    return pow(max(c, vec3(0.0)), vec3(g));
}

int ifloor(highp float x)
{
    return int(floor(x));
}

highp float line_mask_int(highp float axis_px, highp float phase_px, inout int period_i, inout int thick_i, highp float strength)
{
    if (period_i < 1)
    {
        period_i = 1;
    }
    if (thick_i < 0)
    {
        thick_i = 0;
    }
    if (thick_i > period_i)
    {
        thick_i = period_i;
    }
    int idx = int(floor(axis_px)) + int(floor(phase_px + 0.5));
    int j = idx % period_i;
    if (j < 0)
    {
        j += period_i;
    }
    highp float in_dark = float(j < thick_i);
    highp float k = clamp(strength, 0.0, 1.0);
    return mix(1.0, 1.0 - k, in_dark);
}

highp vec3 to_gamma(highp vec3 c, highp float g)
{
    return pow(max(c, vec3(0.0)), vec3(1.0 / g));
}

void main()
{
    highp vec3 col = texture(Source, vTexCoord).xyz;
    int v_blacks = int(floor(pc.V_BLACKS_PER + 0.5));
    v_blacks = clamp(v_blacks, 0, 17);
    int v_period = v_blacks + 1;
    int v_thick = v_blacks;
    highp float g_src = (pc.GBA_MODE_GAMMA >= 0.5) ? 2.7000000476837158203125 : 2.2000000476837158203125;
    highp vec3 param = col;
    highp float param_1 = g_src;
    highp vec3 col_lin = to_linear(param, param_1);
    int v_phase_i = int(floor(pc.V_PHASE + 0.5));
    if (pc.AUTO_PHASE >= 0.5)
    {
        highp float param_2 = (pc.OutputSize.x / pc.OriginalSize.x) + 9.9999999747524270787835121154785e-07;
        int Sx = ifloor(param_2);
        if (Sx < 1)
        {
            Sx = 1;
        }
        int active_w = int(pc.OriginalSize.x) * Sx;
        int left_border = (int(pc.OutputSize.x) - active_w) / 2;
        if ((v_thick > 0) && (v_period > 0))
        {
            int lbm = left_border % v_period;
            if (lbm < 0)
            {
                lbm += v_period;
            }
            v_phase_i += ((-lbm) + 1);
        }
    }
    highp float mask_val = 1.0;
    if (v_thick > 0)
    {
        highp float axis_px = gl_FragCoord.x - 0.5;
        highp float param_3 = axis_px;
        highp float param_4 = float(v_phase_i);
        int param_5 = v_period;
        int param_6 = v_thick;
        highp float param_7 = pc.V_STRENGTH;
        highp float _245 = line_mask_int(param_3, param_4, param_5, param_6, param_7);
        mask_val *= _245;
    }
    highp vec3 masked_lin = col_lin * vec3(mask_val);
    highp vec3 param_8 = masked_lin;
    highp float param_9 = 2.2000000476837158203125;
    highp vec3 out_col = to_gamma(param_8, param_9);
    FragColor = vec4(out_col, 1.0);
}

