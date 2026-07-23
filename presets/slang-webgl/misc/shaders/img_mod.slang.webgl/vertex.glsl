#version 300 es

struct UBO
{
    mat4 MVP;
    float ia_FLIP_HORZ;
    float ia_FLIP_VERT;
    float ia_overscan_percent_x;
    float ia_overscan_percent_y;
    float ia_ZOOM;
    float ia_XPOS;
    float ia_YPOS;
    float ia_GRAIN_STR;
    float ia_SHARPEN;
    float ia_saturation;
    float ia_luminance;
    float ia_contrast;
    float ia_bright_boost;
    float ia_black_level;
    float ia_target_gamma_r;
    float ia_target_gamma_g;
    float ia_target_gamma_b;
    float ia_monitor_gamma;
    float ia_TOPMASK;
    float ia_BOTMASK;
    float ia_LMASK;
    float ia_RMASK;
    float ia_rr;
    float ia_gg;
    float ia_bb;
    float ia_rg;
    float ia_rb;
    float ia_gr;
    float ia_gb;
    float ia_br;
    float ia_bg;
    float temperature;
    float luma_preserve;
    float wp_red;
    float wp_green;
    float wp_blue;
    float ar_num;
    float ar_den;
    float integer_scale;
    float overscale;
    float g_hpfix;
    float g_cntrst;
    float g_mid;
    float mask_strength;
    float mask_picker;
    float LUT_Size1;
    float LUT_Size2;
    float g_vignette;
    float g_vstr;
    float g_vpower;
    float gamma_in_lvl;
    float gamma_out_lvl;
    float warpX;
    float warpY;
    float cornersize;
    float cornersmooth;
    float Radius;
    float Distance;
    float x_tilt;
    float y_tilt;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    uint FrameCount;
    vec4 OutputSize;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
int mask;
vec2 sinangle;
vec2 cosangle;

vec4 flip_pos(vec4 in_pos)
{
    vec4 out_pos = in_pos;
    float _57;
    if (global.ia_FLIP_HORZ < 0.5)
    {
        _57 = out_pos.x;
    }
    else
    {
        _57 = 1.0 - out_pos.x;
    }
    out_pos.x = _57;
    float _75;
    if (global.ia_FLIP_VERT < 0.5)
    {
        _75 = out_pos.y;
    }
    else
    {
        _75 = 1.0 - out_pos.y;
    }
    out_pos.y = _75;
    return out_pos;
}

vec2 crop_zoom_pan(vec2 in_coord)
{
    vec2 out_coord = in_coord - vec2(0.5);
    out_coord /= vec2(global.ia_ZOOM);
    out_coord *= vec2(1.0 - (global.ia_overscan_percent_x / 100.0), 1.0 - (global.ia_overscan_percent_y / 100.0));
    out_coord += vec2(0.5);
    out_coord += vec2(global.ia_XPOS, global.ia_YPOS);
    return out_coord;
}

void main()
{
    mask = int(global.mask_picker);
    sinangle = sin(vec2(global.x_tilt, global.y_tilt));
    cosangle = cos(vec2(global.x_tilt, global.y_tilt));
    vec4 pos = Position;
    vec4 param = pos;
    pos = flip_pos(param);
    gl_Position = global.MVP * pos;
    vec2 coord = TexCoord;
    vec2 param_1 = TexCoord;
    coord = crop_zoom_pan(param_1);
    vTexCoord = coord;
}

