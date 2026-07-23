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
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float LCD_blending;
    highp float original_blending;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PASS1;

in highp vec2 tex_coord_1;
in highp vec2 lower_bound;
in highp vec2 upper_bound;
in highp vec2 tex_coord_2;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 simple_blur(inout highp vec4 COLOR)
{
    highp vec2 new_tex_coord_1 = clamp(tex_coord_1, lower_bound, upper_bound);
    highp vec2 new_tex_coord_2 = clamp(tex_coord_2, lower_bound, upper_bound);
    highp vec4 adjacent_texel_1 = texture(Source, new_tex_coord_1);
    highp vec4 adjacent_texel_2 = texture(Source, new_tex_coord_2);
    highp vec4 adjacent_texel_3 = texture(PASS1, new_tex_coord_1);
    highp vec4 adjacent_texel_4 = texture(PASS1, new_tex_coord_2);
    highp vec3 LCD_color = ((COLOR.xyz - adjacent_texel_1.xyz) + (COLOR.xyz - adjacent_texel_2.xyz)) * params.LCD_blending;
    highp vec3 original_color = ((COLOR.xyz - adjacent_texel_3.xyz) + (COLOR.xyz - adjacent_texel_4.xyz)) * params.original_blending;
    highp vec4 _94 = COLOR;
    highp vec3 _96 = _94.xyz - (original_color + LCD_color);
    COLOR.x = _96.x;
    COLOR.y = _96.y;
    COLOR.z = _96.z;
    return COLOR;
}

void main()
{
    highp vec4 out_color = texture(Source, vTexCoord);
    bool is_on_line = abs(out_color.w - 0.5) < 0.100000001490116119384765625;
    highp vec4 param = out_color;
    highp vec4 _128 = simple_blur(param);
    out_color = (_128 * float(is_on_line)) + (out_color * float(!is_on_line));
    FragColor = out_color;
}

