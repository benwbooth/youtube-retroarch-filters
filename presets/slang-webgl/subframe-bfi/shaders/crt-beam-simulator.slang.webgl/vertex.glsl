#version 300 es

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
    uint TotalSubFrames;
    uint CurrentSubFrame;
    float GAIN_VS_BLUR;
    float GAMMA;
    float FPS_DIVISOR;
    float LCD_ANTI_RETENTION_TOGGLE;
    float POS_MOD;
    float LCD_INVERSION_COMPENSATION_SLEW;
    float SCAN_DIRECTION;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float tubePos;
bool LCD_ANTI_RETENTION;
float EFFECTIVE_FRAMES_PER_HZ;

void main()
{
    LCD_ANTI_RETENTION = params.LCD_ANTI_RETENTION_TOGGLE != 0.0;
    bool _51;
    if (LCD_ANTI_RETENTION)
    {
        bool _36 = floor(float(params.TotalSubFrames)) == float(params.TotalSubFrames);
        bool _50;
        if (_36)
        {
            _50 = floor(float(params.TotalSubFrames) / 2.0) == (float(params.TotalSubFrames) / 2.0);
        }
        else
        {
            _50 = _36;
        }
        _51 = _50;
    }
    else
    {
        _51 = LCD_ANTI_RETENTION;
    }
    float _53;
    if (_51)
    {
        _53 = float(params.TotalSubFrames) + (0.001000000047497451305389404296875 * clamp(params.LCD_INVERSION_COMPENSATION_SLEW, 1.0, 1000.0));
    }
    else
    {
        _53 = float(params.TotalSubFrames);
    }
    EFFECTIVE_FRAMES_PER_HZ = _53;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    if (int(params.SCAN_DIRECTION) == 1)
    {
        tubePos = vTexCoord.y;
    }
    else
    {
        if (int(params.SCAN_DIRECTION) == 2)
        {
            tubePos = 1.0 - vTexCoord.y;
        }
        else
        {
            if (int(params.SCAN_DIRECTION) == 3)
            {
                tubePos = vTexCoord.x;
            }
            else
            {
                if (int(params.SCAN_DIRECTION) == 4)
                {
                    tubePos = 1.0 - vTexCoord.x;
                }
                else
                {
                    tubePos = 0.0;
                }
            }
        }
    }
}

