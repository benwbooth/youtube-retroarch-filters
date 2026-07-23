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
    highp float scale;
    highp float ghost;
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
    highp float scale = params.scale;
    highp float y = ((params.SourceSize.y / scale) * uv.y) + mod(float(params.FrameCount), 2.0);
    highp vec4 offset = texture(Source, uv + vec2(0.0, params.SourceSize.w * scale));
    bvec4 _100 = bvec4(mod(y, 2.0) > 0.999989986419677734375);
    highp vec4 deint_current = vec4(_100.x ? offset.x : current.x, _100.y ? offset.y : current.y, _100.z ? offset.z : current.z, _100.w ? offset.w : current.w);
    FragColor = deint_current;
    if (!(params.ghost != 0.0))
    {
        return;
    }
    highp float y2 = ((params.SourceSize.y / scale) * uv.y) + clamp(1.0 - mod(float(params.FrameCount), 2.0), 0.0, 1.0);
    highp vec4 prev = texture(OriginalHistory1, uv);
    highp vec4 prev_offset = texture(OriginalHistory1, uv + vec2(0.0, params.SourceSize.w * scale));
    bvec4 _148 = bvec4(mod(y2, 2.0) > 0.999989986419677734375);
    highp vec4 deint_prev = vec4(_148.x ? prev_offset.x : prev.x, _148.y ? prev_offset.y : prev.y, _148.z ? prev_offset.z : prev.z, _148.w ? prev_offset.w : prev.w);
    FragColor = mix(deint_current, deint_prev, vec4(0.5));
}

