#version 300 es
precision highp float;
precision highp int;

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

uniform highp sampler2D FinalPositions;
uniform highp sampler2D CellGraph;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

int IMG_W()
{
    return int(params.OriginalSize.x);
}

int CORNERS_W()
{
    return IMG_W() + 1;
}

int IMG_H()
{
    return int(params.OriginalSize.y);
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
    cx = cp_half % CORNERS_W();
    int cy = cp_half / CORNERS_W();
    cy_slot = (cy * 2) + cp_slot;
}

uint read_flags(int cp_idx)
{
    bool _341 = cp_idx < 0;
    bool _348;
    if (!_341)
    {
        _348 = cp_idx >= NUM_CPS();
    }
    else
    {
        _348 = _341;
    }
    if (_348)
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
    return uint(texelFetch(CellGraph, ivec2(cx, base_row), 0).z + 0.5);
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

highp vec2 read_pos(int cp_idx)
{
    bool _111 = cp_idx < 0;
    bool _118;
    if (!_111)
    {
        _118 = cp_idx >= NUM_CPS();
    }
    else
    {
        _118 = _111;
    }
    if (_118)
    {
        return vec2(0.0);
    }
    int param = cp_idx;
    int param_1;
    int param_2;
    decode_cp(param, param_1, param_2);
    int cx = param_1;
    int cy_slot = param_2;
    return texelFetch(FinalPositions, ivec2(cx, cy_slot), 0).xy;
}

highp vec2 bspline_intersect(highp vec2 a_p0, highp vec2 a_p1, highp vec2 a_p2, highp vec2 b_p0, highp vec2 b_p1, highp vec2 b_p2)
{
    highp vec2 aa = ((a_p0 * 0.5) - a_p1) + (a_p2 * 0.5);
    highp vec2 ba = (-a_p0) + a_p1;
    highp vec2 ca = (a_p0 * 0.5) + (a_p1 * 0.5);
    highp vec2 ab = ((b_p0 * 0.5) - b_p1) + (b_p2 * 0.5);
    highp vec2 bb = (-b_p0) + b_p1;
    highp vec2 cb = (b_p0 * 0.5) + (b_p1 * 0.5);
    highp float t = 0.5;
    highp float s = 0.5;
    for (int iter = 0; iter < 4; iter++)
    {
        highp vec2 fa = (((aa * t) * t) + (ba * t)) + ca;
        highp vec2 fb = (((ab * s) * s) + (bb * s)) + cb;
        highp vec2 f = fa - fb;
        highp vec2 dft = ((aa * 2.0) * t) + ba;
        highp vec2 dfs = -(((ab * 2.0) * s) + bb);
        highp float det = (dft.x * dfs.y) - (dft.y * dfs.x);
        if (abs(det) < 9.9999999600419720025001879548654e-13)
        {
            break;
        }
        highp float dt = ((dfs.y * f.x) - (dfs.x * f.y)) / det;
        highp float ds = (((-dft.y) * f.x) + (dft.x * f.y)) / det;
        t -= dt;
        s -= ds;
    }
    return vec2(clamp(t, 0.0, 1.0), clamp(s, 0.0, 1.0));
}

highp float span_closest_t(highp vec2 p0, highp vec2 p1, highp vec2 p2, highp vec2 pt)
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
            highp float disc = (c1 * c1) - ((4.0 * c2) * c0);
            if (disc >= 0.0)
            {
                highp float sq = sqrt(disc);
                highp float qq = (-0.5) * (c1 + (sign(c1) * sq));
                highp float t1 = qq / c2;
                highp float t2 = c0 / qq;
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
                highp float t1_1 = (-c0) / c1;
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
        highp float disc_1 = ((q * q) / 4.0) + (((p * p) * p) / 27.0);
        if (disc_1 > 9.9999999600419720025001879548654e-13)
        {
            highp float sq_1 = sqrt(disc_1);
            highp float hq = (-q) * 0.5;
            highp float u1 = sign(hq + sq_1) * pow(abs(hq + sq_1), 0.3333333432674407958984375);
            highp float u2 = sign(hq - sq_1) * pow(abs(hq - sq_1), 0.3333333432674407958984375);
            highp float t1_2 = (u1 + u2) + shift;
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
            highp float r = sqrt(max((((-p) * p) * p) / 27.0, 0.0));
            highp float _772;
            if (r < 1.0000000036274937255387218471014e-15)
            {
                _772 = 0.0;
            }
            else
            {
                _772 = acos(clamp((-q) / (2.0 * r), -1.0, 1.0));
            }
            highp float phi = _772;
            highp float cube_r = (2.0 * sign(r)) * pow(abs(r), 0.3333333432674407958984375);
            for (int k = 0; k < 3; k++)
            {
                highp float angle = (phi + (6.283185482025146484375 * float(k))) / 3.0;
                highp float t1_3 = (cube_r * cos(angle)) + shift;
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
    return best_t;
}

void main()
{
    ivec2 opos = ivec2(vTexCoord * params.OutputSize.xy);
    int which_pos = opos.x % 3;
    int cx = opos.x / 3;
    int cy_slot = opos.y;
    bool _879 = cx >= CORNERS_W();
    bool _887;
    if (!_879)
    {
        _887 = cy_slot >= (CORNERS_H() * 2);
    }
    else
    {
        _887 = _879;
    }
    if (_887)
    {
        FragColor = vec4(0.0);
        return;
    }
    int cy = cy_slot / 2;
    int slot = cy_slot & 1;
    int ci = (((cy * CORNERS_W()) + cx) * 2) + slot;
    int param = ci;
    uint flag = read_flags(param);
    if (flag == 0u)
    {
        FragColor = vec4(0.0);
        return;
    }
    int base_row = cy_slot * 3;
    highp vec4 param_1 = texelFetch(CellGraph, ivec2(cx, base_row + 1), 0);
    int prev_ci = decode_neighbor(param_1);
    highp vec4 param_2 = texelFetch(CellGraph, ivec2(cx, base_row + 2), 0);
    int next_ci = decode_neighbor(param_2);
    if ((prev_ci < 0) && (next_ci < 0))
    {
        FragColor = vec4(0.0);
        return;
    }
    bool i_am_endpoint = (prev_ci < 0) || (next_ci < 0);
    bool two_cp_chain = false;
    if (i_am_endpoint)
    {
        int other = (prev_ci < 0) ? next_ci : prev_ci;
        int param_3 = other;
        bool other_is_end = (read_flags(param_3) & 128u) != 0u;
        if ((!other_is_end) || (ci > other))
        {
            FragColor = vec4(0.0);
            return;
        }
        two_cp_chain = true;
    }
    int param_4 = ci;
    highp vec2 cp_real = read_pos(param_4);
    highp vec2 _992;
    if (prev_ci >= 0)
    {
        int param_5 = prev_ci;
        _992 = read_pos(param_5);
    }
    else
    {
        _992 = cp_real;
    }
    highp vec2 prev_pos = _992;
    highp vec2 _1004;
    if (next_ci >= 0)
    {
        int param_6 = next_ci;
        _1004 = read_pos(param_6);
    }
    else
    {
        _1004 = cp_real;
    }
    highp vec2 next_pos = _1004;
    bool _1015 = prev_ci >= 0;
    bool _1023;
    if (_1015)
    {
        int param_7 = prev_ci;
        _1023 = (read_flags(param_7) & 128u) != 0u;
    }
    else
    {
        _1023 = _1015;
    }
    bool prev_is_end = _1023;
    bool _1026 = next_ci >= 0;
    bool _1034;
    if (_1026)
    {
        int param_8 = next_ci;
        _1034 = (read_flags(param_8) & 128u) != 0u;
    }
    else
    {
        _1034 = _1026;
    }
    bool next_is_end = _1034;
    highp vec2 pp;
    highp vec2 cp;
    highp vec2 np;
    if (two_cp_chain)
    {
        int other_1 = (prev_ci < 0) ? next_ci : prev_ci;
        int param_9 = other_1;
        highp vec2 other_pos = read_pos(param_9);
        bvec2 _1054 = bvec2(prev_ci < 0);
        highp vec2 a0 = vec2(_1054.x ? cp_real.x : other_pos.x, _1054.y ? cp_real.y : other_pos.y);
        bvec2 _1061 = bvec2(next_ci < 0);
        highp vec2 a1 = vec2(_1061.x ? cp_real.x : other_pos.x, _1061.y ? cp_real.y : other_pos.y);
        pp = (a0 * 1.5) - (a1 * 0.5);
        cp = (a0 + a1) * 0.5;
        np = (a1 * 1.5) - (a0 * 0.5);
    }
    else
    {
        cp = cp_real;
        highp vec2 _1084;
        if (prev_is_end)
        {
            _1084 = (prev_pos * 2.0) - cp;
        }
        else
        {
            _1084 = prev_pos;
        }
        pp = _1084;
        highp vec2 _1095;
        if (next_is_end)
        {
            _1095 = (next_pos * 2.0) - cp;
        }
        else
        {
            _1095 = next_pos;
        }
        np = _1095;
    }
    highp float t_branch;
    if ((flag & 64u) != 0u)
    {
        int p_base_row = (cy_slot ^ 1) * 3;
        highp vec4 param_10 = texelFetch(CellGraph, ivec2(cx, p_base_row + 1), 0);
        int p_prev = decode_neighbor(param_10);
        highp vec4 param_11 = texelFetch(CellGraph, ivec2(cx, p_base_row + 2), 0);
        int p_next = decode_neighbor(param_11);
        int n_idx;
        int s_idx;
        int e_idx;
        int w_idx;
        if (slot == 0)
        {
            n_idx = prev_ci;
            s_idx = next_ci;
            e_idx = p_prev;
            w_idx = p_next;
        }
        else
        {
            n_idx = p_prev;
            s_idx = p_next;
            e_idx = prev_ci;
            w_idx = next_ci;
        }
        if ((((n_idx >= 0) && (s_idx >= 0)) && (e_idx >= 0)) && (w_idx >= 0))
        {
            int param_12 = n_idx;
            highp vec2 n_pos = read_pos(param_12);
            int param_13 = s_idx;
            highp vec2 s_pos = read_pos(param_13);
            int param_14 = e_idx;
            highp vec2 e_pos = read_pos(param_14);
            int param_15 = w_idx;
            highp vec2 w_pos = read_pos(param_15);
            int param_16 = n_idx;
            bool n_is_end = (read_flags(param_16) & 128u) != 0u;
            int param_17 = s_idx;
            bool s_is_end = (read_flags(param_17) & 128u) != 0u;
            int param_18 = e_idx;
            bool e_is_end = (read_flags(param_18) & 128u) != 0u;
            int param_19 = w_idx;
            bool w_is_end = (read_flags(param_19) & 128u) != 0u;
            highp vec2 _1207;
            if (n_is_end)
            {
                _1207 = (n_pos * 2.0) - cp_real;
            }
            else
            {
                _1207 = n_pos;
            }
            highp vec2 n_in = _1207;
            highp vec2 _1219;
            if (s_is_end)
            {
                _1219 = (s_pos * 2.0) - cp_real;
            }
            else
            {
                _1219 = s_pos;
            }
            highp vec2 s_in = _1219;
            highp vec2 _1231;
            if (e_is_end)
            {
                _1231 = (e_pos * 2.0) - cp_real;
            }
            else
            {
                _1231 = e_pos;
            }
            highp vec2 e_in = _1231;
            highp vec2 _1243;
            if (w_is_end)
            {
                _1243 = (w_pos * 2.0) - cp_real;
            }
            else
            {
                _1243 = w_pos;
            }
            highp vec2 w_in = _1243;
            highp vec2 param_20 = n_in;
            highp vec2 param_21 = cp_real;
            highp vec2 param_22 = s_in;
            highp vec2 param_23 = e_in;
            highp vec2 param_24 = cp_real;
            highp vec2 param_25 = w_in;
            highp vec2 t_pair = bspline_intersect(param_20, param_21, param_22, param_23, param_24, param_25);
            highp float _1270;
            if (slot == 0)
            {
                _1270 = t_pair.x;
            }
            else
            {
                _1270 = t_pair.y;
            }
            t_branch = _1270;
        }
        else
        {
            t_branch = 0.5;
        }
    }
    else
    {
        if (two_cp_chain)
        {
            t_branch = 0.5;
        }
        else
        {
            if (prev_is_end || next_is_end)
            {
                highp vec2 interior_mid = ((pp * 0.125) + (cp * 0.75)) + (np * 0.125);
                highp vec2 param_26 = pp;
                highp vec2 param_27 = cp;
                highp vec2 param_28 = np;
                highp vec2 param_29 = interior_mid;
                t_branch = span_closest_t(param_26, param_27, param_28, param_29);
            }
            else
            {
                t_branch = 0.5;
            }
        }
    }
    highp float validity = two_cp_chain ? 2.0 : 1.0;
    highp float _1317;
    if (prev_ci < 0)
    {
        _1317 = -1.0;
    }
    else
    {
        _1317 = float(prev_ci);
    }
    highp float prev_ci_f = _1317;
    highp float _1327;
    if (next_ci < 0)
    {
        _1327 = -1.0;
    }
    else
    {
        _1327 = float(next_ci);
    }
    highp float next_ci_f = _1327;
    highp vec4 out_texel;
    if (which_pos == 0)
    {
        out_texel = vec4(pp.x, pp.y, prev_ci_f, 0.0);
    }
    else
    {
        if (which_pos == 1)
        {
            out_texel = vec4(cp.x, cp.y, t_branch, validity);
        }
        else
        {
            out_texel = vec4(np.x, np.y, next_ci_f, 0.0);
        }
    }
    FragColor = out_texel;
}

