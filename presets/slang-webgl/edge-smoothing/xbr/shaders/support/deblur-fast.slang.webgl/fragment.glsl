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
    highp float OFFSET_F;
    highp float DEBLUR_F;
    highp float SMART_F;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 weight(highp vec3 c1, highp vec3 c2)
{
    return vec3(clamp(params.DEBLUR_F * max(dot(c1, vec3(0.2626999914646148681640625, 0.677999973297119140625, 0.0593000017106533050537109375)), dot(c2, vec3(0.2626999914646148681640625, 0.677999973297119140625, 0.0593000017106533050537109375))), 2.0 - params.SMART_F, 10.0));
}

void main()
{
    highp vec3 A = texture(Source, t1.xw).xyz;
    highp vec3 B = texture(Source, t1.yw).xyz;
    highp vec3 C = texture(Source, t1.zw).xyz;
    highp vec3 D = texture(Source, t2.xw).xyz;
    highp vec3 E = texture(Source, t2.yw).xyz;
    highp vec3 F = texture(Source, t2.zw).xyz;
    highp vec3 G = texture(Source, t3.xw).xyz;
    highp vec3 H = texture(Source, t3.yw).xyz;
    highp vec3 I = texture(Source, t3.zw).xyz;
    highp vec3 mn1 = min(A, min(B, C));
    highp vec3 mn2 = min(D, min(E, F));
    highp vec3 mn3 = min(G, min(H, I));
    highp vec3 mx1 = max(A, max(B, C));
    highp vec3 mx2 = max(D, max(E, F));
    highp vec3 mx3 = max(G, max(H, I));
    highp vec3 Cmin = min(mn1, min(mn2, mn3));
    highp vec3 Cmax = max(mx1, max(mx2, mx3));
    highp vec3 Dmin = abs(E - Cmin) + vec3(9.9999997473787516355514526367188e-05);
    highp vec3 Dmax = abs(E - Cmax) + vec3(9.9999997473787516355514526367188e-05);
    highp vec3 param = Dmin;
    highp vec3 param_1 = Dmax;
    highp vec3 vexp = weight(param, param_1);
    Dmin = pow(Dmin, vexp);
    Dmax = pow(Dmax, vexp);
    highp vec3 color = ((Dmin * Cmax) + (Dmax * Cmin)) / (Dmin + Dmax);
    FragColor = vec4(color, 1.0);
}

