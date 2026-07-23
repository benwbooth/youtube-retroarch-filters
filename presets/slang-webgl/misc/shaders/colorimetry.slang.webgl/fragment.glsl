#version 300 es
precision highp float;
precision highp int;

const float _515[9] = float[](3.2404000759124755859375, -1.53709995746612548828125, -0.49849998950958251953125, -0.969299972057342529296875, 1.87600004673004150390625, 0.0416000001132488250732421875, 0.0555999986827373504638671875, -0.203999996185302734375, 1.057199954986572265625);

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float color_mode;
    highp float white_point_d93;
    highp float clipping_method;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 huePreserveClipDarken(inout highp float r, inout highp float g, inout highp float b)
{
    highp float ratio = 1.0;
    if (((r > 1.0) || (g > 1.0)) || (b > 1.0))
    {
        highp float _max = r;
        if (g > _max)
        {
            _max = g;
        }
        if (b > _max)
        {
            _max = b;
        }
        ratio = 1.0 / _max;
    }
    r *= ratio;
    g *= ratio;
    b *= ratio;
    r = clamp(r, 0.0, 1.0);
    g = clamp(g, 0.0, 1.0);
    b = clamp(b, 0.0, 1.0);
    return vec3(r, g, b);
}

highp vec3 huePreserveClipDesaturate(inout highp float r, inout highp float g, inout highp float b)
{
    highp float l = ((0.2989999949932098388671875 * r) + (0.58700001239776611328125 * g)) + (0.114000000059604644775390625 * b);
    bool ovr = false;
    highp float ratio = 1.0;
    if (((r > 1.0) || (g > 1.0)) || (b > 1.0))
    {
        ovr = true;
        highp float _max = r;
        if (g > _max)
        {
            _max = g;
        }
        if (b > _max)
        {
            _max = b;
        }
        ratio = 1.0 / _max;
    }
    if (ovr)
    {
        r -= 1.0;
        g -= 1.0;
        b -= 1.0;
        r *= ratio;
        g *= ratio;
        b *= ratio;
        r += 1.0;
        g += 1.0;
        b += 1.0;
    }
    r = clamp(r, 0.0, 1.0);
    g = clamp(g, 0.0, 1.0);
    b = clamp(b, 0.0, 1.0);
    return vec3(r, g, b);
}

highp vec3 ApplyColorimetry(highp vec3 color)
{
    highp float R = color.x;
    highp float G = color.y;
    highp float B = color.z;
    highp float Rx = 0.0;
    highp float Ry = 0.0;
    highp float Gx = 0.0;
    highp float Gy = 0.0;
    highp float Bx = 0.0;
    highp float By = 0.0;
    highp float Wx = 0.0;
    highp float Wy = 0.0;
    if (params.white_point_d93 > 0.5)
    {
        Wx = 0.310000002384185791015625;
        Wy = 0.3160000145435333251953125;
    }
    else
    {
        Wx = 0.3127000033855438232421875;
        Wy = 0.328999996185302734375;
    }
    if (params.color_mode < 0.5)
    {
        Rx = 0.670000016689300537109375;
        Ry = 0.3300000131130218505859375;
        Gx = 0.20999999344348907470703125;
        Gy = 0.709999978542327880859375;
        Bx = 0.14000000059604644775390625;
        By = 0.07999999821186065673828125;
    }
    else
    {
        if (params.color_mode == 1.0)
        {
            Rx = 0.62999999523162841796875;
            Ry = 0.3400000035762786865234375;
            Gx = 0.310000002384185791015625;
            Gy = 0.5950000286102294921875;
            Bx = 0.1550000011920928955078125;
            By = 0.070000000298023223876953125;
        }
        else
        {
            Rx = 0.63999998569488525390625;
            Ry = 0.3300000131130218505859375;
            Gx = 0.300000011920928955078125;
            Gy = 0.60000002384185791015625;
            Bx = 0.1500000059604644775390625;
            By = 0.0599999986588954925537109375;
        }
    }
    highp float Xr = Rx / Ry;
    highp float Xg = Gx / Gy;
    highp float Xb = Bx / By;
    highp float Xw = Wx / Wy;
    highp float Yr = 1.0;
    highp float Yg = 1.0;
    highp float Yb = 1.0;
    highp float Yw = 1.0;
    highp float Zr = ((1.0 - Rx) - Ry) / Ry;
    highp float Zg = ((1.0 - Gx) - Gy) / Gy;
    highp float Zb = ((1.0 - Bx) - By) / By;
    highp float Zw = ((1.0 - Wx) - Wy) / Wy;
    highp float sDet = ((Xr * ((Zb * Yg) - (Zg * Yb))) - (Yr * ((Zb * Xg) - (Zg * Xb)))) + (Zr * ((Yb * Xg) - (Yg * Xb)));
    highp float Sr = (((((Zb * Yg) - (Zg * Yb)) / sDet) * Xw) + (((-((Zb * Xg) - (Zg * Xb))) / sDet) * Yw)) + ((((Yb * Xg) - (Yg * Xb)) / sDet) * Zw);
    highp float Sg = ((((-((Zb * Yr) - (Zr * Yb))) / sDet) * Xw) + ((((Zb * Xr) - (Zr * Xb)) / sDet) * Yw)) + (((-((Yb * Xr) - (Yr * Xb))) / sDet) * Zw);
    highp float Sb = (((((Zg * Yr) - (Zr * Yg)) / sDet) * Xw) + (((-((Zg * Xr) - (Zr * Xg))) / sDet) * Yw)) + ((((Yg * Xr) - (Yr * Xg)) / sDet) * Zw);
    highp float convMatrix[9] = float[](0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0);
    convMatrix[0] = Sr * Xr;
    convMatrix[1] = Sg * Xg;
    convMatrix[2] = Sb * Xb;
    convMatrix[3] = Sr * Yr;
    convMatrix[4] = Sg * Yg;
    convMatrix[5] = Sb * Yb;
    convMatrix[6] = Sr * Zr;
    convMatrix[7] = Sg * Zg;
    convMatrix[8] = Sb * Zb;
    highp float X = ((convMatrix[0] * R) + (convMatrix[1] * G)) + (convMatrix[2] * B);
    highp float Y = ((convMatrix[3] * R) + (convMatrix[4] * G)) + (convMatrix[5] * B);
    highp float Z = ((convMatrix[6] * R) + (convMatrix[7] * G)) + (convMatrix[8] * B);
    R = ((_515[0] * X) + (_515[1] * Y)) + (_515[2] * Z);
    G = ((_515[3] * X) + (_515[4] * Y)) + (_515[5] * Z);
    B = ((_515[6] * X) + (_515[7] * Y)) + (_515[8] * Z);
    highp vec3 corrected_rgb;
    if (params.clipping_method < 0.5)
    {
        R = clamp(R, 0.0, 1.0);
        G = clamp(G, 0.0, 1.0);
        B = clamp(B, 0.0, 1.0);
        corrected_rgb = vec3(R, G, B);
    }
    else
    {
        if (params.clipping_method == 1.0)
        {
            highp float param = R;
            highp float param_1 = G;
            highp float param_2 = B;
            highp vec3 _586 = huePreserveClipDarken(param, param_1, param_2);
            corrected_rgb = _586;
        }
        else
        {
            if (params.clipping_method == 2.0)
            {
                highp float param_3 = R;
                highp float param_4 = G;
                highp float param_5 = B;
                highp vec3 _600 = huePreserveClipDesaturate(param_3, param_4, param_5);
                corrected_rgb = _600;
            }
        }
    }
    return corrected_rgb;
}

void main()
{
    highp vec4 c = texture(Source, vTexCoord);
    highp vec3 rgb = vec3(c.x, c.y, c.z);
    highp vec3 param = rgb;
    highp vec3 out_color = ApplyColorimetry(param);
    FragColor = vec4(out_color, 1.0);
}

