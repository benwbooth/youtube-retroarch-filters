#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OriginalHistorySize1;
    highp vec4 OutputSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float u_sharp;
    highp float u_warp;
    highp float u_overscanx;
    highp float u_overscany;
    highp float u_scan;
    highp float u_mask;
    highp float u_wid;
    highp float u_deconv;
    highp float u_brightb;
    highp float u_vignette;
    highp float u_smptec;
    highp float slot_str;
    highp float u_slot;
    highp float res_flash;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp vec2 barrel;
in highp vec2 invdims;
in highp vec2 maskpos;
layout(location = 0) out highp vec4 FragColor;
in highp vec2 ogl2pos;
highp mat3 smpte_c;
highp mat3 japan_d93;

highp float slot(highp vec2 pos)
{
    highp float odd = 1.0;
    if (fract(pos.x / (params.u_wid * 2.0)) < 0.5)
    {
        odd = 0.0;
    }
    return (params.slot_str * sin((pos.y + odd) * 3.1415927410125732421875)) + 1.0;
}

highp float res_glitch(highp vec2 uv)
{
    highp float flash_strength = 0.699999988079071044921875;
    highp float flash_width = 0.07999999821186065673828125;
    highp float flash_decay = 0.920000016689300537109375;
    highp float flashTimer = 0.0;
    highp float curx = global.OriginalSize.x;
    highp float cury = global.OriginalSize.y;
    highp float prevx = global.OriginalHistorySize1.x;
    highp float prevy = global.OriginalHistorySize1.y;
    if ((curx != prevx) || (cury != prevy))
    {
        flashTimer = 1.0;
    }
    flashTimer *= flash_decay;
    highp float y = uv.y;
    highp float bar = exp(-pow((y - 0.5) / flash_width, 2.0));
    return (flashTimer * bar) * flash_strength;
}

void main()
{
    smpte_c = mat3(vec3(0.840699970722198486328125, 0.08089999854564666748046875, 0.066299997270107269287109375), vec3(-0.0373000018298625946044921875, 0.995999991893768310546875, 0.0362999998033046722412109375), vec3(0.00889999978244304656982421875, -0.0410999990999698638916015625, 1.161900043487548828125));
    japan_d93 = mat3(vec3(1.06169998645782470703125, -0.11450000107288360595703125, 0.070200003683567047119140625), vec3(0.126100003719329833984375, 0.858500003814697265625, 0.01989999972283840179443359375), vec3(0.0196000002324581146240234375, -0.0606000013649463653564453125, 1.3596999645233154296875));
    highp vec2 _149;
    if (global.OriginalSize.y > 300.0)
    {
        _149 = vec2(0.0, mod(float(global.FrameCount), 2.0));
    }
    else
    {
        _149 = vec2(0.0);
    }
    highp vec2 interlace = _149;
    highp float interl_lines = (global.OriginalSize.y > 300.0) ? 0.5 : 1.0;
    highp vec2 uv = vTexCoord;
    highp vec2 pos = uv;
    highp vec2 n = (uv * 2.0) - vec2(1.0);
    highp float rsq = dot(n, n);
    n *= (1.0 + ((params.u_warp * rsq) * 1.5));
    n -= (n * (barrel * params.u_warp));
    n *= barrel;
    uv = (n + vec2(1.0)) * 0.5;
    highp vec2 corn = min(pos, vec2(1.0) - pos);
    corn.x = 0.00120000005699694156646728515625 / corn.x;
    highp float px = invdims.x;
    uv += ((interlace * 1.0) / vec2(global.SourceSize.y));
    highp vec2 offR = vec2(px, 0.0);
    highp vec2 offB = vec2(-px, 0.0);
    highp vec2 dx = vec2(1.0 / global.SourceSize.x, 0.0);
    highp vec3 colG = texture(Source, uv).xyz;
    highp vec3 colR = texture(Source, uv + offR).xyz;
    highp vec3 colB = texture(Source, uv + offB).xyz;
    highp vec3 col = vec3(colR.x, colG.y, colB.z);
    highp vec3 sharpl = texture(Source, uv - dx).xyz * (-params.u_sharp);
    highp vec3 sharpl2 = texture(Source, uv - (dx * 2.0)).xyz * (params.u_sharp * 0.100000001490116119384765625);
    highp vec3 sharpr = texture(Source, uv + dx).xyz * (-params.u_sharp);
    highp vec3 sharpr2 = texture(Source, uv + (dx * 2.0)).xyz * (params.u_sharp * 0.100000001490116119384765625);
    col = ((((col * (1.0 + (params.u_sharp * 1.7999999523162841796875))) + sharpl) + sharpr) + sharpl2) + sharpr2;
    if (params.u_smptec == 1.0)
    {
        col *= smpte_c;
    }
    if (params.u_smptec == 2.0)
    {
        col *= japan_d93;
    }
    highp float scan = (0.5 * sin(((((uv.y * global.SourceSize.y) * interl_lines) - 0.25) - interlace.y) * 6.28318500518798828125)) + 0.5;
    highp float mask = (0.5 * sin(maskpos.x * 3.1415927410125732421875)) + 0.5;
    col *= mix(1.0, scan, params.u_scan);
    if (params.u_slot == 1.0)
    {
        highp vec2 param = vTexCoord * global.OutputSize.xy;
        mask *= slot(param);
    }
    col *= mix(params.u_brightb, mask, params.u_mask);
    if (params.res_flash == 1.0)
    {
        highp vec2 param_1 = uv;
        col += vec3(res_glitch(param_1));
    }
    highp float vig = 1.0 - (params.u_vignette * pow(length(n), 1.5));
    col *= vig;
    if (params.u_warp > 0.0)
    {
        bool _448 = corn.y <= corn.x;
        bool _456;
        if (!_448)
        {
            _456 = corn.x < 9.9999997473787516355514526367188e-05;
        }
        else
        {
            _456 = _448;
        }
        if (_456)
        {
            col = vec3(0.0);
        }
    }
    FragColor = vec4(col, 1.0);
}

