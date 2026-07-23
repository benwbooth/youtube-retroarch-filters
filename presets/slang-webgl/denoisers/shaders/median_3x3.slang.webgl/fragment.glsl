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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec3 v[6];
    v[0] = texture(Source, t1.xw).xyz;
    v[1] = texture(Source, t1.yw).xyz;
    v[2] = texture(Source, t1.zw).xyz;
    v[3] = texture(Source, t2.xw).xyz;
    v[4] = texture(Source, t2.yw).xyz;
    v[5] = texture(Source, t2.zw).xyz;
    highp vec3 temp = v[0];
    v[0] = min(v[0], v[3]);
    v[3] = max(temp, v[3]);
    temp = v[1];
    v[1] = min(v[1], v[4]);
    v[4] = max(temp, v[4]);
    temp = v[2];
    v[2] = min(v[2], v[5]);
    v[5] = max(temp, v[5]);
    temp = v[0];
    v[0] = min(v[0], v[1]);
    v[1] = max(temp, v[1]);
    temp = v[0];
    v[0] = min(v[0], v[2]);
    v[2] = max(temp, v[2]);
    temp = v[4];
    v[4] = min(v[4], v[5]);
    v[5] = max(temp, v[5]);
    temp = v[3];
    v[3] = min(v[3], v[5]);
    v[5] = max(temp, v[5]);
    v[5] = texture(Source, t3.xw).xyz;
    temp = v[1];
    v[1] = min(v[1], v[2]);
    v[2] = max(temp, v[2]);
    temp = v[3];
    v[3] = min(v[3], v[4]);
    v[4] = max(temp, v[4]);
    temp = v[1];
    v[1] = min(v[1], v[3]);
    v[3] = max(temp, v[3]);
    temp = v[1];
    v[1] = min(v[1], v[5]);
    v[5] = max(temp, v[5]);
    temp = v[4];
    v[4] = min(v[4], v[5]);
    v[5] = max(temp, v[5]);
    temp = v[2];
    v[2] = min(v[2], v[5]);
    v[5] = max(temp, v[5]);
    v[5] = texture(Source, t3.yw).xyz;
    temp = v[2];
    v[2] = min(v[2], v[3]);
    v[3] = max(temp, v[3]);
    temp = v[4];
    v[4] = min(v[4], v[5]);
    v[5] = max(temp, v[5]);
    temp = v[2];
    v[2] = min(v[2], v[4]);
    v[4] = max(temp, v[4]);
    temp = v[3];
    v[3] = min(v[3], v[5]);
    v[5] = max(temp, v[5]);
    v[5] = texture(Source, t3.zw).xyz;
    temp = v[4];
    v[4] = min(v[4], v[5]);
    v[5] = max(temp, v[5]);
    temp = v[3];
    v[3] = min(v[3], v[5]);
    v[5] = max(temp, v[5]);
    temp = v[3];
    v[3] = min(v[3], v[4]);
    v[4] = max(temp, v[4]);
    FragColor = vec4(v[4], 1.0);
}

