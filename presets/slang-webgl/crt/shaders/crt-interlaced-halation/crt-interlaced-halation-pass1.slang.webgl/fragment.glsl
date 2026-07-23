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
in highp vec2 vTexCoord;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp float wid = 2.0;
    highp float c1 = exp(((-1.0) / wid) / wid);
    highp float c2 = exp(((-4.0) / wid) / wid);
    highp float c3 = exp(((-9.0) / wid) / wid);
    highp float c4 = exp(((-16.0) / wid) / wid);
    highp float norm = 1.0 / (1.0 + (2.0 * (((c1 + c2) + c3) + c4)));
    highp vec4 sum = vec4(0.0);
    sum += (pow(texture(Source, t1.xw), vec4(2.2000000476837158203125)) * vec4(c4));
    sum += (pow(texture(Source, t1.yw), vec4(2.2000000476837158203125)) * vec4(c3));
    sum += (pow(texture(Source, t1.zw), vec4(2.2000000476837158203125)) * vec4(c2));
    sum += (pow(texture(Source, t2.xw), vec4(2.2000000476837158203125)) * vec4(c1));
    sum += pow(texture(Source, vTexCoord), vec4(2.2000000476837158203125));
    sum += (pow(texture(Source, t2.zw), vec4(2.2000000476837158203125)) * vec4(c1));
    sum += (pow(texture(Source, t3.xw), vec4(2.2000000476837158203125)) * vec4(c2));
    sum += (pow(texture(Source, t3.yw), vec4(2.2000000476837158203125)) * vec4(c3));
    sum += (pow(texture(Source, t3.zw), vec4(2.2000000476837158203125)) * vec4(c4));
    FragColor = pow(sum * vec4(norm), vec4(0.4545454680919647216796875));
}

