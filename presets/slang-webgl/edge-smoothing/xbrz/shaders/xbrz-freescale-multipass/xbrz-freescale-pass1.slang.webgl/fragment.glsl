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
    highp vec4 xbrz_fs_refpassSize;
    highp vec4 OutputSize;
    highp float blend_none;
    highp float blend_normal;
    highp float blend_dominant;
};

uniform Push params;

uniform highp sampler2D xbrz_fs_refpass;
uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float DistYCbCr(highp vec3 pixA, highp vec3 pixB)
{
    highp vec3 diff = pixA - pixB;
    highp float Y = dot(diff, vec3(0.2626999914646148681640625, 0.677999973297119140625, 0.0593000017106533050537109375));
    highp float Cb = 0.53151905536651611328125 * (diff.z - Y);
    highp float Cr = 0.678149998188018798828125 * (diff.x - Y);
    return sqrt((((1.0 * Y) * (1.0 * Y)) + (Cb * Cb)) + (Cr * Cr));
}

highp float get_left_ratio(highp vec2 center, highp vec2 origin, highp vec2 direction, highp vec2 scale)
{
    highp vec2 P0 = center - origin;
    highp vec2 proj = direction * (dot(P0, direction) / dot(direction, direction));
    highp vec2 distv = P0 - proj;
    highp vec2 orth = vec2(-direction.y, direction.x);
    highp float side = sign(dot(P0, orth));
    highp float v = side * length(distv * scale);
    return smoothstep(-0.707106769084930419921875, 0.707106769084930419921875, v);
}

void main()
{
    highp vec2 scale = params.OutputSize.xy * params.xbrz_fs_refpassSize.zw;
    highp vec2 pos = fract(vTexCoord * params.xbrz_fs_refpassSize.xy) - vec2(0.5);
    highp vec2 coord = vTexCoord - (pos * params.xbrz_fs_refpassSize.zw);
    highp vec3 B = texture(xbrz_fs_refpass, coord + (params.xbrz_fs_refpassSize.zw * vec2(0.0, -1.0))).xyz;
    highp vec3 D = texture(xbrz_fs_refpass, coord + (params.xbrz_fs_refpassSize.zw * vec2(-1.0, 0.0))).xyz;
    highp vec3 E = texture(xbrz_fs_refpass, coord + (params.xbrz_fs_refpassSize.zw * vec2(0.0))).xyz;
    highp vec3 F = texture(xbrz_fs_refpass, coord + (params.xbrz_fs_refpassSize.zw * vec2(1.0, 0.0))).xyz;
    highp vec3 H = texture(xbrz_fs_refpass, coord + (params.xbrz_fs_refpassSize.zw * vec2(0.0, 1.0))).xyz;
    highp vec4 info = floor((texture(Source, coord) * 255.0) + vec4(0.5));
    highp vec4 blendResult = floor(mod(info, vec4(4.0)));
    highp vec4 doLineBlend = floor(mod(info / vec4(4.0), vec4(4.0)));
    highp vec4 haveShallowLine = floor(mod(info / vec4(16.0), vec4(4.0)));
    highp vec4 haveSteepLine = floor(mod(info / vec4(64.0), vec4(4.0)));
    highp vec3 res = E;
    if (blendResult.z > float(int(params.blend_none)))
    {
        highp vec2 origin = vec2(0.0, 0.707106769084930419921875);
        highp vec2 direction = vec2(1.0, -1.0);
        if (doLineBlend.z > 0.0)
        {
            bvec2 _280 = bvec2(haveShallowLine.z > 0.0);
            origin = vec2(_280.x ? vec2(0.0, 0.25).x : vec2(0.0, 0.5).x, _280.y ? vec2(0.0, 0.25).y : vec2(0.0, 0.5).y);
            direction.x += haveShallowLine.z;
            direction.y -= haveSteepLine.z;
        }
        highp vec3 param = E;
        highp vec3 param_1 = F;
        highp vec3 param_2 = E;
        highp vec3 param_3 = H;
        highp vec3 blendPix = mix(H, F, vec3(step(DistYCbCr(param, param_1), DistYCbCr(param_2, param_3))));
        highp vec2 param_4 = pos;
        highp vec2 param_5 = origin;
        highp vec2 param_6 = direction;
        highp vec2 param_7 = scale;
        res = mix(res, blendPix, vec3(get_left_ratio(param_4, param_5, param_6, param_7)));
    }
    if (blendResult.w > float(int(params.blend_none)))
    {
        highp vec2 origin_1 = vec2(-0.707106769084930419921875, 0.0);
        highp vec2 direction_1 = vec2(1.0);
        if (doLineBlend.w > 0.0)
        {
            bvec2 _349 = bvec2(haveShallowLine.w > 0.0);
            origin_1 = vec2(_349.x ? vec2(-0.25, 0.0).x : vec2(-0.5, 0.0).x, _349.y ? vec2(-0.25, 0.0).y : vec2(-0.5, 0.0).y);
            direction_1.y += haveShallowLine.w;
            direction_1.x += haveSteepLine.w;
        }
        highp vec3 param_8 = E;
        highp vec3 param_9 = D;
        highp vec3 param_10 = E;
        highp vec3 param_11 = H;
        highp vec3 blendPix_1 = mix(H, D, vec3(step(DistYCbCr(param_8, param_9), DistYCbCr(param_10, param_11))));
        highp vec2 param_12 = pos;
        highp vec2 param_13 = origin_1;
        highp vec2 param_14 = direction_1;
        highp vec2 param_15 = scale;
        res = mix(res, blendPix_1, vec3(get_left_ratio(param_12, param_13, param_14, param_15)));
    }
    if (blendResult.y > float(int(params.blend_none)))
    {
        highp vec2 origin_2 = vec2(0.707106769084930419921875, 0.0);
        highp vec2 direction_2 = vec2(-1.0);
        if (doLineBlend.y > 0.0)
        {
            bvec2 _415 = bvec2(haveShallowLine.y > 0.0);
            origin_2 = vec2(_415.x ? vec2(0.25, 0.0).x : vec2(0.5, 0.0).x, _415.y ? vec2(0.25, 0.0).y : vec2(0.5, 0.0).y);
            direction_2.y -= haveShallowLine.y;
            direction_2.x -= haveSteepLine.y;
        }
        highp vec3 param_16 = E;
        highp vec3 param_17 = B;
        highp vec3 param_18 = E;
        highp vec3 param_19 = F;
        highp vec3 blendPix_2 = mix(F, B, vec3(step(DistYCbCr(param_16, param_17), DistYCbCr(param_18, param_19))));
        highp vec2 param_20 = pos;
        highp vec2 param_21 = origin_2;
        highp vec2 param_22 = direction_2;
        highp vec2 param_23 = scale;
        res = mix(res, blendPix_2, vec3(get_left_ratio(param_20, param_21, param_22, param_23)));
    }
    if (blendResult.x > float(int(params.blend_none)))
    {
        highp vec2 origin_3 = vec2(0.0, -0.707106769084930419921875);
        highp vec2 direction_3 = vec2(-1.0, 1.0);
        if (doLineBlend.x > 0.0)
        {
            bvec2 _481 = bvec2(haveShallowLine.x > 0.0);
            origin_3 = vec2(_481.x ? vec2(0.0, -0.25).x : vec2(0.0, -0.5).x, _481.y ? vec2(0.0, -0.25).y : vec2(0.0, -0.5).y);
            direction_3.x -= haveShallowLine.x;
            direction_3.y += haveSteepLine.x;
        }
        highp vec3 param_24 = E;
        highp vec3 param_25 = B;
        highp vec3 param_26 = E;
        highp vec3 param_27 = D;
        highp vec3 blendPix_3 = mix(D, B, vec3(step(DistYCbCr(param_24, param_25), DistYCbCr(param_26, param_27))));
        highp vec2 param_28 = pos;
        highp vec2 param_29 = origin_3;
        highp vec2 param_30 = direction_3;
        highp vec2 param_31 = scale;
        res = mix(res, blendPix_3, vec3(get_left_ratio(param_28, param_29, param_30, param_31)));
    }
    FragColor = vec4(res, 1.0);
}

