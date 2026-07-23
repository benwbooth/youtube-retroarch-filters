// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/warp/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: warp/shaders/dilation.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic DILATION_Y_WEIGHT
//semantic DILATION_U_WEIGHT
//semantic DILATION_V_WEIGHT
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float DILATION_Y_WEIGHT :  : _DILATION_Y_WEIGHT : -1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
};

struct out_vertex {
    vec4 _color;
    vec2 _texCoord;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
};

vec4 _ret_0;
vec3 _TMP8;
vec3 _TMP9;
vec3 _TMP10;
vec3 _TMP11;
float _TMP7;
float _TMP5;
float _TMP6;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _decal1;
vec4 _r0034;
vec4 _r0044;
uniform float _DILATION_Y_WEIGHT;

 // main procedure, the original name was main_fragment
void main()
{

    float _di;
    vec3 _TMP21[3];

    _TMP21[0] = _DILATION_Y_WEIGHT*vec3( 2.98999995E-01, 5.87000012E-01, 1.14000000E-01);
    _TMP0 = texture2D(_decal1, gl_TexCoord[2].yw);
    _TMP1 = texture2D(_decal1, gl_TexCoord[3].xw);
    _TMP2 = texture2D(_decal1, gl_TexCoord[3].yw);
    _TMP3 = texture2D(_decal1, gl_TexCoord[3].zw);
    _TMP4 = texture2D(_decal1, gl_TexCoord[4].yw);
    _r0034.x = dot(_TMP0.xyz, _TMP21[0]);
    _r0034.y = dot(_TMP1.xyz, _TMP21[0]);
    _r0034.z = dot(_TMP4.xyz, _TMP21[0]);
    _r0034.w = dot(_TMP3.xyz, _TMP21[0]);
    _r0044.x = dot(_TMP2.xyz, _TMP21[0]);
    _TMP5 = max(_r0034.x, _r0034.y);
    _TMP6 = max(_r0034.w, _r0044.x);
    _TMP7 = max(_r0034.z, _TMP6);
    _di = max(_TMP5, _TMP7);
    if (_di == _r0034.x) { // if begin
        _TMP8 = _TMP0.xyz;
    } else {
        if (_di == _r0034.y) { // if begin
            _TMP9 = _TMP1.xyz;
        } else {
            if (_di == _r0034.z) { // if begin
                _TMP10 = _TMP4.xyz;
            } else {
                if (_di == _r0034.w) { // if begin
                    _TMP11 = _TMP3.xyz;
                } else {
                    _TMP11 = _TMP2.xyz;
                } // end if
                _TMP10 = _TMP11;
            } // end if
            _TMP9 = _TMP10;
        } // end if
        _TMP8 = _TMP9;
    } // end if
    _ret_0 = vec4(_TMP8.x, _TMP8.y, _TMP8.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
