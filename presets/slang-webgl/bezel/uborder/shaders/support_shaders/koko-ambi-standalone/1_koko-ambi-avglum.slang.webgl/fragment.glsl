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
    highp mat4 MVP;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D avglum_passFeedback;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp float lod;

highp float get_avg_lum_from_mip()
{
    highp vec3 mip = textureLod(Source, vec2(0.5), 20.0).xyz;
    return dot(mip, vec3(0.3333333432674407958984375));
}

highp float get_avglum()
{
    bool reduced_sample_time_is_now = mod(float(params.FrameCount), 4.0) == 0.0;
    if (reduced_sample_time_is_now)
    {
        return get_avg_lum_from_mip();
    }
    highp float avglum_feedback = texture(avglum_passFeedback, vTexCoord).w;
    avglum_feedback = max(avglum_feedback, 0.0);
    return avglum_feedback;
}

void main()
{
    FragColor = vec4(textureLod(Source, vTexCoord, lod).xyz, get_avglum());
}

