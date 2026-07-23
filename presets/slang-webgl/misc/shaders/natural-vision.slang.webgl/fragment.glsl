#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct push_constant
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp float GIN;
    highp float GOUT;
    highp float Y;
    highp float I;
    highp float Q;
};

uniform push_constant params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 c = texture(Source, vTexCoord).xyz;
    c = pow(c, vec3(params.GIN));
    c *= mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625), vec3(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875));
    c = vec3(pow(c.x, params.Y), c.y * params.I, c.z * params.Q);
    c = clamp(c, vec3(0.0, -0.595715999603271484375, -0.52259099483489990234375), vec3(1.0, 0.595715999603271484375, 0.52259099483489990234375));
    c *= mat3(vec3(1.0, 0.9562957286834716796875, 0.621024429798126220703125), vec3(1.0, -0.2721221148967742919921875, -0.6473805904388427734375), vec3(1.0, -1.10698902606964111328125, 1.70461499691009521484375));
    c = pow(c, vec3(1.0 / params.GOUT));
    FragColor = vec4(c, 1.0);
}

