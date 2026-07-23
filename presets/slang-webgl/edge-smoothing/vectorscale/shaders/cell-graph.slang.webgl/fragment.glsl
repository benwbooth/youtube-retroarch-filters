#version 300 es
precision highp float;
precision highp int;

struct CPData
{
    highp vec2 pos;
    int prev;
    int next;
    uint flag;
    int prev_dir;
    int next_dir;
};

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
};

uniform Push params;

uniform highp sampler2D Source;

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

CPData make_inactive()
{
    return CPData(vec2(0.0), -1, -1, 0u, -1, -1);
}

int cp_base(int cx, int cy)
{
    bool _566 = (cx < 0) || (cy < 0);
    bool _573;
    if (!_566)
    {
        _573 = cx >= CORNERS_W();
    }
    else
    {
        _573 = _566;
    }
    bool _580;
    if (!_573)
    {
        _580 = cy >= CORNERS_H();
    }
    else
    {
        _580 = _573;
    }
    if (_580)
    {
        return -1;
    }
    return ((cy * CORNERS_W()) + cx) * 2;
}

uint g(int gx, int gy)
{
    bool _132 = (gx < 0) || (gy < 0);
    bool _141;
    if (!_132)
    {
        _141 = gx >= (IMG_W() * 2);
    }
    else
    {
        _141 = _132;
    }
    bool _149;
    if (!_141)
    {
        _149 = gy >= (IMG_H() * 2);
    }
    else
    {
        _149 = _141;
    }
    if (_149)
    {
        return 0u;
    }
    highp vec4 val = texelFetch(Source, ivec2(gx, gy), 0);
    return uint(val.x + 0.5);
}

bool similar(int px0, int py0, int px1, int py1)
{
    int dx = px1 - px0;
    int dy = py1 - py0;
    int gx = (2 * px0) + 1;
    int gy = (2 * py0) + 1;
    if ((dx == 1) && (dy == 0))
    {
        int param = gx + 1;
        int param_1 = gy;
        return g(param, param_1) != 0u;
    }
    if ((dx == (-1)) && (dy == 0))
    {
        int param_2 = gx - 1;
        int param_3 = gy;
        return g(param_2, param_3) != 0u;
    }
    if ((dx == 0) && (dy == 1))
    {
        int param_4 = gx;
        int param_5 = gy + 1;
        return g(param_4, param_5) != 0u;
    }
    if ((dx == 0) && (dy == (-1)))
    {
        int param_6 = gx;
        int param_7 = gy - 1;
        return g(param_6, param_7) != 0u;
    }
    return false;
}

uint px_color(inout int px, inout int py)
{
    px = clamp(px, 0, IMG_W() - 1);
    py = clamp(py, 0, IMG_H() - 1);
    int gx = (2 * px) + 1;
    int gy = (2 * py) + 1;
    highp vec4 c = texelFetch(Source, ivec2(gx, gy), 0);
    uint r = uint((c.x * 255.0) + 0.5);
    uint g_ = uint((c.y * 255.0) + 0.5);
    uint b = uint((c.z * 255.0) + 0.5);
    return ((r << 16u) | (g_ << 8u)) | b;
}

void bnd_colors(int cx, int cy, int dir, out uint ca, out uint cb)
{
    if (dir == 0)
    {
        int param = cx - 1;
        int param_1 = cy - 1;
        uint _238 = px_color(param, param_1);
        ca = _238;
        int param_2 = cx;
        int param_3 = cy - 1;
        uint _244 = px_color(param_2, param_3);
        cb = _244;
    }
    else
    {
        if (dir == 1)
        {
            int param_4 = cx;
            int param_5 = cy - 1;
            uint _255 = px_color(param_4, param_5);
            ca = _255;
            int param_6 = cx;
            int param_7 = cy;
            uint _260 = px_color(param_6, param_7);
            cb = _260;
        }
        else
        {
            if (dir == 2)
            {
                int param_8 = cx;
                int param_9 = cy;
                uint _270 = px_color(param_8, param_9);
                ca = _270;
                int param_10 = cx - 1;
                int param_11 = cy;
                uint _276 = px_color(param_10, param_11);
                cb = _276;
            }
            else
            {
                int param_12 = cx - 1;
                int param_13 = cy;
                uint _283 = px_color(param_12, param_13);
                ca = _283;
                int param_14 = cx - 1;
                int param_15 = cy - 1;
                uint _290 = px_color(param_14, param_15);
                cb = _290;
            }
        }
    }
}

bool is_shading_edge(uint ca, uint cb)
{
    if (ca == cb)
    {
        return true;
    }
    highp float dr = float(int((ca >> 16u) & 255u) - int((cb >> 16u) & 255u));
    highp float dg = float(int((ca >> 8u) & 255u) - int((cb >> 8u) & 255u));
    highp float db = float(int(ca & 255u) - int(cb & 255u));
    highp float dy = (((0.2989999949932098388671875 * dr) + (0.58700001239776611328125 * dg)) + (0.114000000059604644775390625 * db)) / 255.0;
    highp float du = 0.4930000007152557373046875 * ((db / 255.0) - dy);
    highp float dv = 0.87699997425079345703125 * ((dr / 255.0) - dy);
    highp float threshold = 0.3921568691730499267578125;
    return (((dy * dy) + (du * du)) + (dv * dv)) <= (threshold * threshold);
}

void select_tjunction_pair(int cx, int cy, int d0, int d1, int d2, out int pair0, out int pair1)
{
    int param = cx;
    int param_1 = cy;
    int param_2 = d0;
    uint param_3;
    uint param_4;
    bnd_colors(param, param_1, param_2, param_3, param_4);
    uint ca0 = param_3;
    uint cb0 = param_4;
    int param_5 = cx;
    int param_6 = cy;
    int param_7 = d1;
    uint param_8;
    uint param_9;
    bnd_colors(param_5, param_6, param_7, param_8, param_9);
    uint ca1 = param_8;
    uint cb1 = param_9;
    int param_10 = cx;
    int param_11 = cy;
    int param_12 = d2;
    uint param_13;
    uint param_14;
    bnd_colors(param_10, param_11, param_12, param_13, param_14);
    uint ca2 = param_13;
    uint cb2 = param_14;
    uint param_15 = ca0;
    uint param_16 = cb0;
    bool s0 = is_shading_edge(param_15, param_16);
    uint param_17 = ca1;
    uint param_18 = cb1;
    bool s1 = is_shading_edge(param_17, param_18);
    uint param_19 = ca2;
    uint param_20 = cb2;
    bool s2 = is_shading_edge(param_19, param_20);
    int shading_count = (int(s0) + int(s1)) + int(s2);
    if (shading_count == 1)
    {
        if (s0)
        {
            pair0 = d1;
            pair1 = d2;
        }
        else
        {
            if (s1)
            {
                pair0 = d0;
                pair1 = d2;
            }
            else
            {
                pair0 = d0;
                pair1 = d1;
            }
        }
        return;
    }
    if ((d0 ^ d2) == 2)
    {
        pair0 = d0;
        pair1 = d2;
    }
    else
    {
        if ((d0 ^ d1) == 2)
        {
            pair0 = d0;
            pair1 = d1;
        }
        else
        {
            pair0 = d1;
            pair1 = d2;
        }
    }
}

int nbr_cp_idx(int cx, int cy, int from_dir)
{
    int param = cx;
    int param_1 = cy;
    int base = cp_base(param, param_1);
    if (base < 0)
    {
        return -1;
    }
    bool _607 = (cx <= 0) || (cy <= 0);
    bool _614;
    if (!_607)
    {
        _614 = cx >= IMG_W();
    }
    else
    {
        _614 = _607;
    }
    bool _621;
    if (!_614)
    {
        _621 = cy >= IMG_H();
    }
    else
    {
        _621 = _614;
    }
    if (_621)
    {
        return base;
    }
    int param_2 = 2 * cx;
    int param_3 = 2 * cy;
    uint diag = g(param_2, param_3);
    bool _637 = (diag & 1u) != 0u;
    bool _643;
    if (_637)
    {
        _643 = (diag & 2u) == 0u;
    }
    else
    {
        _643 = _637;
    }
    bool is_ullr = _643;
    bool _647 = (diag & 2u) != 0u;
    bool _653;
    if (_647)
    {
        _653 = (diag & 1u) == 0u;
    }
    else
    {
        _653 = _647;
    }
    bool is_llur = _653;
    if ((!is_ullr) && (!is_llur))
    {
        int param_4 = 2 * cx;
        int param_5 = (2 * cy) - 1;
        bool t_bnd_n = g(param_4, param_5) == 0u;
        int param_6 = (2 * cx) + 1;
        int param_7 = 2 * cy;
        bool t_bnd_e = g(param_6, param_7) == 0u;
        int param_8 = 2 * cx;
        int param_9 = (2 * cy) + 1;
        bool t_bnd_s = g(param_8, param_9) == 0u;
        int param_10 = (2 * cx) - 1;
        int param_11 = 2 * cy;
        bool t_bnd_w = g(param_10, param_11) == 0u;
        uint t_count = ((uint(t_bnd_n) + uint(t_bnd_e)) + uint(t_bnd_s)) + uint(t_bnd_w);
        if (t_count == 4u)
        {
            int target_side = from_dir ^ 2;
            if ((target_side != 0) && (target_side != 2))
            {
                return base + 1;
            }
        }
        else
        {
            if (t_count == 3u)
            {
                int di = 0;
                int dirs[3];
                if (t_bnd_n)
                {
                    int _744 = di;
                    di = _744 + 1;
                    dirs[_744] = 0;
                }
                if (t_bnd_e)
                {
                    int _750 = di;
                    di = _750 + 1;
                    dirs[_750] = 1;
                }
                if (t_bnd_s)
                {
                    int _756 = di;
                    di = _756 + 1;
                    dirs[_756] = 2;
                }
                if (t_bnd_w)
                {
                    int _762 = di;
                    di = _762 + 1;
                    dirs[_762] = 3;
                }
                int param_12 = cx;
                int param_13 = cy;
                int param_14 = dirs[0];
                int param_15 = dirs[1];
                int param_16 = dirs[2];
                int param_17;
                int param_18;
                select_tjunction_pair(param_12, param_13, param_14, param_15, param_16, param_17, param_18);
                int pair0 = param_17;
                int pair1 = param_18;
                int target_side_1 = from_dir ^ 2;
                if ((target_side_1 != pair0) && (target_side_1 != pair1))
                {
                    return base + 1;
                }
            }
        }
        return base;
    }
    int slot = 0;
    if (from_dir == 0)
    {
        if (is_llur)
        {
            slot = 1;
        }
    }
    else
    {
        if (from_dir == 2)
        {
            if (is_ullr)
            {
                slot = 1;
            }
        }
        else
        {
            if (from_dir == 3)
            {
                slot = 1;
            }
        }
    }
    return base + slot;
}

highp vec2 neighbor_cp_pos(int cx, int cy, int from_dir)
{
    highp vec2 base_pos = vec2(float(cx), float(cy));
    bool _839 = (cx <= 0) || (cy <= 0);
    bool _846;
    if (!_839)
    {
        _846 = cx >= IMG_W();
    }
    else
    {
        _846 = _839;
    }
    bool _853;
    if (!_846)
    {
        _853 = cy >= IMG_H();
    }
    else
    {
        _853 = _846;
    }
    if (_853)
    {
        return base_pos;
    }
    int param = 2 * cx;
    int param_1 = 2 * cy;
    uint diag = g(param, param_1);
    bool _869 = (diag & 1u) != 0u;
    bool _875;
    if (_869)
    {
        _875 = (diag & 2u) == 0u;
    }
    else
    {
        _875 = _869;
    }
    bool is_ullr = _875;
    bool _879 = (diag & 2u) != 0u;
    bool _885;
    if (_879)
    {
        _885 = (diag & 1u) == 0u;
    }
    else
    {
        _885 = _879;
    }
    bool is_llur = _885;
    if ((!is_ullr) && (!is_llur))
    {
        return base_pos;
    }
    int slot = 0;
    if (from_dir == 0)
    {
        if (is_llur)
        {
            slot = 1;
        }
    }
    else
    {
        if (from_dir == 2)
        {
            if (is_ullr)
            {
                slot = 1;
            }
        }
        else
        {
            if (from_dir == 3)
            {
                slot = 1;
            }
        }
    }
    if (is_ullr)
    {
        highp vec2 _921;
        if (slot == 0)
        {
            _921 = base_pos + vec2(-0.25, 0.25);
        }
        else
        {
            _921 = base_pos + vec2(0.25, -0.25);
        }
        return _921;
    }
    else
    {
        highp vec2 _938;
        if (slot == 0)
        {
            _938 = base_pos + vec2(-0.25);
        }
        else
        {
            _938 = base_pos + vec2(0.25);
        }
        return _938;
    }
}

bool checkForCorner(highp vec2 v1, highp vec2 v2)
{
    highp float len1 = length(v1);
    highp float len2 = length(v2);
    if ((len1 < 9.9999999747524270787835121154785e-07) || (len2 < 9.9999999747524270787835121154785e-07))
    {
        return false;
    }
    highp float dp = dot(v1, v2) / (len1 * len2);
    if ((dp > (-0.00999999977648258209228515625)) && (dp < 0.00999999977648258209228515625))
    {
        return true;
    }
    if ((dp > (-0.7200000286102294921875)) && (dp < (-0.689999997615814208984375)))
    {
        return true;
    }
    if ((dp > (-0.3300000131130218505859375)) && (dp < (-0.300000011920928955078125)))
    {
        return true;
    }
    return false;
}

void compute_corner(int cx, int cy, out CPData slot0, out CPData slot1)
{
    slot0 = make_inactive();
    slot1 = make_inactive();
    int param = cx;
    int param_1 = cy;
    int base = cp_base(param, param_1);
    if (base < 0)
    {
        return;
    }
    bool _1059 = (cx > 0) && (cy > 0);
    bool _1065;
    if (_1059)
    {
        _1065 = cx < IMG_W();
    }
    else
    {
        _1065 = _1059;
    }
    bool _1071;
    if (_1065)
    {
        _1071 = cy < IMG_H();
    }
    else
    {
        _1071 = _1065;
    }
    bool is_interior = _1071;
    if (!is_interior)
    {
        bool has_boundary = false;
        bool _1081 = (cy == 0) && (cx > 0);
        bool _1087;
        if (_1081)
        {
            _1087 = cx < IMG_W();
        }
        else
        {
            _1087 = _1081;
        }
        if (_1087)
        {
            int param_2 = cx - 1;
            int param_3 = 0;
            int param_4 = cx;
            int param_5 = 0;
            has_boundary = !similar(param_2, param_3, param_4, param_5);
        }
        bool _1104 = (cy == IMG_H()) && (cx > 0);
        bool _1110;
        if (_1104)
        {
            _1110 = cx < IMG_W();
        }
        else
        {
            _1110 = _1104;
        }
        if (_1110)
        {
            bool _1130;
            if (!has_boundary)
            {
                int param_6 = cx - 1;
                int param_7 = IMG_H() - 1;
                int param_8 = cx;
                int param_9 = IMG_H() - 1;
                _1130 = !similar(param_6, param_7, param_8, param_9);
            }
            else
            {
                _1130 = has_boundary;
            }
            has_boundary = _1130;
        }
        bool _1135 = (cx == 0) && (cy > 0);
        bool _1141;
        if (_1135)
        {
            _1141 = cy < IMG_H();
        }
        else
        {
            _1141 = _1135;
        }
        if (_1141)
        {
            bool _1157;
            if (!has_boundary)
            {
                int param_10 = 0;
                int param_11 = cy - 1;
                int param_12 = 0;
                int param_13 = cy;
                _1157 = !similar(param_10, param_11, param_12, param_13);
            }
            else
            {
                _1157 = has_boundary;
            }
            has_boundary = _1157;
        }
        bool _1163 = (cx == IMG_W()) && (cy > 0);
        bool _1169;
        if (_1163)
        {
            _1169 = cy < IMG_H();
        }
        else
        {
            _1169 = _1163;
        }
        if (_1169)
        {
            bool _1189;
            if (!has_boundary)
            {
                int param_14 = IMG_W() - 1;
                int param_15 = cy - 1;
                int param_16 = IMG_W() - 1;
                int param_17 = cy;
                _1189 = !similar(param_14, param_15, param_16, param_17);
            }
            else
            {
                _1189 = has_boundary;
            }
            has_boundary = _1189;
        }
        if (has_boundary)
        {
            int nbr = -1;
            int our_dir = -1;
            if (cy == IMG_H())
            {
                int param_18 = cx;
                int param_19 = cy - 1;
                int param_20 = 0;
                nbr = nbr_cp_idx(param_18, param_19, param_20);
                our_dir = 0;
            }
            else
            {
                if (cy == 0)
                {
                    int param_21 = cx;
                    int param_22 = cy + 1;
                    int param_23 = 2;
                    nbr = nbr_cp_idx(param_21, param_22, param_23);
                    our_dir = 2;
                }
                else
                {
                    if (cx == IMG_W())
                    {
                        int param_24 = cx - 1;
                        int param_25 = cy;
                        int param_26 = 3;
                        nbr = nbr_cp_idx(param_24, param_25, param_26);
                        our_dir = 3;
                    }
                    else
                    {
                        if (cx == 0)
                        {
                            int param_27 = cx + 1;
                            int param_28 = cy;
                            int param_29 = 1;
                            nbr = nbr_cp_idx(param_27, param_28, param_29);
                            our_dir = 1;
                        }
                    }
                }
            }
            slot0.pos = vec2(float(cx), float(cy));
            slot0.flag = 1u;
            slot0.next = nbr;
            slot0.next_dir = our_dir;
        }
        return;
    }
    int param_30 = 2 * cx;
    int param_31 = 2 * cy;
    uint diag = g(param_30, param_31);
    bool has_main = (diag & 1u) != 0u;
    bool has_anti = (diag & 2u) != 0u;
    int param_32 = cx - 1;
    int param_33 = cy - 1;
    int param_34 = cx;
    int param_35 = cy - 1;
    bool bnd_n = !similar(param_32, param_33, param_34, param_35);
    int param_36 = cx;
    int param_37 = cy - 1;
    int param_38 = cx;
    int param_39 = cy;
    bool bnd_e = !similar(param_36, param_37, param_38, param_39);
    int param_40 = cx - 1;
    int param_41 = cy;
    int param_42 = cx;
    int param_43 = cy;
    bool bnd_s = !similar(param_40, param_41, param_42, param_43);
    int param_44 = cx - 1;
    int param_45 = cy - 1;
    int param_46 = cx - 1;
    int param_47 = cy;
    bool bnd_w = !similar(param_44, param_45, param_46, param_47);
    uint bnd_count = ((uint(bnd_n) + uint(bnd_e)) + uint(bnd_s)) + uint(bnd_w);
    if (bnd_count == 0u)
    {
        return;
    }
    if (has_main && (!has_anti))
    {
        bool cp0_has_s = bnd_s;
        bool cp0_has_w = bnd_w;
        bool cp1_has_n = bnd_n;
        bool cp1_has_e = bnd_e;
        bool cp0_alive = cp0_has_s || cp0_has_w;
        bool cp1_alive = cp1_has_n || cp1_has_e;
        if (cp0_alive)
        {
            highp vec2 p0 = vec2(float(cx) - 0.25, float(cy) + 0.25);
            int _1377;
            if (cp0_has_s)
            {
                int param_48 = cx;
                int param_49 = cy + 1;
                int param_50 = 2;
                _1377 = nbr_cp_idx(param_48, param_49, param_50);
            }
            else
            {
                _1377 = -1;
            }
            int prev0 = _1377;
            int _1391;
            if (cp0_has_w)
            {
                int param_51 = cx - 1;
                int param_52 = cy;
                int param_53 = 3;
                _1391 = nbr_cp_idx(param_51, param_52, param_53);
            }
            else
            {
                _1391 = -1;
            }
            int next0 = _1391;
            bool cp0_junction = !(cp0_has_s && cp0_has_w);
            uint cp0_flag = cp0_junction ? 1u : 2u;
            if (!cp0_junction)
            {
                int param_54 = cx;
                int param_55 = cy + 1;
                int param_56 = 2;
                highp vec2 s_pos = neighbor_cp_pos(param_54, param_55, param_56);
                int param_57 = cx - 1;
                int param_58 = cy;
                int param_59 = 3;
                highp vec2 w_pos = neighbor_cp_pos(param_57, param_58, param_59);
                highp vec2 param_60 = s_pos - p0;
                highp vec2 param_61 = w_pos - p0;
                if (checkForCorner(param_60, param_61))
                {
                    cp0_flag |= 16u;
                }
            }
            int d_prev = cp0_has_s ? 2 : (-1);
            int d_next = cp0_has_w ? 3 : (-1);
            slot0 = CPData(p0, prev0, next0, cp0_flag, d_prev, d_next);
        }
        if (cp1_alive)
        {
            highp vec2 p1 = vec2(float(cx) + 0.25, float(cy) - 0.25);
            int _1470;
            if (cp1_has_n)
            {
                int param_62 = cx;
                int param_63 = cy - 1;
                int param_64 = 0;
                _1470 = nbr_cp_idx(param_62, param_63, param_64);
            }
            else
            {
                _1470 = -1;
            }
            int prev1 = _1470;
            int _1484;
            if (cp1_has_e)
            {
                int param_65 = cx + 1;
                int param_66 = cy;
                int param_67 = 1;
                _1484 = nbr_cp_idx(param_65, param_66, param_67);
            }
            else
            {
                _1484 = -1;
            }
            int next1 = _1484;
            bool cp1_junction = !(cp1_has_n && cp1_has_e);
            uint cp1_flag = cp1_junction ? 1u : 2u;
            if (!cp1_junction)
            {
                int param_68 = cx;
                int param_69 = cy - 1;
                int param_70 = 0;
                highp vec2 n_pos = neighbor_cp_pos(param_68, param_69, param_70);
                int param_71 = cx + 1;
                int param_72 = cy;
                int param_73 = 1;
                highp vec2 e_pos = neighbor_cp_pos(param_71, param_72, param_73);
                highp vec2 param_74 = n_pos - p1;
                highp vec2 param_75 = e_pos - p1;
                if (checkForCorner(param_74, param_75))
                {
                    cp1_flag |= 16u;
                }
            }
            int d_prev_1 = cp1_has_n ? 0 : (-1);
            int d_next_1 = cp1_has_e ? 1 : (-1);
            slot1 = CPData(p1, prev1, next1, cp1_flag, d_prev_1, d_next_1);
        }
        return;
    }
    if (has_anti && (!has_main))
    {
        bool cp0_has_n = bnd_n;
        bool cp0_has_w_1 = bnd_w;
        bool cp1_has_s = bnd_s;
        bool cp1_has_e_1 = bnd_e;
        bool cp0_alive_1 = cp0_has_n || cp0_has_w_1;
        bool cp1_alive_1 = cp1_has_s || cp1_has_e_1;
        if (cp0_alive_1)
        {
            highp vec2 p0_1 = vec2(float(cx) - 0.25, float(cy) - 0.25);
            int _1586;
            if (cp0_has_n)
            {
                int param_76 = cx;
                int param_77 = cy - 1;
                int param_78 = 0;
                _1586 = nbr_cp_idx(param_76, param_77, param_78);
            }
            else
            {
                _1586 = -1;
            }
            int prev0_1 = _1586;
            int _1600;
            if (cp0_has_w_1)
            {
                int param_79 = cx - 1;
                int param_80 = cy;
                int param_81 = 3;
                _1600 = nbr_cp_idx(param_79, param_80, param_81);
            }
            else
            {
                _1600 = -1;
            }
            int next0_1 = _1600;
            bool cp0_junction_1 = !(cp0_has_n && cp0_has_w_1);
            uint cp0_flag_1 = cp0_junction_1 ? 1u : 2u;
            if (!cp0_junction_1)
            {
                int param_82 = cx;
                int param_83 = cy - 1;
                int param_84 = 0;
                highp vec2 n_pos_1 = neighbor_cp_pos(param_82, param_83, param_84);
                int param_85 = cx - 1;
                int param_86 = cy;
                int param_87 = 3;
                highp vec2 w_pos_1 = neighbor_cp_pos(param_85, param_86, param_87);
                highp vec2 param_88 = n_pos_1 - p0_1;
                highp vec2 param_89 = w_pos_1 - p0_1;
                if (checkForCorner(param_88, param_89))
                {
                    cp0_flag_1 |= 16u;
                }
            }
            int d_prev_2 = cp0_has_n ? 0 : (-1);
            int d_next_2 = cp0_has_w_1 ? 3 : (-1);
            slot0 = CPData(p0_1, prev0_1, next0_1, cp0_flag_1, d_prev_2, d_next_2);
        }
        if (cp1_alive_1)
        {
            highp vec2 p1_1 = vec2(float(cx) + 0.25, float(cy) + 0.25);
            int _1679;
            if (cp1_has_s)
            {
                int param_90 = cx;
                int param_91 = cy + 1;
                int param_92 = 2;
                _1679 = nbr_cp_idx(param_90, param_91, param_92);
            }
            else
            {
                _1679 = -1;
            }
            int prev1_1 = _1679;
            int _1693;
            if (cp1_has_e_1)
            {
                int param_93 = cx + 1;
                int param_94 = cy;
                int param_95 = 1;
                _1693 = nbr_cp_idx(param_93, param_94, param_95);
            }
            else
            {
                _1693 = -1;
            }
            int next1_1 = _1693;
            bool cp1_junction_1 = !(cp1_has_s && cp1_has_e_1);
            uint cp1_flag_1 = cp1_junction_1 ? 1u : 2u;
            if (!cp1_junction_1)
            {
                int param_96 = cx;
                int param_97 = cy + 1;
                int param_98 = 2;
                highp vec2 s_pos_1 = neighbor_cp_pos(param_96, param_97, param_98);
                int param_99 = cx + 1;
                int param_100 = cy;
                int param_101 = 1;
                highp vec2 e_pos_1 = neighbor_cp_pos(param_99, param_100, param_101);
                highp vec2 param_102 = s_pos_1 - p1_1;
                highp vec2 param_103 = e_pos_1 - p1_1;
                if (checkForCorner(param_102, param_103))
                {
                    cp1_flag_1 |= 16u;
                }
            }
            int d_prev_3 = cp1_has_s ? 2 : (-1);
            int d_next_3 = cp1_has_e_1 ? 1 : (-1);
            slot1 = CPData(p1_1, prev1_1, next1_1, cp1_flag_1, d_prev_3, d_next_3);
        }
        return;
    }
    highp vec2 pos = vec2(float(cx), float(cy));
    int _1768;
    if (bnd_n)
    {
        int param_104 = cx;
        int param_105 = cy - 1;
        int param_106 = 0;
        _1768 = nbr_cp_idx(param_104, param_105, param_106);
    }
    else
    {
        _1768 = -1;
    }
    int n_idx = _1768;
    int _1782;
    if (bnd_e)
    {
        int param_107 = cx + 1;
        int param_108 = cy;
        int param_109 = 1;
        _1782 = nbr_cp_idx(param_107, param_108, param_109);
    }
    else
    {
        _1782 = -1;
    }
    int e_idx = _1782;
    int _1796;
    if (bnd_s)
    {
        int param_110 = cx;
        int param_111 = cy + 1;
        int param_112 = 2;
        _1796 = nbr_cp_idx(param_110, param_111, param_112);
    }
    else
    {
        _1796 = -1;
    }
    int s_idx = _1796;
    int _1810;
    if (bnd_w)
    {
        int param_113 = cx - 1;
        int param_114 = cy;
        int param_115 = 3;
        _1810 = nbr_cp_idx(param_113, param_114, param_115);
    }
    else
    {
        _1810 = -1;
    }
    int w_idx = _1810;
    if (bnd_count == 2u)
    {
        int prev = -1;
        int next = -1;
        int p_dir = -1;
        int n_dir = -1;
        if (bnd_n)
        {
            if (prev < 0)
            {
                prev = n_idx;
                p_dir = 0;
            }
            else
            {
                next = n_idx;
                n_dir = 0;
            }
        }
        if (bnd_e)
        {
            if (prev < 0)
            {
                prev = e_idx;
                p_dir = 1;
            }
            else
            {
                next = e_idx;
                n_dir = 1;
            }
        }
        if (bnd_s)
        {
            if (prev < 0)
            {
                prev = s_idx;
                p_dir = 2;
            }
            else
            {
                next = s_idx;
                n_dir = 2;
            }
        }
        if (bnd_w)
        {
            if (prev < 0)
            {
                prev = w_idx;
                p_dir = 3;
            }
            else
            {
                next = w_idx;
                n_dir = 3;
            }
        }
        uint f = 2u;
        if ((p_dir >= 0) && (n_dir >= 0))
        {
            int _1882;
            if (p_dir == 1)
            {
                _1882 = 1;
            }
            else
            {
                _1882 = (p_dir == 3) ? (-1) : 0;
            }
            int prev_cx = cx + _1882;
            int _1895;
            if (p_dir == 2)
            {
                _1895 = 1;
            }
            else
            {
                _1895 = (p_dir == 0) ? (-1) : 0;
            }
            int prev_cy = cy + _1895;
            int _1908;
            if (n_dir == 1)
            {
                _1908 = 1;
            }
            else
            {
                _1908 = (n_dir == 3) ? (-1) : 0;
            }
            int next_cx = cx + _1908;
            int _1921;
            if (n_dir == 2)
            {
                _1921 = 1;
            }
            else
            {
                _1921 = (n_dir == 0) ? (-1) : 0;
            }
            int next_cy = cy + _1921;
            int param_116 = prev_cx;
            int param_117 = prev_cy;
            int param_118 = p_dir;
            highp vec2 pp = neighbor_cp_pos(param_116, param_117, param_118);
            int param_119 = next_cx;
            int param_120 = next_cy;
            int param_121 = n_dir;
            highp vec2 np = neighbor_cp_pos(param_119, param_120, param_121);
            highp vec2 param_122 = pp - pos;
            highp vec2 param_123 = np - pos;
            if (checkForCorner(param_122, param_123))
            {
                f |= 16u;
            }
        }
        slot0 = CPData(pos, prev, next, f, p_dir, n_dir);
    }
    else
    {
        if (bnd_count == 1u)
        {
            int nbr_1 = -1;
            int nbr_dir = -1;
            if (bnd_n)
            {
                nbr_1 = n_idx;
                nbr_dir = 0;
            }
            else
            {
                if (bnd_e)
                {
                    nbr_1 = e_idx;
                    nbr_dir = 1;
                }
                else
                {
                    if (bnd_s)
                    {
                        nbr_1 = s_idx;
                        nbr_dir = 2;
                    }
                    else
                    {
                        nbr_1 = w_idx;
                        nbr_dir = 3;
                    }
                }
            }
            slot0 = CPData(pos, nbr_1, -1, 1u, nbr_dir, -1);
        }
        else
        {
            if (bnd_count == 3u)
            {
                int di = 0;
                int dirs[3];
                if (bnd_n)
                {
                    int _2003 = di;
                    di = _2003 + 1;
                    dirs[_2003] = 0;
                }
                if (bnd_e)
                {
                    int _2009 = di;
                    di = _2009 + 1;
                    dirs[_2009] = 1;
                }
                if (bnd_s)
                {
                    int _2015 = di;
                    di = _2015 + 1;
                    dirs[_2015] = 2;
                }
                if (bnd_w)
                {
                    int _2021 = di;
                    di = _2021 + 1;
                    dirs[_2021] = 3;
                }
                int param_124 = cx;
                int param_125 = cy;
                int param_126 = dirs[0];
                int param_127 = dirs[1];
                int param_128 = dirs[2];
                int param_129;
                int param_130;
                select_tjunction_pair(param_124, param_125, param_126, param_127, param_128, param_129, param_130);
                int t_prev_dir = param_129;
                int t_next_dir = param_130;
                int idx_arr[4] = int[](n_idx, e_idx, s_idx, w_idx);
                int prev_1 = idx_arr[t_prev_dir];
                int next_1 = idx_arr[t_next_dir];
                if ((prev_1 >= 0) && (next_1 >= 0))
                {
                    int prev_slot = prev_1 / 2;
                    int prev_cx_1 = prev_slot % CORNERS_W();
                    int prev_cy_1 = prev_slot / CORNERS_W();
                    int next_slot = next_1 / 2;
                    int next_cx_1 = next_slot % CORNERS_W();
                    int next_cy_1 = next_slot / CORNERS_W();
                    pos = vec2(((0.125 * float(prev_cx_1)) + (0.75 * float(cx))) + (0.125 * float(next_cx_1)), ((0.125 * float(prev_cy_1)) + (0.75 * float(cy))) + (0.125 * float(next_cy_1)));
                }
                slot0 = CPData(pos, prev_1, next_1, 34u, t_prev_dir, t_next_dir);
                int stem_idx = -1;
                int stem_dir = -1;
                if ((bnd_n && (t_prev_dir != 0)) && (t_next_dir != 0))
                {
                    stem_idx = n_idx;
                    stem_dir = 0;
                }
                else
                {
                    if ((bnd_e && (t_prev_dir != 1)) && (t_next_dir != 1))
                    {
                        stem_idx = e_idx;
                        stem_dir = 1;
                    }
                    else
                    {
                        if ((bnd_s && (t_prev_dir != 2)) && (t_next_dir != 2))
                        {
                            stem_idx = s_idx;
                            stem_dir = 2;
                        }
                        else
                        {
                            if ((bnd_w && (t_prev_dir != 3)) && (t_next_dir != 3))
                            {
                                stem_idx = w_idx;
                                stem_dir = 3;
                            }
                        }
                    }
                }
                if (stem_idx >= 0)
                {
                    slot1 = CPData(pos, stem_idx, -1, 1u, stem_dir, -1);
                }
            }
            else
            {
                slot0 = CPData(pos, n_idx, s_idx, 66u, 0, 2);
                slot1 = CPData(pos, e_idx, w_idx, 66u, 1, 3);
            }
        }
    }
}

highp vec3 encode_cp_idx(int cp_idx)
{
    if (cp_idx < 0)
    {
        return vec3(-1.0);
    }
    int cp_half = cp_idx / 2;
    int cp_slot = cp_idx & 1;
    int ncx = cp_half % CORNERS_W();
    int ncy = cp_half / CORNERS_W();
    return vec3(float(ncx), float(ncy), float(cp_slot));
}

void main()
{
    ivec2 opos = ivec2(vTexCoord * params.OutputSize.xy);
    int col = opos.x;
    int row = opos.y;
    bool _2203 = col >= CORNERS_W();
    bool _2212;
    if (!_2203)
    {
        _2212 = row >= ((CORNERS_H() * 2) * 3);
    }
    else
    {
        _2212 = _2203;
    }
    if (_2212)
    {
        FragColor = vec4(0.0);
        return;
    }
    int cy_slot = row / 3;
    int sub_row = row % 3;
    int cy = cy_slot / 2;
    int slot = cy_slot % 2;
    int cx = col;
    bool _2235 = cx > IMG_W();
    bool _2242;
    if (!_2235)
    {
        _2242 = cy > IMG_H();
    }
    else
    {
        _2242 = _2235;
    }
    if (_2242)
    {
        FragColor = vec4(0.0);
        return;
    }
    int param = cx;
    int param_1 = cy;
    CPData param_2;
    CPData param_3;
    compute_corner(param, param_1, param_2, param_3);
    CPData s0 = param_2;
    CPData s1 = param_3;
    CPData _2260;
    if (slot == 0)
    {
        _2260 = s0;
    }
    else
    {
        _2260 = s1;
    }
    CPData cp = _2260;
    bool _2269 = cp.flag != 0u;
    bool _2282;
    if (_2269)
    {
        bool _2274 = cp.prev < 0;
        bool _2281;
        if (!_2274)
        {
            _2281 = cp.next < 0;
        }
        else
        {
            _2281 = _2274;
        }
        _2282 = _2281;
    }
    else
    {
        _2282 = _2269;
    }
    if (_2282)
    {
        cp.flag |= 128u;
    }
    if (cp.flag == 0u)
    {
        if (sub_row == 0)
        {
            FragColor = vec4(0.0);
        }
        else
        {
            FragColor = vec4(-1.0, -1.0, -1.0, 0.0);
        }
        return;
    }
    if (sub_row == 0)
    {
        highp float dir_pack = float((cp.prev_dir + 1) + ((cp.next_dir + 1) * 8));
        FragColor = vec4(cp.pos.x, cp.pos.y, float(cp.flag), dir_pack);
    }
    else
    {
        if (sub_row == 1)
        {
            int param_4 = cp.prev;
            highp vec3 prev_enc = encode_cp_idx(param_4);
            FragColor = vec4(prev_enc, 0.0);
        }
        else
        {
            int param_5 = cp.next;
            highp vec3 next_enc = encode_cp_idx(param_5);
            FragColor = vec4(next_enc, 0.0);
        }
    }
}

