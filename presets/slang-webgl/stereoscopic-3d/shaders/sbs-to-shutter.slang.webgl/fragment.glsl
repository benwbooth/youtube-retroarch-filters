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
    highp float split_dist;
    highp float shutter_zoom;
    highp float shutter_eye_swap;
    highp float aspect_mod;
    highp float crop;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 leftCoord;
in highp vec2 rightCoord;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 oscillator;
in highp vec2 vTexCoord;

void main()
{
    highp vec4 left_eye = texture(Source, leftCoord);
    bool _27 = leftCoord.x < 1.0;
    bool _41;
    if (_27)
    {
        _41 = leftCoord.x > params.crop;
    }
    else
    {
        _41 = _27;
    }
    bvec4 _46 = bvec4(_41);
    left_eye = vec4(_46.x ? left_eye.x : vec4(0.0).x, _46.y ? left_eye.y : vec4(0.0).y, _46.z ? left_eye.z : vec4(0.0).z, _46.w ? left_eye.w : vec4(0.0).w);
    highp vec4 right_eye = texture(Source, rightCoord);
    bool _55 = rightCoord.x > 0.0;
    bool _63;
    if (_55)
    {
        _63 = rightCoord.x < params.crop;
    }
    else
    {
        _63 = _55;
    }
    bvec4 _65 = bvec4(_63);
    right_eye = vec4(_65.x ? right_eye.x : vec4(0.0).x, _65.y ? right_eye.y : vec4(0.0).y, _65.z ? right_eye.z : vec4(0.0).z, _65.w ? right_eye.w : vec4(0.0).w);
    highp float _76;
    if (params.shutter_eye_swap != 0.0)
    {
        _76 = oscillator.x;
    }
    else
    {
        _76 = oscillator.y;
    }
    FragColor = mix(left_eye, right_eye, vec4(_76));
}

