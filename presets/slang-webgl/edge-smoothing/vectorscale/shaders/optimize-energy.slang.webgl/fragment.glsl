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

uniform highp sampler2D Source;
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

highp vec2 read_pos(int cp_idx)
{
    bool _105 = cp_idx < 0;
    bool _112;
    if (!_105)
    {
        _112 = cp_idx >= NUM_CPS();
    }
    else
    {
        _112 = _105;
    }
    if (_112)
    {
        return vec2(0.0);
    }
    int param = cp_idx;
    int param_1;
    int param_2;
    decode_cp(param, param_1, param_2);
    int cx = param_1;
    int cy_slot = param_2;
    highp vec4 val = texelFetch(Source, ivec2(cx, cy_slot), 0);
    return vec2(val.x, val.y);
}

highp vec2 read_orig_pos(int cp_idx)
{
    bool _147 = cp_idx < 0;
    bool _154;
    if (!_147)
    {
        _154 = cp_idx >= NUM_CPS();
    }
    else
    {
        _154 = _147;
    }
    if (_154)
    {
        return vec2(0.0);
    }
    int param = cp_idx;
    int param_1;
    int param_2;
    decode_cp(param, param_1, param_2);
    int cx = param_1;
    int cy_slot = param_2;
    int base_row = cy_slot * 3;
    highp vec4 val = texelFetch(CellGraph, ivec2(cx, base_row), 0);
    return vec2(val.x, val.y);
}

uint read_flags(int cp_idx)
{
    bool _272 = cp_idx < 0;
    bool _279;
    if (!_272)
    {
        _279 = cp_idx >= NUM_CPS();
    }
    else
    {
        _279 = _272;
    }
    if (_279)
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
    bool _222 = cp_idx < 0;
    bool _229;
    if (!_222)
    {
        _229 = cp_idx >= NUM_CPS();
    }
    else
    {
        _229 = _222;
    }
    if (_229)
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

highp vec2 read_neighbor_pos(int idx)
{
    bool _309 = idx < 0;
    bool _316;
    if (!_309)
    {
        _316 = idx >= NUM_CPS();
    }
    else
    {
        _316 = _309;
    }
    if (_316)
    {
        return vec2(0.0);
    }
    int param = idx;
    uint f = read_flags(param);
    if ((f & 32u) != 0u)
    {
        int ci = idx + 1;
        if (ci < NUM_CPS())
        {
            int param_1 = ci;
            highp vec2 p = read_pos(param_1);
            bool _346 = p.x != 0.0;
            bool _353;
            if (!_346)
            {
                _353 = p.y != 0.0;
            }
            else
            {
                _353 = _346;
            }
            if (_353)
            {
                return p;
            }
        }
    }
    int param_2 = idx;
    return read_pos(param_2);
}

void main()
{
    ivec2 opos = ivec2(vTexCoord * params.OutputSize.xy);
    int col = opos.x;
    int cy_slot = opos.y;
    bool _382 = col >= CORNERS_W();
    bool _390;
    if (!_382)
    {
        _390 = cy_slot >= (CORNERS_H() * 2);
    }
    else
    {
        _390 = _382;
    }
    if (_390)
    {
        FragColor = vec4(0.0);
        return;
    }
    int cy = cy_slot / 2;
    int cp_slot = cy_slot % 2;
    int i = (((cy * CORNERS_W()) + col) * 2) + cp_slot;
    int param = i;
    highp vec2 p = read_pos(param);
    int param_1 = i;
    highp vec2 p_orig = read_orig_pos(param_1);
    int param_2 = i;
    uint flags = read_flags(param_2);
    bool _425 = flags == 0u;
    bool _432;
    if (!_425)
    {
        _432 = (flags & 1u) != 0u;
    }
    else
    {
        _432 = _425;
    }
    if (_432)
    {
        FragColor = vec4(p.x, p.y, 0.0, 0.0);
        return;
    }
    int param_3 = i;
    ivec2 nbrs = read_neighbors(param_3);
    int prev_idx = nbrs.x;
    int next_idx = nbrs.y;
    if ((prev_idx < 0) || (next_idx < 0))
    {
        FragColor = vec4(p.x, p.y, 0.0, 0.0);
        return;
    }
    int param_4 = prev_idx;
    highp vec2 n0 = read_neighbor_pos(param_4);
    int param_5 = next_idx;
    highp vec2 n1 = read_neighbor_pos(param_5);
    bool is_crossing = (flags & 64u) != 0u;
    highp vec2 n2 = vec2(0.0);
    highp vec2 n3 = vec2(0.0);
    if (is_crossing)
    {
        int _486;
        if (cp_slot == 0)
        {
            _486 = i + 1;
        }
        else
        {
            _486 = i - 1;
        }
        int other = _486;
        int param_6 = other;
        ivec2 other_nbrs = read_neighbors(param_6);
        if (other_nbrs.x >= 0)
        {
            int param_7 = other_nbrs.x;
            n2 = read_neighbor_pos(param_7);
        }
        if (other_nbrs.y >= 0)
        {
            int param_8 = other_nbrs.y;
            n3 = read_neighbor_pos(param_8);
        }
    }
    bool exclude_curvature = (flags & 16u) != 0u;
    highp float s4 = 6.25;
    s4 *= s4;
    highp vec2 _574;
    highp float _585;
    for (int iter = 0; iter < 3; iter++)
    {
        highp vec2 d = p - p_orig;
        highp float d2 = dot(d, d);
        highp vec2 grad_curv = (((p * 2.0) - n0) - n1) * 4.0;
        if (is_crossing)
        {
            grad_curv += ((((p * 2.0) - n2) - n3) * 4.0);
        }
        highp vec2 grad_pos = d * ((4.0 * s4) * d2);
        if (exclude_curvature)
        {
            _574 = grad_pos;
        }
        else
        {
            _574 = grad_curv + grad_pos;
        }
        highp vec2 grad = _574;
        if (exclude_curvature)
        {
            _585 = 0.0;
        }
        else
        {
            _585 = is_crossing ? 16.0 : 8.0;
        }
        highp float curv_h = _585;
        highp float h00 = curv_h + ((4.0 * s4) * (((2.0 * d.x) * d.x) + d2));
        highp float h11 = curv_h + ((4.0 * s4) * (((2.0 * d.y) * d.y) + d2));
        highp float h01 = ((8.0 * s4) * d.x) * d.y;
        highp float det = (h00 * h11) - (h01 * h01);
        if (abs(det) < 9.9999996826552253889678874634872e-21)
        {
            break;
        }
        p -= (vec2((h11 * grad.x) - (h01 * grad.y), ((-h01) * grad.x) + (h00 * grad.y)) / vec2(det));
    }
    FragColor = vec4(p.x, p.y, 0.0, 0.0);
}

