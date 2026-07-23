#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    float RSUBPIX_R;
    float RSUBPIX_G;
    float RSUBPIX_B;
    float GSUBPIX_R;
    float GSUBPIX_G;
    float GSUBPIX_B;
    float BSUBPIX_R;
    float BSUBPIX_G;
    float BSUBPIX_B;
    float gain;
    float gamma;
    float blacklevel;
    float ambient;
    float BGR;
    float video_scale;
    float PAR;
};

uniform Push params;

layout(location = 0) in vec4 Position;
layout(location = 1) in vec2 TexCoord;
out vec2 vTexCoord;
vec2 middle;
vec2 screen_scale;
vec2 screen_ratio;

void main()
{
    middle = vec2(0.5);
    screen_scale = vec2(params.PAR, 1.0) * params.video_scale;
    screen_ratio = (global.OutputSize.xy * global.SourceSize.zw) / screen_scale;
    gl_Position = global.MVP * Position;
    vec2 diff = TexCoord - middle;
    vTexCoord = middle + (diff * screen_ratio);
}

