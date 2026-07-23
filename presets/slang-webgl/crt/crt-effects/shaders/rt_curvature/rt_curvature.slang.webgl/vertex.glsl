#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 OriginalSize;
    vec4 SourceSize;
    vec4 OutputSize;
    uint Rotation;
    float RT_CURV_ASPECT_H;
    float RT_CURV_ASPECT_V;
    float RT_CURV_SHAPE;
    float RT_CURV_CURVATURE;
    float RT_CURV_ZOOM;
    float RT_CURV_TILT_ANGLE_H;
    float RT_CURV_TILT_ANGLE_V;
    float RT_CURV_F;
    float RT_CURV_ROUNDED_CORNER;
    float RT_CURV_LOD_BIAS;
    float RT_CURV_APPEND;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec3 plane_n;
out vec3 plane_u;
out vec3 plane_v;
out vec2 input_aspect;
layout(location = 1) in vec2 TexCoord;
out vec3 prim_ray_o;
out vec3 prim_ray_d;

vec2 get_rotated_vector(vec2 x, uint rotation)
{
    switch (rotation)
    {
        case 1u:
        {
            return vec2(-x.y, x.x);
        }
        case 2u:
        {
            return -x;
        }
        case 3u:
        {
            return vec2(x.y, -x.x);
        }
        default:
        {
            return x;
        }
    }
}

vec2 get_rotated_size(vec2 x, uint rotation)
{
    switch (rotation)
    {
        case 1u:
        case 3u:
        {
            return x.yx;
        }
        default:
        {
            return x;
        }
    }
}

vec2 line_intersection(vec3 l1, vec3 l2)
{
    float inv_det = 1.0 / ((l1.x * l2.y) - (l2.x * l1.y));
    return vec2(((l2.y * l1.z) - (l1.y * l2.z)) * inv_det, ((l1.x * l2.z) - (l2.x * l1.z)) * inv_det);
}

void generate_ray(vec2 tex_coord, vec2 input_aspect_1, vec2 output_aspect, vec3 plane_o, vec3 plane_u_1, vec3 plane_v_1, float curv, float f, float shape, float zoom, inout vec3 prim_ray_o_1, inout vec3 prim_ray_d_1)
{
    vec3 half_spaces[4] = vec3[](vec3(f, 0.5 * output_aspect.x, 10000000.0), vec3(-f, 0.5 * output_aspect.x, 10000000.0), vec3(f, 0.5 * output_aspect.y, 10000000.0), vec3(-f, 0.5 * output_aspect.y, 10000000.0));
    vec3 p_min = vec3(10000000.0);
    vec3 p_max = vec3(-10000000.0);
    for (int i = -1; i < 2; i++)
    {
        for (int j = -1; j < 2; j++)
        {
            vec2 uv = vec2(float(i) * 0.5, float(j) * 0.5) * input_aspect_1;
            vec3 p = (plane_o + (plane_u_1 * uv.x)) + (plane_v_1 * uv.y);
            if (curv > 0.001000000047497451305389404296875)
            {
                vec3 p_on_ax = plane_v_1 * (shape * dot(p, plane_v_1));
                p = p_on_ax + (normalize(p - p_on_ax) / vec3(curv));
            }
            half_spaces[0].z = min(half_spaces[0].z, dot(half_spaces[0].xy, p.xz));
            half_spaces[1].z = min(half_spaces[1].z, dot(half_spaces[1].xy, p.xz));
            half_spaces[2].z = min(half_spaces[2].z, dot(half_spaces[2].xy, p.yz));
            half_spaces[3].z = min(half_spaces[3].z, dot(half_spaces[3].xy, p.yz));
            p_min = min(p_min, p);
            p_max = max(p_max, p);
        }
    }
    if (f < 10.0)
    {
        vec3 param_1 = half_spaces[0];
        vec3 param_2 = half_spaces[1];
        vec2 i_xz = line_intersection(param_1, param_2);
        vec3 param_3 = half_spaces[2];
        vec3 param_4 = half_spaces[3];
        vec2 i_yz = line_intersection(param_3, param_4);
        float ideal_cam_z = min(i_xz.y, i_yz.y);
        prim_ray_o_1 = vec3(i_xz.x, i_yz.x, p_min.z + ((ideal_cam_z - p_min.z) / zoom));
        prim_ray_d_1 = vec3((tex_coord - vec2(0.5)) * output_aspect, f);
    }
    else
    {
        vec3 p_extent = p_max - p_min;
        vec2 p_center = (p_min.xy + p_max.xy) * 0.5;
        prim_ray_o_1 = vec3(p_center + ((((tex_coord - vec2(0.5)) * output_aspect) * max(p_extent.x / output_aspect.x, p_extent.y / output_aspect.y)) / vec2(zoom)), p_min.z - 1.0);
        prim_ray_d_1 = vec3(0.0, 0.0, 1.0);
    }
}

void main()
{
    gl_Position = global.MVP * Position;
    float _398;
    if (param.RT_CURV_CURVATURE > 0.001000000047497451305389404296875)
    {
        _398 = 1.0 / param.RT_CURV_CURVATURE;
    }
    else
    {
        _398 = 1.0;
    }
    float r = _398;
    vec2 param_1 = vec2(param.RT_CURV_TILT_ANGLE_H, param.RT_CURV_TILT_ANGLE_V);
    uint param_2 = param.Rotation;
    vec2 tilt = get_rotated_vector(param_1, param_2) * float(1 - (2 * (int(param.Rotation) % 2)));
    vec2 sin_tilt = sin(tilt);
    vec2 cos_tilt = cos(tilt);
    plane_n = vec3((r * sin_tilt.x) * cos_tilt.y, (-r) * sin_tilt.y, ((-r) * cos_tilt.x) * cos_tilt.y);
    plane_u = vec3(cos_tilt.x, 0.0, sin_tilt.x);
    plane_v = vec3(sin_tilt.x * sin_tilt.y, cos_tilt.y, (-cos_tilt.x) * sin_tilt.y);
    bool _483 = param.RT_CURV_ASPECT_H > 0.0;
    bool _490;
    if (_483)
    {
        _490 = param.RT_CURV_ASPECT_V > 0.0;
    }
    else
    {
        _490 = _483;
    }
    vec2 _491;
    if (_490)
    {
        vec2 param_3 = vec2(param.RT_CURV_ASPECT_H, param.RT_CURV_ASPECT_V) / vec2(max(param.RT_CURV_ASPECT_H, param.RT_CURV_ASPECT_V));
        uint param_4 = param.Rotation;
        _491 = get_rotated_size(param_3, param_4);
    }
    else
    {
        _491 = param.OriginalSize.xy / vec2(max(param.OriginalSize.x, param.OriginalSize.y));
    }
    input_aspect = _491;
    vec2 output_aspect = param.OutputSize.xy / vec2(max(param.OutputSize.x, param.OutputSize.y));
    vec2 param_5 = TexCoord;
    vec2 param_6 = input_aspect;
    vec2 param_7 = output_aspect;
    vec3 param_8 = plane_n;
    vec3 param_9 = plane_u;
    vec3 param_10 = plane_v;
    float param_11 = param.RT_CURV_CURVATURE;
    float param_12 = param.RT_CURV_F;
    float param_13 = param.RT_CURV_SHAPE;
    float param_14 = param.RT_CURV_ZOOM;
    vec3 param_15 = prim_ray_o;
    vec3 param_16 = prim_ray_d;
    generate_ray(param_5, param_6, param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15, param_16);
    prim_ray_o = param_15;
    prim_ray_d = param_16;
}

