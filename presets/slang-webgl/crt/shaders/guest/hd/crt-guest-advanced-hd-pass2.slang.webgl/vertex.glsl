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
    float bsize1;
    float intres;
    float c_shape;
    float barspeed;
    float barintensity;
    float bardir;
    float internal_res;
    float scangamma;
    float sborder;
    float scan_falloff;
    float overscanX;
    float overscanY;
    float VShift;
    float bloom_dist;
    float bmask1;
    float hmask1;
    float interm;
};

uniform UBO global;

struct Push
{
    float IOS;
    float brightboost;
    float brightboost1;
    float gsl;
    float scanline1;
    float scanline2;
    float beam_min;
    float beam_max;
    float beam_size;
    float glow;
    float inters;
    float bloom;
    float halation;
    float scans;
    float gamma_c;
    float gamma_c2;
    float no_scanlines;
    float MAXS;
    float tds;
    float clips;
    float hiscan;
    float SIGMA_VER;
    float VSHARPNESS;
    float HARNG;
    float HSHARP;
    float S_SHARP;
    float rolling_scan;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.000010013580322265625;
}

