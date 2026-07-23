#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float SUPERXBR_ON;
};

uniform Push params;

uniform highp sampler2D XbrSource;
uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;

void main()
{
    if (params.SUPERXBR_ON < 0.5)
    {
        FragColor = texture(XbrSource, vTexCoord);
        return;
    }
    highp vec2 fp = fract(vTexCoord * params.SourceSize.xy);
    highp vec3 C0 = texture(Source, t1.xy).xyz;
    highp vec3 C1 = texture(Source, t1.zw).xyz;
    highp vec3 C2 = texture(Source, t2.xy).xyz;
    highp vec3 C3 = texture(Source, t2.zw).xyz;
    highp vec4 Py = vec4((fp.y * fp.y) * fp.y, fp.y * fp.y, fp.y, 1.0) * mat4(vec4(-1.0, 2.0, -1.0, 0.0), vec4(1.0, -2.0, 0.0, 1.0), vec4(-1.0, 1.0, 1.0, 0.0), vec4(1.0, -1.0, 0.0, 0.0));
    highp vec3 color = mat4x3(vec3(C0), vec3(C1), vec3(C2), vec3(C3)) * Py;
    FragColor = vec4(color, 1.0);
}

