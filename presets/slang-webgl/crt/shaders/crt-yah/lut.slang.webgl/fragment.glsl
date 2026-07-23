#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp vec4 FinalViewportSize;
    uint FrameCount;
    highp float GLOBAL_MASTER;
};

uniform UBO global;

struct Push
{
    highp float COLOR_PROFILE;
};

uniform Push param;

uniform highp sampler2D Source;
uniform highp sampler2D SamplerLutNtsc;
uniform highp sampler2D SamplerLutTrinitron;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 TexCoord;

highp float mix_master(highp float value, highp float off_value, highp float min_value, highp float max_value)
{
    highp float scaled = off_value + ((value - off_value) * global.GLOBAL_MASTER);
    return clamp(scaled, min_value, max_value);
}

highp vec3 apply_lut(highp vec3 color, highp sampler2D lut_sampler)
{
    highp float lut_size = float(textureSize(lut_sampler, 0).y);
    highp float red = ((color.x * (lut_size - 1.0)) + 0.5) / (lut_size * lut_size);
    highp float green = ((color.y * (lut_size - 1.0)) + 0.5) / lut_size;
    highp float blue = (floor(color.z * (lut_size - 1.0)) / lut_size) + red;
    return texture(lut_sampler, vec2(blue, green)).xyz;
}

void main()
{
    highp float param_1 = param.COLOR_PROFILE;
    highp float param_2 = 0.0;
    highp float param_3 = -1.0;
    highp float param_4 = 1.0;
    if (mix_master(param_1, param_2, param_3, param_4) == 0.0)
    {
        FragColor = texture(Source, TexCoord);
        return;
    }
    highp vec3 color = texture(Source, TexCoord).xyz;
    highp vec3 param_5 = color;
    highp vec3 ntsc_color = apply_lut(param_5, SamplerLutNtsc);
    highp vec3 param_6 = color;
    highp vec3 trinitron_color = apply_lut(param_6, SamplerLutTrinitron);
    highp float param_7 = param.COLOR_PROFILE;
    highp float param_8 = 0.0;
    highp float param_9 = -1.0;
    highp float param_10 = 1.0;
    highp vec3 _151;
    if (mix_master(param_7, param_8, param_9, param_10) < 0.0)
    {
        highp float param_11 = param.COLOR_PROFILE;
        highp float param_12 = 0.0;
        highp float param_13 = -1.0;
        highp float param_14 = 1.0;
        _151 = mix(color, ntsc_color, vec3(-mix_master(param_11, param_12, param_13, param_14)));
    }
    else
    {
        highp float param_15 = param.COLOR_PROFILE;
        highp float param_16 = 0.0;
        highp float param_17 = -1.0;
        highp float param_18 = 1.0;
        _151 = mix(color, trinitron_color, vec3(mix_master(param_15, param_16, param_17, param_18)));
    }
    color = _151;
    FragColor = vec4(color, 1.0);
}

