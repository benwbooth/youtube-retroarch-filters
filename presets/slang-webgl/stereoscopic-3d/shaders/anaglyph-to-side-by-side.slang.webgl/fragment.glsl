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
    highp float eye_sep;
    highp float y_loc;
    highp float BOTH;
    highp float ana_zoom;
    highp float WIDTH;
    highp float HEIGHT;
    highp float palette;
    highp float warp_enable;
    highp float warpX;
    highp float warpY;
    highp float anaglyph_selector;
    highp float eye_swap;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec2 Warp(inout highp vec2 pos)
{
    pos = (pos * 2.0) - vec2(1.0);
    pos *= vec2(1.0 + ((pos.y * pos.y) * params.warpX), 1.0 + ((pos.x * pos.x) * params.warpY));
    return (pos * 0.5) + vec2(0.5);
}

void main()
{
    highp vec2 _65;
    if (params.warp_enable > 0.5)
    {
        highp vec2 param = vTexCoord - vec2(params.eye_sep, params.y_loc);
        highp vec2 _80 = Warp(param);
        _65 = _80;
    }
    else
    {
        _65 = vTexCoord - vec2(params.eye_sep, params.y_loc);
    }
    highp vec2 coord1 = _65;
    highp vec2 _94;
    if (params.warp_enable > 0.5)
    {
        highp vec2 param_1 = vTexCoord + vec2(params.eye_sep, -params.y_loc);
        highp vec2 _106 = Warp(param_1);
        _94 = _106;
    }
    else
    {
        _94 = vTexCoord + vec2(params.eye_sep, -params.y_loc);
    }
    highp vec2 coord2 = _94;
    highp vec4 frame1;
    highp vec4 frame2;
    if (params.eye_swap < 0.5)
    {
        frame1 = texture(Source, coord1);
        frame2 = texture(Source, coord2);
    }
    else
    {
        frame1 = texture(Source, coord2);
        frame2 = texture(Source, coord1);
    }
    if (params.anaglyph_selector == 0.0)
    {
        highp float _151 = frame1.x;
        highp vec3 _153 = vec3(_151);
        frame1.x = _153.x;
        frame1.y = _153.y;
        frame1.z = _153.z;
        highp float _162 = frame2.y;
        highp float _164 = frame2.z;
        highp vec3 _166 = vec3(max(_162, _164));
        frame2.x = _166.x;
        frame2.y = _166.y;
        frame2.z = _166.z;
    }
    else
    {
        if (params.anaglyph_selector == 1.0)
        {
            highp float _180 = frame1.x;
            highp float _182 = frame1.z;
            highp vec3 _184 = vec3(max(_180, _182));
            frame1.x = _184.x;
            frame1.y = _184.y;
            frame1.z = _184.z;
            highp float _192 = frame2.y;
            highp vec3 _193 = vec3(_192);
            frame2.x = _193.x;
            frame2.y = _193.y;
            frame2.z = _193.z;
        }
        else
        {
            highp float _202 = frame1.x;
            highp float _204 = frame1.y;
            highp vec3 _206 = vec3(max(_202, _204));
            frame1.x = _206.x;
            frame1.y = _206.y;
            frame1.z = _206.z;
            highp float _214 = frame2.z;
            highp vec3 _215 = vec3(_214);
            frame2.x = _215.x;
            frame2.y = _215.y;
            frame2.z = _215.z;
        }
    }
    if (params.palette > 0.5)
    {
        FragColor = frame1 + frame2;
    }
    else
    {
        FragColor = vec4(frame1.x + frame2.x, 0.0, 0.0, 1.0);
    }
}

