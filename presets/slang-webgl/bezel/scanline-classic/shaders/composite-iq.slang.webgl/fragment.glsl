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
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float baseCenter = floor(UV.x) + 0.5;
    highp float Ax = UV.x - baseCenter;
    highp vec2 Tex = vec2(baseCenter * config.OutputSize.z, (floor(UV.y) + 0.5) * config.OutputSize.w);
    highp vec2 dx = vec2(config.OutputSize.z, 0.0);
    highp float i_analytic = texture(Source, Tex).x;
    highp float q_analytic = 0.0;
    highp float q_wsum = 0.0;
    for (int n = 1; n <= 31; n += 2)
    {
        highp float nf = float(n);
        highp float comp_r = texture(Source, Tex + (dx * nf)).x;
        highp float pos_r = nf - Ax;
        highp float h_r = (0.636619746685028076171875 * pow(sin((3.1415927410125732421875 * pos_r) * 0.5), 2.0)) / pos_r;
        highp float comp_l = texture(Source, Tex - (dx * nf)).x;
        highp float pos_l = (-nf) - Ax;
        highp float h_l = (0.636619746685028076171875 * pow(sin((3.1415927410125732421875 * pos_l) * 0.5), 2.0)) / pos_l;
        q_analytic += ((h_r * comp_r) + (h_l * comp_l));
        q_wsum += (abs(h_r) + abs(h_l));
        bool _152 = abs(h_r) < 0.0039215688593685626983642578125;
        bool _158;
        if (_152)
        {
            _158 = abs(h_l) < 0.0039215688593685626983642578125;
        }
        else
        {
            _158 = _152;
        }
        if (_158)
        {
            break;
        }
    }
    q_analytic /= max(q_wsum, 1.1920928955078125e-07);
    FragColor = vec4(i_analytic, q_analytic, 0.0, 1.0);
}

