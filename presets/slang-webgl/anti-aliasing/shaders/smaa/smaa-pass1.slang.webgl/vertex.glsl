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
    float SMAA_THRESHOLD;
    float SMAA_MAX_SEARCH_STEPS;
    float SMAA_MAX_SEARCH_STEPS_DIAG;
    float SMAA_CORNER_ROUNDING;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 pixcoord;
out vec4 offset[3];
float THRESHOLD;
float MAX_SEARCH_STEPS;
float MAX_SEARCH_STEPS_DIAG;
float CORNER_ROUNDING;

void SMAABlendingWeightCalculationVS(vec2 texcoord, out vec2 pixcoord_1, inout vec4 offset_1[3])
{
    pixcoord_1 = texcoord * vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).zw;
    offset_1[0] = vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy * vec4(-0.25, -0.125, 1.25, -0.125) + texcoord.xyxy;
    offset_1[1] = vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy * vec4(-0.125, -0.25, -0.125, 1.25) + texcoord.xyxy;
    offset_1[2] = vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xxyy * (vec4(-2.0, 2.0, -2.0, 2.0) * MAX_SEARCH_STEPS) + vec4(offset_1[0].xz, offset_1[1].yw);
}

void main()
{
    THRESHOLD = params.SMAA_THRESHOLD;
    MAX_SEARCH_STEPS = params.SMAA_MAX_SEARCH_STEPS;
    MAX_SEARCH_STEPS_DIAG = params.SMAA_MAX_SEARCH_STEPS_DIAG;
    CORNER_ROUNDING = params.SMAA_CORNER_ROUNDING;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 param = TexCoord;
    vec2 param_1;
    vec4 param_2[3];
    SMAABlendingWeightCalculationVS(param, param_1, param_2);
    pixcoord = param_1;
    offset = param_2;
}

