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
    highp float GRID_INTENSITY;
    highp float GRID_WIDTH;
    highp float GRID_BIAS;
    highp float DARKEN_GRID;
    highp float DARKEN_COLOUR;
    highp float BACKGROUND_INTENSITY;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
};

uniform Push registers;

uniform highp sampler2D Source;
uniform highp sampler2D BACKGROUND;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 imgPixelCoord = vTexCoord * registers.SourceSize.xy;
    highp vec2 imgCenterCoord = floor(imgPixelCoord) + vec2(0.5);
    highp vec3 colour = texture(Source, registers.SourceSize.zw * imgCenterCoord).xyz;
    colour = pow(colour, vec3(3.2000000476837158203125 + registers.DARKEN_COLOUR));
    colour = mat3(vec3(0.819999992847442626953125, 0.125, 0.194999992847442626953125), vec3(0.23999999463558197021484375, 0.665000021457672119140625, 0.07500000298023223876953125), vec3(-0.0599999986588954925537109375, 0.20999999344348907470703125, 0.730000019073486328125)) * (colour * 0.939999997615814208984375);
    colour = clamp(pow(colour, vec3(0.4545454680919647216796875)), vec3(0.0), vec3(1.0));
    highp vec2 distFromCenter = abs(imgCenterCoord - imgPixelCoord);
    highp float xSquared = max(distFromCenter.x, distFromCenter.y);
    xSquared *= xSquared;
    highp float xQuarted = xSquared * xSquared;
    highp float lineWeight = 48.0 * (xQuarted - ((2.6666667461395263671875 * xQuarted) * xSquared));
    lineWeight = (lineWeight * (lineWeight + ((1.0 - lineWeight) * registers.GRID_WIDTH))) * registers.GRID_INTENSITY;
    highp float luma = ((0.2125999927520751953125 * colour.x) + (0.715200006961822509765625 * colour.y)) + (0.072200000286102294921875 * colour.z);
    lineWeight *= (luma + ((1.0 - luma) * (1.0 - registers.GRID_BIAS)));
    colour = mix(colour, vec3(1.0 - registers.DARKEN_GRID), vec3(lineWeight));
    highp vec2 bgPixelCoord = floor(vTexCoord * registers.OutputSize.xy) + vec2(0.5);
    highp vec3 bgTexture = texture(BACKGROUND, bgPixelCoord * 0.000244140625).xyz * colour;
    luma = ((0.2125999927520751953125 * colour.x) + (0.715200006961822509765625 * colour.y)) + (0.072200000286102294921875 * colour.z);
    colour = mix(colour, bgTexture, vec3(luma * registers.BACKGROUND_INTENSITY));
    FragColor = vec4(colour, 1.0);
}

