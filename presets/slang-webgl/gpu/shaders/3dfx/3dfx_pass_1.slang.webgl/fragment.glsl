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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 outcolor = texture(Source, vTexCoord).xyz;
    highp vec2 pixel;
    pixel.x = params.SourceSize.z;
    pixel.y = params.SourceSize.w;
    highp vec3 pixel1 = texture(Source, vTexCoord + vec2(pixel.x, 0.0)).xyz;
    highp vec3 pixel2 = texture(Source, vTexCoord + vec2(-pixel.x, 0.0)).xyz;
    highp vec3 pixelmake = vec3(0.0);
    highp vec3 pixeldiff = pixel2 - outcolor;
    highp vec3 pixeldiffleft = pixel1 - outcolor;
    if (pixeldiff.x > 0.039999999105930328369140625)
    {
        pixeldiff.x = 0.039999999105930328369140625;
    }
    if (pixeldiff.y > 0.0199999995529651641845703125)
    {
        pixeldiff.y = 0.0199999995529651641845703125;
    }
    if (pixeldiff.z > 0.039999999105930328369140625)
    {
        pixeldiff.z = 0.039999999105930328369140625;
    }
    if (pixeldiff.x < (-0.039999999105930328369140625))
    {
        pixeldiff.x = -0.039999999105930328369140625;
    }
    if (pixeldiff.y < (-0.0199999995529651641845703125))
    {
        pixeldiff.y = -0.0199999995529651641845703125;
    }
    if (pixeldiff.z < (-0.039999999105930328369140625))
    {
        pixeldiff.z = -0.039999999105930328369140625;
    }
    if (pixeldiffleft.x > 0.039999999105930328369140625)
    {
        pixeldiffleft.x = 0.039999999105930328369140625;
    }
    if (pixeldiffleft.y > 0.0199999995529651641845703125)
    {
        pixeldiffleft.y = 0.0199999995529651641845703125;
    }
    if (pixeldiffleft.z > 0.039999999105930328369140625)
    {
        pixeldiffleft.z = 0.039999999105930328369140625;
    }
    if (pixeldiffleft.x < (-0.039999999105930328369140625))
    {
        pixeldiffleft.x = -0.039999999105930328369140625;
    }
    if (pixeldiffleft.y < (-0.0199999995529651641845703125))
    {
        pixeldiffleft.y = -0.0199999995529651641845703125;
    }
    if (pixeldiffleft.z < (-0.039999999105930328369140625))
    {
        pixeldiffleft.z = -0.039999999105930328369140625;
    }
    pixelmake = (pixeldiff / vec3(4.0)) + (pixeldiffleft / vec3(16.0));
    outcolor += pixelmake;
    FragColor = vec4(outcolor, 1.0);
}

