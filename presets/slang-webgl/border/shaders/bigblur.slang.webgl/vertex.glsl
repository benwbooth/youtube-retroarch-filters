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
    float aspect_x;
    float aspect_y;
    float border_zoom;
    float BRIGHTNESS;
    float integer_scale;
    float overscale;
    float scanline_toggle;
    float interp_toggle;
    float THICKNESS;
    float DARKNESS;
    float OS_MASK_TOP;
    float OS_MASK_BOTTOM;
    float OS_MASK_LEFT;
    float OS_MASK_RIGHT;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
out vec2 tex_border;

void main()
{
    gl_Position = global.MVP * Position;
    vec2 out_res = params.OutputSize.xy;
    vec2 corrected_size = (params.SourceSize.xy * vec2(params.aspect_x / params.aspect_y, 1.0)) * vec2(params.SourceSize.y / params.SourceSize.x, 1.0);
    float _71;
    if (params.integer_scale > 0.5)
    {
        _71 = floor(params.OutputSize.y / params.SourceSize.y) + params.overscale;
    }
    else
    {
        _71 = params.OutputSize.y / params.SourceSize.y;
    }
    float full_scale = _71;
    vec2 scale = (params.OutputSize.xy / corrected_size) / vec2(full_scale);
    vec2 middle = vec2(0.499989986419677734375);
    vec2 diff = TexCoord - middle;
    vTexCoord = middle + (diff * scale);
    vec2 zoom_coord = ((((TexCoord - middle) / vec2(params.border_zoom)) * vec2(params.OutputSize.x / params.OutputSize.y, 1.0)) / vec2(params.aspect_x / params.aspect_y, 1.0)) + middle;
    tex_border = zoom_coord;
}

