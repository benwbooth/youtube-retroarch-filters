#version 300 es
precision highp float;
precision highp int;

const vec2 _356[5] = vec2[](vec2(0.0), vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, -1.0), vec2(0.0, 1.0));
const vec2 _414[9] = vec2[](vec2(0.0), vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, -1.0), vec2(0.0, 1.0), vec2(-1.0), vec2(1.0, -1.0), vec2(-1.0, 1.0), vec2(1.0));

struct UBO
{
    highp mat4 MVP;
    highp float PT_HIDE_CONTENT;
    highp float PT_PALETTE;
    highp float PT_PALETTE_INTENSITY;
    highp float PT_BACKING_BRIGHTNESS;
    highp float PT_POLARIZER;
    highp float PT_POLARIZER_TINT;
    highp float PT_SATURATION;
    highp float PT_HIGHLIGHTS;
    highp float PT_WHITE_BOOST;
    highp float PT_WHITE_TRANSPARENCY;
    highp float PT_BRIGHTNESS_GRID;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    highp float PT_ACCEL_ENABLE;
    highp float PT_ACCEL_SENSITIVITY;
    highp float PT_SHADOW_MOTION;
    highp float PT_SHADOW_MAX_OFFSET;
    highp float PT_SHADOW_MOTION_X;
    highp float PT_SHADOW_MOTION_Y;
    highp float PT_SHADOW_OFFSET_X;
    highp float PT_SHADOW_OFFSET_Y;
    highp float PT_ENABLE;
    highp float PT_BRIGHTNESS_MODE;
    highp float PT_SHADOW_ENABLE;
    highp float PT_SHADOW_BLUR;
    highp float PT_SHADOW_OPACITY;
    highp float PT_THRESHOLD;
    highp float PT_SHADOW_FAST_BLUR;
    highp float PT_PIXEL_MODE;
    highp float PT_BASE_ALPHA;
};

uniform Push param;

uniform highp sampler2D Source;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 shadow_offset_raw;
in highp float shadow_scale_factor;
in highp vec2 texel;

highp float getPerceptualBrightness(highp vec3 color)
{
    return ((0.2125999927520751953125 * color.x) + (0.715200006961822509765625 * color.y)) + (0.072200000286102294921875 * color.z);
}

bool isWhitePixel(highp vec3 color, highp float threshold)
{
    highp vec3 param_1 = color;
    highp float brightness = getPerceptualBrightness(param_1);
    highp float min_channel = min(min(color.x, color.y), color.z);
    bool _111 = brightness > threshold;
    bool _119;
    if (_111)
    {
        _119 = min_channel > (threshold * 0.89999997615814208984375);
    }
    else
    {
        _119 = _111;
    }
    return _119;
}

highp float hash(highp vec2 p)
{
    highp vec3 p3 = fract(p.xyx * 0.103100001811981201171875);
    p3 += vec3(dot(p3, p3.yzx + vec3(33.3300018310546875)));
    return fract((p3.x + p3.y) * p3.z);
}

highp float paperNoise(highp vec2 uv, highp float scale)
{
    highp vec2 p = (uv * scale) * 512.0;
    highp float n = 0.0;
    highp float amplitude = 0.5;
    highp float frequency = 1.0;
    for (int i = 0; i < 3; i++)
    {
        highp vec2 param_1 = p * frequency;
        n += (hash(param_1) * amplitude);
        amplitude *= 0.5;
        frequency *= 2.0;
    }
    return n;
}

highp vec3 generateProceduralBackground(highp vec2 uv)
{
    highp vec3 baseColor = vec3(global.PT_BACKING_BRIGHTNESS);
    highp vec2 param_1 = uv;
    highp float param_2 = 0.25;
    highp float grain = paperNoise(param_1, param_2);
    highp float grainOffset = (grain - 0.4375) * 0.064999997615814208984375;
    return baseColor + vec3(grainOffset);
}

highp float getGameBoyRGBSum(highp vec3 color)
{
    return ((color.x + color.y) + color.z) / 3.0;
}

highp float getBrightness(highp vec3 color)
{
    if (param.PT_BRIGHTNESS_MODE < 0.5)
    {
        highp vec3 param_1 = color;
        return getGameBoyRGBSum(param_1);
    }
    else
    {
        highp vec3 param_2 = color;
        return getPerceptualBrightness(param_2);
    }
}

void main()
{
    highp vec4 lcd_color = texture(Source, vTexCoord);
    highp vec4 output_color = lcd_color;
    if (param.PT_ENABLE < 0.5)
    {
        FragColor = output_color;
        return;
    }
    highp vec3 original_pixel = texture(Original, vTexCoord).xyz;
    if (global.PT_HIDE_CONTENT > 0.5)
    {
        lcd_color = vec4(1.0);
        original_pixel = vec3(1.0);
        output_color = lcd_color;
    }
    if (global.PT_HIGHLIGHTS < (-0.001000000047497451305389404296875))
    {
        highp vec3 param_1 = lcd_color.xyz;
        highp float luma = getPerceptualBrightness(param_1);
        highp vec4 _274 = lcd_color;
        highp vec3 _276 = _274.xyz * max(1.0 + (global.PT_HIGHLIGHTS * luma), 0.0);
        lcd_color.x = _276.x;
        lcd_color.y = _276.y;
        lcd_color.z = _276.z;
    }
    highp vec3 param_2 = original_pixel;
    highp float param_3 = param.PT_THRESHOLD;
    bool current_is_white = isWhitePixel(param_2, param_3);
    highp vec2 param_4 = vTexCoord;
    highp vec4 background = vec4(generateProceduralBackground(param_4), 1.0);
    bool _303 = param.PT_SHADOW_ENABLE > 0.5;
    bool _310;
    if (_303)
    {
        _310 = global.PT_HIDE_CONTENT < 1.5;
    }
    else
    {
        _310 = _303;
    }
    if (_310)
    {
        highp vec2 shadow_offset = ((-shadow_offset_raw) * shadow_scale_factor) * texel;
        highp float shadow_strength = 0.0;
        if (param.PT_SHADOW_BLUR > 0.100000001490116119384765625)
        {
            highp vec2 blur_dist = texel * (param.PT_SHADOW_BLUR * shadow_scale_factor);
            highp float blurred_shadow = 0.0;
            if (param.PT_SHADOW_FAST_BLUR < 0.5)
            {
                for (int i = 0; i < 5; i++)
                {
                    highp vec2 sample_pos = (vTexCoord + shadow_offset) + (_356[i] * blur_dist);
                    highp vec3 blur_sample = texture(Original, sample_pos).xyz;
                    highp float w = (i == 0) ? 4.0 : 2.0;
                    highp vec3 param_5 = blur_sample;
                    highp float blur_brightness = getBrightness(param_5);
                    blurred_shadow += ((1.0 - blur_brightness) * w);
                }
                shadow_strength = (blurred_shadow / 12.0) * param.PT_SHADOW_OPACITY;
            }
            else
            {
                highp float _442;
                for (int i_1 = 0; i_1 < 9; i_1++)
                {
                    highp vec2 sample_pos_1 = (vTexCoord + shadow_offset) + (_414[i_1] * blur_dist);
                    highp vec3 blur_sample_1 = texture(Original, sample_pos_1).xyz;
                    if (i_1 == 0)
                    {
                        _442 = 4.0;
                    }
                    else
                    {
                        _442 = (i_1 < 5) ? 2.0 : 1.0;
                    }
                    highp float w_1 = _442;
                    highp vec3 param_6 = blur_sample_1;
                    highp float blur_brightness_1 = getBrightness(param_6);
                    blurred_shadow += ((1.0 - blur_brightness_1) * w_1);
                }
                shadow_strength = (blurred_shadow / 16.0) * param.PT_SHADOW_OPACITY;
            }
        }
        else
        {
            highp vec3 center_source = texture(Original, vTexCoord + shadow_offset).xyz;
            highp vec3 param_7 = center_source;
            highp float shadow_source_brightness = getBrightness(param_7);
            shadow_strength = (1.0 - shadow_source_brightness) * param.PT_SHADOW_OPACITY;
        }
        highp float deadzone = (1.0 - param.PT_THRESHOLD) * param.PT_SHADOW_OPACITY;
        if (deadzone > 0.001000000047497451305389404296875)
        {
            shadow_strength = smoothstep(0.0, deadzone, shadow_strength) * shadow_strength;
        }
        highp vec4 _502 = background;
        highp vec4 _504 = background;
        highp vec3 _510 = mix(_502.xyz, _504.xyz * 0.20000000298023223876953125, vec3(shadow_strength));
        background.x = _510.x;
        background.y = _510.y;
        background.z = _510.z;
    }
    if (global.PT_PALETTE > 0.5)
    {
        highp vec3 bg_palette_color;
        if (global.PT_PALETTE < 1.5)
        {
            bg_palette_color = vec3(0.65100002288818359375, 0.675000011920928955078125, 0.51800000667572021484375);
        }
        else
        {
            if (global.PT_PALETTE < 2.5)
            {
                bg_palette_color = vec3(0.7200000286102294921875, 0.730000019073486328125, 0.660000026226043701171875);
            }
            else
            {
                if (global.PT_PALETTE < 3.5)
                {
                    bg_palette_color = vec3(0.765999972820281982421875, 0.730000019073486328125, 0.763000011444091796875);
                }
                else
                {
                    bg_palette_color = vec3(0.7599999904632568359375);
                }
            }
        }
        highp float max_ch = max(bg_palette_color.x, max(bg_palette_color.y, bg_palette_color.z));
        bg_palette_color *= (0.675000011920928955078125 / max_ch);
        highp vec3 tinted_background = clamp(vec3(bg_palette_color.x + mix(-1.0, 1.0, background.x), bg_palette_color.y + mix(-1.0, 1.0, background.y), bg_palette_color.z + mix(-1.0, 1.0, background.z)), vec3(0.0), vec3(1.0));
        highp vec4 _593 = background;
        highp vec3 _599 = mix(_593.xyz, tinted_background, vec3(global.PT_PALETTE_INTENSITY));
        background.x = _599.x;
        background.y = _599.y;
        background.z = _599.z;
    }
    highp vec3 brightness_source = original_pixel;
    if (global.PT_BRIGHTNESS_GRID > 0.001000000047497451305389404296875)
    {
        brightness_source = lcd_color.xyz;
        if (current_is_white)
        {
            highp float white_blend = smoothstep(0.0500000007450580596923828125, 1.0, global.PT_BRIGHTNESS_GRID);
            brightness_source = mix(original_pixel, lcd_color.xyz, vec3(white_blend));
        }
    }
    bool _632 = param.PT_PIXEL_MODE > 0.5;
    bool _638;
    if (_632)
    {
        _638 = param.PT_PIXEL_MODE < 1.5;
    }
    else
    {
        _638 = _632;
    }
    if (_638)
    {
        highp vec3 param_8 = brightness_source;
        highp float pixel_intensity = getBrightness(param_8);
        highp float transparency = (param.PT_BASE_ALPHA * pixel_intensity) * 2.66499996185302734375;
        bool _659;
        if (current_is_white)
        {
            _659 = global.PT_WHITE_BOOST > 0.5;
        }
        else
        {
            _659 = current_is_white;
        }
        if (_659)
        {
            transparency = max(transparency, global.PT_WHITE_TRANSPARENCY);
        }
        transparency = clamp(transparency, 0.0, 1.0);
        highp vec3 _674 = mix(lcd_color.xyz, background.xyz, vec3(transparency));
        output_color.x = _674.x;
        output_color.y = _674.y;
        output_color.z = _674.z;
    }
    else
    {
        bool should_apply = (param.PT_PIXEL_MODE < 0.5) ? current_is_white : true;
        if (should_apply)
        {
            highp vec3 param_9 = brightness_source;
            highp float pixel_intensity_1 = getBrightness(param_9);
            highp float pixel_alpha = (pixel_intensity_1 / 3.0) + param.PT_BASE_ALPHA;
            bool _708;
            if (current_is_white)
            {
                _708 = global.PT_WHITE_BOOST > 0.5;
            }
            else
            {
                _708 = current_is_white;
            }
            if (_708)
            {
                pixel_alpha = max(pixel_alpha, global.PT_WHITE_TRANSPARENCY);
            }
            pixel_alpha = clamp(pixel_alpha, 0.0, 1.0);
            highp vec3 _723 = mix(lcd_color.xyz, background.xyz, vec3(pixel_alpha));
            output_color.x = _723.x;
            output_color.y = _723.y;
            output_color.z = _723.z;
        }
    }
    bool _732 = global.PT_POLARIZER > 0.5;
    bool _739;
    if (_732)
    {
        _739 = global.PT_POLARIZER_TINT > 0.001000000047497451305389404296875;
    }
    else
    {
        _739 = _732;
    }
    if (_739)
    {
        highp vec3 polarizer = mix(vec3(1.0), vec3(0.939999997615814208984375, 1.0, 0.8650000095367431640625), vec3(global.PT_POLARIZER_TINT));
        highp vec4 _751 = output_color;
        highp vec3 _753 = _751.xyz * polarizer;
        output_color.x = _753.x;
        output_color.y = _753.y;
        output_color.z = _753.z;
    }
    if (global.PT_HIGHLIGHTS > 0.001000000047497451305389404296875)
    {
        highp vec3 param_10 = output_color.xyz;
        highp float luma_1 = getPerceptualBrightness(param_10);
        highp vec4 _770 = output_color;
        highp vec3 _780 = clamp(_770.xyz * (1.0 + (global.PT_HIGHLIGHTS * luma_1)), vec3(0.0), vec3(1.0));
        output_color.x = _780.x;
        output_color.y = _780.y;
        output_color.z = _780.z;
    }
    if (abs(global.PT_SATURATION - 1.0) > 0.001000000047497451305389404296875)
    {
        highp vec3 param_11 = output_color.xyz;
        highp float luma_2 = getPerceptualBrightness(param_11);
        highp vec4 _802 = output_color;
        highp vec3 _810 = clamp(mix(vec3(luma_2), _802.xyz, vec3(global.PT_SATURATION)), vec3(0.0), vec3(1.0));
        output_color.x = _810.x;
        output_color.y = _810.y;
        output_color.z = _810.z;
    }
    highp vec2 param_12 = gl_FragCoord.xy;
    highp vec4 _826 = output_color;
    highp vec3 _829 = _826.xyz + vec3((hash(param_12) - 0.5) / 255.0);
    output_color.x = _829.x;
    output_color.y = _829.y;
    output_color.z = _829.z;
    FragColor = output_color;
}

