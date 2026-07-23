#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float INTERPOLATE_IN_LINEAR_GAMMA;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texelSize = global.SourceSize.zw;
    highp vec2 range = vec2(abs(global.SourceSize.x / (global.OutputSize.x * global.SourceSize.x)), abs(global.SourceSize.y / (global.OutputSize.y * global.SourceSize.y)));
    range = (range / vec2(2.0)) * 0.999000012874603271484375;
    highp float left = vTexCoord.x - range.x;
    highp float top = vTexCoord.y + range.y;
    highp float right = vTexCoord.x + range.x;
    highp float bottom = vTexCoord.y - range.y;
    highp vec3 topLeftColor;
    highp vec3 bottomRightColor;
    highp vec3 bottomLeftColor;
    highp vec3 topRightColor;
    if (global.INTERPOLATE_IN_LINEAR_GAMMA > 0.5)
    {
        topLeftColor = pow(texture(Source, (floor(vec2(left, top) / texelSize) + vec2(0.5)) * texelSize).xyz, vec3(2.2000000476837158203125));
        bottomRightColor = pow(texture(Source, (floor(vec2(right, bottom) / texelSize) + vec2(0.5)) * texelSize).xyz, vec3(2.2000000476837158203125));
        bottomLeftColor = pow(texture(Source, (floor(vec2(left, bottom) / texelSize) + vec2(0.5)) * texelSize).xyz, vec3(2.2000000476837158203125));
        topRightColor = pow(texture(Source, (floor(vec2(right, top) / texelSize) + vec2(0.5)) * texelSize).xyz, vec3(2.2000000476837158203125));
    }
    else
    {
        topLeftColor = texture(Source, (floor(vec2(left, top) / texelSize) + vec2(0.5)) * texelSize).xyz;
        bottomRightColor = texture(Source, (floor(vec2(right, bottom) / texelSize) + vec2(0.5)) * texelSize).xyz;
        bottomLeftColor = texture(Source, (floor(vec2(left, bottom) / texelSize) + vec2(0.5)) * texelSize).xyz;
        topRightColor = texture(Source, (floor(vec2(right, top) / texelSize) + vec2(0.5)) * texelSize).xyz;
    }
    highp vec2 border = clamp(round(vTexCoord / texelSize) * texelSize, vec2(left, bottom), vec2(right, top));
    highp float totalArea = (4.0 * range.x) * range.y;
    highp vec3 averageColor = topLeftColor * (((border.x - left) * (top - border.y)) / totalArea);
    averageColor += (bottomRightColor * (((right - border.x) * (border.y - bottom)) / totalArea));
    averageColor += (bottomLeftColor * (((border.x - left) * (border.y - bottom)) / totalArea));
    averageColor += (topRightColor * (((right - border.x) * (top - border.y)) / totalArea));
    highp vec4 _296;
    if (global.INTERPOLATE_IN_LINEAR_GAMMA > 0.5)
    {
        _296 = vec4(pow(averageColor, vec3(0.4545454680919647216796875)), 1.0);
    }
    else
    {
        _296 = vec4(averageColor, 1.0);
    }
    FragColor = _296;
}

