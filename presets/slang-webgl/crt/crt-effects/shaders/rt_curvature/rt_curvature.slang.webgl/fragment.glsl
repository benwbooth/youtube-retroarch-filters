#version 300 es
precision highp float;
precision highp int;

struct ResType
{
    highp float _m0;
    highp float _m1;
};

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint Rotation;
    highp float RT_CURV_ASPECT_H;
    highp float RT_CURV_ASPECT_V;
    highp float RT_CURV_SHAPE;
    highp float RT_CURV_CURVATURE;
    highp float RT_CURV_ZOOM;
    highp float RT_CURV_TILT_ANGLE_H;
    highp float RT_CURV_TILT_ANGLE_V;
    highp float RT_CURV_F;
    highp float RT_CURV_ROUNDED_CORNER;
    highp float RT_CURV_LOD_BIAS;
    highp float RT_CURV_APPEND;
};

uniform Push param;

uniform highp sampler2D Source;

in highp vec2 input_aspect;
in highp vec3 prim_ray_o;
in highp vec3 prim_ray_d;
in highp vec3 plane_n;
in highp vec3 plane_u;
in highp vec3 plane_v;
layout(location = 0) out highp vec4 FragColor;

highp vec2 trace_ray(highp vec2 input_aspect_1, highp vec3 prim_ray_o_1, highp vec3 prim_ray_d_1, highp vec3 plane_n_1, highp vec3 plane_u_1, highp vec3 plane_v_1, highp float curv, highp float shape)
{
    highp vec3 sec_ray_o = prim_ray_o_1;
    highp vec3 sec_ray_d = prim_ray_d_1;
    if (curv > 0.001000000047497451305389404296875)
    {
        highp vec3 alpha = prim_ray_d_1 - (plane_v_1 * (shape * dot(prim_ray_d_1, plane_v_1)));
        highp vec3 beta = prim_ray_o_1 - (plane_v_1 * (shape * dot(prim_ray_o_1, plane_v_1)));
        highp float half_b = dot(alpha, beta);
        highp float c = dot(beta, beta) - (1.0 / (curv * curv));
        highp float discriminant = (half_b * half_b) - (dot(alpha, alpha) * c);
        if (discriminant < 0.0)
        {
            return vec2(-1.0);
        }
        sec_ray_o = prim_ray_o_1 + (prim_ray_d_1 * (c / (sqrt(discriminant) - half_b)));
        sec_ray_d = sec_ray_o - (plane_v_1 * (shape * dot(sec_ray_o, plane_v_1)));
    }
    highp vec3 op = (sec_ray_o + (sec_ray_d * (dot(plane_n_1 - sec_ray_o, plane_n_1) / dot(plane_n_1, sec_ray_d)))) - plane_n_1;
    return vec2(dot(op, plane_u_1 / vec3(input_aspect_1.x)), dot(op, plane_v_1 / vec3(input_aspect_1.y))) + vec2(0.5);
}

void main()
{
    highp vec2 param_1 = input_aspect;
    highp vec3 param_2 = prim_ray_o;
    highp vec3 param_3 = prim_ray_d;
    highp vec3 param_4 = plane_n;
    highp vec3 param_5 = plane_u;
    highp vec3 param_6 = plane_v;
    highp float param_7 = param.RT_CURV_CURVATURE;
    highp float param_8 = param.RT_CURV_SHAPE;
    highp vec2 uv = trace_ray(param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8);
    highp vec2 q = (input_aspect * (abs(uv - vec2(0.5)) - vec2(0.5))) + vec2(param.RT_CURV_ROUNDED_CORNER);
    highp float rounded_rect_dist = (min(max(q.x, q.y), 0.0) + length(max(q, vec2(0.0)))) - param.RT_CURV_ROUNDED_CORNER;
    highp float corner_darkening = smoothstep(-max(param.OutputSize.z, param.OutputSize.w), 0.0, -rounded_rect_dist);
    highp vec2 d_uv_dx = dFdx(uv) * param.SourceSize.xy;
    highp vec2 d_uv_dy = dFdy(uv) * param.SourceSize.xy;
    if (param.RT_CURV_APPEND < 0.5)
    {
        highp vec2 box_size = clamp(abs(d_uv_dx) + abs(d_uv_dy), vec2(9.9999999747524270787835121154785e-07), vec2(1.0));
        highp vec2 tx = (uv * param.SourceSize.xy) - (box_size * 0.5);
        highp vec2 tx_offset = smoothstep(vec2(1.0) - box_size, vec2(1.0), fract(tx));
        uv = ((floor(tx) + vec2(0.5)) + tx_offset) * param.SourceSize.zw;
    }
    highp float lambda_base = max(0.0, 0.5 * log2(max(dot(d_uv_dx, d_uv_dx), dot(d_uv_dy, d_uv_dy)))) + param.RT_CURV_LOD_BIAS;
    ResType _299;
    _299._m0 = modf(lambda_base, _299._m1);
    highp float lambda_i = _299._m1;
    highp float lambda_f = _299._m0;
    FragColor = vec4(mix(textureLod(Source, uv, lambda_i).xyz, textureLod(Source, uv, lambda_i + 1.0).xyz, vec3(lambda_f)), 1.0);
    highp vec4 _327 = FragColor;
    highp vec3 _329 = _327.xyz * corner_darkening;
    FragColor.x = _329.x;
    FragColor.y = _329.y;
    FragColor.z = _329.z;
}

