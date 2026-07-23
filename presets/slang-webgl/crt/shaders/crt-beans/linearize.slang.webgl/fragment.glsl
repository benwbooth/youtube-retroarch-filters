#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _82;

struct Push
{
    highp vec4 SourceSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 gamma_to_linear(highp vec3 rgb)
{
    return pow(clamp(rgb, vec3(0.0), vec3(1.0)), vec3(2.400000095367431640625));
}

void main()
{
    ivec2 pix_loc = ivec2(int(floor(vTexCoord.x * params.SourceSize.x)), int(floor(vTexCoord.y * params.SourceSize.y)));
    highp vec3 rgb = texelFetch(Source, pix_loc, 0).xyz;
    highp vec3 param = rgb;
    highp vec3 _70 = gamma_to_linear(param);
    FragColor.x = _70.x;
    FragColor.y = _70.y;
    FragColor.z = _70.z;
}

