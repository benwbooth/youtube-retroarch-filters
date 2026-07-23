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
    highp float mThresh;
    highp float debug;
    highp float modePicker;
    highp float bff;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D OriginalHistory1;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
in highp float is_interlaced;
highp float motionThreshold;

highp float colDiff(highp vec3 color1, highp vec3 color2)
{
    highp vec3 diff = color1 - color2;
    highp float distanceSq = dot(diff, diff);
    return sqrt(distanceSq);
}

void main()
{
    motionThreshold = params.mThresh;
    highp vec4 current = texture(Source, vTexCoord);
    FragColor = current;
    if (!(is_interlaced != 0.0))
    {
        return;
    }
    highp float scale = params.scale;
    highp vec2 halfTexel = vec2(0.0, (0.499989986419677734375 * params.SourceSize.w) * scale);
    highp vec4 halfUp = texture(Source, vTexCoord - halfTexel);
    highp vec4 halfDown = texture(Source, vTexCoord + halfTexel);
    highp vec4 weave = current;
    highp vec4 mixed = mix(halfUp, halfDown, vec4(0.5));
    highp vec3 param = halfUp.xyz;
    highp vec3 param_1 = halfDown.xyz;
    highp float upVsDown = colDiff(param, param_1);
    highp vec3 param_2 = halfUp.xyz;
    highp vec3 param_3 = current.xyz;
    highp float upVsCurr = colDiff(param_2, param_3);
    highp vec3 param_4 = halfDown.xyz;
    highp vec3 param_5 = current.xyz;
    highp float downVsCurr = colDiff(param_4, param_5);
    bool isCombed = ((upVsCurr > motionThreshold) || (downVsCurr > motionThreshold)) && (upVsDown > motionThreshold);
    bvec4 _141 = bvec4(isCombed);
    highp vec4 blended = vec4(_141.x ? mixed.x : weave.x, _141.y ? mixed.y : weave.y, _141.z ? mixed.z : weave.z, _141.w ? mixed.w : weave.w);
    highp vec2 uv = (vTexCoord * params.SourceSize.xy) - vec2(0.5);
    uv = (floor(uv) + vec2(0.5)) * params.SourceSize.zw;
    highp float y = (((params.SourceSize.y / scale) * uv.y) + mod(float(params.FrameCount), 2.0)) + params.bff;
    highp vec4 offset = texture(Source, uv + vec2(0.0, params.SourceSize.w * scale));
    highp vec4 _196;
    if (mod(y, 2.0) > 0.999989986419677734375)
    {
        _196 = offset;
    }
    else
    {
        _196 = texture(Source, uv);
    }
    highp vec4 bobbed = _196;
    bobbed = mix(weave, bobbed, vec4(float(isCombed)));
    FragColor = mix(blended, bobbed, vec4(params.modePicker));
    highp vec4 _223;
    if (params.debug > 0.5)
    {
        _223 = vec4(float(isCombed));
    }
    else
    {
        _223 = FragColor;
    }
    FragColor = _223;
}

