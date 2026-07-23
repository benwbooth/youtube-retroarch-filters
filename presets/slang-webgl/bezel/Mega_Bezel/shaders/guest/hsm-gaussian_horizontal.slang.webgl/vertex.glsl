#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 DerezedPassSize;
    float SIZEH;
    float SIGMA_H;
    float FINE_GLOW;
    float m_glow;
    float m_glow_cutoff;
    float m_glow_low;
    float m_glow_high;
    float m_glow_dist;
    float m_glow_mask;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
}

