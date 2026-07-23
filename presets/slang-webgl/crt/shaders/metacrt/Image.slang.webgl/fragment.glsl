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
    highp float flip_image;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D cubeMap;
uniform highp sampler2D table;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float fGolden;

highp vec4 LoadVec4(highp sampler2D tex, ivec2 vAddr)
{
    return texelFetch(tex, vAddr, 0);
}

void Cam_LoadState(inout CameraState cam, highp sampler2D tex, ivec2 addr)
{
    ivec2 param = addr + ivec2(0);
    highp vec4 vPos = LoadVec4(tex, param);
    cam.vPos = vPos.xyz;
    ivec2 param_1 = addr + ivec2(1, 0);
    highp vec4 targetFov = LoadVec4(tex, param_1);
    cam.vTarget = targetFov.xyz;
    cam.fFov = targetFov.w;
    ivec2 param_2 = addr + ivec2(2, 0);
    highp vec4 jitterDof = LoadVec4(tex, param_2);
    cam.vJitter = jitterDof.xy;
    cam.fPlaneInFocus = jitterDof.z;
}

highp float DecodeDepthAndObjectId(highp float value, out int objectId)
{
    objectId = 0;
    return max(0.0, value);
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

highp vec2 Cam_WorldToWindowCoord(highp vec3 vWorldPos, CameraState cameraState)
{
    highp vec3 vOffset = vWorldPos - cameraState.vPos;
    highp vec3 vCameraLocal = vOffset * Cam_GetWorldToCameraRotMatrix(cameraState);
    highp vec2 vWindowPos = vCameraLocal.xy / vec2(vCameraLocal.z * tan(radians(cameraState.fFov)));
    return vWindowPos;
}

highp vec2 Cam_GetUVFromWindowCoord(highp vec2 vWindow)
{
    highp vec2 vScaledWindow = vWindow;
    vScaledWindow.x *= (params.OutputSize.y / params.OutputSize.x);
    return (vScaledWindow * 0.5) + vec2(0.5);
}

highp float GetCoC(highp float fDistance, highp float fPlaneInFocus)
{
    highp float fAperture = min(1.0, (fPlaneInFocus * fPlaneInFocus) * 0.5);
    highp float fFocalLength = 0.02999999932944774627685546875;
    return abs((fAperture * (fFocalLength * (fDistance - fPlaneInFocus))) / (fDistance * (fPlaneInFocus - fFocalLength)));
}

highp float Hash(highp float p)
{
    highp vec2 p2 = fract(vec2(p) * vec2(4.438974857330322265625, 3.9729731082916259765625));
    p2 += vec2(dot(p2.yx, p2 + vec2(19.1900005340576171875)));
    return fract(p2.x * p2.y);
}

highp float GetVignetting(highp vec2 vUV, highp float fScale, highp float fPower, highp float fStrength)
{
    highp vec2 vOffset = ((vUV - vec2(0.5)) * 1.41421353816986083984375) * fScale;
    highp float fDist = max(0.0, 1.0 - length(vOffset));
    highp float fShade = 1.0 - pow(fDist, fPower);
    fShade = 1.0 - (fShade * fStrength);
    return fShade;
}

highp vec3 Tonemap(highp vec3 x)
{
    highp float a = 0.00999999977648258209228515625;
    highp float b = 0.1319999992847442626953125;
    highp float c = 0.00999999977648258209228515625;
    highp float d = 0.16300000250339508056640625;
    highp float e = 0.101000003516674041748046875;
    return (x * ((x * a) + vec3(b))) / ((x * ((x * c) + vec3(d))) + vec3(e));
}

void main()
{
    fGolden = 2.3999626636505126953125;
    highp vec2 fragCoord = vTexCoord * params.OutputSize.xy;
    ivec2 param_1 = ivec2(0);
    CameraState param;
    Cam_LoadState(param, Source, param_1);
    CameraState camCurr = param;
    ivec2 param_3 = ivec2(3, 0);
    CameraState param_2;
    Cam_LoadState(param_2, Source, param_3);
    CameraState camPrev = param_2;
    highp vec2 vUV = fragCoord / params.OutputSize.xy;
    highp vec4 vSample = texelFetch(Source, ivec2(fragCoord), 0);
    highp float param_4 = vSample.w;
    int param_5;
    highp float _393 = DecodeDepthAndObjectId(param_4, param_5);
    int iObjectId = param_5;
    highp float fDepth = _393;
    highp vec3 param_6;
    highp vec3 param_7;
    Cam_GetCameraRay(vUV, camCurr, param_6, param_7);
    highp vec3 vRayOrigin = param_6;
    highp vec3 vRayDir = param_7;
    highp vec3 vWorldPos = vRayOrigin + (vRayDir * fDepth);
    highp vec2 vPrevUV = Cam_GetUVFromWindowCoord(Cam_WorldToWindowCoord(vWorldPos, camPrev));
    highp vec3 vResult = vec3(0.0);
    highp float fTot = 0.0;
    highp float fPlaneInFocus = camCurr.fPlaneInFocus;
    highp float param_8 = fDepth;
    highp float param_9 = camCurr.fPlaneInFocus;
    highp float fCoC = GetCoC(param_8, param_9);
    highp float r = 1.0;
    highp vec2 vangle = vec2(0.0, fCoC);
    highp float fWeight = max(0.001000000047497451305389404296875, fCoC);
    vResult = vSample.xyz * fWeight;
    fTot += fWeight;
    highp float fMotionBlurTaps = 64.0;
    highp float fShutterAngle = 0.5;
    highp float f = 0.0;
    highp float fIndex = 0.0;
    int param_12;
    for (int i = 1; i < 64; i++)
    {
        highp float param_10 = (((float(params.FrameCount) / 60.0) + fIndex) + vUV.x) + (vUV.y * 12.34500026702880859375);
        highp float fRandomT = Hash(param_10);
        highp float fOrderedT = fIndex / fMotionBlurTaps;
        highp float fDofT = fOrderedT;
        highp float fMotionT = fRandomT;
        highp vec2 vTapUV = vUV;
        vTapUV = mix(vTapUV, vPrevUV, vec2((fMotionT - 0.5) * fShutterAngle));
        highp float fTheta = (fDofT * fGolden) * fMotionBlurTaps;
        highp float fRadius = (fCoC * sqrt(fDofT * fMotionBlurTaps)) / sqrt(fMotionBlurTaps);
        vTapUV += (vec2(sin(fTheta), cos(fTheta)) * fRadius);
        highp vec4 vTapSample = textureLod(Source, vTapUV, 0.0);
        highp float param_11 = vTapSample.w;
        highp float _530 = DecodeDepthAndObjectId(param_11, param_12);
        int iTapObjectId = param_12;
        highp float fTapDepth = _530;
        if (fTapDepth > 0.0)
        {
            highp float param_13 = fTapDepth;
            highp float param_14 = fPlaneInFocus;
            highp float fCurrCoC = GetCoC(param_13, param_14);
            highp float fCurrWeight = max(0.001000000047497451305389404296875, fCurrCoC);
            vResult += (vTapSample.xyz * fCurrWeight);
            fTot += fCurrWeight;
        }
        f += 1.0;
        fIndex += 1.0;
    }
    vResult /= vec3(fTot);
    FragColor = vec4(vResult, 1.0);
    highp float param_15 = 0.699999988079071044921875;
    highp float param_16 = 2.0;
    highp float param_17 = 1.0;
    highp float fShade = GetVignetting(vUV, param_15, param_16, param_17);
    highp vec4 _579 = FragColor;
    highp vec3 _581 = _579.xyz * fShade;
    FragColor.x = _581.x;
    FragColor.y = _581.y;
    FragColor.z = _581.z;
    highp vec3 param_18 = FragColor.xyz;
    highp vec3 _592 = Tonemap(param_18);
    FragColor.x = _592.x;
    FragColor.y = _592.y;
    FragColor.z = _592.z;
    FragColor.w = 1.0;
}

