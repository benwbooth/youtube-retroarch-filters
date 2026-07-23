#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 SourceSize;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float GAMMA_INPUT;
    highp float inter;
    highp float interm;
    highp float iscan;
    highp float intres;
    highp float iscans;
    highp float RETROTUBE_FIELD_10_gamma;
    highp float vga_mode;
    highp float hiscan;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

highp vec3 plant(highp vec3 tar, highp float r)
{
    highp float t = max(max(tar.x, tar.y), tar.z) + 9.9999997473787516355514526367188e-06;
    return (tar * r) / vec3(t);
}

void main()
{
    highp vec3 c1 = texture(Source, vTexCoord).xyz;
    highp vec3 c2 = texture(Source, vTexCoord + vec2(0.0, params.SourceSize.w)).xyz;
    highp vec3 c = c1;
    highp float intera = 1.0;
    highp float gamma = params.GAMMA_INPUT;
    highp float m1 = max(max(c1.x, c1.y), c1.z);
    highp float m2 = max(max(c2.x, c2.y), c2.z);
    highp vec3 df = abs(c1 - c2);
    highp float d = max(max(df.x, df.y), df.z);
    if (params.interm == 2.0)
    {
        d = mix(0.100000001490116119384765625 * d, 10.0 * d, step(m1 / (m2 + 9.9999997473787516355514526367188e-05), m2 / (m1 + 9.9999997473787516355514526367188e-05)));
    }
    highp float r = m1;
    highp float yres_div = 1.0;
    if (params.intres > 1.25)
    {
        yres_div = params.intres;
    }
    bool hscan = params.hiscan > 0.5;
    bool _160 = params.inter <= (params.OriginalSize.y / yres_div);
    bool _166;
    if (_160)
    {
        _166 = params.interm > 0.5;
    }
    else
    {
        _166 = _160;
    }
    bool _172;
    if (_166)
    {
        _172 = params.intres != 1.0;
    }
    else
    {
        _172 = _166;
    }
    bool _178;
    if (_172)
    {
        _178 = params.intres != 0.5;
    }
    else
    {
        _178 = _172;
    }
    bool _185;
    if (_178)
    {
        _185 = params.vga_mode < 0.5;
    }
    else
    {
        _185 = _178;
    }
    if (_185 || hscan)
    {
        intera = 0.25;
        highp float line_no = floor(mod(params.OriginalSize.y * vTexCoord.y, 2.0));
        highp float frame_no = floor(mod(float(params.FrameCount), 2.0));
        highp float ii = abs(line_no - frame_no);
        bool _216 = params.interm < 3.5;
        bool _224;
        if (!_216)
        {
            _224 = params.interm > 4.5;
        }
        else
        {
            _224 = _216;
        }
        if (_224)
        {
            if (params.interm == 5.0)
            {
                c = mix(c2, c1, vec3(ii));
            }
            else
            {
                highp vec3 param = mix(c2, c2 * c2, vec3(params.iscans));
                highp float param_1 = max(max(c2.x, c2.y), c2.z);
                c2 = plant(param, param_1);
                r = max(m1 * ii, (1.0 - params.iscan) * min(m1, m2));
                highp vec3 param_2 = mix(mix(c1, c2, vec3(min(mix(m1, 1.0 - m2, min(m1, 1.0 - m1)) / (d + 9.9999997473787516355514526367188e-06), 1.0))), c1, vec3(ii));
                highp float param_3 = r;
                c = plant(param_2, param_3);
                if (params.interm == 3.0)
                {
                    c = mix(c2, c1, vec3(ii)) * (1.0 - (0.5 * params.iscan));
                }
            }
        }
        if (params.interm == 4.0)
        {
            highp vec3 param_4 = mix(c, c * c, vec3(0.5 * params.iscans));
            highp float param_5 = max(max(c.x, c.y), c.z);
            c = plant(param_4, param_5) * (1.0 - (0.5 * params.iscan));
        }
        if (hscan)
        {
            c = c1;
        }
    }
    if (params.vga_mode > 0.5)
    {
        c = c1;
        if (params.inter <= params.OriginalSize.y)
        {
            intera = 0.75;
        }
        else
        {
            intera = 0.5;
        }
    }
    c = pow(c, vec3(gamma));
    if (vTexCoord.x > 0.5)
    {
        gamma = intera;
    }
    else
    {
        gamma = 1.0 / gamma;
    }
    FragColor = vec4(c, gamma);
}

