#version 300 es
precision highp float;
precision highp int;

const vec2 _1354[8] = vec2[](vec2(0.0, 1.0), vec2(0.7070000171661376953125), vec2(1.0, 0.0), vec2(0.7070000171661376953125, -0.7070000171661376953125), vec2(0.0, -1.0), vec2(-0.7070000171661376953125), vec2(-1.0, 0.0), vec2(-0.7070000171661376953125, 0.7070000171661376953125));

struct UBO
{
    highp mat4 MVP;
    highp float ASPECT;
    highp float BEZEL_ZOOM;
    highp float VIEWPORT_H_POS;
};

uniform UBO global;

struct Push
{
    highp vec4 OutputSize;
    highp vec4 BORDERSize;
    uint FrameCount;
    uint CurrentSubFrame;
    uint TotalSubFrames;
    highp float VIEWPORT_V_POS;
    highp float BEZEL_GAIN;
    highp float BEZEL_BIAS;
    highp float USE_MIPMAPPING;
    highp float GLOW_WEIGHT;
    highp float GLOW_DIFFUSION;
    highp float GLOW_COMPRESSION;
    highp float GLOW_FALLOFF;
    highp float GLOW_DITHER;
    highp float GLOW_TEMPERATURE;
    highp float GLOW_RADIUS_PERCENT;
    highp float EDGE_GUARD_PERCENT;
    highp float GAMUT_SELECT;
    highp float EnableHDR;
    highp float MaxNits;
    highp float PaperWhiteNits;
};

uniform Push config;

uniform highp sampler2D Source;
uniform highp sampler2D BORDER;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 screen_coord;
in highp vec2 viewport_max_dist;
in highp float AspectRatio;
highp mat3 XYZ_TO_sRGB;
highp mat3 XYZ_TO_BT2020;
highp mat3 XYZ_TO_AdobeRGB;
highp mat3 XYZ_TO_DCIP3;
highp mat3 XYZ_TO_NTSC;
highp mat3 XYZ_TO_NTSC_J;
highp mat3 XYZ_TO_EBU;
highp mat3 XYZ_TO_SMPTE_C;
highp mat3 sRGB_TO_XYZ;
highp mat3 DCIP3_TO_XYZ;
highp mat3 NTSC_TO_XYZ;
highp mat3 NTSC_J_TO_XYZ;
highp mat3 EBU_TO_XYZ;
highp mat3 SMPTE_C_TO_XYZ;
highp mat3 BT2020_TO_XYZ;
highp mat3 XYZ_TO_LMS;
highp mat3 LMS_TO_XYZ;
highp mat3 RGB_TO_YIQ;
highp mat3 YIQ_TO_RGB;
highp mat3 RGB_TO_YPbPr;
highp mat3 YPbPr_TO_RGB;
highp mat3 RGB_TO_YCbCr;
highp mat3 YCbCr_TO_RGB;
highp mat3 ParkerCCorrection;
highp mat3 Parker9300Correction;

highp vec3 inverse_tonemap(highp vec3 sdr_linear, highp float max_nits, highp float paper_white_nits)
{
    highp float input_val = max(sdr_linear.x, max(sdr_linear.y, sdr_linear.z));
    highp float peak_ratio = max_nits / max(paper_white_nits, 1.1920928955078125e-07);
    highp float numerator = input_val;
    highp float denominator = 1.0 - (input_val * (1.0 - (1.0 / max(peak_ratio, 1.1920928955078125e-07))));
    highp float tonemapped_val = numerator / max(denominator, 1.1920928955078125e-07);
    return sdr_linear * (tonemapped_val / max(input_val, 1.1920928955078125e-07));
}

highp vec3 pq(highp vec3 linear)
{
    highp vec3 L = linear * 0.00999999977648258209228515625;
    L = max(L, vec3(0.0));
    highp vec3 L_p = pow(L, vec3(0.1593017578125));
    highp vec3 pq_result = pow((vec3(0.8359375) + (L_p * 18.8515625)) / (vec3(1.0) + (L_p * 18.6875)), vec3(78.84375));
    return pq_result;
}

uint hash_u32(inout uint x)
{
    x ^= (x >> uint(17));
    x *= 3982152891u;
    x ^= (x >> uint(11));
    x *= 2890668881u;
    x ^= (x >> uint(15));
    x *= 830770091u;
    x ^= (x >> uint(14));
    return x;
}

highp float tpdf_blue_noise(highp vec2 coord, uint frame)
{
    uvec2 p = uvec2(ivec2(floor(coord)));
    uint _523;
    if (p.x > 0u)
    {
        _523 = p.x - 1u;
    }
    else
    {
        _523 = 0u;
    }
    uvec2 pL = uvec2(_523, p.y);
    uint _541;
    if (p.y > 0u)
    {
        _541 = p.y - 1u;
    }
    else
    {
        _541 = 0u;
    }
    uvec2 pU = uvec2(p.x, _541);
    uint f0 = frame;
    uint _555;
    if (frame > 0u)
    {
        _555 = frame - 1u;
    }
    else
    {
        _555 = 0u;
    }
    uint f1 = _555;
    uint param = f0 ^ 1831565813u;
    uint _567 = hash_u32(param);
    uint t0 = _567;
    uint param_1 = f1 ^ 1831565813u;
    uint _572 = hash_u32(param_1);
    uint t1 = _572;
    uint param_2 = (((p.x * 2654435769u) ^ (p.y * 2246822507u)) ^ t0) ^ 2769414579u;
    uint _588 = hash_u32(param_2);
    uint h = _588;
    uint param_3 = (((pL.x * 2654435769u) ^ (pL.y * 2246822507u)) ^ t0) ^ 2769414579u;
    uint _601 = hash_u32(param_3);
    uint hL = _601;
    uint param_4 = (((pU.x * 2654435769u) ^ (pU.y * 2246822507u)) ^ t0) ^ 2769414579u;
    uint _614 = hash_u32(param_4);
    uint hU = _614;
    uint param_5 = (((p.x * 2654435769u) ^ (p.y * 2246822507u)) ^ t1) ^ 2769414579u;
    uint _627 = hash_u32(param_5);
    uint hT = _627;
    highp float u = float(h) * 2.3283064365386962890625e-10;
    highp float uL = float(hL) * 2.3283064365386962890625e-10;
    highp float uU = float(hU) * 2.3283064365386962890625e-10;
    highp float uT = float(hT) * 2.3283064365386962890625e-10;
    highp float d = u - (((uL + uU) + uT) * 0.3333333432674407958984375);
    bool even = (((p.x + p.y) + f0) & 1u) == 0u;
    highp float _667;
    if (even)
    {
        _667 = d;
    }
    else
    {
        _667 = -d;
    }
    return 0.5 * _667;
}

highp float apply_dither_blue(highp float value, int working_bits, int output_bits, highp vec2 coord, uint frame)
{
    if (working_bits <= output_bits)
    {
        return value;
    }
    highp float dither_amount;
    if (output_bits == 6)
    {
        dither_amount = 0.01587301678955554962158203125;
    }
    else
    {
        if (output_bits == 8)
        {
            dither_amount = 0.0039215688593685626983642578125;
        }
        else
        {
            if (output_bits == 10)
            {
                dither_amount = 0.000977517105638980865478515625;
            }
            else
            {
                dither_amount = 1.0 / (pow(2.0, float(output_bits)) - 1.0);
            }
        }
    }
    highp vec2 param = coord;
    uint param_1 = frame;
    highp float dither = tpdf_blue_noise(param, param_1) * dither_amount;
    return value + dither;
}

highp vec3 apply_dither_blue(highp vec3 value, int working_bits, int output_bits, highp vec2 coord, uint frame)
{
    highp float param = value.x;
    int param_1 = working_bits;
    int param_2 = output_bits;
    highp vec2 param_3 = coord + vec2(0.0);
    uint param_4 = frame;
    highp float param_5 = value.y;
    int param_6 = working_bits;
    int param_7 = output_bits;
    highp vec2 param_8 = coord + vec2(1.0, 0.0);
    uint param_9 = frame;
    highp float param_10 = value.z;
    int param_11 = working_bits;
    int param_12 = output_bits;
    highp vec2 param_13 = coord + vec2(2.0, 0.0);
    uint param_14 = frame;
    return vec3(apply_dither_blue(param, param_1, param_2, param_3, param_4), apply_dither_blue(param_5, param_6, param_7, param_8, param_9), apply_dither_blue(param_10, param_11, param_12, param_13, param_14));
}

highp vec3 crt_gamma(highp vec3 x)
{
    return pow(x, vec3(0.4166666567325592041015625));
}

void write_output_color(highp vec3 final_linear, uint frame)
{
    if (config.EnableHDR > 0.5)
    {
        highp vec3 hdr_linear = inverse_tonemap(final_linear, config.MaxNits, config.PaperWhiteNits);
        highp vec3 param = hdr_linear;
        highp vec3 hdr_pq = pq(param);
        highp vec3 param_1 = hdr_pq;
        int param_2 = 16;
        int param_3 = 10;
        highp vec2 param_4 = vTexCoord * config.OutputSize.xy;
        uint param_5 = frame;
        hdr_pq = apply_dither_blue(param_1, param_2, param_3, param_4, param_5);
        FragColor = vec4(clamp(hdr_pq, vec3(0.0), vec3(1.0)), 1.0);
    }
    else
    {
        highp vec3 final_gamma = crt_gamma(clamp(final_linear, vec3(0.0), vec3(1.0)));
        highp vec3 param_6 = final_gamma;
        int param_7 = 16;
        int param_8 = 8;
        highp vec2 param_9 = vTexCoord * config.OutputSize.xy;
        uint param_10 = frame;
        final_gamma = apply_dither_blue(param_6, param_7, param_8, param_9, param_10);
        FragColor = vec4(clamp(final_gamma, vec3(0.0), vec3(1.0)), 1.0);
    }
}

highp vec3 srgb_linear(highp vec3 x)
{
    return (vec3(lessThanEqual(x, vec3(0.040449999272823333740234375))) * (x / vec3(12.9200000762939453125))) + (vec3(greaterThan(x, vec3(0.040449999272823333740234375))) * pow((x + vec3(0.054999999701976776123046875)) / vec3(1.05499994754791259765625), vec3(2.400000095367431640625)));
}

highp float glow_falloff(highp float radial_dist)
{
    highp float x = clamp(radial_dist * config.GLOW_FALLOFF, 0.0, 1.0);
    return 1.0 - x;
}

int glow_diffusion_steps()
{
    if (config.GLOW_DIFFUSION < 0.5)
    {
        if (config.USE_MIPMAPPING > 0.5)
        {
            return 4;
        }
        return 8;
    }
    else
    {
        if (config.GLOW_DIFFUSION < 1.5)
        {
            if (config.USE_MIPMAPPING > 0.5)
            {
                return 8;
            }
            return 12;
        }
        else
        {
            return 16;
        }
    }
}

int adaptive_glow_steps(int base_steps, highp float radial_dist)
{
    int clamped_base = max(1, base_steps);
    highp float quality = 1.0;
    highp float _1196;
    if (radial_dist < 0.25)
    {
        _1196 = 1.0;
    }
    else
    {
        highp float _1202;
        if (radial_dist < 0.5)
        {
            _1202 = 0.75;
        }
        else
        {
            _1202 = (radial_dist < 0.75) ? 0.5 : 0.3499999940395355224609375;
        }
        _1196 = _1202;
    }
    quality = _1196;
    return max(1, int(floor((float(clamped_base) * quality) + 0.5)));
}

highp float compute_manual_lod(highp vec2 coord, highp float radius, highp float distance_factor)
{
    highp float coord_pixel_space = (radius * distance_factor) * config.OutputSize.y;
    highp float lod = log2(max(1.0, coord_pixel_space / 4.0));
    return lod;
}

highp vec2 mirror01(highp vec2 uv)
{
    highp vec2 t = mod(uv, vec2(2.0));
    return vec2(1.0) - abs(t - vec2(1.0));
}

highp vec3 sample_mirror_safe(highp sampler2D tex, inout highp vec2 uv, highp float lod)
{
    uv = clamp(uv, vec2(-2.0), vec2(2.0));
    bool _1241 = uv.x < 0.0;
    bool _1248;
    if (!_1241)
    {
        _1248 = uv.x > 1.0;
    }
    else
    {
        _1248 = _1241;
    }
    highp vec2 s;
    s.x = _1248 ? (-1.0) : 1.0;
    bool _1254 = uv.y < 0.0;
    bool _1261;
    if (!_1254)
    {
        _1261 = uv.y > 1.0;
    }
    else
    {
        _1261 = _1254;
    }
    s.y = _1261 ? (-1.0) : 1.0;
    uv -= vec2(0.5);
    highp float margin = config.EDGE_GUARD_PERCENT * 0.00999999977648258209228515625;
    highp float edge_scale = 1.0 - (2.0 * margin);
    uv = (uv * pow(vec2(edge_scale), s)) + (s * margin);
    uv += (vec2(0.5) * pow(vec2(edge_scale), s));
    highp vec2 param = uv;
    highp vec2 m = mirror01(param);
    return textureLod(tex, m, lod).xyz;
}

highp vec3 calculate_glow_mipmapped(highp vec2 coord, highp float radius, highp float diffusion_steps, highp float radial_dist)
{
    highp vec3 glow = vec3(0.0);
    highp float total_weight = 0.0;
    int param = int(diffusion_steps);
    highp float param_1 = radial_dist;
    int num_steps = adaptive_glow_steps(param, param_1);
    for (int _step = 1; _step <= num_steps; _step++)
    {
        highp float distance_factor = float(_step) / float(num_steps);
        highp float diffusion_weight = 1.0 - (distance_factor - (1.0 / float(num_steps)));
        highp vec2 param_2 = coord;
        highp float param_3 = radius;
        highp float param_4 = distance_factor;
        highp float step_lod = compute_manual_lod(param_2, param_3, param_4);
        for (int i = 0; i < 8; i++)
        {
            highp vec2 dir = _1354[i];
            highp float step_radius = radius * distance_factor;
            highp vec2 offset = dir * step_radius;
            highp vec2 param_5 = coord + offset;
            highp float param_6 = step_lod;
            highp vec3 _1469 = sample_mirror_safe(Source, param_5, param_6);
            highp vec3 sample_linear = _1469;
            highp float weight = diffusion_weight;
            glow += (sample_linear * weight);
            total_weight += weight;
        }
    }
    if (total_weight > 0.0)
    {
        glow /= vec3(total_weight);
    }
    return max(glow, vec3(0.0));
}

highp vec3 calculate_glow(highp vec2 coord, highp float radius, highp float diffusion_steps, highp float radial_dist)
{
    highp vec3 glow = vec3(0.0);
    highp float total_weight = 0.0;
    int param = int(diffusion_steps);
    highp float param_1 = radial_dist;
    int num_steps = adaptive_glow_steps(param, param_1);
    for (int _step = 1; _step <= num_steps; _step++)
    {
        highp float distance_factor = float(_step) / float(num_steps);
        highp float diffusion_weight = 1.0 - (distance_factor - (1.0 / float(num_steps)));
        for (int i = 0; i < 8; i++)
        {
            highp vec2 dir = _1354[i];
            highp float step_radius = radius * distance_factor;
            highp vec2 offset = dir * step_radius;
            highp vec2 param_2 = coord + offset;
            highp float param_3 = 0.0;
            highp vec3 _1375 = sample_mirror_safe(Source, param_2, param_3);
            highp vec3 sample_linear = _1375;
            highp float weight = diffusion_weight;
            glow += (sample_linear * weight);
            total_weight += weight;
        }
    }
    if (total_weight > 0.0)
    {
        glow /= vec3(total_weight);
    }
    return max(glow, vec3(0.0));
}

highp vec3 XYZ_to_CIE_LUV(highp vec3 XYZ)
{
    highp float Y = XYZ.y / 1.0;
    highp float _686;
    if (Y > 0.00885600037872791290283203125)
    {
        _686 = (116.0 * pow(Y, 0.3333333432674407958984375)) - 16.0;
    }
    else
    {
        _686 = 903.29998779296875 * Y;
    }
    highp float L = _686;
    highp float denom = (XYZ.x + (15.0 * XYZ.y)) + (3.0 * XYZ.z);
    highp float _717;
    if (denom > 0.0)
    {
        _717 = (4.0 * XYZ.x) / denom;
    }
    else
    {
        _717 = 0.0;
    }
    highp float u = _717;
    highp float _731;
    if (denom > 0.0)
    {
        _731 = (9.0 * XYZ.y) / denom;
    }
    else
    {
        _731 = 0.0;
    }
    highp float v = _731;
    highp float U = (13.0 * L) * (u - 0.1978398263454437255859375);
    highp float V = (13.0 * L) * (v - 0.4683363139629364013671875);
    return vec3(L, U, V);
}

highp vec3 CIE_LUV_to_XYZ(highp vec3 LUV)
{
    highp float L = LUV.x;
    highp float U = LUV.y;
    highp float V = LUV.z;
    highp float u = 0.1978398263454437255859375 + (U / (13.0 * L));
    highp float v = 0.4683363139629364013671875 + (V / (13.0 * L));
    highp float _788;
    if (L > 8.0)
    {
        _788 = pow((L + 16.0) / 116.0, 3.0);
    }
    else
    {
        _788 = L / 903.29998779296875;
    }
    highp float Y = _788;
    highp float X = ((Y * 9.0) * u) / (4.0 * v);
    highp float Z = (Y * ((12.0 - (3.0 * u)) - (20.0 * v))) / (4.0 * v);
    return vec3(X, Y, Z);
}

highp vec3 process_glow_color(highp vec3 color, highp float compression, highp float temperature, highp float _noise, highp float noise_power)
{
    highp float c = clamp(compression, 0.0, 1.0);
    highp float amount = 1.0 - c;
    highp float t = clamp(temperature, -0.5, 0.5);
    highp float dither = max(noise_power, 0.0);
    bool _1001 = amount <= 1.1920928955078125e-07;
    bool _1007;
    if (_1001)
    {
        _1007 = abs(t) <= 1.1920928955078125e-07;
    }
    else
    {
        _1007 = _1001;
    }
    if (_1007 && (dither <= 1.1920928955078125e-07))
    {
        return max(color, vec3(0.0));
    }
    highp mat3 _1021;
    if (config.GAMUT_SELECT < 0.5)
    {
        _1021 = BT2020_TO_XYZ;
    }
    else
    {
        _1021 = DCIP3_TO_XYZ;
    }
    highp vec3 xyz_in = _1021 * color;
    highp vec3 xyz_base = xyz_in;
    if ((amount > 1.1920928955078125e-07) || (dither > 1.1920928955078125e-07))
    {
        highp vec3 param = xyz_in;
        highp vec3 luv = XYZ_to_CIE_LUV(param);
        if (amount > 1.1920928955078125e-07)
        {
            highp float intensity_factor = clamp(luv.x, 0.0, 1.0);
            highp float chroma_scale = mix(0.300000011920928955078125, 1.0, c);
            if (intensity_factor > 0.5)
            {
                highp float intensity_boost = (intensity_factor - 0.5) * 2.0;
                chroma_scale *= mix(1.0, 0.4000000059604644775390625, intensity_boost * (1.0 - c));
            }
            luv.y *= chroma_scale;
            luv.z *= chroma_scale;
        }
        if (dither > 1.1920928955078125e-07)
        {
            luv.x = clamp(luv.x + ((_noise * dither) * 100.0), 1.1920928955078125e-07, 100.0);
        }
        highp vec3 param_1 = luv;
        xyz_base = CIE_LUV_to_XYZ(param_1);
    }
    if (abs(t) > 1.1920928955078125e-07)
    {
        highp vec3 lms = XYZ_TO_LMS * xyz_base;
        highp vec3 lms_scale = vec3(1.0 - (t * 0.3499999940395355224609375), 1.0 - (t * 0.100000001490116119384765625), 1.0 + (t * 0.550000011920928955078125));
        highp vec3 xyz_shifted = LMS_TO_XYZ * (lms * lms_scale);
        highp float original_luma = max(xyz_base.y, 1.1920928955078125e-07);
        highp float shifted_luma = max(xyz_shifted.y, 1.1920928955078125e-07);
        highp float gain = exp2(clamp(log2(original_luma) - log2(shifted_luma), -2.0, 2.0));
        xyz_base = xyz_shifted * gain;
    }
    highp mat3 _1150;
    if (config.GAMUT_SELECT < 0.5)
    {
        _1150 = XYZ_TO_BT2020;
    }
    else
    {
        _1150 = XYZ_TO_DCIP3;
    }
    return max(_1150 * xyz_base, vec3(0.0));
}

void main()
{
    XYZ_TO_sRGB = mat3(vec3(3.2406253814697265625, -0.968930721282958984375, 0.055710099637508392333984375), vec3(-1.53720796108245849609375, 1.87585604190826416015625, -0.20402109622955322265625), vec3(-0.4986285865306854248046875, 0.0415174998342990875244140625, 1.056995868682861328125));
    XYZ_TO_BT2020 = mat3(vec3(1.7166500091552734375, -0.66667997837066650390625, 0.01764000020921230316162109375), vec3(-0.355670988559722900390625, 1.61648094654083251953125, -0.0427710004150867462158203125), vec3(-0.253365993499755859375, 0.01576899923384189605712890625, 0.94210302829742431640625));
    XYZ_TO_AdobeRGB = mat3(vec3(2.0415899753570556640625, -0.969240009784698486328125, 0.01343999989330768585205078125), vec3(-0.565010011196136474609375, 1.87597000598907470703125, -0.11835999786853790283203125), vec3(-0.3447299897670745849609375, 0.041560001671314239501953125, 1.01516997814178466796875));
    XYZ_TO_DCIP3 = mat3(vec3(2.49349689483642578125, -0.8294889926910400390625, 0.0358459986746311187744140625), vec3(-0.931384027004241943359375, 1.76266396045684814453125, -0.076172001659870147705078125), vec3(-0.4027110040187835693359375, 0.02362499944865703582763671875, 0.95688498020172119140625));
    XYZ_TO_NTSC = mat3(vec3(1.90999996662139892578125, -0.98500001430511474609375, 0.0579999983310699462890625), vec3(-0.532000005245208740234375, 2.0, -0.1180000007152557373046875), vec3(-0.28799998760223388671875, 0.0280000008642673492431640625, 0.897000014781951904296875));
    XYZ_TO_NTSC_J = mat3(vec3(3.3770000934600830078125, -1.1342999935150146484375, 0.0601000003516674041748046875), vec3(-1.46089994907379150390625, 1.9974000453948974609375, -0.1787000000476837158203125), vec3(-0.53659999370574951171875, 0.05933000147342681884765625, 0.79379999637603759765625));
    XYZ_TO_EBU = mat3(vec3(3.0634000301361083984375, -0.96920001506805419921875, 0.067900002002716064453125), vec3(-1.3933999538421630859375, 1.87600004673004150390625, -0.228799998760223388671875), vec3(-0.4758000075817108154296875, 0.0416000001132488250732421875, 1.06910002231597900390625));
    XYZ_TO_SMPTE_C = mat3(vec3(3.506000041961669921875, -1.0690000057220458984375, 0.05629999935626983642578125), vec3(-1.739799976348876953125, 1.97780001163482666015625, -0.1969999969005584716796875), vec3(-0.544099986553192138671875, 0.0351000018417835235595703125, 1.049900054931640625));
    sRGB_TO_XYZ = mat3(vec3(0.4124000072479248046875, 0.2125999927520751953125, 0.01930000074207782745361328125), vec3(0.3576000034809112548828125, 0.715200006961822509765625, 0.119199998676776885986328125), vec3(0.1805000007152557373046875, 0.072200000286102294921875, 0.950500011444091796875));
    DCIP3_TO_XYZ = mat3(vec3(0.4866000115871429443359375, 0.2290000021457672119140625, 0.0), vec3(0.2657000124454498291015625, 0.691699981689453125, 0.0450999997556209564208984375), vec3(0.19820000231266021728515625, 0.07930000126361846923828125, 1.043900012969970703125));
    NTSC_TO_XYZ = mat3(vec3(0.60699999332427978515625, 0.2989999949932098388671875, 0.0), vec3(0.17299999296665191650390625, 0.586000025272369384765625, 0.06599999964237213134765625), vec3(0.20000000298023223876953125, 0.115000002086162567138671875, 1.11699998378753662109375));
    NTSC_J_TO_XYZ = mat3(vec3(0.39649999141693115234375, 0.22460000216960906982421875, 0.0205000005662441253662109375), vec3(0.3118999898433685302734375, 0.6740000247955322265625, 0.12809999287128448486328125), vec3(0.24469999969005584716796875, 0.10140000283718109130859375, 1.26400005817413330078125));
    EBU_TO_XYZ = mat3(vec3(0.430599987506866455078125, 0.22200000286102294921875, 0.02019999921321868896484375), vec3(0.3411000072956085205078125, 0.706600010395050048828125, 0.12919999659061431884765625), vec3(0.178499996662139892578125, 0.07140000164508819580078125, 0.939300000667572021484375));
    SMPTE_C_TO_XYZ = mat3(vec3(0.3935000002384185791015625, 0.21240000426769256591796875, 0.0186999998986721038818359375), vec3(0.365299999713897705078125, 0.70109999179840087890625, 0.1119000017642974853515625), vec3(0.19120000302791595458984375, 0.086599998176097869873046875, 0.9584000110626220703125));
    BT2020_TO_XYZ = mat3(vec3(0.637000024318695068359375, 0.2626999914646148681640625, 0.0), vec3(0.1446000039577484130859375, 0.677999973297119140625, 0.02810000069439411163330078125), vec3(0.16889999806880950927734375, 0.0593000017106533050537109375, 1.06099998950958251953125));
    XYZ_TO_LMS = mat3(vec3(0.89509999752044677734375, -0.750199973583221435546875, 0.0388999991118907928466796875), vec3(0.2664000093936920166015625, 1.71350002288818359375, -0.06849999725818634033203125), vec3(-0.16140000522136688232421875, 0.0366999991238117218017578125, 1.02960002422332763671875));
    LMS_TO_XYZ = mat3(vec3(0.986992895603179931640625, 0.4323053061962127685546875, -0.00852870009839534759521484375), vec3(-0.14705429971218109130859375, 0.518360316753387451171875, 0.0400427989661693572998046875), vec3(0.15996269881725311279296875, 0.049291200935840606689453125, 0.968486726284027099609375));
    RGB_TO_YIQ = mat3(vec3(0.2989999949932098388671875, 0.595899999141693115234375, 0.21150000393390655517578125), vec3(0.58700001239776611328125, -0.2745999991893768310546875, -0.522700011730194091796875), vec3(0.114000000059604644775390625, -0.3212999999523162841796875, 0.3111999928951263427734375));
    YIQ_TO_RGB = mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875));
    RGB_TO_YPbPr = mat3(vec3(0.2989999949932098388671875, -0.16873599588871002197265625, 0.5), vec3(0.58700001239776611328125, -0.3312639892101287841796875, -0.418687999248504638671875), vec3(0.114000000059604644775390625, 0.5, -0.081312000751495361328125));
    YPbPr_TO_RGB = mat3(vec3(1.0), vec3(0.0, -0.3441359996795654296875, 1.77199995517730712890625), vec3(1.401999950408935546875, -0.71413600444793701171875, 0.0));
    RGB_TO_YCbCr = mat3(vec3(0.2125999927520751953125, -0.114600002765655517578125, 0.5), vec3(0.715200006961822509765625, -0.385399997234344482421875, -0.4541999995708465576171875), vec3(0.072200000286102294921875, 0.5, -0.0458000004291534423828125));
    YCbCr_TO_RGB = mat3(vec3(1.0), vec3(0.0, -0.1872999966144561767578125, 1.85559999942779541015625), vec3(1.574800014495849609375, -0.468100011348724365234375, 0.0));
    ParkerCCorrection = mat3(vec3(1.29030001163482666015625, -0.0035999999381601810455322265625, 0.03170000016689300537109375), vec3(-0.2703000009059906005859375, 0.951499998569488525390625, 0.19799999892711639404296875), vec3(-0.01989999972283840179443359375, 0.0520999990403652191162109375, 1.1663000583648681640625));
    Parker9300Correction = mat3(vec3(1.54680001735687255859375, -0.0186999998986721038818359375, 0.009499999694526195526123046875), vec3(-0.1976999938488006591796875, 0.89600002765655517578125, 0.223100006580352783203125), vec3(-0.34909999370574951171875, 0.122599996626377105712890625, 1.21350002288818359375));
    highp vec4 screen = vec4(texture(Source, screen_coord).xyz, 1.0);
    highp vec4 _1611 = screen;
    screen.x = _1611.xyz.x;
    screen.y = _1611.xyz.y;
    screen.z = _1611.xyz.z;
    screen.w = 1.0;
    uint frame;
    if (config.TotalSubFrames > 1u)
    {
        frame = (config.FrameCount << uint(4)) + ((config.CurrentSubFrame << uint(4)) / config.TotalSubFrames);
    }
    else
    {
        frame = config.FrameCount;
    }
    if (false)
    {
        highp vec3 param = screen.xyz;
        uint param_1 = frame;
        write_output_color(param, param_1);
        return;
    }
    highp vec2 uv = floor(vTexCoord * vec2(textureSize(BORDER, 0))) + vec2(0.5);
    highp vec2 tex = uv / vec2(textureSize(BORDER, 0));
    highp vec4 background = texture(BORDER, tex);
    highp vec3 background_linear = srgb_linear(background.xyz);
    if (background.w > 0.99999988079071044921875)
    {
        highp float key_thresh = 0.5;
        highp float key_soft = 0.07999999821186065673828125;
        highp vec3 key_color = vec3(0.0, 1.0, 0.0);
        highp float key_dist = distance(background.xyz, key_color);
        highp float key_alpha = smoothstep(key_thresh, key_thresh + key_soft, key_dist);
        background.w *= key_alpha;
    }
    bool _1713;
    if (!false)
    {
        _1713 = background.w < 1.1920928955078125e-07;
    }
    else
    {
        _1713 = false;
    }
    highp vec3 glow;
    highp float effective_glow_weight;
    if (_1713)
    {
        glow = vec3(0.0);
        effective_glow_weight = 0.0;
    }
    else
    {
        highp float radius = config.GLOW_RADIUS_PERCENT * 0.00999999977648258209228515625;
        highp float radial_dist = length(screen_coord - clamp(screen_coord, vec2(0.0), vec2(1.0))) / length(viewport_max_dist);
        highp float param_2 = radial_dist;
        highp float falloff = glow_falloff(param_2);
        effective_glow_weight = config.GLOW_WEIGHT * falloff;
        if (effective_glow_weight > 0.001000000047497451305389404296875)
        {
            int diffusion_steps = glow_diffusion_steps();
            if (config.USE_MIPMAPPING > 0.5)
            {
                highp vec2 param_3 = screen_coord;
                highp float param_4 = radius;
                highp float param_5 = float(diffusion_steps);
                highp float param_6 = radial_dist;
                glow = calculate_glow_mipmapped(param_3, param_4, param_5, param_6);
            }
            else
            {
                highp vec2 param_7 = screen_coord;
                highp float param_8 = radius;
                highp float param_9 = float(diffusion_steps);
                highp float param_10 = radial_dist;
                glow = calculate_glow(param_7, param_8, param_9, param_10);
            }
            highp vec2 param_11 = screen_coord * config.OutputSize.xy;
            uint param_12 = frame;
            highp float _noise = tpdf_blue_noise(param_11, param_12);
            highp float noise_power = pow(10.0, config.GLOW_DITHER / 10.0);
            highp vec3 param_13 = glow;
            highp float param_14 = config.GLOW_COMPRESSION;
            highp float param_15 = config.GLOW_TEMPERATURE;
            highp float param_16 = _noise;
            highp float param_17 = noise_power;
            glow = process_glow_color(param_13, param_14, param_15, param_16, param_17);
            glow = max(glow, vec3(0.0));
        }
        else
        {
            glow = vec3(0.0);
        }
    }
    highp float bezel_gain = pow(10.0, config.BEZEL_GAIN / 20.0);
    highp float bezel_bias = config.BEZEL_BIAS / 100.0;
    highp vec3 background_adjusted = (background_linear + vec3(bezel_bias)) * bezel_gain;
    if (false)
    {
        background_adjusted = vec3(1.0);
    }
    background_adjusted = mix(background_adjusted, background_adjusted * glow, vec3(effective_glow_weight));
    highp vec3 screen_linear = screen.xyz;
    highp vec3 final_linear = mix(screen_linear, background_adjusted, vec3(background.w));
    highp vec3 param_18 = final_linear;
    uint param_19 = frame;
    write_output_color(param_18, param_19);
}

