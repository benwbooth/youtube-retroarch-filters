// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/handheld/console-border/shader-files -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: handheld/console-border/shader-files/gb-pass-4.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic main_fragment.PASS2
//semantic main_fragment.COLOR_PALETTE : TEXUNIT2
//semantic main_fragment.BACKGROUND : TEXUNIT3
//semantic contrast
//semantic screen_light
//semantic pixel_opacity
//semantic bg_smoothing
//semantic shadow_opacity
//semantic shadow_offset_x
//semantic shadow_offset_y
//semantic screen_offset_x
//semantic screen_offset_y
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  :  : 2 : 0
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var sampler2D IN.texture : TEXUNIT0 : _IN1._texture 0 : 2 : 1
//var sampler2D PASS2.texture : TEXUNIT1 : _PASS21._texture1 1 : 3 : 1
//var sampler2D COLOR_PALETTE : TEXUNIT2 : _COLOR_PALETTE1 2 : 4 : 1
//var sampler2D BACKGROUND : TEXUNIT3 : _BACKGROUND1 3 : 5 : 1
//var float contrast :  : _contrast : -1 : 1
//var float screen_light :  : _screen_light : -1 : 1
//var float pixel_opacity :  : _pixel_opacity : -1 : 1
//var float bg_smoothing :  : _bg_smoothing : -1 : 1
//var float shadow_opacity :  : _shadow_opacity : -1 : 1
//var float shadow_offset_x :  : _shadow_offset_x : -1 : 1
//var float shadow_offset_y :  : _shadow_offset_y : -1 : 1
//var float screen_offset_x :  : _screen_offset_x : -1 : 1
//var float screen_offset_y :  : _screen_offset_y : -1 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float2 texel : $vin.TEXCOORD1 : TEX1 : 1 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    sampler2D _texture;
};

struct pass_2 {
    sampler2D _texture1;
};

vec4 _ret_0;
float _TMP9;
vec4 _TMP8;
float _TMP7;
vec4 _TMP6;
float _TMP5;
vec4 _TMP4;
vec3 _TMP10;
vec3 _TMP12;
vec3 _TMP11;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform input _IN1;
uniform pass_2 _PASS21;
uniform sampler2D _COLOR_PALETTE1;
uniform sampler2D _BACKGROUND1;
vec2 _c0027;
vec2 _c0031;
vec3 _x0047;
vec3 _TMP48;
uniform float _contrast;
uniform float _screen_light;
uniform float _pixel_opacity;
uniform float _bg_smoothing;
uniform float _shadow_opacity;
uniform float _shadow_offset_x;
uniform float _shadow_offset_y;
uniform float _screen_offset_x;
uniform float _screen_offset_y;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _foreground;
    vec4 _background;
    vec4 _shadows;
    vec4 _out_color;

    _c0027 = gl_TexCoord[0].xy - vec2(_screen_offset_x*gl_TexCoord[1].x, _screen_offset_y*gl_TexCoord[1].y);
    _TMP0 = texture2D(_PASS21._texture1, _c0027);
    _foreground = vec4(float(_TMP0.x), float(_TMP0.y), float(_TMP0.z), float(_TMP0.w));
    _TMP1 = texture2D(_BACKGROUND1, gl_TexCoord[0].xy);
    _background = vec4(float(_TMP1.x), float(_TMP1.y), float(_TMP1.z), float(_TMP1.w));
    _c0031 = gl_TexCoord[0].xy - (vec2(_shadow_offset_x*gl_TexCoord[1].x, _shadow_offset_y*gl_TexCoord[1].y) + vec2(_screen_offset_x*gl_TexCoord[1].x, _screen_offset_y*gl_TexCoord[1].y));
    _TMP2 = texture2D(_IN1._texture, _c0031);
    _shadows = vec4(float(_TMP2.x), float(_TMP2.y), float(_TMP2.z), float(_TMP2.w));
    _background = vec4(float((vec4(float(_background.x), float(_background.y), float(_background.z), float(_background.w)) - vec4(float((_background - 5.00000000E-01).x), float((_background - 5.00000000E-01).y), float((_background - 5.00000000E-01).z), float((_background - 5.00000000E-01).w))*_bg_smoothing*float(float((_foreground.w > 0.00000000E+00)))).x), float((vec4(float(_background.x), float(_background.y), float(_background.z), float(_background.w)) - vec4(float((_background - 5.00000000E-01).x), float((_background - 5.00000000E-01).y), float((_background - 5.00000000E-01).z), float((_background - 5.00000000E-01).w))*_bg_smoothing*float(float((_foreground.w > 0.00000000E+00)))).y), float((vec4(float(_background.x), float(_background.y), float(_background.z), float(_background.w)) - vec4(float((_background - 5.00000000E-01).x), float((_background - 5.00000000E-01).y), float((_background - 5.00000000E-01).z), float((_background - 5.00000000E-01).w))*_bg_smoothing*float(float((_foreground.w > 0.00000000E+00)))).z), float((vec4(float(_background.x), float(_background.y), float(_background.z), float(_background.w)) - vec4(float((_background - 5.00000000E-01).x), float((_background - 5.00000000E-01).y), float((_background - 5.00000000E-01).z), float((_background - 5.00000000E-01).w))*_bg_smoothing*float(float((_foreground.w > 0.00000000E+00)))).w));
    _TMP4 = texture2D(_COLOR_PALETTE1, vec2( 2.50000000E-01, 5.00000000E-01));
    _TMP5 = -1.00000000E+00 + _background.x*1.99902344E+00;
    _TMP6 = texture2D(_COLOR_PALETTE1, vec2( 2.50000000E-01, 5.00000000E-01));
    _TMP7 = -1.00000000E+00 + _background.y*1.99902344E+00;
    _TMP8 = texture2D(_COLOR_PALETTE1, vec2( 2.50000000E-01, 5.00000000E-01));
    _TMP9 = -1.00000000E+00 + _background.z*1.99902344E+00;
    _x0047 = vec3(float((_TMP4.x + float(_TMP5))), float((_TMP6.y + float(_TMP7))), float((_TMP8.z + float(_TMP9))));
    _TMP11 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), vec3(float(_x0047.x), float(_x0047.y), float(_x0047.z)));
    _TMP10 = vec3(float(_TMP11.x), float(_TMP11.y), float(_TMP11.z));
    _TMP12 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), vec3(float(_TMP10.x), float(_TMP10.y), float(_TMP10.z)));
    _TMP48 = vec3(float(_TMP12.x), float(_TMP12.y), float(_TMP12.z));
    _out_color = vec4(float((vec4(float((_shadows*_shadows.w).x), float((_shadows*_shadows.w).y), float((_shadows*_shadows.w).z), float((_shadows*_shadows.w).w))*(_contrast*_shadow_opacity) + vec4(float(_TMP48.x), float(_TMP48.y), float(_TMP48.z), float(_background.w))*(1.00000000E+00 - float(_shadows.w)*_contrast*_shadow_opacity)).x), float((vec4(float((_shadows*_shadows.w).x), float((_shadows*_shadows.w).y), float((_shadows*_shadows.w).z), float((_shadows*_shadows.w).w))*(_contrast*_shadow_opacity) + vec4(float(_TMP48.x), float(_TMP48.y), float(_TMP48.z), float(_background.w))*(1.00000000E+00 - float(_shadows.w)*_contrast*_shadow_opacity)).y), float((vec4(float((_shadows*_shadows.w).x), float((_shadows*_shadows.w).y), float((_shadows*_shadows.w).z), float((_shadows*_shadows.w).w))*(_contrast*_shadow_opacity) + vec4(float(_TMP48.x), float(_TMP48.y), float(_TMP48.z), float(_background.w))*(1.00000000E+00 - float(_shadows.w)*_contrast*_shadow_opacity)).z), float((vec4(float((_shadows*_shadows.w).x), float((_shadows*_shadows.w).y), float((_shadows*_shadows.w).z), float((_shadows*_shadows.w).w))*(_contrast*_shadow_opacity) + vec4(float(_TMP48.x), float(_TMP48.y), float(_TMP48.z), float(_background.w))*(1.00000000E+00 - float(_shadows.w)*_contrast*_shadow_opacity)).w));
    _out_color = vec4(float((vec4(float((_foreground*_foreground.w).x), float((_foreground*_foreground.w).y), float((_foreground*_foreground.w).z), float((_foreground*_foreground.w).w))*(1.00000000E+00 - float((_foreground.w*_foreground.w))*_contrast) + vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w))*(_screen_light - float(_foreground.w)*_contrast*_pixel_opacity)).x), float((vec4(float((_foreground*_foreground.w).x), float((_foreground*_foreground.w).y), float((_foreground*_foreground.w).z), float((_foreground*_foreground.w).w))*(1.00000000E+00 - float((_foreground.w*_foreground.w))*_contrast) + vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w))*(_screen_light - float(_foreground.w)*_contrast*_pixel_opacity)).y), float((vec4(float((_foreground*_foreground.w).x), float((_foreground*_foreground.w).y), float((_foreground*_foreground.w).z), float((_foreground*_foreground.w).w))*(1.00000000E+00 - float((_foreground.w*_foreground.w))*_contrast) + vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w))*(_screen_light - float(_foreground.w)*_contrast*_pixel_opacity)).z), float((vec4(float((_foreground*_foreground.w).x), float((_foreground*_foreground.w).y), float((_foreground*_foreground.w).z), float((_foreground*_foreground.w).w))*(1.00000000E+00 - float((_foreground.w*_foreground.w))*_contrast) + vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w))*(_screen_light - float(_foreground.w)*_contrast*_pixel_opacity)).w));
    _ret_0 = vec4(float(_out_color.x), float(_out_color.y), float(_out_color.z), float(_out_color.w));
    gl_FragColor = _ret_0;
    return;
} // main end
