#version 300 es
precision highp float;
precision highp int;

const uint _630[8] = uint[](1u, 2u, 4u, 8u, 16u, 32u, 64u, 128u);
const int _645[8] = int[](-1, -1, -1, 0, 1, 1, 1, 0);
const int _655[8] = int[](-1, 0, 1, 1, 1, 0, -1, -1);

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

uint img_w()
{
    return uint(params.OriginalSize.x);
}

uint img_h()
{
    return uint(params.OriginalSize.y);
}

uint g(int gx, int gy)
{
    ivec2 texSize = ivec2(params.SourceSize.xy);
    bool _77 = (gx < 0) || (gy < 0);
    bool _85;
    if (!_77)
    {
        _85 = gx >= texSize.x;
    }
    else
    {
        _85 = _77;
    }
    bool _93;
    if (!_85)
    {
        _93 = gy >= texSize.y;
    }
    else
    {
        _93 = _85;
    }
    if (_93)
    {
        return 0u;
    }
    highp vec4 val = texelFetch(Source, ivec2(gx, gy), 0);
    return uint(val.x + 0.5);
}

uint valence_mask(uint x, uint y)
{
    uint v = 0u;
    int gx = int((2u * x) + 1u);
    int gy = int((2u * y) + 1u);
    int gw = int(params.SourceSize.x);
    int gh = int(params.SourceSize.y);
    bool _139 = gx >= 2;
    bool _149;
    if (_139)
    {
        int param = gx - 1;
        int param_1 = gy;
        _149 = g(param, param_1) != 0u;
    }
    else
    {
        _149 = _139;
    }
    if (_149)
    {
        v |= 2u;
    }
    bool _157 = (gx + 1) < gw;
    bool _167;
    if (_157)
    {
        int param_2 = gx + 1;
        int param_3 = gy;
        _167 = g(param_2, param_3) != 0u;
    }
    else
    {
        _167 = _157;
    }
    if (_167)
    {
        v |= 32u;
    }
    bool _174 = gy >= 2;
    bool _184;
    if (_174)
    {
        int param_4 = gx;
        int param_5 = gy - 1;
        _184 = g(param_4, param_5) != 0u;
    }
    else
    {
        _184 = _174;
    }
    if (_184)
    {
        v |= 128u;
    }
    bool _193 = (gy + 1) < gh;
    bool _203;
    if (_193)
    {
        int param_6 = gx;
        int param_7 = gy + 1;
        _203 = g(param_6, param_7) != 0u;
    }
    else
    {
        _203 = _193;
    }
    if (_203)
    {
        v |= 8u;
    }
    bool _213 = (gx >= 2) && (gy >= 2);
    bool _225;
    if (_213)
    {
        int param_8 = gx - 1;
        int param_9 = gy - 1;
        _225 = (g(param_8, param_9) & 1u) != 0u;
    }
    else
    {
        _225 = _213;
    }
    if (_225)
    {
        v |= 1u;
    }
    bool _236 = ((gx + 1) < gw) && (gy >= 2);
    bool _248;
    if (_236)
    {
        int param_10 = gx + 1;
        int param_11 = gy - 1;
        _248 = (g(param_10, param_11) & 2u) != 0u;
    }
    else
    {
        _248 = _236;
    }
    if (_248)
    {
        v |= 64u;
    }
    bool _255 = gx >= 2;
    bool _262;
    if (_255)
    {
        _262 = (gy + 1) < gh;
    }
    else
    {
        _262 = _255;
    }
    bool _274;
    if (_262)
    {
        int param_12 = gx - 1;
        int param_13 = gy + 1;
        _274 = (g(param_12, param_13) & 2u) != 0u;
    }
    else
    {
        _274 = _262;
    }
    if (_274)
    {
        v |= 4u;
    }
    bool _283 = (gx + 1) < gw;
    bool _290;
    if (_283)
    {
        _290 = (gy + 1) < gh;
    }
    else
    {
        _290 = _283;
    }
    bool _302;
    if (_290)
    {
        int param_14 = gx + 1;
        int param_15 = gy + 1;
        _302 = (g(param_14, param_15) & 1u) != 0u;
    }
    else
    {
        _302 = _290;
    }
    if (_302)
    {
        v |= 16u;
    }
    return v;
}

uint valence_count(uint mask)
{
    uint c = 0u;
    uint m = mask;
    while (m != 0u)
    {
        c += (m & 1u);
        m = m >> 1u;
    }
    return c;
}

uint walk_chain(uint sx, uint sy, uint fx, uint fy)
{
    uint cx = sx;
    uint cy = sy;
    uint _length = 1u;
    int idx = int(fx) - int(sx);
    int idy = int(fy) - int(sy);
    uint pred_dir = 0u;
    if ((idx == 1) && (idy == 0))
    {
        pred_dir = 32u;
    }
    if ((idx == (-1)) && (idy == 0))
    {
        pred_dir = 2u;
    }
    if ((idx == 0) && (idy == 1))
    {
        pred_dir = 8u;
    }
    if ((idx == 0) && (idy == (-1)))
    {
        pred_dir = 128u;
    }
    if ((idx == 1) && (idy == 1))
    {
        pred_dir = 16u;
    }
    if ((idx == (-1)) && (idy == (-1)))
    {
        pred_dir = 1u;
    }
    if ((idx == 1) && (idy == (-1)))
    {
        pred_dir = 64u;
    }
    if ((idx == (-1)) && (idy == 1))
    {
        pred_dir = 4u;
    }
    for (uint iter = 0u; iter < 200u; iter++)
    {
        uint param = cx;
        uint param_1 = cy;
        uint mask = valence_mask(param, param_1);
        uint param_2 = mask;
        if (valence_count(param_2) != 2u)
        {
            break;
        }
        uint next_dir = mask ^ pred_dir;
        int dx = 0;
        int dy = 0;
        uint reverse = 0u;
        if (next_dir == 128u)
        {
            dy = -1;
            reverse = 8u;
        }
        else
        {
            if (next_dir == 64u)
            {
                dx = 1;
                dy = -1;
                reverse = 4u;
            }
            else
            {
                if (next_dir == 32u)
                {
                    dx = 1;
                    reverse = 2u;
                }
                else
                {
                    if (next_dir == 16u)
                    {
                        dx = 1;
                        dy = 1;
                        reverse = 1u;
                    }
                    else
                    {
                        if (next_dir == 8u)
                        {
                            dy = 1;
                            reverse = 128u;
                        }
                        else
                        {
                            if (next_dir == 4u)
                            {
                                dx = -1;
                                dy = 1;
                                reverse = 64u;
                            }
                            else
                            {
                                if (next_dir == 2u)
                                {
                                    dx = -1;
                                    reverse = 32u;
                                }
                                else
                                {
                                    if (next_dir == 1u)
                                    {
                                        dx = -1;
                                        dy = -1;
                                        reverse = 16u;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        cx = uint(int(cx) + dx);
        cy = uint(int(cy) + dy);
        pred_dir = reverse;
        _length++;
    }
    return _length;
}

void sparse_pixel_sizes(uint bx, uint by, inout uint sizeA, inout uint sizeB)
{
    int labels[64];
    for (int i = 0; i < 64; i++)
    {
        labels[i] = 0;
    }
    labels[27] = 1;
    labels[28] = 2;
    labels[35] = 2;
    labels[36] = 1;
    sizeA = 0u;
    sizeB = 0u;
    uint head = 0u;
    uint tail = 0u;
    uint q_col[64];
    q_col[tail] = 3u;
    uint q_row[64];
    q_row[tail] = 3u;
    tail++;
    q_col[tail] = 4u;
    q_row[tail] = 3u;
    tail++;
    q_col[tail] = 4u;
    q_row[tail] = 4u;
    tail++;
    q_col[tail] = 3u;
    q_row[tail] = 4u;
    tail++;
    while (head < tail)
    {
        uint col = q_col[head];
        uint row = q_row[head];
        head++;
        int label = labels[(row * 8u) + col];
        int px = (int(bx) + int(col)) - 3;
        int py = (int(by) + int(row)) - 3;
        bool _592 = (px < 0) || (py < 0);
        bool _600;
        if (!_592)
        {
            _600 = px >= int(img_w());
        }
        else
        {
            _600 = _592;
        }
        bool _608;
        if (!_600)
        {
            _608 = py >= int(img_h());
        }
        else
        {
            _608 = _600;
        }
        if (_608)
        {
            continue;
        }
        uint param = uint(px);
        uint param_1 = uint(py);
        uint vmask = valence_mask(param, param_1);
        for (uint d = 0u; d < 8u; d++)
        {
            if ((vmask & _630[d]) == 0u)
            {
                continue;
            }
            int nc = int(col) + _645[d];
            int nr = int(row) + _655[d];
            if ((((nc < 0) || (nc >= 8)) || (nr < 0)) || (nr >= 8))
            {
                continue;
            }
            if (labels[(nr * 8) + nc] != 0)
            {
                continue;
            }
            int npx = (int(bx) + nc) - 3;
            int npy = (int(by) + nr) - 3;
            bool _702 = (npx < 0) || (npy < 0);
            bool _710;
            if (!_702)
            {
                _710 = npx >= int(img_w());
            }
            else
            {
                _710 = _702;
            }
            bool _718;
            if (!_710)
            {
                _718 = npy >= int(img_h());
            }
            else
            {
                _718 = _710;
            }
            if (_718)
            {
                continue;
            }
            labels[(nr * 8) + nc] = label;
            if (label == 1)
            {
                sizeA++;
            }
            else
            {
                sizeB++;
            }
            if (tail < 64u)
            {
                q_col[tail] = uint(nc);
                q_row[tail] = uint(nr);
                tail++;
            }
        }
    }
}

void main()
{
    ivec2 opos = ivec2(vTexCoord * params.OutputSize.xy);
    int gx = opos.x;
    int gy = opos.y;
    highp vec4 src = texelFetch(Source, opos, 0);
    uint src_val = uint(src.x + 0.5);
    bool _780 = (gx % 2) != 0;
    bool _787;
    if (!_780)
    {
        _787 = (gy % 2) != 0;
    }
    else
    {
        _787 = _780;
    }
    if (_787)
    {
        FragColor = src;
        return;
    }
    uint bx = uint((gx / 2) - 1);
    uint by = uint((gy / 2) - 1);
    if ((gx <= 0) || (gy <= 0))
    {
        FragColor = src;
        return;
    }
    bool _816 = bx >= (img_w() - 1u);
    bool _824;
    if (!_816)
    {
        _824 = by >= (img_h() - 1u);
    }
    else
    {
        _824 = _816;
    }
    if (_824)
    {
        FragColor = src;
        return;
    }
    uint flags = src_val;
    if (flags == 0u)
    {
        FragColor = src;
        return;
    }
    int param = gx;
    int param_1 = gy - 1;
    uint top = g(param, param_1);
    int param_2 = gx;
    int param_3 = gy + 1;
    uint bottom = g(param_2, param_3);
    int param_4 = gx - 1;
    int param_5 = gy;
    uint left = g(param_4, param_5);
    int param_6 = gx + 1;
    int param_7 = gy;
    uint right = g(param_6, param_7);
    bool fully_connected = (((top != 0u) && (bottom != 0u)) && (left != 0u)) && (right != 0u);
    if ((flags == 1u) || (flags == 2u))
    {
        if (fully_connected)
        {
            FragColor = vec4(0.0);
        }
        else
        {
            FragColor = src;
        }
        return;
    }
    if (fully_connected)
    {
        FragColor = vec4(0.0);
        return;
    }
    int main_vote = 0;
    int anti_vote = 0;
    uint param_8 = bx;
    uint param_9 = by;
    uint param_10 = bx + 1u;
    uint param_11 = by + 1u;
    uint param_12 = bx + 1u;
    uint param_13 = by + 1u;
    uint param_14 = bx;
    uint param_15 = by;
    uint main_len = walk_chain(param_8, param_9, param_10, param_11) + walk_chain(param_12, param_13, param_14, param_15);
    uint param_16 = bx + 1u;
    uint param_17 = by;
    uint param_18 = bx;
    uint param_19 = by + 1u;
    uint param_20 = bx;
    uint param_21 = by + 1u;
    uint param_22 = bx + 1u;
    uint param_23 = by;
    uint anti_len = walk_chain(param_16, param_17, param_18, param_19) + walk_chain(param_20, param_21, param_22, param_23);
    if (main_len > anti_len)
    {
        main_vote += int(main_len - anti_len);
    }
    else
    {
        if (anti_len > main_len)
        {
            anti_vote += int(anti_len - main_len);
        }
    }
    uint param_24 = bx;
    uint param_25 = by;
    uint param_26;
    uint param_27;
    sparse_pixel_sizes(param_24, param_25, param_26, param_27);
    uint main_size = param_26;
    uint anti_size = param_27;
    if (main_size < anti_size)
    {
        main_vote += int(anti_size - main_size);
    }
    else
    {
        if (anti_size < main_size)
        {
            anti_vote += int(main_size - anti_size);
        }
    }
    uint param_28 = bx;
    uint param_29 = by;
    uint param_30 = valence_mask(param_28, param_29);
    uint v_main0 = valence_count(param_30);
    uint param_31 = bx + 1u;
    uint param_32 = by + 1u;
    uint param_33 = valence_mask(param_31, param_32);
    uint v_main1 = valence_count(param_33);
    uint param_34 = bx + 1u;
    uint param_35 = by;
    uint param_36 = valence_mask(param_34, param_35);
    uint v_anti0 = valence_count(param_36);
    uint param_37 = bx;
    uint param_38 = by + 1u;
    uint param_39 = valence_mask(param_37, param_38);
    uint v_anti1 = valence_count(param_39);
    if (v_main0 == 1u)
    {
        main_vote += 5;
    }
    else
    {
        if (v_main1 == 1u)
        {
            main_vote += 5;
        }
        else
        {
            if (v_anti0 == 1u)
            {
                anti_vote += 5;
            }
            else
            {
                if (v_anti1 == 1u)
                {
                    anti_vote += 5;
                }
            }
        }
    }
    uint result;
    if (main_vote > anti_vote)
    {
        result = 1u;
    }
    else
    {
        if (anti_vote > main_vote)
        {
            result = 2u;
        }
        else
        {
            result = 0u;
        }
    }
    FragColor = vec4(float(result), 0.0, 0.0, 0.0);
}

