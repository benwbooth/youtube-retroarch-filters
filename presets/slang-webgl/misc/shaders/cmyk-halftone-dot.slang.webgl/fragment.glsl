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
    highp float frequency;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp mat2 rotation_matrix = mat2(vec2(0.7070000171661376953125), vec2(-0.7070000171661376953125, 0.7070000171661376953125));
    highp vec2 st2 = vTexCoord * rotation_matrix;
    highp vec2 nearest = (fract(st2 * params.frequency) * 2.0) - vec2(1.0);
    highp float dist = length(nearest);
    highp vec3 texcolor = texture(Source, vTexCoord).xyz;
    highp vec3 black = texcolor;
    highp vec3 _63 = vec3(1.0) - texcolor;
    highp vec4 cmyk;
    cmyk.x = _63.x;
    cmyk.y = _63.y;
    cmyk.z = _63.z;
    cmyk.w = min(cmyk.x, min(cmyk.y, cmyk.z));
    highp mat2 k_matrix = mat2(vec2(0.7070000171661376953125), vec2(-0.7070000171661376953125, 0.7070000171661376953125));
    highp vec2 Kst = (vTexCoord * k_matrix) * params.frequency;
    highp vec2 Kuv = (fract(Kst) * 2.0) - vec2(1.0);
    highp float k = step(0.0, sqrt(cmyk.w) - length(Kuv));
    highp mat2 c_matrix = mat2(vec2(0.966000020503997802734375, 0.259000003337860107421875), vec2(-0.259000003337860107421875, 0.966000020503997802734375));
    highp vec2 Cst = (vTexCoord * c_matrix) * params.frequency;
    highp vec2 Cuv = (fract(Cst) * 2.0) - vec2(1.0);
    highp float c = step(0.0, sqrt(cmyk.x) - length(Cuv));
    highp mat2 m_matrix = mat2(vec2(0.966000020503997802734375, -0.259000003337860107421875), vec2(0.259000003337860107421875, 0.966000020503997802734375));
    highp vec2 Mst = (vTexCoord * m_matrix) * params.frequency;
    highp vec2 Muv = (fract(Mst) * 2.0) - vec2(1.0);
    highp float m = step(0.0, sqrt(cmyk.y) - length(Muv));
    highp vec2 Yst = vTexCoord * params.frequency;
    highp vec2 Yuv = (fract(Yst) * 2.0) - vec2(1.0);
    highp float y = step(0.0, sqrt(cmyk.z) - length(Yuv));
    highp vec3 rgbscreen = vec3(1.0) - vec3(c, m, y);
    rgbscreen = mix(rgbscreen, black, vec3(k));
    highp float afwidth = (2.0 * params.frequency) * length(params.OutputSize.zw);
    highp float blend = smoothstep(0.0, 1.0, afwidth);
    highp vec4 color = vec4(mix(rgbscreen, texcolor, vec3(blend)), 1.0);
    bvec4 _228 = bvec4(max(texcolor.x, max(texcolor.y, texcolor.z)) < 0.00999999977648258209228515625);
    color = vec4(_228.x ? vec4(0.0).x : color.x, _228.y ? vec4(0.0).y : color.y, _228.z ? vec4(0.0).z : color.z, _228.w ? vec4(0.0).w : color.w);
    FragColor = color;
}

