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
    highp float u_mode;
    highp float c_bw;
    highp float l_bw;
    highp float u_gain;
    highp float u_pal;
    highp float u_cable;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 invdims;
in highp vec2 ogl2pos;
in highp float cycles;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

highp float blackman(highp float n, highp float N, highp float bw)
{
    return ((0.5 - bw) - (0.5 * cos((6.283185482025146484375 * n) / N))) + (bw * cos((12.56637096405029296875 * n) / N));
}

highp vec3 rgb2yiq(highp vec3 rgb)
{
    highp float Y = dot(rgb, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
    highp float I = dot(rgb, vec3(0.596000015735626220703125, -0.273999989032745361328125, -0.3219999969005584716796875));
    highp float Q = dot(rgb, vec3(0.2109999954700469970703125, -0.5230000019073486328125, 0.3120000064373016357421875));
    return vec3(Y, I, Q);
}

highp vec3 yiq2rgb(highp vec3 yiq)
{
    highp float r = dot(yiq, vec3(1.0, 0.95599997043609619140625, 0.620999991893768310546875));
    highp float g = dot(yiq, vec3(1.0, -0.272000014781951904296875, -0.647000014781951904296875));
    highp float b = dot(yiq, vec3(1.0, -1.10599994659423828125, 1.70299994945526123046875));
    return vec3(r, g, b);
}

void main()
{
    highp vec2 dx = vec2(invdims.x, 0.0);
    highp float total_luma = 0.0;
    highp float total_chroma = 0.0;
    highp vec3 color = vec3(0.0);
    highp float _140;
    if (params.u_mode == 0.0)
    {
        _140 = floor(ogl2pos.y) * cycles;
    }
    else
    {
        highp float _156;
        if (params.u_pal == 1.0)
        {
            _156 = mod(floor(ogl2pos.y), 2.0) * 3.1415927410125732421875;
        }
        else
        {
            _156 = 0.0;
        }
        _140 = _156;
    }
    highp float line = _140;
    bool _172 = params.u_mode == 0.0;
    bool _179;
    if (_172)
    {
        _179 = params.u_cable != 0.0;
    }
    else
    {
        _179 = _172;
    }
    highp float _180;
    if (_179)
    {
        _180 = mod(float(params.FrameCount), 2.0) * 3.1415927410125732421875;
    }
    else
    {
        bool _193 = params.u_mode == 0.0;
        bool _199;
        if (_193)
        {
            _199 = params.u_cable == 0.0;
        }
        else
        {
            _199 = _193;
        }
        highp float _200;
        if (_199)
        {
            _200 = mod(float(params.FrameCount), 3.0) * 3.1415927410125732421875;
        }
        else
        {
            _200 = 0.0;
        }
        _180 = _200;
    }
    highp float timer = _180;
    highp float _222;
    highp float _240;
    highp float _256;
    highp float _281;
    highp float _355;
    highp float _387;
    highp float _411;
    highp float n = 0.0;
    for (;;)
    {
        if (params.u_cable == 0.0)
        {
            _222 = 13.0;
        }
        else
        {
            _222 = (params.u_cable == 1.0) ? 11.0 : 9.0;
        }
        if (n < _222)
        {
            if (params.u_cable == 0.0)
            {
                _240 = 13.0;
            }
            else
            {
                _240 = (params.u_cable == 1.0) ? 11.0 : 9.0;
            }
            highp float offset = n - ((_240 - 1.0) / 2.0);
            if (params.u_cable == 0.0)
            {
                highp vec2 param = vec2(vTexCoord.y, (float(params.FrameCount) / 60.0) + offset);
                _256 = (rand(param) - 0.5) * 0.20000000298023223876953125;
            }
            else
            {
                _256 = 0.0;
            }
            highp float rf_jitter = _256;
            if (params.u_cable == 0.0)
            {
                _281 = 13.0;
            }
            else
            {
                _281 = (params.u_cable == 1.0) ? 11.0 : 9.0;
            }
            highp float param_1 = n;
            highp float param_2 = _281;
            highp float param_3 = params.c_bw / 10.0;
            highp float weight = blackman(param_1, param_2, param_3);
            total_chroma += weight;
            highp vec3 param_4 = texture(Source, vTexCoord + (dx * offset)).xyz;
            highp vec3 res = rgb2yiq(param_4);
            highp float phase = ((((floor(ogl2pos.x) + offset) + rf_jitter) * cycles) + line) + timer;
            highp float cs = cos(phase);
            highp float sn = sin(phase);
            highp vec2 burst = vec2(cs, sn);
            highp vec3 _343 = res;
            highp vec2 _345 = _343.yz * burst;
            res.y = _345.x;
            res.z = _345.y;
            if (params.u_cable != 2.0)
            {
                _355 = dot(vec3(1.0), res);
            }
            else
            {
                _355 = dot(vec2(1.0), res.yz);
            }
            highp float signal = _355;
            highp vec3 _376 = color;
            highp vec2 _378 = _376.yz + ((burst * (signal * weight)) * params.u_gain);
            color.y = _378.x;
            color.z = _378.y;
            if (params.u_cable == 0.0)
            {
                _387 = 13.0;
            }
            else
            {
                _387 = (params.u_cable == 1.0) ? 11.0 : 9.0;
            }
            highp float param_5 = n;
            highp float param_6 = _387;
            highp float param_7 = params.l_bw / 10.0;
            highp float weightY = blackman(param_5, param_6, param_7);
            total_luma += weightY;
            if (params.u_cable != 2.0)
            {
                _411 = signal * weightY;
            }
            else
            {
                _411 = res.x * weightY;
            }
            color.x += _411;
            n += 1.0;
            continue;
        }
        else
        {
            break;
        }
    }
    color.x /= total_luma;
    highp vec3 _435 = color;
    highp vec2 _438 = _435.yz / vec2(total_chroma);
    color.y = _438.x;
    color.z = _438.y;
    highp vec3 param_8 = color;
    FragColor = vec4(yiq2rgb(param_8), 1.0);
}

