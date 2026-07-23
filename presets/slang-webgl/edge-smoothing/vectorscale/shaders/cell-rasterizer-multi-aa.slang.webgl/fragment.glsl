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

struct AaLine
{
    highp vec2 cpt;
    highp vec2 normal;
    bool valid;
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

const ivec2 _1829[4] = ivec2[](ivec2(0), ivec2(1, 0), ivec2(0, 1), ivec2(1));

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
uniform highp sampler2D SingleAA;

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
    bool _419 = cp_idx < 0;
    bool _426;
    if (!_419)
    {
        _426 = cp_idx >= NUM_CPS();
    }
    else
    {
        _426 = _419;
    }
    if (_426)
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
    bool _228 = cp_idx < 0;
    bool _235;
    if (!_228)
    {
        _235 = cp_idx >= NUM_CPS();
    }
    else
    {
        _235 = _228;
    }
    if (_235)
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
    int _308;
    if (t0.z < (-0.5))
    {
        _308 = -1;
    }
    else
    {
        _308 = int(t0.z + 0.5);
    }
    r.prev_ci = _308;
    int _321;
    if (t2.z < (-0.5))
    {
        _321 = -1;
    }
    else
    {
        _321 = int(t2.z + 0.5);
    }
    r.next_ci = _321;
    r.valid = true;
    return r;
}

highp vec2 closest_on_segment(highp vec2 a0, highp vec2 a1, highp vec2 pt)
{
    highp vec2 v = a1 - a0;
    highp float vv = dot(v, v);
    highp float _696;
    if (vv > 0.0)
    {
        _696 = clamp(dot(pt - a0, v) / vv, 0.0, 1.0);
    }
    else
    {
        _696 = 0.0;
    }
    highp float t = _696;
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
                highp float _857 = polish_root_c(param, param_1, param_2, param_3, param_4);
                highp float t1 = _857;
                highp float param_5 = c0 / qq;
                highp float param_6 = c3;
                highp float param_7 = c2;
                highp float param_8 = c1;
                highp float param_9 = c0;
                highp float _871 = polish_root_c(param_5, param_6, param_7, param_8, param_9);
                highp float t2 = _871;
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
                highp float _960 = polish_root_c(param_10, param_11, param_12, param_13, param_14);
                highp float t1_1 = _960;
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
            highp float _1110 = polish_root_c(param_15, param_16, param_17, param_18, param_19);
            highp float t1_2 = _1110;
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
            highp float _1156;
            if (r > 9.9999996826552253889678874634872e-21)
            {
                _1156 = ((-q) * 0.5) / ((r * r) * r);
            }
            else
            {
                _1156 = 0.0;
            }
            highp float cos_arg = _1156;
            highp float phi = acos(clamp(cos_arg, -1.0, 1.0));
            for (int k = 0; k < 3; k++)
            {
                highp float angle = (phi + (6.283185482025146484375 * float(k))) / 3.0;
                highp float param_20 = ((2.0 * r) * cos(angle)) + shift;
                highp float param_21 = c3;
                highp float param_22 = c2;
                highp float param_23 = c1;
                highp float param_24 = c0;
                highp float _1208 = polish_root_c(param_20, param_21, param_22, param_23, param_24);
                highp float t1_3 = _1208;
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

uint test_one_cp(int ci, highp vec2 query, inout Hit hits[3], inout int num_hits)
{
    bool _1530 = ci < 0;
    bool _1537;
    if (!_1530)
    {
        _1537 = ci >= NUM_CPS();
    }
    else
    {
        _1537 = _1530;
    }
    if (_1537)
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
    Hit cand;
    cand.d2 = span_d2;
    cand.t = span_t;
    cand.cp_idx = ci;
    cand.prev_ci = pcp.prev_ci;
    cand.next_ci = pcp.next_ci;
    cand.cp_pos = cp;
    cand.prev_pos = pp;
    cand.next_pos = np;
    cand.t_branch = pcp.t_branch;
    cand.is_line = pcp.is_line;
    if (span_d2 < hits[0].d2)
    {
        hits[2] = hits[1];
        hits[1] = hits[0];
        hits[0] = cand;
        if (num_hits < 3)
        {
            num_hits++;
        }
    }
    else
    {
        if (span_d2 < hits[1].d2)
        {
            hits[2] = hits[1];
            hits[1] = cand;
            if (num_hits < 3)
            {
                num_hits++;
            }
        }
        else
        {
            if (span_d2 < hits[2].d2)
            {
                hits[2] = cand;
                if (num_hits < 3)
                {
                    num_hits++;
                }
            }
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
    bool _368 = cp_idx < 0;
    bool _375;
    if (!_368)
    {
        _375 = cp_idx >= NUM_CPS();
    }
    else
    {
        _375 = _368;
    }
    if (_375)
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

int find_hits(highp vec2 query, inout Hit hits[3])
{
    int num_hits = 0;
    hits[0].d2 = 10000000000.0;
    hits[0].t = 0.0;
    hits[0].cp_idx = -1;
    hits[0].prev_ci = -1;
    hits[0].next_ci = -1;
    hits[0].cp_pos = vec2(0.0);
    hits[0].prev_pos = vec2(0.0);
    hits[0].next_pos = vec2(0.0);
    hits[0].t_branch = 0.5;
    hits[0].is_line = false;
    hits[1].d2 = 10000000000.0;
    hits[1].t = 0.0;
    hits[1].cp_idx = -1;
    hits[1].prev_ci = -1;
    hits[1].next_ci = -1;
    hits[1].cp_pos = vec2(0.0);
    hits[1].prev_pos = vec2(0.0);
    hits[1].next_pos = vec2(0.0);
    hits[1].t_branch = 0.5;
    hits[1].is_line = false;
    hits[2].d2 = 10000000000.0;
    hits[2].t = 0.0;
    hits[2].cp_idx = -1;
    hits[2].prev_ci = -1;
    hits[2].next_ci = -1;
    hits[2].cp_pos = vec2(0.0);
    hits[2].prev_pos = vec2(0.0);
    hits[2].next_pos = vec2(0.0);
    hits[2].t_branch = 0.5;
    hits[2].is_line = false;
    int cell_cx = int(floor(query.x));
    int cell_cy = int(floor(query.y));
    bool _1794 = (cell_cx < 0) || (cell_cy < 0);
    bool _1801;
    if (!_1794)
    {
        _1801 = cell_cx >= IMG_W();
    }
    else
    {
        _1801 = _1794;
    }
    bool _1808;
    if (!_1801)
    {
        _1808 = cell_cy >= IMG_H();
    }
    else
    {
        _1808 = _1801;
    }
    if (_1808)
    {
        return num_hits;
    }
    int _1911;
    for (int oi = 0; oi < 4; oi++)
    {
        int cx = cell_cx + _1829[oi].x;
        int cy = cell_cy + _1829[oi].y;
        bool _1847 = (cx < 0) || (cy < 0);
        bool _1854;
        if (!_1847)
        {
            _1854 = cx >= CORNERS_W();
        }
        else
        {
            _1854 = _1847;
        }
        bool _1861;
        if (!_1854)
        {
            _1861 = cy >= CORNERS_H();
        }
        else
        {
            _1861 = _1854;
        }
        if (_1861)
        {
            continue;
        }
        int base = ((cy * CORNERS_W()) + cx) * 2;
        int param = base;
        highp vec2 param_1 = query;
        Hit param_2[3] = hits;
        int param_3 = num_hits;
        uint _1881 = test_one_cp(param, param_1, param_2, param_3);
        hits = param_2;
        num_hits = param_3;
        uint slot0_flag = _1881;
        int param_4 = base + 1;
        highp vec2 param_5 = query;
        Hit param_6[3] = hits;
        int param_7 = num_hits;
        uint _1893 = test_one_cp(param_4, param_5, param_6, param_7);
        hits = param_6;
        num_hits = param_7;
        if ((slot0_flag & 32u) != 0u)
        {
            int param_8 = base + 1;
            ivec2 slot1_n = read_neighbors(param_8);
            if (slot1_n.x >= 0)
            {
                _1911 = slot1_n.x;
            }
            else
            {
                _1911 = slot1_n.y;
            }
            int sci = _1911;
            if (sci >= 0)
            {
                int s_cx = (sci / 2) % CORNERS_W();
                int s_cy = (sci / 2) / CORNERS_W();
                bool _1937 = s_cx >= cell_cx;
                bool _1944;
                if (_1937)
                {
                    _1944 = s_cx <= (cell_cx + 1);
                }
                else
                {
                    _1944 = _1937;
                }
                bool _1948 = _1944 && (s_cy >= cell_cy);
                bool _1955;
                if (_1948)
                {
                    _1955 = s_cy <= (cell_cy + 1);
                }
                else
                {
                    _1955 = _1948;
                }
                bool already_walked = _1955;
                if (!already_walked)
                {
                    int param_9 = sci;
                    highp vec2 param_10 = query;
                    Hit param_11[3] = hits;
                    int param_12 = num_hits;
                    uint _1968 = test_one_cp(param_9, param_10, param_11, param_12);
                    hits = param_11;
                    num_hits = param_12;
                }
            }
        }
    }
    return num_hits;
}

highp vec3 read_pixel(inout int px, inout int py)
{
    px = clamp(px, 0, IMG_W() - 1);
    py = clamp(py, 0, IMG_H() - 1);
    highp vec4 c = texelFetch(Original, ivec2(px, py), 0);
    return c.xyz;
}

void get_edge_colors(int icx, int icy, int dir, out highp vec3 color_left, out highp vec3 color_right)
{
    switch (dir)
    {
        case 0:
        {
            int param = icx - 1;
            int param_1 = icy - 1;
            highp vec3 _550 = read_pixel(param, param_1);
            color_left = _550;
            int param_2 = icx;
            int param_3 = icy - 1;
            highp vec3 _556 = read_pixel(param_2, param_3);
            color_right = _556;
            break;
        }
        case 1:
        {
            int param_4 = icx;
            int param_5 = icy - 1;
            highp vec3 _563 = read_pixel(param_4, param_5);
            color_left = _563;
            int param_6 = icx;
            int param_7 = icy;
            highp vec3 _568 = read_pixel(param_6, param_7);
            color_right = _568;
            break;
        }
        case 2:
        {
            int param_8 = icx;
            int param_9 = icy;
            highp vec3 _574 = read_pixel(param_8, param_9);
            color_left = _574;
            int param_10 = icx - 1;
            int param_11 = icy;
            highp vec3 _580 = read_pixel(param_10, param_11);
            color_right = _580;
            break;
        }
        case 3:
        {
            int param_12 = icx - 1;
            int param_13 = icy;
            highp vec3 _587 = read_pixel(param_12, param_13);
            color_left = _587;
            int param_14 = icx - 1;
            int param_15 = icy - 1;
            highp vec3 _594 = read_pixel(param_14, param_15);
            color_right = _594;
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
    bool _2027 = prev_ci >= 0;
    bool _2033;
    if (_2027)
    {
        _2033 = prev_ci < NUM_CPS();
    }
    else
    {
        _2033 = _2027;
    }
    if (_2033)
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
    bool _2054 = next_ci >= 0;
    bool _2060;
    if (_2054)
    {
        _2060 = next_ci < NUM_CPS();
    }
    else
    {
        _2060 = _2054;
    }
    if (_2060)
    {
        int param_6 = next_ci;
        int param_7;
        int param_8;
        decode_cp(param_6, param_7, param_8);
        int cx_n = param_7;
        int cy_slot_n = param_8;
        row0_next = texelFetch(CellGraph, ivec2(cx_n, cy_slot_n * 3), 0);
    }
    bool _2081 = prev_ci < 0;
    bool _2091;
    if (!_2081)
    {
        _2091 = (uint(row0_prev.z + 0.5) & 128u) != 0u;
    }
    else
    {
        _2091 = _2081;
    }
    bool prev_is_endpoint = _2091;
    bool _2094 = next_ci < 0;
    bool _2104;
    if (!_2094)
    {
        _2104 = (uint(row0_next.z + 0.5) & 128u) != 0u;
    }
    else
    {
        _2104 = _2094;
    }
    bool next_is_endpoint = _2104;
    bool _2108 = prev_is_endpoint && (hit_t == 0.0);
    bool _2116;
    if (!_2108)
    {
        _2116 = next_is_endpoint && (hit_t == 1.0);
    }
    else
    {
        _2116 = _2108;
    }
    if (_2116)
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
    highp vec2 _2262;
    if (prev_ci >= 0)
    {
        _2262 = row0_prev.xy;
    }
    else
    {
        _2262 = orig_ci;
    }
    highp vec2 orig_prev = _2262;
    highp vec2 _2273;
    if (next_ci >= 0)
    {
        _2273 = row0_next.xy;
    }
    else
    {
        _2273 = orig_ci;
    }
    highp vec2 orig_next = _2273;
    highp vec2 orig_pp;
    highp vec2 orig_cp;
    highp vec2 orig_np;
    if (hit.is_line)
    {
        bvec2 _2291 = bvec2(prev_ci < 0);
        highp vec2 a0_orig = vec2(_2291.x ? orig_ci.x : orig_prev.x, _2291.y ? orig_ci.y : orig_prev.y);
        bvec2 _2298 = bvec2(next_ci < 0);
        highp vec2 a1_orig = vec2(_2298.x ? orig_ci.x : orig_next.x, _2298.y ? orig_ci.y : orig_next.y);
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
    bvec3 _2404 = bvec3(flip);
    highp vec3 pos_side = vec3(_2404.x ? c_right.x : c_left.x, _2404.y ? c_right.y : c_left.y, _2404.z ? c_right.z : c_left.z);
    bvec3 _2410 = bvec3(flip);
    highp vec3 neg_side = vec3(_2410.x ? c_left.x : c_right.x, _2410.y ? c_left.y : c_right.y, _2410.z ? c_left.z : c_right.z);
    r.pos_side = pos_side;
    r.neg_side = neg_side;
    r.opt_normal = opt_normal;
    r.d = d;
    bvec3 _2424 = bvec3(d > 0.0);
    r.solid_color = vec3(_2424.x ? pos_side.x : neg_side.x, _2424.y ? pos_side.y : neg_side.y, _2424.z ? pos_side.z : neg_side.z);
    r.resolved = true;
    return r;
}

highp float slot1_t_case(int ci_a, int ci_b)
{
    int slot1_ci_a = ((ci_a / 2) * 2) + 1;
    if (ci_b == slot1_ci_a)
    {
        return 1.0;
    }
    int param = slot1_ci_a;
    ivec2 slot1_n = read_neighbors(param);
    bool _1363 = slot1_n.x != ci_b;
    bool _1370;
    if (_1363)
    {
        _1370 = slot1_n.y != ci_b;
    }
    else
    {
        _1370 = _1363;
    }
    if (_1370)
    {
        return -1.0;
    }
    int param_1 = ci_b;
    ivec2 nb = read_neighbors(param_1);
    bool _1380 = nb.x >= 0;
    bool _1390;
    if (_1380)
    {
        int param_2 = nb.x;
        _1390 = (read_flags(param_2) & 128u) != 0u;
    }
    else
    {
        _1390 = _1380;
    }
    if (_1390)
    {
        return 0.0;
    }
    bool _1396 = nb.y >= 0;
    bool _1405;
    if (_1396)
    {
        int param_3 = nb.y;
        _1405 = (read_flags(param_3) & 128u) != 0u;
    }
    else
    {
        _1405 = _1396;
    }
    if (_1405)
    {
        return 1.0;
    }
    return -1.0;
}

ivec2 cp_grid_corner(int cp_idx)
{
    int cp_half = cp_idx / 2;
    return ivec2(cp_half % CORNERS_W(), cp_half / CORNERS_W());
}

ivec2 read_dirs(int cp_idx)
{
    bool _456 = cp_idx < 0;
    bool _463;
    if (!_456)
    {
        _463 = cp_idx >= NUM_CPS();
    }
    else
    {
        _463 = _456;
    }
    if (_463)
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
    highp vec4 val = texelFetch(CellGraph, ivec2(cx, base_row), 0);
    int dir_pack = int(val.w + 0.5);
    int prev_dir = (dir_pack % 8) - 1;
    int next_dir = (dir_pack / 8) - 1;
    return ivec2(prev_dir, next_dir);
}

AaLine build_junction_aa_line(Hit hit, highp vec2 J, highp float t_eval, out highp vec2 out_tang_unit)
{
    AaLine result;
    result.cpt = J;
    result.normal = vec2(0.0);
    result.valid = false;
    out_tang_unit = vec2(0.0);
    highp vec2 param = hit.prev_pos;
    highp vec2 param_1 = hit.cp_pos;
    highp vec2 param_2 = hit.next_pos;
    highp float param_3 = t_eval;
    highp vec2 tang = beval_deriv(param, param_1, param_2, param_3);
    highp float tl = length(tang);
    if (tl < 9.9999997473787516355514526367188e-05)
    {
        return result;
    }
    highp vec2 tu = tang / vec2(tl);
    out_tang_unit = tu;
    int param_4 = hit.cp_idx;
    ivec2 grid = cp_grid_corner(param_4);
    int param_5 = hit.cp_idx;
    ivec2 dirs = read_dirs(param_5);
    bool prev_split = false;
    bool next_split = false;
    if (dirs.x >= 0)
    {
        int param_6 = grid.x;
        int param_7 = grid.y;
        int param_8 = dirs.x;
        highp vec3 param_9;
        highp vec3 param_10;
        get_edge_colors(param_6, param_7, param_8, param_9, param_10);
        highp vec3 pl = param_9;
        highp vec3 pr = param_10;
        prev_split = any(notEqual(pl, pr));
    }
    if (dirs.y >= 0)
    {
        int param_11 = grid.x;
        int param_12 = grid.y;
        int param_13 = dirs.y;
        highp vec3 param_14;
        highp vec3 param_15;
        get_edge_colors(param_11, param_12, param_13, param_14, param_15);
        highp vec3 nl = param_14;
        highp vec3 nr = param_15;
        next_split = any(notEqual(nl, nr));
    }
    if ((!prev_split) && (!next_split))
    {
        return result;
    }
    result.normal = vec2(-tu.y, tu.x);
    result.valid = true;
    return result;
}

highp vec3 srgb_to_linear(highp vec3 c)
{
    return pow(c, vec3(2.2000000476837158203125));
}

highp vec3 linear_to_srgb(highp vec3 c)
{
    return pow(c, vec3(0.4545454680919647216796875));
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

void main()
{
    highp vec4 prev = textureLod(SingleAA, vTexCoord, 0.0);
    if (prev.w < 0.5)
    {
        FragColor = vec4(prev.xyz, 1.0);
        return;
    }
    highp float scale_x = params.OutputSize.x / float(IMG_W());
    highp float scale_y = params.OutputSize.y / float(IMG_H());
    highp float scale = min(scale_x, scale_y);
    highp float inv_scale = 1.0 / scale;
    highp vec2 center = vTexCoord * vec2(float(IMG_W()), float(IMG_H()));
    highp vec3 fallback = prev.xyz;
    highp vec2 param = center;
    Hit param_1[3];
    int _2487 = find_hits(param, param_1);
    Hit hits[3] = param_1;
    int num_hits = _2487;
    highp vec3 center_color = fallback;
    int resolved_h = -1;
    ResolveResult res;
    res.solid_color = fallback;
    res.pos_side = vec3(0.0);
    res.neg_side = vec3(0.0);
    res.opt_normal = vec2(0.0);
    res.d = 0.0;
    res.resolved = false;
    if ((num_hits >= 1) && (resolved_h < 0))
    {
        Hit param_2 = hits[0];
        highp vec2 param_3 = center;
        ResolveResult rr = resolve_hit(param_2, param_3);
        if (rr.resolved)
        {
            res = rr;
            resolved_h = 0;
        }
    }
    if ((num_hits >= 2) && (resolved_h < 0))
    {
        Hit param_4 = hits[1];
        highp vec2 param_5 = center;
        ResolveResult rr_1 = resolve_hit(param_4, param_5);
        if (rr_1.resolved)
        {
            res = rr_1;
            resolved_h = 1;
        }
    }
    if ((num_hits >= 3) && (resolved_h < 0))
    {
        Hit param_6 = hits[2];
        highp vec2 param_7 = center;
        ResolveResult rr_2 = resolve_hit(param_6, param_7);
        if (rr_2.resolved)
        {
            res = rr_2;
            resolved_h = 2;
        }
    }
    highp float aa_threshold = 0.5 / (scale * scale);
    bool wedge_handled = false;
    int through_h = -1;
    int stem_h = -1;
    highp float t_b_eval = 0.0;
    bool _2567 = num_hits >= 2;
    bool _2573;
    if (_2567)
    {
        _2573 = hits[0].cp_idx >= 0;
    }
    else
    {
        _2573 = _2567;
    }
    bool _2579;
    if (_2573)
    {
        _2579 = hits[1].cp_idx >= 0;
    }
    else
    {
        _2579 = _2573;
    }
    bool _2586;
    if (_2579)
    {
        _2586 = hits[1].d2 < aa_threshold;
    }
    else
    {
        _2586 = _2579;
    }
    if (_2586)
    {
        int ci0 = hits[0].cp_idx;
        int ci1 = hits[1].cp_idx;
        int param_8 = ci0;
        uint f0 = read_flags(param_8);
        int param_9 = ci1;
        uint f1 = read_flags(param_9);
        highp float _2607;
        if ((f0 & 32u) != 0u)
        {
            int param_10 = ci0;
            int param_11 = ci1;
            _2607 = slot1_t_case(param_10, param_11);
        }
        else
        {
            _2607 = -1.0;
        }
        highp float cp0_t = _2607;
        highp float _2621;
        if ((f1 & 32u) != 0u)
        {
            int param_12 = ci1;
            int param_13 = ci0;
            _2621 = slot1_t_case(param_12, param_13);
        }
        else
        {
            _2621 = -1.0;
        }
        highp float cp1_t = _2621;
        bool _2635 = (f0 & 64u) != 0u;
        bool _2641;
        if (_2635)
        {
            _2641 = (f1 & 64u) != 0u;
        }
        else
        {
            _2641 = _2635;
        }
        bool _2649;
        if (_2641)
        {
            _2649 = (ci0 / 2) == (ci1 / 2);
        }
        else
        {
            _2649 = _2641;
        }
        bool both_x_same = _2649;
        if (cp0_t >= 0.0)
        {
            through_h = 0;
            stem_h = 1;
            t_b_eval = cp0_t;
        }
        else
        {
            if (cp1_t >= 0.0)
            {
                through_h = 1;
                stem_h = 0;
                t_b_eval = cp1_t;
            }
            else
            {
                if (both_x_same)
                {
                    through_h = 0;
                    stem_h = 1;
                    t_b_eval = hits[1].t_branch;
                }
            }
        }
        if (through_h >= 0)
        {
            Hit _2674;
            if (through_h == 0)
            {
                _2674 = hits[0];
            }
            else
            {
                _2674 = hits[1];
            }
            Hit th = _2674;
            highp vec2 param_14 = th.prev_pos;
            highp vec2 param_15 = th.cp_pos;
            highp vec2 param_16 = th.next_pos;
            highp float param_17 = th.t_branch;
            highp vec2 J = beval(param_14, param_15, param_16, param_17);
            highp float pix_half = inv_scale * 0.5;
            bool _2707 = abs(J.x - center.x) > pix_half;
            bool _2719;
            if (!_2707)
            {
                _2719 = abs(J.y - center.y) > pix_half;
            }
            else
            {
                _2719 = _2707;
            }
            if (_2719)
            {
                through_h = -1;
                stem_h = -1;
            }
        }
    }
    highp float _2725;
    if (resolved_h == 0)
    {
        _2725 = hits[0].d2;
    }
    else
    {
        highp float _2733;
        if (resolved_h == 1)
        {
            _2733 = hits[1].d2;
        }
        else
        {
            highp float _2741;
            if (resolved_h == 2)
            {
                _2741 = hits[2].d2;
            }
            else
            {
                _2741 = 10000000000.0;
            }
            _2733 = _2741;
        }
        _2725 = _2733;
    }
    highp float resolved_d2 = _2725;
    bool need_wedge_aa = ((resolved_h >= 0) && (resolved_d2 < aa_threshold)) && (through_h >= 0);
    if (need_wedge_aa)
    {
        Hit _2766;
        if (through_h == 0)
        {
            _2766 = hits[0];
        }
        else
        {
            _2766 = hits[1];
        }
        Hit through_hit = _2766;
        Hit _2778;
        if (stem_h == 0)
        {
            _2778 = hits[0];
        }
        else
        {
            _2778 = hits[1];
        }
        Hit stem_hit = _2778;
        highp vec2 param_18 = through_hit.prev_pos;
        highp vec2 param_19 = through_hit.cp_pos;
        highp vec2 param_20 = through_hit.next_pos;
        highp float param_21 = through_hit.t_branch;
        highp vec2 J_1 = beval(param_18, param_19, param_20, param_21);
        Hit param_22 = through_hit;
        highp vec2 param_23 = J_1;
        highp float param_24 = through_hit.t_branch;
        highp vec2 param_25;
        AaLine _2811 = build_junction_aa_line(param_22, param_23, param_24, param_25);
        highp vec2 tang_a_unit = param_25;
        AaLine line_a = _2811;
        Hit param_26 = stem_hit;
        highp vec2 param_27 = J_1;
        highp float param_28 = t_b_eval;
        highp vec2 param_29;
        AaLine _2822 = build_junction_aa_line(param_26, param_27, param_28, param_29);
        highp vec2 tang_b_unit = param_29;
        AaLine line_b = _2822;
        bool _2833;
        if (line_b.valid)
        {
            _2833 = dot(line_b.normal, tang_a_unit) < 0.0;
        }
        else
        {
            _2833 = line_b.valid;
        }
        if (_2833)
        {
            line_b.normal = -line_b.normal;
        }
        if (line_a.valid && line_b.valid)
        {
            ResolveResult _2851;
            if (through_h == resolved_h)
            {
                _2851 = res;
            }
            else
            {
                Hit param_30 = through_hit;
                highp vec2 param_31 = center;
                _2851 = resolve_hit(param_30, param_31);
            }
            ResolveResult through_res = _2851;
            highp vec3 pos0 = fallback;
            highp vec3 neg0 = fallback;
            highp vec3 pos1 = fallback;
            highp vec3 neg1 = fallback;
            bool flip_res = dot(through_res.opt_normal, line_a.normal) < 0.0;
            highp vec3 _2879;
            if (flip_res)
            {
                _2879 = through_res.neg_side;
            }
            else
            {
                _2879 = through_res.pos_side;
            }
            highp vec3 res_pos = _2879;
            highp vec3 _2890;
            if (flip_res)
            {
                _2890 = through_res.pos_side;
            }
            else
            {
                _2890 = through_res.neg_side;
            }
            highp vec3 res_neg = _2890;
            bool res_in_seg1 = through_hit.t >= through_hit.t_branch;
            if (through_res.resolved)
            {
                if (res_in_seg1)
                {
                    pos1 = res_pos;
                    neg1 = res_neg;
                }
                else
                {
                    pos0 = res_pos;
                    neg0 = res_neg;
                }
            }
            if (!through_hit.is_line)
            {
                Hit other_seg = through_hit;
                highp float _2925;
                if (res_in_seg1)
                {
                    _2925 = through_hit.t_branch * 0.5;
                }
                else
                {
                    _2925 = 0.5 * (through_hit.t_branch + 1.0);
                }
                other_seg.t = _2925;
                Hit param_32 = other_seg;
                highp vec2 param_33 = J_1;
                ResolveResult res_other = resolve_hit(param_32, param_33);
                if (res_other.resolved)
                {
                    bool flip_o = dot(res_other.opt_normal, line_a.normal) < 0.0;
                    highp vec3 _2957;
                    if (flip_o)
                    {
                        _2957 = res_other.neg_side;
                    }
                    else
                    {
                        _2957 = res_other.pos_side;
                    }
                    highp vec3 op = _2957;
                    highp vec3 _2968;
                    if (flip_o)
                    {
                        _2968 = res_other.pos_side;
                    }
                    else
                    {
                        _2968 = res_other.neg_side;
                    }
                    highp vec3 on = _2968;
                    if (res_in_seg1)
                    {
                        pos0 = op;
                        neg0 = on;
                    }
                    else
                    {
                        pos1 = op;
                        neg1 = on;
                    }
                }
                else
                {
                    if (through_res.resolved)
                    {
                        if (res_in_seg1)
                        {
                            pos0 = res_pos;
                            neg0 = res_neg;
                        }
                        else
                        {
                            pos1 = res_pos;
                            neg1 = res_neg;
                        }
                    }
                }
            }
            else
            {
                if (through_res.resolved)
                {
                    pos0 = res_pos;
                    neg0 = res_neg;
                    pos1 = res_pos;
                    neg1 = res_neg;
                }
            }
            highp vec3 param_34 = neg0;
            highp vec3 lut_lin[4];
            lut_lin[0] = srgb_to_linear(param_34);
            highp vec3 param_35 = pos0;
            lut_lin[1] = srgb_to_linear(param_35);
            highp vec3 param_36 = neg1;
            lut_lin[2] = srgb_to_linear(param_36);
            highp vec3 param_37 = pos1;
            lut_lin[3] = srgb_to_linear(param_37);
            highp float pix_h = inv_scale * 0.5;
            highp vec2 corners[4];
            corners[0] = vec2(center.x - pix_h, center.y - pix_h);
            corners[1] = vec2(center.x + pix_h, center.y - pix_h);
            corners[2] = vec2(center.x + pix_h, center.y + pix_h);
            corners[3] = vec2(center.x - pix_h, center.y + pix_h);
            highp vec3 sum_lin = vec3(0.0);
            highp float total_area = 0.0;
            highp float splits[2];
            for (int ei = 0; ei < 4; ei++)
            {
                highp vec2 p = corners[ei];
                highp vec2 q = corners[(ei + 1) & 3];
                highp float sa_p = dot(p - line_a.cpt, line_a.normal);
                highp float sa_q = dot(q - line_a.cpt, line_a.normal);
                highp float sb_p = dot(p - line_b.cpt, line_b.normal);
                highp float sb_q = dot(q - line_b.cpt, line_b.normal);
                splits[0] = 0.0;
                splits[1] = 0.0;
                int nsplit = 0;
                if ((sa_p * sa_q) < 0.0)
                {
                    splits[nsplit] = sa_p / (sa_p - sa_q);
                    nsplit++;
                }
                if ((sb_p * sb_q) < 0.0)
                {
                    splits[nsplit] = sb_p / (sb_p - sb_q);
                    nsplit++;
                }
                bool _3161 = nsplit == 2;
                bool _3169;
                if (_3161)
                {
                    _3169 = splits[0] > splits[1];
                }
                else
                {
                    _3169 = _3161;
                }
                if (_3169)
                {
                    highp float tmp = splits[0];
                    splits[0] = splits[1];
                    splits[1] = tmp;
                }
                highp float t_prev = 0.0;
                highp vec2 u = p;
                for (int k = 0; k < 2; k++)
                {
                    if (k >= nsplit)
                    {
                        break;
                    }
                    highp float t_curr = splits[k];
                    if (t_curr > (t_prev + 9.999999717180685365747194737196e-10))
                    {
                        highp vec2 v = p + ((q - p) * t_curr);
                        highp vec2 m = p + ((q - p) * (0.5 * (t_prev + t_curr)));
                        highp float sa_m = dot(m - line_a.cpt, line_a.normal);
                        highp float sb_m = dot(m - line_b.cpt, line_b.normal);
                        highp vec2 uj = u - J_1;
                        highp vec2 vj = v - J_1;
                        highp float area = abs((uj.x * vj.y) - (uj.y * vj.x)) * 0.5;
                        if (area >= 9.999999717180685365747194737196e-10)
                        {
                            int idx = int(sa_m > 0.0) | ((sb_m > 0.0) ? 2 : 0);
                            sum_lin += (lut_lin[idx] * area);
                            total_area += area;
                        }
                        u = v;
                    }
                    t_prev = t_curr;
                }
                if (t_prev < 1.0)
                {
                    highp vec2 m_1 = p + ((q - p) * (0.5 * (t_prev + 1.0)));
                    highp float sa_m_1 = dot(m_1 - line_a.cpt, line_a.normal);
                    highp float sb_m_1 = dot(m_1 - line_b.cpt, line_b.normal);
                    highp vec2 uj_1 = u - J_1;
                    highp vec2 vj_1 = q - J_1;
                    highp float area_1 = abs((uj_1.x * vj_1.y) - (uj_1.y * vj_1.x)) * 0.5;
                    if (area_1 >= 9.999999717180685365747194737196e-10)
                    {
                        int idx_1 = int(sa_m_1 > 0.0) | ((sb_m_1 > 0.0) ? 2 : 0);
                        sum_lin += (lut_lin[idx_1] * area_1);
                        total_area += area_1;
                    }
                }
            }
            if (total_area > 0.0)
            {
                highp vec3 param_38 = sum_lin / vec3(total_area);
                center_color = linear_to_srgb(param_38);
                wedge_handled = true;
            }
        }
    }
    bool dual_handled = false;
    if (((!wedge_handled) && (resolved_h >= 0)) && (resolved_d2 < aa_threshold))
    {
        Hit _3392;
        if (resolved_h == 0)
        {
            _3392 = hits[0];
        }
        else
        {
            Hit _3400;
            if (resolved_h == 1)
            {
                _3400 = hits[1];
            }
            else
            {
                _3400 = hits[2];
            }
            _3392 = _3400;
        }
        Hit hit_a = _3392;
        int sec_h = -1;
        bool _3418 = ((sec_h < 0) && (0 < num_hits)) && (0 != resolved_h);
        bool _3425;
        if (_3418)
        {
            _3425 = hits[0].d2 < aa_threshold;
        }
        else
        {
            _3425 = _3418;
        }
        bool _3431;
        if (_3425)
        {
            _3431 = hits[0].cp_idx >= 0;
        }
        else
        {
            _3431 = _3425;
        }
        Hit hit_b;
        if (_3431)
        {
            bool _3439 = hit_a.cp_idx == hits[0].cp_idx;
            bool _3448;
            if (!_3439)
            {
                _3448 = hit_a.cp_idx == hits[0].prev_ci;
            }
            else
            {
                _3448 = _3439;
            }
            bool _3457;
            if (!_3448)
            {
                _3457 = hit_a.cp_idx == hits[0].next_ci;
            }
            else
            {
                _3457 = _3448;
            }
            bool _3466;
            if (!_3457)
            {
                _3466 = hits[0].cp_idx == hit_a.prev_ci;
            }
            else
            {
                _3466 = _3457;
            }
            bool _3475;
            if (!_3466)
            {
                _3475 = hits[0].cp_idx == hit_a.next_ci;
            }
            else
            {
                _3475 = _3466;
            }
            bool same_chain = _3475;
            if (!same_chain)
            {
                sec_h = 0;
                hit_b = hits[0];
            }
        }
        bool _3490 = ((sec_h < 0) && (1 < num_hits)) && (1 != resolved_h);
        bool _3497;
        if (_3490)
        {
            _3497 = hits[1].d2 < aa_threshold;
        }
        else
        {
            _3497 = _3490;
        }
        bool _3503;
        if (_3497)
        {
            _3503 = hits[1].cp_idx >= 0;
        }
        else
        {
            _3503 = _3497;
        }
        if (_3503)
        {
            bool _3511 = hit_a.cp_idx == hits[1].cp_idx;
            bool _3520;
            if (!_3511)
            {
                _3520 = hit_a.cp_idx == hits[1].prev_ci;
            }
            else
            {
                _3520 = _3511;
            }
            bool _3529;
            if (!_3520)
            {
                _3529 = hit_a.cp_idx == hits[1].next_ci;
            }
            else
            {
                _3529 = _3520;
            }
            bool _3538;
            if (!_3529)
            {
                _3538 = hits[1].cp_idx == hit_a.prev_ci;
            }
            else
            {
                _3538 = _3529;
            }
            bool _3547;
            if (!_3538)
            {
                _3547 = hits[1].cp_idx == hit_a.next_ci;
            }
            else
            {
                _3547 = _3538;
            }
            bool same_chain_1 = _3547;
            if (!same_chain_1)
            {
                sec_h = 1;
                hit_b = hits[1];
            }
        }
        bool _3561 = ((sec_h < 0) && (2 < num_hits)) && (2 != resolved_h);
        bool _3568;
        if (_3561)
        {
            _3568 = hits[2].d2 < aa_threshold;
        }
        else
        {
            _3568 = _3561;
        }
        bool _3574;
        if (_3568)
        {
            _3574 = hits[2].cp_idx >= 0;
        }
        else
        {
            _3574 = _3568;
        }
        if (_3574)
        {
            bool _3582 = hit_a.cp_idx == hits[2].cp_idx;
            bool _3591;
            if (!_3582)
            {
                _3591 = hit_a.cp_idx == hits[2].prev_ci;
            }
            else
            {
                _3591 = _3582;
            }
            bool _3600;
            if (!_3591)
            {
                _3600 = hit_a.cp_idx == hits[2].next_ci;
            }
            else
            {
                _3600 = _3591;
            }
            bool _3609;
            if (!_3600)
            {
                _3609 = hits[2].cp_idx == hit_a.prev_ci;
            }
            else
            {
                _3609 = _3600;
            }
            bool _3618;
            if (!_3609)
            {
                _3618 = hits[2].cp_idx == hit_a.next_ci;
            }
            else
            {
                _3618 = _3609;
            }
            bool same_chain_2 = _3618;
            if (!same_chain_2)
            {
                sec_h = 2;
                hit_b = hits[2];
            }
        }
        bool _3626 = sec_h >= 0;
        bool _3635;
        if (_3626)
        {
            _3635 = any(notEqual(res.pos_side, res.neg_side));
        }
        else
        {
            _3635 = _3626;
        }
        if (_3635)
        {
            Hit param_39 = hit_b;
            highp vec2 param_40 = center;
            ResolveResult res_b = resolve_hit(param_39, param_40);
            bool _3654;
            if (res_b.resolved)
            {
                _3654 = any(notEqual(res_b.pos_side, res_b.neg_side));
            }
            else
            {
                _3654 = res_b.resolved;
            }
            if (_3654)
            {
                highp vec2 param_41 = hit_a.prev_pos;
                highp vec2 param_42 = hit_a.cp_pos;
                highp vec2 param_43 = hit_a.next_pos;
                highp float param_44 = hit_a.t;
                highp vec2 cpt_a = beval(param_41, param_42, param_43, param_44);
                highp vec2 param_45 = hit_b.prev_pos;
                highp vec2 param_46 = hit_b.cp_pos;
                highp vec2 param_47 = hit_b.next_pos;
                highp float param_48 = hit_b.t;
                highp vec2 cpt_b = beval(param_45, param_46, param_47, param_48);
                highp vec2 na = res.opt_normal;
                highp vec2 nb = res_b.opt_normal;
                highp vec2 delta_ba = cpt_b - cpt_a;
                bool inner_a_pos = dot(delta_ba, na) > 0.0;
                bool inner_b_pos = dot(-delta_ba, nb) > 0.0;
                highp vec3 _3708;
                if (inner_a_pos)
                {
                    _3708 = res.pos_side;
                }
                else
                {
                    _3708 = res.neg_side;
                }
                highp vec3 a_inner = _3708;
                highp vec3 _3719;
                if (inner_b_pos)
                {
                    _3719 = res_b.pos_side;
                }
                else
                {
                    _3719 = res_b.neg_side;
                }
                highp vec3 b_inner = _3719;
                if (all(equal(a_inner, b_inner)))
                {
                    highp float d_a = dot(center - cpt_a, na) / inv_scale;
                    highp float d_b = dot(center - cpt_b, nb) / inv_scale;
                    highp vec2 param_49 = na;
                    highp float param_50 = d_a;
                    highp float fa_pos = line_coverage_pos(param_49, param_50);
                    highp vec2 param_51 = nb;
                    highp float param_52 = d_b;
                    highp float fb_pos = line_coverage_pos(param_51, param_52);
                    highp float _3764;
                    if (inner_a_pos)
                    {
                        _3764 = 1.0 - fa_pos;
                    }
                    else
                    {
                        _3764 = fa_pos;
                    }
                    highp float fa_outer = _3764;
                    highp float _3774;
                    if (inner_b_pos)
                    {
                        _3774 = 1.0 - fb_pos;
                    }
                    else
                    {
                        _3774 = fb_pos;
                    }
                    highp float fb_outer = _3774;
                    if ((fa_outer + fb_outer) <= 1.00010001659393310546875)
                    {
                        highp float fm = max(0.0, (1.0 - fa_outer) - fb_outer);
                        highp vec3 _3797;
                        if (inner_a_pos)
                        {
                            _3797 = res.neg_side;
                        }
                        else
                        {
                            _3797 = res.pos_side;
                        }
                        highp vec3 a_outer = _3797;
                        highp vec3 _3808;
                        if (inner_b_pos)
                        {
                            _3808 = res_b.neg_side;
                        }
                        else
                        {
                            _3808 = res_b.pos_side;
                        }
                        highp vec3 b_outer = _3808;
                        highp vec3 param_53 = a_outer;
                        highp vec3 param_54 = b_outer;
                        highp vec3 param_55 = a_inner;
                        highp vec3 lin = ((srgb_to_linear(param_53) * fa_outer) + (srgb_to_linear(param_54) * fb_outer)) + (srgb_to_linear(param_55) * fm);
                        highp vec3 param_56 = lin;
                        center_color = linear_to_srgb(param_56);
                        dual_handled = true;
                    }
                }
            }
        }
    }
    FragColor = vec4(center_color, 1.0);
}

