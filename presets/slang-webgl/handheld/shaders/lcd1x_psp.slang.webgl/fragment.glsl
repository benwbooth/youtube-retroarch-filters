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
    highp float BRIGHTEN_SCANLINES;
    highp float BRIGHTEN_LCD;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform Push registers;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 pixelCoord = vTexCoord * registers.OriginalSize.xy;
    highp vec2 angle = (((pixelCoord * 272.0) * registers.OriginalSize.w) - vec2(0.25)) * 6.283185482025146484375;
    highp float yfactor = (registers.BRIGHTEN_SCANLINES + sin(angle.y)) / (registers.BRIGHTEN_SCANLINES + 1.0);
    highp float xfactor = (registers.BRIGHTEN_LCD + sin(angle.x)) / (registers.BRIGHTEN_LCD + 1.0);
    highp vec3 colour = texture(Source, vTexCoord).xyz;
    colour = pow(colour, vec3(2.21000003814697265625));
    colour = mat3(vec3(0.980000019073486328125, 0.039999999105930328369140625, 0.00999999977648258209228515625), vec3(0.20000000298023223876953125, 0.795000016689300537109375, 0.00999999977648258209228515625), vec3(-0.180000007152557373046875, 0.16500000655651092529296875, 0.980000019073486328125)) * colour;
    colour = clamp(pow(colour, vec3(0.4545454680919647216796875)), vec3(0.0), vec3(1.0));
    colour *= (yfactor * xfactor);
    FragColor = vec4(colour, 1.0);
}

