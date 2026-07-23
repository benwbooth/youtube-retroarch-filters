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
    highp float ringAct;
    highp float ringDsp;
    highp float ringInt;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 screen = vec3(0.0);
    highp float rDisp = params.ringDsp * 0.001000000047497451305389404296875;
    bool rAct = params.ringAct != 0.0;
    if (rAct)
    {
        int i;
        highp float Disp;
        for (; i < 10; i++)
        {
            Disp = float(i) * rDisp;
            screen += (((texture(Source, vec2(vTexCoord.x + Disp, vTexCoord.y)).xyz - texture(Source, vec2((vTexCoord.x + Disp) + rDisp, vTexCoord.y)).xyz) * pow((10.0 - float(i)) / 10.0, 5.0)) / vec3(4.0));
        }
        int j;
        for (; j < 10; j++)
        {
            Disp = float(j) * rDisp;
            screen -= ((texture(Source, vec2(vTexCoord.x - Disp, vTexCoord.y)).xyz - texture(Source, vec2((vTexCoord.x - Disp) - rDisp, vTexCoord.y)).xyz) * pow((10.0 - float(j)) / 10.0, 5.0));
        }
        screen /= vec3(10.0);
        screen *= params.ringInt;
    }
    FragColor = texture(Source, vTexCoord) + vec4(screen, 1.0);
}

