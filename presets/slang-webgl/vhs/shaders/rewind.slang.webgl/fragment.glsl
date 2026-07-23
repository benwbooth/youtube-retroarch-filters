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
    int FrameDirection;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D rew;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp float onOff(highp float a, highp float b, highp float c, highp float framecount)
{
    return step(c, sin((framecount * 0.001000000047497451305389404296875) + (a * cos((framecount * 0.001000000047497451305389404296875) * b))));
}

highp vec2 jumpy(highp vec2 uv, highp float framecount)
{
    highp vec2 look = uv;
    highp float window = 1.0 / (1.0 + ((80.0 * (look.y - mod(framecount / 4.0, 1.0))) * (look.y - mod(framecount / 4.0, 1.0))));
    highp float param = 4.0;
    highp float param_1 = 4.0;
    highp float param_2 = 0.300000011920928955078125;
    highp float param_3 = framecount;
    look.x += (((((0.0500000007450580596923828125 * sin((look.y * 10.0) + framecount)) / 20.0) * onOff(param, param_1, param_2, param_3)) * (0.5 + cos(framecount * 20.0))) * window);
    highp float param_4 = 2.0;
    highp float param_5 = 3.0;
    highp float param_6 = 0.89999997615814208984375;
    highp float param_7 = framecount;
    highp float vShift = (0.4000000059604644775390625 * onOff(param_4, param_5, param_6, param_7)) * ((sin(framecount) * sin(framecount * 20.0)) + (0.5 + ((0.100000001490116119384765625 * sin(framecount * 200.0)) * cos(framecount))));
    look.y = mod(look.y - (0.00999999977648258209228515625 * vShift), 1.0);
    return look;
}

highp float rand(highp vec2 co)
{
    return fract(sin(dot(co, vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875);
}

void main()
{
    highp vec4 texColor = texture(Source, vTexCoord);
    if (float(params.FrameDirection) < 0.0)
    {
        highp vec2 uv = vTexCoord;
        uv.x -= (sin(0.000600000028498470783233642578125 * mod(float(params.FrameCount), 11.0)) * cos(mod(float(params.FrameCount), 17.0) * (-uv.y)));
        highp vec2 param = uv;
        highp float param_1 = float(params.FrameCount);
        texColor = texture(Source, jumpy(param, param_1));
        highp vec2 param_2 = vTexCoord;
        highp float param_3 = float(params.FrameCount);
        highp vec4 rew_osd = texture(rew, jumpy(param_2, param_3));
        highp float _230;
        if (mod(float(params.FrameCount), 100.0) < 50.0)
        {
            _230 = rew_osd.w;
        }
        else
        {
            _230 = 0.0;
        }
        rew_osd.w = _230;
        texColor = mix(texColor, rew_osd, vec4(rew_osd.w));
        highp vec2 samplePosition = uv - vec2(0.0, 0.449999988079071044921875);
        highp vec2 param_4 = vec2(float(params.FrameCount), vTexCoord.y);
        samplePosition.x += (rand(param_4) + 0.5);
        highp vec2 param_5 = vec2(float(params.FrameCount));
        samplePosition.y += ((rand(param_5) - 0.5) / 32.0);
        highp vec2 param_6 = vec2(vTexCoord.y, float(params.FrameCount));
        highp vec2 param_7 = vec2(vTexCoord.y, float(params.FrameCount) + 1.0);
        highp vec2 param_8 = vec2(vTexCoord.y, float(params.FrameCount) + 2.0);
        texColor += ((vec4(-0.5) + vec4(rand(param_6), rand(param_7), rand(param_8), 0.0)) * 0.100000001490116119384765625);
        highp vec2 param_9 = vec2(floor(samplePosition.y * 160.0), floor(samplePosition.x * cos(float(params.FrameCount)))) + vec2(float(params.FrameCount), 0.0);
        highp float whiteNoise = rand(param_9);
        bool _339 = whiteNoise > (11.5 - (30.0 * samplePosition.y));
        bool _351;
        if (!_339)
        {
            _351 = whiteNoise < (1.5 - (5.0 * samplePosition.y));
        }
        else
        {
            _351 = _339;
        }
        bool _372;
        if (_351)
        {
            bool _360 = whiteNoise > (11.5 - (30.0 * (samplePosition.y + 0.5)));
            bool _371;
            if (!_360)
            {
                _371 = whiteNoise < (1.5 - (5.0 * (samplePosition.y + 0.4000000059604644775390625)));
            }
            else
            {
                _371 = _360;
            }
            _372 = _371;
        }
        else
        {
            _372 = _351;
        }
        if (_372)
        {
            samplePosition.y = 1.0 - samplePosition.y;
        }
        else
        {
            highp vec2 param_10 = samplePosition;
            texColor += vec4(0.5 + rand(param_10));
        }
    }
    FragColor = texColor;
}

