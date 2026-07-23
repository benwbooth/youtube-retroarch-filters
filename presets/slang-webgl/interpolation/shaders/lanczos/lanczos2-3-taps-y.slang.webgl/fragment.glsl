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

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 sinc(highp vec3 x)
{
    return sin(x * 3.1415927410125732421875) / (x * 3.1415927410125732421875);
}

highp vec3 lanczos2(inout highp vec3 x)
{
    x = max(abs(x), vec3(9.9999997473787516355514526367188e-06));
    highp vec3 param = x;
    highp vec3 param_1 = x * 0.5;
    return sinc(param) * sinc(param_1);
}

void main()
{
    highp float iTc = vTexCoord.y * params.SourceSize.y;
    highp float tc = floor(iTc - 0.5) + 0.5;
    highp float fp = iTc - tc;
    highp vec3 param = vec3(1.0 + fp, fp, 1.0 - fp);
    highp vec3 _79 = lanczos2(param);
    highp vec3 wgt = _79;
    wgt.y += wgt.z;
    highp vec3 Sample = vec3(tc - 1.0, tc + (wgt.z / wgt.y), tc + 2.0) * params.SourceSize.w;
    wgt.z = (1.0 - wgt.x) - wgt.y;
    highp vec3 C0 = texture(Source, vec2(vTexCoord.x, Sample.x)).xyz;
    highp vec3 C1 = texture(Source, vec2(vTexCoord.x, Sample.y)).xyz;
    highp vec3 C2 = texture(Source, vec2(vTexCoord.x, Sample.z)).xyz;
    highp vec3 color = mat3(vec3(C0), vec3(C1), vec3(C2)) * wgt;
    highp vec3 aux = color;
    highp vec3 min_sample = min(min(C0, C1), C2);
    highp vec3 max_sample = max(max(C0, C1), C2);
    color = clamp(color, min_sample, max_sample);
    color = mix(aux, color, step(vec3(0.0), (C0 - C1) * (C1 - C2)));
    FragColor = vec4(color, 1.0);
}

