#version 300 es
precision highp float;
precision highp int;

struct CameraState
{
    highp vec3 vPos;
    highp vec3 vTarget;
    highp float fFov;
    highp vec2 vJitter;
    highp float fPlaneInFocus;
};

struct SceneResult
{
    highp float fDist;
    int iObjectId;
    highp vec3 vUVW;
};

struct SurfaceLighting
{
    highp vec3 vDiffuse;
    highp vec3 vSpecular;
};

struct SurfaceInfo
{
    highp vec3 vPos;
    highp vec3 vNormal;
    highp vec3 vBumpNormal;
    highp vec3 vAlbedo;
    highp vec3 vR0;
    highp float fSmoothness;
    highp vec3 vEmissive;
};

struct Interference
{
    highp float _noise;
    highp float scanLineRandom;
};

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
    highp float cam_spot;
    highp float noise_intensity;
    highp float cam_loc_y;
    highp float cam_loc_x;
    highp float cam_zoom;
    highp float cam_angle_y;
    highp float cam_angle_x;
    highp float cam_fov;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D table;
uniform highp sampler2D cubeMap;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 kScreenRsolution;
highp vec3 g_vSunDir;
highp vec3 g_vSunColor;
highp vec3 g_vAmbientColor;

highp float hash11(highp float p)
{
    highp vec3 p3 = fract(vec3(p) * 443.897491455078125);
    p3 += vec3(dot(p3, p3.yzx + vec3(19.1900005340576171875)));
    return fract((p3.x + p3.y) * p3.z);
}

CameraState GetCameraPosition(inout int index)
{
    highp vec3 vFocus = vec3(0.0, 0.25, -0.01200000010430812835693359375);
    if (index > 9)
    {
        highp float param = float(index) / 10.23400020599365234375;
        index = int(hash11(param) * 100.0);
        index %= 10;
    }
    CameraState cam;
    if (index == 1)
    {
        cam.vPos = vec3(-0.100000001490116119384765625, 0.20000000298023223876953125, -0.07999999821186065673828125);
        cam.vTarget = vec3(0.0, 0.25, 0.100000001490116119384765625);
        cam.fFov = 10.0;
    }
    if (index == 0)
    {
        cam.vPos = vec3(params.cam_loc_x, params.cam_loc_y, params.cam_zoom);
        cam.vTarget = vec3(params.cam_angle_x, params.cam_angle_y, 0.0);
        cam.fFov = params.cam_fov;
    }
    if (index == 2)
    {
        cam.vPos = vec3(-0.800000011920928955078125, 0.300000011920928955078125, -1.0);
        cam.vTarget = vec3(0.4000000059604644775390625, 0.180000007152557373046875, 0.5);
        cam.fFov = 10.0;
    }
    if (index == 3)
    {
        cam.vPos = vec3(-0.800000011920928955078125, 1.0, -1.5);
        cam.vTarget = vec3(0.20000000298023223876953125, 0.0, 0.5);
        cam.fFov = 10.0;
    }
    if (index == 4)
    {
        cam.vPos = vec3(-0.800000011920928955078125, 0.300000011920928955078125, -1.0);
        cam.vTarget = vec3(0.4000000059604644775390625, 0.180000007152557373046875, 0.5);
        cam.fFov = 20.0;
    }
    if (index == 5)
    {
        cam.vPos = vec3(-0.24400000274181365966796875, 0.33399999141693115234375, -0.092799998819828033447265625);
        cam.vTarget = vec3(0.0, 0.25, 0.100000001490116119384765625);
        cam.fFov = 20.0;
    }
    if (index == 6)
    {
        cam.vPos = vec3(0.0, 0.100000001490116119384765625, -0.5);
        cam.vTarget = vec3(0.20000000298023223876953125, 0.07500000298023223876953125, -0.100000001490116119384765625);
        vFocus = cam.vTarget;
        cam.fFov = 15.0;
    }
    if (index == 7)
    {
        cam.vPos = vec3(-0.00999999977648258209228515625, 0.00999999977648258209228515625, -0.25);
        cam.vTarget = vec3(0.00999999977648258209228515625, 0.2700000107288360595703125, 0.100000001490116119384765625);
        vFocus = cam.vTarget;
        cam.fFov = 23.0;
    }
    if (index == 8)
    {
        cam.vPos = vec3(-0.23000000417232513427734375, 0.300000011920928955078125, -0.0500000007450580596923828125);
        cam.vTarget = vec3(0.100000001490116119384765625, 0.20000000298023223876953125, 0.100000001490116119384765625);
        cam.fFov = 15.0;
    }
    if (index == 9)
    {
        cam.vPos = vec3(0.4000000059604644775390625, 0.20000000298023223876953125, -0.20000000298023223876953125);
        cam.vTarget = vec3(-0.100000001490116119384765625, 0.25, 0.100000001490116119384765625);
        cam.fFov = 12.0;
    }
    cam.fPlaneInFocus = length(vFocus - cam.vPos);
    cam.vJitter = vec2(0.0);
    return cam;
}

highp vec2 Cam_GetViewCoordFromUV(highp vec2 vUV)
{
    highp vec2 vWindow = (vUV * 2.0) - vec2(1.0);
    vWindow.x *= (params.OutputSize.x / params.OutputSize.y);
    return vWindow;
}

highp mat3 Cam_GetWorldToCameraRotMatrix(CameraState cameraState)
{
    highp vec3 vForward = normalize(cameraState.vTarget - cameraState.vPos);
    highp vec3 vRight = normalize(cross(vec3(0.0, 1.0, 0.0), vForward));
    highp vec3 vUp = normalize(cross(vForward, vRight));
    return mat3(vec3(vRight), vec3(vUp), vec3(vForward));
}

void Cam_GetCameraRay(highp vec2 vUV, CameraState cam, out highp vec3 vRayOrigin, out highp vec3 vRayDir)
{
    highp vec2 vView = Cam_GetViewCoordFromUV(vUV);
    vRayOrigin = cam.vPos;
    highp float fPerspDist = 1.0 / tan(radians(cam.fFov));
    vRayDir = normalize(Cam_GetWorldToCameraRotMatrix(cam) * vec3(vView, fPerspDist));
}

highp float UdRoundBox(highp vec3 p, highp vec3 b, highp float r)
{
    return length(max(abs(p) - b, vec3(0.0))) - r;
}

void Scene_Union(inout SceneResult a, SceneResult b)
{
    if (b.fDist < a.fDist)
    {
        a = b;
    }
}

void Scene_Subtract(inout SceneResult a, SceneResult b)
{
    if (a.fDist < (-b.fDist))
    {
        a.fDist = -b.fDist;
        a.iObjectId = b.iObjectId;
        a.vUVW = b.vUVW;
    }
}

SceneResult Scene_GetCRT(highp vec3 vScreenDomain, highp vec2 vScreenWH, highp float fScreenCurveRadius, highp float fBevel, highp float fDepth)
{
    highp vec2 _1508 = max(abs(vScreenDomain.xy) - vScreenWH, vec2(0.0));
    highp vec3 vScreenClosest;
    vScreenClosest.x = _1508.x;
    vScreenClosest.y = _1508.y;
    highp vec2 vCurveScreenDomain = vScreenDomain.xy;
    vCurveScreenDomain = clamp(vCurveScreenDomain, -vScreenWH, vScreenWH);
    highp float fCurveScreenProjection2 = ((fScreenCurveRadius * fScreenCurveRadius) - (vCurveScreenDomain.x * vCurveScreenDomain.x)) - (vCurveScreenDomain.y * vCurveScreenDomain.y);
    highp float fCurveScreenProjection = sqrt(fCurveScreenProjection2) - fScreenCurveRadius;
    vScreenClosest.z = vScreenDomain.z - clamp(vScreenDomain.z, -fCurveScreenProjection, fDepth);
    SceneResult resultScreen;
    resultScreen.vUVW.z = vScreenDomain.z + fCurveScreenProjection;
    resultScreen.fDist = (length(vScreenClosest) - fBevel) * 0.949999988079071044921875;
    highp vec2 _1571 = ((vScreenDomain.xy / vScreenWH) * 0.5) + vec2(0.5);
    resultScreen.vUVW.x = _1571.x;
    resultScreen.vUVW.y = _1571.y;
    resultScreen.iObjectId = 1;
    return resultScreen;
}

SceneResult Scene_GetDistance(highp vec3 vPos)
{
    highp float fBenchBevel = 0.00999999977648258209228515625;
    highp vec3 param = vPos - vec3(0.0, (-0.0199999995529651641845703125) - fBenchBevel, 0.0);
    highp vec3 param_1 = vec3(2.0, 0.0199999995529651641845703125, 1.0);
    highp float param_2 = fBenchBevel;
    SceneResult result;
    result.fDist = UdRoundBox(param, param_1, param_2);
    result.vUVW = vPos;
    result.iObjectId = 0;
    highp vec3 vSetPos = vec3(0.0);
    highp vec3 vScreenPos = vSetPos + vec3(0.0, 0.25, 0.0);
    highp vec2 vScreenWH = vec2(0.1599999964237213134765625, 0.119999997317790985107421875);
    SceneResult resultSet;
    resultSet.vUVW = vPos.xzy;
    highp vec3 param_3 = (vPos - vScreenPos) - vec3(0.0, -0.00999999977648258209228515625, 0.20000000298023223876953125);
    highp vec3 param_4 = vec3(0.20999999344348907470703125, 0.17499999701976776123046875, 0.180000007152557373046875);
    highp float param_5 = 0.00999999977648258209228515625;
    resultSet.fDist = UdRoundBox(param_3, param_4, param_5);
    resultSet.iObjectId = 2;
    SceneResult param_6 = result;
    SceneResult param_7 = resultSet;
    Scene_Union(param_6, param_7);
    result = param_6;
    SceneResult resultSetRecess;
    resultSetRecess.vUVW = vPos.xzy;
    highp vec3 param_8 = (vPos - vScreenPos) - vec3(0.0, -0.0, -0.0500000007450580596923828125);
    highp vec3 param_9 = vec3(vScreenWH + vec2(0.00999999977648258209228515625), 0.0500000007450580596923828125) + vec3(0.004999999888241291046142578125);
    highp float param_10 = 0.014999999664723873138427734375;
    resultSetRecess.fDist = UdRoundBox(param_8, param_9, param_10);
    resultSetRecess.iObjectId = 3;
    SceneResult param_11 = result;
    SceneResult param_12 = resultSetRecess;
    Scene_Subtract(param_11, param_12);
    result = param_11;
    SceneResult resultSetBase;
    resultSetBase.vUVW = vPos.xzy;
    highp float fBaseBevel = 0.02999999932944774627685546875;
    highp vec3 param_13 = (vPos - vSetPos) - vec3(0.0, 0.039999999105930328369140625, 0.2199999988079071044921875);
    highp vec3 param_14 = vec3(0.20000000298023223876953125, 0.039999999105930328369140625, 0.17000000178813934326171875) - vec3(fBaseBevel);
    highp float param_15 = fBaseBevel;
    resultSetBase.fDist = UdRoundBox(param_13, param_14, param_15);
    resultSetBase.iObjectId = 2;
    SceneResult param_16 = result;
    SceneResult param_17 = resultSetBase;
    Scene_Union(param_16, param_17);
    result = param_16;
    highp vec3 param_18 = vPos - vScreenPos;
    highp vec2 param_19 = vScreenWH;
    highp float param_20 = 0.75;
    highp float param_21 = 0.0199999995529651641845703125;
    highp float param_22 = 0.100000001490116119384765625;
    SceneResult resultScreen = Scene_GetCRT(param_18, param_19, param_20, param_21, param_22);
    SceneResult param_23 = result;
    SceneResult param_24 = resultScreen;
    Scene_Union(param_23, param_24);
    result = param_23;
    resultSet.vUVW = vPos.xzy;
    resultSet.fDist = length(vPos - vec3(0.3499999940395355224609375, 0.07500000298023223876953125, -0.100000001490116119384765625)) - 0.07500000298023223876953125;
    resultSet.iObjectId = 4;
    SceneResult param_25 = result;
    SceneResult param_26 = resultSet;
    Scene_Union(param_25, param_26);
    result = param_25;
    return result;
}

SceneResult Scene_Trace(highp vec3 vRayOrigin, highp vec3 vRayDir, highp float minDist, highp float maxDist)
{
    SceneResult result;
    result.fDist = 0.0;
    result.vUVW = vec3(0.0);
    result.iObjectId = -1;
    highp float t = minDist;
    for (int i = 0; i < 128; i++)
    {
        highp float epsilon = 9.9999997473787516355514526367188e-05 * t;
        highp vec3 param = vRayOrigin + (vRayDir * t);
        result = Scene_GetDistance(param);
        if (abs(result.fDist) < epsilon)
        {
            break;
        }
        if (t > maxDist)
        {
            result.iObjectId = -1;
            t = maxDist;
            break;
        }
        if (result.fDist > 1.0)
        {
            result.iObjectId = -1;
        }
        t += result.fDist;
    }
    result.fDist = t;
    return result;
}

highp vec4 Env_GetSkyColor(highp vec3 vViewPos, highp vec3 vViewDir)
{
    highp vec4 vResult = vec4(0.0, 0.0, 0.0, 1100.0);
    highp vec3 vEnvMap = textureLod(cubeMap, (vViewDir.xy - vec2(0.0, 1.0)) / vec2(2.0), 0.0).xyz;
    vResult.x = vEnvMap.x;
    vResult.y = vEnvMap.y;
    vResult.z = vEnvMap.z;
    return vResult;
}

highp vec3 Scene_GetNormal(highp vec3 vPos)
{
    highp vec2 e = vec2(-1.0, 1.0);
    highp vec3 param = (e.yxx * 9.9999997473787516355514526367188e-05) + vPos;
    highp vec3 param_1 = (e.xxy * 9.9999997473787516355514526367188e-05) + vPos;
    highp vec3 param_2 = (e.xyx * 9.9999997473787516355514526367188e-05) + vPos;
    highp vec3 param_3 = (e.yyy * 9.9999997473787516355514526367188e-05) + vPos;
    highp vec3 vNormal = (((e.yxx * Scene_GetDistance(param).fDist) + (e.xxy * Scene_GetDistance(param_1).fDist)) + (e.xyx * Scene_GetDistance(param_2).fDist)) + (e.yyy * Scene_GetDistance(param_3).fDist);
    return normalize(vNormal);
}

highp vec3 PulseIntegral(highp vec3 x, highp float s1, highp float s2)
{
    return clamp(x - vec3(s1), vec3(0.0), vec3(s2 - s1));
}

highp vec3 Bayer(highp vec2 vUV, highp vec2 vBlur)
{
    highp vec3 x = vec3(vUV.x);
    highp vec3 y = vec3(vUV.y);
    x += vec3(0.660000026226043701171875, 0.3300000131130218505859375, 0.0);
    y += (step(fract(x * 0.5), vec3(0.5)) * 0.5);
    x = fract(x);
    y = fract(y);
    highp vec2 vSize = vec2(0.1599999964237213134765625, 0.75);
    highp vec2 vMin = vec2(0.5) - (vSize * 0.5);
    highp vec2 vMax = vec2(0.5) + (vSize * 0.5);
    highp vec3 vResult = vec3(0.0);
    highp vec3 param = x + vec3(vBlur.x);
    highp float param_1 = vMin.x;
    highp float param_2 = vMax.x;
    highp vec3 param_3 = x - vec3(vBlur.x);
    highp float param_4 = vMin.x;
    highp float param_5 = vMax.x;
    highp vec3 vResultX = (PulseIntegral(param, param_1, param_2) - PulseIntegral(param_3, param_4, param_5)) / vec3(min(vBlur.x, 1.0));
    highp vec3 param_6 = y + vec3(vBlur.y);
    highp float param_7 = vMin.y;
    highp float param_8 = vMax.y;
    highp vec3 param_9 = y - vec3(vBlur.y);
    highp float param_10 = vMin.y;
    highp float param_11 = vMax.y;
    highp vec3 vResultY = (PulseIntegral(param_6, param_7, param_8) - PulseIntegral(param_9, param_10, param_11)) / vec3(min(vBlur.y, 1.0));
    vResult = min(vResultX, vResultY) * 5.0;
    return vResult;
}

highp vec3 GetPixelMatrix(highp vec2 vUV)
{
    highp vec2 dx = dFdx(vUV);
    highp vec2 dy = dFdy(vUV);
    highp float dU = length(vec2(dx.x, dy.x));
    highp float dV = length(vec2(dx.y, dy.y));
    if ((dU <= 0.0) || (dV <= 0.0))
    {
        return vec3(1.0);
    }
    highp vec2 param = vUV;
    highp vec2 param_1 = vec2(dU, dV) * 1.0;
    return Bayer(param, param_1);
}

highp float Scanline(highp float y, highp float fBlur)
{
    highp float fResult = (sin(y * 10.0) * 0.449999988079071044921875) + 0.550000011920928955078125;
    return mix(fResult, 1.0, min(1.0, fBlur));
}

highp float GetScanline(inout highp vec2 vUV)
{
    vUV.y *= 0.25;
    highp vec2 dx = dFdx(vUV);
    highp vec2 dy = dFdy(vUV);
    highp float dV = length(vec2(dx.y, dy.y));
    if (dV <= 0.0)
    {
        return 1.0;
    }
    highp float param = vUV.y;
    highp float param_1 = dV * 1.2999999523162841796875;
    return Scanline(param, param_1);
}

highp float InterferenceHash(highp float p)
{
    highp float hashScale = 0.103100001811981201171875;
    highp vec3 p3 = fract(vec3(p) * hashScale);
    p3 += vec3(dot(p3, p3.yzx + vec3(19.1900005340576171875)));
    return fract((p3.x + p3.y) * p3.z);
}

highp float InterferenceSmoothNoise1D(highp float x)
{
    highp float f0 = floor(x);
    highp float fr = fract(x);
    highp float param = f0;
    highp float h0 = InterferenceHash(param);
    highp float param_1 = f0 + 1.0;
    highp float h1 = InterferenceHash(param_1);
    return (h1 * fr) + (h0 * (1.0 - fr));
}

highp float InterferenceNoise(highp vec2 uv)
{
    highp float displayVerticalLines = 483.0;
    highp float scanLine = floor(uv.y * displayVerticalLines);
    highp float scanPos = scanLine + uv.x;
    highp float timeSeed = fract((float(params.FrameCount) / 60.0) * 123.779998779296875);
    highp float param = (scanPos * 234.5) + (timeSeed * 12345.599609375);
    return InterferenceSmoothNoise1D(param);
}

Interference GetInterference(highp vec2 vUV)
{
    highp vec2 param = vUV;
    Interference interference;
    interference._noise = InterferenceNoise(param);
    highp float param_1 = (vUV.y * 100.0) + (fract((float(params.FrameCount) / 60.0) * 1234.0) * 12345.0);
    interference.scanLineRandom = InterferenceHash(param_1);
    return interference;
}

highp vec3 SampleScreen(highp vec3 vUVW)
{
    highp vec3 vAmbientEmissive = vec3(0.00999999977648258209228515625);
    highp vec3 vBlackEmissive = vec3(0.0199999995529651641845703125);
    highp float fBrightness = 1.75;
    highp vec2 vResolution = params.SourceSize.xy * 2.4999001026153564453125;
    highp vec2 vPixelCoord = vUVW.xy * vResolution;
    highp vec2 param = vPixelCoord;
    highp vec3 vPixelMatrix = GetPixelMatrix(param);
    highp vec2 param_1 = vPixelCoord;
    highp float _1315 = GetScanline(param_1);
    highp float fScanline = _1315;
    highp vec2 vTextureUV = vUVW.xy;
    vTextureUV = floor((vTextureUV * vResolution) * 2.0) / (vResolution * 2.0);
    highp vec2 param_2 = vTextureUV;
    Interference interference = GetInterference(param_2);
    highp float noiseIntensity = params.noise_intensity;
    highp vec3 vPixelEmissive = textureLod(Source, vec2(vTextureUV.x, 1.0 - vTextureUV.y), 0.0).xyz;
    vPixelEmissive = clamp(vPixelEmissive + vec3(((interference._noise - 0.5) * 2.0) * noiseIntensity), vec3(0.0), vec3(1.0));
    highp vec3 vResult = (((((vPixelEmissive * vPixelEmissive) * fBrightness) + vBlackEmissive) * vPixelMatrix) * fScanline) + vAmbientEmissive;
    bool _1378 = any(greaterThanEqual(vUVW.xy, vec2(1.0)));
    bool _1387;
    if (!_1378)
    {
        _1387 = any(lessThan(vUVW.xy, vec2(0.0)));
    }
    else
    {
        _1387 = _1378;
    }
    bool _1394;
    if (!_1387)
    {
        _1394 = vUVW.z > 0.0;
    }
    else
    {
        _1394 = _1387;
    }
    if (_1394)
    {
        return vec3(0.0);
    }
    return vResult;
}

SurfaceInfo Scene_GetSurfaceInfo(highp vec3 vRayOrigin, highp vec3 vRayDir, SceneResult traceResult)
{
    SurfaceInfo surfaceInfo;
    surfaceInfo.vPos = vRayOrigin + (vRayDir * traceResult.fDist);
    surfaceInfo.vNormal = Scene_GetNormal(surfaceInfo.vPos);
    surfaceInfo.vBumpNormal = surfaceInfo.vNormal;
    surfaceInfo.vAlbedo = vec3(1.0);
    surfaceInfo.vR0 = vec3(0.0199999995529651641845703125);
    surfaceInfo.fSmoothness = 1.0;
    surfaceInfo.vEmissive = vec3(0.0);
    if (traceResult.iObjectId == 0)
    {
        surfaceInfo.vR0 = vec3(0.0199999995529651641845703125);
        surfaceInfo.vAlbedo = textureLod(table, traceResult.vUVW.xz * 2.0, 0.0).xyz;
        surfaceInfo.vAlbedo *= surfaceInfo.vAlbedo;
        surfaceInfo.fSmoothness = clamp(1.0 - ((surfaceInfo.vAlbedo.x * surfaceInfo.vAlbedo.x) * 2.0), 0.0, 1.0);
    }
    if (traceResult.iObjectId == 1)
    {
        surfaceInfo.vAlbedo = vec3(0.0199999995529651641845703125);
        highp vec3 param = traceResult.vUVW;
        surfaceInfo.vEmissive = SampleScreen(param);
    }
    if (traceResult.iObjectId == 2)
    {
        surfaceInfo.vAlbedo = vec3(0.5, 0.4000000059604644775390625, 0.300000011920928955078125);
        surfaceInfo.fSmoothness = 0.4000000059604644775390625;
    }
    if (traceResult.iObjectId == 3)
    {
        surfaceInfo.vAlbedo = vec3(0.02999999932944774627685546875, 0.02999999932944774627685546875, 0.0500000007450580596923828125);
        surfaceInfo.fSmoothness = 0.5;
    }
    if (traceResult.iObjectId == 4)
    {
        surfaceInfo.vAlbedo = vec3(0.00999999977648258209228515625);
        surfaceInfo.fSmoothness = 0.89999997615814208984375;
        surfaceInfo.vR0 = vec3(0.800000011920928955078125);
    }
    return surfaceInfo;
}

highp float Scene_TraceShadow(highp vec3 vRayOrigin, highp vec3 vRayDir, highp float fMinDist, highp float fLightDist)
{
    highp float res = 1.0;
    highp float t = fMinDist;
    for (int i = 0; i < 16; i++)
    {
        highp vec3 param = vRayOrigin + (vRayDir * t);
        highp float h = Scene_GetDistance(param).fDist;
        res = min(res, (8.0 * h) / t);
        t += clamp(h, 0.0199999995529651641845703125, 0.100000001490116119384765625);
        if ((h < 9.9999997473787516355514526367188e-05) || (t > fLightDist))
        {
            break;
        }
    }
    return clamp(res, 0.0, 1.0);
}

highp float Light_GIV(highp float dotNV, highp float k)
{
    return 1.0 / (((dotNV + 9.9999997473787516355514526367188e-05) * (1.0 - k)) + k);
}

void Light_Add(inout SurfaceLighting lighting, SurfaceInfo surface, highp vec3 vViewDir, highp vec3 vLightDir, highp vec3 vLightColour)
{
    highp float fNDotL = clamp(dot(vLightDir, surface.vBumpNormal), 0.0, 1.0);
    lighting.vDiffuse += (vLightColour * fNDotL);
    highp vec3 vH = normalize((-vViewDir) + vLightDir);
    highp float fNdotV = clamp(dot(-vViewDir, surface.vBumpNormal), 0.0, 1.0);
    highp float fNdotH = clamp(dot(surface.vBumpNormal, vH), 0.0, 1.0);
    highp float alpha = 1.0 - surface.fSmoothness;
    highp float alphaSqr = alpha * alpha;
    highp float denom = ((fNdotH * fNdotH) * (alphaSqr - 1.0)) + 1.0;
    highp float d = alphaSqr / ((3.1415927410125732421875 * denom) * denom);
    highp float k = alpha / 2.0;
    highp float param = fNDotL;
    highp float param_1 = k;
    highp float param_2 = fNdotV;
    highp float param_3 = k;
    highp float vis = Light_GIV(param, param_1) * Light_GIV(param_2, param_3);
    highp float fSpecularIntensity = (d * vis) * fNDotL;
    lighting.vSpecular += (vLightColour * fSpecularIntensity);
}

void Light_AddDirectional(inout SurfaceLighting lighting, SurfaceInfo surface, highp vec3 vViewDir, highp vec3 vLightDir, highp vec3 vLightColour)
{
    highp float fAttenuation = 1.0;
    highp float fShadowFactor = Scene_TraceShadow(surface.vPos, vLightDir, 0.100000001490116119384765625, 10.0);
    SurfaceLighting param = lighting;
    SurfaceInfo param_1 = surface;
    Light_Add(param, param_1, vViewDir, vLightDir, (vLightColour * fShadowFactor) * fAttenuation);
    lighting = param;
}

void Light_AddPoint(inout SurfaceLighting lighting, SurfaceInfo surface, highp vec3 vViewDir, highp vec3 vLightPos, highp vec3 vLightColour)
{
    highp vec3 vPos = surface.vPos;
    highp vec3 vToLight = vLightPos - vPos;
    highp vec3 vLightDir = normalize(vToLight);
    highp float fDistance2 = dot(vToLight, vToLight);
    highp float fAttenuation = 100.0 / fDistance2;
    highp float fShadowFactor = Scene_TraceShadow(surface.vPos, vLightDir, 0.100000001490116119384765625, length(vToLight));
    SurfaceLighting param = lighting;
    SurfaceInfo param_1 = surface;
    Light_Add(param, param_1, vViewDir, vLightDir, (vLightColour * fShadowFactor) * fAttenuation);
    lighting = param;
}

highp float Scene_GetAmbientOcclusion(highp vec3 vPos, highp vec3 vDir)
{
    highp float fOcclusion = 0.0;
    highp float fScale = 1.0;
    for (int i = 0; i < 5; i++)
    {
        highp float fOffsetDist = 0.001000000047497451305389404296875 + ((0.100000001490116119384765625 * float(i)) / 4.0);
        highp vec3 vAOPos = (vDir * fOffsetDist) + vPos;
        highp vec3 param = vAOPos;
        highp float fDist = Scene_GetDistance(param).fDist;
        fOcclusion += ((fOffsetDist - fDist) * fScale);
        fScale *= 0.4000000059604644775390625;
    }
    return clamp(1.0 - (30.0 * fOcclusion), 0.0, 1.0);
}

SurfaceLighting Scene_GetSurfaceLighting(highp vec3 vViewDir, SurfaceInfo surfaceInfo)
{
    SurfaceLighting surfaceLighting;
    surfaceLighting.vDiffuse = vec3(0.0);
    surfaceLighting.vSpecular = vec3(0.0);
    SurfaceLighting param = surfaceLighting;
    SurfaceInfo param_1 = surfaceInfo;
    Light_AddDirectional(param, param_1, vViewDir, g_vSunDir, g_vSunColor);
    surfaceLighting = param;
    SurfaceLighting param_2 = surfaceLighting;
    SurfaceInfo param_3 = surfaceInfo;
    Light_AddPoint(param_2, param_3, vViewDir, vec3(1.39999997615814208984375, 2.0, 0.800000011920928955078125), vec3(0.20000000298023223876953125));
    surfaceLighting = param_2;
    highp float fAO = Scene_GetAmbientOcclusion(surfaceInfo.vPos, surfaceInfo.vNormal);
    surfaceLighting.vDiffuse += (g_vAmbientColor * (fAO * ((surfaceInfo.vBumpNormal.y * 0.5) + 0.5)));
    return surfaceLighting;
}

highp vec3 Light_GetFresnel(highp vec3 vView, highp vec3 vNormal, highp vec3 vR0, highp float fGloss)
{
    highp float NdotV = max(0.0, dot(vView, vNormal));
    return vR0 + (((vec3(1.0) - vR0) * pow(1.0 - NdotV, 5.0)) * pow(fGloss, 20.0));
}

highp float Env_GetFogFactor(highp vec3 vRayOrigin, highp vec3 vRayDir, highp float fDist)
{
    highp float kFogDensity = 9.9999997473787516355514526367188e-06;
    return exp(fDist * (-kFogDensity));
}

highp vec3 Env_GetFogColor(highp vec3 vDir)
{
    return vec3(0.4000000059604644775390625, 1.0, 1.2000000476837158203125);
}

highp vec3 Env_ApplyAtmosphere(highp vec3 vColor, highp vec3 vRayOrigin, highp vec3 vRayDir, highp float fDist)
{
    highp vec3 vResult = vColor;
    highp float fFogFactor = Env_GetFogFactor(vRayOrigin, vRayDir, fDist);
    highp vec3 vFogColor = Env_GetFogColor(vRayDir);
    vResult = mix(vFogColor, vResult, vec3(fFogFactor));
    return vResult;
}

highp vec3 FX_Apply(highp vec3 vColor, highp vec3 vRayOrigin, highp vec3 vRayDir, highp float fDist)
{
    return vColor;
}

highp float EncodeDepthAndObject(highp float depth, int objectId)
{
    return depth;
}

highp vec4 Scene_GetColorAndDepth(inout highp vec3 vRayOrigin, inout highp vec3 vRayDir)
{
    highp vec3 vResultColor = vec3(0.0);
    highp float fStartDist = 0.0;
    highp float fMaxDist = 10.0;
    highp vec3 vRemaining = vec3(1.0);
    SceneResult firstTraceResult;
    for (int iPassIndex = 0; iPassIndex < 3; iPassIndex++)
    {
        highp float param = fStartDist;
        highp float param_1 = fMaxDist;
        SceneResult traceResult = Scene_Trace(vRayOrigin, vRayDir, param, param_1);
        if (iPassIndex == 0)
        {
            firstTraceResult = traceResult;
        }
        highp vec3 vColor = vec3(0.0);
        highp vec3 vReflectAmount = vec3(0.0);
        if (traceResult.iObjectId < 0)
        {
            vColor = Env_GetSkyColor(vRayOrigin, vRayDir).xyz;
        }
        else
        {
            SceneResult param_2 = traceResult;
            SurfaceInfo surfaceInfo = Scene_GetSurfaceInfo(vRayOrigin, vRayDir, param_2);
            SurfaceInfo param_3 = surfaceInfo;
            SurfaceLighting surfaceLighting = Scene_GetSurfaceLighting(vRayDir, param_3);
            highp vec3 param_4 = -vRayDir;
            highp vec3 param_5 = surfaceInfo.vBumpNormal;
            highp vec3 param_6 = surfaceInfo.vR0;
            highp float param_7 = surfaceInfo.fSmoothness;
            vReflectAmount = Light_GetFresnel(param_4, param_5, param_6, param_7);
            vColor = ((surfaceInfo.vAlbedo * surfaceLighting.vDiffuse) + surfaceInfo.vEmissive) * (vec3(1.0) - vReflectAmount);
            highp vec3 vReflectRayOrigin = surfaceInfo.vPos;
            highp vec3 vReflectRayDir = normalize(reflect(vRayDir, surfaceInfo.vBumpNormal));
            fStartDist = 0.001000000047497451305389404296875 / max(1.0000000116860974230803549289703e-07, abs(dot(vReflectRayDir, surfaceInfo.vNormal)));
            vColor += (surfaceLighting.vSpecular * vReflectAmount);
            vColor = Env_ApplyAtmosphere(vColor, vRayOrigin, vRayDir, traceResult.fDist);
            highp vec3 param_8 = vColor;
            vColor = FX_Apply(param_8, vRayOrigin, vRayDir, traceResult.fDist);
            vRayOrigin = vReflectRayOrigin;
            vRayDir = vReflectRayDir;
        }
        vResultColor += (vColor * vRemaining);
        vRemaining *= vReflectAmount;
    }
    highp float param_9 = firstTraceResult.fDist;
    int param_10 = firstTraceResult.iObjectId;
    return vec4(vResultColor, EncodeDepthAndObject(param_9, param_10));
}

highp vec4 MainCommon(highp vec3 vRayOrigin, highp vec3 vRayDir)
{
    highp vec3 param = vRayOrigin;
    highp vec3 param_1 = vRayDir;
    highp vec4 _1832 = Scene_GetColorAndDepth(param, param_1);
    highp vec4 vColorLinAndDepth = _1832;
    highp vec4 _1833 = vColorLinAndDepth;
    highp vec3 _1835 = max(_1833.xyz, vec3(0.0));
    vColorLinAndDepth.x = _1835.x;
    vColorLinAndDepth.y = _1835.y;
    vColorLinAndDepth.z = _1835.z;
    highp vec4 FragColor_1 = vColorLinAndDepth;
    highp float fExposure = 2.0;
    highp vec4 _1846 = FragColor_1;
    highp vec3 _1848 = _1846.xyz * fExposure;
    FragColor_1.x = _1848.x;
    FragColor_1.y = _1848.y;
    FragColor_1.z = _1848.z;
    FragColor_1.w = vColorLinAndDepth.w;
    return FragColor_1;
}

bool AtAddress(ivec2 p, ivec2 c)
{
    return all(equal(p, c));
}

void StoreVec4(ivec2 vAddr, highp vec4 vValue, inout highp vec4 fragColor, ivec2 fragCoord)
{
    ivec2 param = fragCoord;
    ivec2 param_1 = vAddr;
    bvec4 _312 = bvec4(AtAddress(param, param_1));
    fragColor = vec4(_312.x ? vValue.x : fragColor.x, _312.y ? vValue.y : fragColor.y, _312.z ? vValue.z : fragColor.z, _312.w ? vValue.w : fragColor.w);
}

void Cam_StoreState(ivec2 addr, CameraState cam, inout highp vec4 fragColor, ivec2 fragCoord)
{
    ivec2 param = addr + ivec2(0);
    highp vec4 param_1 = vec4(cam.vPos, 0.0);
    highp vec4 param_2 = fragColor;
    ivec2 param_3 = fragCoord;
    StoreVec4(param, param_1, param_2, param_3);
    fragColor = param_2;
    ivec2 param_4 = addr + ivec2(1, 0);
    highp vec4 param_5 = vec4(cam.vTarget, cam.fFov);
    highp vec4 param_6 = fragColor;
    ivec2 param_7 = fragCoord;
    StoreVec4(param_4, param_5, param_6, param_7);
    fragColor = param_6;
    ivec2 param_8 = addr + ivec2(2, 0);
    highp vec4 param_9 = vec4(cam.vJitter, cam.fPlaneInFocus, 0.0);
    highp vec4 param_10 = fragColor;
    ivec2 param_11 = fragCoord;
    StoreVec4(param_8, param_9, param_10, param_11);
    fragColor = param_10;
}

void main()
{
    kScreenRsolution = vec2(480.0, 576.0);
    g_vSunDir = vec3(0.42426407337188720703125, 0.565685451030731201171875, -0.707106769084930419921875);
    g_vSunColor = vec3(3.0, 2.849999904632568359375, 2.400000095367431640625);
    g_vAmbientColor = vec3(0.800000011920928955078125);
    highp vec2 vUV = (vTexCoord * params.OutputSize.xy) / params.OutputSize.xy;
    CameraState camA;
    CameraState cam;
    if (params.cam_spot > (-0.5))
    {
        int param = int(params.cam_spot);
        CameraState _2035 = GetCameraPosition(param);
        camA = _2035;
        cam.vPos = camA.vPos;
        cam.vTarget = camA.vTarget;
        cam.fFov = camA.fFov;
        cam.fPlaneInFocus = camA.fPlaneInFocus;
    }
    else
    {
        highp float fSeqTime = float(params.FrameCount) / 60.0;
        highp float fSequenceSegLength = 5.0;
        highp float fSeqIndex = floor(fSeqTime / fSequenceSegLength);
        highp float fSeqPos = fract(fSeqTime / fSequenceSegLength);
        int iIndex = int(fSeqIndex);
        int iIndexNext = int(fSeqIndex) + 1;
        int param_1 = iIndex;
        CameraState _2075 = GetCameraPosition(param_1);
        camA = _2075;
        int param_2 = iIndexNext;
        CameraState _2079 = GetCameraPosition(param_2);
        CameraState camB = _2079;
        highp float t = smoothstep(0.300000011920928955078125, 1.0, fSeqPos);
        cam.vPos = mix(camA.vPos, camB.vPos, vec3(t));
        cam.vTarget = mix(camA.vTarget, camB.vTarget, vec3(t));
        cam.fFov = mix(camA.fFov, camB.fFov, t);
        cam.fPlaneInFocus = mix(camA.fPlaneInFocus, camB.fPlaneInFocus, t);
    }
    cam.vJitter = vec2(1.0);
    highp vec2 vJitterUV = vUV + (cam.vJitter / params.OutputSize.xy);
    highp vec3 param_3;
    highp vec3 param_4;
    Cam_GetCameraRay(vJitterUV, cam, param_3, param_4);
    highp vec3 vRayOrigin = param_3;
    highp vec3 vRayDir = param_4;
    highp float fHitDist = 0.0;
    highp vec3 param_5 = vRayOrigin;
    highp vec3 param_6 = vRayDir;
    FragColor = MainCommon(param_5, param_6);
    ivec2 param_7 = ivec2(0);
    highp vec4 param_8 = FragColor;
    ivec2 param_9 = ivec2(vTexCoord * params.OutputSize.xy);
    Cam_StoreState(param_7, cam, param_8, param_9);
    FragColor = param_8;
}

