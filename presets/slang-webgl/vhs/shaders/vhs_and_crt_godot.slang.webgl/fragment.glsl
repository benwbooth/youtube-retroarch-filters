#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float godot_scanlines_opacity;
    highp float godot_scanlines_width;
    highp float godot_grille_opacity;
    highp float godot_pixelate;
    highp float godot_roll;
    highp float godot_roll_speed;
    highp float godot_roll_size;
    highp float godot_roll_variation;
    highp float godot_distort_intensity;
    highp float godot_noise_opacity;
    highp float godot_noise_speed;
    highp float godot_static_noise_intensity;
    highp float godot_aberration;
    highp float godot_brightness;
    highp float godot_discolor;
    highp float godot_warp_amount;
    highp float godot_clip_warp;
    highp float godot_vignette_intensity;
    highp float godot_vignette_opacity;
    highp float godot_moire;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    int FrameDirection;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
bool overlay;
highp float scanlines_opacity;
highp float scanlines_width;
highp float grille_opacity;
highp vec2 resolution;
bool pixelate;
bool roll;
highp float roll_speed;
highp float roll_size;
highp float roll_variation;
highp float distort_intensity;
highp float noise_opacity;
highp float noise_speed;
highp float static_noise_intensity;
highp float aberration;
highp float brightness;
bool discolor;
highp float warp_amount;
bool clip_warp;
highp float vignette_intensity;
highp float vignette_opacity;
bool moire;

highp vec2 warp(highp vec2 uv)
{
    highp vec2 delta = uv - vec2(0.5);
    highp float delta2 = dot(delta, delta);
    highp float delta4 = delta2 * delta2;
    highp float delta_offset = delta4 * warp_amount;
    return uv + (delta * delta_offset);
}

highp vec2 random(inout highp vec2 uv)
{
    uv = vec2(dot(uv, vec2(127.09999847412109375, 311.70001220703125)), dot(uv, vec2(269.5, 183.3000030517578125)));
    return vec2(-1.0) + (fract(sin(uv) * 43758.546875) * 2.0);
}

highp float _noise(highp vec2 uv)
{
    highp vec2 uv_index = floor(uv);
    highp vec2 uv_fract = fract(uv);
    highp vec2 blur = smoothstep(vec2(0.0), vec2(1.0), uv_fract);
    highp vec2 param = uv_index + vec2(0.0);
    highp vec2 _175 = random(param);
    highp vec2 param_1 = uv_index + vec2(1.0, 0.0);
    highp vec2 _183 = random(param_1);
    highp vec2 param_2 = uv_index + vec2(0.0, 1.0);
    highp vec2 _196 = random(param_2);
    highp vec2 param_3 = uv_index + vec2(1.0);
    highp vec2 _204 = random(param_3);
    return (mix(mix(dot(_175, uv_fract - vec2(0.0)), dot(_183, uv_fract - vec2(1.0, 0.0)), blur.x), mix(dot(_196, uv_fract - vec2(0.0, 1.0)), dot(_204, uv_fract - vec2(1.0)), blur.x), blur.y) * 0.5) + 0.5;
}

highp float border(highp vec2 uv)
{
    highp float radius = min(warp_amount, 0.07999999821186065673828125);
    radius = max(min(min(abs(radius * 2.0), 1.0), 1.0), 9.9999997473787516355514526367188e-06);
    highp vec2 abs_uv = (abs((uv * 2.0) - vec2(1.0)) - vec2(1.0)) + vec2(radius);
    highp float dist = length(max(vec2(0.0), abs_uv)) / radius;
    highp float square = smoothstep(0.959999978542327880859375, 1.0, dist);
    return clamp(1.0 - square, 0.0, 1.0);
}

highp float vignette(inout highp vec2 uv)
{
    uv *= (vec2(1.0) - uv);
    highp float vignette_1 = (uv.x * uv.y) * 15.0;
    return pow(vignette_1, vignette_intensity * vignette_opacity);
}

void main()
{
    overlay = false;
    scanlines_opacity = global.godot_scanlines_opacity;
    scanlines_width = global.godot_scanlines_width;
    grille_opacity = global.godot_grille_opacity;
    resolution = params.SourceSize.xy;
    pixelate = false;
    roll = global.godot_roll != 0.0;
    roll_speed = global.godot_roll_speed / 100.0;
    roll_size = global.godot_roll_size / 8.0;
    roll_variation = global.godot_roll_variation;
    distort_intensity = global.godot_distort_intensity;
    noise_opacity = global.godot_noise_opacity;
    noise_speed = global.godot_noise_speed;
    static_noise_intensity = global.godot_static_noise_intensity;
    aberration = global.godot_aberration / 2.0;
    brightness = global.godot_brightness;
    discolor = global.godot_discolor != 0.0;
    warp_amount = global.godot_warp_amount;
    clip_warp = global.godot_clip_warp != 0.0;
    vignette_intensity = global.godot_vignette_intensity;
    vignette_opacity = global.godot_vignette_opacity;
    moire = global.godot_moire != 0.0;
    highp vec2 _301;
    if (overlay)
    {
        highp vec2 param = vTexCoord * params.OutputSize.xy;
        _301 = warp(param);
    }
    else
    {
        highp vec2 param_1 = vTexCoord;
        _301 = warp(param_1);
    }
    highp vec2 uv = _301;
    highp vec2 text_uv = uv;
    highp vec2 roll_uv = vec2(0.0);
    highp float _323;
    if (roll)
    {
        _323 = float(params.FrameCount);
    }
    else
    {
        _323 = 0.0;
    }
    highp float time = _323;
    if (pixelate)
    {
        text_uv = ceil(uv * resolution) / resolution;
    }
    highp float roll_line = 0.0;
    if ((float(params.FrameDirection) < 0.0) && roll)
    {
        roll_line = smoothstep(0.300000011920928955078125, 0.5, sin((uv.y * ((roll_size * global.godot_roll) * 10.0)) - ((time * roll_speed) / 50.0)));
        roll_line *= (roll_line * smoothstep(0.300000011920928955078125, 0.4000000059604644775390625, sin(((uv.y * (roll_size * global.godot_roll)) * roll_variation) - ((((0.100000001490116119384765625 * time) * roll_speed) / 12.0) * roll_variation))));
        roll_uv = vec2((roll_line * distort_intensity) * (1.0 - vTexCoord.x), 0.0);
    }
    highp vec4 text;
    if (roll)
    {
        text.x = texture(Source, (text_uv + (roll_uv * 0.800000011920928955078125)) + (vec2(aberration, 0.0) * 0.100000001490116119384765625)).x;
        text.y = texture(Source, (text_uv + (roll_uv * 1.2000000476837158203125)) - (vec2(aberration, 0.0) * 0.100000001490116119384765625)).y;
        text.z = texture(Source, text_uv + roll_uv).z;
        text.w = 1.0;
    }
    else
    {
        text.x = texture(Source, text_uv + (vec2(aberration, 0.0) * 0.100000001490116119384765625)).x;
        text.y = texture(Source, text_uv - (vec2(aberration, 0.0) * 0.100000001490116119384765625)).y;
        text.z = texture(Source, text_uv).z;
        text.w = 1.0;
    }
    highp float r = text.x;
    highp float g = text.y;
    highp float b = text.z;
    highp vec2 _485;
    if (moire)
    {
        highp vec2 param_2 = vTexCoord;
        _485 = warp(param_2);
    }
    else
    {
        _485 = vTexCoord;
    }
    uv = _485;
    if (grille_opacity > 0.0)
    {
        highp float g_r = smoothstep(0.85000002384185791015625, 0.949999988079071044921875, abs(sin(uv.x * (resolution.x * 3.1415927410125732421875))));
        r = mix(r, r * g_r, grille_opacity);
        highp float g_g = smoothstep(0.85000002384185791015625, 0.949999988079071044921875, abs(sin(1.0499999523162841796875 + (uv.x * (resolution.x * 3.1415927410125732421875)))));
        g = mix(g, g * g_g, grille_opacity);
        highp float b_b = smoothstep(0.85000002384185791015625, 0.949999988079071044921875, abs(sin(2.099999904632568359375 + (uv.x * (resolution.x * 3.1415927410125732421875)))));
        b = mix(b, b * b_b, grille_opacity);
    }
    text.x = clamp(r * brightness, 0.0, 1.0);
    text.y = clamp(g * brightness, 0.0, 1.0);
    text.z = clamp(b * brightness, 0.0, 1.0);
    highp float scanlines = 0.5;
    if (scanlines_opacity > 0.0)
    {
        scanlines = smoothstep(scanlines_width, scanlines_width + 0.5, abs(sin(uv.y * (resolution.y * 3.1415927410125732421875))));
        highp vec4 _586 = text;
        highp vec4 _588 = text;
        highp vec3 _595 = mix(_586.xyz, _588.xyz * vec3(scanlines), vec3(scanlines_opacity));
        text.x = _595.x;
        text.y = _595.y;
        text.z = _595.z;
    }
    highp vec2 param_3 = vTexCoord;
    uv = warp(param_3);
    bool _613;
    if (!roll)
    {
        _613 = float(params.FrameDirection) < 0.0;
    }
    else
    {
        _613 = roll;
    }
    if (_613)
    {
        highp vec2 param_4 = (uv * vec2(2.0, 200.0)) + vec2(10.0, float(params.FrameCount) * noise_speed);
        highp float _noise_1 = smoothstep(0.4000000059604644775390625, 0.5, _noise(param_4));
        highp vec2 param_5 = (ceil(uv * resolution) / resolution) + vec2(float(params.FrameCount) * 0.800000011920928955078125, 0.0);
        highp vec2 _647 = random(param_5);
        roll_line *= ((_noise_1 * scanlines) * clamp(_647.x + 0.800000011920928955078125, 0.0, 1.0));
        highp vec4 _654 = text;
        highp vec4 _656 = text;
        highp vec3 _666 = clamp(mix(_654.xyz, _656.xyz + vec3(roll_line), vec3(noise_opacity)), vec3(0.0), vec3(1.0));
        text.x = _666.x;
        text.y = _666.y;
        text.z = _666.z;
    }
    if (static_noise_intensity > 0.0)
    {
        highp vec2 param_6 = (ceil(uv * resolution) / resolution) + vec2(fract(float(params.FrameCount) / 100.0));
        highp vec2 _691 = random(param_6);
        highp vec4 _696 = text;
        highp vec3 _699 = _696.xyz + vec3(clamp(_691.x, 0.0, 1.0) * static_noise_intensity);
        text.x = _699.x;
        text.y = _699.y;
        text.z = _699.z;
    }
    highp vec2 param_7 = uv;
    highp vec4 _709 = text;
    highp vec3 _711 = _709.xyz * border(param_7);
    text.x = _711.x;
    text.y = _711.y;
    text.z = _711.z;
    highp vec2 param_8 = uv;
    highp float _720 = vignette(param_8);
    highp vec4 _721 = text;
    highp vec3 _723 = _721.xyz * _720;
    text.x = _723.x;
    text.y = _723.y;
    text.z = _723.z;
    if (clip_warp)
    {
        highp vec2 param_9 = uv;
        text.w = border(param_9);
    }
    highp float saturation = 0.5;
    highp float contrast = 1.2000000476837158203125;
    if (discolor)
    {
        highp vec3 greyscale = vec3((text.x + text.y) + text.z) / vec3(3.0);
        highp vec4 _756 = text;
        highp vec3 _761 = mix(_756.xyz, greyscale, vec3(saturation));
        text.x = _761.x;
        text.y = _761.y;
        text.z = _761.z;
        highp float midpoint = 0.21763764321804046630859375;
        highp vec4 _770 = text;
        highp vec3 _779 = ((_770.xyz - vec3(midpoint)) * contrast) + vec3(midpoint);
        text.x = _779.x;
        text.y = _779.y;
        text.z = _779.z;
    }
    FragColor = text;
}

