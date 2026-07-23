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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp float GTU_ON;
    highp float signalResolution;
    highp float signalResolutionI;
    highp float signalResolutionQ;
    highp float compositeConnection;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    if (params.GTU_ON < 1.0)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp float offset = fract((vTexCoord.x * params.SourceSize.x) - 0.5);
    highp vec3 tempColor = vec3(0.0);
    highp float range;
    if (params.compositeConnection > 0.0)
    {
        range = ceil(0.5 + (params.SourceSize.x / min(min(params.signalResolution, params.signalResolutionI), params.signalResolutionQ)));
    }
    else
    {
        range = ceil(0.5 + (params.SourceSize.x / params.signalResolution));
    }
    highp float i;
    highp float X;
    highp vec3 c;
    if (params.compositeConnection > 0.0)
    {
        i = -range;
        for (; i < (range + 2.0); i += 1.0)
        {
            X = offset - (offset - i);
            c = texture(Source, vec2(vTexCoord.x - (X * params.SourceSize.z), vTexCoord.y)).xyz;
            highp float _216 = (((((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution * params.SourceSize.z))) + sin((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution * params.SourceSize.z)))) - ((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution * params.SourceSize.z)), 1.0 / (params.signalResolution * params.SourceSize.z)))) - sin((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution * params.SourceSize.z)), 1.0 / (params.signalResolution * params.SourceSize.z)))) / 6.283185482025146484375;
            highp float _307 = (((((3.1415927410125732421875 * (params.signalResolutionI * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionI * params.SourceSize.z))) + sin((3.1415927410125732421875 * (params.signalResolutionI * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionI * params.SourceSize.z)))) - ((3.1415927410125732421875 * (params.signalResolutionI * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionI * params.SourceSize.z)), 1.0 / (params.signalResolutionI * params.SourceSize.z)))) - sin((3.1415927410125732421875 * (params.signalResolutionI * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionI * params.SourceSize.z)), 1.0 / (params.signalResolutionI * params.SourceSize.z)))) / 6.283185482025146484375;
            highp float _398 = (((((3.1415927410125732421875 * (params.signalResolutionQ * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionQ * params.SourceSize.z))) + sin((3.1415927410125732421875 * (params.signalResolutionQ * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionQ * params.SourceSize.z)))) - ((3.1415927410125732421875 * (params.signalResolutionQ * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionQ * params.SourceSize.z)), 1.0 / (params.signalResolutionQ * params.SourceSize.z)))) - sin((3.1415927410125732421875 * (params.signalResolutionQ * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionQ * params.SourceSize.z)), 1.0 / (params.signalResolutionQ * params.SourceSize.z)))) / 6.283185482025146484375;
            tempColor += vec3(c.x * _216, c.y * _307, c.z * _398);
        }
    }
    else
    {
        i = -range;
        for (; i < (range + 2.0); i += 1.0)
        {
            X = offset - (offset - i);
            c = texture(Source, vec2(vTexCoord.x - (X * params.SourceSize.z), vTexCoord.y)).xyz;
            highp float _523 = (((((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution * params.SourceSize.z))) + sin((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution * params.SourceSize.z)))) - ((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution * params.SourceSize.z)), 1.0 / (params.signalResolution * params.SourceSize.z)))) - sin((3.1415927410125732421875 * (params.signalResolution * params.SourceSize.z)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution * params.SourceSize.z)), 1.0 / (params.signalResolution * params.SourceSize.z)))) / 6.283185482025146484375;
            tempColor += (c * _523);
        }
    }
    if (params.compositeConnection > 0.0)
    {
        tempColor = clamp(tempColor * mat3(vec3(1.0), vec3(0.9563000202178955078125, -0.2721000015735626220703125, -1.10699999332427978515625), vec3(0.620999991893768310546875, -0.64740002155303955078125, 1.70459997653961181640625)), vec3(0.0), vec3(1.0));
    }
    else
    {
        tempColor = clamp(tempColor, vec3(0.0), vec3(1.0));
    }
    FragColor = vec4(tempColor, 1.0);
}

