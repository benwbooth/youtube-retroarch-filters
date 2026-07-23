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
    highp float OVERSCAN;
    highp float ASPECTx;
    highp float ASPECTy;
    highp float LINES;
    highp float L1;
    highp float L2;
    highp float L3;
    highp float L4;
    highp float L5;
    highp float TATE;
    highp float HYBRID;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Overscan(inout highp vec2 pos, highp float dx, highp float dy)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(dx / (((params.ASPECTx / params.ASPECTy) / params.OutputSize.x) * params.OutputSize.y), dy);
    return (pos * 0.5) + vec2(0.5);
}

highp float scanline5(highp float y, highp float lm)
{
    highp float l = 1.0 / params.LINES;
    highp float m = fract(y * l);
    if (m < l)
    {
        return 1.0 - (params.L1 * (1.0 - (lm * params.HYBRID)));
    }
    else
    {
        if (m < (2.0 * l))
        {
            return 1.0 - (params.L2 * (1.0 - (lm * params.HYBRID)));
        }
        else
        {
            if (m < (3.0 * l))
            {
                return 1.0 - (params.L3 * (1.0 - (lm * params.HYBRID)));
            }
            else
            {
                if (m < (4.0 * l))
                {
                    return 1.0 - (params.L4 * (1.0 - (lm * params.HYBRID)));
                }
                else
                {
                    return 1.0 - (params.L5 * (1.0 - (lm * params.HYBRID)));
                }
            }
        }
    }
}

highp float scanline4(highp float y, highp float lm)
{
    highp float l = 1.0 / params.LINES;
    highp float m = fract(y * l);
    if (m < l)
    {
        return 1.0 - (params.L1 * (1.0 - (lm * params.HYBRID)));
    }
    else
    {
        if (m < (2.0 * l))
        {
            return 1.0 - (params.L2 * (1.0 - (lm * params.HYBRID)));
        }
        else
        {
            if (m < (3.0 * l))
            {
                return 1.0 - (params.L3 * (1.0 - (lm * params.HYBRID)));
            }
            else
            {
                return 1.0 - (params.L4 * (1.0 - (lm * params.HYBRID)));
            }
        }
    }
}

highp float scanline3(highp float y, highp float lm)
{
    highp float l = 1.0 / params.LINES;
    highp float m = fract(y * l);
    if (m < l)
    {
        return 1.0 - (params.L1 * (1.0 - (lm * params.HYBRID)));
    }
    else
    {
        if (m < (2.0 * l))
        {
            return 1.0 - (params.L2 * (1.0 - (lm * params.HYBRID)));
        }
        else
        {
            return 1.0 - (params.L3 * (1.0 - (lm * params.HYBRID)));
        }
    }
}

highp float scanline2(highp float y, highp float lm)
{
    highp float l = 1.0 / params.LINES;
    highp float m = fract(y * l);
    if (m < l)
    {
        return 1.0 - (params.L1 * (1.0 - (lm * params.HYBRID)));
    }
    else
    {
        return 1.0 - (params.L2 * (1.0 - (lm * params.HYBRID)));
    }
}

void main()
{
    highp vec2 texcoord = vTexCoord;
    highp vec2 ofactor = params.OutputSize.xy / params.OriginalSize.xy;
    highp vec2 intfactor;
    if (params.OVERSCAN == 0.0)
    {
        intfactor = floor(ofactor);
    }
    else
    {
        intfactor = ceil(ofactor);
    }
    highp vec2 diff = ofactor / intfactor;
    highp float scan = diff.y;
    highp vec2 param = texcoord;
    highp float param_1 = scan;
    highp float param_2 = scan;
    highp vec2 _371 = Overscan(param, param_1, param_2);
    texcoord = _371;
    highp vec2 OGL2Pos = vTexCoord * params.OutputSize.xy;
    if (params.TATE == 1.0)
    {
        OGL2Pos = vec2(OGL2Pos.y, OGL2Pos.x);
    }
    highp vec3 res = texture(Source, texcoord).xyz;
    highp vec3 lumweight = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    highp float lum = dot(res, lumweight);
    if (params.LINES == 5.0)
    {
        highp float param_3 = OGL2Pos.y;
        highp float param_4 = lum;
        res *= scanline5(param_3, param_4);
    }
    else
    {
        if (params.LINES == 4.0)
        {
            highp float param_5 = OGL2Pos.y;
            highp float param_6 = lum;
            res *= scanline4(param_5, param_6);
        }
        else
        {
            if (params.LINES == 3.0)
            {
                highp float param_7 = OGL2Pos.y;
                highp float param_8 = lum;
                res *= scanline3(param_7, param_8);
            }
            else
            {
                if (params.LINES == 2.0)
                {
                    highp float param_9 = OGL2Pos.y;
                    highp float param_10 = lum;
                    res *= scanline2(param_9, param_10);
                }
            }
        }
    }
    FragColor = vec4(res, 1.0);
}

