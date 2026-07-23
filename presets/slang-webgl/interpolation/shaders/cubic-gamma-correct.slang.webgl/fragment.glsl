#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void weights(out highp vec4 x, out highp vec4 y, highp vec2 t)
{
    highp vec2 t2 = t * t;
    highp vec2 t3 = t2 * t;
    highp vec4 xs = vec4(1.0, t.x, t2.x, t3.x);
    highp vec4 ys = vec4(1.0, t.y, t2.y, t3.y);
    x = vec4(dot(xs, vec4(0.0, -0.5, 1.0, -0.5)), dot(xs, vec4(1.0, 0.0, -2.5, 1.5)), dot(xs, vec4(0.0, 0.5, 2.0, -1.5)), dot(xs, vec4(0.0, 0.0, -0.5, 0.5)));
    y = vec4(dot(ys, vec4(0.0, -0.5, 1.0, -0.5)), dot(ys, vec4(1.0, 0.0, -2.5, 1.5)), dot(ys, vec4(0.0, 0.5, 2.0, -1.5)), dot(ys, vec4(0.0, 0.0, -0.5, 0.5)));
}

void main()
{
    highp vec2 uv = (vTexCoord * global.SourceSize.xy) - vec2(0.5);
    highp vec2 texel = floor(uv);
    highp vec2 tex = (texel + vec2(0.5)) * global.SourceSize.zw;
    highp vec2 phase = uv - texel;
    highp vec2 param_2 = phase;
    highp vec4 param;
    highp vec4 param_1;
    weights(param, param_1, param_2);
    highp vec4 x = param;
    highp vec4 y = param_1;
    highp vec4 row = x * y.x;
    highp vec3 color = textureLodOffset(Source, tex, 0.0, ivec2(-1)).xyz * row.x;
    color += (textureLodOffset(Source, tex, 0.0, ivec2(0, -1)).xyz * row.y);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(1, -1)).xyz * row.z);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(2, -1)).xyz * row.w);
    row = x * y.y;
    color += (textureLodOffset(Source, tex, 0.0, ivec2(-1, 0)).xyz * row.x);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(0)).xyz * row.y);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(1, 0)).xyz * row.z);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(2, 0)).xyz * row.w);
    row = x * y.z;
    color += (textureLodOffset(Source, tex, 0.0, ivec2(-1, 1)).xyz * row.x);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(0, 1)).xyz * row.y);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(1)).xyz * row.z);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(2, 1)).xyz * row.w);
    row = x * y.w;
    color += (textureLodOffset(Source, tex, 0.0, ivec2(-1, 2)).xyz * row.x);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(0, 2)).xyz * row.y);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(1, 2)).xyz * row.z);
    color += (textureLodOffset(Source, tex, 0.0, ivec2(2)).xyz * row.w);
    color = sqrt(clamp(color, vec3(0.0), vec3(1.0)));
    FragColor = vec4(color, 1.0);
}

