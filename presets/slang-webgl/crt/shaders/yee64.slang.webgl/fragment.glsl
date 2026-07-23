#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 FinalViewportSize;
};

uniform UBO global;

struct Push
{
    highp float viewSizeHD;
    highp float brightness;
    highp float intensityR;
    highp float intensityG;
    highp float intensityB;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
int viewSizeHD;

void main()
{
    viewSizeHD = int(params.viewSizeHD);
    highp vec2 _textureSize = params.SourceSize.xy;
    highp vec2 viewSize = global.FinalViewportSize.xy;
    highp vec2 pixelSize = params.OriginalSize.xy;
    highp vec2 texelPos = (_textureSize / pixelSize) * vTexCoord;
    highp vec4 size = (pixelSize / _textureSize).xyxy * texelPos.xyxy;
    highp vec2 _exp = ((size.zw * _textureSize) + (-floor(size.zw * _textureSize))) + vec2(-0.5);
    highp vec4 factor = vec4(0.0);
    factor.x = pow(2.0, pow((-1.0) - _exp.x, 2.0) * (-3.0));
    factor.y = pow(2.0, pow(1.0 - _exp.x, 2.0) * (-3.0));
    factor.z = pow(2.0, pow((-2.0) - _exp.x, 2.0) * (-3.0));
    factor.w = pow(2.0, pow(2.0 - _exp.x, 2.0) * (-3.0));
    highp float factor2 = pow(2.0, pow(_exp.x, 2.0) * (-3.0));
    highp vec3 power = vec3(0.0);
    power.x = pow(2.0, pow(_exp.y, 2.0) * (-8.0));
    power.y = pow(2.0, pow((-_exp.y) + (-1.0), 2.0) * (-8.0));
    power.z = pow(2.0, pow((-_exp.y) + 1.0, 2.0) * (-8.0));
    highp vec2 viewPos = floor(texelPos * viewSize) + vec2(0.5);
    highp float intencityPos = fract(((viewPos.y * 3.0) + viewPos.x) * 0.16666699945926666259765625);
    highp vec3 intencity = vec3(params.intensityR, params.intensityG, params.intensityB);
    highp vec4 scanlineIntencity = vec4(0.0);
    if (intencityPos < 0.333000004291534423828125)
    {
        scanlineIntencity.x = intencity.x;
        scanlineIntencity.y = intencity.y;
        scanlineIntencity.z = intencity.z;
    }
    else
    {
        if (intencityPos < 0.66600000858306884765625)
        {
            scanlineIntencity.x = intencity.zxy.x;
            scanlineIntencity.y = intencity.zxy.y;
            scanlineIntencity.z = intencity.zxy.z;
        }
        else
        {
            scanlineIntencity.x = intencity.yzx.x;
            scanlineIntencity.y = intencity.yzx.y;
            scanlineIntencity.z = intencity.yzx.z;
        }
    }
    highp vec3 color1 = (texture(Source, (floor((size.zw * _textureSize) + vec2(1.0, -1.0)) + vec2(0.5)) / _textureSize).xyz * factor.y) * params.brightness;
    highp vec3 color2 = (texture(Source, (floor((size.zw * _textureSize) + vec2(-2.0, 0.0)) + vec2(0.5)) / _textureSize).xyz * factor.z) * params.brightness;
    highp vec3 color3 = (texture(Source, (floor((size.zw * _textureSize) + vec2(-1.0, 0.0)) + vec2(0.5)) / _textureSize).xyz * factor.x) * params.brightness;
    highp vec3 color4 = (texture(Source, (floor((size.zw * _textureSize) + vec2(1.0, 0.0)) + vec2(0.5)) / _textureSize).xyz * factor.y) * params.brightness;
    highp vec3 color5 = (texture(Source, (floor((size.zw * _textureSize) + vec2(0.0)) + vec2(0.5)) / _textureSize).xyz * factor2) * params.brightness;
    highp vec3 color6 = (texture(Source, (floor((size.zw * _textureSize) + vec2(-1.0, 1.0)) + vec2(0.5)) / _textureSize).xyz * factor.x) * params.brightness;
    highp vec3 color7 = (texture(Source, (floor((size.zw * _textureSize) + vec2(2.0, 0.0)) + vec2(0.5)) / _textureSize).xyz * factor.w) * params.brightness;
    highp vec3 color8 = (texture(Source, (floor((size.zw * _textureSize) + vec2(-1.0)) + vec2(0.5)) / _textureSize).xyz * factor.x) * params.brightness;
    highp vec3 color9 = (texture(Source, (floor((size.zw * _textureSize) + vec2(0.0, -1.0)) + vec2(0.5)) / _textureSize).xyz * factor2) * params.brightness;
    highp vec3 color10 = (texture(Source, (floor((size.zw * _textureSize) + vec2(1.0)) + vec2(0.5)) / _textureSize).xyz * factor.y) * params.brightness;
    highp vec3 color11 = (texture(Source, (floor((size.xy * _textureSize) + vec2(0.0, 1.0)) + vec2(0.5)) / _textureSize).xyz * factor2) * params.brightness;
    highp vec3 final = (((((((color2 + color3) + color4) + color5) + color7) * power.x) / vec3((((factor.z + factor.x) + factor.y) + factor2) + factor.w)) + ((((color1 + color8) + color9) * power.y) / vec3((factor.y + factor.x) + factor2))) + ((((color10 + color6) + color11) * power.z) / vec3((factor.y + factor.x) + factor2));
    highp vec4 outColor = vec4(0.0);
    highp vec3 _518;
    if (params.viewSizeHD < viewSize.y)
    {
        _518 = scanlineIntencity.xyz * final;
    }
    else
    {
        _518 = final;
    }
    outColor.x = _518.x;
    outColor.y = _518.y;
    outColor.z = _518.z;
    outColor.w = 1.0;
    FragColor = outColor;
}

