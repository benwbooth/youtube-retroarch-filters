// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/ntsc-pass1-composite-2phase.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  :  : 1 : 0
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  : _IN1._frame_count1 : 1 : 1
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.pix_no : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count1;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec2 _pix_no1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
vec4 _TMP0;
uniform input _IN1;
vec3 _yiq0016;
float _chroma_phase0016;
float _mod_phase0016;
float _i_mod0016;
float _q_mod0016;
vec3 _r0022;
float _c0030;
float _a0032;
vec3 _r0042;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP0 = texture2D(_decal, gl_TexCoord[0].xy);
    _r0022.x = dot(vec3( 2.98900008E-01, 5.87000012E-01, 1.14000000E-01), _TMP0.xyz);
    _r0022.y = dot(vec3( 5.95899999E-01, -2.74399996E-01, -3.21599990E-01), _TMP0.xyz);
    _r0022.z = dot(vec3( 2.11500004E-01, -5.22899985E-01, 3.11399996E-01), _TMP0.xyz);
    _yiq0016 = _r0022;
    _a0032 = gl_TexCoord[1].y/2.00000000E+00;
    _TMP2 = abs(_a0032);
    _TMP3 = fract(_TMP2);
    _TMP4 = abs(2.00000000E+00);
    _c0030 = _TMP3*_TMP4;
    if (gl_TexCoord[1].y < 0.00000000E+00) { // if begin
        _TMP5 = -_c0030;
    } else {
        _TMP5 = _c0030;
    } // end if
    _chroma_phase0016 = 3.14159274E+00*(_TMP5 + _IN1._frame_count1);
    _mod_phase0016 = _chroma_phase0016 + gl_TexCoord[1].x*8.37758064E-01;
    _i_mod0016 = cos(_mod_phase0016);
    _q_mod0016 = sin(_mod_phase0016);
    _yiq0016.yz = _r0022.yz*vec2(_i_mod0016, _q_mod0016);
    _r0042.x = dot(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _yiq0016);
    _r0042.y = dot(vec3( 1.00000000E+00, 2.00000000E+00, 0.00000000E+00), _yiq0016);
    _r0042.z = dot(vec3( 1.00000000E+00, 0.00000000E+00, 2.00000000E+00), _yiq0016);
    _yiq0016.yz = _r0042.yz*vec2(_i_mod0016, _q_mod0016);
    _ret_0 = vec4(_r0042.x, _yiq0016.y, _yiq0016.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
