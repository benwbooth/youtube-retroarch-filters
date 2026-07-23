#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp float gamma;
    highp float shine;
    highp float blend;
    highp float soft;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 pixel_no;
in highp vec2 c11;
in highp vec4 c00_10;
in highp vec4 c20_01;
in highp vec4 c21_02;
in highp vec4 c12_22;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 c00_01;

highp float dist(highp vec2 coord, highp vec2 source)
{
    highp vec2 delta = coord - source;
    return sqrt(dot(delta, delta));
}

highp float color_bloom(highp vec3 color)
{
    highp float bright = dot(color, vec3(0.300000011920928955078125, 0.589999973773956298828125, 0.10999999940395355224609375));
    return mix(1.0 + global.shine, 1.0 - global.shine, bright);
}

highp vec3 lookup(highp vec2 pixel_no_1, highp float offset_x, highp float offset_y, highp vec3 color)
{
    highp vec2 offset = vec2(offset_x, offset_y);
    highp vec2 param = fract(pixel_no_1);
    highp vec2 param_1 = offset + vec2(0.5);
    highp float delta = dist(param, param_1);
    highp vec3 param_2 = color;
    return color * exp(((-global.gamma) * delta) * color_bloom(param_2));
}

void main()
{
    highp vec2 param = pixel_no;
    highp float param_1 = 0.0;
    highp float param_2 = 0.0;
    highp vec3 param_3 = texture(Source, c11).xyz;
    highp vec3 mid_color = lookup(param, param_1, param_2, param_3);
    highp vec3 color = vec3(0.0);
    highp vec2 param_4 = pixel_no;
    highp float param_5 = -1.0;
    highp float param_6 = -1.0;
    highp vec3 param_7 = texture(Source, c00_10.xy).xyz;
    color += lookup(param_4, param_5, param_6, param_7);
    highp vec2 param_8 = pixel_no;
    highp float param_9 = 0.0;
    highp float param_10 = -1.0;
    highp vec3 param_11 = texture(Source, c00_10.zw).xyz;
    color += lookup(param_8, param_9, param_10, param_11);
    highp vec2 param_12 = pixel_no;
    highp float param_13 = 1.0;
    highp float param_14 = -1.0;
    highp vec3 param_15 = texture(Source, c20_01.xy).xyz;
    color += lookup(param_12, param_13, param_14, param_15);
    highp vec2 param_16 = pixel_no;
    highp float param_17 = -1.0;
    highp float param_18 = 0.0;
    highp vec3 param_19 = texture(Source, c20_01.zw).xyz;
    color += lookup(param_16, param_17, param_18, param_19);
    color += mid_color;
    highp vec2 param_20 = pixel_no;
    highp float param_21 = 1.0;
    highp float param_22 = 0.0;
    highp vec3 param_23 = texture(Source, c21_02.xy).xyz;
    color += lookup(param_20, param_21, param_22, param_23);
    highp vec2 param_24 = pixel_no;
    highp float param_25 = -1.0;
    highp float param_26 = 1.0;
    highp vec3 param_27 = texture(Source, c21_02.zw).xyz;
    color += lookup(param_24, param_25, param_26, param_27);
    highp vec2 param_28 = pixel_no;
    highp float param_29 = 0.0;
    highp float param_30 = 1.0;
    highp vec3 param_31 = texture(Source, c12_22.xy).xyz;
    color += lookup(param_28, param_29, param_30, param_31);
    highp vec2 param_32 = pixel_no;
    highp float param_33 = 1.0;
    highp float param_34 = 1.0;
    highp vec3 param_35 = texture(Source, c12_22.zw).xyz;
    color += lookup(param_32, param_33, param_34, param_35);
    highp vec3 out_color = mix(mid_color * 1.2000000476837158203125, color, vec3(global.blend));
    FragColor = vec4(out_color, 1.0);
}

