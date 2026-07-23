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

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec4 CompositeSample(highp vec2 UV, highp vec2 InverseRes)
{
    highp vec2 InverseP = vec2(1.0, 0.0) * InverseRes;
    highp vec2 C0 = UV;
    highp vec2 C1 = UV + (InverseP * 0.25);
    highp vec2 C2 = UV + (InverseP * 0.5);
    highp vec2 C3 = UV + (InverseP * 0.75);
    highp vec4 Cx = vec4(C0.x, C1.x, C2.x, C3.x);
    highp vec4 Cy = vec4(C0.y, C1.y, C2.y, C3.y);
    highp vec4 Texel0 = texture(Source, C0);
    highp vec4 Texel1 = texture(Source, C1);
    highp vec4 Texel2 = texture(Source, C2);
    highp vec4 Texel3 = texture(Source, C3);
    highp float Frequency = 3.5975453853607177734375;
    highp vec4 T = (((vec4(1.0) * Cy) * vec4(params.SourceSize.y)) + vec4(0.5)) + Cx;
    highp vec4 W = vec4(330.49554443359375 * Frequency);
    highp vec4 TW = T * W;
    highp vec4 Y = vec4(dot(Texel0, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)), dot(Texel1, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)), dot(Texel2, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)), dot(Texel3, vec4(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625, 0.0)));
    highp vec4 I = vec4(dot(Texel0, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)), dot(Texel1, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)), dot(Texel2, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)), dot(Texel3, vec4(0.595715999603271484375, -0.2744530141353607177734375, -0.3212629854679107666015625, 0.0)));
    highp vec4 Q = vec4(dot(Texel0, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)), dot(Texel1, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)), dot(Texel2, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)), dot(Texel3, vec4(0.211456000804901123046875, -0.52259099483489990234375, 0.311134994029998779296875, 0.0)));
    highp vec4 Encoded = (Y + (I * cos(TW))) + (Q * sin(TW));
    return (Encoded - vec4(-1.118299961090087890625)) * vec4(0.3089661896228790283203125);
}

highp vec4 NTSCCodec(highp vec2 UV, highp vec2 InverseRes)
{
    highp vec4 YAccum = vec4(0.0);
    highp vec4 IAccum = vec4(0.0);
    highp vec4 QAccum = vec4(0.0);
    highp float QuadXSize = params.SourceSize.x * 4.0;
    highp float TimePerSample = 52.59999847412109375 / QuadXSize;
    highp float Fc_y1 = 1.59754550457000732421875 * TimePerSample;
    highp float Fc_y2 = 5.597545623779296875 * TimePerSample;
    highp float Fc_y3 = 6.0 * TimePerSample;
    highp float Fc_i = 1.2000000476837158203125 * TimePerSample;
    highp float Fc_q = 0.60000002384185791015625 * TimePerSample;
    highp float Pi2Fc_y1 = Fc_y1 * 6.283185482025146484375;
    highp float Pi2Fc_y2 = Fc_y2 * 6.283185482025146484375;
    highp float Pi2Fc_y3 = Fc_y3 * 6.283185482025146484375;
    highp float Pi2Fc_i = Fc_i * 6.283185482025146484375;
    highp float Pi2Fc_q = Fc_q * 6.283185482025146484375;
    highp float Fc_y1_2 = Fc_y1 * 2.0;
    highp float Fc_y2_2 = Fc_y2 * 2.0;
    highp float Fc_y3_2 = Fc_y3 * 2.0;
    highp float Fc_i_2 = Fc_i * 2.0;
    highp float Fc_q_2 = Fc_q * 2.0;
    highp vec4 CoordY = vec4(UV.y);
    for (highp float n = -31.0; n < 32.0; n += 4.0)
    {
        highp vec4 n4 = vec4(n) + vec4(0.0, 1.0, 2.0, 3.0);
        highp vec4 CoordX = vec4(UV.x) + ((n4 * InverseRes.x) * 0.25);
        highp vec2 TexCoord = vec2(CoordX.x, CoordY.x);
        highp vec2 param = TexCoord;
        highp vec2 param_1 = InverseRes;
        highp vec4 C = (CompositeSample(param, param_1) * vec4(3.23659992218017578125)) + vec4(-1.118299961090087890625);
        highp vec4 WT = vec4(1188.9727783203125) * ((CoordX + ((vec4(1.0) * CoordY) * params.SourceSize.y)) + vec4(0.5));
        highp vec4 Cosine = vec4(0.540000021457672119140625) + (cos(n4 * 0.09973309934139251708984375) * 0.4600000083446502685546875);
        highp vec4 SincYIn1 = n4 * Pi2Fc_y1;
        highp vec4 SincYIn2 = n4 * Pi2Fc_y2;
        highp vec4 SincYIn3 = n4 * Pi2Fc_y3;
        highp vec4 SincY1 = sin(SincYIn1) / SincYIn1;
        highp vec4 SincY2 = sin(SincYIn2) / SincYIn2;
        highp vec4 SincY3 = sin(SincYIn3) / SincYIn3;
        if (SincYIn1.x == 0.0)
        {
            SincY1.x = 1.0;
        }
        if (SincYIn1.y == 0.0)
        {
            SincY1.y = 1.0;
        }
        if (SincYIn1.z == 0.0)
        {
            SincY1.z = 1.0;
        }
        if (SincYIn1.w == 0.0)
        {
            SincY1.w = 1.0;
        }
        if (SincYIn2.x == 0.0)
        {
            SincY2.x = 1.0;
        }
        if (SincYIn2.y == 0.0)
        {
            SincY2.y = 1.0;
        }
        if (SincYIn2.z == 0.0)
        {
            SincY2.z = 1.0;
        }
        if (SincYIn2.w == 0.0)
        {
            SincY2.w = 1.0;
        }
        if (SincYIn3.x == 0.0)
        {
            SincY3.x = 1.0;
        }
        if (SincYIn3.y == 0.0)
        {
            SincY3.y = 1.0;
        }
        if (SincYIn3.z == 0.0)
        {
            SincY3.z = 1.0;
        }
        if (SincYIn3.w == 0.0)
        {
            SincY3.w = 1.0;
        }
        highp vec4 IdealY = ((SincY1 * Fc_y1_2) - (SincY2 * Fc_y2_2)) + (SincY3 * Fc_y3_2);
        highp vec4 FilterY = Cosine * IdealY;
        highp vec4 SincIIn = n4 * Pi2Fc_i;
        highp vec4 SincI = sin(SincIIn) / SincIIn;
        if (SincIIn.x == 0.0)
        {
            SincI.x = 1.0;
        }
        if (SincIIn.y == 0.0)
        {
            SincI.y = 1.0;
        }
        if (SincIIn.z == 0.0)
        {
            SincI.z = 1.0;
        }
        if (SincIIn.w == 0.0)
        {
            SincI.w = 1.0;
        }
        highp vec4 IdealI = SincI * Fc_i_2;
        highp vec4 FilterI = Cosine * IdealI;
        highp vec4 SincQIn = n4 * Pi2Fc_q;
        highp vec4 SincQ = sin(SincQIn) / SincQIn;
        if (SincQIn.x == 0.0)
        {
            SincQ.x = 1.0;
        }
        if (SincQIn.y == 0.0)
        {
            SincQ.y = 1.0;
        }
        if (SincQIn.z == 0.0)
        {
            SincQ.z = 1.0;
        }
        if (SincQIn.w == 0.0)
        {
            SincQ.w = 1.0;
        }
        highp vec4 IdealQ = SincQ * Fc_q_2;
        highp vec4 FilterQ = Cosine * IdealQ;
        YAccum += (C * FilterY);
        IAccum += ((C * cos(WT)) * FilterI);
        QAccum += ((C * sin(WT)) * FilterQ);
    }
    highp float Y = dot(YAccum, vec4(1.0));
    highp float I = dot(IAccum, vec4(1.0)) * 2.0;
    highp float Q = dot(QAccum, vec4(1.0)) * 2.0;
    highp vec3 YIQ = vec3(Y, I, Q);
    highp vec3 OutRGB = vec3(dot(YIQ, vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875)), dot(YIQ, vec3(1.0, -0.272000014781951904296875, -0.647000014781951904296875)), dot(YIQ, vec3(1.0, -1.10599994659423828125, 1.70299994945526123046875)));
    return vec4(OutRGB, 1.0);
}

void main()
{
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = params.SourceSize.zw;
    FragColor = NTSCCodec(param, param_1);
}

