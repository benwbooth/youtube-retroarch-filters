#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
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
    float g_csize;
    float g_bsize;
    float g_flicker;
    float g_shaker;
    float g_refltog;
    float g_reflstr;
    float g_reflgrain;
    float g_fresnel;
    float g_reflblur;
    float gz;
    float gx;
    float gy;
    float gzr;
    float gzg;
    float gzb;
    float goxr;
    float goyr;
    float goxg;
    float goyg;
    float goxb;
    float goyb;
    float TO;
    float PH;
    float PER;
    float ASAT;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float blur = abs(1.0 - params.g_reflblur) + 1.0;
    float dx = global.SourceSize.z / blur;
    float dy = global.SourceSize.w / blur;
    t1 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, -dy);
    t2 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, 0.0);
    t3 = vTexCoord.xxxy + vec4(-dx, 0.0, dx, dy);
}

