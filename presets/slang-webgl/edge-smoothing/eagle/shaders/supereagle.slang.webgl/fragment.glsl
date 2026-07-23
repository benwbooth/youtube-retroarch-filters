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
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
in highp vec4 t6;
in highp vec4 t7;
in highp vec4 t8;
layout(location = 0) out highp vec4 FragColor;
highp vec3 dtt;

highp float reduce(highp vec3 color)
{
    return dot(color, dtt);
}

int GET_RESULT(highp float A, highp float B, highp float C, highp float D)
{
    int x = 0;
    int y = 0;
    int r = 0;
    if (A == C)
    {
        x++;
    }
    else
    {
        if (B == C)
        {
            y++;
        }
    }
    if (A == D)
    {
        x++;
    }
    else
    {
        if (B == D)
        {
            y++;
        }
    }
    if (x <= 1)
    {
        r++;
    }
    if (y <= 1)
    {
        r--;
    }
    return r;
}

void main()
{
    dtt = vec3(65536.0, 255.0, 1.0);
    highp vec2 fp = fract(vTexCoord * global.SourceSize.xy);
    highp vec3 C0 = texture(Source, t1.xy).xyz;
    highp vec3 C1 = texture(Source, t1.zw).xyz;
    highp vec3 C2 = texture(Source, t2.xy).xyz;
    highp vec3 D3 = texture(Source, t2.zw).xyz;
    highp vec3 C3 = texture(Source, t3.xy).xyz;
    highp vec3 C4 = texture(Source, vTexCoord).xyz;
    highp vec3 C5 = texture(Source, t3.zw).xyz;
    highp vec3 D4 = texture(Source, t4.xy).xyz;
    highp vec3 C6 = texture(Source, t4.zw).xyz;
    highp vec3 C7 = texture(Source, t5.xy).xyz;
    highp vec3 C8 = texture(Source, t5.zw).xyz;
    highp vec3 D5 = texture(Source, t6.xy).xyz;
    highp vec3 D0 = texture(Source, t6.zw).xyz;
    highp vec3 D1 = texture(Source, t7.xy).xyz;
    highp vec3 D2 = texture(Source, t7.zw).xyz;
    highp vec3 D6 = texture(Source, t8.xy).xyz;
    highp vec3 param = C0;
    highp float c0 = reduce(param);
    highp vec3 param_1 = C1;
    highp float c1 = reduce(param_1);
    highp vec3 param_2 = C2;
    highp float c2 = reduce(param_2);
    highp vec3 param_3 = C3;
    highp float c3 = reduce(param_3);
    highp vec3 param_4 = C4;
    highp float c4 = reduce(param_4);
    highp vec3 param_5 = C5;
    highp float c5 = reduce(param_5);
    highp vec3 param_6 = C6;
    highp float c6 = reduce(param_6);
    highp vec3 param_7 = C7;
    highp float c7 = reduce(param_7);
    highp vec3 param_8 = C8;
    highp float c8 = reduce(param_8);
    highp vec3 param_9 = D0;
    highp float d0 = reduce(param_9);
    highp vec3 param_10 = D1;
    highp float d1 = reduce(param_10);
    highp vec3 param_11 = D2;
    highp float d2 = reduce(param_11);
    highp vec3 param_12 = D3;
    highp float d3 = reduce(param_12);
    highp vec3 param_13 = D4;
    highp float d4 = reduce(param_13);
    highp vec3 param_14 = D5;
    highp float d5 = reduce(param_14);
    highp vec3 param_15 = D6;
    highp float d6 = reduce(param_15);
    highp vec3 p01;
    highp vec3 p10;
    highp vec3 p00;
    highp vec3 p11;
    if (c4 != c8)
    {
        if (c7 == c5)
        {
            p10 = C7;
            p01 = C7;
            if ((c6 == c7) || (c5 == c2))
            {
                p00 = ((C7 * 3.0) + C4) * 0.25;
            }
            else
            {
                p00 = (C4 + C5) * 0.5;
            }
            if ((c5 == d4) || (c7 == d1))
            {
                p11 = ((C7 * 3.0) + C8) * 0.25;
            }
            else
            {
                p11 = (C7 + C8) * 0.5;
            }
        }
        else
        {
            p11 = (((C8 * 6.0) + C7) + C5) * 0.125;
            p00 = (((C4 * 6.0) + C7) + C5) * 0.125;
            p10 = (((C7 * 6.0) + C4) + C8) * 0.125;
            p01 = (((C5 * 6.0) + C4) + C8) * 0.125;
        }
    }
    else
    {
        if (c7 != c5)
        {
            p00 = C4;
            p11 = C4;
            if ((c1 == c4) || (c8 == d5))
            {
                p01 = ((C4 * 3.0) + C5) * 0.25;
            }
            else
            {
                p01 = (C4 + C5) * 0.5;
            }
            if ((c8 == d2) || (c3 == c4))
            {
                p10 = ((C4 * 3.0) + C7) * 0.25;
            }
            else
            {
                p10 = (C7 + C8) * 0.5;
            }
        }
        else
        {
            int r = 0;
            highp float param_16 = c5;
            highp float param_17 = c4;
            highp float param_18 = c6;
            highp float param_19 = d1;
            r += GET_RESULT(param_16, param_17, param_18, param_19);
            highp float param_20 = c5;
            highp float param_21 = c4;
            highp float param_22 = c3;
            highp float param_23 = c1;
            r += GET_RESULT(param_20, param_21, param_22, param_23);
            highp float param_24 = c5;
            highp float param_25 = c4;
            highp float param_26 = d2;
            highp float param_27 = d5;
            r += GET_RESULT(param_24, param_25, param_26, param_27);
            highp float param_28 = c5;
            highp float param_29 = c4;
            highp float param_30 = c2;
            highp float param_31 = d4;
            r += GET_RESULT(param_28, param_29, param_30, param_31);
            if (r > 0)
            {
                p10 = C7;
                p01 = C7;
                highp vec3 _461 = (C4 + C5) * 0.5;
                p11 = _461;
                p00 = _461;
            }
            else
            {
                if (r < 0)
                {
                    p00 = C4;
                    p11 = C4;
                    highp vec3 _471 = (C4 + C5) * 0.5;
                    p10 = _471;
                    p01 = _471;
                }
                else
                {
                    p00 = C4;
                    p11 = C4;
                    p10 = C7;
                    p01 = C7;
                }
            }
        }
    }
    highp vec3 _480;
    if (fp.x < 0.5)
    {
        bvec3 _490 = bvec3(fp.y < 0.5);
        _480 = vec3(_490.x ? p00.x : p10.x, _490.y ? p00.y : p10.y, _490.z ? p00.z : p10.z);
    }
    else
    {
        bvec3 _498 = bvec3(fp.y < 0.5);
        _480 = vec3(_498.x ? p01.x : p11.x, _498.y ? p01.y : p11.y, _498.z ? p01.z : p11.z);
    }
    p10 = _480;
    FragColor = vec4(p10, 1.0);
}

