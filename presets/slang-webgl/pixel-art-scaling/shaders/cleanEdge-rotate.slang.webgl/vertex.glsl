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
    float simthresh;
    float linewidth;
    float ce_rotation;
    float ce_zoom;
    float ce_x_off;
    float ce_y_off;
    float ce_mode;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 size;
out vec2 v_px;
float lineWidth;
float ROTATION;
float ZOOM;
float X_OFF;
float Y_OFF;
float similarThreshold;
bool mode;

vec2 rotate(vec2 uv, float th)
{
    return mat2(vec2(cos(th), sin(th)), vec2(-sin(th), cos(th))) * uv;
}

void main()
{
    lineWidth = params.linewidth;
    ROTATION = params.ce_rotation;
    ZOOM = params.ce_zoom;
    X_OFF = params.ce_x_off;
    Y_OFF = params.ce_y_off;
    similarThreshold = params.simthresh;
    mode = params.ce_mode != 0.0;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    size = params.SourceSize.xy + vec2(9.9999997473787516355514526367188e-05);
    v_px = (TexCoord - vec2(0.5)) * size;
    v_px *= ZOOM;
    v_px += (vec2(X_OFF, Y_OFF) * size);
    vec2 param = v_px;
    float param_1 = ROTATION;
    v_px = rotate(param, param_1) + (size * 0.5);
}

