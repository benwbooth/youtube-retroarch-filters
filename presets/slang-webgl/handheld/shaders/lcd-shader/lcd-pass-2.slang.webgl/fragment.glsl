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
    highp float LCD_to_input_ratio;
    highp float bg_tint_r;
    highp float bg_tint_g;
    highp float bg_tint_b;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D PASS1;
uniform highp sampler2D BACKGROUND;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec3 bg_tint;

void main()
{
    bg_tint = vec3(params.bg_tint_r, params.bg_tint_g, params.bg_tint_b);
    highp vec4 lcd_color = texture(Source, vTexCoord);
    highp vec4 input_color = texture(PASS1, vTexCoord);
    highp vec4 bg_color = texture(BACKGROUND, vTexCoord);
    highp vec4 out_color = vec4((lcd_color.xyz * params.LCD_to_input_ratio) + (input_color.xyz * (1.0 - params.LCD_to_input_ratio)), input_color.w);
    highp float _78 = bg_color.x;
    highp float _85 = bg_color.y;
    highp float _92 = bg_color.z;
    highp vec3 _99 = clamp(vec3(bg_tint.x + mix(-1.0, 1.0, _78), bg_tint.y + mix(-1.0, 1.0, _85), bg_tint.z + mix(-1.0, 1.0, _92)), vec3(0.0), vec3(1.0));
    bg_color.x = _99.x;
    bg_color.y = _99.y;
    bg_color.z = _99.z;
    highp float _109 = out_color.w;
    highp vec4 _114 = out_color;
    highp float _117 = out_color.w;
    highp vec3 _122 = (bg_color.xyz * float(_109 == 0.0)) + (_114.xyz * float(!(_117 == 0.0)));
    out_color.x = _122.x;
    out_color.y = _122.y;
    out_color.z = _122.z;
    FragColor = out_color;
}

