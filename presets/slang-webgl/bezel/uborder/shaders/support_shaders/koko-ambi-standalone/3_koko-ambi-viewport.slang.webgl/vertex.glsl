#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 FinalViewportSize;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vViewportCoords;
layout(location = 1) in vec2 TexCoord;
out vec2 vContentCoords;

vec2 get_scaled_coords_aspect(vec2 pTexCoord, vec4 destsize, float in_aspect, bool is_rotated)
{
    float scale_x = 1.0;
    float scale_y = 1.0;
    float offset_x = 0.0;
    float offset_y = 0.0;
    if (is_rotated)
    {
        scale_y = destsize.x / (destsize.y / in_aspect);
        offset_y = (0.5 * scale_y) - 0.5;
    }
    else
    {
        scale_x = destsize.x / (destsize.y * in_aspect);
        offset_x = (0.5 * scale_x) - 0.5;
    }
    vec2 scale_coord = vec2((pTexCoord.x * scale_x) - offset_x, (pTexCoord.y * scale_y) - offset_y);
    return scale_coord;
}

vec2 zoom(vec2 in_coords, float zoom_factor)
{
    float off = (1.0 / (zoom_factor * 2.0)) - 0.5;
    return (in_coords / vec2(zoom_factor)) - vec2(off);
}

void main()
{
    gl_Position = global.MVP * Position;
    vViewportCoords = TexCoord;
    vec2 param = TexCoord;
    vec4 param_1 = params.FinalViewportSize;
    float param_2 = 1.33333301544189453125;
    bool param_3 = false;
    vContentCoords = get_scaled_coords_aspect(param, param_1, param_2, param_3);
    vec2 param_4 = vContentCoords;
    float param_5 = 0.800000011920928955078125;
    vContentCoords = zoom(param_4, param_5);
}

