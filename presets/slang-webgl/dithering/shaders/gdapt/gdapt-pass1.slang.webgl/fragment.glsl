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
    highp float STEPS;
    highp float DEBUG;
    highp float linear_gamma;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 t1;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 C = texture(Source, vTexCoord + (vec2(0.0) * t1));
    highp vec4 L = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * t1));
    highp vec4 R = texture(Source, vTexCoord + (vec2(1.0, 0.0) * t1));
    if (params.linear_gamma > 0.5)
    {
        highp vec4 _59 = C;
        highp vec3 _63 = pow(_59.xyz, vec3(2.2000000476837158203125));
        C.x = _63.x;
        C.y = _63.y;
        C.z = _63.z;
        highp vec4 _74 = L;
        highp vec3 _76 = pow(_74.xyz, vec3(2.2000000476837158203125));
        L.x = _76.x;
        L.y = _76.y;
        L.z = _76.z;
        highp vec4 _83 = R;
        highp vec3 _85 = pow(_83.xyz, vec3(2.2000000476837158203125));
        R.x = _85.x;
        R.y = _85.y;
        R.z = _85.z;
    }
    highp float str = 0.0;
    if (params.STEPS == 0.0)
    {
        str = C.w;
    }
    else
    {
        if (params.STEPS == 1.0)
        {
            str = min(max(L.w, R.w), C.w);
        }
        else
        {
            if (params.STEPS == 2.0)
            {
                str = min(max(min(max(texture(Source, vTexCoord + (vec2(-2.0, 0.0) * t1)).w, R.w), L.w), min(R.w, texture(Source, vTexCoord + (vec2(2.0, 0.0) * t1)).w)), C.w);
            }
            else
            {
                if (params.STEPS == 3.0)
                {
                    highp float tmp = min(R.w, texture(Source, vTexCoord + (vec2(2.0, 0.0) * t1)).w);
                    str = min(max(min(max(min(max(texture(Source, vTexCoord + (vec2(-3.0, 0.0) * t1)).w, R.w), texture(Source, vTexCoord + (vec2(-2.0, 0.0) * t1)).w), tmp), L.w), min(tmp, texture(Source, vTexCoord + (vec2(3.0, 0.0) * t1)).w)), C.w);
                }
                else
                {
                    if (params.STEPS == 4.0)
                    {
                        highp float tmp1 = min(R.w, texture(Source, vTexCoord + (vec2(2.0, 0.0) * t1)).w);
                        highp float tmp2 = min(tmp1, texture(Source, vTexCoord + (vec2(3.0, 0.0) * t1)).w);
                        str = min(max(min(max(min(max(min(max(texture(Source, vTexCoord + (vec2(-4.0, 0.0) * t1)).w, R.w), texture(Source, vTexCoord + (vec2(-3.0, 0.0) * t1)).w), tmp1), texture(Source, vTexCoord + (vec2(-2.0, 0.0) * t1)).w), tmp2), L.w), min(tmp2, texture(Source, vTexCoord + (vec2(4.0, 0.0) * t1)).w)), C.w);
                    }
                    else
                    {
                        highp float tmp1_1 = min(R.w, texture(Source, vTexCoord + (vec2(2.0, 0.0) * t1)).w);
                        highp float tmp2_1 = min(tmp1_1, texture(Source, vTexCoord + (vec2(3.0, 0.0) * t1)).w);
                        highp float tmp3 = min(tmp2_1, texture(Source, vTexCoord + (vec2(4.0, 0.0) * t1)).w);
                        str = min(max(min(max(min(max(min(max(min(max(texture(Source, vTexCoord + (vec2(-5.0, 0.0) * t1)).w, R.w), texture(Source, vTexCoord + (vec2(-4.0, 0.0) * t1)).w), tmp1_1), texture(Source, vTexCoord + (vec2(-3.0, 0.0) * t1)).w), tmp2_1), texture(Source, vTexCoord + (vec2(-2.0, 0.0) * t1)).w), tmp3), L.w), min(tmp3, texture(Source, vTexCoord + (vec2(5.0, 0.0) * t1)).w)), C.w);
                    }
                }
            }
        }
    }
    if (params.DEBUG > 0.5)
    {
        FragColor = vec4(str);
    }
    highp float sum = L.w + R.w;
    highp float wght = max(L.w, R.w);
    highp float _403;
    if (wght == 0.0)
    {
        _403 = 1.0;
    }
    else
    {
        _403 = sum / wght;
    }
    wght = _403;
    highp vec4 final = vec4(mix(C.xyz, (((C.xyz * wght) + (L.xyz * L.w)) + (R.xyz * R.w)) / vec3(wght + sum), vec3(str)), 1.0);
    FragColor = final;
    if (params.linear_gamma > 0.5)
    {
        FragColor = pow(final, vec4(0.4545454680919647216796875));
    }
}

