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
    highp float signalResolution;
    highp float signalResolutionI;
    highp float signalResolutionQ;
    highp float compositeConnection;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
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
            X = offset - i;
            c = texture(Source, vec2(vTexCoord.x - (X * params.SourceSize.z), vTexCoord.y)).xyz;
            highp float _202 = (((((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution / params.SourceSize.x))) + sin((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution / params.SourceSize.x)))) - ((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution / params.SourceSize.x)), 1.0 / (params.signalResolution / params.SourceSize.x)))) - sin((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution / params.SourceSize.x)), 1.0 / (params.signalResolution / params.SourceSize.x)))) / 6.283185482025146484375;
            highp float _293 = (((((3.1415927410125732421875 * (params.signalResolutionI / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionI / params.SourceSize.x))) + sin((3.1415927410125732421875 * (params.signalResolutionI / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionI / params.SourceSize.x)))) - ((3.1415927410125732421875 * (params.signalResolutionI / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionI / params.SourceSize.x)), 1.0 / (params.signalResolutionI / params.SourceSize.x)))) - sin((3.1415927410125732421875 * (params.signalResolutionI / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionI / params.SourceSize.x)), 1.0 / (params.signalResolutionI / params.SourceSize.x)))) / 6.283185482025146484375;
            highp float _384 = (((((3.1415927410125732421875 * (params.signalResolutionQ / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionQ / params.SourceSize.x))) + sin((3.1415927410125732421875 * (params.signalResolutionQ / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolutionQ / params.SourceSize.x)))) - ((3.1415927410125732421875 * (params.signalResolutionQ / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionQ / params.SourceSize.x)), 1.0 / (params.signalResolutionQ / params.SourceSize.x)))) - sin((3.1415927410125732421875 * (params.signalResolutionQ / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolutionQ / params.SourceSize.x)), 1.0 / (params.signalResolutionQ / params.SourceSize.x)))) / 6.283185482025146484375;
            tempColor += vec3(c.x * _202, c.y * _293, c.z * _384);
        }
    }
    else
    {
        i = -range;
        for (; i < (range + 2.0); i += 1.0)
        {
            X = offset - i;
            c = texture(Source, vec2(vTexCoord.x - (X * params.SourceSize.z), vTexCoord.y)).xyz;
            highp float _507 = (((((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution / params.SourceSize.x))) + sin((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(abs(X) + 0.5, 1.0 / (params.signalResolution / params.SourceSize.x)))) - ((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution / params.SourceSize.x)), 1.0 / (params.signalResolution / params.SourceSize.x)))) - sin((3.1415927410125732421875 * (params.signalResolution / params.SourceSize.x)) * min(max(abs(X) - 0.5, (-1.0) / (params.signalResolution / params.SourceSize.x)), 1.0 / (params.signalResolution / params.SourceSize.x)))) / 6.283185482025146484375;
            tempColor += (c * _507);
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

