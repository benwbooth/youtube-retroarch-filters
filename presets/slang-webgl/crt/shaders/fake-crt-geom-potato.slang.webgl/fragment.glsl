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
    highp float size;
    highp float warp;
    highp float border;
    highp float hheld_mode;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 screenscale;
in highp float maskpos;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 pos = vTexCoord * screenscale;
    highp float cx = pos.x - 0.5;
    highp float cy = pos.y - 0.5;
    pos.x += (((cy * cy) * params.warp) * cx);
    pos.y += (((cx * cx) * params.warp) * cy);
    highp vec2 cpos = pos;
    pos /= screenscale;
    highp vec2 spos = pos * params.SourceSize.xy;
    highp vec2 near = floor(spos) + vec2(0.5);
    highp vec2 f = spos - near;
    pos.y = (near.y + (((((16.0 * f.y) * f.y) * f.y) * f.y) * f.y)) * params.SourceSize.w;
    highp vec3 res = texture(Source, pos).xyz;
    highp float l = dot(vec3(0.25), res);
    highp float pix = floor(maskpos);
    if (mod(pix, params.size) == 0.0)
    {
        res *= 0.699999988079071044921875;
    }
    highp float scan_pow = 1.0;
    highp float scn = 1.0;
    if (params.hheld_mode == 0.0)
    {
        scan_pow = mix(0.5, 0.20000000298023223876953125, l);
        scn = ((scan_pow * sin((spos.y - 0.25) * 6.28318500518798828125)) + 1.0) - scan_pow;
        res *= scn;
    }
    res *= mix(1.4500000476837158203125, 1.25, l);
    res = sqrt(res);
    highp float fade_x = smoothstep(0.0, params.border, cpos.x) * smoothstep(0.0, params.border, 1.0 - cpos.x);
    highp float fade_y = smoothstep(0.0, params.border, cpos.y) * smoothstep(0.0, params.border, 1.0 - cpos.y);
    highp float fade = fade_x * fade_y;
    res *= fade;
    FragColor.x = res.x;
    FragColor.y = res.y;
    FragColor.z = res.z;
}

