#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 FinalViewportSize;
    highp vec4 OutputSize;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp float sharp1;
    highp float sharp2;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 OneTexel = params.SourceSize.zw;
    highp vec2 OGL2Pos = vTexCoord * params.SourceSize.xy;
    highp vec2 pC4 = (floor(OGL2Pos) * OneTexel) + (OneTexel * 0.5);
    highp vec2 coord4 = vec2(0.0);
    highp vec2 coord2 = vec2(OneTexel.x, 0.0);
    highp vec2 coord1 = vec2(0.0, OneTexel.y);
    highp vec2 coord3 = vec2(OneTexel.x, OneTexel.y);
    highp vec4 s4 = texture(Source, pC4 + coord4);
    highp vec4 s2 = texture(Source, pC4 + coord2);
    highp vec4 s1 = texture(Source, pC4 + coord1);
    highp vec4 s3 = texture(Source, pC4 + coord3);
    highp float fu = pow(fract(OGL2Pos.x), params.sharp1);
    highp float fv = pow(fract(OGL2Pos.y), params.sharp2);
    highp vec4 tmp1 = mix(s4, s2, vec4(fu));
    highp vec4 tmp2 = mix(s1, s3, vec4(fu));
    highp vec4 t0 = mix(tmp1, tmp2, vec4(fv));
    FragColor = t0;
}

