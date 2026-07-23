#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    highp float RETRO_PIXEL_SIZE;
    highp float RETRO_COLOR_BOOST;
    highp float RETRO_GAMMA_IN;
    highp float RETRO_GAMMA_OUT;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 p = vTexCoord;
    p = (p * global.SourceSize.xy) + vec2(0.5);
    highp vec2 i = floor(p);
    highp vec2 f = p - i;
    f = ((f * f) * f) * ((f * ((f * 6.0) - vec2(15.0))) + vec2(10.0));
    p = i + f;
    p = (p - vec2(0.5)) * global.SourceSize.zw;
    highp vec3 E = pow(texture(Source, p).xyz, vec3(param.RETRO_GAMMA_IN));
    highp vec2 fp = fract(p * global.SourceSize.xy);
    highp vec2 ps = global.SourceSize.xy * global.OutputSize.zw;
    highp vec2 fr = clamp(clamp(fp + (ps * 0.5), vec2(0.0), vec2(1.0)) - vec2(param.RETRO_PIXEL_SIZE), vec2(0.0), ps) / ps;
    highp float max_coord = max(fr.x, fr.y);
    highp vec3 res = mix(E * (1.03999996185302734375 + (fp.x * fp.y)), E * 0.36000001430511474609375, vec3(max_coord));
    FragColor = vec4(clamp(pow(res * param.RETRO_COLOR_BOOST, vec3(1.0 / param.RETRO_GAMMA_OUT)), vec3(0.0), vec3(1.0)), 1.0);
}

