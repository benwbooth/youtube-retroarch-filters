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
    highp float CRT_MULRES_X;
    highp float CRT_MULRES_Y;
    highp float PHOSPHOR;
    highp float InputGamma;
    highp float OutputGamma;
    highp float SHARPNESS;
    highp float COLOR_BOOST;
    highp float RED_BOOST;
    highp float GREEN_BOOST;
    highp float BLUE_BOOST;
    highp float SCANLINES_STRENGTH;
    highp float BEAM_MIN_WIDTH;
    highp float BEAM_MAX_WIDTH;
    highp float CRT_ANTI_RINGING;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
highp mat4 invX;

highp vec4 crt_hyllian_3d(highp vec2 texture_size, highp vec2 video_size, highp vec2 output_size, highp vec2 texCoord, highp sampler2D s_p)
{
    highp vec2 TexSize = vec2(params.SHARPNESS * texture_size.x, texture_size.y) / vec2(params.CRT_MULRES_X, params.CRT_MULRES_Y);
    highp vec2 dx = vec2(1.0 / TexSize.x, 0.0);
    highp vec2 dy = vec2(0.0, 1.0 / TexSize.y);
    highp vec2 pix_coord = (texCoord * TexSize) + vec2(-0.5, 0.5);
    highp vec2 tc = (floor(pix_coord) + vec2(0.5)) / TexSize;
    highp vec2 fp = fract(pix_coord);
    highp vec4 c00 = pow(texture(s_p, (tc - dx) - dy), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 c01 = pow(texture(s_p, tc - dy), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 c02 = pow(texture(s_p, (tc + dx) - dy), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 c03 = pow(texture(s_p, (tc + (dx * 2.0)) - dy), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 c10 = pow(texture(s_p, tc - dx), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 c11 = pow(texture(s_p, tc), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 c12 = pow(texture(s_p, tc + dx), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 c13 = pow(texture(s_p, tc + (dx * 2.0)), vec4(params.InputGamma, params.InputGamma, params.InputGamma, params.InputGamma));
    highp vec4 min_sample = min(min(c01, c11), min(c02, c12));
    highp vec4 max_sample = max(max(c01, c11), max(c02, c12));
    highp mat4 color_matrix0 = mat4(vec4(c00), vec4(c01), vec4(c02), vec4(c03));
    highp mat4 color_matrix1 = mat4(vec4(c10), vec4(c11), vec4(c12), vec4(c13));
    highp vec4 invX_Px = vec4((fp.x * fp.x) * fp.x, fp.x * fp.x, fp.x, 1.0) * invX;
    highp vec4 color0 = color_matrix0 * invX_Px;
    highp vec4 color1 = color_matrix1 * invX_Px;
    highp vec4 aux = color0;
    color0 = clamp(color0, min_sample, max_sample);
    color0 = mix(aux, color0, vec4(params.CRT_ANTI_RINGING));
    aux = color1;
    color1 = clamp(color1, min_sample, max_sample);
    color1 = mix(aux, color1, vec4(params.CRT_ANTI_RINGING));
    highp float pos0 = fp.y;
    highp float pos1 = 1.0 - fp.y;
    highp vec3 lum0 = mix(vec3(params.BEAM_MIN_WIDTH, params.BEAM_MIN_WIDTH, params.BEAM_MIN_WIDTH), vec3(params.BEAM_MAX_WIDTH, params.BEAM_MAX_WIDTH, params.BEAM_MAX_WIDTH), color0.xyz);
    highp vec3 lum1 = mix(vec3(params.BEAM_MIN_WIDTH, params.BEAM_MIN_WIDTH, params.BEAM_MIN_WIDTH), vec3(params.BEAM_MAX_WIDTH, params.BEAM_MAX_WIDTH, params.BEAM_MAX_WIDTH), color1.xyz);
    highp vec3 d0 = clamp(vec3(pos0) / (lum0 + vec3(1.0000000116860974230803549289703e-07)), vec3(0.0), vec3(1.0));
    highp vec3 d1 = clamp(vec3(pos1) / (lum1 + vec3(1.0000000116860974230803549289703e-07)), vec3(0.0), vec3(1.0));
    d0 = exp((d0 * ((-10.0) * params.SCANLINES_STRENGTH)) * d0);
    d1 = exp((d1 * ((-10.0) * params.SCANLINES_STRENGTH)) * d1);
    highp vec3 color = clamp((color0.xyz * d0) + (color1.xyz * d1), vec3(0.0), vec3(1.0));
    color *= (vec3(params.RED_BOOST, params.GREEN_BOOST, params.BLUE_BOOST) * params.COLOR_BOOST);
    highp float mod_factor = ((texCoord.x * output_size.x) * texture_size.x) / video_size.x;
    highp vec3 dotMaskWeights = mix(vec3(1.0, 0.699999988079071044921875, 1.0), vec3(0.699999988079071044921875, 1.0, 0.699999988079071044921875), vec3(floor(mod(mod_factor, 2.0))));
    color *= mix(vec3(1.0), dotMaskWeights, vec3(params.PHOSPHOR));
    color = pow(color, vec3(1.0 / params.OutputGamma, 1.0 / params.OutputGamma, 1.0 / params.OutputGamma));
    return vec4(color, 1.0);
}

void main()
{
    invX = mat4(vec4(-0.5, 1.0, -0.5, 0.0), vec4(1.5, -2.5, 0.0, 1.0), vec4(-1.5, 2.0, 0.5, 0.0), vec4(0.5, -0.5, 0.0, 0.0));
    highp vec2 param = params.SourceSize.xy;
    highp vec2 param_1 = params.SourceSize.xy;
    highp vec2 param_2 = params.OutputSize.xy;
    highp vec2 param_3 = vTexCoord;
    FragColor = crt_hyllian_3d(param, param_1, param_2, param_3, Source);
}

