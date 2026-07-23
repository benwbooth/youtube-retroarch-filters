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
    float AA_RESOLUTION_X;
    float AA_RESOLUTION_Y;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;
vec3 dt;

void main()
{
    dt = vec3(1.0);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float _53;
    if (params.AA_RESOLUTION_X == 0.0)
    {
        _53 = params.SourceSize.x;
    }
    else
    {
        _53 = params.AA_RESOLUTION_X;
    }
    float _68;
    if (params.AA_RESOLUTION_Y == 0.0)
    {
        _68 = params.SourceSize.y;
    }
    else
    {
        _68 = params.AA_RESOLUTION_Y;
    }
    vec2 ps = vec2(1.0 / _53, 1.0 / _68);
    float dx = ps.x * 0.5;
    float dy = ps.y * 0.5;
    vec2 _93 = vTexCoord + vec2(-dx, 0.0);
    t1.x = _93.x;
    t1.y = _93.y;
    vec2 _103 = vTexCoord + vec2(dx, 0.0);
    t2.x = _103.x;
    t2.y = _103.y;
    vec2 _113 = vTexCoord + vec2(0.0, -dy);
    t3.x = _113.x;
    t3.y = _113.y;
    vec2 _122 = vTexCoord + vec2(0.0, dy);
    t4.x = _122.x;
    t4.y = _122.y;
    vec2 _133 = vTexCoord + vec2(-dx, -dy);
    t1.z = _133.x;
    t1.w = _133.y;
    vec2 _145 = vTexCoord + vec2(-dx, dy);
    t2.z = _145.x;
    t2.w = _145.y;
    vec2 _155 = vTexCoord + vec2(dx, -dy);
    t3.z = _155.x;
    t3.w = _155.y;
    vec2 _164 = vTexCoord + vec2(dx, dy);
    t4.z = _164.x;
    t4.w = _164.y;
}

