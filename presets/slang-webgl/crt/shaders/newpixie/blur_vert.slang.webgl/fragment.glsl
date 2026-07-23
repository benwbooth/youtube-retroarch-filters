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
    highp float blur_y;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 blur;

void main()
{
    blur = vec2(0.0, params.blur_y) * params.OutputSize.zw;
    highp vec2 uv = vTexCoord;
    highp vec4 sum = texture(Source, uv) * 0.2270270287990570068359375;
    sum += (texture(Source, vec2(uv.x - (4.0 * blur.x), uv.y - (4.0 * blur.y))) * 0.01621621660888195037841796875);
    sum += (texture(Source, vec2(uv.x - (3.0 * blur.x), uv.y - (3.0 * blur.y))) * 0.0540540553629398345947265625);
    sum += (texture(Source, vec2(uv.x - (2.0 * blur.x), uv.y - (2.0 * blur.y))) * 0.12162162363529205322265625);
    sum += (texture(Source, vec2(uv.x - (1.0 * blur.x), uv.y - (1.0 * blur.y))) * 0.1945945918560028076171875);
    sum += (texture(Source, vec2(uv.x + (1.0 * blur.x), uv.y + (1.0 * blur.y))) * 0.1945945918560028076171875);
    sum += (texture(Source, vec2(uv.x + (2.0 * blur.x), uv.y + (2.0 * blur.y))) * 0.12162162363529205322265625);
    sum += (texture(Source, vec2(uv.x + (3.0 * blur.x), uv.y + (3.0 * blur.y))) * 0.0540540553629398345947265625);
    sum += (texture(Source, vec2(uv.x + (4.0 * blur.x), uv.y + (4.0 * blur.y))) * 0.01621621660888195037841796875);
    FragColor = sum;
}

