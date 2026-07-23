#version 300 es
precision highp float;
precision highp int;

vec2 _1165;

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
    highp float RVM_MODE_param;
    highp float RVM_WARP_param;
    highp float INPUT_BLUR_param;
    highp float RVM_DARK_param;
    highp float RVM_SCAN_DIV_param;
    highp float RVM_SCAN_MAX_param;
    highp float RETROTUBE_FIELD_10_RVM_linear_in;
    highp float RETROTUBE_FIELD_11_RVM_linear;
    highp float RVM_mask_mode_param;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
int RVM_MODE;
int RVM_MASK;
bool RVM_WARP;
highp float RVM_DARK;
highp float RVM_SCAN_DIV;
highp float RVM_SCAN_MAX;
highp float INPUT_BLUR;
bool RVM_input_is_linear;
bool RVM_output_is_linear;
highp float INPUT_DOT_X;
highp float INPUT_DOT_Y;

highp vec2 ratios()
{
    if (RVM_MODE == 0)
    {
        return vec2(0.00390625, 0.0416666679084300994873046875);
    }
    if (RVM_MODE == 1)
    {
        return vec2(0.000244140625, 0.0416666679084300994873046875);
    }
    if (RVM_MODE == 2)
    {
        return vec2(0.02083333395421504974365234375, 0.0416666679084300994873046875);
    }
}

highp vec4 retrotubeTextureGather(highp sampler2D textureSampler, highp vec2 coordinate, int component)
{
    ivec2 textureDimensions = textureSize(textureSampler, 0);
    ivec2 base = ivec2(floor((coordinate * vec2(textureDimensions)) - vec2(0.5)));
    ivec2 maximum = textureDimensions - ivec2(1);
    return vec4(texelFetch(textureSampler, clamp(base + ivec2(0, 1), ivec2(0), maximum), 0)[component], texelFetch(textureSampler, clamp(base + ivec2(1), ivec2(0), maximum), 0)[component], texelFetch(textureSampler, clamp(base + ivec2(1, 0), ivec2(0), maximum), 0)[component], texelFetch(textureSampler, clamp(base + ivec2(0), ivec2(0), maximum), 0)[component]);
}

highp float FromSrgb1(highp float c)
{
    highp float _216;
    if (RVM_input_is_linear)
    {
        _216 = c;
    }
    else
    {
        highp float _224;
        if (c <= 0.040449999272823333740234375)
        {
            _224 = c * 0.077399380505084991455078125;
        }
        else
        {
            _224 = pow((c * 0.94786727428436279296875) + 0.0521326996386051177978515625, 2.400000095367431640625);
        }
        _216 = _224;
    }
    return _216;
}

highp vec4 FromSrgb4(highp vec4 c)
{
    highp vec4 _243;
    if (RVM_input_is_linear)
    {
        _243 = c;
    }
    else
    {
        highp float param = c.x;
        highp float param_1 = c.y;
        highp float param_2 = c.z;
        highp float param_3 = c.w;
        _243 = vec4(FromSrgb1(param), FromSrgb1(param_1), FromSrgb1(param_2), FromSrgb1(param_3));
    }
    return _243;
}

highp vec4 RvmR4F(inout highp vec2 uv)
{
    uv *= (params.OutputSize.xy / vec2(INPUT_DOT_X, INPUT_DOT_Y));
    highp vec2 px = vec2(1.0) / params.SourceSize.xy;
    uv *= px;
    px *= 0.5;
    highp vec2 param = uv;
    int param_1 = 0;
    highp vec4 param_2 = retrotubeTextureGather(Source, param, param_1);
    highp vec4 o = FromSrgb4(param_2);
    return o;
}

highp vec4 RvmG4F(inout highp vec2 uv)
{
    uv *= (params.OutputSize.xy / vec2(INPUT_DOT_X, INPUT_DOT_Y));
    highp vec2 px = vec2(1.0) / params.SourceSize.xy;
    uv *= px;
    px *= 0.5;
    highp vec2 param = uv;
    int param_1 = 1;
    highp vec4 param_2 = retrotubeTextureGather(Source, param, param_1);
    highp vec4 o = FromSrgb4(param_2);
    return o;
}

highp vec4 RvmB4F(inout highp vec2 uv)
{
    uv *= (params.OutputSize.xy / vec2(INPUT_DOT_X, INPUT_DOT_Y));
    highp vec2 px = vec2(1.0) / params.SourceSize.xy;
    uv *= px;
    px *= 0.5;
    highp vec2 param = uv;
    int param_1 = 2;
    highp vec4 param_2 = retrotubeTextureGather(Source, param, param_1);
    highp vec4 o = FromSrgb4(param_2);
    return o;
}

highp vec2 RvmPolyF2(inout highp vec2 x)
{
    x = clamp(((-x) * x) + vec2(1.0), vec2(0.0), vec2(1.0));
    return x * x;
}

highp vec2 RvmMax3F2(highp vec2 a, highp vec2 b, highp vec2 c)
{
    return max(a, max(b, c));
}

highp vec3 energy_conservation_scanlines(highp vec2 ipos, highp vec2 inputSizeDivOutputSize, highp vec2 halfInputSize, highp vec2 rcpInputSize, highp vec2 twoDivOutputSize, highp float inputHeight, highp vec2 warp, highp float blur, highp vec4 blur4)
{
    highp vec2 vin2 = vec2(0.0);
    highp float vin = 0.0;
    highp vec2 pos;
    if (RVM_WARP)
    {
        pos = (ipos * twoDivOutputSize) - vec2(1.0);
        pos *= (vec2(1.0) + ((pos.yx * pos.yx) * warp));
        vin2 = clamp(pos * pos, vec2(0.0), vec2(1.0));
        vin = ((1.0 - vin2.x) * vin2.y) + vin2.x;
        vin = clamp(((-vin) * inputHeight) + inputHeight, 0.0, 1.0);
        pos = (pos * halfInputSize) + halfInputSize;
    }
    else
    {
        pos = ipos * inputSizeDivOutputSize;
    }
    highp vec2 gp = vec2(0.0);
    highp vec2 g;
    if (RVM_MODE == 0)
    {
        g = floor(pos + vec2(-1.5, -0.5)) + vec2(1.0);
        gp = g * rcpInputSize;
        g.y -= 0.5;
    }
    else
    {
        g = floor(pos + vec2(-0.5, -1.5)) + vec2(1.0);
        gp = g * rcpInputSize;
        g.x -= 0.5;
    }
    highp vec4 colBT = vec4(0.0);
    highp vec4 colRS;
    highp vec4 colGS;
    highp vec4 colBS;
    highp vec4 colRT;
    highp vec4 colGT;
    if (RVM_MODE == 0)
    {
        highp vec2 param = gp;
        highp vec4 _473 = RvmR4F(param);
        colRS = _473;
        highp vec2 param_1 = gp;
        highp vec4 _477 = RvmG4F(param_1);
        colGS = _477;
        highp vec2 param_2 = gp;
        highp vec4 _481 = RvmB4F(param_2);
        colBS = _481;
        gp.x += (2.0 * rcpInputSize.x);
        highp vec2 param_3 = gp;
        highp vec4 _493 = RvmR4F(param_3);
        colRT = _493;
        highp vec2 param_4 = gp;
        highp vec4 _497 = RvmG4F(param_4);
        colGT = _497;
        highp vec2 param_5 = gp;
        highp vec4 _500 = RvmB4F(param_5);
        colBT = _500;
    }
    else
    {
        highp vec2 param_6 = gp;
        highp vec4 _504 = RvmR4F(param_6);
        colRS = _504;
        highp vec2 param_7 = gp;
        highp vec4 _507 = RvmG4F(param_7);
        colGS = _507;
        highp vec2 param_8 = gp;
        highp vec4 _510 = RvmB4F(param_8);
        colBS = _510;
        gp.y += (2.0 * rcpInputSize.y);
        highp vec2 param_9 = gp;
        highp vec4 _520 = RvmR4F(param_9);
        colRT = _520;
        highp vec2 param_10 = gp;
        highp vec4 _523 = RvmG4F(param_10);
        colGT = _523;
        highp vec2 param_11 = gp;
        highp vec4 _526 = RvmB4F(param_11);
        colBT = _526;
    }
    highp float offB = 0.0;
    highp vec2 horT = vec2(0.0);
    highp vec2 offS;
    highp vec2 offT;
    highp vec2 horS;
    if (RVM_MODE == 0)
    {
        offB = pos.x - g.x;
        offS = (vec2(offB) * vec2(blur)) + blur4.xy;
        offT = (vec2(offB) * vec2(blur)) + blur4.zw;
        highp vec2 param_12 = offS;
        highp vec2 _559 = RvmPolyF2(param_12);
        horS = _559;
        highp vec2 param_13 = offT;
        highp vec2 _562 = RvmPolyF2(param_13);
        horT = _562;
    }
    else
    {
        offB = pos.y - g.y;
        offS = (vec2(offB) * vec2(blur)) + blur4.xy;
        offT = (vec2(offB) * vec2(blur)) + blur4.zw;
        highp vec2 param_14 = offS;
        highp vec2 _587 = RvmPolyF2(param_14);
        horS = _587;
        highp vec2 param_15 = offT;
        highp vec2 _590 = RvmPolyF2(param_15);
        horT = _590;
    }
    highp vec2 hor0 = horS + horT;
    highp float horD = 1.0 / (hor0.x + hor0.y);
    if (RVM_WARP)
    {
        horD *= vin;
    }
    highp vec2 colBL = vec2(0.0);
    highp vec2 colRL;
    highp vec2 colGL;
    if (RVM_MODE == 0)
    {
        highp vec2 colRU2 = (colRS.wz * horS) + (colRT.wz * horT);
        highp vec2 colGU2 = (colGS.wz * horS) + (colGT.wz * horT);
        highp vec2 colBU2 = (colBS.wz * horS) + (colBT.wz * horT);
        highp vec2 colRD2 = (colRS.xy * horS) + (colRT.xy * horT);
        highp vec2 colGD2 = (colGS.xy * horS) + (colGT.xy * horT);
        highp vec2 colBD2 = (colBS.xy * horS) + (colBT.xy * horT);
        colRL = vec2(colRU2.x + colRU2.y, colRD2.x + colRD2.y);
        colGL = vec2(colGU2.x + colGU2.y, colGD2.x + colGD2.y);
        colBL = vec2(colBU2.x + colBU2.y, colBD2.x + colBD2.y);
    }
    else
    {
        colRL = (((colRS.wz * horS.xx) + (colRS.xy * horS.yy)) + (colRT.wz * horT.xx)) + (colRT.xy * horT.yy);
        colGL = (((colGS.wz * horS.xx) + (colGS.xy * horS.yy)) + (colGT.wz * horT.xx)) + (colGT.xy * horT.yy);
        colBL = (((colBS.wz * horS.xx) + (colBS.xy * horS.yy)) + (colBT.wz * horT.xx)) + (colBT.xy * horT.yy);
    }
    colRL *= vec2(horD);
    colGL *= vec2(horD);
    colBL *= vec2(horD);
    highp vec2 nrmL = vec2(0.0);
    highp float offY = 0.0;
    highp vec2 scnL;
    if (RVM_MODE == 0)
    {
        highp vec2 param_16 = colRL;
        highp vec2 param_17 = colGL;
        highp vec2 param_18 = colBL;
        highp vec2 colML = RvmMax3F2(param_16, param_17, param_18);
        colML = sqrt(colML);
        scnL = (colML * vec2(RVM_SCAN_MAX - (RVM_SCAN_DIV * RVM_SCAN_MAX), RVM_SCAN_MAX - (RVM_SCAN_DIV * RVM_SCAN_MAX))) + vec2(RVM_SCAN_DIV * RVM_SCAN_MAX, RVM_SCAN_DIV * RVM_SCAN_MAX);
        offY = pos.y - g.y;
        scnL.x = offY * scnL.x;
        scnL.y = ((-offY) * scnL.y) + scnL.y;
        scnL = min(vec2(0.5), scnL);
        scnL = cos(scnL * vec2(6.283185482025146484375));
        scnL = (scnL * vec2(0.5)) + vec2(0.5);
        nrmL = vec2(1.0) - colML;
        nrmL = (nrmL * vec2(((RVM_SCAN_DIV * RVM_SCAN_MAX) / RVM_SCAN_MAX) - 1.0, ((RVM_SCAN_DIV * RVM_SCAN_MAX) / RVM_SCAN_MAX) - 1.0)) + vec2(1.0);
        scnL *= nrmL;
    }
    else
    {
        highp float offX = pos.x - g.x;
        scnL = vec2(1.0 - offX, offX);
    }
    colRL *= scnL;
    colGL *= scnL;
    colBL *= scnL;
    highp vec3 col;
    col.x = colRL.x + colRL.y;
    col.y = colGL.x + colGL.y;
    col.z = colBL.x + colBL.y;
    return col;
}

highp vec3 energy_conservation_mask(inout highp vec3 col, inout highp vec2 ipos)
{
    highp float lim = 0.0;
    highp vec3 amp = vec3(0.0);
    highp vec3 colD;
    if (RVM_MASK == 1)
    {
        lim = 1.0 / (0.3333333432674407958984375 + (0.666666686534881591796875 * RVM_DARK));
        colD = col * col;
        colD *= RVM_DARK;
        amp = vec3(1.0) / (vec3((lim * 1.0) / 3.0, (lim * 1.0) / 3.0, (lim * 1.0) / 3.0) + (vec3((lim * 2.0) / 3.0, (lim * 2.0) / 3.0, (lim * 2.0) / 3.0) * col));
        ipos.x = fract(ipos.x * 0.3333333432674407958984375);
        col *= amp;
        colD *= amp;
        if (ipos.x < 0.3333333432674407958984375)
        {
            colD.x = col.x;
        }
        else
        {
            if (ipos.x < 0.666666686534881591796875)
            {
                colD.y = col.y;
            }
            else
            {
                colD.z = col.z;
            }
        }
        return colD;
    }
    if (RVM_MASK == 2)
    {
        lim = 1.0 / (0.25 + (0.75 * RVM_DARK));
        if (fract(ipos.x * 0.16666667163372039794921875) > 0.5)
        {
            ipos.y += 2.0;
        }
        ipos.y = fract(ipos.y * 0.25);
        colD = col * col;
        colD *= RVM_DARK;
        amp = vec3(1.0) / (vec3((lim * 3.0) / 12.0, (lim * 3.0) / 12.0, (lim * 3.0) / 12.0) + (vec3((lim * 9.0) / 12.0, (lim * 9.0) / 12.0, (lim * 9.0) / 12.0) * col));
        ipos.x = fract(ipos.x * 0.3333333432674407958984375);
        col *= amp;
        colD *= amp;
        if (ipos.y > 0.25)
        {
            if (ipos.x < 0.3333333432674407958984375)
            {
                colD.x = col.x;
            }
            else
            {
                if (ipos.x < 0.666666686534881591796875)
                {
                    colD.y = col.y;
                }
                else
                {
                    colD.z = col.z;
                }
            }
        }
        return colD;
    }
    return col;
}

highp float ToSrgb1(highp float c)
{
    highp float _1104;
    if (c < 0.003130800090730190277099609375)
    {
        _1104 = c * 12.9200000762939453125;
    }
    else
    {
        _1104 = (1.05499994754791259765625 * pow(c, 0.416660010814666748046875)) - 0.054999999701976776123046875;
    }
    return _1104;
}

highp vec3 ToSrgb(highp vec3 c)
{
    highp vec3 _1122;
    if (RVM_output_is_linear)
    {
        _1122 = c;
    }
    else
    {
        highp float param = c.x;
        highp float param_1 = c.y;
        highp float param_2 = c.z;
        _1122 = vec3(ToSrgb1(param), ToSrgb1(param_1), ToSrgb1(param_2));
    }
    return _1122;
}

highp vec4 RVM(highp vec2 coord)
{
    highp vec2 res = params.OutputSize.xy / vec2(INPUT_DOT_X, INPUT_DOT_Y);
    highp vec4 fragColor = vec4(0.0);
    highp vec2 param = coord;
    highp vec2 param_1 = res / params.OutputSize.xy;
    highp vec2 param_2 = res * vec2(0.5);
    highp vec2 param_3 = vec2(1.0) / res;
    highp vec2 param_4 = vec2(2.0) / params.OutputSize.xy;
    highp float param_5 = res.y;
    highp vec2 param_6 = ratios();
    highp float param_7 = INPUT_BLUR;
    highp vec4 param_8 = vec4(0.5 * INPUT_BLUR, (-0.5) * INPUT_BLUR, (-1.5) * INPUT_BLUR, (-2.5) * INPUT_BLUR);
    highp vec3 _1214 = energy_conservation_scanlines(param, param_1, param_2, param_3, param_4, param_5, param_6, param_7, param_8);
    fragColor.x = _1214.x;
    fragColor.y = _1214.y;
    fragColor.z = _1214.z;
    highp vec3 param_9 = fragColor.xyz;
    highp vec2 param_10 = coord;
    highp vec3 _1226 = energy_conservation_mask(param_9, param_10);
    fragColor.x = _1226.x;
    fragColor.y = _1226.y;
    fragColor.z = _1226.z;
    highp vec3 param_11 = fragColor.xyz;
    return vec4(ToSrgb(param_11), 1.0);
}

void main()
{
    RVM_MODE = int(params.RVM_MODE_param);
    RVM_MASK = int(params.RVM_mask_mode_param);
    RVM_WARP = params.RVM_WARP_param != 0.0;
    RVM_DARK = params.RVM_DARK_param;
    RVM_SCAN_DIV = params.RVM_SCAN_DIV_param;
    RVM_SCAN_MAX = params.RVM_SCAN_MAX_param;
    INPUT_BLUR = params.INPUT_BLUR_param;
    RVM_input_is_linear = params.RETROTUBE_FIELD_10_RVM_linear_in != 0.0;
    RVM_output_is_linear = params.RETROTUBE_FIELD_11_RVM_linear != 0.0;
    INPUT_DOT_X = params.OutputSize.x * params.SourceSize.z;
    INPUT_DOT_Y = params.OutputSize.y * params.SourceSize.w;
    highp vec2 param = vTexCoord * params.OutputSize.xy;
    FragColor = RVM(param);
}

