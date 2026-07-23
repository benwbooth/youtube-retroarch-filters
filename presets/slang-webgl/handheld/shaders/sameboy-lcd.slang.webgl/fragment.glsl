#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp float COLOR_LOW;
    highp float COLOR_HIGH;
    highp float SCANLINE_DEPTH;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 pos = fract(vTexCoord * global.SourceSize.xy);
    highp vec2 sub_pos = fract((vTexCoord * global.SourceSize.xy) * 6.0);
    highp vec4 center = texture(Source, vTexCoord);
    highp vec4 left = texture(Source, vTexCoord - vec2(1.0 / global.SourceSize.x, 0.0));
    highp vec4 right = texture(Source, vTexCoord + vec2(1.0 / global.SourceSize.x, 0.0));
    if (pos.y < 0.16666667163372039794921875)
    {
        center = mix(center, texture(Source, vTexCoord + vec2(0.0, (-1.0) / global.SourceSize.y)), vec4(0.5 - (sub_pos.y / 2.0)));
        left = mix(left, texture(Source, vTexCoord + vec2((-1.0) / global.SourceSize.x, (-1.0) / global.SourceSize.y)), vec4(0.5 - (sub_pos.y / 2.0)));
        right = mix(right, texture(Source, vTexCoord + vec2(1.0 / global.SourceSize.x, (-1.0) / global.SourceSize.y)), vec4(0.5 - (sub_pos.y / 2.0)));
        center *= ((sub_pos.y * params.SCANLINE_DEPTH) + (1.0 - params.SCANLINE_DEPTH));
        left *= ((sub_pos.y * params.SCANLINE_DEPTH) + (1.0 - params.SCANLINE_DEPTH));
        right *= ((sub_pos.y * params.SCANLINE_DEPTH) + (1.0 - params.SCANLINE_DEPTH));
    }
    else
    {
        if (pos.y > 0.833333313465118408203125)
        {
            center = mix(center, texture(Source, vTexCoord + vec2(0.0, 1.0 / global.SourceSize.y)), vec4(sub_pos.y / 2.0));
            left = mix(left, texture(Source, vTexCoord + vec2((-1.0) / global.SourceSize.x, 1.0 / global.SourceSize.y)), vec4(sub_pos.y / 2.0));
            right = mix(right, texture(Source, vTexCoord + vec2(1.0 / global.SourceSize.x, 1.0 / global.SourceSize.y)), vec4(sub_pos.y / 2.0));
            center *= (((1.0 - sub_pos.y) * params.SCANLINE_DEPTH) + (1.0 - params.SCANLINE_DEPTH));
            left *= (((1.0 - sub_pos.y) * params.SCANLINE_DEPTH) + (1.0 - params.SCANLINE_DEPTH));
            right *= (((1.0 - sub_pos.y) * params.SCANLINE_DEPTH) + (1.0 - params.SCANLINE_DEPTH));
        }
    }
    highp vec4 midleft = mix(left, center, vec4(0.5));
    highp vec4 midright = mix(right, center, vec4(0.5));
    highp vec4 ret;
    if (pos.x < 0.16666667163372039794921875)
    {
        ret = mix(vec4(params.COLOR_HIGH * center.x, params.COLOR_LOW * center.y, params.COLOR_HIGH * left.z, 1.0), vec4(params.COLOR_HIGH * center.x, params.COLOR_LOW * center.y, params.COLOR_LOW * left.z, 1.0), vec4(sub_pos.x));
    }
    else
    {
        if (pos.x < 0.3333333432674407958984375)
        {
            ret = mix(vec4(params.COLOR_HIGH * center.x, params.COLOR_LOW * center.y, params.COLOR_LOW * left.z, 1.0), vec4(params.COLOR_HIGH * center.x, params.COLOR_HIGH * center.y, params.COLOR_LOW * midleft.z, 1.0), vec4(sub_pos.x));
        }
        else
        {
            if (pos.x < 0.5)
            {
                ret = mix(vec4(params.COLOR_HIGH * center.x, params.COLOR_HIGH * center.y, params.COLOR_LOW * midleft.z, 1.0), vec4(params.COLOR_LOW * midright.x, params.COLOR_HIGH * center.y, params.COLOR_LOW * center.z, 1.0), vec4(sub_pos.x));
            }
            else
            {
                if (pos.x < 0.666666686534881591796875)
                {
                    ret = mix(vec4(params.COLOR_LOW * midright.x, params.COLOR_HIGH * center.y, params.COLOR_LOW * center.z, 1.0), vec4(params.COLOR_LOW * right.x, params.COLOR_HIGH * center.y, params.COLOR_HIGH * center.z, 1.0), vec4(sub_pos.x));
                }
                else
                {
                    if (pos.x < 0.833333313465118408203125)
                    {
                        ret = mix(vec4(params.COLOR_LOW * right.x, params.COLOR_HIGH * center.y, params.COLOR_HIGH * center.z, 1.0), vec4(params.COLOR_LOW * right.x, params.COLOR_LOW * midright.y, params.COLOR_HIGH * center.z, 1.0), vec4(sub_pos.x));
                    }
                    else
                    {
                        ret = mix(vec4(params.COLOR_LOW * right.x, params.COLOR_LOW * midright.y, params.COLOR_HIGH * center.z, 1.0), vec4(params.COLOR_HIGH * right.x, params.COLOR_LOW * right.y, params.COLOR_HIGH * center.z, 1.0), vec4(sub_pos.x));
                    }
                }
            }
        }
    }
    FragColor = ret;
}

