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
    highp float minimum;
    highp float maximum;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec4 get_pixel(highp sampler2D tex, highp vec2 coords, highp float dx, highp float dy)
{
    return texture(tex, coords + vec2(dx, dy));
}

highp float avg_intensity(highp vec4 pix)
{
    return dot(pix.xyz, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875));
}

highp float threshold(highp float thr1, highp float thr2, inout highp float val)
{
    val = (val < thr1) ? 0.0 : val;
    val = (val > thr2) ? 1.0 : val;
    return val;
}

highp float IsEdge(highp sampler2D tex, highp vec2 coords)
{
    highp float dxtex = params.SourceSize.z;
    highp float dytex = params.SourceSize.w;
    int k = -1;
    highp float pix[9];
    for (int i = -1; i < 2; i++)
    {
        for (int j = -1; j < 2; j++)
        {
            k++;
            highp vec2 param = coords;
            highp float param_1 = float(i) * dxtex;
            highp float param_2 = float(j) * dytex;
            highp vec4 param_3 = get_pixel(tex, param, param_1, param_2);
            pix[k] = avg_intensity(param_3);
        }
    }
    highp float delta = (((abs(pix[1] - pix[7]) + abs(pix[5] - pix[3])) + abs(pix[0] - pix[8])) + abs(pix[2] - pix[6])) / 4.0;
    highp float param_4 = params.minimum;
    highp float param_5 = params.maximum;
    highp float param_6 = clamp(delta, 0.0, 1.0);
    highp float _180 = threshold(param_4, param_5, param_6);
    return _180;
}

void main()
{
    highp vec2 param = vTexCoord;
    highp float test = IsEdge(Source, param);
    FragColor = vec4(test);
}

