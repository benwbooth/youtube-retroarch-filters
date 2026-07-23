#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 t1;
out vec4 t2;
out vec4 t3;
out vec4 t4;
out vec4 t5;
out vec4 t6;
out vec4 t7;
out vec4 t8;
vec3 dtt;

void main()
{
    dtt = vec3(65536.0, 255.0, 1.0);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float dx = global.SourceSize.z;
    float dy = global.SourceSize.w;
    vec2 _60 = vTexCoord + vec2(-dx, -dy);
    t1.x = _60.x;
    t1.y = _60.y;
    vec2 _72 = vTexCoord + vec2(-dx, 0.0);
    t1.z = _72.x;
    t1.w = _72.y;
    vec2 _83 = vTexCoord + vec2(dx, -dy);
    t2.x = _83.x;
    t2.y = _83.y;
    vec2 _95 = vTexCoord + vec2(dx + dx, -dy);
    t2.z = _95.x;
    t2.w = _95.y;
    vec2 _105 = vTexCoord + vec2(-dx, 0.0);
    t3.x = _105.x;
    t3.y = _105.y;
    vec2 _113 = vTexCoord + vec2(dx, 0.0);
    t3.z = _113.x;
    t3.w = _113.y;
    vec2 _124 = vTexCoord + vec2(dx + dx, 0.0);
    t4.x = _124.x;
    t4.y = _124.y;
    vec2 _134 = vTexCoord + vec2(-dx, dy);
    t4.z = _134.x;
    t4.w = _134.y;
    vec2 _143 = vTexCoord + vec2(0.0, dy);
    t5.x = _143.x;
    t5.y = _143.y;
    vec2 _152 = vTexCoord + vec2(dx, dy);
    t5.z = _152.x;
    t5.w = _152.y;
    vec2 _164 = vTexCoord + vec2(dx + dx, dy);
    t6.x = _164.x;
    t6.y = _164.y;
    vec2 _176 = vTexCoord + vec2(-dx, dy + dy);
    t6.z = _176.x;
    t6.w = _176.y;
    vec2 _187 = vTexCoord + vec2(0.0, dy + dy);
    t7.x = _187.x;
    t7.y = _187.y;
    vec2 _198 = vTexCoord + vec2(dx, dy + dy);
    t7.z = _198.x;
    t7.w = _198.y;
    vec2 _212 = vTexCoord + vec2(dx + dx, dy + dy);
    t8.x = _212.x;
    t8.y = _212.y;
}

