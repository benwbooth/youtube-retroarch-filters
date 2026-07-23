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
    float u_mode;
    float c_bw;
    float l_bw;
    float u_gain;
    float u_pal;
    float u_cable;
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
    float _65;
    if (params.u_mode == 0.0)
    {
        _65 = 0.6665999889373779296875;
    }
    else
    {
        float _73;
        if (params.u_mode == 1.0)
        {
            _73 = (params.OriginalSize.x < 300.0) ? 0.6665999889373779296875 : 0.533299982547760009765625;
        }
        else
        {
            float _89;
            if (params.u_mode == 2.0)
            {
                _89 = (params.OriginalSize.x < 300.0) ? 0.6665999889373779296875 : 0.5;
            }
            else
            {
                _89 = 3.57954502105712890625;
            }
            _73 = _89;
        }
        _65 = _73;
    }
    cycles = 3.1415927410125732421875 * _65;
    float _108;
    if (params.u_cable == 0.0)
    {
        _108 = (sin((float(params.FrameCount) / 60.0) * 0.800000011920928955078125) * 0.00200000009499490261077880859375) * 0.20000000298023223876953125;
    }
    else
    {
        _108 = 0.0;
    }
    float rf_drift = _108;
    vTexCoord.x += (rf_drift * sin((vTexCoord.y * 120.0) + ((float(params.FrameCount) / 60.0) * 5.0)));
}

