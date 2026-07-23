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
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
    highp float aspect_x;
    highp float aspect_y;
    highp float border_zoom;
    highp float BRIGHTNESS;
    highp float integer_scale;
    highp float overscale;
    highp float scanline_toggle;
    highp float interp_toggle;
    highp float THICKNESS;
    highp float DARKNESS;
    highp float OS_MASK_TOP;
    highp float OS_MASK_BOTTOM;
    highp float OS_MASK_LEFT;
    highp float OS_MASK_RIGHT;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D Reference;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 tex_border;

highp vec2 interp_coord(highp vec2 coord, highp vec2 texture_size)
{
    highp vec2 p = coord;
    p = (p * texture_size) + vec2(0.5);
    highp vec2 i = floor(p);
    highp vec2 f = p - i;
    f = (((f * f) * f) * f) * ((f * ((f * ((f * (-20.0)) + vec2(70.0))) - vec2(84.0))) + vec2(35.0));
    p = i + f;
    p = ((p - vec2(0.5)) * 1.0) / texture_size;
    return p;
}

highp vec4 scanlines(highp vec4 frame, highp vec2 coord, highp vec2 texture_size, highp vec2 video_size, highp vec2 output_size)
{
    highp float lines = fract(coord.y * texture_size.y);
    highp float scale_factor = floor((output_size.y / video_size.y) + 0.4999000132083892822265625);
    highp float lightness = 1.0 - params.DARKNESS;
    bool _73 = params.scanline_toggle > 0.5;
    bool _84;
    if (_73)
    {
        _84 = lines < ((1.0 / scale_factor) * params.THICKNESS);
    }
    else
    {
        _84 = _73;
    }
    highp vec4 _85;
    if (_84)
    {
        _85 = frame * vec4(lightness);
    }
    else
    {
        _85 = frame;
    }
    return _85;
}

highp vec4 border(highp vec2 texture_size, highp vec2 video_size, highp vec2 output_size, highp float frame_count, highp vec2 tex, highp sampler2D decal, highp vec2 tex_border_1, highp sampler2D ORIG)
{
    highp vec4 effect = texture(decal, tex_border_1);
    effect += vec4(vec3(params.BRIGHTNESS), effect.w);
    highp vec2 _169;
    if (params.interp_toggle < 0.5)
    {
        _169 = tex;
    }
    else
    {
        highp vec2 param = tex;
        highp vec2 param_1 = texture_size;
        _169 = interp_coord(param, param_1);
    }
    highp vec2 coord = _169;
    highp vec4 frame = texture(ORIG, coord);
    highp vec4 param_2 = frame;
    highp vec2 param_3 = tex;
    highp vec2 param_4 = texture_size;
    highp vec2 param_5 = video_size;
    highp vec2 param_6 = output_size;
    frame = scanlines(param_2, param_3, param_4, param_5, param_6);
    highp vec2 fragcoord = coord;
    bool _204 = fragcoord.x < (1.0 - params.OS_MASK_RIGHT);
    bool _215;
    if (_204)
    {
        _215 = fragcoord.x > (0.0 + params.OS_MASK_LEFT);
    }
    else
    {
        _215 = _204;
    }
    bool _225;
    if (_215)
    {
        _225 = fragcoord.y < (1.0 - params.OS_MASK_BOTTOM);
    }
    else
    {
        _225 = _215;
    }
    bool _235;
    if (_225)
    {
        _235 = fragcoord.y > (0.0 + params.OS_MASK_TOP);
    }
    else
    {
        _235 = _225;
    }
    if (_235)
    {
        return frame;
    }
    else
    {
        return effect;
    }
}

void main()
{
    highp vec2 param = params.SourceSize.xy;
    highp vec2 param_1 = params.SourceSize.xy;
    highp vec2 param_2 = params.OutputSize.xy;
    highp float param_3 = float(params.FrameCount);
    highp vec2 param_4 = vTexCoord;
    highp vec2 param_5 = tex_border;
    FragColor = border(param, param_1, param_2, param_3, param_4, Source, param_5, Reference);
}

