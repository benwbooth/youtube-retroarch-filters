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
    highp float SCANLINE_BASE_BRIGHTNESS;
    highp float SCANLINE_HORIZONTAL_MODULATION;
    highp float SCANLINE_VERTICAL_MODULATION;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 precalc_texel;
in highp vec2 precalc_scale;
in highp vec2 vTexCoord;
in highp vec2 omega;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texel = precalc_texel;
    highp vec2 scale = precalc_scale;
    highp vec2 texel_floored = floor(texel);
    highp vec2 s = fract(texel);
    highp vec2 region_range = vec2(0.5) - (vec2(0.5) / scale);
    highp vec2 center_dist = s - vec2(0.5);
    highp vec2 f = ((center_dist - clamp(center_dist, -region_range, region_range)) * scale) + vec2(0.5);
    highp vec2 mod_texel = texel_floored + f;
    highp vec3 res = texture(Source, mod_texel / params.SourceSize.xy).xyz;
    highp vec2 sine_comp = vec2(params.SCANLINE_HORIZONTAL_MODULATION, params.SCANLINE_VERTICAL_MODULATION);
    highp vec3 scanline = res * (params.SCANLINE_BASE_BRIGHTNESS + dot(sine_comp * sin(vTexCoord * omega), vec2(1.0)));
    FragColor = vec4(scanline, 1.0);
}

