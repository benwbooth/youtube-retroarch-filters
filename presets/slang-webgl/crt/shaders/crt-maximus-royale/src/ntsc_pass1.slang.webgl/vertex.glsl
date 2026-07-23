#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    float h2x;
    float CVBS_SVIDEO_RGB;
    float CVBS_RES;
    float CVBS_PHASE;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec2 pix_no;
mat3 mix_matCVBS;
mat3 mix_matSVIDEO;

void main()
{
    mix_matCVBS = mat3(vec3(1.0, params.h2x + params.CVBS_RES, params.h2x + params.CVBS_RES), vec3(params.h2x + params.CVBS_RES, 2.0, 0.0), vec3(params.h2x + params.CVBS_RES, 0.0, 2.0));
    mix_matSVIDEO = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, 2.0, 0.0), vec3(0.0, 0.0, 2.0));
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    if (params.CVBS_SVIDEO_RGB < 2.0)
    {
        vec2 cutH = vec2(1.0);
        vec2 doubleY = vec2(1.0);
        vec2 Src_Size = global.SourceSize.xy * vec2(0.25, 1.0);
        vec2 Out_Size = global.OutputSize.xy * vec2(0.5, 1.0);
        if (params.h2x == 0.0)
        {
            cutH.x = 4.0;
        }
        if (params.h2x == 1.0)
        {
            cutH.x = 2.0;
        }
        if (global.OriginalSize.y > 400.0)
        {
            doubleY.y = 0.5;
        }
        vec2 SrcSize = Src_Size / cutH;
        vec2 OutSize = Out_Size / cutH;
        pix_no = ((TexCoord * SrcSize) * (OutSize / SrcSize)) * doubleY;
    }
}

