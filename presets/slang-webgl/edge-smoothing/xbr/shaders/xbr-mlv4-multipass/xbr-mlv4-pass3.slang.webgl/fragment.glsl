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
    highp vec4 REFSize;
};

uniform Push params;

uniform highp sampler2D REF;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec4 t1;
layout(location = 0) out highp vec4 FragColor;

highp float remapFrom01(highp float v, highp float high)
{
    return floor((high * v) + 0.5);
}

highp float df(highp float A, highp float B)
{
    return abs(A - B);
}

highp vec4 remapTo01(highp vec4 v, highp vec4 low, highp vec4 high)
{
    return clamp((v - low) / (high - low), vec4(0.0), vec4(1.0));
}

void main()
{
    highp vec2 pos = fract(vTexCoord * params.REFSize.xy) - vec2(0.5);
    highp vec2 dir = sign(pos);
    highp vec2 g1 = dir * ((t1.zw * clamp((-dir.y) * dir.x, 0.0, 1.0)) + (t1.xy * clamp(dir.y * dir.x, 0.0, 1.0)));
    highp vec2 g2 = dir * ((t1.zw * clamp(dir.y * dir.x, 0.0, 1.0)) + (t1.xy * clamp((-dir.y) * dir.x, 0.0, 1.0)));
    highp vec3 E = texture(REF, vTexCoord).xyz;
    highp vec3 F = texture(REF, vTexCoord + g1).xyz;
    highp vec3 H = texture(REF, vTexCoord + g2).xyz;
    highp vec3 I = texture(REF, (vTexCoord + g1) + g2).xyz;
    highp vec3 F4 = texture(REF, vTexCoord + (g1 * 2.0)).xyz;
    highp vec3 H5 = texture(REF, vTexCoord + (g2 * 2.0)).xyz;
    highp float e = dot(E, vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125));
    highp float f = dot(F, vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125));
    highp float h = dot(H, vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125));
    highp float i = dot(I, vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125));
    highp float f4 = dot(F4, vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125));
    highp float h5 = dot(H5, vec3(14.35200023651123046875, 28.1760005950927734375, 5.4720001220703125));
    highp vec4 icomp = floor(clamp(mat2x4(vec4(1.0, 1.0, -1.0, -1.0), vec4(1.0, -1.0, -1.0, 1.0)) * dir, vec4(0.0), vec4(1.0)) + vec4(0.5));
    highp float param = dot(texture(Source, vTexCoord), icomp);
    highp float param_1 = 255.0;
    highp float infoE = remapFrom01(param, param_1);
    highp float param_2 = dot(texture(Source, vTexCoord + g1), icomp);
    highp float param_3 = 255.0;
    highp float infoF = remapFrom01(param_2, param_3);
    highp float param_4 = dot(texture(Source, vTexCoord + g2), icomp);
    highp float param_5 = 255.0;
    highp float infoH = remapFrom01(param_4, param_5);
    highp vec4 lparam;
    highp float px;
    highp vec2 addr;
    if (infoF == 8.0)
    {
        lparam.x = 4.0;
        lparam.y = 16.0;
        lparam.z = 6.0;
        highp float param_6 = f;
        highp float param_7 = f4;
        highp float param_8 = f;
        highp float param_9 = i;
        px = float(df(param_6, param_7) <= df(param_8, param_9));
        addr.x = (2.0 * px) + clamp(1.0 - px, 0.0, 1.0);
        addr.y = clamp(1.0 - px, 0.0, 1.0);
    }
    else
    {
        if (infoH == 7.0)
        {
            lparam.x = 16.0;
            lparam.y = 4.0;
            lparam.z = 6.0;
            highp float param_10 = h;
            highp float param_11 = h5;
            highp float param_12 = h;
            highp float param_13 = i;
            px = float(df(param_10, param_11) <= df(param_12, param_13));
            addr.x = clamp(1.0 - px, 0.0, 1.0);
            addr.y = (2.0 * px) + clamp(1.0 - px, 0.0, 1.0);
        }
        else
        {
            if (infoF == 6.0)
            {
                lparam.x = 4.0;
                lparam.y = 12.0;
                lparam.z = 6.0;
                highp float param_14 = f;
                highp float param_15 = f4;
                highp float param_16 = f;
                highp float param_17 = i;
                px = float(df(param_14, param_15) <= df(param_16, param_17));
                addr.x = (2.0 * px) + clamp(1.0 - px, 0.0, 1.0);
                addr.y = clamp(1.0 - px, 0.0, 1.0);
            }
            else
            {
                if (infoH == 5.0)
                {
                    lparam.x = 12.0;
                    lparam.y = 4.0;
                    lparam.z = 6.0;
                    highp float param_18 = h;
                    highp float param_19 = h5;
                    highp float param_20 = h;
                    highp float param_21 = i;
                    px = float(df(param_18, param_19) <= df(param_20, param_21));
                    addr.x = clamp(1.0 - px, 0.0, 1.0);
                    addr.y = (2.0 * px) + clamp(1.0 - px, 0.0, 1.0);
                }
                else
                {
                    highp float param_22 = e;
                    highp float param_23 = f;
                    highp float param_24 = e;
                    highp float param_25 = h;
                    px = float(df(param_22, param_23) <= df(param_24, param_25));
                    addr.x = px;
                    addr.y = clamp(1.0 - px, 0.0, 1.0);
                    highp vec3 _418;
                    if (infoE == 8.0)
                    {
                        _418 = vec3(4.0, 16.0, 2.0);
                    }
                    else
                    {
                        highp vec3 _425;
                        if (infoE == 7.0)
                        {
                            _425 = vec3(16.0, 4.0, 2.0);
                        }
                        else
                        {
                            highp vec3 _432;
                            if (infoE == 6.0)
                            {
                                _432 = vec3(4.0, 12.0, 2.0);
                            }
                            else
                            {
                                highp vec3 _439;
                                if (infoE == 5.0)
                                {
                                    _439 = vec3(12.0, 4.0, 2.0);
                                }
                                else
                                {
                                    highp vec3 _446;
                                    if (infoE == 4.0)
                                    {
                                        _446 = vec3(4.0, 8.0, 2.0);
                                    }
                                    else
                                    {
                                        highp vec3 _454;
                                        if (infoE == 3.0)
                                        {
                                            _454 = vec3(8.0, 4.0, 2.0);
                                        }
                                        else
                                        {
                                            highp vec3 _461;
                                            if (infoE == 2.0)
                                            {
                                                _461 = vec3(4.0, 4.0, 2.0);
                                            }
                                            else
                                            {
                                                bvec3 _471 = bvec3(infoE == 1.0);
                                                _461 = vec3(_471.x ? vec3(4.0, 4.0, 3.0).x : vec3(4.0).x, _471.y ? vec3(4.0, 4.0, 3.0).y : vec3(4.0).y, _471.z ? vec3(4.0, 4.0, 3.0).z : vec3(4.0).z);
                                            }
                                            _454 = _461;
                                        }
                                        _446 = _454;
                                    }
                                    _439 = _446;
                                }
                                _432 = _439;
                            }
                            _425 = _432;
                        }
                        _418 = _425;
                    }
                    lparam.x = _418.x;
                    lparam.y = _418.y;
                    lparam.z = _418.z;
                }
            }
        }
    }
    bool inv = ((dir.x * dir.y) < 0.0) ? true : false;
    addr *= dir.yx;
    highp vec2 _502;
    if (inv)
    {
        _502 = addr.yx;
    }
    else
    {
        _502 = addr;
    }
    addr = _502;
    highp vec4 _510 = lparam;
    highp vec2 _514 = _510.xy * dir.yx;
    lparam.x = _514.x;
    lparam.y = _514.y;
    highp vec2 _520;
    if (inv)
    {
        _520 = lparam.yx;
    }
    else
    {
        _520 = lparam.xy;
    }
    lparam.x = _520.x;
    lparam.y = _520.y;
    addr.x += 2.0;
    addr.y += 2.0;
    lparam.w = (addr.x * 8.0) + addr.y;
    highp vec4 param_26 = lparam;
    highp vec4 param_27 = vec4(-64.0);
    highp vec4 param_28 = vec4(64.0);
    FragColor = remapTo01(param_26, param_27, param_28);
}

