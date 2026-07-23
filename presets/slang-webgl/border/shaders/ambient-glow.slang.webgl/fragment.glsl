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
    highp float integer_scale;
    highp float overscale;
    highp float effect;
    highp float scanline_toggle;
    highp float SCANLINE_BASE_BRIGHTNESS;
    highp float SCANLINE_SINE_COMP_A;
    highp float SCANLINE_SINE_COMP_B;
    highp float interp_toggle;
    highp float OS_MASK_TOP;
    highp float OS_MASK_BOTTOM;
    highp float OS_MASK_LEFT;
    highp float OS_MASK_RIGHT;
    highp float aspect_x;
    highp float aspect_y;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D Original;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 screen_coord;
in highp vec2 border_coord;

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

highp vec4 scanline(highp vec2 coord, highp vec4 frame)
{
    highp vec2 omega = vec2(3.141499996185302734375 * params.OutputSize.x, 6.28299999237060546875 * params.SourceSize.y);
    highp vec2 sine_comp = vec2(params.SCANLINE_SINE_COMP_A, params.SCANLINE_SINE_COMP_B);
    highp vec3 res = frame.xyz;
    highp vec3 scanline_1 = res * (params.SCANLINE_BASE_BRIGHTNESS + dot(sine_comp * sin(coord * omega), vec2(1.0)));
    return vec4(scanline_1.x, scanline_1.y, scanline_1.z, 1.0);
}

highp vec4 border(highp vec2 screen_coord_1, highp vec2 border_coord_1, highp vec2 texture_size, highp vec2 video_size, highp vec2 output_size, highp float frame_count, highp sampler2D decal)
{
    highp vec4 color = (texture(Source, border_coord_1, 10.0) * 1.25) + vec4(0.125);
    highp vec4 background = (color * color) * params.effect;
    highp vec2 _169;
    if (params.interp_toggle < 0.5)
    {
        _169 = screen_coord_1;
    }
    else
    {
        highp vec2 param = screen_coord_1;
        highp vec2 param_1 = texture_size;
        _169 = interp_coord(param, param_1);
    }
    highp vec2 coord = _169;
    highp vec4 frame = texture(decal, coord);
    highp vec4 _188;
    if (params.scanline_toggle > 0.5)
    {
        highp vec2 param_2 = coord;
        highp vec4 param_3 = frame;
        _188 = scanline(param_2, param_3);
    }
    else
    {
        _188 = frame;
    }
    frame = _188;
    highp vec2 fragcoord = coord;
    bool _207 = fragcoord.x < (1.0 - params.OS_MASK_RIGHT);
    bool _218;
    if (_207)
    {
        _218 = fragcoord.x > (0.0 + params.OS_MASK_LEFT);
    }
    else
    {
        _218 = _207;
    }
    bool _228;
    if (_218)
    {
        _228 = fragcoord.y < (1.0 - params.OS_MASK_BOTTOM);
    }
    else
    {
        _228 = _218;
    }
    bool _238;
    if (_228)
    {
        _238 = fragcoord.y > (0.0 + params.OS_MASK_TOP);
    }
    else
    {
        _238 = _228;
    }
    if (_238)
    {
        return frame;
    }
    else
    {
        return background;
    }
}

void main()
{
    highp vec2 param = screen_coord;
    highp vec2 param_1 = border_coord;
    highp vec2 param_2 = params.SourceSize.xy;
    highp vec2 param_3 = params.SourceSize.xy;
    highp vec2 param_4 = params.OutputSize.xy;
    highp float param_5 = float(params.FrameCount);
    FragColor = border(param, param_1, param_2, param_3, param_4, param_5, Original);
}

