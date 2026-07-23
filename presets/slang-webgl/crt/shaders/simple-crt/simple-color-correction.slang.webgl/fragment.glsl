#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float SHARPNESS;
    float COLOR_BRIGHTNESS;
    float COLOR_BRIGHTNESS_O;
    float COLOR_SATURATION;
    float COLOR_CONTRAST_SIG;
    float COLOR_CONTRAST_SQR;
    float COLOR_CONTRAST_SQRL;
    float COLOR_GAMMA;
    float COLOR_BMIN;
    float COLOR_BMAX;
    float VIGNETTE_STRENGTH;
    float VIGNETTE_SIZE;
    float VIGNETTE_POW;
    float MAX_COLOR_BITS;
};

uniform Push params;

uniform highp sampler2D Source;

in vec2 vTexCoord;
layout(location = 0) out vec4 FragColor;

vec4 blur_sampler2D(highp sampler2D texture_sampler, vec2 coord, float strength)
{
    vec4 color = texture(texture_sampler, coord);
    vec4 values = color;
    values += textureOffset(texture_sampler, coord, ivec2(0, -1));
    values += textureOffset(texture_sampler, coord, ivec2(1, 0));
    values += textureOffset(texture_sampler, coord, ivec2(0, 1));
    values += textureOffset(texture_sampler, coord, ivec2(-1, 0));
    vec3 blur = values.xyz * 0.20000000298023223876953125;
    return vec4(mix(color.xyz, blur, vec3(strength)), dot(blur, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
}

vec3 change_saturation(vec3 color, float strength)
{
    return mix(vec3(dot(color, vec3(0.3333333432674407958984375))), color, vec3(strength));
}

vec3 change_contrast_sigmoid(vec3 color, float contrast)
{
    return color / (vec3(0.5) + exp(color * (-(contrast * contrast))));
}

vec3 change_contrast_squared(vec3 color, float contrast)
{
    return mix(color, color * color, vec3(contrast - 1.0));
}

float max_component(vec3 comp)
{
    return max(comp.x, max(comp.y, comp.z));
}

vec3 change_contrast_squared_luma(vec3 color, float contrast)
{
    return mix(color, color * max_component(color), vec3(contrast - 1.0));
}

vec3 change_gamma(vec3 color, float gamma)
{
    return pow(color, vec3(gamma));
}

vec3 rescale_brightness(vec3 color, float brightness_min, float brightness_max)
{
    return (color * (brightness_max - brightness_min)) + vec3(brightness_min);
}

vec3 renormalize(vec3 color)
{
    return color / vec3(max(max(max(color.x, color.y), color.z), 1.0));
}

void main()
{
    vec4 ca = blur_sampler2D(Source, vTexCoord, params.SHARPNESS);
    vec3 color = ca.xyz;
    color *= params.COLOR_BRIGHTNESS;
    color += vec3(params.COLOR_BRIGHTNESS_O);
    color = change_saturation(color, params.COLOR_SATURATION);
    color = change_contrast_sigmoid(color, params.COLOR_CONTRAST_SIG);
    color = change_contrast_squared(color, params.COLOR_CONTRAST_SQR);
    color = change_contrast_squared_luma(color, params.COLOR_CONTRAST_SQRL);
    color = change_gamma(color, params.COLOR_GAMMA);
    color = rescale_brightness(color, params.COLOR_BMIN, params.COLOR_BMAX);
    float m = pow(2.0, params.MAX_COLOR_BITS);
    color = round(color * m) / vec3(m);
    vec2 normalizedCoords = ((gl_FragCoord.xy / params.OutputSize.xy) * 2.0) - vec2(1.0);
    float distanceFromCenter = length(normalizedCoords);
    float vignetteFactor = pow(distanceFromCenter, params.VIGNETTE_POW);
    vignetteFactor = 1.0 - smoothstep(0.0, params.VIGNETTE_SIZE, vignetteFactor);
    vignetteFactor = mix(1.0, vignetteFactor, params.VIGNETTE_STRENGTH);
    color *= vignetteFactor;
    FragColor = vec4(clamp(renormalize(color), vec3(0.0), vec3(1.0)), ca.w);
}

