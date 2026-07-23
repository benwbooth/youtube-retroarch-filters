// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader/backup -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/backup/lcd-pass-2.cg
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
//var float2 blur_coords.tex_coord_3 : $vin.TEXCOORD3 :  : 1 : 0
//var float2 blur_coords.tex_coord_4 : $vin.TEXCOORD4 :  : 1 : 0
//var float2 blur_coords.lower_bound : $vin.TEXCOORD5 : TEX5 : 1 : 1
//var float2 blur_coords.upper_bound : $vin.TEXCOORD6 : TEX6 : 1 : 1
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
    vec2 _tex_coord_3;
    vec2 _tex_coord_4;
    vec2 _lower_bound;
    vec2 _upper_bound;
};

vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP7;
vec2 _TMP9;
vec2 _TMP8;
blur_coords _blur_coords1;
uniform pass_1 _PASS11;
uniform input _IN2;
vec4 _adjacent_texel_10016;
vec4 _adjacent_texel_20016;
vec4 _COLOR0016;
vec2 _TMP17;
vec2 _TMP23;
vec2 _c0042;
vec2 _c0044;
vec2 _c0050;
vec2 _c0052;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;

    _blur_coords1._tex_coord_2 = vec2(float(gl_TexCoord[2].x), float(gl_TexCoord[2].y));
    _blur_coords1._lower_bound = vec2(float(gl_TexCoord[5].x), float(gl_TexCoord[5].y));
    _blur_coords1._upper_bound = vec2(float(gl_TexCoord[6].x), float(gl_TexCoord[6].y));
    _blur_coords1._tex_coord_1 = vec2(float(gl_TexCoord[1].x), float(gl_TexCoord[1].y));
    _out_color = texture2D(_PASS11._texture, gl_TexCoord[0].xy);
    if (_out_color.w == 0.00000000E+00) { // if begin
        _COLOR0016 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
        _TMP8 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_1.x), float(_blur_coords1._tex_coord_1.y)));
        _TMP7 = vec2(float(_TMP8.x), float(_TMP8.y));
        _TMP9 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP7.x), float(_TMP7.y)));
        _TMP17 = vec2(float(_TMP9.x), float(_TMP9.y));
        _TMP8 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_2.x), float(_blur_coords1._tex_coord_2.y)));
        _TMP7 = vec2(float(_TMP8.x), float(_TMP8.y));
        _TMP9 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP7.x), float(_TMP7.y)));
        _TMP23 = vec2(float(_TMP9.x), float(_TMP9.y));
        _c0042 = vec2(float(_TMP17.x), float(_TMP17.y));
        _TMP1 = texture2D(_IN2._texture1, _c0042);
        _adjacent_texel_10016 = vec4(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z), float(_TMP1.w));
        _c0044 = vec2(float(_TMP23.x), float(_TMP23.y));
        _TMP2 = texture2D(_IN2._texture1, _c0044);
        _adjacent_texel_20016 = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), float(_TMP2.w));
        _COLOR0016.xyz = _COLOR0016.xyz - ((_COLOR0016.xyz - _adjacent_texel_10016.xyz) + (_COLOR0016.xyz - _adjacent_texel_20016.xyz))*4.00390625E-01;
        _c0050 = vec2(float(_TMP17.x), float(_TMP17.y));
        _TMP5 = texture2D(_PASS11._texture, _c0050);
        _adjacent_texel_10016 = vec4(float(_TMP5.x), float(_TMP5.y), float(_TMP5.z), float(_TMP5.w));
        _c0052 = vec2(float(_TMP23.x), float(_TMP23.y));
        _TMP6 = texture2D(_PASS11._texture, _c0052);
        _adjacent_texel_20016 = vec4(float(_TMP6.x), float(_TMP6.y), float(_TMP6.z), float(_TMP6.w));
        _COLOR0016.xyz = _COLOR0016.xyz - ((_COLOR0016.xyz - _adjacent_texel_10016.xyz) + (_COLOR0016.xyz - _adjacent_texel_20016.xyz))*2.99804688E-01;
        _out_color = vec4(float(_COLOR0016.x), float(_COLOR0016.y), float(_COLOR0016.z), 1.00000000E+00);
    } // end if
    gl_FragColor = _out_color;
    return;
} // main end
