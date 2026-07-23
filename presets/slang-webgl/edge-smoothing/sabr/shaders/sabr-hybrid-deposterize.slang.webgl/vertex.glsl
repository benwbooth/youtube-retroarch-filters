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
    float minimum;
    float maximum;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 tc;
layout(location = 1) in vec2 TexCoord;
out vec4 xyp_1_2_3;
out vec4 xyp_6_7_8;
out vec4 xyp_11_12_13;
out vec4 xyp_16_17_18;
out vec4 xyp_21_22_23;
out vec4 xyp_5_10_15;
out vec4 xyp_9_14_9;

void main()
{
    gl_Position = global.MVP * Position;
    float x = params.SourceSize.z;
    float y = params.SourceSize.w;
    tc = TexCoord * vec2(1.00039994716644287109375, 1.0);
    xyp_1_2_3 = tc.xxxy + vec4(-x, 0.0, x, (-2.0) * y);
    xyp_6_7_8 = tc.xxxy + vec4(-x, 0.0, x, -y);
    xyp_11_12_13 = tc.xxxy + vec4(-x, 0.0, x, 0.0);
    xyp_16_17_18 = tc.xxxy + vec4(-x, 0.0, x, y);
    xyp_21_22_23 = tc.xxxy + vec4(-x, 0.0, x, 2.0 * y);
    xyp_5_10_15 = tc.xyyy + vec4((-2.0) * x, -y, 0.0, y);
    xyp_9_14_9 = tc.xyyy + vec4(2.0 * x, -y, 0.0, y);
}

