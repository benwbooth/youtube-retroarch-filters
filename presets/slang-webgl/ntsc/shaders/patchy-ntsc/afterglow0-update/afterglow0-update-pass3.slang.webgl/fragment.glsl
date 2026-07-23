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
    highp float TNTC;
    highp float LS;
    highp float LUTLOW;
    highp float LUTBR;
    highp float CP;
    highp float CS;
    highp float WP;
    highp float wp_saturation;
    highp float AS_upd;
    highp float sat_upd;
    highp float BP;
    highp float vigstr;
    highp float vigdef;
    highp float sega_fix;
    highp float pre_bb;
    highp float contr;
};

uniform Push params;

uniform highp sampler2D AfterglowUpdPre;
uniform highp sampler2D AfterglowUpd;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 imgColor = texture(AfterglowUpdPre, vTexCoord);
    highp vec4 aftglow = texture(AfterglowUpd, vTexCoord);
    highp float w = 1.0 - aftglow.w;
    highp float l = length(aftglow.xyz);
    highp vec4 _48 = aftglow;
    highp vec3 _61 = (normalize(pow(_48.xyz + vec3(0.00999999977648258209228515625), vec3(params.sat_upd))) * (params.AS_upd * w)) * l;
    aftglow.x = _61.x;
    aftglow.y = _61.y;
    aftglow.z = _61.z;
    FragColor = vec4(imgColor.xyz + aftglow.xyz, 1.0);
}

