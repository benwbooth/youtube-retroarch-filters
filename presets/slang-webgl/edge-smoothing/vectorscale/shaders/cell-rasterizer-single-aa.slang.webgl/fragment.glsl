#version 300 es
precision highp float;
precision highp int;

struct PackedCp
{
    highp vec2 pp;
    highp vec2 cp;
    highp vec2 np;
    highp float t_branch;
    int prev_ci;
    int next_ci;
    bool is_line;
    bool valid;
};

struct Hit
{
    highp float d2;
    highp float t;
    int cp_idx;
    int prev_ci;
    int next_ci;
    highp vec2 cp_pos;
    highp vec2 prev_pos;
    highp vec2 next_pos;
    highp float t_branch;
    bool is_line;
};

struct ResolveResult
{
    highp vec3 solid_color;
    highp vec3 pos_side;
    highp vec3 neg_side;
    highp vec2 opt_normal;
    highp float d;
    bool resolved;
};

const ivec2 _1502[4] = ivec2[](ivec2(0), ivec2(1, 0), ivec2(0, 1), ivec2(1));

struct UBO
{
    highp mat4 MVP;
    highp vec4 CellGraphSize;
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

uniform highp sampler2D PackedPositions;
uniform highp sampler2D CellGraph;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

int IMG_W()
{
    return int(params.OriginalSize.x);
}

int IMG_H()
{
    return int(params.OriginalSize.y);
}

highp vec3 read_pixel(inout int px, inout int py)
{
    px = clamp(px, 0, IMG_W() - 1);
    py = clamp(py, 0, IMG_H() - 1);
    highp vec4 c = texelFetch(Original, ivec2(px, py), 0);
    return c.xyz;
}

int CORNERS_W()
{
    return IMG_W() + 1;
}

int CORNERS_H()
{
    return IMG_H() + 1;
}

int NUM_CPS()
{
    return (CORNERS_W() * CORNERS_H()) * 2;
}

void decode_cp(int cp_idx, out int cx, out int cy_slot)
{
    int cp_half = cp_idx / 2;
    int cp_slot = cp_idx & 1;
    int cx_ = cp_half % CORNERS_W();
    int cy_ = cp_half / CORNERS_W();
    cx = cx_;
    cy_slot = (cy_ * 2) + cp_slot;
}

uint read_flags(int cp_idx)
{
    bool _399 = cp_idx < 0;
    bool _406;
    if (!_399)
    {
        _406 = cp_idx >= NUM_CPS();
    }
    else
    {
        _406 = _399;
    }
    if (_406)
    {
        return 0u;
    }
    int param = cp_idx;
    int param_1;
    int param_2;
    decode_cp(param, param_1, param_2);
    int cx = param_1;
    int cy_slot = param_2;
    int base_row = cy_slot * 3;
    highp vec4 val = texelFetch(CellGraph, ivec2(cx, base_row), 0);
    return uint(val.z + 0.5);
}

PackedCp read_packed_cp(int cp_idx)
{
    PackedCp r;
    r.valid = false;
    r.is_line = false;
    r.t_branch = 0.5;
    r.prev_ci = -1;
    r.next_ci = -1;
    r.pp = vec2(0.0);
    r.cp = vec2(0.0);
    r.np = vec2(0.0);
    bool _207 = cp_idx < 0;
    bool _214;
    if (!_207)
    {
        _214 = cp_idx >= NUM_CPS();
    }
    else
    {
        _214 = _207;
    }
    if (_214)
    {
        return r;
    }
    int param = cp_idx;
    int param_1;
    int param_2;
    decode_cp(param, param_1, param_2);
    int cx = param_1;
    int cy_slot = param_2;
    highp vec4 t1 = texelFetch(PackedPositions, ivec2((cx * 3) + 1, cy_slot), 0);
    if (t1.w < 0.5)
    {
        return r;
    }
    highp vec4 t0 = texelFetch(PackedPositions, ivec2(cx * 3, cy_slot), 0);
    highp vec4 t2 = texelFetch(PackedPositions, ivec2((cx * 3) + 2, cy_slot), 0);
    r.pp = t0.xy;
    r.cp = t1.xy;
    r.np = t2.xy;
    r.t_branch = t1.z;
    r.is_line = t1.w > 1.5;
    int _288;
    if (t0.z < (-0.5))
    {
        _288 = -1;
    }
    else
    {
        _288 = int(t0.z + 0.5);
    }
    r.prev_ci = _288;
    int _301;
    if (t2.z < (-0.5))
    {
        _301 = -1;
    }
    else
    {
        _301 = int(t2.z + 0.5);
    }
    r.next_ci = _301;
    r.valid = true;
    return r;
}

highp vec2 closest_on_segment(highp vec2 a0, highp vec2 a1, highp vec2 pt)
{
    highp vec2 v = a1 - a0;
    highp float vv = dot(v, v);
    highp float _614;
    if (vv > 0.0)
    {
        _614 = clamp(dot(pt - a0, v) / vv, 0.0, 1.0);
    }
    else
    {
        _614 = 0.0;
    }
    highp float t = _614;
    highp vec2 closest = a0 + (v * t);
    highp vec2 d = pt - closest;
    return vec2(t, dot(d, d));
}

highp float polish_root_c(inout highp float t, highp float c3, highp float c2, highp float c1, highp float c0)
{
    highp float dp = ((c3 * t + c2) * t + c1) * t + c0;
    highp float ddp = ((3.0 * c3) * t + (2.0 * c2)) * t + c1;
    if (abs(ddp) > 1.0000000133514319600180897396058e-10)
    {
        highp float _step = dp / ddp;
        if (abs(_step) < 0.5)
        {
            t -= _step;
        }
    }
    return t;
}

highp vec2 closest_on_span(highp vec2 p0, highp vec2 p1, highp vec2 p2, highp vec2 pt)
{
    highp vec2 a = ((p0 - (p1 * 2.0)) + p2) * 0.5;
    highp vec2 b = p1 - p0;
    highp vec2 e = ((p0 + p1) * 0.5) - pt;
    highp float c3 = 2.0 * dot(a, a);
    highp float c2 = 3.0 * dot(a, b);
    highp float c1 = (2.0 * dot(a, e)) + dot(b, b);
    highp float c0 = dot(b, e);
    highp float d0 = dot((((a * 0.0) + b) * 0.0) + e, (((a * 0.0) + b) * 0.0) + e);
    highp float d1 = dot((((a * 1.0) + b) * 1.0) + e, (((a * 1.0) + b) * 1.0) + e);
    highp float best_d2 = d0;
    highp float best_t = 0.0;
    if (d1 < best_d2)
    {
        best_d2 = d1;
        best_t = 1.0;
    }
    if (abs(c3) < 9.9999999600419720025001879548654e-13)
    {
        if (abs(c2) > 9.9999999600419720025001879548654e-13)
        {
            highp float disc = c1 * c1 + (((-4.0) * c2) * c0);
            if (disc >= 0.0)
            {
                highp float sq = sqrt(disc);
                highp float qq = (-0.5) * (c1 + (sign(c1) * sq));
                highp float param = qq / c2;
                highp float param_1 = c3;
                highp float param_2 = c2;
                highp float param_3 = c1;
                highp float param_4 = c0;
                highp float _775 = polish_root_c(param, param_1, param_2, param_3, param_4);
                highp float t1 = _775;
                highp float param_5 = c0 / qq;
                highp float param_6 = c3;
                highp float param_7 = c2;
                highp float param_8 = c1;
                highp float param_9 = c0;
                highp float _789 = polish_root_c(param_5, param_6, param_7, param_8, param_9);
                highp float t2 = _789;
                if ((t1 > 0.0) && (t1 < 1.0))
                {
                    highp float dd = dot((((a * t1) + b) * t1) + e, (((a * t1) + b) * t1) + e);
                    if (dd < best_d2)
                    {
                        best_d2 = dd;
                        best_t = t1;
                    }
                }
                if ((t2 > 0.0) && (t2 < 1.0))
                {
                    highp float dd_1 = dot((((a * t2) + b) * t2) + e, (((a * t2) + b) * t2) + e);
                    if (dd_1 < best_d2)
                    {
                        best_d2 = dd_1;
                        best_t = t2;
                    }
                }
            }
        }
        else
        {
            if (abs(c1) > 9.9999999600419720025001879548654e-13)
            {
                highp float param_10 = (-c0) / c1;
                highp float param_11 = c3;
                highp float param_12 = c2;
                highp float param_13 = c1;
                highp float param_14 = c0;
                highp float _878 = polish_root_c(param_10, param_11, param_12, param_13, param_14);
                highp float t1_1 = _878;
                if ((t1_1 > 0.0) && (t1_1 < 1.0))
                {
                    highp float dd_2 = dot((((a * t1_1) + b) * t1_1) + e, (((a * t1_1) + b) * t1_1) + e);
                    if (dd_2 < best_d2)
                    {
                        best_d2 = dd_2;
                        best_t = t1_1;
                    }
                }
            }
        }
    }
    else
    {
        highp float inv3a = 1.0 / (3.0 * c3);
        highp float shift = (-c2) * inv3a;
        highp float p = (((3.0 * c3) * c1) - (c2 * c2)) / ((3.0 * c3) * c3);
        highp float q = (((((2.0 * c2) * c2) * c2) - (((9.0 * c3) * c2) * c1)) + (((27.0 * c3) * c3) * c0)) / (((27.0 * c3) * c3) * c3);
        highp float disc_1 = (q * 0.5) * (q * 0.5) + (((p * p) * p) / 27.0);
        if (disc_1 > 9.9999999600419720025001879548654e-13)
        {
            highp float sq_1 = sqrt(disc_1);
            highp float hq = (-q) * 0.5;
            highp float u1 = sign(hq + sq_1) * pow(abs(hq + sq_1), 0.3333333432674407958984375);
            highp float u2 = sign(hq - sq_1) * pow(abs(hq - sq_1), 0.3333333432674407958984375);
            highp float param_15 = (u1 + u2) + shift;
            highp float param_16 = c3;
            highp float param_17 = c2;
            highp float param_18 = c1;
            highp float param_19 = c0;
            highp float _1028 = polish_root_c(param_15, param_16, param_17, param_18, param_19);
            highp float t1_2 = _1028;
            if ((t1_2 > 0.0) && (t1_2 < 1.0))
            {
                highp float dd_3 = dot((((a * t1_2) + b) * t1_2) + e, (((a * t1_2) + b) * t1_2) + e);
                if (dd_3 < best_d2)
                {
                    best_d2 = dd_3;
                    best_t = t1_2;
                }
            }
        }
        else
        {
            highp float r = sqrt(max((-p) / 3.0, 0.0));
            highp float _1074;
            if (r > 9.9999996826552253889678874634872e-21)
            {
                _1074 = ((-q) * 0.5) / ((r * r) * r);
            }
            else
            {
                _1074 = 0.0;
            }
            highp float cos_arg = _1074;
            highp float phi = acos(clamp(cos_arg, -1.0, 1.0));
            for (int k = 0; k < 3; k++)
            {
                highp float angle = (phi + (6.283185482025146484375 * float(k))) / 3.0;
                highp float param_20 = ((2.0 * r) * cos(angle)) + shift;
                highp float param_21 = c3;
                highp float param_22 = c2;
                highp float param_23 = c1;
                highp float param_24 = c0;
                highp float _1126 = polish_root_c(param_20, param_21, param_22, param_23, param_24);
                highp float t1_3 = _1126;
                if ((t1_3 > 0.0) && (t1_3 < 1.0))
                {
                    highp float dd_4 = dot((((a * t1_3) + b) * t1_3) + e, (((a * t1_3) + b) * t1_3) + e);
                    if (dd_4 < best_d2)
                    {
                        best_d2 = dd_4;
                        best_t = t1_3;
                    }
                }
            }
        }
    }
    return vec2(best_t, best_d2);
}

uint test_one_cp(int ci, highp vec2 query, inout Hit hit, inout highp float second_d2)
{
    bool _1263 = ci < 0;
    bool _1270;
    if (!_1263)
    {
        _1270 = ci >= NUM_CPS();
    }
    else
    {
        _1270 = _1263;
    }
    if (_1270)
    {
        return 0u;
    }
    int param = ci;
    uint flag = read_flags(param);
    if (flag == 0u)
    {
        return 0u;
    }
    int param_1 = ci;
    PackedCp pcp = read_packed_cp(param_1);
    if (!pcp.valid)
    {
        return flag;
    }
    highp vec2 pp = pcp.pp;
    highp vec2 cp = pcp.cp;
    highp vec2 np = pcp.np;
    highp vec2 b0 = (pp + cp) * 0.5;
    highp vec2 bm = ((pp * 0.125) + (cp * 0.75)) + (np * 0.125);
    highp vec2 b1 = (cp + np) * 0.5;
    highp vec2 dq0 = query - b0;
    highp vec2 dqm = query - bm;
    highp vec2 dq1 = query - b1;
    highp float quick_d2 = min(min(dot(dq0, dq0), dot(dqm, dqm)), dot(dq1, dq1));
    if (quick_d2 > 2.0)
    {
        return flag;
    }
    highp vec2 result;
    if (pcp.is_line)
    {
        highp vec2 a0 = (pp + cp) * 0.5;
        highp vec2 a1 = (cp + np) * 0.5;
        highp vec2 param_2 = a0;
        highp vec2 param_3 = a1;
        highp vec2 param_4 = query;
        result = closest_on_segment(param_2, param_3, param_4);
    }
    else
    {
        highp vec2 param_5 = pp;
        highp vec2 param_6 = cp;
        highp vec2 param_7 = np;
        highp vec2 param_8 = query;
        result = closest_on_span(param_5, param_6, param_7, param_8);
    }
    highp float span_t = result.x;
    highp float span_d2 = result.y;
    if (span_d2 >= 1.0)
    {
        return flag;
    }
    if (span_d2 < hit.d2)
    {
        second_d2 = hit.d2;
        hit.d2 = span_d2;
        hit.t = span_t;
        hit.cp_idx = ci;
        hit.prev_ci = pcp.prev_ci;
        hit.next_ci = pcp.next_ci;
        hit.cp_pos = cp;
        hit.prev_pos = pp;
        hit.next_pos = np;
        hit.t_branch = pcp.t_branch;
        hit.is_line = pcp.is_line;
    }
    else
    {
        if (span_d2 < second_d2)
        {
            second_d2 = span_d2;
        }
    }
    return flag;
}

int decode_neighbor(highp vec4 val)
{
    if (val.x < (-0.5))
    {
        return -1;
    }
    int ncx = int(val.x + 0.5);
    int ncy = int(val.y + 0.5);
    int nslot = int(val.z + 0.5);
    return (((ncy * CORNERS_W()) + ncx) * 2) + nslot;
}

ivec2 read_neighbors(int cp_idx)
{
    bool _348 = cp_idx < 0;
    bool _355;
    if (!_348)
    {
        _355 = cp_idx >= NUM_CPS();
    }
    else
    {
        _355 = _348;
    }
    if (_355)
    {
        return ivec2(-1);
    }
    int param = cp_idx;
    int param_1;
    int param_2;
    decode_cp(param, param_1, param_2);
    int cx = param_1;
    int cy_slot = param_2;
    int base_row = cy_slot * 3;
    highp vec4 prev_val = texelFetch(CellGraph, ivec2(cx, base_row + 1), 0);
    highp vec4 next_val = texelFetch(CellGraph, ivec2(cx, base_row + 2), 0);
    highp vec4 param_3 = prev_val;
    highp vec4 param_4 = next_val;
    return ivec2(decode_neighbor(param_3), decode_neighbor(param_4));
}

bool find_hits(highp vec2 query, inout Hit hit, inout highp float second_d2)
{
    hit.d2 = 10000000000.0;
    hit.t = 0.0;
    hit.cp_idx = -1;
    hit.prev_ci = -1;
    hit.next_ci = -1;
    hit.cp_pos = vec2(0.0);
    hit.prev_pos = vec2(0.0);
    hit.next_pos = vec2(0.0);
    hit.t_branch = 0.5;
    hit.is_line = false;
    second_d2 = 10000000000.0;
    int cell_cx = int(floor(query.x));
    int cell_cy = int(floor(query.y));
    bool _1468 = (cell_cx < 0) || (cell_cy < 0);
    bool _1475;
    if (!_1468)
    {
        _1475 = cell_cx >= IMG_W();
    }
    else
    {
        _1475 = _1468;
    }
    bool _1482;
    if (!_1475)
    {
        _1482 = cell_cy >= IMG_H();
    }
    else
    {
        _1482 = _1475;
    }
    if (_1482)
    {
        return false;
    }
    int _1585;
    for (int oi = 0; oi < 4; oi++)
    {
        int cx = cell_cx + _1502[oi].x;
        int cy = cell_cy + _1502[oi].y;
        bool _1520 = (cx < 0) || (cy < 0);
        bool _1527;
        if (!_1520)
        {
            _1527 = cx >= CORNERS_W();
        }
        else
        {
            _1527 = _1520;
        }
        bool _1534;
        if (!_1527)
        {
            _1534 = cy >= CORNERS_H();
        }
        else
        {
            _1534 = _1527;
        }
        if (_1534)
        {
            continue;
        }
        int base = ((cy * CORNERS_W()) + cx) * 2;
        int param = base;
        highp vec2 param_1 = query;
        Hit param_2 = hit;
        highp float param_3 = second_d2;
        uint _1554 = test_one_cp(param, param_1, param_2, param_3);
        hit = param_2;
        second_d2 = param_3;
        uint slot0_flag = _1554;
        int param_4 = base + 1;
        highp vec2 param_5 = query;
        Hit param_6 = hit;
        highp float param_7 = second_d2;
        uint _1566 = test_one_cp(param_4, param_5, param_6, param_7);
        hit = param_6;
        second_d2 = param_7;
        if ((slot0_flag & 32u) != 0u)
        {
            int param_8 = base + 1;
            ivec2 slot1_n = read_neighbors(param_8);
            if (slot1_n.x >= 0)
            {
                _1585 = slot1_n.x;
            }
            else
            {
                _1585 = slot1_n.y;
            }
            int sci = _1585;
            if (sci >= 0)
            {
                int s_cx = (sci / 2) % CORNERS_W();
                int s_cy = (sci / 2) / CORNERS_W();
                bool _1611 = s_cx >= cell_cx;
                bool _1618;
                if (_1611)
                {
                    _1618 = s_cx <= (cell_cx + 1);
                }
                else
                {
                    _1618 = _1611;
                }
                bool _1622 = _1618 && (s_cy >= cell_cy);
                bool _1629;
                if (_1622)
                {
                    _1629 = s_cy <= (cell_cy + 1);
                }
                else
                {
                    _1629 = _1622;
                }
                bool already_walked = _1629;
                if (!already_walked)
                {
                    int param_9 = sci;
                    highp vec2 param_10 = query;
                    Hit param_11 = hit;
                    highp float param_12 = second_d2;
                    uint _1642 = test_one_cp(param_9, param_10, param_11, param_12);
                    hit = param_11;
                    second_d2 = param_12;
                }
            }
        }
    }
    return hit.cp_idx >= 0;
}

void get_edge_colors(int icx, int icy, int dir, out highp vec3 color_left, out highp vec3 color_right)
{
    switch (dir)
    {
        case 0:
        {
            int param = icx - 1;
            int param_1 = icy - 1;
            highp vec3 _468 = read_pixel(param, param_1);
            color_left = _468;
            int param_2 = icx;
            int param_3 = icy - 1;
            highp vec3 _474 = read_pixel(param_2, param_3);
            color_right = _474;
            break;
        }
        case 1:
        {
            int param_4 = icx;
            int param_5 = icy - 1;
            highp vec3 _481 = read_pixel(param_4, param_5);
            color_left = _481;
            int param_6 = icx;
            int param_7 = icy;
            highp vec3 _486 = read_pixel(param_6, param_7);
            color_right = _486;
            break;
        }
        case 2:
        {
            int param_8 = icx;
            int param_9 = icy;
            highp vec3 _492 = read_pixel(param_8, param_9);
            color_left = _492;
            int param_10 = icx - 1;
            int param_11 = icy;
            highp vec3 _498 = read_pixel(param_10, param_11);
            color_right = _498;
            break;
        }
        case 3:
        {
            int param_12 = icx - 1;
            int param_13 = icy;
            highp vec3 _505 = read_pixel(param_12, param_13);
            color_left = _505;
            int param_14 = icx - 1;
            int param_15 = icy - 1;
            highp vec3 _512 = read_pixel(param_14, param_15);
            color_right = _512;
            break;
        }
        default:
        {
            color_left = vec3(0.0);
            color_right = vec3(0.0);
            break;
        }
    }
}

highp vec2 beval_deriv(highp vec2 p0, highp vec2 p1, highp vec2 p2, highp float t)
{
    return ((p0 * (t - 1.0)) + (p1 * (1.0 - (2.0 * t)))) + (p2 * t);
}

highp vec2 beval(highp vec2 p0, highp vec2 p1, highp vec2 p2, highp float t)
{
    highp float u = 1.0 - t;
    return ((p0 * ((0.5 * u) * u)) + (p1 * ((u * t) + 0.5))) + (p2 * ((0.5 * t) * t));
}

ResolveResult resolve_hit(Hit hit, highp vec2 query)
{
    ResolveResult r;
    r.solid_color = vec3(0.0);
    r.pos_side = vec3(0.0);
    r.neg_side = vec3(0.0);
    r.opt_normal = vec2(0.0);
    r.d = 0.0;
    r.resolved = false;
    int ci = hit.cp_idx;
    int prev_ci = hit.prev_ci;
    int next_ci = hit.next_ci;
    highp float hit_t = hit.t;
    highp vec2 cp = hit.cp_pos;
    highp vec2 pp = hit.prev_pos;
    highp vec2 np = hit.next_pos;
    int param = ci;
    int param_1;
    int param_2;
    decode_cp(param, param_1, param_2);
    int cx_ci = param_1;
    int cy_slot_ci = param_2;
    int row0_ci_y = cy_slot_ci * 3;
    highp vec4 row0_ci = texelFetch(CellGraph, ivec2(cx_ci, row0_ci_y), 0);
    highp vec4 row0_prev = vec4(0.0);
    bool _1703 = prev_ci >= 0;
    bool _1709;
    if (_1703)
    {
        _1709 = prev_ci < NUM_CPS();
    }
    else
    {
        _1709 = _1703;
    }
    if (_1709)
    {
        int param_3 = prev_ci;
        int param_4;
        int param_5;
        decode_cp(param_3, param_4, param_5);
        int cx_p = param_4;
        int cy_slot_p = param_5;
        row0_prev = texelFetch(CellGraph, ivec2(cx_p, cy_slot_p * 3), 0);
    }
    highp vec4 row0_next = vec4(0.0);
    bool _1730 = next_ci >= 0;
    bool _1736;
    if (_1730)
    {
        _1736 = next_ci < NUM_CPS();
    }
    else
    {
        _1736 = _1730;
    }
    if (_1736)
    {
        int param_6 = next_ci;
        int param_7;
        int param_8;
        decode_cp(param_6, param_7, param_8);
        int cx_n = param_7;
        int cy_slot_n = param_8;
        row0_next = texelFetch(CellGraph, ivec2(cx_n, cy_slot_n * 3), 0);
    }
    bool _1757 = prev_ci < 0;
    bool _1768;
    if (!_1757)
    {
        _1768 = (uint(row0_prev.z + 0.5) & 128u) != 0u;
    }
    else
    {
        _1768 = _1757;
    }
    bool prev_is_endpoint = _1768;
    bool _1771 = next_ci < 0;
    bool _1781;
    if (!_1771)
    {
        _1781 = (uint(row0_next.z + 0.5) & 128u) != 0u;
    }
    else
    {
        _1781 = _1771;
    }
    bool next_is_endpoint = _1781;
    bool _1785 = prev_is_endpoint && (hit_t == 0.0);
    bool _1793;
    if (!_1785)
    {
        _1793 = next_is_endpoint && (hit_t == 1.0);
    }
    else
    {
        _1793 = _1785;
    }
    if (_1793)
    {
        return r;
    }
    int dir_pack_ci = int(row0_ci.w + 0.5);
    int prev_dir = (dir_pack_ci % 8) - 1;
    int next_dir = (dir_pack_ci / 8) - 1;
    ivec2 grid = ivec2((ci / 2) % CORNERS_W(), (ci / 2) / CORNERS_W());
    highp vec3 pl = vec3(0.0);
    highp vec3 pr = vec3(0.0);
    highp vec3 nl = vec3(0.0);
    highp vec3 nr = vec3(0.0);
    if (prev_dir >= 0)
    {
        int param_9 = grid.x;
        int param_10 = grid.y;
        int param_11 = prev_dir;
        highp vec3 param_12;
        highp vec3 param_13;
        get_edge_colors(param_9, param_10, param_11, param_12, param_13);
        pl = param_12;
        pr = param_13;
    }
    if (next_dir >= 0)
    {
        int param_14 = grid.x;
        int param_15 = grid.y;
        int param_16 = next_dir;
        highp vec3 param_17;
        highp vec3 param_18;
        get_edge_colors(param_14, param_15, param_16, param_17, param_18);
        nl = param_17;
        nr = param_18;
    }
    bool prev_valid = any(notEqual(pl, pr));
    bool next_valid = any(notEqual(nl, nr));
    highp vec3 c_left;
    highp vec3 c_right;
    highp float ref_t;
    if (prev_ci < 0)
    {
        if (!next_valid)
        {
            return r;
        }
        c_left = nr;
        c_right = nl;
        ref_t = 1.0;
    }
    else
    {
        if (next_ci < 0)
        {
            if (!prev_valid)
            {
                return r;
            }
            c_left = pl;
            c_right = pr;
            ref_t = 0.0;
        }
        else
        {
            if (hit_t < hit.t_branch)
            {
                if (prev_valid)
                {
                    c_left = pl;
                    c_right = pr;
                    ref_t = 0.0;
                }
                else
                {
                    if (next_valid)
                    {
                        c_left = nr;
                        c_right = nl;
                        ref_t = 1.0;
                    }
                    else
                    {
                        return r;
                    }
                }
            }
            else
            {
                if (next_valid)
                {
                    c_left = nr;
                    c_right = nl;
                    ref_t = 1.0;
                }
                else
                {
                    if (prev_valid)
                    {
                        c_left = pl;
                        c_right = pr;
                        ref_t = 0.0;
                    }
                    else
                    {
                        return r;
                    }
                }
            }
        }
    }
    highp vec2 orig_ci = row0_ci.xy;
    highp vec2 _1940;
    if (prev_ci >= 0)
    {
        _1940 = row0_prev.xy;
    }
    else
    {
        _1940 = orig_ci;
    }
    highp vec2 orig_prev = _1940;
    highp vec2 _1951;
    if (next_ci >= 0)
    {
        _1951 = row0_next.xy;
    }
    else
    {
        _1951 = orig_ci;
    }
    highp vec2 orig_next = _1951;
    highp vec2 orig_pp;
    highp vec2 orig_cp;
    highp vec2 orig_np;
    if (hit.is_line)
    {
        bvec2 _1969 = bvec2(prev_ci < 0);
        highp vec2 a0_orig = vec2(_1969.x ? orig_ci.x : orig_prev.x, _1969.y ? orig_ci.y : orig_prev.y);
        bvec2 _1976 = bvec2(next_ci < 0);
        highp vec2 a1_orig = vec2(_1976.x ? orig_ci.x : orig_next.x, _1976.y ? orig_ci.y : orig_next.y);
        orig_pp = (a0_orig * 1.5) - (a1_orig * 0.5);
        orig_cp = (a0_orig + a1_orig) * 0.5;
        orig_np = (a1_orig * 1.5) - (a0_orig * 0.5);
    }
    else
    {
        orig_cp = orig_ci;
        orig_pp = orig_prev;
        orig_np = orig_next;
    }
    highp vec2 param_19 = orig_pp;
    highp vec2 param_20 = orig_cp;
    highp vec2 param_21 = orig_np;
    highp float param_22 = ref_t;
    highp vec2 orig_tang = beval_deriv(param_19, param_20, param_21, param_22);
    highp float otl = length(orig_tang);
    if (otl < 9.9999997473787516355514526367188e-05)
    {
        return r;
    }
    highp vec2 orig_normal = vec2(-orig_tang.y, orig_tang.x) / vec2(otl);
    highp vec2 param_23 = pp;
    highp vec2 param_24 = cp;
    highp vec2 param_25 = np;
    highp float param_26 = hit_t;
    highp vec2 opt_tang = beval_deriv(param_23, param_24, param_25, param_26);
    highp float opt_tl = length(opt_tang);
    if (opt_tl < 9.9999997473787516355514526367188e-05)
    {
        return r;
    }
    highp vec2 opt_normal = vec2(-opt_tang.y, opt_tang.x) / vec2(opt_tl);
    highp vec2 param_27 = pp;
    highp vec2 param_28 = cp;
    highp vec2 param_29 = np;
    highp float param_30 = hit_t;
    highp vec2 curve_pt = beval(param_27, param_28, param_29, param_30);
    highp float d = dot(query - curve_pt, opt_normal);
    bool flip = dot(opt_normal, orig_normal) < 0.0;
    bvec3 _2083 = bvec3(flip);
    highp vec3 pos_side = vec3(_2083.x ? c_right.x : c_left.x, _2083.y ? c_right.y : c_left.y, _2083.z ? c_right.z : c_left.z);
    bvec3 _2089 = bvec3(flip);
    highp vec3 neg_side = vec3(_2089.x ? c_left.x : c_right.x, _2089.y ? c_left.y : c_right.y, _2089.z ? c_left.z : c_right.z);
    r.pos_side = pos_side;
    r.neg_side = neg_side;
    r.opt_normal = opt_normal;
    r.d = d;
    bvec3 _2103 = bvec3(d > 0.0);
    r.solid_color = vec3(_2103.x ? pos_side.x : neg_side.x, _2103.y ? pos_side.y : neg_side.y, _2103.z ? pos_side.z : neg_side.z);
    r.resolved = true;
    return r;
}

highp float line_coverage_pos(highp vec2 normal, highp float d_p)
{
    highp float nx = abs(normal.x);
    highp float ny = abs(normal.y);
    highp float a = max(nx, ny);
    highp float b = min(nx, ny);
    highp float half_ext = (a + b) * 0.5;
    highp float lin_ext = (a - b) * 0.5;
    if (d_p >= half_ext)
    {
        return 1.0;
    }
    if (d_p <= (-half_ext))
    {
        return 0.0;
    }
    if (abs(d_p) <= lin_ext)
    {
        return 0.5 + (d_p / a);
    }
    if (d_p > 0.0)
    {
        highp float t = half_ext - d_p;
        return 1.0 - (((0.5 * t) * t) / (a * b));
    }
    highp float t_1 = half_ext + d_p;
    return ((0.5 * t_1) * t_1) / (a * b);
}

highp vec3 srgb_to_linear(highp vec3 c)
{
    return pow(c, vec3(2.2000000476837158203125));
}

highp vec3 linear_to_srgb(highp vec3 c)
{
    return pow(c, vec3(0.4545454680919647216796875));
}

void main()
{
    highp float scale_x = params.OutputSize.x / float(IMG_W());
    highp float scale_y = params.OutputSize.y / float(IMG_H());
    highp float scale = min(scale_x, scale_y);
    highp float inv_scale = 1.0 / scale;
    highp vec2 center = vTexCoord * vec2(float(IMG_W()), float(IMG_H()));
    int fb_x = clamp(int(floor(center.x)), 0, IMG_W() - 1);
    int fb_y = clamp(int(floor(center.y)), 0, IMG_H() - 1);
    int param = fb_x;
    int param_1 = fb_y;
    highp vec3 _2160 = read_pixel(param, param_1);
    highp vec3 fallback = _2160;
    highp vec2 param_2 = center;
    Hit param_3;
    highp float param_4;
    bool _2168 = find_hits(param_2, param_3, param_4);
    Hit hit = param_3;
    highp float second_d2 = param_4;
    bool found = _2168;
    highp vec3 center_color = fallback;
    ResolveResult res;
    res.solid_color = fallback;
    res.pos_side = vec3(0.0);
    res.neg_side = vec3(0.0);
    res.opt_normal = vec2(0.0);
    res.d = 0.0;
    res.resolved = false;
    if (found)
    {
        Hit param_5 = hit;
        highp vec2 param_6 = center;
        ResolveResult rr = resolve_hit(param_5, param_6);
        if (rr.resolved)
        {
            res = rr;
            center_color = rr.solid_color;
        }
    }
    highp float aa_threshold = 0.5 / (scale * scale);
    bool _2210;
    if (res.resolved)
    {
        _2210 = hit.d2 < aa_threshold;
    }
    else
    {
        _2210 = res.resolved;
    }
    bool _2219;
    if (_2210)
    {
        _2219 = any(notEqual(res.pos_side, res.neg_side));
    }
    else
    {
        _2219 = _2210;
    }
    if (_2219)
    {
        highp float d_p = res.d / inv_scale;
        highp vec2 param_7 = res.opt_normal;
        highp float param_8 = d_p;
        highp float frac = line_coverage_pos(param_7, param_8);
        highp vec3 param_9 = res.pos_side;
        highp vec3 lin0 = srgb_to_linear(param_9);
        highp vec3 param_10 = res.neg_side;
        highp vec3 lin1 = srgb_to_linear(param_10);
        highp vec3 param_11 = (lin0 * frac) + (lin1 * (1.0 - frac));
        center_color = linear_to_srgb(param_11);
    }
    highp float sentinel = float(second_d2 < aa_threshold);
    FragColor = vec4(center_color, sentinel);
}

