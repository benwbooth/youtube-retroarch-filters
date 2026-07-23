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
    float BEAD_HIGH;
    float BEAD_LOW;
    float scale_factor;
    float BEAD_SHARP;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
out vec2 pixel_no;
int scale_factor;

void main()
{
    scale_factor = int(params.scale_factor);
    gl_Position = global.MVP * Position;
    vec2 _45;
    if (scale_factor == 0)
    {
        _45 = floor(params.OutputSize.xy * params.SourceSize.zw);
    }
    else
    {
        _45 = vec2(float(scale_factor));
    }
    vec2 box_scale = _45;
    box_scale = vec2(min(box_scale.x, box_scale.y));
    vec2 scale = (params.OutputSize.xy * params.SourceSize.zw) / box_scale;
    vec2 middle = vec2(0.5);
    vec2 diff = TexCoord - middle;
    vTexCoord = middle + (diff * scale);
    pixel_no = vTexCoord * params.SourceSize.xy;
}

