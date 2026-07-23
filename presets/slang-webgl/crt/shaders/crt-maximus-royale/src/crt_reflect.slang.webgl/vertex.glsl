#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float crtFrame;
    float Xscale;
    float Yscale;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 screen_coord;
out vec2 resize_coord;
out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 center = TexCoord - vec2(0.5);
    screen_coord = center / vec2(0.954999983310699462890625, 0.980000019073486328125);
    resize_coord = vec2(params.Xscale, params.Yscale) * 0.00999999977648258209228515625;
    vTexCoord = TexCoord;
    if (params.crtFrame == 4.0)
    {
        screen_coord /= vec2(1.0, 0.98500001430511474609375);
    }
}

