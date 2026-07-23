#version 300 es
precision highp float;
precision highp int;



uint retrotubePackUnorm4x8(vec4 value) {
  uvec4 bytes = uvec4(round(clamp(value, 0.0, 1.0) * 255.0));
  return bytes.x | (bytes.y << 8u) | (bytes.z << 16u) | (bytes.w << 24u);
}
struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 SourceSize;
    vec4 OriginalSize;
    vec4 OutputSize;
    uint FrameCount;
};

uniform Push params;

uniform highp sampler2D Source;

in vec2 vTexCoord;
layout(location = 0) out vec4 FragColor;

float luma(vec3 col)
{
    return dot(col, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625));
}

bool sim(vec3 col1, vec3 col2)
{
    highp vec3 diff = col1 - col2;
    float delta_range = max(diff.x, max(diff.y, diff.z)) - min(diff.x, min(diff.y, diff.z));
    highp float dot_diff = dot(diff, diff);
    highp float factor = (delta_range * delta_range) * 6.85410022735595703125;
    return dot_diff < mix(0.06385870277881622314453125, 0.0, factor);
}

bool simb(vec3 col1, vec3 col2)
{
    highp vec3 diff = col1 - col2;
    float delta_range = max(diff.x, max(diff.y, diff.z)) - min(diff.x, min(diff.y, diff.z));
    highp float dot_diff = dot(diff, diff);
    highp float factor = (delta_range * delta_range) * 46.97869873046875;
    return dot_diff < mix(0.06385870277881622314453125, 0.0, factor);
}

float mixGate(vec3 col1, vec3 col2)
{
    highp vec3 diff = col1 - col2;
    float delta_range = max(diff.x, max(diff.y, diff.z)) - min(diff.x, min(diff.y, diff.z));
    highp float dot_diff = dot(diff, diff);
    highp float factor = (delta_range * delta_range) * 2.618033885955810546875;
    float _230 = step(dot_diff, mix(0.75, 0.0, factor));
    return _230;
}

vec3 admixX(uint A, uint B, uint C, uint D, uint E, uint F, uint G, uint H, uint I, uint P, uint PA, uint PC, uint Q, uint QA, uint QG, uint R, uint RC, uint RI, uint S, uint SG, uint SI, uint AA, uint CC, uint GG, float El, float Bl, float Dl, float Fl, float Hl, vec3 vE, vec3 vB, vec3 vD, vec3 vC, vec3 vG)
{
    bool eq_B_C = B == C;
    bool eq_D_G = D == G;
    if (eq_B_C && eq_D_G)
    {
        return vec3(4.0);
    }
    bool eq_E_C = E == C;
    bool eq_E_G = E == G;
    bool eq_A_P = A == P;
    bool eq_A_Q = A == Q;
    bool comboE3 = eq_E_C && eq_E_G;
    bool comboA3 = eq_A_P && eq_A_Q;
    vec3 vX;
    float mixFactor;
    bool eq_B_PC;
    bool eq_D_QG;
    bool eq_E_F;
    if (B != D)
    {
        if (E == A)
        {
            return vec3(4.0);
        }
        float diffBD = abs(Bl - Dl);
        bool _346 = diffBD > (El - Bl);
        bool _355;
        if (!_346)
        {
            _355 = diffBD > (El - Dl);
        }
        else
        {
            _355 = _346;
        }
        if (_355)
        {
            return vec3(4.0);
        }
        vX = mix(vB, vD, vec3(0.5));
        vec3 param = vX;
        vec3 param_1 = vE;
        mixFactor = 0.38196599483489990234375 * mixGate(param, param_1);
        eq_B_PC = B == PC;
        eq_D_QG = D == QG;
        if (!((A == B) || (A == D)))
        {
            if (comboA3)
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if ((eq_A_P && eq_B_PC) && (!eq_B_C))
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if ((eq_A_Q && eq_D_QG) && (!eq_D_G))
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if (eq_A_P && eq_E_G)
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if (eq_A_Q && eq_E_C)
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if (eq_E_C && eq_D_G)
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if (eq_E_G && eq_B_C)
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
        }
        if (comboE3)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if ((eq_E_C && eq_B_PC) && (B != P))
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if ((eq_E_G && eq_D_QG) && (D != Q))
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        eq_E_F = E == F;
        if (F == H)
        {
            bool _533 = eq_E_C && (!eq_D_G);
            bool _542;
            if (_533)
            {
                _542 = (!eq_E_F) || (E != P);
            }
            else
            {
                _542 = _533;
            }
            if (_542)
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            bool _555 = eq_E_G && (!eq_B_C);
            bool _564;
            if (_555)
            {
                _564 = (!eq_E_F) || (E != Q);
            }
            else
            {
                _564 = _555;
            }
            if (_564)
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if (((!eq_E_F) && eq_B_PC) && (F == RC))
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            if (((!eq_E_F) && eq_D_QG) && (H == SG))
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
        }
        return vec3(4.0);
    }
    bool Xisblack = all(lessThan(vB, vec3(0.100000001490116119384765625, 0.078000001609325408935546875, 0.100000001490116119384765625)));
    bool _620 = Xisblack && (El > 0.5);
    bool _628;
    if (_620)
    {
        _628 = (Fl < 0.078000001609325408935546875) || (Hl < 0.078000001609325408935546875);
    }
    else
    {
        _628 = _620;
    }
    if (_628)
    {
        return vec3(8.0);
    }
    vX = vB;
    vec3 param_2 = vX;
    vec3 param_3 = vE;
    mixFactor = 0.38196599483489990234375 * mixGate(param_2, param_3);
    bool eq_E_H;
    bool eq_B_PA;
    bool eq_D_QA;
    bool eq_B_P;
    bool eq_D_Q;
    bool B_slope;
    bool D_slope;
    bool B_wall;
    bool D_wall;
    bool B_tower;
    bool D_tower;
    bool En3;
    if (E == A)
    {
        eq_E_F = E == F;
        eq_E_H = E == H;
        bool Eisblack = all(lessThan(vE, vec3(0.100000001490116119384765625, 0.078000001609325408935546875, 0.100000001490116119384765625)));
        if (((comboE3 && (!eq_E_F)) && (!eq_E_H)) && (E == I))
        {
            if (Eisblack)
            {
                return vec3(8.0);
            }
            mixFactor = 0.61803400516510009765625 * (1.0 - mixFactor);
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        bool eq_A_AA = A == AA;
        bool _691 = comboA3 && eq_A_AA;
        bool _702;
        if (_691)
        {
            _702 = !((A == PA) || (A == QA));
        }
        else
        {
            _702 = _691;
        }
        if (_702)
        {
            if (Eisblack)
            {
                return vec3(8.0);
            }
            mixFactor = 0.61803400516510009765625 * (1.0 - mixFactor);
            if ((B != PA) && (PA == QA))
            {
                return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
            }
            mixFactor += 0.23606799542903900146484375;
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        eq_B_PC = B == PC;
        eq_B_PA = B == PA;
        eq_D_QG = D == QG;
        eq_D_QA = D == QA;
        bool _754 = comboE3 && comboA3;
        bool _760;
        if (_754)
        {
            _760 = eq_B_PC || eq_D_QG;
        }
        else
        {
            _760 = _754;
        }
        if ((_760 && eq_D_QA) && eq_B_PA)
        {
            mixFactor = (mixFactor * (-0.61803400516510009765625)) + 0.8540999889373779296875;
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (((((comboE3 && eq_A_P) && eq_B_PA) && eq_D_QA) && eq_D_QG) && eq_E_H)
        {
            mixFactor = (mixFactor * (-0.61803400516510009765625)) + 0.8540999889373779296875;
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (((((comboE3 && eq_A_Q) && eq_B_PA) && eq_D_QA) && eq_B_PC) && eq_E_F)
        {
            mixFactor = (mixFactor * (-0.61803400516510009765625)) + 0.8540999889373779296875;
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (comboA3)
        {
            return vX + vec3(2.0);
        }
        if (comboE3)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        eq_B_P = B == P;
        eq_D_Q = D == Q;
        B_slope = ((eq_B_PC && (!eq_B_P)) && (!eq_B_C)) && (!eq_B_PA);
        D_slope = ((eq_D_QG && (!eq_D_Q)) && (!eq_D_G)) && (!eq_D_QA);
        B_wall = (eq_B_C && (!eq_B_PC)) && (!eq_B_P);
        D_wall = (eq_D_G && (!eq_D_QG)) && (!eq_D_Q);
        B_tower = ((eq_B_P && (!eq_B_PC)) && (!eq_B_C)) && (!eq_B_PA);
        D_tower = ((eq_D_Q && (!eq_D_QG)) && (!eq_D_G)) && (!eq_D_QA);
        if (B_slope && eq_E_G)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (D_slope && eq_E_C)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        float scoreE = 0.0;
        float scoreB = 0.0;
        float scoreD = 0.0;
        float scoreZ = 0.0;
        if (eq_E_C)
        {
            scoreE += ((1.0 + float(F == H)) + float(B_slope));
            scoreE -= float(((E == P) && (E == PC)) && (!D_wall));
        }
        if (eq_E_G)
        {
            scoreE += ((1.0 + float(F == H)) + float(D_slope));
            scoreE -= float(((E == Q) && (E == QG)) && (!B_wall));
        }
        bool _991 = B_slope && eq_A_Q;
        bool _998;
        if (!_991)
        {
            _998 = D_slope && eq_A_P;
        }
        else
        {
            _998 = _991;
        }
        scoreE += float(_998);
        En3 = eq_E_F && eq_E_H;
        bool _1016 = (((scoreE < 0.100000001490116119384765625) && (mixFactor < 0.100000001490116119384765625)) && En3) && (E == I);
        bool _1026;
        if (_1016)
        {
            _1026 = (E == S) == (E == SI);
        }
        else
        {
            _1026 = _1016;
        }
        bool _1036;
        if (_1026)
        {
            _1036 = (E == R) == (E == RI);
        }
        else
        {
            _1036 = _1026;
        }
        if (_1036)
        {
            return vec3(8.0);
        }
        if (((scoreE < 0.100000001490116119384765625) && (!En3)) && (E != I))
        {
            if (B_wall && eq_E_F)
            {
                return vec3(8.0);
            }
            if (D_wall && eq_E_H)
            {
                return vec3(8.0);
            }
        }
        bool _1065 = B_slope && eq_A_P;
        bool _1072;
        if (!_1065)
        {
            _1072 = D_slope && eq_A_Q;
        }
        else
        {
            _1072 = _1065;
        }
        scoreE += float(_1072);
        if ((!En3) && (F == H))
        {
            if (Eisblack)
            {
                return vec3(4.0);
            }
            bool _1107;
            if (B_wall)
            {
                _1107 = (((F == R) || (F == RC)) || (G == H)) || (F == I);
            }
            else
            {
                _1107 = B_wall;
            }
            bool condZ1 = _1107;
            bool _1127;
            if (D_wall)
            {
                _1127 = (((C == F) || (H == SG)) || (H == S)) || (F == I);
            }
            else
            {
                _1127 = D_wall;
            }
            bool condZ2 = _1127;
            scoreZ = float(condZ1 || condZ2);
        }
        if (eq_B_PA)
        {
            scoreB -= ((1.0 + float(P == C)) + float(eq_A_AA));
        }
        if (P == C)
        {
            scoreB -= float(eq_A_AA);
            scoreZ *= float(scoreE < 0.100000001490116119384765625);
        }
        if (eq_D_QA)
        {
            scoreD -= ((1.0 + float(G == Q)) + float(eq_A_AA));
        }
        if (G == Q)
        {
            scoreD -= float(eq_A_AA);
            scoreZ *= float(scoreE < 0.100000001490116119384765625);
        }
        float scoreFinal = ((scoreE + scoreB) + scoreD) + scoreZ;
        bool _1198 = min(scoreB, scoreD) > (-0.100000001490116119384765625);
        bool _1211;
        if (_1198)
        {
            bool _1203 = B_wall && D_tower;
            bool _1210;
            if (!_1203)
            {
                _1210 = B_tower && D_wall;
            }
            else
            {
                _1210 = _1203;
            }
            _1211 = _1210;
        }
        else
        {
            _1211 = _1198;
        }
        scoreFinal += (float(_1211) * 2.0);
        mixFactor *= (1.0 - step(1.89999997615814208984375, scoreFinal));
        return mix(vX, vE, vec3(mixFactor)) + (vec3(4.0) * (1.0 - step(0.89999997615814208984375, scoreFinal)));
    }
    if (eq_E_C)
    {
        if (comboA3)
        {
            return vX;
        }
        if (comboE3)
        {
            return mix(vX, vE, vec3(mixFactor));
        }
        bool _1257 = (B == A) && (B == PA);
        bool _1271;
        if (_1257)
        {
            _1271 = ((E == F) && (E == P)) && (E == PC);
        }
        else
        {
            _1271 = _1257;
        }
        if (_1271)
        {
            return vec3(8.0);
        }
        return mix(vX, vE, vec3(mixFactor));
    }
    if (eq_E_G)
    {
        if (comboA3)
        {
            return vX;
        }
        if (comboE3)
        {
            return mix(vX, vE, vec3(mixFactor));
        }
        bool _1304 = (D == A) && (D == QA);
        bool _1318;
        if (_1304)
        {
            _1318 = ((E == H) && (E == Q)) && (E == QG);
        }
        else
        {
            _1318 = _1304;
        }
        if (_1318)
        {
            return vec3(8.0);
        }
        return mix(vX, vE, vec3(mixFactor));
    }
    bool eq_A_B = A == B;
    bool eq_F_H = F == H;
    eq_B_P = B == P;
    eq_B_PC = B == PC;
    eq_B_PA = B == PA;
    eq_D_Q = D == Q;
    eq_D_QG = D == QG;
    eq_D_QA = D == QA;
    B_slope = (eq_B_PC && (!eq_B_P)) && (!eq_B_C);
    D_slope = (eq_D_QG && (!eq_D_Q)) && (!eq_D_G);
    B_tower = ((eq_B_P && (!eq_B_PC)) && (!eq_B_C)) && (!eq_B_PA);
    D_tower = ((eq_D_Q && (!eq_D_QG)) && (!eq_D_G)) && (!eq_D_QA);
    B_wall = (eq_B_C && (!eq_B_PC)) && (!eq_B_P);
    D_wall = (eq_D_G && (!eq_D_QG)) && (!eq_D_Q);
    if (!eq_A_B)
    {
        if (comboA3)
        {
            return vX + vec3(2.0);
        }
        bool _1414 = B_slope || B_tower;
        bool _1420;
        if (_1414)
        {
            _1420 = D_slope || D_tower;
        }
        else
        {
            _1420 = _1414;
        }
        if (_1420)
        {
            return vX + vec3(2.0);
        }
        if (B_slope && eq_A_P)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (D_slope && eq_A_Q)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if ((B_slope || D_slope) && eq_F_H)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (B_slope && (H == SG))
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (D_slope && (F == RC))
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if ((B_slope && eq_A_Q) && (Q == QG))
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if ((D_slope && eq_A_P) && (P == PC))
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
    }
    vec3 param_4 = vE;
    vec3 param_5 = vC;
    bool sim_EC = sim(param_4, param_5);
    vec3 param_6 = vE;
    vec3 param_7 = vG;
    bool sim_EG = sim(param_6, param_7);
    float E_lumDiff = mix(0.38196599483489990234375, 0.14589799940586090087890625, max(El - 0.8540999889373779296875, 0.0) * 6.85410022735595703125);
    bool _1554 = (((mixFactor < 0.100000001490116119384765625) && (!sim_EC)) && (!sim_EG)) && (E != I);
    bool _1563;
    if (_1554)
    {
        _1563 = abs(El - Fl) > E_lumDiff;
    }
    else
    {
        _1563 = _1554;
    }
    bool _1572;
    if (_1563)
    {
        _1572 = abs(El - Hl) > E_lumDiff;
    }
    else
    {
        _1572 = _1563;
    }
    if (_1572)
    {
        return vec3(4.0);
    }
    eq_E_F = E == F;
    eq_E_H = E == H;
    if (eq_B_C && eq_D_Q)
    {
        if ((((((P == PC) && (A == QA)) && (!eq_D_QG)) && eq_E_F) && (!eq_E_H)) && (H == I))
        {
            return vec3(8.0);
        }
        if (eq_A_B)
        {
            return vec3(4.0);
        }
        if ((B_wall && D_tower) && eq_E_F)
        {
            return vX;
        }
        return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
    }
    if ((D == G) && (B == P))
    {
        if ((((((Q == QG) && (A == PA)) && (!eq_B_PC)) && eq_E_H) && (!eq_E_F)) && (F == I))
        {
            return vec3(8.0);
        }
        if (eq_A_B)
        {
            return vec3(4.0);
        }
        if ((B_tower && D_wall) && eq_E_H)
        {
            return vX;
        }
        return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
    }
    En3 = eq_E_F && eq_E_H;
    if (En3 && (E == I))
    {
        if ((eq_B_C || eq_D_G) && eq_A_B)
        {
            return vec3(8.0);
        }
        bool _1703 = (eq_B_C || eq_D_G) || (mixFactor < 0.100000001490116119384765625);
        bool _1723;
        if (_1703)
        {
            bool _1712 = (E == S) == (E == SI);
            bool _1722;
            if (_1712)
            {
                _1722 = (E == R) == (E == RI);
            }
            else
            {
                _1722 = _1712;
            }
            _1723 = _1722;
        }
        else
        {
            _1723 = _1703;
        }
        if (_1723)
        {
            return vec3(8.0);
        }
        return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
    }
    if ((!eq_B_C) && (!eq_D_G))
    {
        if (comboA3 && eq_F_H)
        {
            return vX + vec3(2.0);
        }
        if ((comboA3 && eq_B_PC) && (C == CC))
        {
            return vX + vec3(2.0);
        }
        if ((comboA3 && eq_D_QG) && (G == GG))
        {
            return vX + vec3(2.0);
        }
        if (((((!eq_B_P) && (!eq_B_PC)) && (!eq_D_Q)) && (!eq_D_QG)) && (!En3))
        {
            return vec3(4.0);
        }
        if (eq_A_Q && sim_EC)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (eq_A_P && sim_EG)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (sim_EC && sim_EG)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
    }
    if (En3 && eq_A_B)
    {
        return vec3(8.0);
    }
    if (eq_F_H)
    {
        bool _1839 = eq_B_PC && (F == RC);
        bool _1848;
        if (!_1839)
        {
            _1848 = eq_D_QG && (H == SG);
        }
        else
        {
            _1848 = _1839;
        }
        if (_1848)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (eq_A_B)
        {
            return vec3(4.0);
        }
        if (eq_B_C || eq_D_G)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
        if (eq_B_PC || eq_D_QG)
        {
            return mix(vX, vE, vec3(mixFactor)) + vec3(2.0);
        }
    }
    return vec3(4.0);
}

vec3 admixL(vec3 vE, vec3 vX)
{
    vec3 param = vX;
    vec3 param_1 = vE;
    float mixFactor = 0.38196599483489990234375 * mixGate(param, param_1);
    return mix(vX, vE, vec3(mixFactor));
}

vec3 admixS(uint A, uint B, uint C, uint D, uint E, uint F, uint G, uint H, uint I, uint R, uint RC, uint RI, uint S, uint SG, uint SI, uint II, uint CC, vec3 vE, vec3 vF, vec3 vC)
{
    if ((F == C) || (F == I))
    {
        return vE;
    }
    if ((((F == RI) || (G == S)) || (R == RI)) && (R != I))
    {
        return vE;
    }
    bool _1920 = H == S;
    bool _1931;
    if (_1920)
    {
        _1931 = !((H == I) || (H == SG));
    }
    else
    {
        _1931 = _1920;
    }
    if (_1931)
    {
        return vE;
    }
    if ((R == RC) || (G == SG))
    {
        return vE;
    }
    bool _1951 = all(greaterThan(vE, vec3(0.920000016689300537109375)));
    bool _1961;
    if (_1951)
    {
        _1961 = (E == C) && (E == D);
    }
    else
    {
        _1961 = _1951;
    }
    bool _1972;
    if (_1961)
    {
        _1972 = !((E == RC) || (E == CC));
    }
    else
    {
        _1972 = _1961;
    }
    if (_1972)
    {
        return vE;
    }
    vec3 param = vF;
    vec3 param_1 = vE;
    float mixFactor = 0.38196599483489990234375 * mixGate(param, param_1);
    bool _1986 = E == C;
    bool _1996;
    if (_1986)
    {
        _1996 = (E == D) || (B == D);
    }
    else
    {
        _1996 = _1986;
    }
    if (_1996)
    {
        return mix(vF, vE, vec3(mixFactor));
    }
    vec3 param_2 = vE;
    vec3 param_3 = vC;
    bool sim_E_C = sim(param_2, param_3);
    if ((sim_E_C && (E == D)) && (B == C))
    {
        return mix(vF, vE, vec3(mixFactor));
    }
    bool _2031 = sim_E_C || (mixFactor > 0.100000001490116119384765625);
    bool _2041;
    if (_2031)
    {
        _2041 = (B == C) && (B == D);
    }
    else
    {
        _2041 = _2031;
    }
    if (_2041)
    {
        return mix(vF, vE, vec3(mixFactor));
    }
    return vE;
}

vec3 admixC(vec3 vX, vec3 vE)
{
    vec3 param = vX;
    vec3 param_1 = vE;
    float mixFactor = (mixGate(param, param_1) * (-0.38196599483489990234375)) + 1.0;
    return mix(vX, vE, vec3(mixFactor));
}

vec3 admixK(vec3 vX, vec3 vE)
{
    vec3 diff = vX - vE;
    float mixFactor = (dot(diff, diff) * 0.16665999591350555419921875) + 0.5;
    return mix(vX, vE, vec3(mixFactor));
}

void main()
{
    vec3 vE = texture(Source, vTexCoord + (vec2(0.0) * params.SourceSize.zw)).xyz;
    vec3 vB = texture(Source, vTexCoord + (vec2(0.0, -1.0) * params.SourceSize.zw)).xyz;
    vec3 vD = texture(Source, vTexCoord + (vec2(-1.0, 0.0) * params.SourceSize.zw)).xyz;
    vec3 vF = texture(Source, vTexCoord + (vec2(1.0, 0.0) * params.SourceSize.zw)).xyz;
    vec3 vH = texture(Source, vTexCoord + (vec2(0.0, 1.0) * params.SourceSize.zw)).xyz;
    FragColor = vec4(vE, 1.0);
    uint E = retrotubePackUnorm4x8(vec4(vE, 1.0));
    uint B = retrotubePackUnorm4x8(vec4(vB, 1.0));
    uint D = retrotubePackUnorm4x8(vec4(vD, 1.0));
    uint F = retrotubePackUnorm4x8(vec4(vF, 1.0));
    uint H = retrotubePackUnorm4x8(vec4(vH, 1.0));
    bool eq_E_D = E == D;
    bool eq_E_F = E == F;
    bool eq_E_B = E == B;
    bool eq_E_H = E == H;
    bool eq_B_H = B == H;
    bool eq_D_F = D == F;
    bool _2192 = eq_E_D && eq_E_F;
    bool _2199;
    if (!_2192)
    {
        _2199 = eq_E_B && eq_E_H;
    }
    else
    {
        _2199 = _2192;
    }
    bool _2206;
    if (!_2199)
    {
        _2206 = eq_B_H && eq_D_F;
    }
    else
    {
        _2206 = _2199;
    }
    bool skiprest = _2206;
    if (!skiprest)
    {
        vec3 vA = texture(Source, vTexCoord + (vec2(-1.0) * params.SourceSize.zw)).xyz;
        vec3 vC = texture(Source, vTexCoord + (vec2(1.0, -1.0) * params.SourceSize.zw)).xyz;
        vec3 vG = texture(Source, vTexCoord + (vec2(-1.0, 1.0) * params.SourceSize.zw)).xyz;
        vec3 vI = texture(Source, vTexCoord + (vec2(1.0) * params.SourceSize.zw)).xyz;
        uint A = retrotubePackUnorm4x8(vec4(vA, 1.0));
        uint C = retrotubePackUnorm4x8(vec4(vC, 1.0));
        uint G = retrotubePackUnorm4x8(vec4(vG, 1.0));
        uint I = retrotubePackUnorm4x8(vec4(vI, 1.0));
        uint P = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(0.0, -2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint Q = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-2.0, 0.0) * params.SourceSize.zw)).xyz, 1.0));
        uint R = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(2.0, 0.0) * params.SourceSize.zw)).xyz, 1.0));
        uint S = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(0.0, 2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint PA = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-1.0, -2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint PC = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(1.0, -2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint QA = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-2.0, -1.0) * params.SourceSize.zw)).xyz, 1.0));
        uint QG = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-2.0, 1.0) * params.SourceSize.zw)).xyz, 1.0));
        uint RC = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(2.0, -1.0) * params.SourceSize.zw)).xyz, 1.0));
        uint RI = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(2.0, 1.0) * params.SourceSize.zw)).xyz, 1.0));
        uint SG = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-1.0, 2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint SI = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(1.0, 2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint AA = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint CC = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(2.0, -2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint GG = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-2.0, 2.0) * params.SourceSize.zw)).xyz, 1.0));
        uint II = retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(2.0) * params.SourceSize.zw)).xyz, 1.0));
        vec3 J = vE;
        vec3 K = vE;
        vec3 L = vE;
        vec3 M = vE;
        vec2 pixelPos = vTexCoord * params.SourceSize.xy;
        ivec2 currPixel = ivec2(floor(pixelPos));
        ivec2 texSize = ivec2(params.SourceSize.xy);
        if ((currPixel.y - 1) < 0)
        {
            vB = vec3(1.2339999675750732421875);
        }
        if ((currPixel.x - 1) < 0)
        {
            vD = vec3(1.2339999675750732421875);
        }
        if ((currPixel.x + 1) >= texSize.x)
        {
            vF = vec3(1.2339999675750732421875);
        }
        if ((currPixel.y + 1) >= texSize.y)
        {
            vH = vec3(1.2339999675750732421875);
        }
        vec3 param = vB;
        float Bl = luma(param);
        vec3 param_1 = vD;
        float Dl = luma(param_1);
        vec3 param_2 = vE;
        float El = luma(param_2);
        vec3 param_3 = vF;
        float Fl = luma(param_3);
        vec3 param_4 = vH;
        float Hl = luma(param_4);
        bool eq_B_D = B == D;
        bool eq_B_F = B == F;
        bool eq_D_H = D == H;
        bool eq_F_H = F == H;
        bool oppoPix = eq_B_H || eq_D_F;
        bool slope1 = false;
        bool slope2 = false;
        bool slope3 = false;
        bool slope4 = false;
        bool slope1ok = false;
        bool slope2ok = false;
        bool slope3ok = false;
        bool slope4ok = false;
        bool slope1end = false;
        bool slope2end = false;
        bool slope3end = false;
        bool slope4end = false;
        bool _2658 = ((!eq_E_B) && (!eq_E_D)) && (!oppoPix);
        bool _2666;
        if (_2658)
        {
            _2666 = (!eq_D_H) && (!eq_B_F);
        }
        else
        {
            _2666 = _2658;
        }
        bool _2683;
        if (_2666)
        {
            bool _2671 = E == A;
            bool _2682;
            if (!_2671)
            {
                _2682 = (El >= Dl) && (El >= Bl);
            }
            else
            {
                _2682 = _2671;
            }
            _2683 = _2682;
        }
        else
        {
            _2683 = _2666;
        }
        bool _2713;
        if (_2683)
        {
            bool _2692 = (El < Dl) && (El < Bl);
            bool _2704;
            if (!_2692)
            {
                _2704 = !((A == B) || (A == D));
            }
            else
            {
                _2704 = _2692;
            }
            _2713 = (_2704 || (E != P)) || (E != Q);
        }
        else
        {
            _2713 = _2683;
        }
        bool _2770;
        if (_2713)
        {
            bool _2748;
            if (eq_B_D)
            {
                bool _2729 = ((E == A) || (B == PC)) || (D == QG);
                bool _2738;
                if (!_2729)
                {
                    vec3 param_5 = vE;
                    vec3 param_6 = vC;
                    _2738 = sim(param_5, param_6);
                }
                else
                {
                    _2738 = _2729;
                }
                bool _2747;
                if (!_2738)
                {
                    vec3 param_7 = vE;
                    vec3 param_8 = vG;
                    _2747 = sim(param_7, param_8);
                }
                else
                {
                    _2747 = _2738;
                }
                _2748 = _2747;
            }
            else
            {
                _2748 = eq_B_D;
            }
            bool _2769;
            if (!_2748)
            {
                vec3 param_9 = vB;
                vec3 param_10 = vD;
                bool _2756 = simb(param_9, param_10);
                bool _2768;
                if (_2756)
                {
                    _2768 = (eq_F_H || (E == C)) || (E == G);
                }
                else
                {
                    _2768 = _2756;
                }
                _2769 = _2768;
            }
            else
            {
                _2769 = _2748;
            }
            _2770 = _2769;
        }
        else
        {
            _2770 = _2713;
        }
        if (_2770)
        {
            uint param_11 = A;
            uint param_12 = B;
            uint param_13 = C;
            uint param_14 = D;
            uint param_15 = E;
            uint param_16 = F;
            uint param_17 = G;
            uint param_18 = H;
            uint param_19 = I;
            uint param_20 = P;
            uint param_21 = PA;
            uint param_22 = PC;
            uint param_23 = Q;
            uint param_24 = QA;
            uint param_25 = QG;
            uint param_26 = R;
            uint param_27 = RC;
            uint param_28 = RI;
            uint param_29 = S;
            uint param_30 = SG;
            uint param_31 = SI;
            uint param_32 = AA;
            uint param_33 = CC;
            uint param_34 = GG;
            float param_35 = El;
            float param_36 = Bl;
            float param_37 = Dl;
            float param_38 = Fl;
            float param_39 = Hl;
            vec3 param_40 = vE;
            vec3 param_41 = vB;
            vec3 param_42 = vD;
            vec3 param_43 = vC;
            vec3 param_44 = vG;
            J = admixX(param_11, param_12, param_13, param_14, param_15, param_16, param_17, param_18, param_19, param_20, param_21, param_22, param_23, param_24, param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33, param_34, param_35, param_36, param_37, param_38, param_39, param_40, param_41, param_42, param_43, param_44);
            slope1 = true;
            slope1ok = J.z < 1.10000002384185791015625;
            slope1end = J.z < 3.099999904632568359375;
            skiprest = J.z > 7.099999904632568359375;
            vec3 _2858;
            if (J.z > 3.099999904632568359375)
            {
                _2858 = vE;
            }
            else
            {
                vec3 _2866;
                if (J.z > 1.10000002384185791015625)
                {
                    _2866 = J - vec3(2.0);
                }
                else
                {
                    _2866 = J;
                }
                _2858 = _2866;
            }
            J = _2858;
        }
        bool _2877 = !slope1;
        bool _2888;
        if (_2877)
        {
            _2888 = ((!eq_E_B) && (!eq_E_F)) && (!oppoPix);
        }
        else
        {
            _2888 = _2877;
        }
        bool _2896;
        if (_2888)
        {
            _2896 = (!eq_B_D) && (!eq_F_H);
        }
        else
        {
            _2896 = _2888;
        }
        bool _2913;
        if (_2896)
        {
            bool _2901 = E == C;
            bool _2912;
            if (!_2901)
            {
                _2912 = (El >= Bl) && (El >= Fl);
            }
            else
            {
                _2912 = _2901;
            }
            _2913 = _2912;
        }
        else
        {
            _2913 = _2896;
        }
        bool _2943;
        if (_2913)
        {
            bool _2922 = (El < Bl) && (El < Fl);
            bool _2934;
            if (!_2922)
            {
                _2934 = !((C == B) || (C == F));
            }
            else
            {
                _2934 = _2922;
            }
            _2943 = (_2934 || (E != P)) || (E != R);
        }
        else
        {
            _2943 = _2913;
        }
        bool _3000;
        if (_2943)
        {
            bool _2978;
            if (eq_B_F)
            {
                bool _2959 = ((E == C) || (B == PA)) || (F == RI);
                bool _2968;
                if (!_2959)
                {
                    vec3 param_45 = vE;
                    vec3 param_46 = vA;
                    _2968 = sim(param_45, param_46);
                }
                else
                {
                    _2968 = _2959;
                }
                bool _2977;
                if (!_2968)
                {
                    vec3 param_47 = vE;
                    vec3 param_48 = vI;
                    _2977 = sim(param_47, param_48);
                }
                else
                {
                    _2977 = _2968;
                }
                _2978 = _2977;
            }
            else
            {
                _2978 = eq_B_F;
            }
            bool _2999;
            if (!_2978)
            {
                vec3 param_49 = vB;
                vec3 param_50 = vF;
                bool _2986 = simb(param_49, param_50);
                bool _2998;
                if (_2986)
                {
                    _2998 = (eq_D_H || (E == A)) || (E == I);
                }
                else
                {
                    _2998 = _2986;
                }
                _2999 = _2998;
            }
            else
            {
                _2999 = _2978;
            }
            _3000 = _2999;
        }
        else
        {
            _3000 = _2943;
        }
        if (_3000)
        {
            uint param_51 = C;
            uint param_52 = F;
            uint param_53 = I;
            uint param_54 = B;
            uint param_55 = E;
            uint param_56 = H;
            uint param_57 = A;
            uint param_58 = D;
            uint param_59 = G;
            uint param_60 = R;
            uint param_61 = RC;
            uint param_62 = RI;
            uint param_63 = P;
            uint param_64 = PC;
            uint param_65 = PA;
            uint param_66 = S;
            uint param_67 = SI;
            uint param_68 = SG;
            uint param_69 = Q;
            uint param_70 = QA;
            uint param_71 = QG;
            uint param_72 = CC;
            uint param_73 = II;
            uint param_74 = AA;
            float param_75 = El;
            float param_76 = Fl;
            float param_77 = Bl;
            float param_78 = Hl;
            float param_79 = Dl;
            vec3 param_80 = vE;
            vec3 param_81 = vF;
            vec3 param_82 = vB;
            vec3 param_83 = vI;
            vec3 param_84 = vA;
            K = admixX(param_51, param_52, param_53, param_54, param_55, param_56, param_57, param_58, param_59, param_60, param_61, param_62, param_63, param_64, param_65, param_66, param_67, param_68, param_69, param_70, param_71, param_72, param_73, param_74, param_75, param_76, param_77, param_78, param_79, param_80, param_81, param_82, param_83, param_84);
            slope2 = true;
            slope2ok = K.z < 1.10000002384185791015625;
            slope2end = K.z < 3.099999904632568359375;
            skiprest = K.z > 7.099999904632568359375;
            vec3 _3084;
            if (K.z > 3.099999904632568359375)
            {
                _3084 = vE;
            }
            else
            {
                vec3 _3092;
                if (K.z > 1.10000002384185791015625)
                {
                    _3092 = K - vec3(2.0);
                }
                else
                {
                    _3092 = K;
                }
                _3084 = _3092;
            }
            K = _3084;
        }
        bool _3106 = (!slope1) && (!skiprest);
        bool _3117;
        if (_3106)
        {
            _3117 = ((!eq_E_D) && (!eq_E_H)) && (!oppoPix);
        }
        else
        {
            _3117 = _3106;
        }
        bool _3125;
        if (_3117)
        {
            _3125 = (!eq_F_H) && (!eq_B_D);
        }
        else
        {
            _3125 = _3117;
        }
        bool _3142;
        if (_3125)
        {
            bool _3130 = E == G;
            bool _3141;
            if (!_3130)
            {
                _3141 = (El >= Hl) && (El >= Dl);
            }
            else
            {
                _3141 = _3130;
            }
            _3142 = _3141;
        }
        else
        {
            _3142 = _3125;
        }
        bool _3172;
        if (_3142)
        {
            bool _3151 = (El < Hl) && (El < Dl);
            bool _3163;
            if (!_3151)
            {
                _3163 = !((G == D) || (G == H));
            }
            else
            {
                _3163 = _3151;
            }
            _3172 = (_3163 || (E != S)) || (E != Q);
        }
        else
        {
            _3172 = _3142;
        }
        bool _3229;
        if (_3172)
        {
            bool _3207;
            if (eq_D_H)
            {
                bool _3188 = ((E == G) || (D == QA)) || (H == SI);
                bool _3197;
                if (!_3188)
                {
                    vec3 param_85 = vE;
                    vec3 param_86 = vA;
                    _3197 = sim(param_85, param_86);
                }
                else
                {
                    _3197 = _3188;
                }
                bool _3206;
                if (!_3197)
                {
                    vec3 param_87 = vE;
                    vec3 param_88 = vI;
                    _3206 = sim(param_87, param_88);
                }
                else
                {
                    _3206 = _3197;
                }
                _3207 = _3206;
            }
            else
            {
                _3207 = eq_D_H;
            }
            bool _3228;
            if (!_3207)
            {
                vec3 param_89 = vD;
                vec3 param_90 = vH;
                bool _3215 = simb(param_89, param_90);
                bool _3227;
                if (_3215)
                {
                    _3227 = (eq_B_F || (E == A)) || (E == I);
                }
                else
                {
                    _3227 = _3215;
                }
                _3228 = _3227;
            }
            else
            {
                _3228 = _3207;
            }
            _3229 = _3228;
        }
        else
        {
            _3229 = _3172;
        }
        if (_3229)
        {
            uint param_91 = G;
            uint param_92 = D;
            uint param_93 = A;
            uint param_94 = H;
            uint param_95 = E;
            uint param_96 = B;
            uint param_97 = I;
            uint param_98 = F;
            uint param_99 = C;
            uint param_100 = Q;
            uint param_101 = QG;
            uint param_102 = QA;
            uint param_103 = S;
            uint param_104 = SG;
            uint param_105 = SI;
            uint param_106 = P;
            uint param_107 = PA;
            uint param_108 = PC;
            uint param_109 = R;
            uint param_110 = RI;
            uint param_111 = RC;
            uint param_112 = GG;
            uint param_113 = AA;
            uint param_114 = II;
            float param_115 = El;
            float param_116 = Dl;
            float param_117 = Hl;
            float param_118 = Bl;
            float param_119 = Fl;
            vec3 param_120 = vE;
            vec3 param_121 = vD;
            vec3 param_122 = vH;
            vec3 param_123 = vA;
            vec3 param_124 = vI;
            L = admixX(param_91, param_92, param_93, param_94, param_95, param_96, param_97, param_98, param_99, param_100, param_101, param_102, param_103, param_104, param_105, param_106, param_107, param_108, param_109, param_110, param_111, param_112, param_113, param_114, param_115, param_116, param_117, param_118, param_119, param_120, param_121, param_122, param_123, param_124);
            slope3 = true;
            slope3ok = L.z < 1.10000002384185791015625;
            slope3end = L.z < 3.099999904632568359375;
            skiprest = L.z > 7.099999904632568359375;
            vec3 _3313;
            if (L.z > 3.099999904632568359375)
            {
                _3313 = vE;
            }
            else
            {
                vec3 _3321;
                if (L.z > 1.10000002384185791015625)
                {
                    _3321 = L - vec3(2.0);
                }
                else
                {
                    _3321 = L;
                }
                _3313 = _3321;
            }
            L = _3313;
        }
        bool _3338 = ((!slope2) && (!slope3)) && (!skiprest);
        bool _3349;
        if (_3338)
        {
            _3349 = ((!eq_E_F) && (!eq_E_H)) && (!oppoPix);
        }
        else
        {
            _3349 = _3338;
        }
        bool _3357;
        if (_3349)
        {
            _3357 = (!eq_B_F) && (!eq_D_H);
        }
        else
        {
            _3357 = _3349;
        }
        bool _3374;
        if (_3357)
        {
            bool _3362 = E == I;
            bool _3373;
            if (!_3362)
            {
                _3373 = (El >= Fl) && (El >= Hl);
            }
            else
            {
                _3373 = _3362;
            }
            _3374 = _3373;
        }
        else
        {
            _3374 = _3357;
        }
        bool _3404;
        if (_3374)
        {
            bool _3383 = (El < Fl) && (El < Hl);
            bool _3395;
            if (!_3383)
            {
                _3395 = !((I == F) || (I == H));
            }
            else
            {
                _3395 = _3383;
            }
            _3404 = (_3395 || (E != R)) || (E != S);
        }
        else
        {
            _3404 = _3374;
        }
        bool _3461;
        if (_3404)
        {
            bool _3439;
            if (eq_F_H)
            {
                bool _3420 = ((E == I) || (F == RC)) || (H == SG);
                bool _3429;
                if (!_3420)
                {
                    vec3 param_125 = vE;
                    vec3 param_126 = vC;
                    _3429 = sim(param_125, param_126);
                }
                else
                {
                    _3429 = _3420;
                }
                bool _3438;
                if (!_3429)
                {
                    vec3 param_127 = vE;
                    vec3 param_128 = vG;
                    _3438 = sim(param_127, param_128);
                }
                else
                {
                    _3438 = _3429;
                }
                _3439 = _3438;
            }
            else
            {
                _3439 = eq_F_H;
            }
            bool _3460;
            if (!_3439)
            {
                vec3 param_129 = vF;
                vec3 param_130 = vH;
                bool _3447 = simb(param_129, param_130);
                bool _3459;
                if (_3447)
                {
                    _3459 = (eq_B_D || (E == C)) || (E == G);
                }
                else
                {
                    _3459 = _3447;
                }
                _3460 = _3459;
            }
            else
            {
                _3460 = _3439;
            }
            _3461 = _3460;
        }
        else
        {
            _3461 = _3404;
        }
        if (_3461)
        {
            uint param_131 = I;
            uint param_132 = H;
            uint param_133 = G;
            uint param_134 = F;
            uint param_135 = E;
            uint param_136 = D;
            uint param_137 = C;
            uint param_138 = B;
            uint param_139 = A;
            uint param_140 = S;
            uint param_141 = SI;
            uint param_142 = SG;
            uint param_143 = R;
            uint param_144 = RI;
            uint param_145 = RC;
            uint param_146 = Q;
            uint param_147 = QG;
            uint param_148 = QA;
            uint param_149 = P;
            uint param_150 = PC;
            uint param_151 = PA;
            uint param_152 = II;
            uint param_153 = GG;
            uint param_154 = CC;
            float param_155 = El;
            float param_156 = Hl;
            float param_157 = Fl;
            float param_158 = Dl;
            float param_159 = Bl;
            vec3 param_160 = vE;
            vec3 param_161 = vH;
            vec3 param_162 = vF;
            vec3 param_163 = vG;
            vec3 param_164 = vC;
            M = admixX(param_131, param_132, param_133, param_134, param_135, param_136, param_137, param_138, param_139, param_140, param_141, param_142, param_143, param_144, param_145, param_146, param_147, param_148, param_149, param_150, param_151, param_152, param_153, param_154, param_155, param_156, param_157, param_158, param_159, param_160, param_161, param_162, param_163, param_164);
            slope4 = true;
            slope4ok = M.z < 1.10000002384185791015625;
            slope4end = M.z < 3.099999904632568359375;
            skiprest = M.z > 7.099999904632568359375;
            vec3 _3545;
            if (M.z > 3.099999904632568359375)
            {
                _3545 = vE;
            }
            else
            {
                vec3 _3553;
                if (M.z > 1.10000002384185791015625)
                {
                    _3553 = M - vec3(2.0);
                }
                else
                {
                    _3553 = M;
                }
                _3545 = _3553;
            }
            M = _3545;
        }
        if (slope4ok)
        {
            bool _3576 = ((R == F) && (R == G)) && (R != RC);
            bool _3586;
            if (_3576)
            {
                _3586 = (Q != G) || (Q == QA);
            }
            else
            {
                _3586 = _3576;
            }
            if (_3586)
            {
                vec3 param_165 = vE;
                vec3 param_166 = vH;
                L = admixL(param_165, param_166);
                skiprest = true;
            }
            bool _3604 = ((S == H) && (S == C)) && (S != SG);
            bool _3614;
            if (_3604)
            {
                _3614 = (P != C) || (P == PA);
            }
            else
            {
                _3614 = _3604;
            }
            if (_3614)
            {
                vec3 param_167 = vE;
                vec3 param_168 = vF;
                K = admixL(param_167, param_168);
                skiprest = true;
            }
        }
        if (slope3ok)
        {
            bool _3635 = ((Q == D) && (Q == I)) && (Q != QA);
            bool _3645;
            if (_3635)
            {
                _3645 = (R != I) || (R == RC);
            }
            else
            {
                _3645 = _3635;
            }
            if (_3645)
            {
                vec3 param_169 = vE;
                vec3 param_170 = vH;
                M = admixL(param_169, param_170);
                skiprest = true;
            }
            bool _3663 = ((S == H) && (S == A)) && (S != SI);
            bool _3673;
            if (_3663)
            {
                _3673 = (A != P) || (P == PC);
            }
            else
            {
                _3673 = _3663;
            }
            if (_3673)
            {
                vec3 param_171 = vE;
                vec3 param_172 = vD;
                J = admixL(param_171, param_172);
                skiprest = true;
            }
        }
        if (slope2ok)
        {
            bool _3694 = ((R == F) && (R == A)) && (R != RI);
            bool _3704;
            if (_3694)
            {
                _3704 = (A != Q) || (Q == QG);
            }
            else
            {
                _3704 = _3694;
            }
            if (_3704)
            {
                vec3 param_173 = vE;
                vec3 param_174 = vB;
                J = admixL(param_173, param_174);
                skiprest = true;
            }
            bool _3722 = ((P == B) && (P == I)) && (P != PA);
            bool _3732;
            if (_3722)
            {
                _3732 = (I != S) || (S == SG);
            }
            else
            {
                _3732 = _3722;
            }
            if (_3732)
            {
                vec3 param_175 = vE;
                vec3 param_176 = vF;
                M = admixL(param_175, param_176);
                skiprest = true;
            }
        }
        if (slope1ok)
        {
            bool _3753 = ((Q == D) && (Q == C)) && (Q != QG);
            bool _3763;
            if (_3753)
            {
                _3763 = (C != R) || (R == RI);
            }
            else
            {
                _3763 = _3753;
            }
            if (_3763)
            {
                vec3 param_177 = vE;
                vec3 param_178 = vB;
                K = admixL(param_177, param_178);
                skiprest = true;
            }
            bool _3781 = ((P == B) && (P == G)) && (P != PC);
            bool _3791;
            if (_3781)
            {
                _3791 = (G != S) || (S == SI);
            }
            else
            {
                _3791 = _3781;
            }
            if (_3791)
            {
                vec3 param_179 = vE;
                vec3 param_180 = vD;
                L = admixL(param_179, param_180);
                skiprest = true;
            }
        }
        if ((!skiprest) && (!oppoPix))
        {
            bool _3807 = !eq_E_H;
            bool _3818;
            if (_3807)
            {
                _3818 = !((H == A) || (H == C));
            }
            else
            {
                _3818 = _3807;
            }
            if (_3818)
            {
                bool _3825 = (!slope2) && (!eq_B_F);
                bool _3833;
                if (_3825)
                {
                    _3833 = (!slope3) && (!eq_D_H);
                }
                else
                {
                    _3833 = _3825;
                }
                bool _3841;
                if (_3833)
                {
                    _3841 = (!slope4end) && (!eq_F_H);
                }
                else
                {
                    _3841 = _3833;
                }
                if (((_3841 && (!eq_E_F)) && (R == H)) && (F == G))
                {
                    uint param_181 = A;
                    uint param_182 = B;
                    uint param_183 = C;
                    uint param_184 = D;
                    uint param_185 = E;
                    uint param_186 = F;
                    uint param_187 = G;
                    uint param_188 = H;
                    uint param_189 = I;
                    uint param_190 = R;
                    uint param_191 = RC;
                    uint param_192 = RI;
                    uint param_193 = S;
                    uint param_194 = SG;
                    uint param_195 = SI;
                    uint param_196 = II;
                    uint param_197 = CC;
                    vec3 param_198 = vE;
                    vec3 param_199 = vF;
                    vec3 param_200 = vC;
                    M = admixS(param_181, param_182, param_183, param_184, param_185, param_186, param_187, param_188, param_189, param_190, param_191, param_192, param_193, param_194, param_195, param_196, param_197, param_198, param_199, param_200);
                    skiprest = true;
                }
                bool _3897 = !skiprest;
                bool _3905;
                if (_3897)
                {
                    _3905 = (!slope1) && (!eq_B_D);
                }
                else
                {
                    _3905 = _3897;
                }
                bool _3913;
                if (_3905)
                {
                    _3913 = (!slope4) && (!eq_F_H);
                }
                else
                {
                    _3913 = _3905;
                }
                bool _3921;
                if (_3913)
                {
                    _3921 = (!slope3end) && (!eq_D_H);
                }
                else
                {
                    _3921 = _3913;
                }
                if (((_3921 && (!eq_E_D)) && (Q == H)) && (D == I))
                {
                    uint param_201 = C;
                    uint param_202 = B;
                    uint param_203 = A;
                    uint param_204 = F;
                    uint param_205 = E;
                    uint param_206 = D;
                    uint param_207 = I;
                    uint param_208 = H;
                    uint param_209 = G;
                    uint param_210 = Q;
                    uint param_211 = QA;
                    uint param_212 = QG;
                    uint param_213 = S;
                    uint param_214 = SI;
                    uint param_215 = SG;
                    uint param_216 = GG;
                    uint param_217 = AA;
                    vec3 param_218 = vE;
                    vec3 param_219 = vD;
                    vec3 param_220 = vA;
                    L = admixS(param_201, param_202, param_203, param_204, param_205, param_206, param_207, param_208, param_209, param_210, param_211, param_212, param_213, param_214, param_215, param_216, param_217, param_218, param_219, param_220);
                    skiprest = true;
                }
            }
            bool _3980 = (!skiprest) && (!eq_E_B);
            bool _3991;
            if (_3980)
            {
                _3991 = !((B == G) || (B == I));
            }
            else
            {
                _3991 = _3980;
            }
            if (_3991)
            {
                bool _3998 = (!slope1) && (!eq_B_D);
                bool _4006;
                if (_3998)
                {
                    _4006 = (!slope4) && (!eq_F_H);
                }
                else
                {
                    _4006 = _3998;
                }
                bool _4014;
                if (_4006)
                {
                    _4014 = (!slope2end) && (!eq_B_F);
                }
                else
                {
                    _4014 = _4006;
                }
                if (((_4014 && (!eq_E_F)) && (B == R)) && (A == F))
                {
                    uint param_221 = G;
                    uint param_222 = H;
                    uint param_223 = I;
                    uint param_224 = D;
                    uint param_225 = E;
                    uint param_226 = F;
                    uint param_227 = A;
                    uint param_228 = B;
                    uint param_229 = C;
                    uint param_230 = R;
                    uint param_231 = RI;
                    uint param_232 = RC;
                    uint param_233 = P;
                    uint param_234 = PA;
                    uint param_235 = PC;
                    uint param_236 = CC;
                    uint param_237 = II;
                    vec3 param_238 = vE;
                    vec3 param_239 = vF;
                    vec3 param_240 = vI;
                    K = admixS(param_221, param_222, param_223, param_224, param_225, param_226, param_227, param_228, param_229, param_230, param_231, param_232, param_233, param_234, param_235, param_236, param_237, param_238, param_239, param_240);
                    skiprest = true;
                }
                bool _4070 = !skiprest;
                bool _4078;
                if (_4070)
                {
                    _4078 = (!slope2) && (!eq_B_F);
                }
                else
                {
                    _4078 = _4070;
                }
                bool _4086;
                if (_4078)
                {
                    _4086 = (!slope3) && (!eq_D_H);
                }
                else
                {
                    _4086 = _4078;
                }
                bool _4094;
                if (_4086)
                {
                    _4094 = (!slope1end) && (!eq_B_D);
                }
                else
                {
                    _4094 = _4086;
                }
                if (((_4094 && (!eq_E_D)) && (B == Q)) && (C == D))
                {
                    uint param_241 = I;
                    uint param_242 = H;
                    uint param_243 = G;
                    uint param_244 = F;
                    uint param_245 = E;
                    uint param_246 = D;
                    uint param_247 = C;
                    uint param_248 = B;
                    uint param_249 = A;
                    uint param_250 = Q;
                    uint param_251 = QG;
                    uint param_252 = QA;
                    uint param_253 = P;
                    uint param_254 = PC;
                    uint param_255 = PA;
                    uint param_256 = AA;
                    uint param_257 = GG;
                    vec3 param_258 = vE;
                    vec3 param_259 = vD;
                    vec3 param_260 = vG;
                    J = admixS(param_241, param_242, param_243, param_244, param_245, param_246, param_247, param_248, param_249, param_250, param_251, param_252, param_253, param_254, param_255, param_256, param_257, param_258, param_259, param_260);
                    skiprest = true;
                }
            }
            bool _4153 = (!skiprest) && (!eq_E_D);
            bool _4164;
            if (_4153)
            {
                _4164 = !((D == C) || (D == I));
            }
            else
            {
                _4164 = _4153;
            }
            if (_4164)
            {
                bool _4171 = (!slope1) && (!eq_B_D);
                bool _4179;
                if (_4171)
                {
                    _4179 = (!slope4) && (!eq_F_H);
                }
                else
                {
                    _4179 = _4171;
                }
                bool _4187;
                if (_4179)
                {
                    _4187 = (!slope3end) && (!eq_D_H);
                }
                else
                {
                    _4187 = _4179;
                }
                if (((_4187 && (!eq_E_H)) && (D == S)) && (A == H))
                {
                    uint param_261 = C;
                    uint param_262 = F;
                    uint param_263 = I;
                    uint param_264 = B;
                    uint param_265 = E;
                    uint param_266 = H;
                    uint param_267 = A;
                    uint param_268 = D;
                    uint param_269 = G;
                    uint param_270 = S;
                    uint param_271 = SI;
                    uint param_272 = SG;
                    uint param_273 = Q;
                    uint param_274 = QA;
                    uint param_275 = QG;
                    uint param_276 = GG;
                    uint param_277 = II;
                    vec3 param_278 = vE;
                    vec3 param_279 = vH;
                    vec3 param_280 = vI;
                    L = admixS(param_261, param_262, param_263, param_264, param_265, param_266, param_267, param_268, param_269, param_270, param_271, param_272, param_273, param_274, param_275, param_276, param_277, param_278, param_279, param_280);
                    skiprest = true;
                }
                bool _4243 = !skiprest;
                bool _4251;
                if (_4243)
                {
                    _4251 = (!slope3) && (!eq_D_H);
                }
                else
                {
                    _4251 = _4243;
                }
                bool _4259;
                if (_4251)
                {
                    _4259 = (!slope2) && (!eq_B_F);
                }
                else
                {
                    _4259 = _4251;
                }
                bool _4267;
                if (_4259)
                {
                    _4267 = (!slope1end) && (!eq_B_D);
                }
                else
                {
                    _4267 = _4259;
                }
                if (((_4267 && (!eq_E_B)) && (P == D)) && (B == G))
                {
                    uint param_281 = I;
                    uint param_282 = F;
                    uint param_283 = C;
                    uint param_284 = H;
                    uint param_285 = E;
                    uint param_286 = B;
                    uint param_287 = G;
                    uint param_288 = D;
                    uint param_289 = A;
                    uint param_290 = P;
                    uint param_291 = PC;
                    uint param_292 = PA;
                    uint param_293 = Q;
                    uint param_294 = QG;
                    uint param_295 = QA;
                    uint param_296 = AA;
                    uint param_297 = CC;
                    vec3 param_298 = vE;
                    vec3 param_299 = vB;
                    vec3 param_300 = vC;
                    J = admixS(param_281, param_282, param_283, param_284, param_285, param_286, param_287, param_288, param_289, param_290, param_291, param_292, param_293, param_294, param_295, param_296, param_297, param_298, param_299, param_300);
                    skiprest = true;
                }
            }
            bool _4326 = (!skiprest) && (!eq_E_F);
            bool _4337;
            if (_4326)
            {
                _4337 = !((F == A) || (F == G));
            }
            else
            {
                _4337 = _4326;
            }
            if (_4337)
            {
                bool _4344 = (!slope2) && (!eq_B_F);
                bool _4352;
                if (_4344)
                {
                    _4352 = (!slope3) && (!eq_D_H);
                }
                else
                {
                    _4352 = _4344;
                }
                bool _4360;
                if (_4352)
                {
                    _4360 = (!slope4end) && (!eq_F_H);
                }
                else
                {
                    _4360 = _4352;
                }
                if (((_4360 && (!eq_E_H)) && (S == F)) && (H == C))
                {
                    uint param_301 = A;
                    uint param_302 = D;
                    uint param_303 = G;
                    uint param_304 = B;
                    uint param_305 = E;
                    uint param_306 = H;
                    uint param_307 = C;
                    uint param_308 = F;
                    uint param_309 = I;
                    uint param_310 = S;
                    uint param_311 = SG;
                    uint param_312 = SI;
                    uint param_313 = R;
                    uint param_314 = RC;
                    uint param_315 = RI;
                    uint param_316 = II;
                    uint param_317 = GG;
                    vec3 param_318 = vE;
                    vec3 param_319 = vH;
                    vec3 param_320 = vG;
                    M = admixS(param_301, param_302, param_303, param_304, param_305, param_306, param_307, param_308, param_309, param_310, param_311, param_312, param_313, param_314, param_315, param_316, param_317, param_318, param_319, param_320);
                    skiprest = true;
                }
                bool _4416 = !skiprest;
                bool _4424;
                if (_4416)
                {
                    _4424 = (!slope1) && (!eq_B_D);
                }
                else
                {
                    _4424 = _4416;
                }
                bool _4432;
                if (_4424)
                {
                    _4432 = (!slope4) && (!eq_F_H);
                }
                else
                {
                    _4432 = _4424;
                }
                bool _4440;
                if (_4432)
                {
                    _4440 = (!slope2end) && (!eq_B_F);
                }
                else
                {
                    _4440 = _4432;
                }
                if (((_4440 && (!eq_E_B)) && (P == F)) && (B == I))
                {
                    uint param_321 = G;
                    uint param_322 = D;
                    uint param_323 = A;
                    uint param_324 = H;
                    uint param_325 = E;
                    uint param_326 = B;
                    uint param_327 = I;
                    uint param_328 = F;
                    uint param_329 = C;
                    uint param_330 = P;
                    uint param_331 = PA;
                    uint param_332 = PC;
                    uint param_333 = R;
                    uint param_334 = RI;
                    uint param_335 = RC;
                    uint param_336 = CC;
                    uint param_337 = AA;
                    vec3 param_338 = vE;
                    vec3 param_339 = vB;
                    vec3 param_340 = vA;
                    K = admixS(param_321, param_322, param_323, param_324, param_325, param_326, param_327, param_328, param_329, param_330, param_331, param_332, param_333, param_334, param_335, param_336, param_337, param_338, param_339, param_340);
                    skiprest = true;
                }
            }
        }
        skiprest = (((skiprest || slope1) || slope2) || slope3) || slope4;
        bool _4517 = ((((!skiprest) && (Bl < El)) && (!eq_E_D)) && (!eq_E_F)) && eq_E_H;
        bool _4528;
        if (_4517)
        {
            _4528 = !((E == A) || (E == C));
        }
        else
        {
            _4528 = _4517;
        }
        bool _4542;
        if (_4528)
        {
            _4542 = ((E == G) && (E == I)) && (E == S);
        }
        else
        {
            _4542 = _4528;
        }
        float maxl;
        vec3 vT;
        if (_4542)
        {
            float B1 = float(B == A);
            float B2 = float(B == C);
            float DD = float(A == D);
            float FF = float(C == F);
            float sideFactor = (eq_D_F && (DD != FF)) ? 1.0 : (-0.14589799940586090087890625);
            Bl -= (((B1 + B2) + (B1 * B2)) * 0.38196599483489990234375);
            Dl = (Dl - step(El, Dl)) + (DD * sideFactor);
            Fl = (Fl - step(El, Fl)) + (FF * sideFactor);
            maxl = max(Bl, max(Dl, Fl));
            vec3 _4611;
            if (eq_B_D || eq_B_F)
            {
                _4611 = vB;
            }
            else
            {
                vec3 _4619;
                if (maxl <= Dl)
                {
                    _4619 = vD;
                }
                else
                {
                    bvec3 _4629 = bvec3(maxl <= Fl);
                    _4619 = vec3(_4629.x ? vF.x : vB.x, _4629.y ? vF.y : vB.y, _4629.z ? vF.z : vB.z);
                }
                _4611 = _4619;
            }
            vT = _4611;
            vec3 param_341 = vT;
            vec3 param_342 = vE;
            vT = admixC(param_341, param_342);
            bool nolink = ((!eq_D_F) && (DD == 0.0)) && (FF == 0.0);
            bvec3 _4653 = bvec3((Dl < 0.0) && nolink);
            J = vec3(_4653.x ? vE.x : vT.x, _4653.y ? vE.y : vT.y, _4653.z ? vE.z : vT.z);
            bvec3 _4661 = bvec3((Fl < 0.0) && nolink);
            K = vec3(_4661.x ? vE.x : vT.x, _4661.y ? vE.y : vT.y, _4661.z ? vE.z : vT.z);
            L = mix(vE, J, vec3(0.38196599483489990234375 * float(eq_D_F)));
            M = L;
            skiprest = true;
        }
        bool _4684 = ((((!skiprest) && (Hl < El)) && (!eq_E_D)) && (!eq_E_F)) && eq_E_B;
        bool _4695;
        if (_4684)
        {
            _4695 = !((E == G) || (E == I));
        }
        else
        {
            _4695 = _4684;
        }
        bool _4709;
        if (_4695)
        {
            _4709 = ((E == A) && (E == C)) && (E == P);
        }
        else
        {
            _4709 = _4695;
        }
        if (_4709)
        {
            float H1 = float(H == G);
            float H2 = float(H == I);
            float DD_1 = float(D == G);
            float FF_1 = float(F == I);
            float sideFactor_1 = (eq_D_F && (DD_1 != FF_1)) ? 1.0 : (-0.14589799940586090087890625);
            Hl -= (((H1 + H2) + (H1 * H2)) * 0.38196599483489990234375);
            Dl = (Dl - step(El, Dl)) + (DD_1 * sideFactor_1);
            Fl = (Fl - step(El, Fl)) + (FF_1 * sideFactor_1);
            maxl = max(Hl, max(Dl, Fl));
            vec3 _4775;
            if (eq_D_H || eq_F_H)
            {
                _4775 = vH;
            }
            else
            {
                vec3 _4783;
                if (maxl <= Dl)
                {
                    _4783 = vD;
                }
                else
                {
                    bvec3 _4793 = bvec3(maxl <= Fl);
                    _4783 = vec3(_4793.x ? vF.x : vH.x, _4793.y ? vF.y : vH.y, _4793.z ? vF.z : vH.z);
                }
                _4775 = _4783;
            }
            vT = _4775;
            vec3 param_343 = vT;
            vec3 param_344 = vE;
            vT = admixC(param_343, param_344);
            bool nolink_1 = ((!eq_D_F) && (DD_1 == 0.0)) && (FF_1 == 0.0);
            bvec3 _4817 = bvec3((Dl < 0.0) && nolink_1);
            L = vec3(_4817.x ? vE.x : vT.x, _4817.y ? vE.y : vT.y, _4817.z ? vE.z : vT.z);
            bvec3 _4825 = bvec3((Fl < 0.0) && nolink_1);
            M = vec3(_4825.x ? vE.x : vT.x, _4825.y ? vE.y : vT.y, _4825.z ? vE.z : vT.z);
            J = mix(vE, L, vec3(0.38196599483489990234375 * float(eq_D_F)));
            K = J;
            skiprest = true;
        }
        bool _4848 = ((((!skiprest) && (Fl < El)) && (!eq_E_B)) && (!eq_E_H)) && eq_E_D;
        bool _4859;
        if (_4848)
        {
            _4859 = !((E == C) || (E == I));
        }
        else
        {
            _4859 = _4848;
        }
        bool _4873;
        if (_4859)
        {
            _4873 = ((E == A) && (E == G)) && (E == Q);
        }
        else
        {
            _4873 = _4859;
        }
        if (_4873)
        {
            float F1 = float(F == C);
            float F2 = float(F == I);
            float BB = float(B == C);
            float HH = float(H == I);
            float sideFactor_2 = (eq_B_H && (BB != HH)) ? 1.0 : (-0.14589799940586090087890625);
            Fl -= (((F1 + F2) + (F1 * F2)) * 0.38196599483489990234375);
            Bl = (Bl - step(El, Bl)) + (BB * sideFactor_2);
            Hl = (Hl - step(El, Hl)) + (HH * sideFactor_2);
            maxl = max(Fl, max(Bl, Hl));
            vec3 _4939;
            if (eq_B_F || eq_F_H)
            {
                _4939 = vF;
            }
            else
            {
                vec3 _4947;
                if (maxl <= Bl)
                {
                    _4947 = vB;
                }
                else
                {
                    bvec3 _4957 = bvec3(maxl <= Hl);
                    _4947 = vec3(_4957.x ? vH.x : vF.x, _4957.y ? vH.y : vF.y, _4957.z ? vH.z : vF.z);
                }
                _4939 = _4947;
            }
            vT = _4939;
            vec3 param_345 = vT;
            vec3 param_346 = vE;
            vT = admixC(param_345, param_346);
            bool nolink_2 = ((!eq_B_H) && (BB == 0.0)) && (HH == 0.0);
            bvec3 _4981 = bvec3((Bl < 0.0) && nolink_2);
            K = vec3(_4981.x ? vE.x : vT.x, _4981.y ? vE.y : vT.y, _4981.z ? vE.z : vT.z);
            bvec3 _4989 = bvec3((Hl < 0.0) && nolink_2);
            M = vec3(_4989.x ? vE.x : vT.x, _4989.y ? vE.y : vT.y, _4989.z ? vE.z : vT.z);
            J = mix(vE, K, vec3(0.38196599483489990234375 * float(eq_B_H)));
            L = J;
            skiprest = true;
        }
        bool _5012 = ((((!skiprest) && (Dl < El)) && (!eq_E_B)) && (!eq_E_H)) && eq_E_F;
        bool _5023;
        if (_5012)
        {
            _5023 = !((E == A) || (E == G));
        }
        else
        {
            _5023 = _5012;
        }
        bool _5037;
        if (_5023)
        {
            _5037 = ((E == C) && (E == I)) && (E == R);
        }
        else
        {
            _5037 = _5023;
        }
        if (_5037)
        {
            float D1 = float(D == A);
            float D2 = float(D == G);
            float BB_1 = float(B == A);
            float HH_1 = float(H == G);
            float sideFactor_3 = (eq_B_H && (BB_1 != HH_1)) ? 1.0 : (-0.14589799940586090087890625);
            Dl -= (((D1 + D2) + (D1 * D2)) * 0.38196599483489990234375);
            Bl = (Bl - step(El, Bl)) + (BB_1 * sideFactor_3);
            Hl = (Hl - step(El, Hl)) + (HH_1 * sideFactor_3);
            maxl = max(Dl, max(Bl, Hl));
            vec3 _5103;
            if (eq_B_D || eq_D_H)
            {
                _5103 = vD;
            }
            else
            {
                vec3 _5111;
                if (maxl <= Bl)
                {
                    _5111 = vB;
                }
                else
                {
                    bvec3 _5121 = bvec3(maxl <= Hl);
                    _5111 = vec3(_5121.x ? vH.x : vD.x, _5121.y ? vH.y : vD.y, _5121.z ? vH.z : vD.z);
                }
                _5103 = _5111;
            }
            vT = _5103;
            vec3 param_347 = vT;
            vec3 param_348 = vE;
            vT = admixC(param_347, param_348);
            bool nolink_3 = ((!eq_B_H) && (BB_1 == 0.0)) && (HH_1 == 0.0);
            bvec3 _5145 = bvec3((Bl < 0.0) && nolink_3);
            J = vec3(_5145.x ? vE.x : vT.x, _5145.y ? vE.y : vT.y, _5145.z ? vE.z : vT.z);
            bvec3 _5153 = bvec3((Hl < 0.0) && nolink_3);
            L = vec3(_5153.x ? vE.x : vT.x, _5153.y ? vE.y : vT.y, _5153.z ? vE.z : vT.z);
            K = mix(vE, J, vec3(0.38196599483489990234375 * float(eq_B_H)));
            M = K;
            skiprest = true;
        }
        bool _5173 = ((((!skiprest) && (!eq_E_F)) && eq_E_D) && eq_B_F) && eq_F_H;
        bool _5183;
        if (_5173)
        {
            _5183 = (E == C) && (E == I);
        }
        else
        {
            _5183 = _5173;
        }
        bool _5193;
        if (_5183)
        {
            _5193 = (E == Q) || (El > Fl);
        }
        else
        {
            _5193 = _5183;
        }
        bool _5214;
        if (_5193)
        {
            _5214 = F != retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(3.0, 0.0) * params.SourceSize.zw)).xyz, 1.0));
        }
        else
        {
            _5214 = _5193;
        }
        if (_5214)
        {
            vec3 param_349 = vF;
            vec3 param_350 = vE;
            K = admixK(param_349, param_350);
            M = K;
            skiprest = true;
        }
        bool _5233 = ((((!skiprest) && (!eq_E_D)) && eq_E_F) && eq_B_D) && eq_D_H;
        bool _5243;
        if (_5233)
        {
            _5243 = (E == A) && (E == G);
        }
        else
        {
            _5243 = _5233;
        }
        bool _5253;
        if (_5243)
        {
            _5253 = (E == R) || (El > Dl);
        }
        else
        {
            _5253 = _5243;
        }
        bool _5274;
        if (_5253)
        {
            _5274 = D != retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(-3.0, 0.0) * params.SourceSize.zw)).xyz, 1.0));
        }
        else
        {
            _5274 = _5253;
        }
        if (_5274)
        {
            vec3 param_351 = vD;
            vec3 param_352 = vE;
            J = admixK(param_351, param_352);
            L = J;
            skiprest = true;
        }
        bool _5293 = ((((!skiprest) && (!eq_E_H)) && eq_E_B) && eq_D_H) && eq_F_H;
        bool _5303;
        if (_5293)
        {
            _5303 = (E == G) && (E == I);
        }
        else
        {
            _5303 = _5293;
        }
        bool _5313;
        if (_5303)
        {
            _5313 = (E == P) || (El > Hl);
        }
        else
        {
            _5313 = _5303;
        }
        bool _5333;
        if (_5313)
        {
            _5333 = H != retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(0.0, 3.0) * params.SourceSize.zw)).xyz, 1.0));
        }
        else
        {
            _5333 = _5313;
        }
        if (_5333)
        {
            vec3 param_353 = vH;
            vec3 param_354 = vE;
            L = admixK(param_353, param_354);
            M = L;
            skiprest = true;
        }
        bool _5352 = ((((!skiprest) && (!eq_E_B)) && eq_E_H) && eq_B_D) && eq_B_F;
        bool _5362;
        if (_5352)
        {
            _5362 = (E == A) && (E == C);
        }
        else
        {
            _5362 = _5352;
        }
        bool _5372;
        if (_5362)
        {
            _5372 = (E == S) || (El > Bl);
        }
        else
        {
            _5372 = _5362;
        }
        bool _5392;
        if (_5372)
        {
            _5392 = B != retrotubePackUnorm4x8(vec4(texture(Source, vTexCoord + (vec2(0.0, -3.0) * params.SourceSize.zw)).xyz, 1.0));
        }
        else
        {
            _5392 = _5372;
        }
        if (_5392)
        {
            vec3 param_355 = vB;
            vec3 param_356 = vE;
            J = admixK(param_355, param_356);
            K = J;
        }
        vec2 a = fract(pixelPos);
        vec3 _5407;
        if (a.x < 0.5)
        {
            bvec3 _5415 = bvec3(a.y < 0.5);
            _5407 = vec3(_5415.x ? J.x : L.x, _5415.y ? J.y : L.y, _5415.z ? J.z : L.z);
        }
        else
        {
            bvec3 _5423 = bvec3(a.y < 0.5);
            _5407 = vec3(_5423.x ? K.x : M.x, _5423.y ? K.y : M.y, _5423.z ? K.z : M.z);
        }
        FragColor.x = _5407.x;
        FragColor.y = _5407.y;
        FragColor.z = _5407.z;
    }
}

