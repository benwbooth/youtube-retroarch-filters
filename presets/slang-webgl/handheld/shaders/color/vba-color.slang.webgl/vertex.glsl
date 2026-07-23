#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    float mode;
};

uniform UBO global;

struct Push
{
    float darken_screen;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out mat4 profile;
int color_mode;

void main()
{
    color_mode = int(global.mode);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    if (color_mode == 1)
    {
        profile = mat4(vec4(0.730000019073486328125, 0.082500003278255462646484375, 0.082500003278255462646484375, 0.0), vec4(0.2700000107288360595703125, 0.6775000095367431640625, 0.23999999463558197021484375, 0.0), vec4(0.0, 0.23999999463558197021484375, 0.6775000095367431640625, 0.0), vec4(0.0, 0.0, 0.0, 1.0));
    }
    else
    {
        if (color_mode == 2)
        {
            profile = mat4(vec4(0.680000007152557373046875, 0.082500003278255462646484375, 0.082500003278255462646484375, 0.0), vec4(0.23999999463558197021484375, 0.6775000095367431640625, 0.23999999463558197021484375, 0.0), vec4(0.0, 0.23999999463558197021484375, 0.6775000095367431640625, 0.0), vec4(0.0, 0.0, 0.0, 1.0));
        }
    }
}

