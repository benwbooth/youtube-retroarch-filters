#version 300 es
precision highp float;
precision highp int;

const ivec3 _200[64] = ivec3[](ivec3(109), ivec3(0, 36, 146), ivec3(0, 0, 219), ivec3(109, 73, 219), ivec3(146, 0, 109), ivec3(182, 0, 109), ivec3(182, 36, 0), ivec3(146, 73, 0), ivec3(109, 73, 0), ivec3(36, 73, 0), ivec3(0, 109, 36), ivec3(0, 146, 0), ivec3(0, 73, 73), ivec3(0), ivec3(0), ivec3(0), ivec3(182), ivec3(0, 109, 219), ivec3(0, 73, 255), ivec3(146, 0, 255), ivec3(182, 0, 255), ivec3(255, 0, 146), ivec3(255, 0, 0), ivec3(219, 109, 0), ivec3(146, 109, 0), ivec3(36, 146, 0), ivec3(0, 146, 0), ivec3(0, 182, 109), ivec3(0, 146, 146), ivec3(0), ivec3(0), ivec3(0), ivec3(255), ivec3(109, 182, 255), ivec3(146, 146, 255), ivec3(219, 109, 255), ivec3(255, 0, 255), ivec3(255, 109, 255), ivec3(255, 146, 0), ivec3(255, 182, 0), ivec3(219, 219, 0), ivec3(109, 219, 0), ivec3(0, 255, 0), ivec3(73, 255, 219), ivec3(0, 255, 255), ivec3(0), ivec3(0), ivec3(0), ivec3(255), ivec3(182, 219, 255), ivec3(219, 182, 255), ivec3(255, 182, 255), ivec3(255, 146, 255), ivec3(255, 182, 182), ivec3(255, 219, 146), ivec3(255, 255, 73), ivec3(255, 255, 109), ivec3(182, 255, 73), ivec3(146, 255, 109), ivec3(73, 255, 219), ivec3(146, 219, 255), ivec3(0), ivec3(0), ivec3(0));

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 FrameHSize;
    highp float OriginalFPS;
    uint FrameCount;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float H_FREQ;
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float H_BLANK_FUZZ;
    highp float SHORTEN_ODD_FIELD_TIME;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float h_scale;
layout(location = 0) out highp vec4 FragColor;

highp vec3 apply_emphasis_max(inout highp vec3 color, int emphasis)
{
    if ((emphasis & 1) != 0)
    {
        color.x = 1.0;
    }
    if ((emphasis & 2) != 0)
    {
        color.y = 1.0;
    }
    if ((emphasis & 4) != 0)
    {
        color.z = 1.0;
    }
    return color;
}

void main()
{
    highp float output_x = vTexCoord.x * config.OutputSize.x;
    highp float active_width = config.OriginalSize.x * h_scale;
    highp float active_left = (config.OutputSize.x - active_width) * 0.5;
    highp float active_right = active_left + active_width;
    if ((output_x < active_left) || (output_x >= active_right))
    {
        FragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    highp vec3 _packed = texture(Source, vTexCoord).xyz;
    int color = clamp(int(floor((_packed.x * 15.0) + 0.5)), 0, 15);
    int level = clamp(int(floor((_packed.y * 3.0) + 0.5)), 0, 3);
    int emphasis = clamp(int(floor((_packed.z * 7.0) + 0.5)), 0, 7);
    int palette_index = (level * 16) + color;
    highp vec3 rgb = vec3(_200[palette_index]) / vec3(255.0);
    highp vec3 param = rgb;
    int param_1 = emphasis;
    highp vec3 _215 = apply_emphasis_max(param, param_1);
    rgb = _215;
    FragColor = vec4(rgb, 1.0);
}

