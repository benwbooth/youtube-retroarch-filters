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
    highp vec4 PassOutputSize1;
    highp float contrast;
    highp float screen_light;
    highp float pixel_opacity;
    highp float bg_smoothing;
    highp float shadow_opacity;
    highp float shadow_offset_x;
    highp float shadow_offset_y;
    highp float screen_offset_x;
    highp float screen_offset_y;
    highp float shadow_enable;
    highp float palette;
    highp float integer_mode;
    highp float shadow_motion;
    highp float shadow_max_offset;
};

uniform Push registers;

uniform highp sampler2D COLOR_PALETTE;
uniform highp sampler2D PassOutput1;
uniform highp sampler2D BACKGROUND;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 shadow_offset;
in highp vec2 texel;
layout(location = 0) out highp vec4 FragColor;
in highp float resolution_scale;

highp vec4 get_bg_color()
{
    if (registers.palette < 0.5)
    {
        return texture(COLOR_PALETTE, vec2(0.25, 0.5));
    }
    else
    {
        if (registers.palette < 1.5)
        {
            return vec4(0.65100002288818359375, 0.675000011920928955078125, 0.51800000667572021484375, 1.0);
        }
        else
        {
            if (registers.palette < 2.5)
            {
                return vec4(0.736999988555908203125, 0.736999988555908203125, 0.736999988555908203125, 1.0);
            }
            else
            {
                if (registers.palette < 3.5)
                {
                    return vec4(1.0);
                }
                else
                {
                    if (registers.palette < 4.5)
                    {
                        return vec4(0.62699997425079345703125, 0.666999995708465576171875, 0.0240000002086162567138671875, 1.0);
                    }
                    else
                    {
                        if (registers.palette < 5.5)
                        {
                            return vec4(0.02700000070035457611083984375, 0.72899997234344482421875, 0.3689999878406524658203125, 1.0);
                        }
                        else
                        {
                            return vec4(0.02700000070035457611083984375, 0.72899997234344482421875, 0.607999980449676513671875, 1.0);
                        }
                    }
                }
            }
        }
    }
}

void main()
{
    highp vec2 tex = floor(registers.PassOutputSize1.xy * vTexCoord);
    tex = (tex + vec2(0.5)) * registers.PassOutputSize1.zw;
    highp vec4 bg_color_cached = get_bg_color();
    highp vec2 shadow_sample = vTexCoord - (shadow_offset + vec2(registers.screen_offset_x * texel.x, registers.screen_offset_y * texel.y));
    shadow_sample = clamp(shadow_sample, vec2(0.0), vec2(1.0) - texel);
    highp vec4 foreground = texture(PassOutput1, tex - vec2(registers.screen_offset_x * texel.x, registers.screen_offset_y * texel.y));
    highp vec4 background = texture(BACKGROUND, vTexCoord);
    highp vec4 shadows = texture(Source, shadow_sample);
    foreground *= bg_color_cached;
    highp float bg_test = 0.0;
    if (foreground.w > 0.0)
    {
        bg_test = 1.0;
    }
    background -= (((background - vec4(0.5)) * registers.bg_smoothing) * bg_test);
    highp float _201 = background.x;
    highp float _207 = background.y;
    highp float _214 = background.z;
    highp vec3 _221 = clamp(vec3(bg_color_cached.x + mix(-1.0, 1.0, _201), bg_color_cached.y + mix(-1.0, 1.0, _207), bg_color_cached.z + mix(-1.0, 1.0, _214)), vec3(0.0), vec3(1.0));
    background.x = _221.x;
    background.y = _221.y;
    background.z = _221.z;
    highp vec4 out_color = ((shadows * shadows.w) * ((registers.contrast * registers.shadow_opacity) * registers.shadow_enable)) + (background * (1.0 - (shadows.w * ((registers.contrast * registers.shadow_opacity) * registers.shadow_enable))));
    out_color = ((foreground * foreground.w) * registers.contrast) + (out_color * (registers.screen_light - ((foreground.w * registers.contrast) * registers.pixel_opacity)));
    FragColor = out_color;
}

