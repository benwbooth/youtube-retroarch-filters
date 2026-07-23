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
    highp vec4 OutputSize;
    uint FrameCount;
    highp float SHARPNESS_IMAGE;
    highp float SHARPNESS_EDGES;
    highp float GLOW_WIDTH;
    highp float GLOW_HEIGHT;
    highp float GLOW_HALATION;
    highp float GLOW_DIFFUSION;
    highp float MASK_COLORS;
    highp float MASK_STRENGTH;
    highp float MASK_SIZE;
    highp float SCANLINE_SIZE_MIN;
    highp float SCANLINE_SIZE_MAX;
    highp float SCANLINE_SHAPE;
    highp float SCANLINE_OFFSET;
    highp float GAMMA_INPUT;
    highp float GAMMA_OUTPUT;
    highp float BRIGHTNESS;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp mat3 get_color_matrix(highp sampler2D tex, highp vec2 co, highp vec2 dx)
{
    return mat3(vec3(pow(texture(tex, co - dx).xyz, vec3(params.GAMMA_INPUT))), vec3(pow(texture(tex, co).xyz, vec3(params.GAMMA_INPUT))), vec3(pow(texture(tex, co + dx).xyz, vec3(params.GAMMA_INPUT))));
}

highp vec3 blur(highp mat3 m, highp float dist, highp float rad)
{
    highp vec3 x = vec3(dist - 1.0, dist, dist + 1.0) / vec3(rad);
    highp vec3 w = exp2((x * x) * (-1.0));
    return (((m[0] * w.x) + (m[1] * w.y)) + (m[2] * w.z)) / vec3((w.x + w.y) + w.z);
}

highp vec3 filter_gaussian(highp sampler2D tex, highp vec2 co, highp vec2 tex_size)
{
    highp vec2 dx = vec2(1.0 / tex_size.x, 0.0);
    highp vec2 dy = vec2(0.0, 1.0 / tex_size.y);
    highp vec2 pix_co = co * tex_size;
    highp vec2 tex_co = (floor(pix_co) + vec2(0.5)) / tex_size;
    highp vec2 dist = (fract(pix_co) - vec2(0.5)) * (-1.0);
    highp vec2 param = tex_co - dy;
    highp vec2 param_1 = dx;
    highp mat3 line0 = get_color_matrix(tex, param, param_1);
    highp vec2 param_2 = tex_co;
    highp vec2 param_3 = dx;
    highp mat3 line1 = get_color_matrix(tex, param_2, param_3);
    highp vec2 param_4 = tex_co + dy;
    highp vec2 param_5 = dx;
    highp mat3 line2 = get_color_matrix(tex, param_4, param_5);
    highp mat3 param_6 = line0;
    highp float param_7 = dist.x;
    highp float param_8 = params.GLOW_WIDTH;
    highp mat3 param_9 = line1;
    highp float param_10 = dist.x;
    highp float param_11 = params.GLOW_WIDTH;
    highp mat3 param_12 = line2;
    highp float param_13 = dist.x;
    highp float param_14 = params.GLOW_WIDTH;
    highp mat3 column = mat3(vec3(blur(param_6, param_7, param_8)), vec3(blur(param_9, param_10, param_11)), vec3(blur(param_12, param_13, param_14)));
    highp mat3 param_15 = column;
    highp float param_16 = dist.y;
    highp float param_17 = params.GLOW_HEIGHT;
    return blur(param_15, param_16, param_17);
}

highp vec3 filter_lanczos(highp sampler2D tex, highp vec2 co, inout highp vec2 tex_size, highp float sharp)
{
    tex_size.x *= sharp;
    highp vec2 dx = vec2(1.0 / tex_size.x, 0.0);
    highp vec2 pix_co = (co * tex_size) - vec2(0.5, 0.0);
    highp vec2 tex_co = (floor(pix_co) + vec2(0.5, 0.001000000047497451305389404296875)) / tex_size;
    highp vec2 dist = fract(pix_co);
    highp vec4 coef = vec4(dist.x + 1.0, dist.x, dist.x - 1.0, dist.x - 2.0) * 3.1415927410125732421875;
    coef = max(abs(coef), vec4(9.9999997473787516355514526367188e-06));
    coef = ((sin(coef) * 2.0) * sin(coef / vec4(2.0))) / (coef * coef);
    coef /= vec4(dot(coef, vec4(1.0)));
    highp vec4 col1 = vec4(pow(texture(tex, tex_co).xyz, vec3(params.GAMMA_INPUT)), 1.0);
    highp vec4 col2 = vec4(pow(texture(tex, tex_co + dx).xyz, vec3(params.GAMMA_INPUT)), 1.0);
    return (mat4(vec4(col1), vec4(col1), vec4(col2), vec4(col2)) * coef).xyz;
}

highp vec3 get_scanline_weight(highp float x, highp vec3 col)
{
    highp vec3 beam = mix(vec3(params.SCANLINE_SIZE_MIN), vec3(params.SCANLINE_SIZE_MAX), pow(col, vec3(1.0 / params.SCANLINE_SHAPE)));
    highp vec3 x_mul = vec3(2.0) / beam;
    highp vec3 x_offset = x_mul * 0.5;
    return smoothstep(vec3(0.0), vec3(1.0), vec3(1.0) - abs((x_mul * x) - x_offset)) * x_offset;
}

highp vec3 get_mask_weight(highp float x)
{
    highp float i = mod(floor(((x * params.OutputSize.x) * params.SourceSize.x) / (params.SourceSize.x * params.MASK_SIZE)), params.MASK_COLORS);
    if (i == 0.0)
    {
        return mix(vec3(1.0, 0.0, 1.0), vec3(1.0, 0.0, 0.0), vec3(params.MASK_COLORS - 2.0));
    }
    else
    {
        if (i == 1.0)
        {
            return vec3(0.0, 1.0, 0.0);
        }
        else
        {
            return vec3(0.0, 0.0, 1.0);
        }
    }
}

void main()
{
    highp float scale = floor(params.OutputSize.y * params.SourceSize.w);
    highp float offset = (1.0 / scale) * 0.5;
    if (mod(scale, 2.0) != 0.0)
    {
        offset = 0.0;
    }
    highp vec2 co = ((vTexCoord * params.SourceSize.xy) - vec2(0.0, offset * params.SCANLINE_OFFSET)) * params.SourceSize.zw;
    highp vec2 param = co;
    highp vec2 param_1 = params.SourceSize.xy;
    highp vec3 col_glow = filter_gaussian(Source, param, param_1);
    highp vec2 param_2 = co;
    highp vec2 param_3 = params.SourceSize.xy;
    highp float param_4 = params.SHARPNESS_IMAGE;
    highp vec3 _524 = filter_lanczos(Source, param_2, param_3, param_4);
    highp vec3 col_soft = _524;
    highp vec2 param_5 = co;
    highp vec2 param_6 = params.SourceSize.xy;
    highp float param_7 = params.SHARPNESS_EDGES;
    highp vec3 _536 = filter_lanczos(Source, param_5, param_6, param_7);
    highp vec3 col_sharp = _536;
    highp vec3 col = sqrt(col_sharp * col_soft);
    highp float param_8 = fract(co.y * params.SourceSize.y);
    highp vec3 param_9 = col_soft;
    col *= get_scanline_weight(param_8, param_9);
    col_glow = clamp(col_glow - col, vec3(0.0), vec3(1.0));
    col += ((col_glow * col_glow) * params.GLOW_HALATION);
    highp float param_10 = vTexCoord.x;
    col = mix(col, (col * get_mask_weight(param_10)) * params.MASK_COLORS, vec3(params.MASK_STRENGTH));
    col += (col_glow * params.GLOW_DIFFUSION);
    col = pow(col * params.BRIGHTNESS, vec3(1.0 / params.GAMMA_OUTPUT));
    FragColor = vec4(col, 1.0);
}

