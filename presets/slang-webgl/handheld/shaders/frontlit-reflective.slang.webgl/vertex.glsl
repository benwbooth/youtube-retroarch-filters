#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    uint FrameCount;
    float ambient_bright;
    float point_bright;
    float point_light_x;
    float point_light_y;
    float light_tilt;
    float tilt_mult_x;
    float tilt_mult_y;
    float green_bias;
    float focus;
    float schmutz;
    float car_mode;
    float fr_dummy1;
    float fr_dummy2;
    float tilt_correction_x;
    float tilt_correction_y;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 lightCoord;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord * 1.00010001659393310546875;
    vec2 lightxy = vec2(0.0);
    lightxy = vec2(params.point_light_x, params.point_light_y);
    lightCoord = vec2((lightxy.x * 0.5) + 0.5, (((-1.0) * lightxy.y) * 0.5) + 0.5);
}

