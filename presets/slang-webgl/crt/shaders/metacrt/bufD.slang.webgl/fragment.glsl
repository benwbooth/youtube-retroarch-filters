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
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D cubeMap;
uniform highp sampler2D table;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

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

highp float DecodeDepthAndObjectId(highp float value, out int objectId)
{
    objectId = 0;
    return max(0.0, value);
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

highp vec3 Tonemap(highp vec3 x)
{
    highp float a = 0.00999999977648258209228515625;
    highp float b = 0.1319999992847442626953125;
    highp float c = 0.00999999977648258209228515625;
    highp float d = 0.16300000250339508056640625;
    highp float e = 0.101000003516674041748046875;
    return (x * ((x * a) + vec3(b))) / ((x * ((x * c) + vec3(d))) + vec3(e));
}

highp vec3 TAA_ColorSpace(highp vec3 color)
{
    highp vec3 param = color;
    return Tonemap(param);
}

highp float hash13(inout highp vec3 p3)
{
    p3 = fract(p3 * 443.897491455078125);
    p3 += vec3(dot(p3, p3.yzx + vec3(19.1900005340576171875)));
    return fract((p3.x + p3.y) * p3.z);
}

bool AtAddress(ivec2 p, ivec2 c)
{
    return all(equal(p, c));
}

void StoreVec4(ivec2 vAddr, highp vec4 vValue, inout highp vec4 fragColor, ivec2 fragCoord)
{
    ivec2 param = fragCoord;
    ivec2 param_1 = vAddr;
    bvec4 _144 = bvec4(AtAddress(param, param_1));
    fragColor = vec4(_144.x ? vValue.x : fragColor.x, _144.y ? vValue.y : fragColor.y, _144.z ? vValue.z : fragColor.z, _144.w ? vValue.w : fragColor.w);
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
    ivec2 param_1 = ivec2(0);
    CameraState param;
    Cam_LoadState(param, Source, param_1);
    CameraState camCurr = param;
    ivec2 param_3 = ivec2(0);
    CameraState param_2;
    Cam_LoadState(param_2, cubeMap, param_3);
    CameraState camPrev = param_2;
    highp vec2 vUV = (vTexCoord * params.OutputSize.xy) / params.OutputSize.xy;
    highp vec2 vUnJitterUV = vUV - (camCurr.vJitter / params.OutputSize.xy);
    FragColor = textureLod(Source, vUnJitterUV, 0.0);
    highp vec3 param_4;
    highp vec3 param_5;
    Cam_GetCameraRay(vUV, camCurr, param_4, param_5);
    highp vec3 vRayOrigin = param_4;
    highp vec3 vRayDir = param_5;
    highp vec4 vCurrTexel = texelFetch(Source, ivec2(vTexCoord * params.OutputSize.xy), 0);
    highp float param_6 = vCurrTexel.w;
    int param_7;
    highp float _445 = DecodeDepthAndObjectId(param_6, param_7);
    int iObjectId = param_7;
    highp float fDepth = _445;
    highp vec3 vWorldPos = vRayOrigin + (vRayDir * fDepth);
    highp vec2 vPrevUV = Cam_GetUVFromWindowCoord(Cam_WorldToWindowCoord(vWorldPos, camPrev));
    bool _461 = all(greaterThanEqual(vPrevUV, vec2(0.0)));
    bool _468;
    if (_461)
    {
        _468 = all(lessThan(vPrevUV, vec2(1.0)));
    }
    else
    {
        _468 = _461;
    }
    if (_468)
    {
        highp vec3 vMin = vec3(10000.0);
        highp vec3 vMax = vec3(-10000.0);
        ivec2 vCurrXY = ivec2(floor(vTexCoord * params.OutputSize.xy));
        int iNeighborhoodSize = 1;
        int _488 = -iNeighborhoodSize;
        for (int iy = _488; iy <= iNeighborhoodSize; iy++)
        {
            int _499 = -iNeighborhoodSize;
            for (int ix = _499; ix <= iNeighborhoodSize; ix++)
            {
                ivec2 iOffset = ivec2(ix, iy);
                highp vec3 param_8 = texelFetch(Source, vCurrXY + iOffset, 0).xyz;
                highp vec3 vTest = TAA_ColorSpace(param_8);
                vMin = min(vMin, vTest);
                vMax = max(vMax, vTest);
            }
        }
        highp float epsilon = 0.001000000047497451305389404296875;
        vMin -= vec3(epsilon);
        vMax += vec3(epsilon);
        highp float fBlend = 0.0;
        highp vec4 vHistory = textureLod(cubeMap, vPrevUV, 0.0);
        highp vec3 param_9 = vHistory.xyz;
        highp vec3 vPrevTest = TAA_ColorSpace(param_9);
        bool _556 = all(greaterThanEqual(vPrevTest, vMin));
        bool _563;
        if (_556)
        {
            _563 = all(lessThanEqual(vPrevTest, vMax));
        }
        else
        {
            _563 = _556;
        }
        if (_563)
        {
            fBlend = 0.89999997615814208984375;
        }
        highp vec4 _567 = FragColor;
        highp vec3 _573 = mix(_567.xyz, vHistory.xyz, vec3(fBlend));
        FragColor.x = _573.x;
        FragColor.y = _573.y;
        FragColor.z = _573.z;
    }
    highp vec3 param_10 = vec3(vTexCoord * params.OutputSize.xy, float(params.FrameCount) / 60.0);
    highp float _596 = hash13(param_10);
    highp vec4 _601 = FragColor;
    highp vec3 _604 = _601.xyz + vec3(((_596 * 2.0) - 1.0) * 0.02999999932944774627685546875);
    FragColor.x = _604.x;
    FragColor.y = _604.y;
    FragColor.z = _604.z;
    ivec2 param_11 = ivec2(0);
    highp vec4 param_12 = FragColor;
    ivec2 param_13 = ivec2(vTexCoord * params.OutputSize.xy);
    Cam_StoreState(param_11, camCurr, param_12, param_13);
    FragColor = param_12;
    ivec2 param_14 = ivec2(3, 0);
    highp vec4 param_15 = FragColor;
    ivec2 param_16 = ivec2(vTexCoord * params.OutputSize.xy);
    Cam_StoreState(param_14, camPrev, param_15, param_16);
    FragColor = param_15;
}

