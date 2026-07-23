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

uint read_flags(int cp_idx)
{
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

highp vec2 read_pos(int cp_idx)
{
    bool _99 = cp_idx < 0;
    bool _106;
    if (!_99)
    {
        _106 = cp_idx >= NUM_CPS();
    }
    else
    {
        _106 = _99;
    }
    if (_106)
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
    bool _176 = cp_idx < 0;
    bool _183;
    if (!_176)
    {
        _183 = cp_idx >= NUM_CPS();
    }
    else
    {
        _183 = _176;
    }
    if (_183)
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

void main()
{
    ivec2 opos = ivec2(vTexCoord * params.OutputSize.xy);
    int col = opos.x;
    int cy_slot = opos.y;
    bool _283 = col >= CORNERS_W();
    bool _291;
    if (!_283)
    {
        _291 = cy_slot >= (CORNERS_H() * 2);
    }
    else
    {
        _291 = _283;
    }
    if (_291)
    {
        FragColor = vec4(0.0);
        return;
    }
    int cy = cy_slot / 2;
    int cp_slot = cy_slot % 2;
    int i = (((cy * CORNERS_W()) + col) * 2) + cp_slot;
    int param = i;
    uint flags = read_flags(param);
    int param_1 = i;
    highp vec2 curr_pos = read_pos(param_1);
    int partner = i ^ 1;
    int param_2 = partner;
    uint partner_flags = read_flags(param_2);
    bool _333 = (partner_flags & 32u) != 0u;
    bool _340;
    if (_333)
    {
        _340 = (flags & 4294967167u) == 1u;
    }
    else
    {
        _340 = _333;
    }
    if (_340)
    {
        int param_3 = partner;
        ivec2 partner_nbrs = read_neighbors(param_3);
        int prev_idx = partner_nbrs.x;
        int next_idx = partner_nbrs.y;
        if ((prev_idx >= 0) && (next_idx >= 0))
        {
            int param_4 = prev_idx;
            highp vec2 prev_pos = read_pos(param_4);
            int param_5 = partner;
            highp vec2 partner_pos = read_pos(param_5);
            int param_6 = next_idx;
            highp vec2 next_pos = read_pos(param_6);
            int param_7 = prev_idx;
            bool prev_is_end = (read_flags(param_7) & 128u) != 0u;
            int param_8 = next_idx;
            bool next_is_end = (read_flags(param_8) & 128u) != 0u;
            highp float sp;
            highp float st;
            highp float sn;
            if ((!prev_is_end) && (!next_is_end))
            {
                sp = 0.125;
                st = 0.75;
                sn = 0.125;
            }
            else
            {
                if (prev_is_end && (!next_is_end))
                {
                    sp = 0.25;
                    st = 0.625;
                    sn = 0.125;
                }
                else
                {
                    if ((!prev_is_end) && next_is_end)
                    {
                        sp = 0.125;
                        st = 0.625;
                        sn = 0.25;
                    }
                    else
                    {
                        sp = 0.25;
                        st = 0.5;
                        sn = 0.25;
                    }
                }
            }
            highp vec2 on_curve = ((prev_pos * sp) + (partner_pos * st)) + (next_pos * sn);
            FragColor = vec4(on_curve.x, on_curve.y, 0.0, 0.0);
            return;
        }
    }
    FragColor = vec4(curr_pos.x, curr_pos.y, 0.0, 0.0);
}

