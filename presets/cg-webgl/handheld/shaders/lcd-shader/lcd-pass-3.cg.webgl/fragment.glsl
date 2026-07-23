// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/shaders/lcd-shader -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/shaders/lcd-shader/lcd-pass-3.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.PASS1
//semantic main_fragment.IN
//semantic LCD_blending
//semantic original_blending
//var sampler2D PASS1.texture : TEXUNIT1 : _PASS11._texture 1 : 2 : 1
//var float2 IN.video_size :  :  : 3 : 0
//var float2 IN.texture_size :  :  : 3 : 0
//var float2 IN.output_size :  :  : 3 : 0
//var float IN.frame_count :  :  : 3 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN2._texture1 0 : 3 : 1
//var float LCD_blending :  : _LCD_blending : -1 : 1
//var float original_blending :  : _original_blending : -1 : 1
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
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec2 _TMP8;
vec2 _TMP10;
vec2 _TMP9;
float _TMP1;
float _TMP3;
vec4 _TMP0;
blur_coords _blur_coords1;
uniform pass_1 _PASS11;
uniform input _IN2;
float _a0019;
vec4 _adjacent_texel_10021;
vec4 _adjacent_texel_20021;
vec4 _adjacent_texel_30021;
vec4 _adjacent_texel_40021;
vec3 _LCD_color0021;
vec4 _COLOR0021;
vec3 _original_color0021;
vec2 _TMP22;
vec2 _TMP28;
vec2 _c0035;
vec2 _c0037;
vec2 _c0039;
vec2 _c0041;
uniform float _LCD_blending;
uniform float _original_blending;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _out_color;
    float _is_on_line;

    _blur_coords1._tex_coord_2 = vec2(float(gl_TexCoord[2].x), float(gl_TexCoord[2].y));
    _blur_coords1._lower_bound = vec2(float(gl_TexCoord[3].x), float(gl_TexCoord[3].y));
    _blur_coords1._tex_coord_1 = vec2(float(gl_TexCoord[1].x), float(gl_TexCoord[1].y));
    _blur_coords1._upper_bound = vec2(float(gl_TexCoord[4].x), float(gl_TexCoord[4].y));
    _TMP0 = texture2D(_IN2._texture1, gl_TexCoord[0].xy);
    _out_color = vec4(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z), float(_TMP0.w));
    _a0019 = _out_color.w - 5.00000000E-01;
    _TMP3 = abs(float(_a0019));
    _TMP1 = float(_TMP3);
    _is_on_line = float((_TMP1 < 9.96093750E-02));
    _COLOR0021 = _out_color;
    _TMP9 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_1.x), float(_blur_coords1._tex_coord_1.y)));
    _TMP8 = vec2(float(_TMP9.x), float(_TMP9.y));
    _TMP10 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP8.x), float(_TMP8.y)));
    _TMP22 = vec2(float(_TMP10.x), float(_TMP10.y));
    _TMP9 = min(vec2(float(_blur_coords1._upper_bound.x), float(_blur_coords1._upper_bound.y)), vec2(float(_blur_coords1._tex_coord_2.x), float(_blur_coords1._tex_coord_2.y)));
    _TMP8 = vec2(float(_TMP9.x), float(_TMP9.y));
    _TMP10 = max(vec2(float(_blur_coords1._lower_bound.x), float(_blur_coords1._lower_bound.y)), vec2(float(_TMP8.x), float(_TMP8.y)));
    _TMP28 = vec2(float(_TMP10.x), float(_TMP10.y));
    _c0035 = vec2(float(_TMP22.x), float(_TMP22.y));
    _TMP4 = texture2D(_IN2._texture1, _c0035);
    _adjacent_texel_10021 = vec4(float(_TMP4.x), float(_TMP4.y), float(_TMP4.z), float(_TMP4.w));
    _c0037 = vec2(float(_TMP28.x), float(_TMP28.y));
    _TMP5 = texture2D(_IN2._texture1, _c0037);
    _adjacent_texel_20021 = vec4(float(_TMP5.x), float(_TMP5.y), float(_TMP5.z), float(_TMP5.w));
    _c0039 = vec2(float(_TMP22.x), float(_TMP22.y));
    _TMP6 = texture2D(_PASS11._texture, _c0039);
    _adjacent_texel_30021 = vec4(float(_TMP6.x), float(_TMP6.y), float(_TMP6.z), float(_TMP6.w));
    _c0041 = vec2(float(_TMP28.x), float(_TMP28.y));
    _TMP7 = texture2D(_PASS11._texture, _c0041);
    _adjacent_texel_40021 = vec4(float(_TMP7.x), float(_TMP7.y), float(_TMP7.z), float(_TMP7.w));
    _LCD_color0021 = vec3(float((vec3(float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).x), float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).y), float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).z))*_LCD_blending).x), float((vec3(float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).x), float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).y), float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).z))*_LCD_blending).y), float((vec3(float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).x), float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).y), float(((_out_color.xyz - _adjacent_texel_10021.xyz) + (_out_color.xyz - _adjacent_texel_20021.xyz)).z))*_LCD_blending).z));
    _original_color0021 = vec3(float((vec3(float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).x), float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).y), float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).z))*_original_blending).x), float((vec3(float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).x), float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).y), float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).z))*_original_blending).y), float((vec3(float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).x), float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).y), float(((_out_color.xyz - _adjacent_texel_30021.xyz) + (_out_color.xyz - _adjacent_texel_40021.xyz)).z))*_original_blending).z));
    _COLOR0021.xyz = _out_color.xyz - (_original_color0021 + _LCD_color0021);
    _out_color = _COLOR0021*_is_on_line + _out_color*float(!bool(_is_on_line));
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
