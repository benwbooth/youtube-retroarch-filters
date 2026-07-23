#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 FinalViewportSize;
    highp vec4 OutputSize;
    highp float geom_d;
    highp float geom_R;
    highp float geom_cornersize;
    highp float geom_cornersmooth;
    highp float geom_x_tilt;
    highp float geom_y_tilt;
    highp float geom_overscan_x;
    highp float geom_overscan_y;
    highp float geom_center_x;
    highp float geom_center_y;
    highp float geom_inner_center_x;
    highp float geom_inner_center_y;
    highp float geom_curvature;
    highp float geom_invert_aspect;
    highp float box_scale;
    highp float in_res_x;
    highp float in_res_y;
    highp float ub_rotate;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp float brightboost;
    highp float sat;
    highp float scanline;
    highp float beam_min;
    highp float beam_max;
    highp float h_sharp;
    highp float shadowMask;
    highp float masksize;
    highp float mcut;
    highp float maskDark;
    highp float maskLight;
    highp float CGWG;
    highp float csize;
    highp float warpX;
    highp float warpY;
    highp float gamma_out;
    highp float vignette;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec3 stretch;
in highp float d2;
in highp vec2 sinangle;
in highp float R_d_cx_cy;
in highp vec2 cosangle;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp float maskFade;
highp vec2 aspect;
highp vec2 overscan;
highp vec2 ScaledOutputSize;

highp vec2 transform(inout highp vec2 coord)
{
    coord = ((((coord - vec2(0.5)) - vec2(global.geom_inner_center_x, global.geom_inner_center_y)) * aspect) * stretch.z) + stretch.xy;
    highp float A = dot(coord, coord) + d2;
    highp float B = 2.0 * (((global.geom_R * dot(coord, sinangle)) - R_d_cx_cy) - d2);
    highp float C = d2 + (2.0 * R_d_cx_cy);
    highp float c = ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 point = ((vec2(c) * coord) - (vec2(-global.geom_R, -global.geom_R) * sinangle)) / vec2(global.geom_R, global.geom_R);
    highp vec2 poc = point / cosangle;
    highp vec2 tang = sinangle / cosangle;
    A = dot(tang, tang) + 1.0;
    B = (-2.0) * dot(poc, tang);
    C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (point - (sinangle * a)) / cosangle;
    highp float r = max(abs(global.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    highp vec2 bkw = (uv * r) / vec2(sin(r / global.geom_R));
    return ((bkw / vec2(global.geom_overscan_x / 100.0, global.geom_overscan_y / 100.0)) / aspect) + vec2(0.5);
}

highp float corner(inout highp vec2 coord)
{
    coord = (((coord - vec2(0.5)) + vec2(global.geom_inner_center_x, global.geom_inner_center_y)) * vec2(global.geom_overscan_x / 100.0, global.geom_overscan_y / 100.0)) + vec2(0.5);
    coord = min(coord, vec2(1.0) - coord) * aspect;
    highp vec2 cdist = vec2(global.geom_cornersize);
    coord = cdist - min(coord, cdist);
    highp float dist = sqrt(dot(coord, coord));
    return clamp((cdist.x - dist) * global.geom_cornersmooth, 0.0, 1.0);
}

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.warpX), 1.0 + ((pos.x * pos.x) * params.warpY));
    return (pos * 0.5) + vec2(0.5);
}

highp float sw(highp float y, highp float l, highp float v)
{
    highp float scan = mix(params.scanline - 2.0, params.scanline, y);
    highp float tmp = mix(params.beam_min + v, params.beam_max + v, l);
    highp float ex = y * tmp;
    return exp2(((-scan) * ex) * ex);
}

highp vec3 Mask(inout highp vec2 pos, highp vec3 c)
{
    pos = floor(pos / vec2(params.masksize));
    highp vec3 mask = vec3(params.maskDark, params.maskDark, params.maskDark);
    if (params.shadowMask == (-1.0))
    {
        mask = vec3(1.0);
    }
    else
    {
        if (params.shadowMask == 0.0)
        {
            pos.x = fract(pos.x * 0.5);
            highp float mc = 1.0 - params.CGWG;
            if (pos.x < 0.5)
            {
                mask.x = 1.10000002384185791015625;
                mask.y = mc;
                mask.z = 1.10000002384185791015625;
            }
            else
            {
                mask.x = mc;
                mask.y = 1.10000002384185791015625;
                mask.z = mc;
            }
        }
        else
        {
            if (params.shadowMask == 1.0)
            {
                highp float line = params.maskLight;
                highp float odd = 0.0;
                if (fract(pos.x / 6.0) < 0.5)
                {
                    odd = 1.0;
                }
                if (fract((pos.y + odd) / 2.0) < 0.5)
                {
                    line = params.maskDark;
                }
                pos.x = fract(pos.x / 3.0);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.z = params.maskLight;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = params.maskLight;
                    }
                    else
                    {
                        mask.x = params.maskLight;
                    }
                }
                mask *= line;
            }
            else
            {
                if (params.shadowMask == 2.0)
                {
                    pos.x = fract(pos.x / 3.0);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        mask.z = params.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = params.maskLight;
                        }
                        else
                        {
                            mask.x = params.maskLight;
                        }
                    }
                }
                else
                {
                    if (params.shadowMask == 3.0)
                    {
                        pos.x += (pos.y * 3.0);
                        pos.x = fract(pos.x / 6.0);
                        if (pos.x < 0.333000004291534423828125)
                        {
                            mask.z = params.maskLight;
                        }
                        else
                        {
                            if (pos.x < 0.66600000858306884765625)
                            {
                                mask.y = params.maskLight;
                            }
                            else
                            {
                                mask.x = params.maskLight;
                            }
                        }
                    }
                    else
                    {
                        if (params.shadowMask == 4.0)
                        {
                            pos = floor(pos * vec2(1.0, 0.5));
                            pos.x += (pos.y * 3.0);
                            pos.x = fract(pos.x / 6.0);
                            if (pos.x < 0.333000004291534423828125)
                            {
                                mask.z = params.maskLight;
                            }
                            else
                            {
                                if (pos.x < 0.66600000858306884765625)
                                {
                                    mask.y = params.maskLight;
                                }
                                else
                                {
                                    mask.x = params.maskLight;
                                }
                            }
                        }
                        else
                        {
                            if (params.shadowMask == 5.0)
                            {
                                highp float mx = max(max(c.x, c.y), c.z);
                                highp vec3 maskTmp = vec3(min((1.25 * max(mx - params.mcut, 0.0)) / (1.0 - params.mcut), params.maskDark + ((0.20000000298023223876953125 * (1.0 - params.maskDark)) * mx)));
                                highp float adj = ((0.800000011920928955078125 * params.maskLight) - ((0.5 * ((0.800000011920928955078125 * params.maskLight) - 1.0)) * mx)) + (0.75 * (1.0 - mx));
                                mask = maskTmp;
                                pos.x = fract(pos.x / 2.0);
                                if (pos.x < 0.5)
                                {
                                    mask.x = adj;
                                    mask.z = adj;
                                }
                                else
                                {
                                    mask.y = adj;
                                }
                            }
                            else
                            {
                                if (params.shadowMask == 6.0)
                                {
                                    highp float mx_1 = max(max(c.x, c.y), c.z);
                                    highp vec3 maskTmp_1 = vec3(min((1.33000004291534423828125 * max(mx_1 - params.mcut, 0.0)) / (1.0 - params.mcut), params.maskDark + ((0.2249999940395355224609375 * (1.0 - params.maskDark)) * mx_1)));
                                    highp float adj_1 = ((0.800000011920928955078125 * params.maskLight) - ((0.5 * ((0.800000011920928955078125 * params.maskLight) - 1.0)) * mx_1)) + (0.75 * (1.0 - mx_1));
                                    mask = maskTmp_1;
                                    pos.x = fract(pos.x / 3.0);
                                    if (pos.x < 0.333000004291534423828125)
                                    {
                                        mask.x = adj_1;
                                    }
                                    else
                                    {
                                        if (pos.x < 0.66600000858306884765625)
                                        {
                                            mask.y = adj_1;
                                        }
                                        else
                                        {
                                            mask.z = adj_1;
                                        }
                                    }
                                }
                                else
                                {
                                    if (params.shadowMask == 7.0)
                                    {
                                        highp float mc_1 = 1.0 - params.CGWG;
                                        highp float mx_2 = max(max(c.x, c.y), c.z);
                                        highp float maskTmp_2 = min((1.60000002384185791015625 * max(mx_2 - params.mcut, 0.0)) / (1.0 - params.mcut), mc_1);
                                        mask = vec3(maskTmp_2);
                                        pos.x = fract(pos.x / 2.0);
                                        if (pos.x < 0.5)
                                        {
                                            mask = vec3(1.0 + (0.60000002384185791015625 * (1.0 - mx_2)));
                                        }
                                    }
                                    else
                                    {
                                        if (params.shadowMask == 8.0)
                                        {
                                            highp float line_1 = params.maskLight;
                                            highp float odd_1 = 0.0;
                                            if (fract(pos.x / 4.0) < 0.5)
                                            {
                                                odd_1 = 1.0;
                                            }
                                            if (fract((pos.y + odd_1) / 2.0) < 0.5)
                                            {
                                                line_1 = params.maskDark;
                                            }
                                            pos.x = fract(pos.x / 2.0);
                                            if (pos.x < 0.5)
                                            {
                                                mask.x = params.maskLight;
                                                mask.z = params.maskLight;
                                            }
                                            else
                                            {
                                                mask.y = params.maskLight;
                                            }
                                            mask *= line_1;
                                        }
                                        else
                                        {
                                            if (params.shadowMask == 9.0)
                                            {
                                                highp vec3 Mask_1 = vec3(params.maskDark);
                                                highp float bright = params.maskLight;
                                                highp float left = 0.0;
                                                if (fract(pos.x / 6.0) < 0.5)
                                                {
                                                    left = 1.0;
                                                }
                                                highp float m = fract(pos.x / 3.0);
                                                if (m < 0.33329999446868896484375)
                                                {
                                                    Mask_1.z = 0.89999997615814208984375;
                                                }
                                                else
                                                {
                                                    if (m < 0.6665999889373779296875)
                                                    {
                                                        Mask_1.y = 0.89999997615814208984375;
                                                    }
                                                    else
                                                    {
                                                        Mask_1.x = 0.89999997615814208984375;
                                                    }
                                                }
                                                bool _658 = (mod(pos.y, 2.0) == 1.0) && (left == 1.0);
                                                bool _669;
                                                if (!_658)
                                                {
                                                    _669 = (mod(pos.y, 2.0) == 0.0) && (left == 0.0);
                                                }
                                                else
                                                {
                                                    _669 = _658;
                                                }
                                                if (_669)
                                                {
                                                    Mask_1 *= bright;
                                                }
                                                return Mask_1;
                                            }
                                            else
                                            {
                                                if (params.shadowMask == 10.0)
                                                {
                                                    highp vec3 Mask_2 = vec3(params.maskDark);
                                                    highp float line_2 = params.maskLight;
                                                    highp float odd_2 = 0.0;
                                                    if (fract(pos.x / 6.0) < 0.5)
                                                    {
                                                        odd_2 = 1.0;
                                                    }
                                                    if (fract((pos.y + odd_2) / 2.0) < 0.5)
                                                    {
                                                        line_2 = 1.0;
                                                    }
                                                    highp float m_1 = fract(pos.x / 3.0);
                                                    highp float y = fract(pos.y / 2.0);
                                                    if (m_1 > 0.33329999446868896484375)
                                                    {
                                                        Mask_2.x = 1.0;
                                                        Mask_2.z = 1.0;
                                                    }
                                                    else
                                                    {
                                                        if (m_1 > 0.6665999889373779296875)
                                                        {
                                                            Mask_2.y = 1.0;
                                                        }
                                                        else
                                                        {
                                                            Mask_2 = vec3(params.mcut);
                                                        }
                                                    }
                                                    if (m_1 > 0.333000004291534423828125)
                                                    {
                                                        Mask_2 *= line_2;
                                                    }
                                                    return Mask_2;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return mask;
}

void main()
{
    highp float _49;
    if (global.geom_invert_aspect > 0.5)
    {
        _49 = 1.0;
    }
    else
    {
        _49 = 0.75;
    }
    aspect = vec2(_49);
    overscan = vec2(1.0099999904632568359375);
    ScaledOutputSize = vec2(global.in_res_x, global.in_res_y) * global.box_scale;
    highp float draw = step(max(vTexCoord.x, vTexCoord.y), 1.0) * step(0.0, min(vTexCoord.x, vTexCoord.y));
    if (draw < 0.5)
    {
        discard;
    }
    highp vec2 uv = vTexCoord;
    highp float cval = 1.0;
    if (global.geom_curvature > 0.5)
    {
        highp vec2 param = uv;
        highp vec2 _1022 = transform(param);
        uv = _1022;
    }
    else
    {
        uv -= vec2(global.geom_inner_center_x, global.geom_inner_center_y);
    }
    highp vec2 param_1 = uv;
    highp float _1033 = corner(param_1);
    cval = _1033 * step(0.0, fract(uv.y));
    highp vec2 param_2 = uv;
    highp vec2 _1042 = Warp(param_2);
    highp vec2 pos = _1042;
    highp vec2 OGL2Pos = pos * params.SourceSize.xy;
    highp vec2 fp = fract(OGL2Pos);
    highp vec2 ps = params.SourceSize.zw;
    highp vec2 dx = vec2(ps.x, 0.0);
    highp vec2 dy = vec2(0.0, ps.y);
    highp vec2 pC4 = (floor(OGL2Pos) * ps) + (ps * 0.5);
    highp float f = fp.y;
    if (params.OriginalSize.y > 400.0)
    {
        f = 1.0;
    }
    highp vec3 ul = texture(Source, pC4).xyz;
    highp vec3 ur = texture(Source, pC4 - dx).xyz;
    highp vec3 dl = texture(Source, pC4 + dy).xyz;
    highp vec3 dr = texture(Source, pC4 + vec2(-ps.x, ps.y)).xyz;
    highp float lx = fp.x;
    lx = pow(lx, params.h_sharp);
    highp float rx = 1.0 - fp.x;
    rx = pow(rx, params.h_sharp);
    highp vec3 color1 = ((ur * rx) + (ul * lx)) / vec3(lx + rx);
    highp vec3 color2 = ((dr * rx) + (dl * lx)) / vec3(lx + rx);
    color1 *= color1;
    color2 *= color2;
    highp float lum = dot(color1, vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625));
    highp float lum2 = dot(color2, vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625));
    highp float v = 0.0;
    if (params.vignette > 0.0)
    {
        v = uv.x - 0.5;
        v *= v;
    }
    highp float param_3 = f;
    highp float param_4 = lum;
    highp float param_5 = v;
    highp float param_6 = 1.0 - f;
    highp float param_7 = lum2;
    highp float param_8 = v;
    highp vec3 color = (color1 * sw(param_3, param_4, param_5)) + (color2 * sw(param_6, param_7, param_8));
    highp vec2 param_9 = vTexCoord * ScaledOutputSize;
    highp vec3 param_10 = color;
    highp vec3 _1216 = Mask(param_9, param_10);
    color *= _1216;
    color = pow(color, vec3(params.gamma_out));
    highp float s = dot(vec3(0.300000011920928955078125, 0.60000002384185791015625, 0.100000001490116119384765625), color);
    color *= mix(1.0, params.brightboost, lum);
    color = mix(vec3(s), color, vec3(params.sat));
    FragColor = vec4(color * vec3(cval), cval);
}

