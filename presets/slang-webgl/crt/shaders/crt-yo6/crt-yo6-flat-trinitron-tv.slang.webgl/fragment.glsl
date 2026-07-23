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
    highp float TVL;
    highp float VSIZE;
    highp float VZOOM;
    highp float VOFF;
    highp float VOFFC;
    highp float GAMMA;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D TEX;

in highp vec2 vXY;
in highp vec4 patNFO;
in highp float vOff;
in highp vec4 crtSize;
layout(location = 0) out highp vec4 FragColor;

highp float clip_px(highp vec2 pos)
{
    highp vec2 s = (sign(pos) + vec2(1.0)) / vec2(2.0);
    return s.x * s.y;
}

void main()
{
    highp float row = (floor(vXY.y / patNFO.y) + vOff) + 0.5;
    highp vec3 dst = vec3(0.0);
    for (int ch = 0; ch < 3; ch++)
    {
        highp vec2 xy = vXY + vec2(float(1 - ch) * patNFO.z, 0.0);
        highp float col = floor(xy.x / patNFO.x) + 0.5;
        highp vec3 src = texture(Source, vec2(col / crtSize.z, row / params.SourceSize.y)).xyz;
        highp vec2 uv = vec2(floor(pow(src[ch], params.GAMMA) * 255.0) * patNFO.x, patNFO.w) + mod(xy, patNFO.xy);
        dst[ch] = texture(TEX, uv / vec2(2560.0, 117.0)).x;
    }
    highp vec2 param = vec2(row, params.SourceSize.y - row);
    highp vec2 param_1 = vXY;
    highp vec2 param_2 = crtSize.xy - vXY;
    highp float clip = (clip_px(param) * clip_px(param_1)) * clip_px(param_2);
    FragColor = vec4(dst * clip, 1.0);
}

