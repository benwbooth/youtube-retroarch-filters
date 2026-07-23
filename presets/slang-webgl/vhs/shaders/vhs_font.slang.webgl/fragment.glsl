#version 300 es
precision highp float;
precision highp int;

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
    int FrameDirection;
    highp float godot_warp_amount;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float warp_amount;
int font[648];
int characters[2];

highp vec2 warp(highp vec2 uv)
{
    highp vec2 delta = uv - vec2(0.5);
    highp float delta2 = dot(delta, delta);
    highp float delta4 = delta2 * delta2;
    highp float delta_offset = delta4 * warp_amount;
    return uv + (delta * delta_offset);
}

int get_char_pixel(int x, int y, int c, bool inv)
{
    int base = (((x >> 3) + (y * 2)) + (c * 36)) >> 2;
    int offset = ((y & 1) != 0) ? 0 : 16;
    int value = (font[base] >> offset) & 65535;
    if (inv)
    {
        return ((value & (1 << (15 - (x & 15)))) == 0) ? 1 : 2;
    }
    else
    {
        return int((value & (1 << (15 - (x & 15)))) != 0);
    }
}

int print_char(highp vec2 p, highp vec2 g, int c, bool inv, bool border)
{
    bool _255 = p.x >= (g.x * 12.0);
    bool _266;
    if (_255)
    {
        _266 = p.x < ((g.x + 1.0) * 12.0);
    }
    else
    {
        _266 = _255;
    }
    bool _277;
    if (_266)
    {
        _277 = p.y >= (g.y * 18.0);
    }
    else
    {
        _277 = _266;
    }
    bool _287;
    if (_277)
    {
        _287 = p.y < ((g.y + 1.0) * 18.0);
    }
    else
    {
        _287 = _277;
    }
    bool box = _287;
    if (!box)
    {
        return 0;
    }
    if (border && (!inv))
    {
        int param = int(p.x) % 12;
        int param_1 = int(p.y) % 18;
        int param_2 = c;
        bool param_3 = inv;
        int pixel = get_char_pixel(param, param_1, param_2, param_3);
        if (pixel != 0)
        {
            return 1;
        }
        for (int y = -1; y <= 1; y++)
        {
            for (int x = -1; x <= 1; x++)
            {
                int param_4 = (int(p.x) + x) % 12;
                int param_5 = (int(p.y) + y) % 18;
                int param_6 = c;
                bool param_7 = false;
                pixel = get_char_pixel(param_4, param_5, param_6, param_7);
                if (pixel != 0)
                {
                    return 2;
                }
            }
        }
    }
    int param_8 = int(p.x) % 12;
    int param_9 = int(p.y) % 18;
    int param_10 = c;
    bool param_11 = inv;
    return get_char_pixel(param_8, param_9, param_10, param_11);
}

void number_to_characters(highp float n)
{
    int high = int(floor(n / 10.0));
    int low = int(n) - (high * 10);
    characters[0] = high;
    characters[1] = low;
}

void main()
{
    warp_amount = params.godot_warp_amount;
    font = int[](0, 528498624, 1893752928, 1616928864, 1616928864, 1616928864, 1616933088, 1069555584, 0, 0, 100664832, 503324160, 100664832, 100664832, 100664832, 100664832, 528490368, 0, 0, 528498624, 1893752928, 6291680, 532692864, 1879072768, 1610637312, 2145419232, 0, 0, 528498624, 1893752928, 6291680, 130025408, 14680160, 1616933088, 1069555584, 0, 0, 125833088, 494942592, 1904238976, 1635803520, 2145419232, 25166208, 25166208, 0, 0, 2145419232, 1610637312, 2139127744, 14680160, 6291552, 1616933088, 1069555456, 0, 0, 528498624, 1893752928, 1610637312, 2139127744, 1625317472, 1616933056, 1069555584, 0, 0, 2145419232, 6291648, 25166592, 100664832, 100664832, 100664832, 100664832, 0, 0, 528498624, 1893752928, 1616933088, 1069563840, 1893752928, 1616933088, 1069555584, 0, 0, 528498624, 1893752928, 1616932960, 1071652832, 6291552, 1616933088, 1069555584, 0, 0, 0, 0, 0, 1069563840, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100667136, 528497088, 1893752928, 1616928864, 2145419232, 1616928864, 1616928864, 0, 0, 2139127744, 1625317472, 1616928992, 2143322048, 1625317472, 1616928992, 2143321984, 0, 0, 528498624, 1893752928, 1610637312, 1610637312, 1610637312, 1616933088, 1069555584, 0, 0, 2139127744, 1625317472, 1616928864, 1616928864, 1616928864, 1616928992, 2143321984, 0, 0, 2145419232, 1610637312, 1610637312, 2139127680, 1610637312, 1610637312, 2145419232, 0, 0, 2145419232, 1610637312, 1610637312, 2139127680, 1610637312, 1610637312, 1610637312, 0, 0, 528498624, 1893752928, 1610637312, 1675650016, 1616928864, 1616933088, 1069555584, 0, 0, 1616928864, 1616928864, 1616928864, 2145419232, 1616928864, 1616928864, 1616928864, 0, 0, 528490368, 100664832, 100664832, 100664832, 100664832, 100664832, 528490368, 0, 0, 132122592, 25166208, 25166208, 25166208, 25166208, 1635808128, 1056972288, 0, 0, 1616928992, 1639998336, 1728085504, 2080406528, 1845520128, 1669358016, 1625317472, 0, 0, 1610637312, 1610637312, 1610637312, 1610637312, 1610637312, 1610637312, 2145419232, 0, 0, 1616928864, 1893759456, 2145415008, 1717592160, 1616928864, 1616928864, 1616928864, 0, 0, 1616928864, 1616932960, 2019589216, 1851811680, 1675649504, 1625317472, 1616928864, 0, 0, 528498624, 1893752928, 1616928864, 1616928864, 1616928864, 1616933088, 1069555584, 0, 0, 2139127744, 1625317472, 1616928992, 2143321984, 1610637312, 1610637312, 1610637312, 0, 0, 528498624, 1893752928, 1616928864, 1616928864, 1717593952, 1675653568, 1071652448, 0, 0, 2139127744, 1625317472, 1616928992, 2143321984, 1845520128, 1669358016, 1625317472, 0, 0, 534790112, 1879072768, 1610641408, 1065361344, 14680160, 6291680, 2143321984, 0, 0, 2145419232, 100664832, 100664832, 100664832, 100664832, 100664832, 100664832, 0, 0, 1616928864, 1616928864, 1616928864, 1616928864, 1616928864, 1616933088, 1069555584, 0, 0, 1616928864, 1616928864, 1616928864, 1616928864, 1616933088, 968892288, 251659776, 0, 0, 1616928864, 1616928864, 1616928864, 1616930400, 1868595168, 2044752096, 1616928864, 0, 0, 1616928864, 1616933088, 968892288, 251662080, 528497088, 1893752928, 1616928864, 0, 0, 1616928864, 1616928864, 1893743040, 528486144, 100664832, 100664832, 100664832, 0, 0, 2145419232, 6291680, 29361024, 117444096, 469776384, 1879072768, 2145419232, 0, 0, 0, 100664832, 0, 0, 0, 100664832, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1610637312, 0, 0, 0, 6291680, 29361024, 117444096, 469776384, 1879072768, 0, 0, 0, 100664832, 33555456, 0, 0, 0, 0, 0, 0, 0, 0, 0, 520109952, 834666688, 532692928, 1891655872, 2145402720, 0, 0, 1610637312, 1610637312, 1870692288, 1893752928, 1616928864, 1616928992, 2143321984, 0, 0, 0, 0, 528498624, 1893752832, 1610637312, 1610641632, 1069555584, 0, 0, 12583104, 12583104, 532692928, 817914048, 1623220416, 1623208128, 1071652832, 0, 0, 0, 0, 528498624, 1893752928, 2145419232, 1610641632, 1069555584, 0, 0, 125833152, 213912576, 201342720, 1056967680, 201329664, 201329664, 201329664, 0, 0, 0, 0, 526401504, 1893752928, 1893744608, 526385248, 1893744576, 528482304, 0, 1610637312, 1610637312, 1736470464, 2027974752, 1616928864, 1616928864, 1616928864, 0, 0, 100664832, 0, 234882560, 100664832, 100664832, 100664832, 100671360, 0, 0, 25166208, 0, 58720640, 25166208, 25166208, 25178496, 998252288, 234881024, 0, 1610637312, 1610637312, 1616928992, 1639998336, 1728081664, 2139126208, 1625317472, 0, 0, 234882560, 100664832, 100664832, 100664832, 100664832, 100664960, 125829888, 0, 0, 0, 0, 1841329856, 1717593696, 1717593696, 1717593696, 1717593696, 0, 0, 0, 0, 1870692288, 1893757024, 1616928864, 1616928864, 1616928864, 0, 0, 0, 0, 528498624, 1893752928, 1616928864, 1616933088, 1069555584, 0, 0, 0, 0, 1870692288, 1893752928, 1616933088, 2143317888, 1610637312, 1610612736, 0, 0, 0, 526401504, 1893752928, 1616933088, 1071652704, 6291552, 6291456, 0, 0, 0, 1870692288, 2027974752, 1610637312, 1610637312, 1610637312, 0, 0, 0, 0, 528498624, 1893756928, 1065369536, 14708960, 1069555584, 0, 0, 100664832, 100664832, 528490368, 100664832, 100664832, 100664832, 125830016, 0, 0, 0, 0, 1616928864, 1616928864, 1616928864, 1616933088, 1071652704, 0, 0, 0, 0, 1616928864, 1616928864, 1616933088, 968892288, 251659776, 0, 0, 0, 0, 1616928864, 1717593696, 1717593696, 1868595168, 968888448, 0, 0, 0, 0, 1616933088, 968892288, 251662080, 528497088, 1893752928, 0, 0, 0, 0, 1616928864, 1616928864, 1885356000, 534773856, 14688192, 528482304, 0, 0, 0, 2145419232, 29361024, 117444096, 469776384, 2145419232, 0, 0, 4096, 402660352, 503324416, 528490432, 528490240, 503323648, 402657280, 0, 0, 33792, -973019392, -142540864, -2031632, -2031680, -142547200, -973044736, 0, 0, 528, 103812720, 519061488, 2146500592, 2146451440, 519048816, 103809552, 0, 0, 32736, 2145419232, 2145419232, 2145419232, 2145419232, 2145419232, 2145419232, 0);
    highp vec2 param = vTexCoord;
    highp vec2 uv = warp(param);
    highp vec2 p = uv * vec2(300.0, 225.0);
    highp vec4 t = texture(Source, vTexCoord);
    highp float _457;
    if (float(params.FrameDirection) > 0.5)
    {
        _457 = float(params.FrameCount);
    }
    else
    {
        _457 = 0.0;
    }
    highp float timer = _457;
    int acc = 0;
    if (float(params.FrameDirection) < (-0.5))
    {
        highp vec2 param_1 = p;
        highp vec2 param_2 = vec2(2.0, 1.0);
        int param_3 = 29;
        bool param_4 = false;
        bool param_5 = true;
        acc += print_char(param_1, param_2, param_3, param_4, param_5);
        highp vec2 param_6 = p;
        highp vec2 param_7 = vec2(3.0, 1.0);
        int param_8 = 16;
        bool param_9 = false;
        bool param_10 = true;
        acc += print_char(param_6, param_7, param_8, param_9, param_10);
        highp vec2 param_11 = p;
        highp vec2 param_12 = vec2(4.0, 1.0);
        int param_13 = 34;
        bool param_14 = false;
        bool param_15 = true;
        acc += print_char(param_11, param_12, param_13, param_14, param_15);
        highp vec2 param_16 = p;
        highp vec2 param_17 = vec2(5.0, 1.0);
        int param_18 = 20;
        bool param_19 = false;
        bool param_20 = true;
        acc += print_char(param_16, param_17, param_18, param_19, param_20);
        highp vec2 param_21 = p;
        highp vec2 param_22 = vec2(6.0, 1.0);
        int param_23 = 25;
        bool param_24 = false;
        bool param_25 = true;
        acc += print_char(param_21, param_22, param_23, param_24, param_25);
        highp vec2 param_26 = p;
        highp vec2 param_27 = vec2(7.0, 1.0);
        int param_28 = 15;
        bool param_29 = false;
        bool param_30 = true;
        acc += print_char(param_26, param_27, param_28, param_29, param_30);
        highp vec2 param_31 = p;
        highp vec2 param_32 = vec2(9.0, 1.0);
        int param_33 = 70;
        bool param_34 = false;
        bool param_35 = true;
        acc += print_char(param_31, param_32, param_33, param_34, param_35);
    }
    else
    {
        if (((mod(timer, 100.0) < 50.0) && (timer != 0.0)) && (timer < 1000.0))
        {
            highp vec2 param_36 = p;
            highp vec2 param_37 = vec2(2.0, 1.0);
            int param_38 = 27;
            bool param_39 = false;
            bool param_40 = true;
            acc += print_char(param_36, param_37, param_38, param_39, param_40);
            highp vec2 param_41 = p;
            highp vec2 param_42 = vec2(3.0, 1.0);
            int param_43 = 23;
            bool param_44 = false;
            bool param_45 = true;
            acc += print_char(param_41, param_42, param_43, param_44, param_45);
            highp vec2 param_46 = p;
            highp vec2 param_47 = vec2(4.0, 1.0);
            int param_48 = 12;
            bool param_49 = false;
            bool param_50 = true;
            acc += print_char(param_46, param_47, param_48, param_49, param_50);
            highp vec2 param_51 = p;
            highp vec2 param_52 = vec2(5.0, 1.0);
            int param_53 = 36;
            bool param_54 = false;
            bool param_55 = true;
            acc += print_char(param_51, param_52, param_53, param_54, param_55);
            highp vec2 param_56 = p;
            highp vec2 param_57 = vec2(7.0, 1.0);
            int param_58 = 68;
            bool param_59 = false;
            bool param_60 = true;
            acc += print_char(param_56, param_57, param_58, param_59, param_60);
        }
    }
    highp float s = mod(floor(float(params.FrameCount) / 60.0), 60.0);
    highp float m = mod(floor((float(params.FrameCount) / 60.0) / 60.0), 60.0);
    highp float h = mod(floor((float(params.FrameCount) / 60.0) / 3600.0), 24.0);
    highp vec2 param_61 = p;
    highp vec2 param_62 = vec2(2.0, 10.0);
    int param_63 = 30;
    bool param_64 = false;
    bool param_65 = true;
    acc += print_char(param_61, param_62, param_63, param_64, param_65);
    highp vec2 param_66 = p;
    highp vec2 param_67 = vec2(3.0, 10.0);
    int param_68 = 27;
    bool param_69 = false;
    bool param_70 = true;
    acc += print_char(param_66, param_67, param_68, param_69, param_70);
    highp float param_71 = h;
    number_to_characters(param_71);
    highp vec2 param_72 = p;
    highp vec2 param_73 = vec2(5.0, 10.0);
    int param_74 = characters[0];
    bool param_75 = false;
    bool param_76 = true;
    acc += print_char(param_72, param_73, param_74, param_75, param_76);
    highp vec2 param_77 = p;
    highp vec2 param_78 = vec2(6.0, 10.0);
    int param_79 = characters[1];
    bool param_80 = false;
    bool param_81 = true;
    acc += print_char(param_77, param_78, param_79, param_80, param_81);
    highp vec2 param_82 = p;
    highp vec2 param_83 = vec2(7.0, 10.0);
    int param_84 = 38;
    bool param_85 = false;
    bool param_86 = true;
    acc += print_char(param_82, param_83, param_84, param_85, param_86);
    highp float param_87 = m;
    number_to_characters(param_87);
    highp vec2 param_88 = p;
    highp vec2 param_89 = vec2(8.0, 10.0);
    int param_90 = characters[0];
    bool param_91 = false;
    bool param_92 = true;
    acc += print_char(param_88, param_89, param_90, param_91, param_92);
    highp vec2 param_93 = p;
    highp vec2 param_94 = vec2(9.0, 10.0);
    int param_95 = characters[1];
    bool param_96 = false;
    bool param_97 = true;
    acc += print_char(param_93, param_94, param_95, param_96, param_97);
    highp vec2 param_98 = p;
    highp vec2 param_99 = vec2(10.0);
    int param_100 = 38;
    bool param_101 = false;
    bool param_102 = true;
    acc += print_char(param_98, param_99, param_100, param_101, param_102);
    highp float param_103 = s;
    number_to_characters(param_103);
    highp vec2 param_104 = p;
    highp vec2 param_105 = vec2(11.0, 10.0);
    int param_106 = characters[0];
    bool param_107 = false;
    bool param_108 = true;
    acc += print_char(param_104, param_105, param_106, param_107, param_108);
    highp vec2 param_109 = p;
    highp vec2 param_110 = vec2(12.0, 10.0);
    int param_111 = characters[1];
    bool param_112 = false;
    bool param_113 = true;
    acc += print_char(param_109, param_110, param_111, param_112, param_113);
    if (acc == 0)
    {
        FragColor = t;
    }
    if (acc == 1)
    {
        FragColor = vec4(1.0);
    }
    if (acc == 2)
    {
        FragColor = vec4(0.0, 0.0, 0.0, 1.0);
    }
    bool _790 = timer < 1000.0;
    bool _798;
    if (!_790)
    {
        _798 = float(params.FrameDirection) < (-0.5);
    }
    else
    {
        _798 = _790;
    }
    bvec4 _802 = bvec4(_798);
    FragColor = vec4(_802.x ? FragColor.x : t.x, _802.y ? FragColor.y : t.y, _802.z ? FragColor.z : t.z, _802.w ? FragColor.w : t.w);
}

