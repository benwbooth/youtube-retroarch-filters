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
    highp float BS_OutputGamma;
    highp float BS_LINEAR_GAMMA;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 fp = fract(vTexCoord * params.SourceSize.xy);
    highp vec3 C0 = texture(Source, t1.xy).xyz;
    highp vec3 C1 = texture(Source, t1.zw).xyz;
    highp vec3 C2 = texture(Source, t2.xy).xyz;
    highp vec3 C3 = texture(Source, t2.zw).xyz;
    highp vec4 Px = vec4((fp.x * fp.x) * fp.x, fp.x * fp.x, fp.x, 1.0) * mat4(vec4(-0.16666667163372039794921875, 0.5, -0.5, 0.16666667163372039794921875), vec4(0.5, -1.0, 0.0, 0.666666686534881591796875), vec4(-0.5, 0.5, 0.5, 0.16666667163372039794921875), vec4(0.16666667163372039794921875, -0.0, 0.0, 0.0));
    highp vec3 color = mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * Px;
    color = mix(color, pow(color, vec3(1.0 / params.BS_OutputGamma, 1.0 / params.BS_OutputGamma, 1.0 / params.BS_OutputGamma)), vec3(params.BS_LINEAR_GAMMA));
    FragColor = vec4(color, 1.0);
}

