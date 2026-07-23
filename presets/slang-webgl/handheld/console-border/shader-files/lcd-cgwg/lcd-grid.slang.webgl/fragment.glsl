#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float video_scale;
    highp float PAR;
    highp float GRID_STRENGTH;
    highp float gamma;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 middle;
highp vec2 screen_scale;
highp vec2 screen_ratio;

highp float intsmear_func(highp float z)
{
    highp float z2 = z * z;
    highp float z4 = z2 * z2;
    highp float z8 = z4 * z4;
    return (((((z - ((0.666666686534881591796875 * z) * z2)) - ((0.20000000298023223876953125 * z) * z4)) + (((0.571428596973419189453125 * z) * z2) * z4)) - ((0.111111111938953399658203125 * z) * z8)) - (((0.181818187236785888671875 * z) * z2) * z8)) + (((0.076923079788684844970703125 * z) * z4) * z8);
}

highp float intsmear(highp float x, highp float dx)
{
    highp float zl = clamp((x - dx) / 1.5, -1.0, 1.0);
    highp float zh = clamp((x + dx) / 1.5, -1.0, 1.0);
    highp float param = zh;
    highp float param_1 = zl;
    return (1.5 * (intsmear_func(param) - intsmear_func(param_1))) / (2.0 * dx);
}

void main()
{
    middle = vec2(0.5);
    screen_scale = vec2(global.PAR, 1.0) * global.video_scale;
    screen_ratio = (global.OutputSize.xy * global.SourceSize.zw) / screen_scale;
    bool _147 = abs(vTexCoord.x - 0.5) < 0.5;
    bool _156;
    if (_147)
    {
        _156 = abs(vTexCoord.y - 0.5) < 0.5;
    }
    else
    {
        _156 = _147;
    }
    if (_156)
    {
        highp vec2 texelSize = global.SourceSize.zw;
        highp vec2 subtexelSize = texelSize / vec2(3.0, 1.0);
        highp vec2 range = global.SourceSize.zw / screen_scale;
        highp float left = vTexCoord.x - (texelSize.x * 0.5);
        highp float top = vTexCoord.y + range.y;
        highp float right = vTexCoord.x + (texelSize.x * 0.5);
        highp float bottom = vTexCoord.y - range.y;
        highp float subpix = mod((vTexCoord.x / subtexelSize.x) + 1.5, 3.0);
        highp float rsubpix = range.x / subtexelSize.x;
        highp float param = subpix + 1.0;
        highp float param_1 = rsubpix;
        highp float param_2 = subpix;
        highp float param_3 = rsubpix;
        highp float param_4 = subpix - 1.0;
        highp float param_5 = rsubpix;
        highp vec4 lcol = vec4(intsmear(param, param_1), intsmear(param_2, param_3), intsmear(param_4, param_5), 0.0);
        highp float param_6 = subpix - 2.0;
        highp float param_7 = rsubpix;
        highp float param_8 = subpix - 3.0;
        highp float param_9 = rsubpix;
        highp float param_10 = subpix - 4.0;
        highp float param_11 = rsubpix;
        highp vec4 rcol = vec4(intsmear(param_6, param_7), intsmear(param_8, param_9), intsmear(param_10, param_11), 0.0);
        highp vec4 topLeftColor = pow(texture(Source, (floor(vec2(left, top) / texelSize) + vec2(0.5)) * texelSize), vec4(global.gamma)) * lcol;
        highp vec4 bottomRightColor = pow(texture(Source, (floor(vec2(right, bottom) / texelSize) + vec2(0.5)) * texelSize), vec4(global.gamma)) * rcol;
        highp vec4 bottomLeftColor = pow(texture(Source, (floor(vec2(left, bottom) / texelSize) + vec2(0.5)) * texelSize), vec4(global.gamma)) * lcol;
        highp vec4 topRightColor = pow(texture(Source, (floor(vec2(right, top) / texelSize) + vec2(0.5)) * texelSize), vec4(global.gamma)) * rcol;
        highp vec2 border = floor((vTexCoord / subtexelSize) + vec2(0.5));
        highp vec2 bordert = clamp((border + vec2(0.0, global.GRID_STRENGTH)) * subtexelSize, vec2(left, bottom), vec2(right, top));
        highp vec2 borderb = clamp((border + vec2(0.0, -global.GRID_STRENGTH)) * subtexelSize, vec2(left, bottom), vec2(right, top));
        highp float totalArea = 2.0 * range.y;
        highp vec4 averageColor = topLeftColor * ((top - bordert.y) / totalArea);
        averageColor += (bottomRightColor * ((borderb.y - bottom) / totalArea));
        averageColor += (bottomLeftColor * ((borderb.y - bottom) / totalArea));
        averageColor += (topRightColor * ((top - bordert.y) / totalArea));
        FragColor = pow(averageColor, vec4(1.0 / global.gamma));
    }
    else
    {
        FragColor = vec4(0.0);
    }
}

