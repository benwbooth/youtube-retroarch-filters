#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float LCD_blending;
    float original_blending;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 tex_coord_1;
out vec2 tex_coord_2;
out vec2 lower_bound;
out vec2 upper_bound;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 texel = params.SourceSize.zw;
    tex_coord_1 = vTexCoord + vec2(0.0, texel.y);
    tex_coord_2 = vTexCoord + vec2(0.0, -texel.y);
    lower_bound = vec2(0.0);
    upper_bound = texel * (params.OutputSize.xy - vec2(2.0));
}

