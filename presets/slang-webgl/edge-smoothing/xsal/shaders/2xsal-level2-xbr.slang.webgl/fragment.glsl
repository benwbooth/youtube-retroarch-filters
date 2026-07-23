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
    highp float AAOFFSET;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texsize = params.SourceSize.xy;
    highp float dx = params.AAOFFSET / texsize.x;
    highp float dy = params.AAOFFSET / texsize.y;
    highp vec3 dt = vec3(1.0);
    highp vec4 yx = vec4(dx, dy, -dx, -dy);
    highp vec4 xh = yx * vec4(3.0, 1.0, 3.0, 1.0);
    highp vec4 yv = yx * vec4(1.0, 3.0, 1.0, 3.0);
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 s00 = texture(Source, vTexCoord + yx.zw).xyz;
    highp vec3 s20 = texture(Source, vTexCoord + yx.xw).xyz;
    highp vec3 s22 = texture(Source, vTexCoord + yx.xy).xyz;
    highp vec3 s02 = texture(Source, vTexCoord + yx.zy).xyz;
    highp vec3 h00 = texture(Source, vTexCoord + xh.zw).xyz;
    highp vec3 h20 = texture(Source, vTexCoord + xh.xw).xyz;
    highp vec3 h22 = texture(Source, vTexCoord + xh.xy).xyz;
    highp vec3 h02 = texture(Source, vTexCoord + xh.zy).xyz;
    highp vec3 v00 = texture(Source, vTexCoord + yv.zw).xyz;
    highp vec3 v20 = texture(Source, vTexCoord + yv.xw).xyz;
    highp vec3 v22 = texture(Source, vTexCoord + yv.xy).xyz;
    highp vec3 v02 = texture(Source, vTexCoord + yv.zy).xyz;
    highp float m1 = 1.0 / (dot(abs(s00 - s22), dt) + 9.9999997473787516355514526367188e-06);
    highp float m2 = 1.0 / (dot(abs(s02 - s20), dt) + 9.9999997473787516355514526367188e-06);
    highp float h1 = 1.0 / (dot(abs(s00 - h22), dt) + 9.9999997473787516355514526367188e-06);
    highp float h2 = 1.0 / (dot(abs(s02 - h20), dt) + 9.9999997473787516355514526367188e-06);
    highp float h3 = 1.0 / (dot(abs(h00 - s22), dt) + 9.9999997473787516355514526367188e-06);
    highp float h4 = 1.0 / (dot(abs(h02 - s20), dt) + 9.9999997473787516355514526367188e-06);
    highp float v1 = 1.0 / (dot(abs(s00 - v22), dt) + 9.9999997473787516355514526367188e-06);
    highp float v2 = 1.0 / (dot(abs(s02 - v20), dt) + 9.9999997473787516355514526367188e-06);
    highp float v3 = 1.0 / (dot(abs(v00 - s22), dt) + 9.9999997473787516355514526367188e-06);
    highp float v4 = 1.0 / (dot(abs(v02 - s20), dt) + 9.9999997473787516355514526367188e-06);
    highp vec3 t1 = ((((s00 + s22) * m1) + ((s02 + s20) * m2)) * 0.5) / vec3(m1 + m2);
    highp vec3 t2 = ((((((s00 + h22) * h1) + ((s02 + h20) * h2)) + ((h00 + s22) * h3)) + ((h02 + s20) * h4)) * 0.5) / vec3(((h1 + h2) + h3) + h4);
    highp vec3 t3 = ((((((s00 + v22) * v1) + ((s02 + v20) * v2)) + ((v00 + s22) * v3)) + ((v02 + s20) * v4)) * 0.5) / vec3(((v1 + v2) + v3) + v4);
    highp float k1 = 1.0 / (dot(abs(t1 - c11), dt) + 9.9999997473787516355514526367188e-06);
    highp float k2 = 1.0 / (dot(abs(t2 - c11), dt) + 9.9999997473787516355514526367188e-06);
    highp float k3 = 1.0 / (dot(abs(t3 - c11), dt) + 9.9999997473787516355514526367188e-06);
    FragColor = vec4((((t1 * k1) + (t2 * k2)) + (t3 * k3)) / vec3((k1 + k2) + k3), 1.0);
}

