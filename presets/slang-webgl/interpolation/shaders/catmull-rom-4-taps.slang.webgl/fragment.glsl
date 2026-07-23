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
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 src_subpixel = (vTexCoord * params.SourceSize.xy) + vec2(0.5);
    highp vec2 src_pixel = floor(src_subpixel);
    src_subpixel -= src_pixel;
    highp vec4 f = vec4(src_subpixel, vec2(1.0) - src_subpixel);
    highp vec4 Offset = (((((((f * (-0.939999997615814208984375)) + vec4(1.67999994754791259765625)) * f) - vec4(1.2599999904632568359375)) * f) + vec4(0.5299999713897705078125)) * f) + vec4(0.5);
    highp vec4 texpos = (src_pixel.xyxy + vec4(-Offset.xy, Offset.zw)) / params.SourceSize.xyxy;
    highp vec4 w = (((((f * 2.0) - vec4(3.5)) * f) + vec4(0.5)) * f) + vec4(1.0);
    highp vec3 color = texture(Source, texpos.xy).xyz * (w.x * w.y);
    color -= (texture(Source, texpos.zy).xyz * (w.z * w.y));
    color += (texture(Source, texpos.zw).xyz * (w.z * w.w));
    color -= (texture(Source, texpos.xw).xyz * (w.x * w.w));
    highp float z = mod(src_pixel.x + src_pixel.y, 2.0);
    if (z > 0.5)
    {
        color = -color;
    }
    FragColor = vec4(clamp(color, vec3(0.0), vec3(1.0)), 1.0);
}

