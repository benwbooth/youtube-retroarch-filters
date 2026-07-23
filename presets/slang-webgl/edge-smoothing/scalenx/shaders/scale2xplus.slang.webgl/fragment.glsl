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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 texCoord;
in highp vec4 t1;
in highp vec4 t2;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 fp = fract(texCoord * params.SourceSize.xy);
    highp vec3 B = texture(Source, t1.xy).xyz;
    highp vec3 D = texture(Source, t1.zw).xyz;
    highp vec3 E = texture(Source, texCoord).xyz;
    highp vec3 F = texture(Source, t2.xy).xyz;
    highp vec3 H = texture(Source, t2.zw).xyz;
    bvec3 _83 = bvec3((all(equal(D, B)) && any(notEqual(B, H))) && any(notEqual(D, F)));
    highp vec3 E0 = vec3(_83.x ? D.x : E.x, _83.y ? D.y : E.y, _83.z ? D.z : E.z);
    bvec3 _102 = bvec3((all(equal(B, F)) && any(notEqual(B, H))) && any(notEqual(D, F)));
    highp vec3 E1 = vec3(_102.x ? F.x : E.x, _102.y ? F.y : E.y, _102.z ? F.z : E.z);
    bvec3 _121 = bvec3((all(equal(D, H)) && any(notEqual(B, H))) && any(notEqual(D, F)));
    highp vec3 E2 = vec3(_121.x ? D.x : E.x, _121.y ? D.y : E.y, _121.z ? D.z : E.z);
    bvec3 _140 = bvec3((all(equal(H, F)) && any(notEqual(B, H))) && any(notEqual(D, F)));
    highp vec3 E3 = vec3(_140.x ? F.x : E.x, _140.y ? F.y : E.y, _140.z ? F.z : E.z);
    FragColor = vec4((((E3 * fp.x) + (E2 * (1.0 - fp.x))) * fp.y) + (((E1 * fp.x) + (E0 * (1.0 - fp.x))) * (1.0 - fp.y)), 1.0);
}

