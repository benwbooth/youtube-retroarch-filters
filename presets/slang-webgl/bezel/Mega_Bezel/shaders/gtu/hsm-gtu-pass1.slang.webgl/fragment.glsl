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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float GTU_ON;
    highp float compositeConnection;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 c = texture(Source, vTexCoord);
    if (params.GTU_ON < 1.0)
    {
        FragColor = c;
        return;
    }
    if (params.compositeConnection > 0.0)
    {
        highp vec4 _45 = c;
        highp vec3 _61 = _45.xyz * mat3(vec3(0.2989999949932098388671875, 0.595715999603271484375, 0.211456000804901123046875), vec3(0.58700001239776611328125, -0.2744530141353607177734375, -0.52259099483489990234375), vec3(0.114000000059604644775390625, -0.3212629854679107666015625, 0.311134994029998779296875));
        c.x = _61.x;
        c.y = _61.y;
        c.z = _61.z;
    }
    FragColor = c;
}

