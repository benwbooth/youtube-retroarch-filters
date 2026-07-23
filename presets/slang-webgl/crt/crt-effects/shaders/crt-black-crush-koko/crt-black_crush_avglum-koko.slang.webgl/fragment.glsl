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
    uint FrameCount;
    highp float OriginalFPS;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D black_crush_avglum_passFeedback;

in highp vec2 vTexCoord;
in highp float vTsmooth;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 c_current = texture(Source, vTexCoord).xyz;
    highp float lum_past = texture(black_crush_avglum_passFeedback, vTexCoord).w;
    highp float lum_current = ((c_current.x + c_current.y) + c_current.z) / 3.0;
    if (float(params.FrameCount) == 0.0)
    {
        lum_past = lum_current;
    }
    highp float lum_avg = mix(lum_current, lum_past, vTsmooth);
    FragColor = vec4(c_current, lum_avg);
}

