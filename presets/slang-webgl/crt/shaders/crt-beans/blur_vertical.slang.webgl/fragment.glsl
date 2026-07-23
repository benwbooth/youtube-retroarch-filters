#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _184;

struct Push
{
    highp vec4 SourceSize;
    highp float GlowSigma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float sigma = params.GlowSigma * params.SourceSize.y;
    int side_taps = 2 * int(ceil(sigma * 1.5));
    highp vec2 pos = vTexCoord * params.SourceSize.xy;
    highp float weight_sum = 0.0;
    highp vec3 value = vec3(0.0);
    weight_sum += 1.0;
    value += texelFetch(Source, ivec2(int(floor(pos.x)), int(floor(pos.y))), 0).xyz;
    highp float g0 = exp((-1.0) / ((2.0 * sigma) * sigma));
    highp float g2 = g0 * g0;
    highp float g1 = g0 * g2;
    for (int distance_y = 1; distance_y <= side_taps; distance_y += 2)
    {
        highp float weight0 = g0;
        g0 *= g1;
        g1 *= g2;
        highp float weight1 = g0;
        g0 *= g1;
        g1 *= g2;
        highp float scale = weight0 + weight1;
        weight_sum = (2.0 * scale) + weight_sum;
        highp float delta = (float(distance_y) + (weight1 / scale)) * params.SourceSize.w;
        value += (textureLod(Source, vec2(vTexCoord.x, vTexCoord.y - delta), 0.0).xyz * scale);
        value += (textureLod(Source, vec2(vTexCoord.x, vTexCoord.y + delta), 0.0).xyz * scale);
    }
    highp vec3 _172 = value / vec3(weight_sum);
    FragColor.x = _172.x;
    FragColor.y = _172.y;
    FragColor.z = _172.z;
}

