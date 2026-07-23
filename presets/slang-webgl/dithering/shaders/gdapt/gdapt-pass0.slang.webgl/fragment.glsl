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
    highp float MODE;
    highp float PWR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 t1;
layout(location = 0) out highp vec4 FragColor;

highp float eq(highp vec3 A, highp vec3 B)
{
    highp vec3 diff = A - B;
    highp float ravg = (A.x + B.x) * 0.5;
    diff *= (diff * vec3(2.0 + ravg, 4.0, 3.0 - ravg));
    return pow(smoothstep(3.0, 0.0, sqrt((diff.x + diff.y) + diff.z)), params.PWR);
}

void main()
{
    highp vec3 C = texture(Source, vTexCoord + (vec2(0.0) * t1)).xyz;
    highp vec3 L = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * t1)).xyz;
    highp vec3 R = texture(Source, vTexCoord + (vec2(1.0, 0.0) * t1)).xyz;
    highp float tag = 0.0;
    if (params.MODE > 0.5)
    {
        tag = float(all(equal(L, R)) && any(notEqual(C, L)));
    }
    else
    {
        highp vec3 param = L;
        highp vec3 param_1 = R;
        tag = clamp(dot(normalize(C - L), normalize(C - R)), 0.0, 1.0) * eq(param, param_1);
    }
    FragColor = vec4(C, tag);
}

