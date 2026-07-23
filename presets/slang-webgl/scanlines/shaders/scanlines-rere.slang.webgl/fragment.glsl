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
    highp float thickness;
    highp float glow;
    highp float sGamma;
    highp float tGamma;
    highp float highlights;
    highp float boost;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float thickness;
in highp float glow;
in highp float boost;
in highp float highlights;
layout(location = 0) out highp vec4 FragColor;

highp vec3 gammaFn(highp vec3 c, highp float gamma)
{
    return vec3(pow(c.x, gamma), pow(c.y, gamma), pow(c.z, gamma));
}

void main()
{
    highp vec2 uv = vTexCoord;
    highp vec3 col = texture(Source, uv).xyz;
    highp vec3 param = col;
    highp float param_1 = params.sGamma;
    col = gammaFn(param, param_1);
    highp float L = ((0.2125999927520751953125 * col.x) + (0.715200006961822509765625 * col.y)) + (0.072200000286102294921875 * col.z);
    highp float y = fract((uv.y * params.SourceSize.y) * 1.0);
    y = pow(sin(y * 3.1415927410125732421875), thickness);
    y = (y + glow) / (1.0 + glow);
    highp float g = 1.0 + ((L * (1.0 - L)) * boost);
    col = mix(col, (col * g) * y, vec3(1.0 - (L * highlights)));
    highp vec3 param_2 = col;
    highp float param_3 = 1.0 / params.tGamma;
    FragColor = vec4(gammaFn(param_2, param_3), 1.0);
}

