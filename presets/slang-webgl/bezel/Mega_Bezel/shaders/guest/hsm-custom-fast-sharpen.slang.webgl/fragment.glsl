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
    highp vec4 DerezedPassSize;
    highp float SHARPEN_ON;
    highp float CSHARPEN;
    highp float CCONTR;
    highp float CDETAILS;
    highp float DEBLUR;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    if (params.SHARPEN_ON < 0.5)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec2 g01 = vec2((-0.5) * params.DerezedPassSize.z, 0.0);
    highp vec2 g21 = vec2(0.5 * params.DerezedPassSize.z, 0.0);
    highp vec3 c01 = texture(Source, vTexCoord + g01).xyz;
    highp vec3 c21 = texture(Source, vTexCoord + g21).xyz;
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 b11 = (c01 + c21) * 0.5;
    highp float contrast = max(max(c11.x, c11.y), c11.z);
    contrast = mix(2.0 * params.CCONTR, params.CCONTR, contrast);
    highp vec3 mn = min(min(c01, c21), c11);
    highp vec3 mn1 = min(mn, c11 * (1.0 - contrast));
    highp vec3 mx = max(max(c01, c21), c11);
    highp vec3 mx1 = max(mx, c11 * (1.0 + contrast));
    highp vec3 dif = pow((mx1 - mn1) + vec3(9.9999997473787516355514526367188e-05), vec3(0.75));
    highp vec3 sharpen = mix(vec3(params.CSHARPEN * params.CDETAILS), vec3(params.CSHARPEN), dif);
    highp vec3 res = clamp(mix(c11, b11, -sharpen), mn1, mx1);
    FragColor = vec4(res, 1.0);
}

