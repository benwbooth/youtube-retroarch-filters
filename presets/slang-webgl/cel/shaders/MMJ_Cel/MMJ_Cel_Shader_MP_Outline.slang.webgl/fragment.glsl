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
    highp vec4 MMJ_BlurPass_VSize;
    highp float OutlineWeight;
};

uniform Push params;

uniform highp sampler2D MMJ_BlurPass_V;

in highp vec4 TEX3;
in highp vec4 TEX2;
in highp vec4 TEX1;
in highp vec4 TEX0;
in highp vec4 TEX4;
in highp vec4 TEX5;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

void main()
{
    highp vec3 c00 = texture(MMJ_BlurPass_V, TEX3.xy).xyz;
    highp vec3 c01 = texture(MMJ_BlurPass_V, TEX2.xy).xyz;
    highp vec3 c02 = texture(MMJ_BlurPass_V, TEX3.zy).xyz;
    highp vec3 c03 = texture(MMJ_BlurPass_V, TEX1.xy).xyz;
    highp vec3 c04 = texture(MMJ_BlurPass_V, TEX0.xy).xyz;
    highp vec3 c05 = texture(MMJ_BlurPass_V, TEX1.zw).xyz;
    highp vec3 c06 = texture(MMJ_BlurPass_V, TEX3.xw).xyz;
    highp vec3 c07 = texture(MMJ_BlurPass_V, TEX2.zw).xyz;
    highp vec3 c08 = texture(MMJ_BlurPass_V, TEX3.zw).xyz;
    highp vec3 c09 = texture(MMJ_BlurPass_V, TEX4.xy).xyz;
    highp vec3 c10 = texture(MMJ_BlurPass_V, TEX4.zw).xyz;
    highp vec3 c11 = texture(MMJ_BlurPass_V, TEX5.xy).xyz;
    highp vec3 c12 = texture(MMJ_BlurPass_V, TEX5.zw).xyz;
    highp vec3 cNew = ((((((((((((c00 + c01) + c02) + c03) + c04) + c05) + c06) + c07) + c08) + c09) + c10) + c11) + c12) / vec3(13.0);
    highp vec3 o = vec3(1.0);
    highp vec3 h = vec3(0.0500000007450580596923828125);
    highp vec3 hz = h;
    highp float k = 0.004999999888241291046142578125;
    highp float kz = 0.007000000216066837310791015625;
    highp float i = 0.0;
    highp vec3 cz = (cNew + h) / vec3(dot(o, cNew) + k);
    hz = cz - ((c00 + h) / vec3(dot(o, c00) + k));
    i = kz / (dot(hz, hz) + kz);
    hz = cz - ((c01 + h) / vec3(dot(o, c01) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c02 + h) / vec3(dot(o, c02) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c03 + h) / vec3(dot(o, c03) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c05 + h) / vec3(dot(o, c05) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c06 + h) / vec3(dot(o, c06) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c07 + h) / vec3(dot(o, c07) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c08 + h) / vec3(dot(o, c08) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c09 + h) / vec3(dot(o, c09) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c10 + h) / vec3(dot(o, c10) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c11 + h) / vec3(dot(o, c11) + k));
    i += (kz / (dot(hz, hz) + kz));
    hz = cz - ((c12 + h) / vec3(dot(o, c12) + k));
    i += (kz / (dot(hz, hz) + kz));
    i /= 12.0;
    i = pow(i, params.OutlineWeight);
    highp vec3 _421 = vec3(i);
    FragColor.x = _421.x;
    FragColor.y = _421.y;
    FragColor.z = _421.z;
}

