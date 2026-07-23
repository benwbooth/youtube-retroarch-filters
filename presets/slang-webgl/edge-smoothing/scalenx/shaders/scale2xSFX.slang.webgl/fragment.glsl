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
    highp float YTR;
    highp float UTR;
    highp float VTR;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 texCoord;
in highp vec4 t1;
in highp vec4 t2;
in highp vec4 t3;
in highp vec4 t4;
in highp vec4 t5;
layout(location = 0) out highp vec4 FragColor;
highp vec3 thresh;

bool neq(highp vec3 A, highp vec3 B)
{
    return any(notEqual(A, B));
}

bool eq(highp vec3 A, highp vec3 B)
{
    return all(equal(A, B));
}

void main()
{
    thresh = vec3(params.YTR, params.UTR, params.VTR) / vec3(255.0);
    highp vec2 fp = floor(fract(texCoord * params.SourceSize.xy) * 2.0);
    highp vec3 b = texture(Source, t1.yw).xyz;
    highp vec3 d = texture(Source, t2.xw).xyz;
    highp vec3 e = texture(Source, t2.yw).xyz;
    highp vec3 f = texture(Source, t2.zw).xyz;
    highp vec3 h = texture(Source, t3.yw).xyz;
    highp mat4x3 tmp = mat3(vec3(0.2989999949932098388671875, -0.16873599588871002197265625, 0.5), vec3(0.58700001239776611328125, -0.3312639892101287841796875, -0.418687999248504638671875), vec3(0.114000000059604644775390625, 0.5, -0.081312000751495361328125)) * mat4x3(vec3(b), vec3(d), vec3(e), vec3(f));
    highp vec3 B = tmp[0];
    highp vec3 D = tmp[1];
    highp vec3 E = tmp[2];
    highp vec3 F = tmp[3];
    highp vec3 H = mat3(vec3(0.2989999949932098388671875, -0.16873599588871002197265625, 0.5), vec3(0.58700001239776611328125, -0.3312639892101287841796875, -0.418687999248504638671875), vec3(0.114000000059604644775390625, 0.5, -0.081312000751495361328125)) * h;
    highp vec3 A = texture(Source, t1.xw).xyz;
    highp vec3 C = texture(Source, t1.zw).xyz;
    highp vec3 G = texture(Source, t3.xw).xyz;
    highp vec3 I = texture(Source, t3.zw).xyz;
    tmp = mat3(vec3(0.2989999949932098388671875, -0.16873599588871002197265625, 0.5), vec3(0.58700001239776611328125, -0.3312639892101287841796875, -0.418687999248504638671875), vec3(0.114000000059604644775390625, 0.5, -0.081312000751495361328125)) * mat4x3(vec3(A), vec3(C), vec3(G), vec3(I));
    A = tmp[0];
    C = tmp[1];
    G = tmp[2];
    I = tmp[3];
    highp vec3 J = texture(Source, t4.xy).xyz;
    highp vec3 K = texture(Source, t4.zw).xyz;
    highp vec3 L = texture(Source, t5.xy).xyz;
    highp vec3 M = texture(Source, t5.zw).xyz;
    tmp = mat3(vec3(0.2989999949932098388671875, -0.16873599588871002197265625, 0.5), vec3(0.58700001239776611328125, -0.3312639892101287841796875, -0.418687999248504638671875), vec3(0.114000000059604644775390625, 0.5, -0.081312000751495361328125)) * mat4x3(vec3(J), vec3(K), vec3(L), vec3(M));
    J = tmp[0];
    K = tmp[1];
    L = tmp[2];
    M = tmp[3];
    highp vec3 param = B;
    highp vec3 param_1 = F;
    bool _282 = neq(param, param_1);
    bool _290;
    if (_282)
    {
        highp vec3 param_2 = D;
        highp vec3 param_3 = H;
        _290 = neq(param_2, param_3);
    }
    else
    {
        _290 = _282;
    }
    bool par0 = _290;
    highp vec3 param_4 = B;
    highp vec3 param_5 = D;
    bool _296 = neq(param_4, param_5);
    bool _304;
    if (_296)
    {
        highp vec3 param_6 = F;
        highp vec3 param_7 = H;
        _304 = neq(param_6, param_7);
    }
    else
    {
        _304 = _296;
    }
    bool par1 = _304;
    highp vec3 param_8 = A;
    highp vec3 param_9 = E;
    bool AE = eq(param_8, param_9);
    highp vec3 param_10 = C;
    highp vec3 param_11 = E;
    bool CE = eq(param_10, param_11);
    highp vec3 param_12 = E;
    highp vec3 param_13 = G;
    bool EG = eq(param_12, param_13);
    highp vec3 param_14 = E;
    highp vec3 param_15 = I;
    bool EI = eq(param_14, param_15);
    bool art0 = CE || EG;
    bool art1 = AE || EI;
    highp vec3 param_16 = B;
    highp vec3 param_17 = D;
    bool _344 = eq(param_16, param_17) && par0;
    bool _369;
    if (_344)
    {
        bool _350 = (!AE) || art0;
        bool _359;
        if (!_350)
        {
            highp vec3 param_18 = A;
            highp vec3 param_19 = J;
            _359 = eq(param_18, param_19);
        }
        else
        {
            _359 = _350;
        }
        bool _368;
        if (!_359)
        {
            highp vec3 param_20 = A;
            highp vec3 param_21 = K;
            _368 = eq(param_20, param_21);
        }
        else
        {
            _368 = _359;
        }
        _369 = _368;
    }
    else
    {
        _369 = _344;
    }
    highp vec3 _370;
    if (_369)
    {
        _370 = (b + d) * 0.5;
    }
    else
    {
        _370 = e;
    }
    highp vec3 E0 = _370;
    highp vec3 param_22 = B;
    highp vec3 param_23 = F;
    bool _387 = eq(param_22, param_23) && par1;
    bool _412;
    if (_387)
    {
        bool _393 = (!CE) || art1;
        bool _402;
        if (!_393)
        {
            highp vec3 param_24 = C;
            highp vec3 param_25 = J;
            _402 = eq(param_24, param_25);
        }
        else
        {
            _402 = _393;
        }
        bool _411;
        if (!_402)
        {
            highp vec3 param_26 = C;
            highp vec3 param_27 = L;
            _411 = eq(param_26, param_27);
        }
        else
        {
            _411 = _402;
        }
        _412 = _411;
    }
    else
    {
        _412 = _387;
    }
    highp vec3 _413;
    if (_412)
    {
        _413 = (b + f) * 0.5;
    }
    else
    {
        _413 = e;
    }
    highp vec3 E1 = _413;
    highp vec3 param_28 = D;
    highp vec3 param_29 = H;
    bool _430 = eq(param_28, param_29) && par1;
    bool _455;
    if (_430)
    {
        bool _436 = (!EG) || art1;
        bool _445;
        if (!_436)
        {
            highp vec3 param_30 = G;
            highp vec3 param_31 = K;
            _445 = eq(param_30, param_31);
        }
        else
        {
            _445 = _436;
        }
        bool _454;
        if (!_445)
        {
            highp vec3 param_32 = G;
            highp vec3 param_33 = M;
            _454 = eq(param_32, param_33);
        }
        else
        {
            _454 = _445;
        }
        _455 = _454;
    }
    else
    {
        _455 = _430;
    }
    highp vec3 _456;
    if (_455)
    {
        _456 = (h + d) * 0.5;
    }
    else
    {
        _456 = e;
    }
    highp vec3 E2 = _456;
    highp vec3 param_34 = F;
    highp vec3 param_35 = H;
    bool _473 = eq(param_34, param_35) && par0;
    bool _498;
    if (_473)
    {
        bool _479 = (!EI) || art0;
        bool _488;
        if (!_479)
        {
            highp vec3 param_36 = I;
            highp vec3 param_37 = L;
            _488 = eq(param_36, param_37);
        }
        else
        {
            _488 = _479;
        }
        bool _497;
        if (!_488)
        {
            highp vec3 param_38 = I;
            highp vec3 param_39 = M;
            _497 = eq(param_38, param_39);
        }
        else
        {
            _497 = _488;
        }
        _498 = _497;
    }
    else
    {
        _498 = _473;
    }
    highp vec3 _499;
    if (_498)
    {
        _499 = (h + f) * 0.5;
    }
    else
    {
        _499 = e;
    }
    highp vec3 E3 = _499;
    highp vec3 _516;
    if (fp.y == 0.0)
    {
        bvec3 _525 = bvec3(fp.x == 0.0);
        _516 = vec3(_525.x ? E0.x : E1.x, _525.y ? E0.y : E1.y, _525.z ? E0.z : E1.z);
    }
    else
    {
        bvec3 _533 = bvec3(fp.x == 0.0);
        _516 = vec3(_533.x ? E2.x : E3.x, _533.y ? E2.y : E3.y, _533.z ? E2.z : E3.z);
    }
    FragColor = vec4(_516, 1.0);
}

