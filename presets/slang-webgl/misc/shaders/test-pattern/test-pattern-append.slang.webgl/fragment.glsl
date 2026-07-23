#version 300 es
precision highp float;
precision highp int;

const int _35[5] = int[](7, 6, 6, 6, 6);
const vec3 _58[70] = vec3[](vec3(0.0), vec3(1.0), vec3(0.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0, 1.0, 0.0), vec3(0.0), vec3(0.0, 0.0, 1.0), vec3(0.0), vec3(0.0, 1.0, 1.0), vec3(0.0), vec3(1.0, 0.0, 1.0), vec3(0.0), vec3(1.0, 1.0, 0.0), vec3(0.5), vec3(0.5, 0.0, 0.0), vec3(0.5), vec3(0.0, 0.5, 0.0), vec3(0.5), vec3(0.0, 0.0, 0.5), vec3(0.5), vec3(0.0, 0.5, 0.5), vec3(0.5), vec3(0.5, 0.0, 0.5), vec3(0.5), vec3(0.5, 0.5, 0.0), vec3(0.0), vec3(0.0), vec3(1.0), vec3(1.0, 0.0, 0.0), vec3(1.0), vec3(0.0, 1.0, 0.0), vec3(1.0), vec3(0.0, 0.0, 1.0), vec3(1.0), vec3(0.0, 1.0, 1.0), vec3(1.0), vec3(1.0, 0.0, 1.0), vec3(1.0), vec3(1.0, 1.0, 0.0), vec3(0.0), vec3(0.0), vec3(0.5, 0.0, 0.0), vec3(0.5, 0.5, 0.0), vec3(0.5, 0.5, 0.0), vec3(0.0, 0.5, 0.0), vec3(0.0, 0.5, 0.0), vec3(0.0, 0.5, 0.5), vec3(0.0, 0.5, 0.5), vec3(0.0, 0.0, 0.5), vec3(0.0, 0.0, 0.5), vec3(0.5, 0.0, 0.5), vec3(0.5, 0.0, 0.5), vec3(0.5, 0.0, 0.0), vec3(0.0), vec3(0.0), vec3(1.0, 0.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(1.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 0.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 1.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(0.0, 0.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(0.0), vec3(0.0));
const int _62[5] = int[](15, 8, 15, 8, 15);
const float _81[15] = float[](0.0, 27.0, 49.0, 71.0, 87.0, 103.0, 119.0, 130.0, 146.0, 157.0, 174.0, 190.0, 206.0, 228.0, 255.0);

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
    highp float tp_test_pattern;
    highp float tp_test_pattern_split;
    highp float tp_split_brightness;
    highp float tp_bars_stepcount;
    highp float tp_bars_spacing;
    highp float tp_bars_genesis;
    highp float tp_spectrum_zoom;
    highp float tp_nespal_palette;
    highp float tp_univ_border_left;
    highp float tp_univ_border_right;
    highp float tp_univ_border_top;
    highp float tp_univ_border_bottom;
};

uniform Push params;

uniform highp sampler2D tpAllPalettes;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 colorRamps(highp vec2 pos, int rampType)
{
    int numRamps = _35[rampType];
    int _96;
    if (params.tp_bars_genesis < 0.5)
    {
        _96 = int(params.tp_bars_stepcount + 0.5);
    }
    else
    {
        _96 = _62[rampType];
    }
    int numSteps = _96;
    int x = int(pos.x * float(numSteps));
    int y = int(pos.y * float(numRamps));
    highp float portion = mod(pos.y * float(numRamps), 1.0);
    if (portion > (0.5 * (1.0 - params.tp_bars_spacing)))
    {
        return vec3(-1.0);
    }
    highp vec3 result = mix(_58[(((rampType * 7) * 2) + (y * 2)) + 0], _58[(((rampType * 7) * 2) + (y * 2)) + 1], vec3(float(x) / float(numSteps - 1)));
    if (params.tp_bars_genesis > 0.5)
    {
        for (int i = 0; i < 3; i++)
        {
            result[i] = _81[int((clamp(result[i], 0.0, 1.0) * 14.0) + 0.5)] / 255.0;
        }
    }
    return result;
}

highp vec3 hsvSpectrum(highp vec2 pos, bool widenKeyAreas)
{
    return vec3(-1.0);
}

highp vec3 nesFullPalette(highp vec2 pos)
{
    if (mod(pos.x, 0.0625) > 0.03125)
    {
        return vec3(-1.0);
    }
    highp float hue = floor(pos.x * 16.0) / 15.0;
    highp float emphasis = floor(pos.y * 8.0) / 7.0;
    highp float level = floor(4.0 * ((pos.y * 8.0) - floor(pos.y * 8.0))) / 3.0;
    if (params.tp_nespal_palette < (-0.5))
    {
        return vec3(hue, level, emphasis);
    }
    else
    {
        int index = (int(0.5 + (hue * 15.0)) + (16 * int(0.5 + (level * 3.0)))) + (64 * int(0.5 + (emphasis * 7.0)));
        return texture(tpAllPalettes, vec2((float(index) + 0.5) / float(textureSize(tpAllPalettes, 0).x), (params.tp_nespal_palette + 0.5) / float(textureSize(tpAllPalettes, 0).y))).xyz;
    }
}

void main()
{
    if (params.tp_test_pattern_split < 0.5)
    {
        FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0);
        return;
    }
    if (params.tp_test_pattern < 0.5)
    {
        FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0);
        return;
    }
    highp vec2 pos = vec2((vTexCoord.x - params.tp_univ_border_left) / ((1.0 - params.tp_univ_border_right) - params.tp_univ_border_left), (vTexCoord.y - params.tp_univ_border_top) / ((1.0 - params.tp_univ_border_bottom) - params.tp_univ_border_top));
    bool _375 = pos.x <= 0.0;
    bool _382;
    if (!_375)
    {
        _382 = pos.x >= 1.0;
    }
    else
    {
        _382 = _375;
    }
    bool _389;
    if (!_382)
    {
        _389 = pos.y <= 0.0;
    }
    else
    {
        _389 = _382;
    }
    bool _396;
    if (!_389)
    {
        _396 = pos.y >= 1.0;
    }
    else
    {
        _396 = _389;
    }
    if (_396)
    {
        FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0);
        return;
    }
    highp vec3 result;
    if (params.tp_test_pattern < 5.5)
    {
        highp vec2 param = pos;
        int param_1 = int((params.tp_test_pattern - 1.0) + 0.5);
        result = colorRamps(param, param_1);
    }
    else
    {
        if (params.tp_test_pattern < 7.5)
        {
            highp vec2 param_2 = pos;
            bool param_3 = params.tp_test_pattern > 6.5;
            result = hsvSpectrum(param_2, param_3);
        }
        else
        {
            highp vec2 param_4 = pos;
            result = nesFullPalette(param_4);
        }
    }
    if (all(equal(result, vec3(-1.0))))
    {
        FragColor = vec4(texture(Source, vTexCoord).xyz, 1.0);
        return;
    }
    result *= params.tp_split_brightness;
    FragColor = vec4(result, 1.0);
}

