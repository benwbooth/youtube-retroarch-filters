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

highp float sinc(highp float n)
{
    if (n == 0.0)
    {
        return 1.0;
    }
    return sin(3.1415927410125732421875 * n) / (3.1415927410125732421875 * n);
}

highp float window_blackman(highp float n, highp float N)
{
    return (0.4199999868869781494140625 - (0.5 * cos((6.283185482025146484375 * n) / (N - 1.0)))) + (0.07999999821186065673828125 * cos((12.56637096405029296875 * n) / (N - 1.0)));
}

highp float pulse(highp float a, highp float b, highp float x)
{
    return step(a, x) * step(x, b);
}

highp vec3 adjust(highp vec3 YIQ, highp float H, highp float S, highp float B)
{
    highp mat3 M = mat3(vec3(B, 0.0, 0.0), vec3(0.0, S * cos(H), -sin(H)), vec3(0.0, sin(H), S * cos(H)));
    return M * YIQ;
}

void main()
{
    highp vec2 size = params.SourceSize.xy;
    highp vec2 uv = vTexCoord;
    highp float sumR = 0.0;
    highp float sumG = 0.0;
    highp float sumB = 0.0;
    highp vec4 offsetR[21];
    for (int i = 0; i < 21; i++)
    {
        highp float jR = float(i) - 10.0;
        highp float param = 0.25 * jR;
        highp float param_1 = float(i);
        highp float param_2 = 21.0;
        highp float kR = sinc(param) * window_blackman(param_1, param_2);
        offsetR[i] = vec4(jR / size.x, 0.0, kR, -kR);
        sumR += kR;
    }
    highp float tapR[21];
    for (int i_1 = 0; i_1 < 21; i_1++)
    {
        highp vec4 _189 = offsetR[i_1];
        highp vec2 _192 = _189.zw / vec2(sumR);
        offsetR[i_1].z = _192.x;
        offsetR[i_1].w = _192.y;
        highp float param_3 = 0.0;
        highp float param_4 = 1.0;
        highp float param_5 = uv.x + offsetR[i_1].x;
        tapR[i_1] = pulse(param_3, param_4, param_5) * texture(Source, uv + offsetR[i_1].xy).x;
    }
    offsetR[10].w += 1.0;
    highp float lumaR = 0.0;
    for (int i_2 = 0; i_2 < 21; i_2++)
    {
        lumaR += (tapR[i_2] * offsetR[i_2].z);
    }
    highp float chromaR[21];
    for (int j = 0; j < 21; j++)
    {
        chromaR[j] = 0.0;
        for (int i_3 = 0; i_3 < 21; i_3++)
        {
            chromaR[j] += (tapR[(i_3 + j) - 10] * offsetR[i_3].w);
        }
    }
    highp vec4 offsetG[21];
    for (int i_4 = 0; i_4 < 21; i_4++)
    {
        highp float jG = float(i_4) - 10.0;
        highp float param_6 = 0.25 * jG;
        highp float param_7 = float(i_4);
        highp float param_8 = 21.0;
        highp float kG = sinc(param_6) * window_blackman(param_7, param_8);
        offsetG[i_4] = vec4(jG / size.x, 0.0, kG, -kG);
        sumG += kG;
    }
    highp float tapG[21];
    for (int i_5 = 0; i_5 < 21; i_5++)
    {
        highp vec4 _343 = offsetG[i_5];
        highp vec2 _346 = _343.zw / vec2(sumG);
        offsetG[i_5].z = _346.x;
        offsetG[i_5].w = _346.y;
        highp float param_9 = 0.0;
        highp float param_10 = 1.0;
        highp float param_11 = uv.x + offsetG[i_5].x;
        tapG[i_5] = pulse(param_9, param_10, param_11) * texture(Source, uv + offsetG[i_5].xy).y;
    }
    offsetG[10].w += 1.0;
    highp float lumaG = 0.0;
    for (int i_6 = 0; i_6 < 21; i_6++)
    {
        lumaG += (tapG[i_6] * offsetG[i_6].z);
    }
    highp float chromaG[21];
    for (int j_1 = 0; j_1 < 21; j_1++)
    {
        chromaG[j_1] = 0.0;
        for (int i_7 = 0; i_7 < 21; i_7++)
        {
            chromaG[j_1] += (tapG[(i_7 + j_1) - 10] * offsetG[i_7].w);
        }
    }
    highp vec4 offsetB[21];
    for (int i_8 = 0; i_8 < 21; i_8++)
    {
        highp float jB = float(i_8) - 10.0;
        highp float param_12 = 0.25 * jB;
        highp float param_13 = float(i_8);
        highp float param_14 = 21.0;
        highp float kB = sinc(param_12) * window_blackman(param_13, param_14);
        offsetB[i_8] = vec4(jB / size.x, 0.0, kB, -kB);
        sumB += kB;
    }
    highp float tapB[21];
    for (int i_9 = 0; i_9 < 21; i_9++)
    {
        highp vec4 _489 = offsetB[i_9];
        highp vec2 _492 = _489.zw / vec2(sumB);
        offsetB[i_9].z = _492.x;
        offsetB[i_9].w = _492.y;
        highp float param_15 = 0.0;
        highp float param_16 = 1.0;
        highp float param_17 = uv.x + offsetB[i_9].x;
        tapB[i_9] = pulse(param_15, param_16, param_17) * texture(Source, uv + offsetB[i_9].xy).z;
    }
    offsetB[10].w += 1.0;
    highp float lumaB = 0.0;
    for (int i_10 = 0; i_10 < 21; i_10++)
    {
        lumaB += (tapB[i_10] * offsetB[i_10].z);
    }
    highp float chromaB[21];
    for (int j_2 = 0; j_2 < 21; j_2++)
    {
        chromaB[j_2] = 0.0;
        for (int i_11 = 0; i_11 < 21; i_11++)
        {
            chromaB[j_2] += (tapB[(i_11 + j_2) - 10] * offsetB[i_11].w);
        }
    }
    highp float YR = lumaR;
    highp float IR = 0.0;
    highp float QR = 0.0;
    for (int j_3 = 0; j_3 < 21; j_3++)
    {
        highp float subcarrierR = (1.57079637050628662109375 * size.x) * (uv.x + (float(j_3 + 10) / size.x));
        IR += ((cos(subcarrierR) * chromaR[j_3]) * offsetR[j_3].z);
        QR += ((sin(subcarrierR) * chromaR[j_3]) * offsetR[j_3].z);
    }
    highp float YG = lumaG;
    highp float IG = 0.0;
    highp float QG = 0.0;
    for (int j_4 = 0; j_4 < 21; j_4++)
    {
        highp float subcarrierG = (1.57079637050628662109375 * size.x) * (uv.x + (float(j_4 + 10) / size.x));
        IG += ((cos(subcarrierG) * chromaG[j_4]) * offsetG[j_4].z);
        QG += ((sin(subcarrierG) * chromaG[j_4]) * offsetG[j_4].z);
    }
    highp float YB = lumaB;
    highp float IB = 0.0;
    highp float QB = 0.0;
    for (int j_5 = 0; j_5 < 21; j_5++)
    {
        highp float subcarrierB = (1.57079637050628662109375 * size.x) * (uv.x + (float(j_5 + 10) / size.x));
        IB += ((cos(subcarrierB) * chromaB[j_5]) * offsetB[j_5].z);
        QB += ((sin(subcarrierB) * chromaB[j_5]) * offsetB[j_5].z);
    }
    highp vec3 param_18 = vec3(YR, IR, QR);
    highp float param_19 = 1.0;
    highp float param_20 = 1.0;
    highp float param_21 = 1.0;
    FragColor.x = (mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875)) * adjust(param_18, param_19, param_20, param_21)).x;
    highp vec3 param_22 = vec3(YG, IG, QG);
    highp float param_23 = 1.0;
    highp float param_24 = 1.0;
    highp float param_25 = 1.0;
    FragColor.y = (mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875)) * adjust(param_22, param_23, param_24, param_25)).y;
    highp vec3 param_26 = vec3(YB, IB, QB);
    highp float param_27 = 1.0;
    highp float param_28 = 1.0;
    highp float param_29 = 1.0;
    FragColor.z = (mat3(vec3(1.0), vec3(0.95599997043609619140625, -0.272000014781951904296875, -1.10599994659423828125), vec3(0.620999991893768310546875, -0.647000014781951904296875, 1.70299994945526123046875)) * adjust(param_26, param_27, param_28, param_29)).z;
}

