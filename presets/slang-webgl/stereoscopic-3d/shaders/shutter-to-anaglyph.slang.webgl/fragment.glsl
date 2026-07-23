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
    highp float flip_eye_toggle;
    highp float green;
    highp float blue;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;

in highp vec2 vTexCoord;
in highp float oscillator;
layout(location = 0) out highp vec4 FragColor;
bool flip_eye;

void main()
{
    flip_eye = params.flip_eye_toggle != 0.0;
    highp vec3 curr = texture(Source, vTexCoord).xyz;
    highp float curr_lum = dot(curr, vec3(0.21199999749660491943359375, 0.7009999752044677734375, 0.08699999749660491943359375));
    highp vec3 last = texture(OriginalHistory1, vTexCoord).xyz;
    highp float last_lum = dot(last, vec3(0.21199999749660491943359375, 0.7009999752044677734375, 0.08699999749660491943359375));
    highp float one_eye = (last_lum * oscillator) + (curr_lum * (1.0 - oscillator));
    highp float other_eye = (curr_lum * oscillator) + (last_lum * (1.0 - oscillator));
    highp vec3 combined = vec3(one_eye, other_eye * params.green, other_eye * params.blue);
    FragColor = vec4(combined, 1.0);
}

