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
    uint FrameCount;
    highp float aspect_x;
    highp float aspect_y;
    highp float integer_scale;
    highp float overscale;
    highp float border_zoom;
    highp float border_speed;
    highp float effect;
    highp float scanline_toggle;
    highp float interp_toggle;
    highp float THICKNESS;
    highp float DARKNESS;
    highp float OS_MASK_TOP;
    highp float OS_MASK_BOTTOM;
    highp float OS_MASK_LEFT;
    highp float OS_MASK_RIGHT;
};

uniform Push params;

uniform highp sampler2D iChannel0;
uniform highp sampler2D Source;
uniform highp sampler2D Original;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 screen_coord;
in highp vec2 border_coord;

highp vec4 hexagon(inout highp vec2 p)
{
    highp vec2 q = vec2((p.x * 2.0) * 0.577350318431854248046875, p.y + (p.x * 0.577350318431854248046875));
    highp vec2 pi = floor(q);
    highp vec2 pf = fract(q);
    highp float v = mod(pi.x + pi.y, 3.0);
    highp float ca = step(1.0, v);
    highp float cb = step(2.0, v);
    highp vec2 ma = step(pf, pf.yx);
    highp float e = dot(ma, ((vec2(1.0) - pf.yx) + vec2(ca * ((pf.x + pf.y) - 1.0))) + ((pf.yx - (pf * 2.0)) * cb));
    p = (vec2(q.x + floor(0.5 + (p.y / 1.5)), (4.0 * p.y) / 3.0) * 0.5) + vec2(0.5);
    highp float f = length((fract(p) - vec2(0.5)) * vec2(1.0, 0.85000002384185791015625));
    return vec4((pi + vec2(ca)) - (ma * cb), e, f);
}

highp float _noise(highp vec3 x)
{
    highp vec3 p = floor(x);
    highp vec3 f = fract(x);
    f = (f * f) * (vec3(3.0) - (f * 2.0));
    highp vec2 uv = (p.xy + (vec2(37.0, 17.0) * p.z)) + f.xy;
    highp vec2 rg = texture(iChannel0, (uv + vec2(0.5)) / vec2(32.0), -1.0).yx;
    return mix(rg.x, rg.y, f.z);
}

highp float hash(highp vec2 p)
{
    highp float n = dot(p, vec2(127.09999847412109375, 311.70001220703125));
    return fract(sin(n) * 43758.546875);
}

highp vec4 hexagons_bg(highp vec2 coord, highp vec2 output_size, highp float frame_count)
{
    highp vec2 uv = coord;
    highp vec2 pos = ((-output_size) + ((coord * output_size) * 8.0)) / vec2(output_size.y);
    highp float timer = (frame_count * 0.0500000007450580596923828125) * params.border_speed;
    pos *= (1.0 + (0.89999997615814208984375 * length(pos)));
    highp vec2 param = (pos * 8.0) + vec2(0.5 * timer);
    highp vec4 _625 = hexagon(param);
    highp vec4 h = _625;
    highp vec3 param_1 = vec3((h.xy * 0.300000011920928955078125) + vec2(timer * 0.100000001490116119384765625), timer);
    highp float n = _noise(param_1);
    highp vec2 param_2 = h.xy + vec2(1.2000000476837158203125);
    highp vec3 col = vec3(0.1500000059604644775390625) + (vec3(1.0) * (0.1500000059604644775390625 * hash(param_2)));
    col *= smoothstep(0.100000001490116119384765625, 0.10999999940395355224609375, h.z);
    col *= smoothstep(0.100000001490116119384765625, 0.10999999940395355224609375, h.w);
    col *= (1.0 + (0.1500000059604644775390625 * sin(40.0 * h.z)));
    col *= (0.75 + ((0.5 * h.z) * n));
    highp vec2 param_3 = (pos * 6.0) + vec2(0.60000002384185791015625 * timer);
    highp vec4 _691 = hexagon(param_3);
    h = _691;
    highp vec3 param_4 = vec3((h.xy * 0.300000011920928955078125) + vec2(timer * 0.100000001490116119384765625), timer);
    n = _noise(param_4);
    highp vec2 param_5 = h.xy;
    highp vec3 colb = vec3(0.89999997615814208984375) + (sin(vec3((hash(param_5) * 1.5) + 2.0) + vec3(0.0, 1.0, 1.0)) * 0.800000011920928955078125);
    colb *= smoothstep(0.100000001490116119384765625, 0.10999999940395355224609375, h.z);
    colb *= (1.0 + (0.1500000059604644775390625 * sin(40.0 * h.z)));
    colb *= (0.75 + ((0.5 * h.z) * n));
    highp vec2 param_6 = ((pos + vec2(-0.12999999523162841796875, 0.100000001490116119384765625)) * 6.0) + vec2(0.60000002384185791015625 * timer);
    highp vec4 _750 = hexagon(param_6);
    h = _750;
    highp vec3 param_7 = vec3((h.xy * 0.300000011920928955078125) + vec2(timer * 0.100000001490116119384765625), timer);
    col *= (1.0 - (0.800000011920928955078125 * smoothstep(0.449999988079071044921875, 0.4510000050067901611328125, _noise(param_7))));
    col = mix(col, colb, vec3(smoothstep(0.449999988079071044921875, 0.4510000050067901611328125, n)));
    col *= pow((((16.0 * uv.x) * (1.0 - uv.x)) * uv.y) * (1.0 - uv.y), 0.100000001490116119384765625);
    return vec4(col, 1.0);
}

highp float hash1(highp float n)
{
    return fract(sin(n) * 43758.546875);
}

highp vec4 voronoi_1(highp vec2 x, highp float w, highp float frame_count)
{
    highp vec2 n = floor(x);
    highp vec2 f = fract(x);
    highp vec4 m = vec4(8.0, 0.0, 0.0, 0.0);
    for (int j = -1; j <= 2; j++)
    {
        for (int i = -1; i <= 2; i++)
        {
            highp vec2 g = vec2(float(i), float(j));
            highp vec2 param = n + g;
            highp vec2 o = vec2(hash(param));
            o = vec2(0.5) + (sin(vec2(0.00999999977648258209228515625 * frame_count) + (o * 6.283100128173828125)) * 0.5);
            highp float d = length((g - f) + o);
            highp float param_1 = dot(n + g, vec2(7.0, 113.0));
            highp vec3 col = vec3(0.5) + (sin(vec3((hash1(param_1) * 2.5) + 3.5) + vec3(2.0, 3.0, 0.0)) * 0.5);
            highp float h = smoothstep(0.0, 1.0, 0.5 + ((0.5 * (m.x - d)) / w));
            m.x = mix(m.x, d, h) - (((h * (1.0 - h)) * w) / (1.0 + (3.0 * w)));
            highp vec4 _903 = m;
            highp vec3 _920 = mix(_903.yzw, col, vec3(h)) - vec3(((h * (1.0 - h)) * w) / (1.0 + (3.0 * w)));
            m.y = _920.x;
            m.z = _920.y;
            m.w = _920.z;
        }
    }
    return m;
}

highp vec4 voronoi_smooth(highp vec2 texture_size, highp float frame_count, highp vec2 uv)
{
    highp vec2 p = uv * vec2(2.0, 1.0);
    highp float k = 2.0 + (70.0 * pow(0.5 + (0.5 * sin(0.0471232496201992034912109375 * frame_count)), 4.0));
    k = 0.5 - (0.5 * cos(0.0157077498733997344970703125 * frame_count));
    highp vec2 param = p * 6.0;
    highp float param_1 = k;
    highp float param_2 = frame_count;
    highp vec4 c = voronoi_1(param, param_1, param_2);
    highp vec3 col = c.yzw;
    col *= (1.0 - ((0.800000011920928955078125 * c.x) * step(p.y, 0.3300000131130218505859375)));
    col *= mix(c.x, 1.0, step(p.y, 0.660000026226043701171875));
    col *= smoothstep(0.004999999888241291046142578125, 0.007000000216066837310791015625, abs(p.y - 0.3300000131130218505859375));
    col *= smoothstep(0.004999999888241291046142578125, 0.007000000216066837310791015625, abs(p.y - 0.660000026226043701171875));
    return vec4(col, 1.0);
}

highp vec4 colorgrid(highp vec2 texture_size, highp float frame_count, highp vec2 uv)
{
    highp vec2 px = ((((-texture_size) + (uv * (2.0 * params.border_zoom))) * 1000.0) / vec2(texture_size.y)) / vec2(5.0);
    highp float id = 0.5 + (0.5 * cos(((frame_count * 0.00999999977648258209228515625) * params.border_speed) + (sin(dot(floor(px + vec2(0.5)), vec2(113.09999847412109375, 17.8099994659423828125))) * 43758.546875)));
    highp vec3 co = vec3(0.5) + (cos(vec3((frame_count * 0.00999999977648258209228515625) + (3.5 * id)) + vec3(0.0, 1.57000005245208740234375, 3.1400001049041748046875)) * 0.5);
    highp vec2 pa = smoothstep(vec2(0.0), vec2(0.20000000298023223876953125), (vec2(0.5) + (cos(px * 6.283100128173828125) * 0.5)) * id);
    return vec4((co * pa.x) * pa.y, 1.0);
}

highp vec4 shiny_iterations(highp vec2 texture_size, highp float frame_count, highp vec2 uv)
{
    highp vec2 pc = uv * 5.0;
    highp vec2 pa = pc + vec2(0.039999999105930328369140625, 0.0);
    highp vec2 pb = pc + vec2(0.0, 0.039999999105930328369140625);
    highp vec2 zc = pc;
    highp vec3 fc = vec3(0.0);
    for (int i = 0; i < 8; i++)
    {
        zc += cos(zc.yx + cos(zc.yx + cos(zc.yx + vec2((frame_count * 0.00999999977648258209228515625) * params.border_speed))));
        highp float d = dot(zc - pc, zc - pc);
        fc.x += (1.0 / (1.0 + d));
        fc.y += d;
        fc.z += sin(atan(zc.x - pc.x, zc.y - pc.y));
    }
    fc /= vec3(8.0);
    highp vec3 sc = fc;
    highp vec2 za = pa;
    highp vec3 fa = vec3(0.0);
    for (int j = 0; j < 8; j++)
    {
        za += cos(za.yx + cos(za.yx + cos(za.yx + vec2((frame_count * 0.00999999977648258209228515625) * params.border_speed))));
        highp float d_1 = dot(za - pa, za - pa);
        fa.x += (1.0 / (1.0 + d_1));
        fa.y += d_1;
        fa.z += sin(atan(zc.x - pc.x, zc.y - pc.y));
    }
    fa /= vec3(8.0);
    highp vec3 sa = fa;
    highp vec2 zb = pb;
    highp vec3 fb = vec3(0.0);
    for (int k = 0; k < 8; k++)
    {
        zb += cos(zb.yx + cos(zb.yx + cos(zb.yx + vec2((frame_count * 0.00999999977648258209228515625) * params.border_speed))));
        highp float d_2 = dot(zb - pb, zb - pb);
        fb.x += (1.0 / (1.0 + d_2));
        fb.y += d_2;
        fb.z += sin(atan(zc.x - pc.x, zc.y - pc.y));
    }
    fb /= vec3(8.0);
    highp vec3 sb = fb;
    highp vec3 col = mix(vec3(0.07999999821186065673828125, 0.0199999995529651641845703125, 0.1500000059604644775390625), vec3(0.60000002384185791015625, 1.10000002384185791015625, 1.60000002384185791015625), vec3(sc.x));
    col = mix(col, col.zxy, vec3(smoothstep(-0.5, 0.5, cos((0.00999999977648258209228515625 * frame_count) * 0.5))));
    col *= (0.1500000059604644775390625 * sc.y);
    col += vec3((0.4000000059604644775390625 * abs(sc.z)) - 0.100000001490116119384765625);
    highp vec3 nor = normalize(vec3(sa.x - sc.x, 0.00999999977648258209228515625, sb.x - sc.x));
    highp float dif = clamp(0.5 + (0.5 * dot(nor, vec3(0.577300012111663818359375))), 0.0, 1.0);
    col *= (vec3(1.0) + (col * (0.699999988079071044921875 * dif)));
    col += vec3(0.300000011920928955078125 * pow(nor.y, 128.0));
    col *= (1.0 - (0.100000001490116119384765625 * length(pc)));
    return vec4(col, 1.0);
}

highp vec4 bubbles(highp vec2 iResolution, highp vec2 fragCoord)
{
    highp vec2 uv = vec2(-1.0) + ((fragCoord * 2.0) / iResolution);
    uv.x *= (iResolution.x / iResolution.y);
    highp vec3 color = vec3(0.800000011920928955078125 + (0.20000000298023223876953125 * uv.y));
    for (int i = 0; i < 20; i++)
    {
        highp float pha = (sin((float(i) * 546.1300048828125) + 1.0) * 0.5) + 0.5;
        highp float siz = pow((sin((float(i) * 651.739990234375) + 5.0) * 0.5) + 0.5, 4.0);
        highp float pox = (sin((float(i) * 321.54998779296875) + 4.099999904632568359375) * iResolution.x) / iResolution.y;
        highp float rad = 0.100000001490116119384765625 + (0.5 * siz);
        highp vec2 pos = vec2(pox, (-1.0) * (((-1.0) - rad) + ((2.0 + (2.0 * rad)) * mod(pha + ((0.100000001490116119384765625 * (float(params.FrameCount) / (15.0 / params.border_speed))) * (0.20000000298023223876953125 + (0.800000011920928955078125 * siz))), 1.0))));
        highp float dis = length(uv - pos);
        highp vec3 col = mix(vec3(0.939999997615814208984375, 0.300000011920928955078125, 0.0), vec3(0.100000001490116119384765625, 0.4000000059604644775390625, 0.800000011920928955078125), vec3(0.5 + (0.5 * sin((float(i) * 1.2000000476837158203125) + 1.89999997615814208984375))));
        highp float f = length(uv - pos) / rad;
        f = sqrt(clamp(1.0 - (f * f), 0.0, 1.0));
        color -= ((col.zyx * (1.0 - smoothstep(rad * 0.949999988079071044921875, rad, dis))) * f);
    }
    color *= sqrt(1.5 - (0.5 * length(uv)));
    return vec4(color, 1.0);
}

highp vec2 hash2(inout highp vec2 p)
{
    p = vec2(dot(p, vec2(127.09999847412109375, 311.70001220703125)), dot(p, vec2(269.5, 183.3000030517578125)));
    return fract(sin(p) * 43758.546875);
}

highp vec4 voronoi_2(highp vec2 x, highp float mode, highp float timer)
{
    highp vec2 n = floor(x);
    highp vec2 f = fract(x);
    highp vec3 m = vec3(8.0);
    highp float m2 = 8.0;
    for (int j = -1; j <= 2; j++)
    {
        for (int i = -1; i <= 2; i++)
        {
            highp vec2 g = vec2(float(i), float(j));
            highp vec2 param = n + g;
            highp vec2 _1046 = hash2(param);
            highp vec2 o = _1046;
            o = vec2(0.5) + (sin(vec2(timer) + (o * 6.283100128173828125)) * 0.5);
            highp vec2 r = (g - f) + o;
            highp vec2 d0 = vec2(sqrt(dot(r, r)), 1.0);
            highp vec2 d1 = vec2(0.709999978542327880859375 * (abs(r.x) + abs(r.y)), 1.0);
            highp vec2 d2 = vec2(max((abs(r.x) * 0.86602497100830078125) + (r.y * 0.5), -r.y), step(0.0, (0.5 * abs(r.x)) + (0.86602497100830078125 * r.y)) * (1.0 + step(0.0, r.x)));
            highp vec2 d = d0;
            if (mode < 3.0)
            {
                d = mix(d2, d0, vec2(fract(mode)));
            }
            if (mode < 2.0)
            {
                d = mix(d1, d2, vec2(fract(mode)));
            }
            if (mode < 1.0)
            {
                d = mix(d0, d1, vec2(fract(mode)));
            }
            if (d.x < m.x)
            {
                m2 = m.x;
                m.x = d.x;
                highp float param_1 = dot(n + g, vec2(7.0, 113.0));
                m.y = hash1(param_1);
                m.z = d.y;
            }
            else
            {
                if (d.x < m2)
                {
                    m2 = d.x;
                }
            }
        }
    }
    return vec4(m, m2 - m.x);
}

highp vec4 voronoi_metrics(highp vec2 texture_size, highp float frame_count, highp vec2 uv)
{
    highp float mode = 2.0;
    highp vec2 p = (-uv) / texture_size.xx;
    highp vec2 param = p * 8.0;
    highp float param_1 = mode;
    highp float param_2 = frame_count / 4.0;
    highp vec4 c = voronoi_2(param, param_1, param_2);
    highp vec3 col = vec3(0.5) + (sin(vec3(c.y * 2.5) + vec3(1.5, 1.0, 1.0)) * 0.5);
    col *= sqrt(clamp(1.0 - c.x, 0.0, 1.0));
    col *= clamp(0.5 + ((1.0 - (c.z / 2.0)) * 0.5), 0.0, 1.0);
    col *= (0.4000000059604644775390625 + (0.60000002384185791015625 * sqrt(clamp(4.0 * c.w, 0.0, 1.0))));
    return vec4(col, 1.0);
}

highp vec4 fractal_tiling(highp vec2 iResolution, highp vec2 fragCoord)
{
    highp vec2 pos = ((fragCoord * 256.0) / vec2(iResolution.x)) + vec2(float(params.FrameCount) / (15.0 / params.border_speed));
    highp vec3 col = vec3(0.0);
    for (int i = 0; i < 6; i++)
    {
        highp vec2 a = floor(pos);
        highp vec2 b = fract(pos);
        highp vec4 w = fract((vec4(sin(((a.x * 7.0) + (31.0 * a.y)) + ((0.00999999977648258209228515625 * float(params.FrameCount)) / (15.0 / params.border_speed)))) + vec4(0.0350000001490116119384765625, 0.00999999977648258209228515625, 0.0, 0.699999988079071044921875)) * 13.5453166961669921875);
        col += ((w.xyz * smoothstep(0.449999988079071044921875, 0.550000011920928955078125, w.w)) * sqrt((((16.0 * b.x) * b.y) * (1.0 - b.x)) * (1.0 - b.y)));
        pos /= vec2(2.0);
        col /= vec3(2.0);
    }
    col = pow(col * 2.5, vec3(1.0, 1.0, 0.699999988079071044921875));
    return vec4(col, 1.0);
}

highp vec2 interp_coord(highp vec2 coord, highp vec2 texture_size)
{
    highp vec2 p = coord;
    p = (p * texture_size) + vec2(0.5);
    highp vec2 i = floor(p);
    highp vec2 f = p - i;
    f = (((f * f) * f) * f) * ((f * ((f * ((f * (-20.0)) + vec2(70.0))) - vec2(84.0))) + vec2(35.0));
    p = i + f;
    p = ((p - vec2(0.5)) * 1.0) / texture_size;
    return p;
}

highp vec4 scanlines(highp vec4 frame, highp vec2 coord, highp vec2 texture_size, highp vec2 video_size, highp vec2 output_size)
{
    highp float lines = fract(coord.y * texture_size.y);
    highp float scale_factor = floor((output_size.y / video_size.y) + 0.4999000132083892822265625);
    highp float lightness = 1.0 - params.DARKNESS;
    bool _1667 = params.scanline_toggle > 0.5;
    bool _1678;
    if (_1667)
    {
        _1678 = lines < ((1.0 / scale_factor) * params.THICKNESS);
    }
    else
    {
        _1678 = _1667;
    }
    highp vec4 _1679;
    if (_1678)
    {
        _1679 = frame * vec4(lightness);
    }
    else
    {
        _1679 = frame;
    }
    return _1679;
}

highp vec4 border(highp vec2 screen_coord_1, highp vec2 border_coord_1, highp vec2 texture_size, highp vec2 video_size, highp vec2 output_size, highp float frame_count, highp sampler2D decal)
{
    highp vec4 background;
    if (params.effect == 1.0)
    {
        highp vec2 param = border_coord_1 * (2.0 / params.border_zoom);
        highp vec2 param_1 = output_size;
        highp float param_2 = frame_count;
        background = hexagons_bg(param, param_1, param_2);
    }
    else
    {
        if (params.effect == 2.0)
        {
            highp vec2 param_3 = texture_size;
            highp float param_4 = frame_count;
            highp vec2 param_5 = border_coord_1;
            background = voronoi_smooth(param_3, param_4, param_5);
        }
        else
        {
            if (params.effect == 3.0)
            {
                highp vec2 param_6 = texture_size;
                highp float param_7 = frame_count * 6.0;
                highp vec2 param_8 = border_coord_1 / vec2(output_size.y / output_size.x, 1.0);
                background = colorgrid(param_6, param_7, param_8);
            }
            else
            {
                if (params.effect == 4.0)
                {
                    highp vec2 param_9 = texture_size;
                    highp float param_10 = frame_count;
                    highp vec2 param_11 = border_coord_1;
                    background = shiny_iterations(param_9, param_10, param_11);
                }
                else
                {
                    if (params.effect == 5.0)
                    {
                        highp vec2 param_12 = texture_size;
                        highp vec2 param_13 = (border_coord_1 / vec2(output_size.y / output_size.x, 1.0)) * (15.0 * params.border_zoom);
                        background = bubbles(param_12, param_13);
                    }
                    else
                    {
                        if (params.effect == 6.0)
                        {
                            highp vec2 param_14 = texture_size;
                            highp float param_15 = (frame_count / 10.0) * params.border_speed;
                            highp vec2 param_16 = (border_coord_1 * 75.0) * params.border_zoom;
                            background = voronoi_metrics(param_14, param_15, param_16);
                        }
                        else
                        {
                            highp vec2 param_17 = texture_size;
                            highp vec2 param_18 = (border_coord_1 / vec2(output_size.y / output_size.x, 1.0)) * (30.0 * params.border_zoom);
                            background = fractal_tiling(param_17, param_18);
                        }
                    }
                }
            }
        }
    }
    highp vec2 _1872;
    if (params.interp_toggle < 0.5)
    {
        _1872 = screen_coord_1;
    }
    else
    {
        highp vec2 param_19 = screen_coord_1;
        highp vec2 param_20 = texture_size;
        _1872 = interp_coord(param_19, param_20);
    }
    highp vec2 coord = _1872;
    highp vec4 frame = texture(decal, coord);
    highp vec4 param_21 = frame;
    highp vec2 param_22 = coord * 1.00010001659393310546875;
    highp vec2 param_23 = texture_size;
    highp vec2 param_24 = video_size;
    highp vec2 param_25 = output_size;
    frame = scanlines(param_21, param_22, param_23, param_24, param_25);
    highp vec2 fragcoord = coord;
    bool _1908 = fragcoord.x < (1.0 - params.OS_MASK_RIGHT);
    bool _1918;
    if (_1908)
    {
        _1918 = fragcoord.x > (0.0 + params.OS_MASK_LEFT);
    }
    else
    {
        _1918 = _1908;
    }
    bool _1928;
    if (_1918)
    {
        _1928 = fragcoord.y < (1.0 - params.OS_MASK_BOTTOM);
    }
    else
    {
        _1928 = _1918;
    }
    bool _1938;
    if (_1928)
    {
        _1938 = fragcoord.y > (0.0 + params.OS_MASK_TOP);
    }
    else
    {
        _1938 = _1928;
    }
    if (_1938)
    {
        return frame;
    }
    else
    {
        return background;
    }
}

void main()
{
    highp vec2 param = screen_coord;
    highp vec2 param_1 = border_coord;
    highp vec2 param_2 = params.SourceSize.xy;
    highp vec2 param_3 = params.SourceSize.xy;
    highp vec2 param_4 = params.OutputSize.xy;
    highp float param_5 = float(params.FrameCount);
    FragColor = border(param, param_1, param_2, param_3, param_4, param_5, Source);
}

