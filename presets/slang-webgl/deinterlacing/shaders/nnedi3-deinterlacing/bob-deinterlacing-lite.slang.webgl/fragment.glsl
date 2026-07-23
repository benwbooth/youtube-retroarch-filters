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
uniform highp sampler2D OriginalHistory1;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp float is_interlaced;

void main()
{
    highp vec2 uv = (vTexCoord * params.SourceSize.xy) - vec2(0.5);
    uv = (floor(uv) + vec2(0.5)) * params.SourceSize.zw;
    highp vec4 current = texture(Source, uv);
    FragColor = current;
    if (!(is_interlaced != 0.0))
    {
        return;
    }
    highp float y = (params.SourceSize.y * uv.y) + mod(float(params.FrameCount), 2.0);
    highp vec4 offset = texture(Source, uv + vec2(0.0, params.SourceSize.w));
    bvec4 _92 = bvec4(mod(y, 2.0) > 0.999989986419677734375);
    highp vec4 deint_current = vec4(_92.x ? offset.x : current.x, _92.y ? offset.y : current.y, _92.z ? offset.z : current.z, _92.w ? offset.w : current.w);
    FragColor = deint_current;
}

