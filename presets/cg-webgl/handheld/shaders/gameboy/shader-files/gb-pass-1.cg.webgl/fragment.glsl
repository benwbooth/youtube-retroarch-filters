// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/gameboy/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/gameboy/shader-files/gb-pass-1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic blending_mode
//semantic adjacent_texel_alpha_blending
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN2._texture 0 : 2 : 1
//var float blending_mode :  : _blending_mode : -1 : 1
//var float adjacent_texel_alpha_blending :  : _adjacent_texel_alpha_blending : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float2 blur_coords.tex_coord_1 : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float2 blur_coords.tex_coord_2 : $vin.TEXCOORD2 : TEX2 : 1 : 1
//var float2 blur_coords.tex_coord_3 : $vin.TEXCOORD3 : TEX3 : 1 : 1
//var float2 blur_coords.tex_coord_4 : $vin.TEXCOORD4 : TEX4 : 1 : 1
//var float2 blur_coords.lower_bound : $vin.TEXCOORD5 : TEX5 : 1 : 1
//var float2 blur_coords.upper_bound : $vin.TEXCOORD6 : TEX6 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct blur_coords {
    vec2 _tex_coord_1;
    vec2 _tex_coord_2;
    vec2 _tex_coord_3;
    vec2 _tex_coord_4;
    vec2 _lower_bound;
    vec2 _upper_bound;
};

vec4 _ret_0;
float _TMP9;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP6;
vec2 _TMP8;
vec2 _TMP7;
vec4 _TMP0;
blur_coords _blur_coords1;
uniform input _IN2;
vec4 _adjacent_texel_10017;
vec4 _adjacent_texel_20017;
vec4 _adjacent_texel_30017;
vec4 _adjacent_texel_40017;
vec4 _COLOR0017;
vec2 _TMP18;
vec2 _TMP24;
vec2 _TMP30;
vec2 _TMP36;
vec2 _c0043;
vec2 _c0045;
vec2 _c0047;
vec2 _c0049;
float _x0051;
float _TMP52;
uniform float _blending_mode;
uniform float _adjacent_texel_alpha_blending;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;

    _blur_coords1._tex_coord_2 = vec2(float(gl_TexCoord[2].x), float(gl_TexCoord[2].y));
    _blur_coords1._lower_bound = vec2(float(gl_TexCoord[5].x), float(gl_TexCoord[5].y));
    _blur_coords1._tex_coord_3 = vec2(float(gl_TexCoord[3].x), float(gl_TexCoord[3].y));
    _blur_coords1._upper_bound = vec2(float(gl_TexCoord[6].x), float(gl_TexCoord[6].y));
    _blur_coords1._tex_coord_1 = vec2(float(gl_TexCoord[1].x), float(gl_TexCoord[1].y));
    _blur_coords1._tex_coord_4 = vec2(float(gl_TexCoord[4].x), float(gl_TexCoord[4].y));
    _TMP0 = texture2D(_IN2._texture, gl_TexCoord[0].xy);
    _out_color = vec4(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z), float(_TMP0.w));
    _TMP7 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_1.x), float(_blur_coords1._tex_coord_1.y)));
    _TMP6 = vec2(float(_TMP7.x), float(_TMP7.y));
    _TMP8 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP6.x), float(_TMP6.y)));
    _TMP18 = vec2(float(_TMP8.x), float(_TMP8.y));
    _TMP7 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_2.x), float(_blur_coords1._tex_coord_2.y)));
    _TMP6 = vec2(float(_TMP7.x), float(_TMP7.y));
    _TMP8 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP6.x), float(_TMP6.y)));
    _TMP24 = vec2(float(_TMP8.x), float(_TMP8.y));
    _TMP7 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_3.x), float(_blur_coords1._tex_coord_3.y)));
    _TMP6 = vec2(float(_TMP7.x), float(_TMP7.y));
    _TMP8 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP6.x), float(_TMP6.y)));
    _TMP30 = vec2(float(_TMP8.x), float(_TMP8.y));
    _TMP7 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_4.x), float(_blur_coords1._tex_coord_4.y)));
    _TMP6 = vec2(float(_TMP7.x), float(_TMP7.y));
    _TMP8 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP6.x), float(_TMP6.y)));
    _TMP36 = vec2(float(_TMP8.x), float(_TMP8.y));
    _c0043 = vec2(float(_TMP18.x), float(_TMP18.y));
    _TMP1 = texture2D(_IN2._texture, _c0043);
    _adjacent_texel_10017 = vec4(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z), float(_TMP1.w));
    _c0045 = vec2(float(_TMP24.x), float(_TMP24.y));
    _TMP2 = texture2D(_IN2._texture, _c0045);
    _adjacent_texel_20017 = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), float(_TMP2.w));
    _c0047 = vec2(float(_TMP30.x), float(_TMP30.y));
    _TMP3 = texture2D(_IN2._texture, _c0047);
    _adjacent_texel_30017 = vec4(float(_TMP3.x), float(_TMP3.y), float(_TMP3.z), float(_TMP3.w));
    _c0049 = vec2(float(_TMP36.x), float(_TMP36.y));
    _TMP4 = texture2D(_IN2._texture, _c0049);
    _adjacent_texel_40017 = vec4(float(_TMP4.x), float(_TMP4.y), float(_TMP4.z), float(_TMP4.w));
    _x0051 = float(float((_out_color.w == 0.00000000E+00))) + _blending_mode;
    _TMP9 = min(1.00000000E+00, _x0051);
    _TMP52 = max(0.00000000E+00, _TMP9);
    _COLOR0017.w = float((float(_out_color.w) - float(((_out_color.w - _adjacent_texel_10017.w) + (_out_color.w - _adjacent_texel_20017.w) + (_out_color.w - _adjacent_texel_30017.w) + (_out_color.w - _adjacent_texel_40017.w)))*_adjacent_texel_alpha_blending*_TMP52));
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_COLOR0017.w));
    gl_FragColor = _ret_0;
    return;
} // main end
