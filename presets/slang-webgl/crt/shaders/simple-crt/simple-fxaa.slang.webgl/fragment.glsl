#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    float FXAA_EDGE_THRESHOLD;
    float FXAA_EDGE_THRESHOLD_MIN;
    float FXAA_SEARCH_STEPS;
    float FXAA_SEARCH_THRESHOLD;
    float FXAA_SUBPIX_TRIM;
    float FXAA_SUBPIX_CAP;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out vec4 FragColor;
in vec2 vTexCoord;

vec4 FxaaTexOff(highp sampler2D tex, vec2 pos, ivec2 off, vec2 rcpFrame)
{
    float x = pos.x + (float(off.x) * rcpFrame.x);
    float y = pos.y + (float(off.y) * rcpFrame.y);
    vec4 _95 = texture(tex, vec2(x, y));
    return _95;
}

float FxaaLuma(vec3 rgb)
{
    return (rgb.y * 1.96321070194244384765625) + rgb.x;
}

vec3 FxaaLerp3(vec3 a, vec3 b, float amountOfA)
{
    return (vec3(-amountOfA) * b) + ((a * vec3(amountOfA)) + b);
}

vec3 FxaaPixelShader(vec2 pos, highp sampler2D tex, vec2 rcpFrame)
{
    vec2 param = pos;
    ivec2 param_1 = ivec2(0, -1);
    vec2 param_2 = rcpFrame;
    vec3 rgbN = FxaaTexOff(tex, param, param_1, param_2).xyz;
    vec2 param_3 = pos;
    ivec2 param_4 = ivec2(-1, 0);
    vec2 param_5 = rcpFrame;
    vec3 rgbW = FxaaTexOff(tex, param_3, param_4, param_5).xyz;
    vec2 param_6 = pos;
    ivec2 param_7 = ivec2(0);
    vec2 param_8 = rcpFrame;
    vec3 rgbM = FxaaTexOff(tex, param_6, param_7, param_8).xyz;
    vec2 param_9 = pos;
    ivec2 param_10 = ivec2(1, 0);
    vec2 param_11 = rcpFrame;
    vec3 rgbE = FxaaTexOff(tex, param_9, param_10, param_11).xyz;
    vec2 param_12 = pos;
    ivec2 param_13 = ivec2(0, 1);
    vec2 param_14 = rcpFrame;
    vec3 rgbS = FxaaTexOff(tex, param_12, param_13, param_14).xyz;
    vec3 param_15 = rgbN;
    float lumaN = FxaaLuma(param_15);
    vec3 param_16 = rgbW;
    float lumaW = FxaaLuma(param_16);
    vec3 param_17 = rgbM;
    float lumaM = FxaaLuma(param_17);
    vec3 param_18 = rgbE;
    float lumaE = FxaaLuma(param_18);
    vec3 param_19 = rgbS;
    float lumaS = FxaaLuma(param_19);
    float rangeMin = min(lumaM, min(min(lumaN, lumaW), min(lumaS, lumaE)));
    float rangeMax = max(lumaM, max(max(lumaN, lumaW), max(lumaS, lumaE)));
    float range = rangeMax - rangeMin;
    if (range < max(1.0 / params.FXAA_EDGE_THRESHOLD_MIN, rangeMax * (1.0 / params.FXAA_EDGE_THRESHOLD)))
    {
        return rgbM;
    }
    vec3 rgbL = (((rgbN + rgbW) + rgbM) + rgbE) + rgbS;
    float lumaL = (((lumaN + lumaW) + lumaE) + lumaS) * 0.25;
    float rangeL = abs(lumaL - lumaM);
    float blendL = max(0.0, (rangeL / range) - (1.0 / params.FXAA_SUBPIX_TRIM)) * (1.0 / (1.0 - (1.0 / params.FXAA_SUBPIX_TRIM)));
    blendL = min(params.FXAA_SUBPIX_CAP, blendL);
    vec2 param_20 = pos;
    ivec2 param_21 = ivec2(-1);
    vec2 param_22 = rcpFrame;
    vec3 rgbNW = FxaaTexOff(tex, param_20, param_21, param_22).xyz;
    vec2 param_23 = pos;
    ivec2 param_24 = ivec2(1, -1);
    vec2 param_25 = rcpFrame;
    vec3 rgbNE = FxaaTexOff(tex, param_23, param_24, param_25).xyz;
    vec2 param_26 = pos;
    ivec2 param_27 = ivec2(-1, 1);
    vec2 param_28 = rcpFrame;
    vec3 rgbSW = FxaaTexOff(tex, param_26, param_27, param_28).xyz;
    vec2 param_29 = pos;
    ivec2 param_30 = ivec2(1);
    vec2 param_31 = rcpFrame;
    vec3 rgbSE = FxaaTexOff(tex, param_29, param_30, param_31).xyz;
    rgbL += (((rgbNW + rgbNE) + rgbSW) + rgbSE);
    rgbL *= vec3(0.111111111938953399658203125);
    vec3 param_32 = rgbNW;
    float lumaNW = FxaaLuma(param_32);
    vec3 param_33 = rgbNE;
    float lumaNE = FxaaLuma(param_33);
    vec3 param_34 = rgbSW;
    float lumaSW = FxaaLuma(param_34);
    vec3 param_35 = rgbSE;
    float lumaSE = FxaaLuma(param_35);
    float edgeVert = (abs(((0.25 * lumaNW) + ((-0.5) * lumaN)) + (0.25 * lumaNE)) + abs(((0.5 * lumaW) + ((-1.0) * lumaM)) + (0.5 * lumaE))) + abs(((0.25 * lumaSW) + ((-0.5) * lumaS)) + (0.25 * lumaSE));
    float edgeHorz = (abs(((0.25 * lumaNW) + ((-0.5) * lumaW)) + (0.25 * lumaSW)) + abs(((0.5 * lumaN) + ((-1.0) * lumaM)) + (0.5 * lumaS))) + abs(((0.25 * lumaNE) + ((-0.5) * lumaE)) + (0.25 * lumaSE));
    bool horzSpan = edgeHorz >= edgeVert;
    float _396;
    if (horzSpan)
    {
        _396 = -rcpFrame.y;
    }
    else
    {
        _396 = -rcpFrame.x;
    }
    float lengthSign = _396;
    if (!horzSpan)
    {
        lumaN = lumaW;
        lumaS = lumaE;
    }
    float gradientN = abs(lumaN - lumaM);
    float gradientS = abs(lumaS - lumaM);
    lumaN = (lumaN + lumaM) * 0.5;
    lumaS = (lumaS + lumaM) * 0.5;
    if (gradientN < gradientS)
    {
        lumaN = lumaS;
        lumaN = lumaS;
        gradientN = gradientS;
        lengthSign *= (-1.0);
    }
    float _445;
    if (horzSpan)
    {
        _445 = 0.0;
    }
    else
    {
        _445 = lengthSign * 0.5;
    }
    vec2 posN;
    posN.x = pos.x + _445;
    float _457;
    if (horzSpan)
    {
        _457 = lengthSign * 0.5;
    }
    else
    {
        _457 = 0.0;
    }
    posN.y = pos.y + _457;
    gradientN *= (1.0 / params.FXAA_SEARCH_THRESHOLD);
    vec2 posP = posN;
    vec2 _476;
    if (horzSpan)
    {
        _476 = vec2(rcpFrame.x, 0.0);
    }
    else
    {
        _476 = vec2(0.0, rcpFrame.y);
    }
    vec2 offNP = _476;
    float lumaEndN = lumaN;
    float lumaEndP = lumaN;
    bool doneN = false;
    bool doneP = false;
    posN += (offNP * vec2(-1.0));
    posP += (offNP * vec2(1.0));
    for (int i = 0; i < int(params.FXAA_SEARCH_STEPS); i++)
    {
        if (!doneN)
        {
            vec3 param_36 = texture(tex, posN).xyz;
            lumaEndN = FxaaLuma(param_36);
        }
        if (!doneP)
        {
            vec3 param_37 = texture(tex, posP).xyz;
            lumaEndP = FxaaLuma(param_37);
        }
        bool _546;
        if (!doneN)
        {
            _546 = abs(lumaEndN - lumaN) >= gradientN;
        }
        else
        {
            _546 = doneN;
        }
        doneN = _546;
        bool _557;
        if (!doneP)
        {
            _557 = abs(lumaEndP - lumaN) >= gradientN;
        }
        else
        {
            _557 = doneP;
        }
        doneP = _557;
        if (doneN && doneP)
        {
            break;
        }
        if (!doneN)
        {
            posN -= offNP;
        }
        if (!doneP)
        {
            posP += offNP;
        }
    }
    float _582;
    if (horzSpan)
    {
        _582 = pos.x - posN.x;
    }
    else
    {
        _582 = pos.y - posN.y;
    }
    float dstN = _582;
    float _599;
    if (horzSpan)
    {
        _599 = posP.x - pos.x;
    }
    else
    {
        _599 = posP.y - pos.y;
    }
    float dstP = _599;
    bool directionN = dstN < dstP;
    lumaEndN = directionN ? lumaEndN : lumaEndP;
    if (((lumaM - lumaN) < 0.0) == ((lumaEndN - lumaN) < 0.0))
    {
        lengthSign = 0.0;
    }
    float spanLength = dstP + dstN;
    dstN = directionN ? dstN : dstP;
    float subPixelOffset = (0.5 + (dstN * ((-1.0) / spanLength))) * lengthSign;
    highp float _655 = horzSpan ? 0.0 : subPixelOffset;
    float mp_copy_655 = _655;
    highp float _661 = horzSpan ? subPixelOffset : 0.0;
    float mp_copy_661 = _661;
    vec3 rgbF = texture(tex, vec2(pos.x + mp_copy_655, pos.y + mp_copy_661)).xyz;
    vec3 param_38 = rgbL;
    vec3 param_39 = rgbF;
    float param_40 = blendL;
    return FxaaLerp3(param_38, param_39, param_40);
}

void main()
{
    vec2 param = vTexCoord;
    vec2 param_1 = vec2(params.SourceSize.z, params.SourceSize.w);
    FragColor = vec4(FxaaPixelShader(param, Source, param_1), 1.0) * 1.0;
}

