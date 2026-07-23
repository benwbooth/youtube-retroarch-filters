#version 300 es
precision highp float;
precision highp int;

const uint _171[32] = uint[](0u, 1u, 3u, 6u, 10u, 15u, 21u, 28u, 36u, 45u, 55u, 66u, 78u, 91u, 105u, 120u, 136u, 144u, 152u, 160u, 168u, 176u, 184u, 192u, 200u, 208u, 216u, 224u, 232u, 240u, 248u, 255u);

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
    highp float mixer;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec4 img = texture(Source, vTexCoord);
    int _33;
    if (img.x >= 1.0)
    {
        _33 = 255;
    }
    else
    {
        int _42;
        if (img.x <= 0.0)
        {
            _42 = 0;
        }
        else
        {
            _42 = int(floor(img.x * 256.0));
        }
        _33 = _42;
    }
    int _60;
    if (img.y >= 1.0)
    {
        _60 = 255;
    }
    else
    {
        int _67;
        if (img.y <= 0.0)
        {
            _67 = 0;
        }
        else
        {
            _67 = int(floor(img.y * 256.0));
        }
        _60 = _67;
    }
    int _83;
    if (img.z >= 1.0)
    {
        _83 = 255;
    }
    else
    {
        int _90;
        if (img.z <= 0.0)
        {
            _90 = 0;
        }
        else
        {
            _90 = int(floor(img.z * 256.0));
        }
        _83 = _90;
    }
    int _106;
    if (img.w >= 1.0)
    {
        _106 = 255;
    }
    else
    {
        int _113;
        if (img.w <= 0.0)
        {
            _113 = 0;
        }
        else
        {
            _113 = int(floor(img.w * 256.0));
        }
        _106 = _113;
    }
    uvec4 int_img = uvec4(uint(_33), uint(_60), uint(_83), uint(_106));
    uint r = int_img.x & 255u;
    uint g = int_img.y & 255u;
    uint b = int_img.z & 255u;
    uint R = _171[r >> uint(3)];
    uint G = _171[g >> uint(3)];
    uint B = _171[b >> uint(3)];
    uvec3 output_i = uvec3(R, G, B);
    highp vec3 output_f = vec3(output_i) * vec3(0.0039215688593685626983642578125);
    highp vec3 _222 = mix(img.xyz, output_f, vec3((params.mixer / 100.0) - 1.0));
    FragColor.x = _222.x;
    FragColor.y = _222.y;
    FragColor.z = _222.z;
}

