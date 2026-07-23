// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader/backup-3 -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/backup-3/lcd-pass-3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASS1
//semantic main_fragment.IN
//var sampler2D PASS1.texture : TEXUNIT1 : _PASS11._texture 1 : 2 : 1
//var float2 IN.video_size :  :  : 3 : 0
//var float2 IN.texture_size :  :  : 3 : 0
//var float2 IN.output_size :  :  : 3 : 0
//var float IN.frame_count :  :  : 3 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN2._texture1 0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float2 blur_coords.tex_coord_1 : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float2 blur_coords.tex_coord_2 : $vin.TEXCOORD2 : TEX2 : 1 : 1
//var float2 blur_coords.lower_bound : $vin.TEXCOORD3 : TEX3 : 1 : 1
//var float2 blur_coords.upper_bound : $vin.TEXCOORD4 : TEX4 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture1;
};

struct pass_1 {
    sampler2D _texture;
};

struct blur_coords {
    vec2 _tex_coord_1;
    vec2 _tex_coord_2;
    vec2 _lower_bound;
    vec2 _upper_bound;
};

vec4 _ret_0;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP5;
vec2 _TMP7;
vec2 _TMP6;
vec4 _TMP0;
blur_coords _blur_coords1;
uniform pass_1 _PASS11;
uniform input _IN2;
vec4 _adjacent_texel_10014;
vec4 _adjacent_texel_20014;
vec4 _adjacent_texel_30014;
vec4 _adjacent_texel_40014;
vec3 _LCD_color0014;
vec4 _COLOR0014;
vec3 _original_color0014;
vec2 _TMP15;
vec2 _TMP21;
vec2 _c0028;
vec2 _c0030;
vec2 _c0032;
vec2 _c0034;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;

    _blur_coords1._tex_coord_2 = vec2(float(gl_TexCoord[2].x), float(gl_TexCoord[2].y));
    _blur_coords1._lower_bound = vec2(float(gl_TexCoord[3].x), float(gl_TexCoord[3].y));
    _blur_coords1._tex_coord_1 = vec2(float(gl_TexCoord[1].x), float(gl_TexCoord[1].y));
    _blur_coords1._upper_bound = vec2(float(gl_TexCoord[4].x), float(gl_TexCoord[4].y));
    _TMP0 = texture2D(_IN2._texture1, gl_TexCoord[0].xy);
    _out_color = vec4(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z), float(_TMP0.w));
    if (_out_color.w > 0.00000000E+00 && _out_color.w < 1.00000000E+00) { // if begin
        _TMP6 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_1.x), float(_blur_coords1._tex_coord_1.y)));
        _TMP5 = vec2(float(_TMP6.x), float(_TMP6.y));
        _TMP7 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP5.x), float(_TMP5.y)));
        _TMP15 = vec2(float(_TMP7.x), float(_TMP7.y));
        _TMP6 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_2.x), float(_blur_coords1._tex_coord_2.y)));
        _TMP5 = vec2(float(_TMP6.x), float(_TMP6.y));
        _TMP7 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP5.x), float(_TMP5.y)));
        _TMP21 = vec2(float(_TMP7.x), float(_TMP7.y));
        _c0028 = vec2(float(_TMP15.x), float(_TMP15.y));
        _TMP1 = texture2D(_IN2._texture1, _c0028);
        _adjacent_texel_10014 = vec4(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z), float(_TMP1.w));
        _c0030 = vec2(float(_TMP21.x), float(_TMP21.y));
        _TMP2 = texture2D(_IN2._texture1, _c0030);
        _adjacent_texel_20014 = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), float(_TMP2.w));
        _c0032 = vec2(float(_TMP15.x), float(_TMP15.y));
        _TMP3 = texture2D(_PASS11._texture, _c0032);
        _adjacent_texel_30014 = vec4(float(_TMP3.x), float(_TMP3.y), float(_TMP3.z), float(_TMP3.w));
        _c0034 = vec2(float(_TMP21.x), float(_TMP21.y));
        _TMP4 = texture2D(_PASS11._texture, _c0034);
        _adjacent_texel_40014 = vec4(float(_TMP4.x), float(_TMP4.y), float(_TMP4.z), float(_TMP4.w));
        _LCD_color0014 = ((_out_color.xyz - _adjacent_texel_10014.xyz) + (_out_color.xyz - _adjacent_texel_20014.xyz))*2.50000000E-01;
        _original_color0014 = ((_out_color.xyz - _adjacent_texel_30014.xyz) + (_out_color.xyz - _adjacent_texel_40014.xyz))*2.50000000E-01;
        _COLOR0014.xyz = _out_color.xyz - (_original_color0014 + _LCD_color0014);
        _COLOR0014.w = 1.00000000E+00;
        _out_color = _COLOR0014;
    } // end if
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
