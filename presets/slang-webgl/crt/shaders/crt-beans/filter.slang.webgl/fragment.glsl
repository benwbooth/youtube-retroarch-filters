#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _258;

struct Push
{
    highp vec4 SourceSize;
    highp float Cutoff;
    highp float ICutoff;
    highp float QCutoff;
    highp float YIQ;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 gamma_to_linear(highp vec3 rgb)
{
    return pow(clamp(rgb, vec3(0.0), vec3(1.0)), vec3(2.400000095367431640625));
}

highp vec3 yiq_to_linear(highp vec3 rgb)
{
    highp vec3 param = mat3(vec3(1.0), vec3(0.946882188320159912109375, -0.2747876346111297607421875, -1.1085450649261474609375), vec3(0.623556554317474365234375, -0.635691106319427490234375, 1.70900690555572509765625)) * rgb;
    return gamma_to_linear(param);
}

void main()
{
    highp vec3 _57;
    if (params.YIQ > 0.5)
    {
        _57 = vec3(1.0) / ((vec3(params.Cutoff, params.ICutoff, params.QCutoff) * 53.3300018310546875) * 2.0);
    }
    else
    {
        _57 = vec3(1.0) / ((vec3(params.Cutoff) * 53.3300018310546875) * 2.0);
    }
    highp vec3 L = _57;
    highp float L_max = max(L.x, max(L.y, L.z));
    highp vec3 L_rcp = vec3(1.0) / L;
    highp vec3 filtered = vec3(0.0);
    int pix_y = int(floor(vTexCoord.y * params.SourceSize.y));
    highp float t = vTexCoord.x;
    int start = max(int(floor(params.SourceSize.x * (vTexCoord.x - L_max))), 0);
    int end = min(int(floor(params.SourceSize.x * (vTexCoord.x + L_max))), (int(params.SourceSize.x) - 1));
    highp float t0 = float(start) * params.SourceSize.z;
    highp vec3 u0 = clamp(L_rcp * (t - t0), vec3(-1.0), vec3(1.0));
    highp vec3 left = (u0 * 3.1415927410125732421875) + sin(u0 * 3.1415927410125732421875);
    for (int pix_x = start; pix_x <= end; pix_x++)
    {
        highp vec3 s = texelFetch(Source, ivec2(pix_x, pix_y), 0).xyz;
        highp float t1 = float(pix_x + 1) * params.SourceSize.z;
        highp vec3 u1 = clamp(L_rcp * (t - t1), vec3(-1.0), vec3(1.0));
        highp vec3 right = (u1 * 3.1415927410125732421875) + sin(u1 * 3.1415927410125732421875);
        filtered += (s * (left - right));
        left = right;
    }
    filtered /= vec3(6.283185482025146484375);
    highp vec3 _237;
    if (params.YIQ > 0.5)
    {
        highp vec3 param = filtered;
        _237 = yiq_to_linear(param);
    }
    else
    {
        highp vec3 param_1 = filtered;
        _237 = gamma_to_linear(param_1);
    }
    FragColor.x = _237.x;
    FragColor.y = _237.y;
    FragColor.z = _237.z;
}

