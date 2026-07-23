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
    highp float SHARP_BILINEAR_PRE_SCALE;
    highp float AUTO_PRESCALE;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texel = vTexCoord * params.SourceSize.xy;
    highp vec2 texel_floored = floor(texel);
    highp vec2 s = fract(texel);
    highp float _39;
    if (params.AUTO_PRESCALE > 0.5)
    {
        _39 = floor((params.OutputSize.y / params.SourceSize.y) + 0.00999999977648258209228515625);
    }
    else
    {
        _39 = params.SHARP_BILINEAR_PRE_SCALE;
    }
    highp float scale = _39;
    highp float region_range = 0.5 - (0.5 / scale);
    highp vec2 center_dist = s - vec2(0.5);
    highp vec2 f = ((center_dist - clamp(center_dist, vec2(-region_range), vec2(region_range))) * scale) + vec2(0.5);
    highp vec2 mod_texel = texel_floored + f;
    FragColor = vec4(texture(Source, mod_texel / params.SourceSize.xy).xyz, 1.0);
}

