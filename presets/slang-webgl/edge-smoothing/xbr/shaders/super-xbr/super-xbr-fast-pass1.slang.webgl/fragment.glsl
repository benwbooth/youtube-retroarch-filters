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

uniform highp sampler2D XbrSource;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float df(highp float A, highp float B)
{
    return abs(A - B);
}

highp float d_wd(highp float wp1, highp float wp2, highp float wp3, highp float wp4, highp float wp5, highp float wp6, highp float b0, highp float b1, highp float c0, highp float c1, highp float c2, highp float d0, highp float d1, highp float d2, highp float d3, highp float e1, highp float e2, highp float e3, highp float f2, highp float f3)
{
    highp float param = c1;
    highp float param_1 = c2;
    highp float param_2 = c1;
    highp float param_3 = c0;
    highp float param_4 = e2;
    highp float param_5 = e1;
    highp float param_6 = e2;
    highp float param_7 = e3;
    highp float param_8 = d2;
    highp float param_9 = d3;
    highp float param_10 = d0;
    highp float param_11 = d1;
    highp float param_12 = d1;
    highp float param_13 = d3;
    highp float param_14 = d0;
    highp float param_15 = d2;
    highp float param_16 = d1;
    highp float param_17 = d2;
    highp float param_18 = c0;
    highp float param_19 = c2;
    highp float param_20 = e1;
    highp float param_21 = e3;
    highp float param_22 = b0;
    highp float param_23 = b1;
    highp float param_24 = f2;
    highp float param_25 = f3;
    return (((((wp1 * (((df(param, param_1) + df(param_2, param_3)) + df(param_4, param_5)) + df(param_6, param_7))) + (wp2 * (df(param_8, param_9) + df(param_10, param_11)))) + (wp3 * (df(param_12, param_13) + df(param_14, param_15)))) + (wp4 * df(param_16, param_17))) + (wp5 * (df(param_18, param_19) + df(param_20, param_21)))) + (wp6 * (df(param_22, param_23) + df(param_24, param_25)));
}

highp vec3 min4(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d)
{
    return min(a, min(b, min(c, d)));
}

highp vec3 max4(highp vec3 a, highp vec3 b, highp vec3 c, highp vec3 d)
{
    return max(a, max(b, max(c, d)));
}

highp float RGBtoYUV(highp vec3 color)
{
    return dot(color, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

void main()
{
    highp vec2 fp = fract(vTexCoord * params.SourceSize.xy);
    highp vec2 dir = fp - vec2(0.5);
    if ((dir.x * dir.y) > 0.0)
    {
        FragColor = mix(texture(XbrSource, vTexCoord), texture(Source, vTexCoord), vec4(step(0.0, dir.x)));
    }
    else
    {
        highp vec2 _237;
        if (fp.x > 0.5)
        {
            _237 = vec2(0.5 / params.SourceSize.x, 0.0);
        }
        else
        {
            _237 = vec2(0.0, 0.5 / params.SourceSize.y);
        }
        highp vec2 g1 = _237;
        highp vec2 _255;
        if (fp.x > 0.5)
        {
            _255 = vec2(0.0, 0.5 / params.SourceSize.y);
        }
        else
        {
            _255 = vec2(0.5 / params.SourceSize.x, 0.0);
        }
        highp vec2 g2 = _255;
        highp vec4 P0_ = texture(XbrSource, vTexCoord - (g1 * 3.0));
        highp vec3 P0 = P0_.xyz;
        highp float p0 = P0_.w;
        highp vec4 P1_ = texture(Source, vTexCoord - (g2 * 3.0));
        highp vec3 P1 = P1_.xyz;
        highp float p1 = P1_.w;
        highp vec4 P2_ = texture(Source, vTexCoord + (g2 * 3.0));
        highp vec3 P2 = P2_.xyz;
        highp float p2 = P2_.w;
        highp vec4 P3_ = texture(XbrSource, vTexCoord + (g1 * 3.0));
        highp vec3 P3 = P3_.xyz;
        highp float p3 = P3_.w;
        highp vec4 B_ = texture(Source, (vTexCoord - (g1 * 2.0)) - g2);
        highp vec3 B = B_.xyz;
        highp float b = B_.w;
        highp vec4 C_ = texture(XbrSource, (vTexCoord - g1) - (g2 * 2.0));
        highp vec3 C = C_.xyz;
        highp float c = C_.w;
        highp vec4 D_ = texture(Source, (vTexCoord - (g1 * 2.0)) + g2);
        highp vec3 D = D_.xyz;
        highp float d = D_.w;
        highp vec4 E_ = texture(XbrSource, vTexCoord - g1);
        highp vec3 E = E_.xyz;
        highp float e = E_.w;
        highp vec4 F_ = texture(Source, vTexCoord - g2);
        highp vec3 F = F_.xyz;
        highp float f = F_.w;
        highp vec4 G_ = texture(XbrSource, (vTexCoord - g1) + (g2 * 2.0));
        highp vec3 G = G_.xyz;
        highp float g = G_.w;
        highp vec4 H_ = texture(Source, vTexCoord + g2);
        highp vec3 H = H_.xyz;
        highp float h = H_.w;
        highp vec4 I_ = texture(XbrSource, vTexCoord + g1);
        highp vec3 I = I_.xyz;
        highp float i = I_.w;
        highp vec4 F4_ = texture(XbrSource, (vTexCoord + g1) - (g2 * 2.0));
        highp vec3 F4 = F4_.xyz;
        highp float f4 = F4_.w;
        highp vec4 I4_ = texture(Source, (vTexCoord + (g1 * 2.0)) - g2);
        highp vec3 I4 = I4_.xyz;
        highp float i4 = I4_.w;
        highp vec4 H5_ = texture(XbrSource, (vTexCoord + g1) + (g2 * 2.0));
        highp vec3 H5 = H5_.xyz;
        highp float h5 = H5_.w;
        highp vec4 I5_ = texture(Source, (vTexCoord + (g1 * 2.0)) + g2);
        highp vec3 I5 = I5_.xyz;
        highp float i5 = I5_.w;
        highp float param = 1.0;
        highp float param_1 = 0.0;
        highp float param_2 = 0.0;
        highp float param_3 = 4.0;
        highp float param_4 = 0.0;
        highp float param_5 = 1.0;
        highp float param_6 = d;
        highp float param_7 = b;
        highp float param_8 = g;
        highp float param_9 = e;
        highp float param_10 = c;
        highp float param_11 = p2;
        highp float param_12 = h;
        highp float param_13 = f;
        highp float param_14 = p1;
        highp float param_15 = h5;
        highp float param_16 = i;
        highp float param_17 = f4;
        highp float param_18 = i5;
        highp float param_19 = i4;
        highp float param_20 = 1.0;
        highp float param_21 = 0.0;
        highp float param_22 = 0.0;
        highp float param_23 = 4.0;
        highp float param_24 = 0.0;
        highp float param_25 = 1.0;
        highp float param_26 = c;
        highp float param_27 = f4;
        highp float param_28 = b;
        highp float param_29 = f;
        highp float param_30 = i4;
        highp float param_31 = p0;
        highp float param_32 = e;
        highp float param_33 = i;
        highp float param_34 = p3;
        highp float param_35 = d;
        highp float param_36 = h;
        highp float param_37 = i5;
        highp float param_38 = g;
        highp float param_39 = h5;
        highp float d_edge = d_wd(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15, param_16, param_17, param_18, param_19) - d_wd(param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33, param_34, param_35, param_36, param_37, param_38, param_39);
        highp float limits = 9.9999999747524270787835121154785e-07;
        highp vec4 fw = vec4(-0.0, 0.5, 0.5, -0.0);
        highp vec3 c1 = mat4x3(vec3(P2), vec3(H), vec3(F), vec3(P1)) * fw;
        highp vec3 c2 = mat4x3(vec3(P0), vec3(E), vec3(I), vec3(P3)) * fw;
        highp vec3 _623;
        if (d_edge == 0.0)
        {
            _623 = (c1 + c2) * 0.5;
        }
        else
        {
            _623 = mix(c1, c2, vec3(smoothstep(-limits, limits, d_edge)));
        }
        highp vec3 color = _623;
        highp vec3 param_40 = E;
        highp vec3 param_41 = F;
        highp vec3 param_42 = H;
        highp vec3 param_43 = I;
        highp vec3 min_sample = min4(param_40, param_41, param_42, param_43);
        highp vec3 param_44 = E;
        highp vec3 param_45 = F;
        highp vec3 param_46 = H;
        highp vec3 param_47 = I;
        highp vec3 max_sample = max4(param_44, param_45, param_46, param_47);
        color = clamp(color, min_sample, max_sample);
        highp vec3 param_48 = color;
        FragColor = vec4(color, RGBtoYUV(param_48));
    }
}

