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
    float PRESET_OPTION;
    float BEAM_MIN_WIDTH;
    float BEAM_MAX_WIDTH;
    float SCANLINES_STRENGTH;
    float SCANLINES_SHAPE;
    float SHARPNESS_HACK;
    float SCANLINES_CUTOFF;
    float SCANLINES_HIRES;
    float IR_SCALE;
    float CRT_ANTI_RINGING;
    float VSCANLINES;
    float BRIGHTBOOST;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 TextureSize;
out vec2 dx;
out vec2 dy;
out vec4 profile;
out float draw_scanlines;

vec4 get_beam_profile()
{
    vec4 bp = vec4(((-0.1599999964237213134765625) * params.SCANLINES_SHAPE) + params.SCANLINES_STRENGTH, params.BEAM_MIN_WIDTH, params.BEAM_MAX_WIDTH, params.SCANLINES_SHAPE);
    if (params.PRESET_OPTION == 1.0)
    {
        bp = vec4(0.7200000286102294921875, 0.7200000286102294921875, 1.0, 1.0);
    }
    if (params.PRESET_OPTION == 2.0)
    {
        bp = vec4(0.579999983310699462890625, 0.7200000286102294921875, 1.0, 1.0);
    }
    if (params.PRESET_OPTION == 3.0)
    {
        bp = vec4(0.579999983310699462890625, 0.86000001430511474609375, 1.0, 0.0);
    }
    if (params.PRESET_OPTION == 4.0)
    {
        bp = vec4(0.579999983310699462890625, 0.86000001430511474609375, 1.0, 1.0);
    }
    if (params.PRESET_OPTION == 5.0)
    {
        bp = vec4(0.579999983310699462890625, 0.7200000286102294921875, 1.0, 1.0);
    }
    return bp;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    vec2 pre_offset = vec2(params.SHARPNESS_HACK, 1.0 / params.IR_SCALE);
    pre_offset = mix(pre_offset, pre_offset.yx, vec2(params.VSCANLINES));
    TextureSize = vec4(pre_offset, vec2(1.0) / pre_offset) * params.SourceSize;
    dx = mix(vec2(TextureSize.z, 0.0), vec2(0.0, TextureSize.w), vec2(params.VSCANLINES));
    dy = mix(vec2(0.0, TextureSize.w), vec2(TextureSize.z, 0.0), vec2(params.VSCANLINES));
    profile = get_beam_profile();
    draw_scanlines = float(mix(TextureSize.y, TextureSize.x, params.VSCANLINES) <= params.SCANLINES_CUTOFF);
}

