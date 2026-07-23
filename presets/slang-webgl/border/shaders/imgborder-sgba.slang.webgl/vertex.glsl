#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
    float box_scale;
    float location_x;
    float location_y;
    float in_res_x;
    float in_res_y;
    float border_on_top;
    float border_zoom_x;
    float border_zoom_y;
    float OS_MASK_TOP;
    float OS_MASK_BOTTOM;
    float OS_MASK_LEFT;
    float OS_MASK_RIGHT;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 screen_coord;
out vec2 vTexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 corrected_size = vec2(params.in_res_x, params.in_res_y);
    vec2 scale = (params.OutputSize.xy / corrected_size) / vec2(params.box_scale);
    vec2 middle = vec2(params.location_x, params.location_y);
    vec2 diff = TexCoord - middle;
    screen_coord = middle + (diff * scale);
    middle = vec2(0.4999000132083892822265625);
    vTexCoord = middle + (diff * vec2(params.border_zoom_x, params.border_zoom_y));
}

