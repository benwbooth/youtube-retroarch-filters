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
    highp float CURVATURE_X;
    highp float CURVATURE_Y;
    highp float BRIGHTNESS;
    highp float HORIZONTAL_BLUR;
    highp float VERTICAL_BLUR;
    highp float BLUR_OFFSET;
    highp float BGR_LCD_PATTERN;
    highp float SHRINK;
    highp float SNR;
    highp float COLOUR_BLEEDING;
    highp float GRID;
    highp float SLOTMASK;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float PHI;
highp vec2 CURVATURE_DISTORTION;
highp vec2 barrelScale;

highp vec2 Distort(inout highp vec2 coord)
{
    coord -= vec2(0.5);
    highp float rsq = (coord.x * coord.x) + (coord.y * coord.y);
    coord += (coord * (CURVATURE_DISTORTION * rsq));
    coord *= barrelScale;
    bool _582 = abs(coord.x) >= 0.5;
    bool _590;
    if (!_582)
    {
        _590 = abs(coord.y) >= 0.5;
    }
    else
    {
        _590 = _582;
    }
    if (_590)
    {
        coord = vec2(-1.0);
    }
    else
    {
        coord += vec2(0.5);
    }
    return coord;
}

highp vec2 Jitter(inout highp vec2 coord)
{
    highp float iGlobalTime = float(params.FrameCount) * 0.02500000037252902984619140625;
    coord.y += (sin(iGlobalTime * 220.100006103515625) * 0.100000001490116119384765625);
    return coord;
}

highp float YCoord(highp float coord, highp float factor)
{
    return coord * factor;
}

highp vec3 XCoords(highp float coord, highp float factor)
{
    highp float iGlobalTime = float(params.FrameCount) * 0.02500000037252902984619140625;
    highp float spread = 0.3333333432674407958984375 + params.COLOUR_BLEEDING;
    highp vec3 coords = vec3(coord);
    if (params.BGR_LCD_PATTERN == 1.0)
    {
        coords.x += (spread * 2.0);
    }
    else
    {
        coords.z += (spread * 2.0);
    }
    coords.y += spread;
    coords *= factor;
    return coords;
}

highp vec2 saturateA(highp vec2 x)
{
    return clamp(x, vec2(0.0), vec2(1.0));
}

highp vec2 magnify(inout highp vec2 uv, highp vec2 res)
{
    uv *= res;
    highp vec2 param = fwidth(uv);
    highp vec2 param_1 = fract(uv) / saturateA(param);
    return ((saturateA(param_1) + floor(uv)) - vec2(0.5)) / res;
}

highp vec4 textureAABlur(inout highp vec2 uv)
{
    highp vec2 texSize = vec2(textureSize(Source, 0));
    highp vec2 param = uv;
    highp vec2 param_1 = texSize;
    highp vec2 _157 = magnify(param, param_1);
    uv = _157;
    uv = (uv * texSize) + vec2(0.5);
    highp vec2 iuv = floor(uv);
    highp vec2 fuv = uv - iuv;
    if (params.HORIZONTAL_BLUR == 1.0)
    {
        highp vec2 uv1 = (uv + vec2(-0.5)) / texSize;
        highp vec2 uv2 = (uv + vec2((-0.5) - params.BLUR_OFFSET, -0.5)) / texSize;
        highp vec4 col1 = texture(Source, uv1);
        highp vec4 col2 = texture(Source, uv2);
        highp vec4 col = (col1 + col2) / vec4(2.0);
        if (params.VERTICAL_BLUR == 1.0)
        {
            highp vec2 uv3 = (uv + vec2(-0.5, (-0.5) - params.BLUR_OFFSET)) / texSize;
            highp vec2 uv4 = (uv + vec2((-0.5) - params.BLUR_OFFSET, (-0.5) - params.BLUR_OFFSET)) / texSize;
            highp vec4 col3 = texture(Source, uv3);
            highp vec4 col4 = texture(Source, uv4);
            col = (((col3 + col4) / vec4(2.0)) + col) / vec4(2.0);
        }
        return col;
    }
    else
    {
        uv = (uv + vec2(-0.5)) / texSize;
        return texture(Source, uv);
    }
}

highp vec4 textureSubpixelScaling(highp vec2 uvr, highp vec2 uvg, highp vec2 uvb)
{
    highp vec2 param = uvr;
    highp vec4 _265 = textureAABlur(param);
    highp vec2 param_1 = uvg;
    highp vec4 _269 = textureAABlur(param_1);
    highp vec2 param_2 = uvb;
    highp vec4 _274 = textureAABlur(param_2);
    return vec4(_265.x, _269.y, _274.z, 1.0);
}

highp float gold_noise(highp vec2 xy, highp float seed)
{
    return fract(tan(distance(xy * PHI, xy) * seed) * xy.x);
}

highp vec4 AddNoise(highp vec4 col, highp vec2 coord)
{
    highp float iGlobalTime = float(params.FrameCount) * 0.02500000037252902984619140625;
    highp float snr = params.SNR * 0.03125;
    highp vec2 param = coord;
    highp float param_1 = sin(iGlobalTime);
    return clamp((col + vec4(gold_noise(param, param_1) * snr)) - vec4(snr / 2.0), vec4(0.0), vec4(1.0));
}

highp float GetFuv(inout highp vec2 uv)
{
    highp vec2 texSize = vec2(textureSize(Source, 0));
    uv = (uv * texSize) + vec2(0.5);
    highp vec2 iuv = floor(uv);
    highp vec2 fuv = uv - iuv;
    return abs((((fuv * fuv) * fuv) * ((fuv * ((fuv * 6.0) - vec2(15.0))) + vec2(10.0))).y - 0.5);
}

highp vec4 AddScanlines(inout highp vec4 col, highp vec2 uvr, highp vec2 uvg, highp vec2 uvb)
{
    highp vec2 texSize = vec2(textureSize(Source, 0));
    highp float brightness = (1.0 / params.BRIGHTNESS) * 0.0500000007450580596923828125;
    highp float scale = (params.OutputSize.y / texSize.y) * 0.5;
    highp float dim = brightness * scale;
    highp vec4 _379 = col;
    highp vec2 param = uvr;
    highp float _386 = GetFuv(param);
    highp vec2 param_1 = uvg;
    highp float _389 = GetFuv(param_1);
    highp vec2 param_2 = uvb;
    highp float _392 = GetFuv(param_2);
    highp vec4 _399 = col;
    highp vec3 _401 = _399.xyz - (abs(((vec3(1.0) - _379.xyz) * 1.5) * (vec3(0.5) - vec3(_386, _389, _392))) * dim);
    col.x = _401.x;
    col.y = _401.y;
    col.z = _401.z;
    return col;
}

highp vec4 AddGrid(inout highp vec4 col, highp vec2 coord)
{
    highp vec2 texSize = vec2(textureSize(Source, 0));
    highp float scale = (params.OutputSize.x / texSize.y) * 0.25;
    if (mod(floor(coord.x * 1.0), 3.0) == 0.0)
    {
        col = mix(col, vec4(0.0, 0.0, 0.0, 0.5 * scale), vec4(params.GRID));
    }
    else
    {
        if (params.SLOTMASK == 1.0)
        {
            highp float field = fract(coord.x / 6.0);
            bool _459 = (field >= 0.16599999368190765380859375) && (field <= 0.5);
            bool _469;
            if (_459)
            {
                _469 = mod(floor((coord.y * 1.0) + 1.0), 3.0) == 0.0;
            }
            else
            {
                _469 = _459;
            }
            bool _488;
            if (!_469)
            {
                bool _478 = (field >= 0.66600000858306884765625) && (field <= 1.0);
                bool _487;
                if (_478)
                {
                    _487 = mod(floor(coord.y * 1.0), 3.0) == 0.0;
                }
                else
                {
                    _487 = _478;
                }
                _488 = _487;
            }
            else
            {
                _488 = _469;
            }
            if (_488)
            {
                col = mix(col, vec4(0.0, 0.0, 0.0, 0.5 * scale), vec4(params.GRID * 0.300000011920928955078125));
            }
        }
    }
    return col;
}

void main()
{
    PHI = 1.61803400516510009765625;
    CURVATURE_DISTORTION = vec2(params.CURVATURE_X, params.CURVATURE_Y);
    barrelScale = vec2(1.0) - (CURVATURE_DISTORTION * 0.23000000417232513427734375);
    highp vec2 texSize = vec2(textureSize(Source, 0));
    highp vec2 texcoord = vTexCoord;
    if (params.SHRINK > 0.0)
    {
        texcoord.x -= 0.5;
        texcoord.x *= (1.0 + params.SHRINK);
        texcoord.x += 0.5;
    }
    highp vec2 param = texcoord;
    highp vec2 _651 = Distort(param);
    texcoord = _651;
    if (texcoord.x < 0.0)
    {
        FragColor = vec4(0.0);
        return;
    }
    highp vec2 fragCoord = texcoord * params.OutputSize.xy;
    highp vec2 factor = texSize / params.OutputSize.xy;
    highp vec2 param_1 = fragCoord;
    highp vec2 _676 = Jitter(param_1);
    fragCoord = _676;
    highp float param_2 = fragCoord.y;
    highp float param_3 = factor.y;
    highp float yCoord = YCoord(param_2, param_3);
    highp float param_4 = fragCoord.x;
    highp float param_5 = factor.x;
    highp vec3 xCoords = XCoords(param_4, param_5);
    highp vec2 coord_r = vec2(xCoords.x / texSize.x, texcoord.y);
    highp vec2 coord_g = vec2(xCoords.y, yCoord) / texSize;
    highp vec2 coord_b = vec2(xCoords.z, yCoord) / texSize;
    highp vec2 param_6 = coord_r;
    highp vec2 param_7 = coord_g;
    highp vec2 param_8 = coord_b;
    FragColor = textureSubpixelScaling(param_6, param_7, param_8);
    highp vec4 param_9 = FragColor;
    highp vec2 param_10 = fragCoord;
    FragColor = AddNoise(param_9, param_10);
    highp vec4 param_11 = FragColor;
    highp vec2 param_12 = coord_r;
    highp vec2 param_13 = coord_g;
    highp vec2 param_14 = coord_b;
    highp vec4 _736 = AddScanlines(param_11, param_12, param_13, param_14);
    FragColor = _736;
    highp vec4 param_15 = FragColor;
    highp vec2 param_16 = gl_FragCoord.xy;
    highp vec4 _744 = AddGrid(param_15, param_16);
    FragColor = _744;
    FragColor.w = 1.0;
}

