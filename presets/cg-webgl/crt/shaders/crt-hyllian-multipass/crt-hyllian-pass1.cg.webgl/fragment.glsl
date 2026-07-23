// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders/crt-hyllian-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/crt-hyllian-multipass/crt-hyllian-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s_p : TEXUNIT0
//semantic main_fragment.PASSPREV1
//semantic main_fragment.IN
//semantic OutputGamma
//semantic PHOSPHOR
//semantic COLOR_BOOST
//semantic RED_BOOST
//semantic GREEN_BOOST
//semantic BLUE_BOOST
//semantic SCANLINES_STRENGTH
//semantic BEAM_MIN_WIDTH
//semantic BEAM_MAX_WIDTH
//var sampler2D s_p : TEXUNIT0 : _s_p1 0 : 1 : 1
//var float2 PASSPREV1.video_size :  : _PASSPREV11._video_size : 2 : 1
//var float2 PASSPREV1.texture_size :  : _PASSPREV11._texture_size : 2 : 1
//var sampler2D PASSPREV1.texture :  :  : 2 : 0
//var float2 IN.video_size :  :  : 3 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 3 : 1
//var float2 IN.output_size :  : _IN1._output_size : 3 : 1
//var float IN.frame_count :  :  : 3 : 0
//var float IN.frame_direction :  :  : 3 : 0
//var float IN.frame_rotation :  :  : 3 : 0
//var float OutputGamma :  : _OutputGamma : -1 : 1
//var float PHOSPHOR :  : _PHOSPHOR : -1 : 1
//var float COLOR_BOOST :  : _COLOR_BOOST : -1 : 1
//var float RED_BOOST :  : _RED_BOOST : -1 : 1
//var float GREEN_BOOST :  : _GREEN_BOOST : -1 : 1
//var float BLUE_BOOST :  : _BLUE_BOOST : -1 : 1
//var float SCANLINES_STRENGTH :  : _SCANLINES_STRENGTH : -1 : 1
//var float BEAM_MIN_WIDTH :  : _BEAM_MIN_WIDTH : -1 : 1
//var float BEAM_MAX_WIDTH :  : _BEAM_MAX_WIDTH : -1 : 1
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct prev {
    vec2 _video_size;
    vec2 _texture_size;
    sampler2D _texture;
};

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec2 _texCoord;
};

vec4 _ret_0;
float _TMP13;
float _TMP12;
float _TMP11;
vec3 _TMP5;
float _TMP4;
float _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
vec3 _TMP6;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform sampler2D _s_p1;
uniform prev _PASSPREV11;
uniform input _IN1;
vec2 _c0033;
vec3 _TMP40;
vec3 _x0041;
vec3 _TMP46;
vec3 _x0047;
vec3 _TMP52;
vec3 _x0053;
vec3 _TMP62;
vec3 _x0063;
vec3 _TMP72;
vec3 _x0073;
float _c0079;
float _a0081;
vec3 _b0093;
uniform float _OutputGamma;
uniform float _PHOSPHOR;
uniform float _COLOR_BOOST;
uniform float _RED_BOOST;
uniform float _GREEN_BOOST;
uniform float _BLUE_BOOST;
uniform float _SCANLINES_STRENGTH;
uniform float _BEAM_MIN_WIDTH;
uniform float _BEAM_MAX_WIDTH;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _TextureSize;
    vec3 _color;
    vec2 _dy;
    vec2 _pix_coord;
    vec2 _tc;
    vec2 _fp;
    float _pos1;
    vec3 _lum0;
    vec3 _lum1;
    float _mod_factor;
    vec3 _dotMaskWeights;

    _TextureSize = vec2(_PASSPREV11._texture_size.x, _IN1._texture_size1.y);
    _dy = vec2(0.00000000E+00, 1.00000000E+00/_TextureSize.y);
    _pix_coord = gl_TexCoord[0].xy*_TextureSize + vec2( 0.00000000E+00, 5.00000000E-01);
    _TMP0 = floor(_pix_coord);
    _tc = (_TMP0 + vec2( 0.00000000E+00, 5.00000000E-01))/_TextureSize;
    _fp = fract(_pix_coord);
    _c0033 = _tc - _dy;
    _TMP1 = texture2D(_s_p1, _c0033);
    _TMP2 = texture2D(_s_p1, _tc);
    _pos1 = 1.00000000E+00 - _fp.y;
    _lum0 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH) + _TMP1.xyz*(vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH) - vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH));
    _lum1 = vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH) + _TMP2.xyz*(vec3(_BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH, _BEAM_MAX_WIDTH) - vec3(_BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH, _BEAM_MIN_WIDTH));
    _x0041 = _fp.y/(_lum0 + 1.00000001E-07);
    _TMP6 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0041);
    _TMP40 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP6);
    _x0047 = _pos1/(_lum1 + 1.00000001E-07);
    _TMP6 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0047);
    _TMP46 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP6);
    _x0053 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP40)*_TMP40;
    _TMP11 = pow(2.71828198E+00, _x0053.x);
    _TMP12 = pow(2.71828198E+00, _x0053.y);
    _TMP13 = pow(2.71828198E+00, _x0053.z);
    _TMP52 = vec3(_TMP11, _TMP12, _TMP13);
    _x0063 = ((-1.00000000E+01*_SCANLINES_STRENGTH)*_TMP46)*_TMP46;
    _TMP11 = pow(2.71828198E+00, _x0063.x);
    _TMP12 = pow(2.71828198E+00, _x0063.y);
    _TMP13 = pow(2.71828198E+00, _x0063.z);
    _TMP62 = vec3(_TMP11, _TMP12, _TMP13);
    _x0073 = _TMP1.xyz*_TMP52 + _TMP2.xyz*_TMP62;
    _TMP6 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0073);
    _TMP72 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP6);
    _color = _TMP72*(_COLOR_BOOST*vec3(_RED_BOOST, _GREEN_BOOST, _BLUE_BOOST));
    _mod_factor = (gl_TexCoord[0].x*_IN1._output_size.x*_PASSPREV11._texture_size.x)/_PASSPREV11._video_size.x;
    _a0081 = _mod_factor/2.00000000E+00;
    _TMP7 = abs(_a0081);
    _TMP8 = fract(_TMP7);
    _TMP9 = abs(2.00000000E+00);
    _c0079 = _TMP8*_TMP9;
    if (_mod_factor < 0.00000000E+00) { // if begin
        _TMP10 = -_c0079;
    } else {
        _TMP10 = _c0079;
    } // end if
    _TMP4 = floor(_TMP10);
    _dotMaskWeights = vec3( 1.00000000E+00, 6.99999988E-01, 1.00000000E+00) + _TMP4*vec3( -3.00000012E-01, 3.00000012E-01, -3.00000012E-01);
    _TMP5 = vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00) + _PHOSPHOR*(_dotMaskWeights - vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
    _color.xyz = _color.xyz*_TMP5;
    _b0093 = vec3(1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma, 1.00000000E+00/_OutputGamma);
    _TMP11 = pow(_color.x, _b0093.x);
    _TMP12 = pow(_color.y, _b0093.y);
    _TMP13 = pow(_color.z, _b0093.z);
    _color = vec3(_TMP11, _TMP12, _TMP13);
    _ret_0 = vec4(_color.x, _color.y, _color.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
