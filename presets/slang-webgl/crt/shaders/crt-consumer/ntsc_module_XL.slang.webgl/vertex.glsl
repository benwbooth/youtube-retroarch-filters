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
    float N_SYSTEM;
    float Luma_bw;
    float Chroma_bw;
    float U_RADIUS;
    float uModePAL;
    float c_gain;
    float COMB;
    float SVIDEO;
    float RY_boost;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 ogl2pos;
out vec2 invdims;
out float cycles;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    ogl2pos = vTexCoord * params.SourceSize.xy;
    invdims = vec2(1.0) / params.SourceSize.xy;
    float _63;
    if (params.N_SYSTEM == 0.0)
    {
        _63 = 5369317.5;
    }
    else
    {
        float _71;
        if (params.N_SYSTEM == 1.0)
        {
            _71 = (params.OriginalSize.x < 300.0) ? 5369317.5 : 6711647.0;
        }
        else
        {
            float _87;
            if (params.N_SYSTEM == 2.0)
            {
                _87 = (params.OriginalSize.x < 300.0) ? 5369317.5 : 7159090.0;
            }
            else
            {
                _87 = (params.N_SYSTEM == 3.0) ? 7159090.0 : 5369317.5;
            }
            _71 = _87;
        }
        _63 = _71;
    }
    float clock = _63;
    cycles = 3579545.0 / clock;
}

