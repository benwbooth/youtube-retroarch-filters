#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float u_svideo;
    highp float u_system;
    highp float u_comb;
    highp float u_chroma;
    highp float LPY;
    highp float LPC;
    highp float u_res;
    highp float uModePAL;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 invdims;
in highp vec2 ogl2pos;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 yiq(highp vec3 c)
{
    highp float Y = ((0.2989999949932098388671875 * c.x) + (0.58700001239776611328125 * c.y)) + (0.114000000059604644775390625 * c.z);
    highp float I = ((0.595899999141693115234375 * c.x) - (0.2745999991893768310546875 * c.y)) - (0.3212999999523162841796875 * c.z);
    highp float Q = ((0.21150000393390655517578125 * c.x) - (0.522700011730194091796875 * c.y)) + (0.3111999928951263427734375 * c.z);
    return vec3(Y, I, Q);
}

highp vec3 rgb(highp vec3 yiq_1)
{
    highp float Y = yiq_1.x;
    highp float I = yiq_1.y;
    highp float Q = yiq_1.z;
    highp float R = (Y + (0.9563000202178955078125 * I)) + (0.620999991893768310546875 * Q);
    highp float G = (Y - (0.2721000015735626220703125 * I)) - (0.64740002155303955078125 * Q);
    highp float B = (Y - (1.1068999767303466796875 * I)) + (1.70459997653961181640625 * Q);
    return vec3(R, G, B);
}

void main()
{
    highp vec3 final = vec3(0.0);
    highp vec2 dx = vec2(invdims.x, 0.0);
    highp vec2 dy = vec2(0.0, invdims.y * 0.25);
    highp float sumY = 0.0;
    highp float sumC = 0.0;
    highp float sumQ = 0.0;
    highp float nin_delay = (params.u_system == 0.0) ? 3.0 : 2.0;
    highp float line = mod(floor(ogl2pos.y) * 2.0, nin_delay) * global.SourceSize.x;
    int _175 = -int(params.u_res);
    highp float _228;
    highp float _258;
    highp float _274;
    highp float _312;
    highp float _325;
    highp float _413;
    highp float _432;
    highp float _453;
    highp float _490;
    for (int i = _175; i < (int(params.u_res) + 1); i++)
    {
        highp float n = float(i);
        highp float p = n;
        highp float wY = exp(((-params.LPY) * n) * n);
        highp float wC = exp(((-params.LPC) * p) * p);
        sumY += wY;
        sumC += wC;
        if (params.u_system == 0.0)
        {
            bool _250 = params.u_system == 0.0;
            bool _257;
            if (!_250)
            {
                _257 = params.u_system == 2.0;
            }
            else
            {
                _257 = _250;
            }
            if (_257)
            {
                _258 = (((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0) * 12.0) / 4.0;
            }
            else
            {
                if (params.u_system == 1.0)
                {
                    _274 = (((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0) * 30.0) / 8.0;
                }
                else
                {
                    _274 = ((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0) * 4.0;
                }
                _258 = _274;
            }
            _228 = (((mod(float(global.FrameCount), 2.0) * 0.5) * 6.28318500518798828125) * ((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0)) / _258;
        }
        else
        {
            _228 = 0.0;
        }
        bool _304 = params.u_system == 0.0;
        bool _311;
        if (!_304)
        {
            _311 = params.u_system == 2.0;
        }
        else
        {
            _311 = _304;
        }
        if (_311)
        {
            _312 = (((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0) * 12.0) / 4.0;
        }
        else
        {
            if (params.u_system == 1.0)
            {
                _325 = (((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0) * 30.0) / 8.0;
            }
            else
            {
                _325 = ((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0) * 4.0;
            }
            _312 = _325;
        }
        highp float phase = (((((ogl2pos.x + n) + line) + _228) * ((params.uModePAL == 0.0) ? 3579500.0 : 4433600.0)) / _312) * 6.28318500518798828125;
        if (params.uModePAL == 1.0)
        {
            if (mod(floor(ogl2pos.y), 2.0) < 0.5)
            {
                phase += 3.1415927410125732421875;
            }
        }
        highp float cs = cos(phase);
        highp float sn = sin(phase);
        highp vec3 burst1 = vec3(1.0, cs, sn);
        highp vec3 burst2 = vec3(1.0, -cs, -sn);
        highp vec3 param = texture(Source, vTexCoord + (dx * n)).xyz;
        highp vec3 res1 = yiq(param) * burst1;
        highp vec3 param_1 = texture(Source, (vTexCoord + (dx * n)) - dy).xyz;
        highp vec3 res2 = yiq(param_1) * burst2;
        if (params.u_svideo == 0.0)
        {
            _413 = dot(vec3(1.0), res1);
        }
        else
        {
            _413 = dot(vec2(1.0), res1.yz);
        }
        highp float signal1 = _413;
        highp float signal2 = dot(vec3(1.0), res2);
        if (params.u_svideo == 0.0)
        {
            _432 = (signal1 + signal2) * 0.5;
        }
        else
        {
            _432 = res1.x;
        }
        highp float luma = _432;
        final.x += (luma * wY);
        if (params.u_svideo == 0.0)
        {
            _453 = (((signal1 - (luma * params.u_comb)) * wC) * burst1.y) * params.u_chroma;
        }
        else
        {
            _453 = ((signal1 * wC) * burst1.y) * params.u_chroma;
        }
        final.y += _453;
        if (params.u_svideo == 0.0)
        {
            _490 = (((signal1 - (luma * params.u_comb)) * wC) * burst1.z) * params.u_chroma;
        }
        else
        {
            _490 = ((signal1 * wC) * burst1.z) * params.u_chroma;
        }
        final.z += _490;
    }
    final.x /= sumY;
    final.y += (final.z * 0.20000000298023223876953125);
    highp vec3 _538 = final;
    highp vec2 _541 = _538.yz / vec2(sumC);
    final.y = _541.x;
    final.z = _541.y;
    highp vec3 param_2 = final;
    highp vec3 _550 = rgb(param_2);
    FragColor.x = _550.x;
    FragColor.y = _550.y;
    FragColor.z = _550.z;
}

