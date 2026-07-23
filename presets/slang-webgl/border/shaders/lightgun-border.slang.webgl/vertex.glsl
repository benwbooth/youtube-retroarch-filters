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
    uint TotalSubFrames;
    uint CurrentSubFrame;
    vec4 FinalViewportSize;
    float bordersize;
    float bordercolor;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec4 sindenBorder;
out vec4 borderCol;
int col;

void main()
{
    col = int(params.bordercolor);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    float borderthick = params.bordersize * 0.25;
    sindenBorder.x = borderthick * (params.FinalViewportSize.y * params.FinalViewportSize.z);
    sindenBorder.y = 1.0 - sindenBorder.x;
    sindenBorder.z = borderthick;
    sindenBorder.w = 1.0 - borderthick;
    if (col == 2)
    {
        borderCol = vec4(1.0, 1.0, 0.0, 1.0);
    }
    else
    {
        if (col == 3)
        {
            borderCol = vec4(0.0, 1.0, 0.0, 1.0);
        }
        else
        {
            if (col == 4)
            {
                borderCol = vec4(0.0, 1.0, 1.0, 1.0);
            }
            else
            {
                if (col == 5)
                {
                    borderCol = vec4(0.0, 0.0, 1.0, 1.0);
                }
                else
                {
                    if (col == 6)
                    {
                        borderCol = vec4(1.0, 0.0, 1.0, 1.0);
                    }
                    else
                    {
                        borderCol = vec4(1.0, 0.0, 0.0, 1.0);
                    }
                }
            }
        }
    }
}

