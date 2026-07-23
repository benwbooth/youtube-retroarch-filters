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
};

uniform Push registers;

uniform highp sampler2D hqx_refpass;
uniform highp sampler2D Source;
uniform highp sampler2D LUT;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 fp = fract(vTexCoord * registers.SourceSize.xy);
    highp vec2 quad = sign(vec2(-0.5) + fp);
    highp float dx = registers.SourceSize.z;
    highp float dy = registers.SourceSize.w;
    highp vec3 p1 = texture(hqx_refpass, vTexCoord).xyz;
    highp vec3 p2 = texture(hqx_refpass, vTexCoord + (vec2(dx, dy) * quad)).xyz;
    highp vec3 p3 = texture(hqx_refpass, vTexCoord + (vec2(dx, 0.0) * quad)).xyz;
    highp vec3 p4 = texture(hqx_refpass, vTexCoord + (vec2(0.0, dy) * quad)).xyz;
    highp vec3 pixels[4];
    pixels[0] = p1;
    pixels[1] = p2;
    pixels[2] = p3;
    pixels[3] = p4;
    highp vec2 index = texture(Source, vTexCoord).xy * vec2(255.0, 135.0);
    index.y += dot(floor(fp * 3.0), vec2(1.0, 3.0));
    highp vec2 _step = vec2(0.00390625, 0.0069444444961845874786376953125);
    highp vec2 offset = _step / vec2(2.0);
    highp vec4 weights = texture(LUT, (index * _step) + offset);
    highp float sum = dot(weights, vec4(1.0));
    highp vec4 tmp = vec4((weights / vec4(sum)).x, (weights / vec4(sum)).y, (weights / vec4(sum)).z, (weights / vec4(sum)).w);
    highp vec3 res = pixels[0] * tmp.x;
    res += (pixels[1] * tmp.y);
    res += (pixels[2] * tmp.z);
    res += (pixels[3] * tmp.w);
    FragColor = vec4(res, 1.0);
}

