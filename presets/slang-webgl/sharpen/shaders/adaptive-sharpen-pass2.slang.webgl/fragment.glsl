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
    highp float CURVE_HEIGHT;
    highp float VIDEO_LEVEL_OUT;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 frag_op(highp vec4 orig, highp vec2 coord, highp float c_edge, highp float px, highp float py)
{
    if (true)
    {
        if ((c_edge > 24.0) || (c_edge < (-0.5)))
        {
            return vec4(0.0, 1.0, 0.0, 1.0);
        }
    }
    highp vec4 c[25] = vec4[](vec4(clamp(orig.xyz, vec3(0.0), vec3(1.0)), orig.w), texture(Source, coord + vec2((-1.0) * px, (-1.0) * py)), texture(Source, coord + vec2(0.0 * px, (-1.0) * py)), texture(Source, coord + vec2(1.0 * px, (-1.0) * py)), texture(Source, coord + vec2((-1.0) * px, 0.0 * py)), texture(Source, coord + vec2(1.0 * px, 0.0 * py)), texture(Source, coord + vec2((-1.0) * px, 1.0 * py)), texture(Source, coord + vec2(0.0 * px, 1.0 * py)), texture(Source, coord + vec2(1.0 * px, 1.0 * py)), texture(Source, coord + vec2(0.0 * px, (-2.0) * py)), texture(Source, coord + vec2((-2.0) * px, 0.0 * py)), texture(Source, coord + vec2(2.0 * px, 0.0 * py)), texture(Source, coord + vec2(0.0 * px, 2.0 * py)), texture(Source, coord + vec2(0.0 * px, 3.0 * py)), texture(Source, coord + vec2(1.0 * px, 2.0 * py)), texture(Source, coord + vec2((-1.0) * px, 2.0 * py)), texture(Source, coord + vec2(3.0 * px, 0.0 * py)), texture(Source, coord + vec2(2.0 * px, 1.0 * py)), texture(Source, coord + vec2(2.0 * px, (-1.0) * py)), texture(Source, coord + vec2((-3.0) * px, 0.0 * py)), texture(Source, coord + vec2((-2.0) * px, 1.0 * py)), texture(Source, coord + vec2((-2.0) * px, (-1.0) * py)), texture(Source, coord + vec2(0.0 * px, (-3.0) * py)), texture(Source, coord + vec2(1.0 * px, (-2.0) * py)), texture(Source, coord + vec2((-1.0) * px, (-2.0) * py)));
    highp float maxedge = max(max(max(max(c[1].w, c[2].w), max(c[3].w, c[4].w)), max(max(c[5].w, c[6].w), max(c[7].w, c[8].w))), max(max(max(c[9].w, c[10].w), max(c[11].w, c[12].w)), c[0].w)) - 1.0;
    highp float _447 = ((clamp((((((c[2].w + c[9].w) + c[22].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0) * clamp((((((c[7].w + c[12].w) + c[13].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0)) + (clamp((((((c[4].w + c[10].w) + c[19].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0) * clamp((((((c[5].w + c[11].w) + c[16].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0))) + (clamp((((((c[1].w + c[24].w) + c[21].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0) * clamp((((((c[8].w + c[14].w) + c[17].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0));
    highp float sbe = _447 + (clamp((((((c[3].w + c[23].w) + c[18].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0) * clamp((((((c[6].w + c[20].w) + c[15].w) - 3.0) + 0.0599999986588954925537109375) / (abs(maxedge) + 0.02999999932944774627685546875)) - 0.85000002384185791015625, 0.0, 1.0));
    highp vec2 cs = mix(vec2(0.1689999997615814208984375, 0.2529999911785125732421875), vec2(0.33700001239776611328125, 0.504000008106231689453125), vec2(smoothstep(2.0, 3.099999904632568359375, sbe)));
    highp float c0_Y = sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[0] * abs(c[0]), vec4(0.0), vec4(1.0)).xyz));
    highp float luma[25] = float[](c0_Y, sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[1] * abs(c[1]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[2] * abs(c[2]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[3] * abs(c[3]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[4] * abs(c[4]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[5] * abs(c[5]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[6] * abs(c[6]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[7] * abs(c[7]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[8] * abs(c[8]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[9] * abs(c[9]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[10] * abs(c[10]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[11] * abs(c[11]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[12] * abs(c[12]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[13] * abs(c[13]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[14] * abs(c[14]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[15] * abs(c[15]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[16] * abs(c[16]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[17] * abs(c[17]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[18] * abs(c[18]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[19] * abs(c[19]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[20] * abs(c[20]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[21] * abs(c[21]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[22] * abs(c[22]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[23] * abs(c[23]), vec4(0.0), vec4(1.0)).xyz)), sqrt(dot(vec3(0.2558000087738037109375, 0.651099979877471923828125, 0.09309999644756317138671875), clamp(c[24] * abs(c[24]), vec4(0.0), vec4(1.0)).xyz)));
    highp vec3 dW = pow(mix(vec3(0.5, 1.0, 1.41421353816986083984375), vec3(0.866025388240814208984375, 1.0, 0.5477225780487060546875), vec3(smoothstep(0.300000011920928955078125, 0.800000011920928955078125, c_edge))), vec3(2.0));
    highp float mdiff_c0 = 0.0199999995529651641845703125 + (3.0 * ((((abs(luma[0] - luma[2]) + abs(luma[0] - luma[4])) + abs(luma[0] - luma[5])) + abs(luma[0] - luma[7])) + (0.25 * (((abs(luma[0] - luma[1]) + abs(luma[0] - luma[3])) + abs(luma[0] - luma[6])) + abs(luma[0] - luma[8])))));
    highp float weights[12] = float[](min(mdiff_c0 / ((((abs(luma[1] - luma[24]) + abs(luma[1] - luma[21])) + abs(luma[1] - luma[2])) + abs(luma[1] - luma[4])) + (0.5 * (abs(luma[1] - luma[9]) + abs(luma[1] - luma[10])))), dW.y), dW.x, min(mdiff_c0 / ((((abs(luma[3] - luma[23]) + abs(luma[3] - luma[18])) + abs(luma[3] - luma[5])) + abs(luma[3] - luma[2])) + (0.5 * (abs(luma[3] - luma[9]) + abs(luma[3] - luma[11])))), dW.y), dW.x, dW.x, min(mdiff_c0 / ((((abs(luma[6] - luma[4]) + abs(luma[6] - luma[20])) + abs(luma[6] - luma[15])) + abs(luma[6] - luma[7])) + (0.5 * (abs(luma[6] - luma[10]) + abs(luma[6] - luma[12])))), dW.y), dW.x, min(mdiff_c0 / ((((abs(luma[8] - luma[5]) + abs(luma[8] - luma[7])) + abs(luma[8] - luma[17])) + abs(luma[8] - luma[14])) + (0.5 * (abs(luma[8] - luma[12]) + abs(luma[8] - luma[11])))), dW.y), min(mdiff_c0 / ((((abs(luma[9] - luma[2]) + abs(luma[9] - luma[24])) + abs(luma[9] - luma[23])) + abs(luma[9] - luma[22])) + (0.5 * (abs(luma[9] - luma[1]) + abs(luma[9] - luma[3])))), dW.z), min(mdiff_c0 / ((((abs(luma[10] - luma[20]) + abs(luma[10] - luma[19])) + abs(luma[10] - luma[21])) + abs(luma[10] - luma[4])) + (0.5 * (abs(luma[10] - luma[1]) + abs(luma[10] - luma[6])))), dW.z), min(mdiff_c0 / ((((abs(luma[11] - luma[17]) + abs(luma[11] - luma[5])) + abs(luma[11] - luma[18])) + abs(luma[11] - luma[16])) + (0.5 * (abs(luma[11] - luma[3]) + abs(luma[11] - luma[8])))), dW.z), min(mdiff_c0 / ((((abs(luma[12] - luma[13]) + abs(luma[12] - luma[15])) + abs(luma[12] - luma[7])) + abs(luma[12] - luma[14])) + (0.5 * (abs(luma[12] - luma[6]) + abs(luma[12] - luma[8])))), dW.z));
    weights[0] = (max(max((weights[8] + weights[9]) / 4.0, weights[0]), 0.25) + weights[0]) / 2.0;
    weights[2] = (max(max((weights[8] + weights[10]) / 4.0, weights[2]), 0.25) + weights[2]) / 2.0;
    weights[5] = (max(max((weights[9] + weights[11]) / 4.0, weights[5]), 0.25) + weights[5]) / 2.0;
    weights[7] = (max(max((weights[10] + weights[11]) / 4.0, weights[7]), 0.25) + weights[7]) / 2.0;
    highp float lowthrsum = 0.0;
    highp float weightsum = 0.0;
    highp float neg_laplace = 0.0;
    for (int pix = 0; pix < 12; pix++)
    {
        highp float x = clamp(((c[pix + 1].w - 1.0) - 0.00999999977648258209228515625) / 0.100000001490116119384765625, 0.0, 1.0);
        highp float lowthr = ((x * x) * (2.9700000286102294921875 - (1.980000019073486328125 * x))) + 0.00999999977648258209228515625;
        neg_laplace += (pow(luma[pix + 1] + 0.0599999986588954925537109375, 2.400000095367431640625) * (weights[pix] * lowthr));
        weightsum += (weights[pix] * lowthr);
        lowthrsum += (lowthr / 12.0);
    }
    neg_laplace = pow(abs(neg_laplace / weightsum), 0.4166666567325592041015625) - 0.0599999986588954925537109375;
    highp float sharpen_val = params.CURVE_HEIGHT / (((params.CURVE_HEIGHT * 0.4000000059604644775390625) * pow(abs(c_edge), 3.5)) + 0.5);
    highp float sharpdiff = (c0_Y - neg_laplace) * (((lowthrsum * sharpen_val) * 0.800000011920928955078125) + 0.00999999977648258209228515625);
    highp float temp;
    for (int i = 0; i < 3; i++)
    {
        for (int i1 = i; i1 < (24 - i); i1 += 2)
        {
            temp = luma[i1];
            luma[i1] = min(luma[i1], luma[i1 + 1]);
            luma[i1 + 1] = max(temp, luma[i1 + 1]);
        }
        int _1482 = 24 - i;
        for (int i2 = _1482; i2 > i; i2 -= 2)
        {
            temp = luma[i];
            luma[i] = min(luma[i], luma[i2]);
            luma[i2] = max(temp, luma[i2]);
            temp = luma[24 - i];
            luma[24 - i] = max(luma[24 - i], luma[i2 - 1]);
            luma[i2 - 1] = min(temp, luma[i2 - 1]);
        }
    }
    highp float nmax = (max(luma[22] + (luma[23] * 2.0), c0_Y * 3.0) + luma[24]) / 4.0;
    highp float nmin = (min(luma[2] + (luma[1] * 2.0), c0_Y * 3.0) + luma[0]) / 4.0;
    highp float nmax_scale = (nmax - c0_Y) + min(0.0030000000260770320892333984375, 1.00010001659393310546875 - nmax);
    highp float nmin_scale = (c0_Y - nmin) + min(0.0089999996125698089599609375, 9.9999997473787516355514526367188e-05 + nmin);
    nmax_scale = min(nmax_scale, 0.09440000355243682861328125 + (nmax_scale * 0.056000001728534698486328125));
    nmin_scale = min(nmin_scale, 0.09440000355243682861328125 + (nmin_scale * 0.056000001728534698486328125));
    sharpdiff = pow((cs.x * pow(abs(max(sharpdiff, 0.0)), 0.75)) + (abs(1.0 - cs.x) * pow(abs(((exp((2.0 * min(abs(max(sharpdiff, 0.0)), nmax_scale * 24.0)) / nmax_scale) - 1.0) / (exp((2.0 * min(abs(max(sharpdiff, 0.0)), nmax_scale * 24.0)) / nmax_scale) + 1.0)) * nmax_scale), 0.75)), 1.33333337306976318359375) - pow((cs.y * pow(abs(min(sharpdiff, 0.0)), 0.75)) + (abs(1.0 - cs.y) * pow(abs(((exp((2.0 * min(abs(min(sharpdiff, 0.0)), nmin_scale * 24.0)) / nmin_scale) - 1.0) / (exp((2.0 * min(abs(min(sharpdiff, 0.0)), nmin_scale * 24.0)) / nmin_scale) + 1.0)) * nmin_scale), 0.75)), 1.33333337306976318359375);
    highp float sharpdiff_lim = clamp(c0_Y + sharpdiff, 0.0, 1.0) - c0_Y;
    highp float satmul = ((c0_Y + sharpdiff_lim) + 0.02999999932944774627685546875) / (c0_Y + 0.02999999932944774627685546875);
    highp vec3 res = vec3(c0_Y + (((sharpdiff_lim * 3.0) + sharpdiff) / 4.0)) + ((c[0].xyz - vec3(c0_Y)) * satmul);
    highp vec3 _1720;
    if (params.VIDEO_LEVEL_OUT == 1.0)
    {
        _1720 = orig.xyz + (res - c[0].xyz);
    }
    else
    {
        _1720 = res;
    }
    return vec4(_1720, 1.0);
}

void main()
{
    highp vec2 tex = vTexCoord;
    highp float px = 1.0 / params.SourceSize.x;
    highp float py = 1.0 / params.SourceSize.y;
    highp vec4 orig = texture(Source, tex);
    highp float c_edge = orig.w - 1.0;
    highp vec4 param = orig;
    highp vec2 param_1 = tex;
    highp float param_2 = c_edge;
    highp float param_3 = px;
    highp float param_4 = py;
    FragColor = frag_op(param, param_1, param_2, param_3, param_4);
}

