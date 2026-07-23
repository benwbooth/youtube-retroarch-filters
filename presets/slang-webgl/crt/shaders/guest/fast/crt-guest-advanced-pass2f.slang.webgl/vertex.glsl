#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float warpX;
    float warpY;
    float csize;
    float bsize;
    float c_shape;
    float scan_falloff;
    float bloom_dist;
    float mshift;
    float mask_layout;
    float maskboost;
    float no_scanlines;
    float intres;
    float smask_mit;
    float mask_bloom;
    float mask_zoom;
    float mzoom_sh;
    float hmask1;
    float bloom_size;
    float scans;
    float post_br;
};

uniform UBO global;

struct Push
{
    float brightboost;
    float brightboost1;
    float gsl;
    float scanline1;
    float scanline2;
    float beam_min;
    float beam_max;
    float beam_size;
    float shadowMask;
    float masksize;
    float vertmask;
    float slotmask;
    float slotmask1;
    float slotwidth;
    float double_slot;
    float mcut;
    float maskDark;
    float maskLight;
    float maskstr;
    float inters;
    float bloom;
    float halation;
    float slotms;
    float gamma_c;
    float RETROTUBE_FIELD_24_gamma;
    float DER;
    float DEG;
    float DEB;
    float DES;
    float IOS;
    float clips;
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

