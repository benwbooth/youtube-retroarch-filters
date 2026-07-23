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
    float SMAA_EDT;
    float SMAA_THRESHOLD;
    float SMAA_MAX_SEARCH_STEPS;
    float SMAA_MAX_SEARCH_STEPS_DIAG;
    float SMAA_LOCAL_CONTRAST_ADAPTATION_FACTOR;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 offset[3];
float THRESHOLD;
float MAX_SEARCH_STEPS;
float MAX_SEARCH_STEPS_DIAG;
float LOCAL_CONTRAST_ADAPTATION_FACTOR;

void SMAAEdgeDetectionVS(vec2 texcoord, inout vec4 offset_1[3])
{
    offset_1[0] = vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy * vec4(-1.0, 0.0, 0.0, -1.0) + texcoord.xyxy;
    offset_1[1] = vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy * vec4(1.0, 0.0, 0.0, 1.0) + texcoord.xyxy;
    offset_1[2] = vec4(params.SourceSize.z, params.SourceSize.w, params.SourceSize.x, params.SourceSize.y).xyxy * vec4(-2.0, 0.0, 0.0, -2.0) + texcoord.xyxy;
}

void main()
{
    THRESHOLD = params.SMAA_THRESHOLD;
    MAX_SEARCH_STEPS = params.SMAA_MAX_SEARCH_STEPS;
    MAX_SEARCH_STEPS_DIAG = params.SMAA_MAX_SEARCH_STEPS_DIAG;
    LOCAL_CONTRAST_ADAPTATION_FACTOR = params.SMAA_LOCAL_CONTRAST_ADAPTATION_FACTOR;
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    vec2 param = TexCoord;
    vec4 param_1[3];
    SMAAEdgeDetectionVS(param, param_1);
    offset = param_1;
}

