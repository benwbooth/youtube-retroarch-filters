#version 300 es
precision highp float;
precision highp int;

const vec2 _574[5] = vec2[](vec2(0.0), vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, -1.0), vec2(0.0, 1.0));
const vec2 _631[9] = vec2[](vec2(0.0), vec2(-1.0, 0.0), vec2(1.0, 0.0), vec2(0.0, -1.0), vec2(0.0, 1.0), vec2(-1.0), vec2(1.0, -1.0), vec2(-1.0, 1.0), vec2(1.0));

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
    highp float PT_SUNLIGHT_ENABLE;
    highp float PT_GLARE_INTENSITY;
    highp float PT_GLARE_SIZE;
    highp float PT_REFLECT_ENABLE;
    highp float PT_REFLECT_INTENSITY;
    highp float PT_REFLECT_SPREAD;
    highp float PT_REFLECT_BIAS;
    highp float PT_REFLECT_WARM;
    highp float PT_RAINBOW_INTENSITY;
    highp float PT_FILM_TUNING;
    highp float PT_FILM_NOISE;
    highp float PT_FILM_SCALE;
    highp float PT_LIGHT_HEIGHT;
    highp float PT_LIGHT_SPREAD;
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
    highp float PT_RAINBOW_ENABLE;
    highp float PT_GLARE_ENABLE;
    highp float PT_LIGHT_RANGE;
    highp float PT_LIGHT_X;
    highp float PT_LIGHT_Y;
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
in highp vec2 light_pos;

highp float getPerceptualBrightness(highp vec3 color)
{
    return ((0.2125999927520751953125 * color.x) + (0.715200006961822509765625 * color.y)) + (0.072200000286102294921875 * color.z);
}

bool isWhitePixel(highp vec3 color, highp float threshold)
{
    highp vec3 param_1 = color;
    highp float brightness = getPerceptualBrightness(param_1);
    highp float min_channel = min(min(color.x, color.y), color.z);
    bool _122 = brightness > threshold;
    bool _130;
    if (_122)
    {
        _130 = min_channel > (threshold * 0.89999997615814208984375);
    }
    else
    {
        _130 = _122;
    }
    return _130;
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

highp float smoothValue(highp vec2 p)
{
    highp vec2 i = floor(p);
    highp vec2 f = fract(p);
    f = (f * f) * (vec2(3.0) - (f * 2.0));
    highp vec2 param_1 = i;
    highp float a = hash(param_1);
    highp vec2 param_2 = i + vec2(1.0, 0.0);
    highp float b = hash(param_2);
    highp vec2 param_3 = i + vec2(0.0, 1.0);
    highp float c = hash(param_3);
    highp vec2 param_4 = i + vec2(1.0);
    highp float d = hash(param_4);
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

highp float filmNoise(highp vec2 uv, highp float scale)
{
    highp vec2 p = (uv * scale) * 8.0;
    highp float n = 0.0;
    highp float amplitude = 0.5;
    highp float frequency = 1.0;
    for (int i = 0; i < 3; i++)
    {
        highp vec2 param_1 = p * frequency;
        n += (smoothValue(param_1) * amplitude);
        amplitude *= 0.5;
        frequency *= 2.0;
    }
    return n;
}

highp vec3 qwpSpectralTint(highp float gamma_eff)
{
    highp vec3 tint = vec3(0.0);
    highp float c0 = cos(0.0314159281551837921142578125 * gamma_eff);
    tint += ((vec3(0.0, 0.0, 0.02607499994337558746337890625) * c0) * c0);
    highp float c1 = cos(0.028399638831615447998046875 * gamma_eff);
    tint += ((vec3(0.14122299849987030029296875, 0.0, 0.3688940107822418212890625) * c1) * c1);
    highp float c2 = cos(0.0258742272853851318359375 * gamma_eff);
    tint += ((vec3(0.0, 0.480861008167266845703125, 0.47347700595855712890625) * c2) * c2);
    highp float c3 = cos(0.02380952425301074981689453125 * gamma_eff);
    tint += ((vec3(0.081095002591609954833984375, 0.81284797191619873046875, 0.3398250043392181396484375) * c3) * c3);
    highp float c4 = cos(0.02199114859104156494140625 * gamma_eff);
    tint += ((vec3(0.783356010913848876953125, 0.793891012668609619140625, 0.13494099676609039306640625) * c4) * c4);
    highp float c5 = cos(0.02046244032680988311767578125 * gamma_eff);
    tint += ((vec3(0.97243201732635498046875, 0.4239909946918487548828125, 0.2154760062694549560546875) * c5) * c5);
    highp float c6 = cos(0.0191385708749294281005859375 * gamma_eff);
    tint += ((vec3(0.64832198619842529296875, 0.114430002868175506591796875, 0.0) * c6) * c6);
    highp float peak = max(tint.x, max(tint.y, tint.z));
    if (peak > 0.001000000047497451305389404296875)
    {
        tint /= vec3(peak);
    }
    return tint;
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
        highp vec4 _494 = lcd_color;
        highp vec3 _496 = _494.xyz * max(1.0 + (global.PT_HIGHLIGHTS * luma), 0.0);
        lcd_color.x = _496.x;
        lcd_color.y = _496.y;
        lcd_color.z = _496.z;
    }
    highp vec3 param_2 = original_pixel;
    highp float param_3 = param.PT_THRESHOLD;
    bool current_is_white = isWhitePixel(param_2, param_3);
    highp vec2 param_4 = vTexCoord;
    highp vec4 background = vec4(generateProceduralBackground(param_4), 1.0);
    bool _523 = param.PT_SHADOW_ENABLE > 0.5;
    bool _530;
    if (_523)
    {
        _530 = global.PT_HIDE_CONTENT < 1.5;
    }
    else
    {
        _530 = _523;
    }
    if (_530)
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
                    highp vec2 sample_pos = (vTexCoord + shadow_offset) + (_574[i] * blur_dist);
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
                highp float _659;
                for (int i_1 = 0; i_1 < 9; i_1++)
                {
                    highp vec2 sample_pos_1 = (vTexCoord + shadow_offset) + (_631[i_1] * blur_dist);
                    highp vec3 blur_sample_1 = texture(Original, sample_pos_1).xyz;
                    if (i_1 == 0)
                    {
                        _659 = 4.0;
                    }
                    else
                    {
                        _659 = (i_1 < 5) ? 2.0 : 1.0;
                    }
                    highp float w_1 = _659;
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
        highp vec4 _718 = background;
        highp vec4 _720 = background;
        highp vec3 _726 = mix(_718.xyz, _720.xyz * 0.20000000298023223876953125, vec3(shadow_strength));
        background.x = _726.x;
        background.y = _726.y;
        background.z = _726.z;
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
        highp vec4 _809 = background;
        highp vec3 _815 = mix(_809.xyz, tinted_background, vec3(global.PT_PALETTE_INTENSITY));
        background.x = _815.x;
        background.y = _815.y;
        background.z = _815.z;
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
    bool _849 = param.PT_PIXEL_MODE > 0.5;
    bool _855;
    if (_849)
    {
        _855 = param.PT_PIXEL_MODE < 1.5;
    }
    else
    {
        _855 = _849;
    }
    if (_855)
    {
        highp vec3 param_8 = brightness_source;
        highp float pixel_intensity = getBrightness(param_8);
        highp float transparency = (param.PT_BASE_ALPHA * pixel_intensity) * 2.66499996185302734375;
        bool _876;
        if (current_is_white)
        {
            _876 = global.PT_WHITE_BOOST > 0.5;
        }
        else
        {
            _876 = current_is_white;
        }
        if (_876)
        {
            transparency = max(transparency, global.PT_WHITE_TRANSPARENCY);
        }
        transparency = clamp(transparency, 0.0, 1.0);
        highp vec3 _892 = mix(lcd_color.xyz, background.xyz, vec3(transparency));
        output_color.x = _892.x;
        output_color.y = _892.y;
        output_color.z = _892.z;
    }
    else
    {
        bool should_apply = (param.PT_PIXEL_MODE < 0.5) ? current_is_white : true;
        if (should_apply)
        {
            highp vec3 param_9 = brightness_source;
            highp float pixel_intensity_1 = getBrightness(param_9);
            highp float pixel_alpha = (pixel_intensity_1 / 3.0) + param.PT_BASE_ALPHA;
            bool _926;
            if (current_is_white)
            {
                _926 = global.PT_WHITE_BOOST > 0.5;
            }
            else
            {
                _926 = current_is_white;
            }
            if (_926)
            {
                pixel_alpha = max(pixel_alpha, global.PT_WHITE_TRANSPARENCY);
            }
            pixel_alpha = clamp(pixel_alpha, 0.0, 1.0);
            highp vec3 _941 = mix(lcd_color.xyz, background.xyz, vec3(pixel_alpha));
            output_color.x = _941.x;
            output_color.y = _941.y;
            output_color.z = _941.z;
        }
    }
    bool _950 = global.PT_POLARIZER > 0.5;
    bool _957;
    if (_950)
    {
        _957 = global.PT_POLARIZER_TINT > 0.001000000047497451305389404296875;
    }
    else
    {
        _957 = _950;
    }
    if (_957)
    {
        highp vec3 polarizer = mix(vec3(1.0), vec3(0.939999997615814208984375, 1.0, 0.8650000095367431640625), vec3(global.PT_POLARIZER_TINT));
        highp vec4 _969 = output_color;
        highp vec3 _971 = _969.xyz * polarizer;
        output_color.x = _971.x;
        output_color.y = _971.y;
        output_color.z = _971.z;
    }
    if (global.PT_HIGHLIGHTS > 0.001000000047497451305389404296875)
    {
        highp vec3 param_10 = output_color.xyz;
        highp float luma_1 = getPerceptualBrightness(param_10);
        highp vec4 _988 = output_color;
        highp vec3 _998 = clamp(_988.xyz * (1.0 + (global.PT_HIGHLIGHTS * luma_1)), vec3(0.0), vec3(1.0));
        output_color.x = _998.x;
        output_color.y = _998.y;
        output_color.z = _998.z;
    }
    if (abs(global.PT_SATURATION - 1.0) > 0.001000000047497451305389404296875)
    {
        highp vec3 param_11 = output_color.xyz;
        highp float luma_2 = getPerceptualBrightness(param_11);
        highp vec4 _1020 = output_color;
        highp vec3 _1028 = clamp(mix(vec3(luma_2), _1020.xyz, vec3(global.PT_SATURATION)), vec3(0.0), vec3(1.0));
        output_color.x = _1028.x;
        output_color.y = _1028.y;
        output_color.z = _1028.z;
    }
    bool _1038 = global.PT_SUNLIGHT_ENABLE > 0.5;
    bool _1058;
    if (_1038)
    {
        bool _1043 = param.PT_RAINBOW_ENABLE > 0.5;
        bool _1050;
        if (!_1043)
        {
            _1050 = param.PT_GLARE_ENABLE > 0.5;
        }
        else
        {
            _1050 = _1043;
        }
        bool _1057;
        if (!_1050)
        {
            _1057 = global.PT_REFLECT_ENABLE > 0.5;
        }
        else
        {
            _1057 = _1050;
        }
        _1058 = _1057;
    }
    else
    {
        _1058 = _1038;
    }
    if (_1058)
    {
        highp float aspect_ratio = param.OutputSize.x / param.OutputSize.y;
        highp vec2 to_light = (vTexCoord - light_pos) * vec2(aspect_ratio, 1.0);
        highp float dist_sq = 0.0;
        bool _1078 = global.PT_REFLECT_ENABLE > 0.5;
        bool _1085;
        if (!_1078)
        {
            _1085 = param.PT_GLARE_ENABLE > 0.5;
        }
        else
        {
            _1085 = _1078;
        }
        if (_1085)
        {
            dist_sq = dot(to_light, to_light);
        }
        bool _1093 = param.PT_RAINBOW_ENABLE > 0.5;
        bool _1099;
        if (_1093)
        {
            _1099 = global.PT_RAINBOW_INTENSITY > 0.001000000047497451305389404296875;
        }
        else
        {
            _1099 = _1093;
        }
        if (_1099)
        {
            highp float dist_xy = length(to_light);
            highp float gamma_0 = 275.0 * global.PT_FILM_TUNING;
            highp float angle_incidence;
            if (global.PT_LIGHT_HEIGHT < 0.00999999977648258209228515625)
            {
                angle_incidence = dist_xy * global.PT_LIGHT_SPREAD;
            }
            else
            {
                angle_incidence = atan(dist_xy, global.PT_LIGHT_HEIGHT) * global.PT_LIGHT_SPREAD;
            }
            angle_incidence = clamp(angle_incidence, 0.0, 1.39999997615814208984375);
            highp float sin_theta_r = sin(angle_incidence) / 1.5;
            highp float cos_theta_r = sqrt(1.0 - (sin_theta_r * sin_theta_r));
            highp float gamma_eff = gamma_0 * cos_theta_r;
            if (global.PT_FILM_NOISE > 0.001000000047497451305389404296875)
            {
                highp vec2 noise_uv = vec2(vTexCoord.x * aspect_ratio, vTexCoord.y);
                highp vec2 param_12 = noise_uv;
                highp float param_13 = global.PT_FILM_SCALE;
                highp float _noise = filmNoise(param_12, param_13) - 0.4375;
                gamma_eff *= (1.0 + (_noise * global.PT_FILM_NOISE));
            }
            highp float param_14 = gamma_eff;
            highp vec3 tint = qwpSpectralTint(param_14);
            highp float tint_strength = global.PT_RAINBOW_INTENSITY;
            highp vec3 param_15 = original_pixel;
            highp float reflectivity = mix(0.02999999932944774627685546875, 1.0, getBrightness(param_15));
            tint_strength *= reflectivity;
            tint *= (original_pixel * original_pixel);
            highp vec3 tinted = output_color.xyz * mix(vec3(1.0), tint, vec3(tint_strength));
            highp vec3 param_16 = output_color.xyz;
            highp float orig_luma = getPerceptualBrightness(param_16);
            highp vec3 param_17 = tinted;
            highp float tinted_luma = getPerceptualBrightness(param_17);
            if (tinted_luma > 0.001000000047497451305389404296875)
            {
                tinted *= (orig_luma / tinted_luma);
            }
            output_color.x = tinted.x;
            output_color.y = tinted.y;
            output_color.z = tinted.z;
        }
        if (global.PT_REFLECT_ENABLE > 0.5)
        {
            highp float spread_sq = global.PT_REFLECT_SPREAD * global.PT_REFLECT_SPREAD;
            highp float reflect_strength = exp((-dist_sq) / (2.0 * spread_sq));
            reflect_strength = (reflect_strength * global.PT_REFLECT_INTENSITY) + global.PT_REFLECT_BIAS;
            highp vec3 reflect_color = mix(vec3(1.0), vec3(1.0, 0.949999988079071044921875, 0.85000002384185791015625), vec3(global.PT_REFLECT_WARM));
            highp vec4 _1266 = output_color;
            highp vec3 _1268 = _1266.xyz + (reflect_color * reflect_strength);
            output_color.x = _1268.x;
            output_color.y = _1268.y;
            output_color.z = _1268.z;
        }
        bool _1277 = param.PT_GLARE_ENABLE > 0.5;
        bool _1284;
        if (_1277)
        {
            _1284 = global.PT_GLARE_INTENSITY > 0.001000000047497451305389404296875;
        }
        else
        {
            _1284 = _1277;
        }
        if (_1284)
        {
            highp float size_sq = global.PT_GLARE_SIZE * global.PT_GLARE_SIZE;
            highp float glare_strength = exp((-dist_sq) / (2.0 * size_sq)) * global.PT_GLARE_INTENSITY;
            highp vec4 _1304 = output_color;
            highp vec3 _1309 = mix(_1304.xyz, vec3(1.0), vec3(clamp(glare_strength, 0.0, 0.85000002384185791015625)));
            output_color.x = _1309.x;
            output_color.y = _1309.y;
            output_color.z = _1309.z;
        }
    }
    highp vec2 param_18 = gl_FragCoord.xy;
    highp vec4 _1325 = output_color;
    highp vec3 _1328 = _1325.xyz + vec3((hash(param_18) - 0.5) / 255.0);
    output_color.x = _1328.x;
    output_color.y = _1328.y;
    output_color.z = _1328.z;
    FragColor = output_color;
}

