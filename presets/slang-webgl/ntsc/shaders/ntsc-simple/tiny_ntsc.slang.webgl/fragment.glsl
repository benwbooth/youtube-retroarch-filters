#version 300 es
precision highp float;
precision highp int;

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
    highp float comb;
    highp float taps;
    highp float lpf_w;
    highp float lpf_w_c;
    highp float y_lpf;
    highp float c_lpf;
    highp float ntsc_sat;
    highp float NINT_MOD;
    highp float D_CRAWL;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 ogl2pos;
in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 RGBYUV;
highp mat3 YUV2RGB;

highp float blackman(highp float n, highp float N, highp float bw)
{
    return ((0.5 - bw) - (0.5 * cos((6.283185482025146484375 * n) / N))) + (bw * cos((12.56637096405029296875 * n) / N));
}

void main()
{
    RGBYUV = mat3(vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(-0.2989999949932098388671875, -0.58700001239776611328125, 0.885999977588653564453125), vec3(0.7009999752044677734375, -0.58700001239776611328125, -0.114000000059604644775390625));
    YUV2RGB = mat3(vec3(1.0, 0.0, 1.13982999324798583984375), vec3(1.0, -0.3946500122547149658203125, -0.5806000232696533203125), vec3(1.0, 2.0321099758148193359375, 0.0));
    highp vec2 p = vec2(global.SourceSize.z * params.lpf_w, 0.0);
    highp vec2 pc = vec2(global.SourceSize.z * params.lpf_w_c, 0.0);
    highp vec2 y = vec2(0.0, global.SourceSize.w * 0.5);
    highp vec3 final = vec3(0.0);
    highp float sum = 0.0;
    highp float sumY = 0.0;
    int steps = int(params.taps);
    int _113 = -steps;
    highp float _170;
    highp float _179;
    highp float _204;
    highp float _218;
    highp float _225;
    highp float _247;
    highp float _254;
    highp float _272;
    highp float _285;
    highp float _292;
    for (int i = _113; i <= steps; i++)
    {
        highp float n = float(i);
        highp float w = exp(((-params.c_lpf) * n) * n);
        highp float param = n + float(steps);
        highp float param_1 = float(steps) * 2.0;
        highp float param_2 = params.y_lpf;
        highp float wY = blackman(param, param_1, param_2);
        if (global.OriginalSize.x < 300.0)
        {
            _170 = 5369317.5;
        }
        else
        {
            if (global.OriginalSize.x == 320.0)
            {
                _179 = 6711647.0;
            }
            else
            {
                _179 = 3579545.0 * (global.OriginalSize.x / 180.0);
            }
            _170 = _179;
        }
        highp float phase_x = (((floor(ogl2pos.x) + n) * 3.1415927410125732421875) * 3579545.0) / _170;
        bool _196 = global.OriginalSize.x < 300.0;
        bool _203;
        if (_196)
        {
            _203 = params.NINT_MOD == 1.0;
        }
        else
        {
            _203 = _196;
        }
        if (_203)
        {
            if (global.OriginalSize.x < 300.0)
            {
                _218 = 5369317.5;
            }
            else
            {
                if (global.OriginalSize.x == 320.0)
                {
                    _225 = 6711647.0;
                }
                else
                {
                    _225 = 3579545.0 * (global.OriginalSize.x / 180.0);
                }
                _218 = _225;
            }
            _204 = (((mod(floor(ogl2pos.y), 3.0) * 3.1415927410125732421875) * 3579545.0) / _218) * 2.0;
        }
        else
        {
            if (global.OriginalSize.x < 300.0)
            {
                _247 = 5369317.5;
            }
            else
            {
                if (global.OriginalSize.x == 320.0)
                {
                    _254 = 6711647.0;
                }
                else
                {
                    _254 = 3579545.0 * (global.OriginalSize.x / 180.0);
                }
                _247 = _254;
            }
            _204 = (((mod(floor(ogl2pos.y), 2.0) * 3.1415927410125732421875) * 3579545.0) / _247) * 2.0;
        }
        if (params.D_CRAWL == 1.0)
        {
            if (global.OriginalSize.x < 300.0)
            {
                _285 = 5369317.5;
            }
            else
            {
                if (global.OriginalSize.x == 320.0)
                {
                    _292 = 6711647.0;
                }
                else
                {
                    _292 = 3579545.0 * (global.OriginalSize.x / 180.0);
                }
                _285 = _292;
            }
            _272 = ((mod(float(global.FrameCount), 2.0) * 3.1415927410125732421875) * 3579545.0) / _285;
        }
        else
        {
            _272 = 0.0;
        }
        highp float phase = (phase_x + _204) + _272;
        highp vec3 carrier = vec3(1.0, cos(phase), sin(phase));
        highp vec3 carrierup = vec3(1.0, -carrier.y, -carrier.z);
        highp vec3 res = texture(Source, vTexCoord + (p * n)).xyz * RGBYUV;
        highp vec3 resc = texture(Source, vTexCoord + (pc * n)).xyz * RGBYUV;
        highp vec3 resup = texture(Source, (vTexCoord + (p * n)) - y).xyz * RGBYUV;
        highp vec3 resupc = texture(Source, (vTexCoord + (pc * n)) - y).xyz * RGBYUV;
        res *= carrier;
        resc *= carrier;
        resup *= carrierup;
        resupc *= carrierup;
        highp float line = dot(res, vec3(1.0));
        highp float linec = dot(resc, vec3(1.0));
        highp float lineup = dot(resup, vec3(1.0));
        highp float lineupc = dot(resupc, vec3(1.0));
        highp float luma = (line + lineup) * 0.5;
        highp float lumac = (linec + lineupc) * 0.5;
        highp float chroma = linec - (lumac * params.comb);
        bool _420 = i > (-(steps / 2));
        bool _428;
        if (_420)
        {
            _428 = i < ((steps / 2) + 1);
        }
        else
        {
            _428 = _420;
        }
        if (_428)
        {
            final.x += (luma * wY);
            sumY += wY;
        }
        highp vec3 _458 = final;
        highp vec2 _460 = _458.yz + (((vec2(chroma) * vec2(params.ntsc_sat * 1.5, params.ntsc_sat * 2.0)) * carrier.yz) * w);
        final.y = _460.x;
        final.z = _460.y;
        sum += w;
    }
    final.x /= sumY;
    highp vec3 _476 = final;
    highp vec2 _479 = _476.yz / vec2(sum);
    final.y = _479.x;
    final.z = _479.y;
    highp vec3 _489 = clamp(final * YUV2RGB, vec3(0.0), vec3(1.0));
    FragColor.x = _489.x;
    FragColor.y = _489.y;
    FragColor.z = _489.z;
}

