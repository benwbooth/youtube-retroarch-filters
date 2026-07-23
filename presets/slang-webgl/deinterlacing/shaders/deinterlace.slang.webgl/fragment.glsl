#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
    highp float interlace_bff;
    highp float force_noninterlaced;
    highp float interlace_1080;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float interlaced;
layout(location = 0) out highp vec4 FragColor;

highp vec3 tex2D_linearize(highp sampler2D tex, highp vec2 uv)
{
    return pow(texture(tex, uv).xyz, vec3(2.2000000476837158203125));
}

void main()
{
    highp vec2 v_step = vec2(0.0, registers.SourceSize.w);
    highp vec2 param = vTexCoord;
    highp vec3 curr_line = tex2D_linearize(Source, param);
    highp vec2 param_1 = vTexCoord - v_step;
    highp vec3 last_line = tex2D_linearize(Source, param_1);
    highp vec2 param_2 = vTexCoord + v_step;
    highp vec3 next_line = tex2D_linearize(Source, param_2);
    highp vec3 interpolated_line = (last_line + next_line) * 0.5;
    highp float modulus = interlaced + 1.0;
    highp float field_offset = mod(float(registers.FrameCount) + registers.interlace_bff, modulus);
    highp float curr_line_texel = vTexCoord.y * registers.SourceSize.y;
    highp float line_num_last = floor(curr_line_texel - 0.4995000064373016357421875);
    highp float wrong_field = mod(line_num_last + field_offset, modulus);
    highp vec3 color = mix(curr_line, interpolated_line, vec3(wrong_field));
    FragColor = vec4(pow(color, vec3(0.4545454680919647216796875)), 1.0);
}

