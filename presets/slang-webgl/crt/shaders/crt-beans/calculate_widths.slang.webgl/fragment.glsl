#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _81;

struct Push
{
    highp vec4 SourceSize;
    highp float MaxSpotSize;
    highp float MinSpotSize;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    ivec2 pix_loc = ivec2(floor(vTexCoord * params.SourceSize.xy));
    highp vec3 sample_value = texelFetch(Source, pix_loc, 0).xyz;
    highp vec3 width_rcp = vec3(1.0) / (vec3(params.MinSpotSize * params.MaxSpotSize) - (sqrt(sample_value) * ((params.MinSpotSize * params.MaxSpotSize) - params.MaxSpotSize)));
    FragColor.x = width_rcp.x;
    FragColor.y = width_rcp.y;
    FragColor.z = width_rcp.z;
}

