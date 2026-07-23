#version 300 es

struct UBO
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
    uint Rotation;
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    float CN_VSCANLINES;
    float CN_BEAM_MIN_WIDTH;
    float CN_BEAM_MAX_WIDTH;
    float CN_SCAN_SIZE;
    float CN_BRIGHTBOOST;
    float CN_VIG_TOGGLE;
    float CN_VIG_BASE;
    float CN_VIG_EXP;
    float CN_InputGamma;
    float CN_OutputGamma;
    float geom_d;
    float geom_R;
    float geom_cornersize;
    float geom_cornersmooth;
    float geom_x_tilt;
    float geom_y_tilt;
    float geom_overscan_x;
    float geom_overscan_y;
    float geom_center_x;
    float geom_center_y;
    float geom_inner_center_x;
    float geom_inner_center_y;
    float geom_curvature;
    float geom_invert_aspect;
    float box_scale;
    float in_res_x;
    float in_res_y;
    float ub_rotate;
};

uniform Push params;

out vec2 sinangle;
out vec2 cosangle;
layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out vec3 stretch;
out float d2;
out float R_d_cx_cy;
out vec4 intl_profile;
float pix_sizex;
float scan_sizey;
vec2 aspect;
vec2 overscan;

float intersect(vec2 xy)
{
    float A = dot(xy, xy) + (params.geom_d * params.geom_d);
    float B = 2.0 * ((params.geom_R * (dot(xy, sinangle) - ((params.geom_d * cosangle.x) * cosangle.y))) - (params.geom_d * params.geom_d));
    float C = (params.geom_d * params.geom_d) + ((((2.0 * params.geom_R) * params.geom_d) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

vec2 bkwtrans(vec2 xy)
{
    vec2 param = xy;
    float c = intersect(param);
    vec2 point = ((vec2(c) * xy) - (vec2(-params.geom_R, -params.geom_R) * sinangle)) / vec2(params.geom_R, params.geom_R);
    vec2 poc = point / cosangle;
    vec2 tang = sinangle / cosangle;
    float A = dot(tang, tang) + 1.0;
    float B = (-2.0) * dot(poc, tang);
    float C = dot(poc, poc) - 1.0;
    float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    vec2 uv = (point - (sinangle * a)) / cosangle;
    float r = max(abs(params.geom_R * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / params.geom_R));
}

vec2 fwtrans(inout vec2 uv)
{
    float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / params.geom_R) / r);
    float x = 1.0 - cos(r / params.geom_R);
    float D = ((params.geom_d / params.geom_R) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * params.geom_d) / vec2(D);
}

vec3 maxscale()
{
    vec2 param = (sinangle * (-params.geom_R)) / vec2(1.0 + (((params.geom_R / params.geom_d) * cosangle.x) * cosangle.y));
    vec2 c = bkwtrans(param);
    vec2 a = vec2(0.5) * aspect;
    vec2 param_1 = vec2(-a.x, c.y);
    vec2 _390 = fwtrans(param_1);
    vec2 param_2 = vec2(c.x, -a.y);
    vec2 _399 = fwtrans(param_2);
    vec2 lo = vec2(_390.x, _399.y) / aspect;
    vec2 param_3 = vec2(a.x, c.y);
    vec2 _411 = fwtrans(param_3);
    vec2 param_4 = vec2(c.x, a.y);
    vec2 _419 = fwtrans(param_4);
    vec2 hi = vec2(_411.x, _419.y) / aspect;
    return vec3(((hi + lo) * aspect) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

vec4 get_interlace_profile()
{
    vec4 int_p = vec4(global.SourceSize.y, global.SourceSize.w, 0.5, 0.0);
    bool _88 = global.SourceSize.y > 288.5;
    bool _95;
    if (_88)
    {
        _95 = global.SourceSize.y < 576.5;
    }
    else
    {
        _95 = _88;
    }
    if (_95)
    {
        float field_offset = mod(float(global.FrameCount), 2.0);
        vec4 _106 = int_p;
        vec2 _108 = _106.xy * vec2(0.5, 2.0);
        int_p.x = _108.x;
        int_p.y = _108.y;
        vec4 _119 = int_p;
        vec2 _121 = _119.zw + (vec2(field_offset - 0.5, field_offset) * 0.5);
        int_p.z = _121.x;
        int_p.w = _121.y;
    }
    return int_p;
}

void main()
{
    pix_sizex = mix(1.11111104488372802734375, params.CN_SCAN_SIZE, params.CN_VSCANLINES);
    scan_sizey = mix(params.CN_SCAN_SIZE, 1.11111104488372802734375, params.CN_VSCANLINES);
    float _58;
    if (params.geom_invert_aspect > 0.5)
    {
        _58 = 1.0;
    }
    else
    {
        _58 = 0.75;
    }
    aspect = vec2(_58);
    overscan = vec2(1.0099999904632568359375);
    gl_Position = global.MVP * Position;
    vTexCoord = mix(TexCoord, vec2(1.0 - TexCoord.y, TexCoord.x), vec2(params.ub_rotate));
    vec2 corrected_size = vec2(params.in_res_x, params.in_res_y) * params.box_scale;
    vec2 scale = vec2(1920.0, 1080.0) / corrected_size;
    vec2 middle = vec2(params.geom_center_x, params.geom_center_y) + vec2(0.5);
    vec2 diff = vTexCoord - middle;
    vTexCoord = middle + (diff * scale);
    sinangle = sin(vec2(params.geom_x_tilt, params.geom_y_tilt));
    cosangle = cos(vec2(params.geom_x_tilt, params.geom_y_tilt));
    stretch = maxscale();
    d2 = params.geom_d * params.geom_d;
    R_d_cx_cy = ((params.geom_R * params.geom_d) * cosangle.x) * cosangle.y;
    intl_profile = get_interlace_profile();
}

