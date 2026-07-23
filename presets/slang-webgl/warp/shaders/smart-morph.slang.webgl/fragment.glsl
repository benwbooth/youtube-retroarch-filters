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
    highp float SM_MODE;
    highp float SM_RANGE;
    highp float SM_PWR;
    highp float SM_STRMIN;
    highp float SM_STRMAX;
    highp float SM_CUTLO;
    highp float SM_CUTHI;
    highp float SM_DEBUG;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 B = texture(Source, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xyz;
    highp vec3 D = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 E = texture(Source, vTexCoord + (vec2(0.0) * params.SourceSize.zw)).xyz;
    highp vec3 F = texture(Source, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xyz;
    highp vec3 H = texture(Source, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xyz;
    highp float e = dot(E, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp float di = 0.0;
    highp vec3 res;
    if (params.SM_RANGE == 2.0)
    {
        highp vec2 b = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625) * mat2x3(vec3(B), vec3(H));
        if (params.SM_MODE > 0.5)
        {
            di = max(b.x, b.y);
        }
        else
        {
            di = min(b.x, b.y);
        }
        bvec3 _143 = bvec3(di == b.y);
        res = vec3(_143.x ? B.x : H.x, _143.y ? B.y : H.y, _143.z ? B.z : H.z);
    }
    else
    {
        if (params.SM_RANGE == 1.0)
        {
            highp vec2 b_1 = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625) * mat2x3(vec3(D), vec3(F));
            if (params.SM_MODE > 0.5)
            {
                di = max(b_1.x, b_1.y);
            }
            else
            {
                di = min(b_1.x, b_1.y);
            }
            bvec3 _186 = bvec3(di == b_1.y);
            res = vec3(_186.x ? D.x : F.x, _186.y ? D.y : F.y, _186.z ? D.z : F.z);
        }
        else
        {
            highp vec4 b_2 = vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625) * mat4x3(vec3(B), vec3(D), vec3(H), vec3(F));
            if (params.SM_MODE > 0.5)
            {
                di = min(min(b_2.x, b_2.y), min(b_2.z, min(b_2.w, e)));
            }
            else
            {
                di = max(max(b_2.x, b_2.y), max(b_2.z, max(b_2.w, e)));
            }
            highp vec3 _252;
            if (di == b_2.x)
            {
                _252 = B;
            }
            else
            {
                highp vec3 _261;
                if (di == b_2.y)
                {
                    _261 = D;
                }
                else
                {
                    bvec3 _272 = bvec3(di == b_2.z);
                    _261 = vec3(_272.x ? H.x : F.x, _272.y ? H.y : F.y, _272.z ? H.z : F.z);
                }
                _252 = _261;
            }
            res = _252;
        }
    }
    di = abs(e - di);
    highp float _286;
    if (di <= params.SM_CUTLO)
    {
        _286 = params.SM_STRMIN;
    }
    else
    {
        highp float _298;
        if (di >= params.SM_CUTHI)
        {
            _298 = params.SM_STRMAX;
        }
        else
        {
            _298 = (smoothstep(0.0, 1.0, pow((di - params.SM_CUTLO) / (params.SM_CUTHI - params.SM_CUTLO), params.SM_PWR)) * (params.SM_STRMAX - params.SM_STRMIN)) + params.SM_STRMIN;
        }
        _286 = _298;
    }
    highp float str = _286;
    if (params.SM_DEBUG > 0.5)
    {
        highp vec3 _340 = vec3(str);
        FragColor.x = _340.x;
        FragColor.y = _340.y;
        FragColor.z = _340.z;
        return;
    }
    highp vec3 _351;
    if (di == 0.0)
    {
        _351 = E;
    }
    else
    {
        _351 = mix(E, res, vec3(str));
    }
    FragColor.x = _351.x;
    FragColor.y = _351.y;
    FragColor.z = _351.z;
}

