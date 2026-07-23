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
    vec4 OriginalHistorySize1;
    float baseline_alpha;
    float grey_balance;
    float response_time;
    float video_scale;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 dot_size;
out vec2 one_texel;

void main()
{
    vec2 scaled_video_out = registers.SourceSize.xy * vec2(registers.video_scale);
    gl_Position = (global.MVP * Position) / vec4(registers.OutputSize.xy / scaled_video_out, 1.0, 1.0);
    vTexCoord = TexCoord;
    dot_size = registers.SourceSize.zw;
    one_texel = vec2(1.0) / (registers.SourceSize.xy * registers.video_scale);
}

