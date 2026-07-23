#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OriginalSize;
    vec4 SourceSize;
};

uniform UBO global;

struct Push
{
    float CVBS_SVIDEO_RGB;
    float h2x;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out float cutH;

void main()
{
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    cutH = global.SourceSize.x / 2.0;
    if (params.CVBS_SVIDEO_RGB < 2.0)
    {
        if (params.h2x == 0.0)
        {
            cutH /= 4.0;
        }
        else
        {
            if (params.h2x == 1.0)
            {
                cutH /= 2.0;
            }
            else
            {
                if (global.OriginalSize.x > 500.0)
                {
                    cutH /= 2.0;
                }
            }
        }
        vTexCoord -= vec2(0.5 / cutH, 0.0);
    }
}

