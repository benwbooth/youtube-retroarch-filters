// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/scalenx/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: scalenx/shaders/scale3x.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VOUT.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VOUT.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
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
    vec2 _texCoord1;
    vec4 _t11;
    vec4 _t21;
    vec4 _t31;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP19;
vec3 _TMP22;
vec3 _TMP25;
vec3 _TMP28;
vec3 _TMP29;
vec3 _TMP26;
vec3 _TMP27;
vec3 _TMP23;
vec3 _TMP24;
vec3 _TMP18;
vec3 _TMP17;
vec3 _TMP16;
vec3 _TMP15;
vec3 _TMP14;
vec3 _TMP13;
vec3 _TMP12;
vec3 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec2 _TMP1;
uniform input _IN1;
vec2 _fp0036;
vec2 _x0038;
vec2 _x0040;
bool _TMP59;
bvec3 _a0062;
bool _TMP63;
bvec3 _a0066;
bool _TMP67;
bvec3 _a0070;
bool _TMP71;
bvec3 _a0074;
bool _TMP75;
bvec3 _a0078;
bool _TMP79;
bvec3 _a0082;
bool _TMP83;
bvec3 _a0086;
bool _TMP87;
bvec3 _a0090;
bool _TMP91;
bvec3 _a0094;
bool _TMP95;
bvec3 _a0098;
uniform sampler2D _decal;

 // main procedure, the original name was main_fragment
void main()
{


    _x0038 = gl_TexCoord[0].xy*_IN1._texture_size1;
    _TMP1 = fract(_x0038);
    _x0040 = 3.00000000E+00*_TMP1;
    _fp0036 = floor(_x0040);
    _TMP2 = texture2D(_decal, gl_TexCoord[1].xw);
    _TMP3 = texture2D(_decal, gl_TexCoord[1].yw);
    _TMP4 = texture2D(_decal, gl_TexCoord[1].zw);
    _TMP5 = texture2D(_decal, gl_TexCoord[2].xw);
    _TMP6 = texture2D(_decal, gl_TexCoord[2].yw);
    _TMP7 = texture2D(_decal, gl_TexCoord[2].zw);
    _TMP8 = texture2D(_decal, gl_TexCoord[3].xw);
    _TMP9 = texture2D(_decal, gl_TexCoord[3].yw);
    _TMP10 = texture2D(_decal, gl_TexCoord[3].zw);
    _a0062 = bvec3(_TMP3.x == _TMP5.x, _TMP3.y == _TMP5.y, _TMP3.z == _TMP5.z);
    _TMP59 = _a0062.x && _a0062.y && _a0062.z;
    _a0066 = bvec3(_TMP3.x == _TMP7.x, _TMP3.y == _TMP7.y, _TMP3.z == _TMP7.z);
    _TMP63 = _a0066.x && _a0066.y && _a0066.z;
    _a0070 = bvec3(_TMP9.x == _TMP5.x, _TMP9.y == _TMP5.y, _TMP9.z == _TMP5.z);
    _TMP67 = _a0070.x && _a0070.y && _a0070.z;
    _a0074 = bvec3(_TMP9.x == _TMP7.x, _TMP9.y == _TMP7.y, _TMP9.z == _TMP7.z);
    _TMP71 = _a0074.x && _a0074.y && _a0074.z;
    _a0078 = bvec3(_TMP6.x != _TMP2.x, _TMP6.y != _TMP2.y, _TMP6.z != _TMP2.z);
    _TMP75 = _a0078.x || _a0078.y || _a0078.z;
    _a0082 = bvec3(_TMP6.x != _TMP4.x, _TMP6.y != _TMP4.y, _TMP6.z != _TMP4.z);
    _TMP79 = _a0082.x || _a0082.y || _a0082.z;
    _a0086 = bvec3(_TMP6.x != _TMP8.x, _TMP6.y != _TMP8.y, _TMP6.z != _TMP8.z);
    _TMP83 = _a0086.x || _a0086.y || _a0086.z;
    _a0090 = bvec3(_TMP6.x != _TMP10.x, _TMP6.y != _TMP10.y, _TMP6.z != _TMP10.z);
    _TMP87 = _a0090.x || _a0090.y || _a0090.z;
    if (_TMP59) { // if begin
        _TMP11 = _TMP3.xyz;
    } else {
        _TMP11 = _TMP6.xyz;
    } // end if
    if (_TMP59 && _TMP79 || _TMP63 && _TMP75) { // if begin
        _TMP12 = _TMP3.xyz;
    } else {
        _TMP12 = _TMP6.xyz;
    } // end if
    if (_TMP63) { // if begin
        _TMP13 = _TMP3.xyz;
    } else {
        _TMP13 = _TMP6.xyz;
    } // end if
    if (_TMP59 && _TMP83 || _TMP67 && _TMP75) { // if begin
        _TMP14 = _TMP5.xyz;
    } else {
        _TMP14 = _TMP6.xyz;
    } // end if
    if (_TMP63 && _TMP87 || _TMP71 && _TMP79) { // if begin
        _TMP15 = _TMP7.xyz;
    } else {
        _TMP15 = _TMP6.xyz;
    } // end if
    if (_TMP67) { // if begin
        _TMP16 = _TMP9.xyz;
    } else {
        _TMP16 = _TMP6.xyz;
    } // end if
    if (_TMP67 && _TMP87 || _TMP71 && _TMP83) { // if begin
        _TMP17 = _TMP9.xyz;
    } else {
        _TMP17 = _TMP6.xyz;
    } // end if
    if (_TMP71) { // if begin
        _TMP18 = _TMP9.xyz;
    } else {
        _TMP18 = _TMP6.xyz;
    } // end if
    _a0094 = bvec3(_TMP3.x != _TMP9.x, _TMP3.y != _TMP9.y, _TMP3.z != _TMP9.z);
    _TMP91 = _a0094.x || _a0094.y || _a0094.z;
    _a0098 = bvec3(_TMP5.x != _TMP7.x, _TMP5.y != _TMP7.y, _TMP5.z != _TMP7.z);
    _TMP95 = _a0098.x || _a0098.y || _a0098.z;
    if (_TMP91 && _TMP95) { // if begin
        if (_fp0036.y == 0.00000000E+00) { // if begin
            if (_fp0036.x == 0.00000000E+00) { // if begin
                _TMP23 = _TMP11;
            } else {
                if (_fp0036.x == 1.00000000E+00) { // if begin
                    _TMP24 = _TMP12;
                } else {
                    _TMP24 = _TMP13;
                } // end if
                _TMP23 = _TMP24;
            } // end if
            _TMP22 = _TMP23;
        } else {
            if (_fp0036.y == 1.00000000E+00) { // if begin
                if (_fp0036.x == 0.00000000E+00) { // if begin
                    _TMP26 = _TMP14;
                } else {
                    if (_fp0036.x == 1.00000000E+00) { // if begin
                        _TMP27 = _TMP6.xyz;
                    } else {
                        _TMP27 = _TMP15;
                    } // end if
                    _TMP26 = _TMP27;
                } // end if
                _TMP25 = _TMP26;
            } else {
                if (_fp0036.x == 0.00000000E+00) { // if begin
                    _TMP28 = _TMP16;
                } else {
                    if (_fp0036.x == 1.00000000E+00) { // if begin
                        _TMP29 = _TMP17;
                    } else {
                        _TMP29 = _TMP18;
                    } // end if
                    _TMP28 = _TMP29;
                } // end if
                _TMP25 = _TMP28;
            } // end if
            _TMP22 = _TMP25;
        } // end if
        _TMP19 = _TMP22;
    } else {
        _TMP19 = _TMP6.xyz;
    } // end if
    _ret_0 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
