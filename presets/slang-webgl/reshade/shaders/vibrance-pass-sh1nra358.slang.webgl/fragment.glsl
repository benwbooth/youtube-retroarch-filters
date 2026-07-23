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

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 col = texture(Source, vTexCoord).xyz;
    highp vec3 lumCoeff = vec3(0.21265600621700286865234375, 0.715157985687255859375, 0.072186000645160675048828125);
    highp float luma = dot(lumCoeff, col);
    highp float max_color = max(col.x, max(col.y, col.z));
    highp float min_color = min(col.x, min(col.y, col.z));
    highp float color_saturation = max_color - min_color;
    col.x = mix(luma, col.x, 1.0 + (0.5 * (1.0 - (1.0 * color_saturation))));
    col.y = mix(luma, col.y, 1.0 + (0.5 * (1.0 - (1.0 * color_saturation))));
    col.z = mix(luma, col.z, 1.0 + (0.5 * (1.0 - (1.0 * color_saturation))));
    FragColor = vec4(col, 1.0);
}

