#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float Xscale;
    float Yscale;
    float crtFrame;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 center = TexCoord - vec2(0.5);
    vec2 resizeCoord = vec2(params.Xscale, params.Yscale) * 0.00999999977648258209228515625;
    float resizeFactor = 1.0;
    if (params.crtFrame == 3.0)
    {
        resizeFactor = 0.834999978542327880859375;
    }
    if (params.crtFrame == 4.0)
    {
        resizeCoord *= vec2(1.0, 0.98500001430511474609375);
        resizeFactor = 0.920000016689300537109375;
    }
    vTexCoord = vec2(0.5) + ((center / resizeCoord) / vec2(resizeFactor));
}

