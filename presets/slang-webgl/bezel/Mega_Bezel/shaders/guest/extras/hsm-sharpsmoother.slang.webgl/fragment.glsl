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
    highp float max_w;
    highp float min_w;
    highp float smoot;
    highp float lumad;
    highp float mtric;
    highp float SHARPSMOOTHER_ON;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t4;
in highp vec4 t3;
highp vec3 dt;

highp float wt(highp vec3 A, highp vec3 B)
{
    return clamp(params.smoot - ((((6.0 + params.lumad) / pow(3.0, params.mtric)) * pow(dot(pow(abs(A - B), vec3(1.0 / params.mtric)), dt), params.mtric)) / (dot(A + B, dt) + params.lumad)), params.min_w, params.max_w);
}

void main()
{
    dt = vec3(1.0);
    if (params.SHARPSMOOTHER_ON < 0.5)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    highp vec3 c00 = texture(Source, t1.xy).xyz;
    highp vec3 c10 = texture(Source, t1.zw).xyz;
    highp vec3 c20 = texture(Source, t2.xy).xyz;
    highp vec3 c01 = texture(Source, t4.zw).xyz;
    highp vec3 c11 = texture(Source, vTexCoord).xyz;
    highp vec3 c21 = texture(Source, t2.zw).xyz;
    highp vec3 c02 = texture(Source, t4.xy).xyz;
    highp vec3 c12 = texture(Source, t3.zw).xyz;
    highp vec3 c22 = texture(Source, t3.xy).xyz;
    highp vec3 param = c11;
    highp vec3 param_1 = c10;
    highp float w10 = wt(param, param_1);
    highp vec3 param_2 = c11;
    highp vec3 param_3 = c21;
    highp float w21 = wt(param_2, param_3);
    highp vec3 param_4 = c11;
    highp vec3 param_5 = c12;
    highp float w12 = wt(param_4, param_5);
    highp vec3 param_6 = c11;
    highp vec3 param_7 = c01;
    highp float w01 = wt(param_6, param_7);
    highp vec3 param_8 = c11;
    highp vec3 param_9 = c00;
    highp float w00 = wt(param_8, param_9) * 0.75;
    highp vec3 param_10 = c11;
    highp vec3 param_11 = c22;
    highp float w22 = wt(param_10, param_11) * 0.75;
    highp vec3 param_12 = c11;
    highp vec3 param_13 = c20;
    highp float w20 = wt(param_12, param_13) * 0.75;
    highp vec3 param_14 = c11;
    highp vec3 param_15 = c02;
    highp float w02 = wt(param_14, param_15) * 0.75;
    FragColor = vec4(((((((((c10 * w10) + (c21 * w21)) + (c12 * w12)) + (c01 * w01)) + (c00 * w00)) + (c22 * w22)) + (c20 * w20)) + (c02 * w02)) + (c11 * ((((((((1.0 - w10) - w21) - w12) - w01) - w00) - w22) - w20) - w02)), 1.0);
}

