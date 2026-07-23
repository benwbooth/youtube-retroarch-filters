#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float DOTMASK_STRENGTH;
    highp float maskDark;
    highp float maskLight;
    highp float shadowMask;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 cgwg_mask(highp vec3 image)
{
    highp float mask = 1.0 - global.DOTMASK_STRENGTH;
    highp vec3 dotMaskWeights = mix(vec3(1.0, mask, 1.0), vec3(mask, 1.0, mask), vec3(floor(mod(((vTexCoord.x * global.SourceSize.x) * global.OutputSize.x) / global.SourceSize.x, 2.0))));
    return image * dotMaskWeights;
}

highp vec3 SinPhosphor(highp vec3 image)
{
    highp float MaskR = (sin(((((global.OutputSize.x * vTexCoord.x) * 3.1415927410125732421875) * 1.0) + 0.0) + (((vTexCoord.y * global.OutputSize.y) * 3.1415927410125732421875) * 0.5)) * 0.5) + 0.5;
    highp float MaskG = (sin(((((global.OutputSize.x * vTexCoord.x) * 3.1415927410125732421875) * 1.0) + 4.1887798309326171875) + (((vTexCoord.y * global.OutputSize.y) * 3.1415927410125732421875) * 0.5)) * 0.5) + 0.5;
    highp float MaskB = (sin(((((global.OutputSize.x * vTexCoord.x) * 3.1415927410125732421875) * 1.0) + 2.094405651092529296875) + (((vTexCoord.y * global.OutputSize.y) * 3.1415927410125732421875) * 0.5)) * 0.5) + 0.5;
    highp vec3 Mask = vec3(MaskR, MaskG, MaskB);
    Mask = min(Mask * 2.0, vec3(1.0));
    return Mask * image;
}

highp vec3 Mask(inout highp vec2 pos)
{
    highp vec3 mask = vec3(global.maskDark, global.maskDark, global.maskDark);
    if (global.shadowMask == 1.0)
    {
        highp float line = global.maskLight;
        highp float odd = 0.0;
        if (fract(pos.x / 6.0) < 0.5)
        {
            odd = 1.0;
        }
        if (fract((pos.y + odd) / 2.0) < 0.5)
        {
            line = global.maskDark;
        }
        pos.x = fract(pos.x / 3.0);
        if (pos.x < 0.333000004291534423828125)
        {
            mask.x = global.maskLight;
        }
        else
        {
            if (pos.x < 0.66600000858306884765625)
            {
                mask.y = global.maskLight;
            }
            else
            {
                mask.z = global.maskLight;
            }
        }
        mask *= line;
    }
    else
    {
        if (global.shadowMask == 2.0)
        {
            pos.x = fract(pos.x / 3.0);
            if (pos.x < 0.333000004291534423828125)
            {
                mask.x = global.maskLight;
            }
            else
            {
                if (pos.x < 0.66600000858306884765625)
                {
                    mask.y = global.maskLight;
                }
                else
                {
                    mask.z = global.maskLight;
                }
            }
        }
        else
        {
            if (global.shadowMask == 3.0)
            {
                pos.x += (pos.y * 3.0);
                pos.x = fract(pos.x / 6.0);
                if (pos.x < 0.333000004291534423828125)
                {
                    mask.x = global.maskLight;
                }
                else
                {
                    if (pos.x < 0.66600000858306884765625)
                    {
                        mask.y = global.maskLight;
                    }
                    else
                    {
                        mask.z = global.maskLight;
                    }
                }
            }
            else
            {
                if (global.shadowMask == 4.0)
                {
                    pos = floor(pos * vec2(1.0, 0.5));
                    pos.x += (pos.y * 3.0);
                    pos.x = fract(pos.x / 6.0);
                    if (pos.x < 0.333000004291534423828125)
                    {
                        mask.x = global.maskLight;
                    }
                    else
                    {
                        if (pos.x < 0.66600000858306884765625)
                        {
                            mask.y = global.maskLight;
                        }
                        else
                        {
                            mask.z = global.maskLight;
                        }
                    }
                }
            }
        }
    }
    return mask;
}

void main()
{
    highp vec3 res = texture(Source, vTexCoord).xyz;
    if (global.shadowMask == 0.0)
    {
        highp vec3 param = res;
        res = cgwg_mask(param);
        FragColor = vec4(res, 1.0);
        return;
    }
    else
    {
        if (global.shadowMask == 5.0)
        {
            highp vec3 param_1 = res;
            res *= SinPhosphor(param_1);
        }
        else
        {
            res = pow(res, vec3(2.2000000476837158203125));
            highp vec2 param_2 = floor(((vTexCoord * 1.00000095367431640625) * global.OutputSize.xy) + vec2(0.5));
            highp vec3 _395 = Mask(param_2);
            res *= _395;
        }
    }
    FragColor = vec4(pow(res, vec3(0.4545454680919647216796875)), 1.0);
}

