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
    highp float border;
    highp float mute_colors;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord[9];
layout(location = 0) out highp vec4 FragColor;
highp vec2 OGL2Param;

void main()
{
    OGL2Param = vec2(params.border, params.border);
    highp vec3 c00 = texture(Source, vTexCoord[5]).xyz;
    highp vec3 c10 = texture(Source, vTexCoord[1]).xyz;
    highp vec3 c20 = texture(Source, vTexCoord[8]).xyz;
    highp vec3 c01 = texture(Source, vTexCoord[3]).xyz;
    highp vec3 c11 = texture(Source, vTexCoord[0]).xyz;
    highp vec3 c21 = texture(Source, vTexCoord[4]).xyz;
    highp vec3 c02 = texture(Source, vTexCoord[7]).xyz;
    highp vec3 c12 = texture(Source, vTexCoord[2]).xyz;
    highp vec3 c22 = texture(Source, vTexCoord[6]).xyz;
    highp vec3 dt = vec3(1.0);
    highp float d1 = dot(abs(c00 - c22), dt);
    highp float d2 = dot(abs(c20 - c02), dt);
    highp float hl = dot(abs(c01 - c21), dt);
    highp float vl = dot(abs(c10 - c12), dt);
    highp float d = (0.5 * (((d1 + d2) + hl) + vl)) / (dot(c11, dt) + 0.1500000059604644775390625);
    highp float lc;
    if (params.mute_colors < 0.5)
    {
        lc = 4.0 * length(c11);
        highp float f = fract(lc);
        f *= f;
        lc = (0.25 * (floor(lc) + (f * f))) + 0.0500000007450580596923828125;
        c11 = normalize(c11) * 4.0;
        highp vec3 frct = fract(c11);
        frct *= frct;
        c11 = (floor(c11) + (dt * 0.0500000007450580596923828125)) + (frct * frct);
        highp vec3 _201 = c11 * ((0.25 * lc) * (1.10000002384185791015625 - (d * sqrt(d))));
        FragColor.x = _201.x;
        FragColor.y = _201.y;
        FragColor.z = _201.z;
        return;
    }
    else
    {
        lc = 5.0 * length(c11);
        lc = 0.20000000298023223876953125 * (floor(lc) + pow(fract(lc), 4.0));
        c11 = normalize(c11) * 4.0;
        highp vec3 frct_1 = fract(c11);
        frct_1 *= frct_1;
        c11 = floor(c11) + (frct_1 * frct_1);
        c11 = (c11 * 0.25) * lc;
        lc *= 0.57700002193450927734375;
        c11 = mix(c11, dt * lc, vec3(lc));
        highp vec3 _260 = c11 * (1.10000002384185791015625 - pow(d, 1.5));
        FragColor.x = _260.x;
        FragColor.y = _260.y;
        FragColor.z = _260.z;
    }
}

