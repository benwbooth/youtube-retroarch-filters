#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
    float interlace_bff;
    float force_noninterlaced;
    float interlace_1080;
};

uniform Push registers;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float interlaced;

bool is_interlaced(float num_lines)
{
    bool _21 = (num_lines > 288.5) && (num_lines < 576.5);
    bool _36;
    if (_21)
    {
        _36 = registers.force_noninterlaced < 0.5;
    }
    else
    {
        _36 = _21;
    }
    bool sd_interlace = _36;
    bool hd_interlace = registers.interlace_1080 > 0.5;
    return sd_interlace || hd_interlace;
}

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float param = registers.SourceSize.y;
    interlaced = float(is_interlaced(param));
}

