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
    highp float TVOUT_RESOLUTION;
    highp float TVOUT_COMPOSITE_CONNECTION;
    highp float TVOUT_TV_COLOR_LEVELS;
    highp float TVOUT_RESOLUTION_Y;
    highp float TVOUT_RESOLUTION_I;
    highp float TVOUT_RESOLUTION_Q;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 RGB_to_YIQ;
highp mat3 YIQ_to_RGB;

highp vec3 LEVELS(highp vec3 c0)
{
    if (params.TVOUT_TV_COLOR_LEVELS > 0.5)
    {
        if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
        {
            return vec3(clamp(((c0.x - 0.064453125) * 256.0) / 220.0, 0.0, 1.0), clamp(((c0.y - 0.064453125) * 256.0) / 224.0, 0.0, 1.0), clamp(((c0.z - 0.064453125) * 256.0) / 224.0, 0.0, 1.0));
        }
        else
        {
            return clamp(((c0 - vec3(0.064453125)) * 256.0) / vec3(220.0), vec3(0.0), vec3(1.0));
        }
    }
    else
    {
        return c0;
    }
}

void main()
{
    RGB_to_YIQ = mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625), vec3(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875));
    YIQ_to_RGB = mat3(vec3(1.0, 0.9563000202178955078125, 0.620999991893768310546875), vec3(1.0, -0.2721000015735626220703125, -0.64740002155303955078125), vec3(1.0, -1.10699999332427978515625, 1.70459997653961181640625));
    highp vec3 tempColor = vec3(0.0);
    highp float offset = fract((vTexCoord.x * params.SourceSize.x) - 0.5);
    highp float oneT = params.SourceSize.z;
    highp float oneI = params.SourceSize.z;
    highp float X = offset - (-1.0);
    highp vec3 c;
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp vec3 param = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param) * RGB_to_YIQ;
    }
    else
    {
        highp vec3 param_1 = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param_1);
    }
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp float _259 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) / 6.283185482025146484375;
        highp float _341 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) / 6.283185482025146484375;
        highp float _423 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) / 6.283185482025146484375;
        tempColor += vec3(c.x * _259, c.y * _341, c.z * _423);
    }
    else
    {
        highp float _508 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) / 6.283185482025146484375;
        tempColor += (c * _508);
    }
    X = offset - 0.0;
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp vec3 param_2 = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param_2) * RGB_to_YIQ;
    }
    else
    {
        highp vec3 param_3 = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param_3);
    }
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp float _634 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) / 6.283185482025146484375;
        highp float _715 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) / 6.283185482025146484375;
        highp float _796 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) / 6.283185482025146484375;
        tempColor += vec3(c.x * _634, c.y * _715, c.z * _796);
    }
    else
    {
        highp float _880 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) / 6.283185482025146484375;
        tempColor += (c * _880);
    }
    X = offset - 1.0;
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp vec3 param_4 = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param_4) * RGB_to_YIQ;
    }
    else
    {
        highp vec3 param_5 = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param_5);
    }
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp float _1006 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) / 6.283185482025146484375;
        highp float _1087 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) / 6.283185482025146484375;
        highp float _1168 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) / 6.283185482025146484375;
        tempColor += vec3(c.x * _1006, c.y * _1087, c.z * _1168);
    }
    else
    {
        highp float _1252 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) / 6.283185482025146484375;
        tempColor += (c * _1252);
    }
    X = offset - 2.0;
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp vec3 param_6 = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param_6) * RGB_to_YIQ;
    }
    else
    {
        highp vec3 param_7 = texture(Source, vec2(vTexCoord.x - (X * oneT), vTexCoord.y)).xyz;
        c = LEVELS(param_7);
    }
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        highp float _1379 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Y * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Y * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Y * oneI)))) / 6.283185482025146484375;
        highp float _1460 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_I * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_I * oneI)), 1.0 / (params.TVOUT_RESOLUTION_I * oneI)))) / 6.283185482025146484375;
        highp float _1541 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION_Q * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION_Q * oneI)), 1.0 / (params.TVOUT_RESOLUTION_Q * oneI)))) / 6.283185482025146484375;
        tempColor += vec3(c.x * _1379, c.y * _1460, c.z * _1541);
    }
    else
    {
        highp float _1625 = (((((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI))) + sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(abs(X) + 0.5, 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - ((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) - sin((3.1415927410125732421875 * (params.TVOUT_RESOLUTION * oneI)) * min(max(abs(X) - 0.5, (-1.0) / (params.TVOUT_RESOLUTION * oneI)), 1.0 / (params.TVOUT_RESOLUTION * oneI)))) / 6.283185482025146484375;
        tempColor += (c * _1625);
    }
    if (params.TVOUT_COMPOSITE_CONNECTION > 0.5)
    {
        tempColor *= YIQ_to_RGB;
    }
    FragColor = vec4(tempColor, 1.0);
}

