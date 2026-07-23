#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float AMBI_STRETCH;
    highp float AMBI_INT_OFFSET;
    highp float DO_AMBILIGHT;
    highp float AMBI_FALLOFF;
    highp float AMBI_POWER;
    highp float AMBI_GAMMA;
    highp float AMBI_STEPS;
};

uniform UBO global;

struct Push
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D ambi_temporal_passFeedback;
uniform highp sampler2D avglum_passFeedback;
uniform highp sampler2D avglum_pass;

in highp float vAMBI_POWER;
in highp float vLedBorder_min;
in highp float vSmpBorder_min;
in highp float lod;
in highp float vLed_step;
in highp float vSmp_step;
in highp float vLedBorder_max;
in highp float vSmpBorder_max;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vPre_pass_coords;

highp vec2 zoomxy(highp vec2 in_coords, highp vec2 zoom_factor)
{
    highp vec2 off = (vec2(1.0) / (zoom_factor * 2.0)) - vec2(0.5);
    return (in_coords / zoom_factor) - off;
}

highp float fcircle_smooth(highp vec2 coords, highp vec2 middle, highp float f_radius, highp float FALLOFF)
{
    highp float fdistance = distance(middle, vec2(coords.x, coords.y));
    return 1.0 - smoothstep(f_radius - FALLOFF, f_radius + FALLOFF, fdistance);
}

highp vec3 pixel_push_luminance(highp vec3 c, highp float strength)
{
    if (strength == 0.0)
    {
        return c;
    }
    highp float whiteness = max(max(c.x, c.y), c.z);
    whiteness = clamp(whiteness, 0.0, 1.0);
    return c * (vec3(1.0) + vec3((1.0 - whiteness) * strength));
}

highp vec3 ambi_push_pass(highp vec2 coords, highp float f_lod)
{
    highp vec3 pixel_out = textureLod(Source, coords, f_lod).xyz;
    pixel_out = pow(pixel_out, vec3(global.AMBI_GAMMA));
    highp vec3 param = pixel_out;
    highp float param_1 = vAMBI_POWER;
    pixel_out = pixel_push_luminance(param, param_1);
    return pixel_out;
}

highp vec3 ambi_pre_pass(inout highp vec2 coords)
{
    highp float z1 = distance(vec2(0.5), coords);
    highp vec2 param = coords;
    highp vec2 param_1 = vec2(1.0 + z1);
    highp vec2 zoomed_coords = zoomxy(param, param_1);
    coords = mix(coords, zoomed_coords, vec2(global.AMBI_STRETCH * 0.5));
    highp float lAMBI_FALLOFF = global.AMBI_FALLOFF + ((z1 * global.AMBI_STRETCH) * 0.5);
    highp vec3 pixel_out = vec3(0.0);
    highp vec2 led_point = vec2(vLedBorder_min);
    highp vec2 smp_point = vec2(vSmpBorder_min);
    for (int i = 1; i <= 8; i++)
    {
        highp vec2 param_2 = coords;
        highp vec2 param_3 = led_point;
        highp float param_4 = 0.001000000047497451305389404296875;
        highp float param_5 = lAMBI_FALLOFF;
        highp float circle_shape = fcircle_smooth(param_2, param_3, param_4, param_5);
        highp vec2 param_6 = smp_point;
        highp float param_7 = lod;
        highp vec3 circle_color = ambi_push_pass(param_6, param_7);
        pixel_out += (circle_color * circle_shape);
        led_point.y += vLed_step;
        smp_point.y += vSmp_step;
    }
    led_point = vec2(vLedBorder_max, vLedBorder_min);
    smp_point = vec2(vSmpBorder_max, vSmpBorder_min);
    for (int i_1 = 1; i_1 <= 8; i_1++)
    {
        highp vec2 param_8 = coords;
        highp vec2 param_9 = led_point;
        highp float param_10 = 0.001000000047497451305389404296875;
        highp float param_11 = lAMBI_FALLOFF;
        highp float circle_shape_1 = fcircle_smooth(param_8, param_9, param_10, param_11);
        highp vec2 param_12 = smp_point;
        highp float param_13 = lod;
        highp vec3 circle_color_1 = ambi_push_pass(param_12, param_13);
        pixel_out += (circle_color_1 * circle_shape_1);
        led_point.y += vLed_step;
        smp_point.y += vSmp_step;
    }
    led_point = vec2(vLedBorder_min + vLed_step, vLedBorder_min);
    smp_point = vec2(vSmpBorder_min + vSmp_step, vSmpBorder_min);
    for (int i_2 = 1; i_2 <= 6; i_2++)
    {
        highp vec2 param_14 = coords;
        highp vec2 param_15 = led_point;
        highp float param_16 = 0.001000000047497451305389404296875;
        highp float param_17 = lAMBI_FALLOFF;
        highp float circle_shape_2 = fcircle_smooth(param_14, param_15, param_16, param_17);
        highp vec2 param_18 = smp_point;
        highp float param_19 = lod;
        highp vec3 circle_color_2 = ambi_push_pass(param_18, param_19);
        pixel_out += (circle_color_2 * circle_shape_2);
        led_point.x += vLed_step;
        smp_point.x += vSmp_step;
    }
    led_point = vec2(vLedBorder_min + vLed_step, vLedBorder_max);
    smp_point = vec2(vSmpBorder_min + vSmp_step, vSmpBorder_max);
    for (int i_3 = 1; i_3 <= 6; i_3++)
    {
        highp vec2 param_20 = coords;
        highp vec2 param_21 = led_point;
        highp float param_22 = 0.001000000047497451305389404296875;
        highp float param_23 = lAMBI_FALLOFF;
        highp float circle_shape_3 = fcircle_smooth(param_20, param_21, param_22, param_23);
        highp vec2 param_24 = smp_point;
        highp float param_25 = lod;
        highp vec3 circle_color_3 = ambi_push_pass(param_24, param_25);
        pixel_out += (circle_color_3 * circle_shape_3);
        led_point.x += vLed_step;
        smp_point.x += vSmp_step;
    }
    return pow(pixel_out, vec3(1.0) / vec3(1.0 + global.AMBI_STRETCH));
}

highp float ambi_step(highp float start, highp float end, highp float mystep)
{
    highp float diff = start - end;
    if (abs(diff) < mystep)
    {
        return end;
    }
    if (start >= end)
    {
        return start - mystep;
    }
    else
    {
        return start + mystep;
    }
}

highp vec3 ambi_step_rgb(highp vec3 s, highp vec3 d, highp vec3 mystep)
{
    highp float param = s.x;
    highp float param_1 = d.x;
    highp float param_2 = mystep.x;
    highp float param_3 = s.y;
    highp float param_4 = d.y;
    highp float param_5 = mystep.y;
    highp float param_6 = s.z;
    highp float param_7 = d.z;
    highp float param_8 = mystep.z;
    return vec3(ambi_step(param, param_1, param_2), ambi_step(param_3, param_4, param_5), ambi_step(param_6, param_7, param_8));
}

highp vec4 pixel_ambilight(highp vec2 local_pre_pass_coords)
{
    highp vec4 past_pixel_vec4 = texture(ambi_temporal_passFeedback, vTexCoord);
    highp vec2 param = local_pre_pass_coords;
    highp vec3 _472 = ambi_pre_pass(param);
    highp vec3 present_pixel = _472;
    highp vec3 past_pixel = past_pixel_vec4.xyz;
    highp float scene_change_remaining = past_pixel_vec4.w;
    highp float past_avg_lum = texture(avglum_passFeedback, vec2(0.25)).w;
    highp float present_avg_lum = texture(avglum_pass, vec2(0.25)).w;
    highp float diff_avg_lum = abs(past_avg_lum - present_avg_lum);
    if (diff_avg_lum >= 0.070000000298023223876953125)
    {
        scene_change_remaining = 1.0;
    }
    highp vec3 mystep;
    if (scene_change_remaining > 0.0)
    {
        mystep = vec3(max(1.0 / global.AMBI_STEPS, 0.25));
        scene_change_remaining -= 0.25;
    }
    else
    {
        mystep = abs((past_pixel - present_pixel) / vec3(global.AMBI_STEPS));
    }
    highp vec3 param_1 = past_pixel;
    highp vec3 param_2 = present_pixel;
    highp vec3 param_3 = mystep;
    return vec4(ambi_step_rgb(param_1, param_2, param_3), scene_change_remaining);
}

void main()
{
    if (mod(float(params.FrameCount), 2.0) != 1.0)
    {
        highp vec4 past_sampler = texture(ambi_temporal_passFeedback, vTexCoord);
        past_sampler = max(past_sampler, vec4(0.0));
        FragColor = past_sampler;
        return;
    }
    highp vec2 param = vPre_pass_coords;
    FragColor = pixel_ambilight(param);
}

