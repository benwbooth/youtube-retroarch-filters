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
    highp float PRESET_OPTION;
    highp float BEAM_MIN_WIDTH;
    highp float BEAM_MAX_WIDTH;
    highp float SCANLINES_STRENGTH;
    highp float SCANLINES_SHAPE;
    highp float SHARPNESS_HACK;
    highp float SCANLINES_CUTOFF;
    highp float SCANLINES_HIRES;
    highp float IR_SCALE;
    highp float CRT_ANTI_RINGING;
    highp float VSCANLINES;
    highp float BRIGHTBOOST;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 TextureSize;
in highp vec2 dx;
in highp vec2 dy;
in highp vec4 profile;
in highp float draw_scanlines;
layout(location = 0) out highp vec4 FragColor;

highp vec3 get_scanlines(inout highp vec3 d0, inout highp vec3 d1, highp vec3 color0, highp vec3 color1, highp float scan_shape)
{
    if (scan_shape > 0.5)
    {
        d0 = exp((d0 * (-16.0)) * d0);
        d1 = exp((d1 * (-16.0)) * d1);
    }
    else
    {
        d0 = vec3(1.0) - smoothstep(vec3(0.0), vec3(0.5), d0);
        d1 = vec3(1.0) - smoothstep(vec3(0.0), vec3(0.5), d1);
    }
    return (color0 * d0) + (color1 * d1);
}

void main()
{
    highp vec2 pix_coord = (vTexCoord * TextureSize.xy) - vec2(0.5);
    highp vec2 lr_pxc = floor(pix_coord);
    highp vec2 hr_pxc = mix(vec2(lr_pxc.x, pix_coord.y), vec2(pix_coord.x, lr_pxc.y), vec2(params.VSCANLINES));
    bvec2 _107 = bvec2(params.SCANLINES_HIRES > 0.5);
    highp vec2 tc = (vec2(_107.x ? hr_pxc.x : lr_pxc.x, _107.y ? hr_pxc.y : lr_pxc.y) + vec2(0.5)) * TextureSize.zw;
    highp vec2 fp = mix(fract(pix_coord), fract(pix_coord.yx), vec2(params.VSCANLINES));
    highp vec3 c00 = texture(Source, tc - dx).xyz;
    highp vec3 c01 = texture(Source, tc).xyz;
    highp vec3 c02 = texture(Source, tc + dx).xyz;
    highp vec3 c03 = texture(Source, tc + (dx * 2.0)).xyz;
    highp vec3 c10;
    highp vec3 c11;
    highp vec3 c12;
    highp vec3 c13;
    if (params.SCANLINES_HIRES < 0.5)
    {
        c10 = texture(Source, (tc - dx) + dy).xyz;
        c11 = texture(Source, tc + dy).xyz;
        c12 = texture(Source, (tc + dx) + dy).xyz;
        c13 = texture(Source, (tc + (dx * 2.0)) + dy).xyz;
    }
    else
    {
        c10 = c00;
        c11 = c01;
        c12 = c02;
        c13 = c03;
    }
    highp mat4x3 color_matrix0 = mat4x3(vec3(c00), vec3(c01), vec3(c02), vec3(c03));
    highp mat4x3 color_matrix1 = mat4x3(vec3(c10), vec3(c11), vec3(c12), vec3(c13));
    highp vec4 invX_Px = vec4((fp.x * fp.x) * fp.x, fp.x * fp.x, fp.x, 1.0) * mat4(vec4(-0.5, 1.0, -0.5, 0.0), vec4(1.5, -2.5, 0.0, 1.0), vec4(-1.5, 2.0, 0.5, 0.0), vec4(0.5, -0.5, 0.0, 0.0));
    highp vec3 color0 = color_matrix0 * invX_Px;
    highp vec3 color1 = color_matrix1 * invX_Px;
    highp vec3 min_sample0 = min(c01, c02);
    highp vec3 max_sample0 = max(c01, c02);
    highp vec3 min_sample1 = min(c11, c12);
    highp vec3 max_sample1 = max(c11, c12);
    highp vec3 aux = color0;
    color0 = clamp(color0, min_sample0, max_sample0);
    color0 = mix(aux, color0, vec3(params.CRT_ANTI_RINGING));
    aux = color1;
    color1 = clamp(color1, min_sample1, max_sample1);
    color1 = mix(aux, color1, vec3(params.CRT_ANTI_RINGING));
    highp float pos0 = fp.y;
    highp float pos1 = 1.0 - fp.y;
    highp vec3 lum0 = mix(vec3(profile.y), vec3(profile.z), color0);
    highp vec3 lum1 = mix(vec3(profile.y), vec3(profile.z), color1);
    highp vec3 d0 = vec3(profile.x * pos0) / ((lum0 * lum0) + vec3(1.0000000116860974230803549289703e-07));
    highp vec3 d1 = vec3(profile.x * pos1) / ((lum1 * lum1) + vec3(1.0000000116860974230803549289703e-07));
    highp vec3 _382;
    if (draw_scanlines > 0.5)
    {
        highp vec3 param = d0;
        highp vec3 param_1 = d1;
        highp vec3 param_2 = color0;
        highp vec3 param_3 = color1;
        highp float param_4 = profile.w;
        highp vec3 _397 = get_scanlines(param, param_1, param_2, param_3, param_4);
        _382 = _397;
    }
    else
    {
        _382 = texture(Source, vTexCoord).xyz;
    }
    highp vec3 color = _382;
    FragColor = vec4(color, 1.0);
}

