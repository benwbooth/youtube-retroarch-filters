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

uniform highp sampler2D SMAA_Input;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 offset;

void SMAAMovc(bvec2 cond, inout highp vec2 variable, highp vec2 value)
{
    if (cond.x)
    {
        variable.x = value.x;
    }
    if (cond.y)
    {
        variable.y = value.y;
    }
}

void SMAAMovc(bvec4 cond, inout highp vec4 variable, highp vec4 value)
{
    bvec2 param = cond.xy;
    highp vec2 param_1 = variable.xy;
    highp vec2 param_2 = value.xy;
    SMAAMovc(param, param_1, param_2);
    variable.x = param_1.x;
    variable.y = param_1.y;
    bvec2 param_3 = cond.zw;
    highp vec2 param_4 = variable.zw;
    highp vec2 param_5 = value.zw;
    SMAAMovc(param_3, param_4, param_5);
    variable.z = param_4.x;
    variable.w = param_4.y;
}

highp vec4 SMAANeighborhoodBlendingPS(highp vec2 texcoord, highp vec4 offset_1, highp sampler2D colorTex, highp sampler2D blendTex)
{
    highp vec4 a;
    a.x = texture(blendTex, offset_1.xy).w;
    a.y = texture(blendTex, offset_1.zw).y;
    highp vec2 _105 = texture(blendTex, texcoord).xz;
    a.w = _105.x;
    a.z = _105.y;
    if (dot(a, vec4(1.0)) < 9.9999997473787516355514526367188e-06)
    {
        highp vec4 color = textureLod(colorTex, texcoord, 0.0);
        return color;
    }
    else
    {
        bool h = max(a.x, a.z) > max(a.y, a.w);
        highp vec4 blendingOffset = vec4(0.0, a.y, 0.0, a.w);
        highp vec2 blendingWeight = a.yw;
        bvec4 param = bvec4(h);
        highp vec4 param_1 = blendingOffset;
        highp vec4 param_2 = vec4(a.x, 0.0, a.z, 0.0);
        SMAAMovc(param, param_1, param_2);
        blendingOffset = param_1;
        bvec2 param_3 = bvec2(h);
        highp vec2 param_4 = blendingWeight;
        highp vec2 param_5 = a.xz;
        SMAAMovc(param_3, param_4, param_5);
        blendingWeight = param_4;
        blendingWeight /= vec2(dot(blendingWeight, vec2(1.0)));
        highp vec4 blendingCoord = blendingOffset * vec4(vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy, -vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xy) + texcoord.xyxy;
        highp vec4 color_1 = textureLod(colorTex, blendingCoord.xy, 0.0) * blendingWeight.x;
        color_1 += (textureLod(colorTex, blendingCoord.zw, 0.0) * blendingWeight.y);
        return color_1;
    }
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec4 param_1 = offset;
    FragColor = SMAANeighborhoodBlendingPS(param, param_1, SMAA_Input, Source);
}

