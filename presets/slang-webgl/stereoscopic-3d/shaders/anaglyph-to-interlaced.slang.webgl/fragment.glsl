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
    highp float anaglyph_selector;
    highp float eye_swap;
    highp float red;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
bool eye;

void main()
{
    eye = params.eye_swap != 0.0;
    highp vec3 img = texture(Source, vTexCoord).xyz;
    highp float frame1;
    highp float frame2;
    if (params.anaglyph_selector == 0.0)
    {
        frame1 = img.x;
        frame2 = max(img.y, img.z);
    }
    else
    {
        if (params.anaglyph_selector == 1.0)
        {
            frame1 = max(img.x, img.z);
            frame2 = img.y;
        }
        else
        {
            frame1 = max(img.x, img.y);
            frame2 = img.z;
        }
    }
    bool oscillator = mod(floor(vTexCoord.y * params.OutputSize.y), 2.0) != 0.0;
    bool _91;
    if (eye)
    {
        _91 = oscillator;
    }
    else
    {
        _91 = !oscillator;
    }
    oscillator = _91;
    highp float comb = oscillator ? frame1 : frame2;
    highp float palette = mix(comb, 0.0, params.red);
    FragColor = vec4(comb, palette, palette, 1.0);
}

