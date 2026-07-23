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

highp vec4 frag_op(highp sampler2D Source_1, highp vec2 coord, highp float px, highp float py)
{
    highp vec3 c[13] = vec3[](clamp(texture(Source_1, coord + vec2(0.0 * px, 0.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2((-1.0) * px, (-1.0) * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(0.0 * px, (-1.0) * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(1.0 * px, (-1.0) * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2((-1.0) * px, 0.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(1.0 * px, 0.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2((-1.0) * px, 1.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(0.0 * px, 1.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(1.0 * px, 1.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(0.0 * px, (-2.0) * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2((-2.0) * px, 0.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(2.0 * px, 0.0 * py)).xyz, vec3(0.0), vec3(1.0)), clamp(texture(Source_1, coord + vec2(0.0 * px, 2.0 * py)).xyz, vec3(0.0), vec3(1.0)));
    highp vec3 blur = ((((((c[2] + c[4]) + c[5]) + c[7]) * 2.0) + (((c[1] + c[3]) + c[6]) + c[8])) + (c[0] * 4.0)) / vec3(16.0);
    highp float blur_Y = ((blur.x / 3.0) + (blur.y / 3.0)) + (blur.z / 3.0);
    highp float c_comp = clamp(0.2666666805744171142578125 + (0.89999997615814208984375 * exp2((-7.400000095367431640625) * blur_Y)), 0.0, 1.0);
    highp float _362 = length((((abs(blur - c[0]) * 1.37999999523162841796875) + ((((abs(blur - c[2]) + abs(blur - c[4])) + abs(blur - c[5])) + abs(blur - c[7])) * 1.14999997615814208984375)) + ((((abs(blur - c[1]) + abs(blur - c[3])) + abs(blur - c[6])) + abs(blur - c[8])) * 0.920000016689300537109375)) + ((((abs(blur - c[9]) + abs(blur - c[10])) + abs(blur - c[11])) + abs(blur - c[12])) * 0.23000000417232513427734375));
    highp float edge = _362;
    return vec4(texture(Source_1, coord).xyz, (edge * c_comp) + 1.0);
}

void main()
{
    highp vec2 tex = vTexCoord;
    highp float px = 1.0 / params.SourceSize.x;
    highp float py = 1.0 / params.SourceSize.y;
    highp vec2 param = tex;
    highp float param_1 = px;
    highp float param_2 = py;
    FragColor = frag_op(Source, param, param_1, param_2);
}

