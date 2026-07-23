// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/toon.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//semantic ToonConfig
//semantic threshold
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float threshold :  : _threshold : -1 : 1
//var float2 VAR.CT : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1
//default threshold = 0.001

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct VERTEX_OUTPUT {
    vec2 _texCoord;
};

struct output {
    vec4 _color;
};

struct VERTEX_INPUT {
    vec2 _CT;
};

float _TMP6;
vec4 _TMP5;
uniform sampler2D _decal1;
float _TMP15;
float _a0016;
float _x0018;
float _TMP19;
float _a0020;
float _x0022;
float _TMP23;
float _a0024;
float _x0026;
vec2 _c0028;
uniform float _threshold;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _Color;
    vec3 _col[9];
    float _lum[9];
    float _x;
    float _y;
    float _edge;

    _Color = texture2D(_decal1, gl_TexCoord[0].xy);
    _a0016 = _Color.x*4.00000000E+00;
    _x0018 = _a0016 + 5.00000000E-01;
    _TMP15 = floor(_x0018);
    _Color.x = _TMP15/4.00000000E+00;
    _a0020 = _Color.y*4.00000000E+00;
    _x0022 = _a0020 + 5.00000000E-01;
    _TMP19 = floor(_x0022);
    _Color.y = _TMP19/4.00000000E+00;
    _a0024 = _Color.z*4.00000000E+00;
    _x0026 = _a0024 + 5.00000000E-01;
    _TMP23 = floor(_x0026);
    _Color.z = _TMP23/4.00000000E+00;
    _c0028 = gl_TexCoord[0].xy + vec2( -1.56250002E-03, 1.56250002E-03);
    _TMP5 = texture2D(_decal1, _c0028);
    _col[0] = _TMP5.xyz;
    _c0028 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, 1.56250002E-03);
    _TMP5 = texture2D(_decal1, _c0028);
    _col[1] = _TMP5.xyz;
    _c0028 = gl_TexCoord[0].xy + vec2( 1.56250002E-03, 1.56250002E-03);
    _TMP5 = texture2D(_decal1, _c0028);
    _col[2] = _TMP5.xyz;
    _c0028 = gl_TexCoord[0].xy + vec2( -1.56250002E-03, 0.00000000E+00);
    _TMP5 = texture2D(_decal1, _c0028);
    _col[3] = _TMP5.xyz;
    _c0028 = gl_TexCoord[0].xy + vec2( 1.56250002E-03, 1.40000007E-03);
    _TMP5 = texture2D(_decal1, _c0028);
    _col[5] = _TMP5.xyz;
    _c0028 = gl_TexCoord[0].xy + vec2( -1.56250002E-03, -1.56250002E-03);
    _TMP5 = texture2D(_decal1, _c0028);
    _col[6] = _TMP5.xyz;
    _c0028 = gl_TexCoord[0].xy + vec2( 0.00000000E+00, -1.56250002E-03);
    _TMP5 = texture2D(_decal1, _c0028);
    _col[7] = _TMP5.xyz;
    _c0028 = gl_TexCoord[0].xy + vec2( 1.56250002E-03, -1.56250002E-03);
    _TMP5 = texture2D(_decal1, _c0028);
    _lum[0] = dot(_col[0].xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _lum[1] = dot(_col[1].xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _lum[2] = dot(_col[2].xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _lum[3] = dot(_col[3].xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _lum[5] = dot(_col[5].xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _lum[6] = dot(_col[6].xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _lum[7] = dot(_col[7].xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _lum[8] = dot(_TMP5.xyz, vec3( 3.00000012E-01, 5.89999974E-01, 1.09999999E-01));
    _x = (((_lum[2] + _lum[8] + 2.00000000E+00*_lum[5]) - _lum[0]) - 2.00000000E+00*_lum[3]) - _lum[6];
    _y = (((_lum[6] + 2.00000000E+00*_lum[7] + _lum[8]) - _lum[0]) - 2.00000000E+00*_lum[1]) - _lum[2];
    if (_x*_x + _y*_y < _threshold) { // if begin
        _TMP6 = 1.00000000E+00;
    } else {
        _TMP6 = 0.00000000E+00;
    } // end if
    _edge = float(_TMP6);
    _Color.xyz = _Color.xyz*_edge;
    gl_FragColor = _Color;
    return;
} // main end
