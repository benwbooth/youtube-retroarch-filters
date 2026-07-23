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
    highp vec2 uv = vTexCoord - (params.SourceSize.zw * 0.25);
    highp vec2 uv_shift = params.SourceSize.zw;
    highp vec3 src = texture(Source, uv).xyz;
    highp vec3 dither_h_zone = vec3(float(all(equal(texture(Source, uv + vec2(0.0, uv_shift.y)).xyz, texture(Source, uv - vec2(0.0, uv_shift.y)).xyz))));
    dither_h_zone = vec3(smoothstep(0.20000000298023223876953125, 1.0, dot(dither_h_zone, vec3(0.3333300054073333740234375))));
    highp vec3 safe_zone = vec3(abs(dot(texture(Source, uv).xyz - texture(Source, uv - vec2(0.0, uv_shift.y)).xyz, vec3(0.33329999446868896484375))));
    safe_zone = vec3(lessThan(safe_zone, vec3(0.449999988079071044921875)));
    highp vec3 blur_v = (texture(Source, uv).xyz + texture(Source, uv - vec2(0.0, uv_shift.y)).xyz) * 0.5;
    highp vec3 finalcolor = mix(src, blur_v, dither_h_zone * safe_zone);
    FragColor = vec4(finalcolor, 1.0);
}

