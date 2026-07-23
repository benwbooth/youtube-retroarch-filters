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
    highp float HORIZONTAL_BLUR;
    highp float VERTICAL_BLUR;
    highp float BLUR_OFFSET;
    highp float SUBPIXEL_SCALING;
    highp float BGR_LCD_PATTERN;
    highp float COLOUR_BLEEDING;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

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
    highp vec2 _87 = magnify(param, param_1);
    uv = _87;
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
    highp vec4 _201 = textureAABlur(param);
    highp vec2 param_1 = uvg;
    highp vec4 _206 = textureAABlur(param_1);
    highp vec2 param_2 = uvb;
    highp vec4 _211 = textureAABlur(param_2);
    return vec4(_201.x, _206.y, _211.z, 1.0);
}

void main()
{
    highp vec2 texSize = vec2(textureSize(Source, 0));
    highp vec2 texcoord = vTexCoord;
    highp vec2 fragCoord = texcoord * params.OutputSize.xy;
    highp vec2 factor = texSize / params.OutputSize.xy;
    if (params.SUBPIXEL_SCALING == 1.0)
    {
        highp float param = fragCoord.y;
        highp float param_1 = factor.y;
        highp float yCoord = YCoord(param, param_1);
        highp float param_2 = fragCoord.x;
        highp float param_3 = factor.x;
        highp vec3 xCoords = XCoords(param_2, param_3);
        highp vec2 coord_r = vec2(xCoords.x / texSize.x, texcoord.y);
        highp vec2 coord_g = vec2(xCoords.y, yCoord) / texSize;
        highp vec2 coord_b = vec2(xCoords.z, yCoord) / texSize;
        highp vec2 param_4 = coord_r;
        highp vec2 param_5 = coord_g;
        highp vec2 param_6 = coord_b;
        FragColor = textureSubpixelScaling(param_4, param_5, param_6);
    }
    else
    {
        highp vec2 coord = (fragCoord * factor) / texSize;
        highp vec2 param_7 = coord;
        highp vec4 _356 = textureAABlur(param_7);
        FragColor = _356;
    }
}

