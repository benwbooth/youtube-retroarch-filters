#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 pix_no;
layout(location = 0) out highp vec4 FragColor;
highp mat3 mix_mat;

highp vec3 rgb2yiq(highp vec3 col)
{
    return col * mat3(vec3(0.29890000820159912109375, 0.58700001239776611328125, 0.114000000059604644775390625), vec3(0.595899999141693115234375, -0.2743999958038330078125, -0.3215999901294708251953125), vec3(0.21150000393390655517578125, -0.52289998531341552734375, 0.311399996280670166015625));
}

void main()
{
    mix_mat = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, 2.0, 0.0), vec3(0.0, 0.0, 2.0));
    highp vec3 col = texture(Source, vTexCoord).xyz;
    highp vec3 param = col;
    highp vec3 yiq = rgb2yiq(param);
    highp float chroma_phase = 2.0944998264312744140625 * (mod(pix_no.y, 3.0) + float(global.FrameCount));
    highp float mod_phase = chroma_phase + (pix_no.x * 1.0471975803375244140625);
    highp float i_mod = cos(mod_phase);
    highp float q_mod = sin(mod_phase);
    highp vec3 _97 = yiq;
    highp vec2 _99 = _97.yz * vec2(i_mod, q_mod);
    yiq.y = _99.x;
    yiq.z = _99.y;
    yiq *= mix_mat;
    highp vec3 _111 = yiq;
    highp vec2 _113 = _111.yz * vec2(i_mod, q_mod);
    yiq.y = _113.x;
    yiq.z = _113.y;
    FragColor = vec4(yiq, 1.0);
}

