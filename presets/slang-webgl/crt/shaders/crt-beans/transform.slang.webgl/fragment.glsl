#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO _98;

struct Push
{
    highp vec4 SourceSize;
    highp float YIQ;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 gamma_to_yiq(highp vec3 rgb)
{
    return mat3(vec3(0.300000011920928955078125, 0.59899997711181640625, 0.212999999523162841796875), vec3(0.589999973773956298828125, -0.27730000019073486328125, -0.5250999927520751953125), vec3(0.10999999940395355224609375, -0.3217000067234039306640625, 0.312099993228912353515625)) * rgb;
}

void main()
{
    ivec2 pix_loc = ivec2(int(floor(vTexCoord.x * params.SourceSize.x)), int(floor(vTexCoord.y * params.SourceSize.y)));
    highp vec3 rgb = texelFetch(Source, pix_loc, 0).xyz;
    if (params.YIQ > 0.5)
    {
        highp vec3 param = rgb;
        rgb = gamma_to_yiq(param);
    }
    FragColor.x = rgb.x;
    FragColor.y = rgb.y;
    FragColor.z = rgb.z;
}

