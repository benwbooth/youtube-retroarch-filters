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
    highp float RSDK_PI = 3.141590118408203125;
    highp vec2 _textureSize = params.SourceSize.xy;
    highp vec2 viewSize = global.FinalViewportSize.xy;
    highp vec2 pixelSize = params.OriginalSize.xy;
    highp vec2 viewPos = floor(((_textureSize / pixelSize) * vTexCoord) * viewSize) + vec2(0.5);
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
    highp vec2 pixelPos = vTexCoord * _textureSize;
    highp vec2 roundedPixelPos = floor(pixelPos);
    scanlineIntencity.w = clamp(abs(sin(pixelPos.y * RSDK_PI)) + 0.25, 0.5, 1.0);
    pixelPos = fract(pixelPos) + vec2(-0.5);
    highp vec2 invTexPos = ((-vTexCoord) * _textureSize) + (roundedPixelPos + vec2(0.5));
    highp vec2 newTexPos = vec2(0.0);
    newTexPos.x = clamp((-abs(invTexPos.x * 0.5)) + 1.5, 0.800000011920928955078125, 1.25);
    newTexPos.y = clamp((-abs(invTexPos.y * 2.0)) + 1.25, 0.5, 1.0);
    highp vec2 colorMod;
    colorMod.x = newTexPos.x * newTexPos.y;
    colorMod.y = newTexPos.x * ((scanlineIntencity.w + newTexPos.y) * 0.5);
    scanlineIntencity.w *= newTexPos.x;
    highp vec2 texPos = ((((pixelPos + (-clamp(pixelPos, vec2(-0.25), vec2(0.25)))) * 2.0) + roundedPixelPos) + vec2(0.5)) / _textureSize;
    highp vec4 texColor = texture(Source, texPos);
    highp vec3 blendedColor = vec3(0.0);
    blendedColor.x = scanlineIntencity.w * texColor.x;
    highp vec2 _239 = colorMod * texColor.yz;
    blendedColor.y = _239.x;
    blendedColor.z = _239.y;
    highp vec3 _250;
    if (viewSize.y >= params.viewSizeHD)
    {
        _250 = scanlineIntencity.xyz * blendedColor;
    }
    else
    {
        _250 = blendedColor;
    }
    highp vec4 outColor;
    outColor.x = _250.x;
    outColor.y = _250.y;
    outColor.z = _250.z;
    outColor.w = texColor.w;
    FragColor = outColor;
}

