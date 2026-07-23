// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/xbr-lv2-multipass -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/xbr-lv2-multipass/xbr-lv2-a-pass0.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 :  : 0 : 0
//var float4 VAR.t1 : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
//var float4 VAR.t2 : $vin.TEXCOORD2 : TEXCOORD2 : 0 : 1
//var float4 VAR.t3 : $vin.TEXCOORD3 : TEXCOORD3 : 0 : 1
//var float4 VAR.t4 : $vin.TEXCOORD4 : TEXCOORD4 : 0 : 1
//var float4 VAR.t5 : $vin.TEXCOORD5 : TEXCOORD5 : 0 : 1
//var float4 VAR.t6 : $vin.TEXCOORD6 : TEXCOORD6 : 0 : 1
//var float4 VAR.t7 : $vin.TEXCOORD7 : TEXCOORD7 : 0 : 1
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct out_vertex {
    vec4 _color;
    vec2 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
    vec4 _t7;
};

vec4 _ret_0;
vec3 _TMP33;
vec4 _TMP22;
vec4 _TMP21;
vec4 _TMP20;
vec4 _TMP19;
vec4 _TMP18;
vec4 _TMP17;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _decal1;
vec4 _r0089;
vec4 _r0099;
vec4 _r0109;
vec4 _r0119;
vec4 _r0129;
vec4 _r0139;
vec4 _TMP150;
vec4 _a0153;
vec4 _TMP154;
vec4 _a0157;
vec4 _TMP158;
vec4 _a0161;
vec4 _TMP162;
vec4 _a0165;
vec4 _TMP166;
vec4 _a0169;
vec4 _TMP172;
vec4 _a0175;
vec4 _TMP176;
vec4 _a0179;
vec4 _TMP180;
vec4 _a0183;
vec4 _TMP184;
vec4 _a0187;
vec4 _TMP188;
vec4 _a0191;
vec4 _TMP192;
vec4 _a0195;
vec4 _TMP196;
vec4 _a0199;
vec4 _TMP200;
vec4 _a0203;
vec4 _TMP204;
vec4 _a0207;
vec4 _a0209;
vec4 _a0211;
vec4 _a0213;
vec3 _x0217;
vec3 _TMP218;

 // main procedure, the original name was main_fragment
void main()
{

    bvec4 _edr;
    bvec4 _edr_left;
    bvec4 _edr_up;
    bvec4 _interp_restriction_lv1;
    bvec4 _interp_restriction_lv2_left;
    bvec4 _interp_restriction_lv2_up;
    vec3 _info;

    _TMP0 = texture2D(_decal1, gl_TexCoord[1].xw);
    _TMP1 = texture2D(_decal1, gl_TexCoord[1].yw);
    _TMP2 = texture2D(_decal1, gl_TexCoord[1].zw);
    _TMP3 = texture2D(_decal1, gl_TexCoord[2].xw);
    _TMP4 = texture2D(_decal1, gl_TexCoord[2].yw);
    _TMP5 = texture2D(_decal1, gl_TexCoord[2].zw);
    _TMP6 = texture2D(_decal1, gl_TexCoord[3].xw);
    _TMP7 = texture2D(_decal1, gl_TexCoord[3].yw);
    _TMP8 = texture2D(_decal1, gl_TexCoord[3].zw);
    _TMP9 = texture2D(_decal1, gl_TexCoord[4].xw);
    _TMP10 = texture2D(_decal1, gl_TexCoord[4].yw);
    _TMP11 = texture2D(_decal1, gl_TexCoord[4].zw);
    _TMP12 = texture2D(_decal1, gl_TexCoord[5].xw);
    _TMP13 = texture2D(_decal1, gl_TexCoord[5].yw);
    _TMP14 = texture2D(_decal1, gl_TexCoord[5].zw);
    _TMP15 = texture2D(_decal1, gl_TexCoord[6].xy);
    _TMP16 = texture2D(_decal1, gl_TexCoord[6].xz);
    _TMP17 = texture2D(_decal1, gl_TexCoord[6].xw);
    _TMP18 = texture2D(_decal1, gl_TexCoord[7].xy);
    _TMP19 = texture2D(_decal1, gl_TexCoord[7].xz);
    _TMP20 = texture2D(_decal1, gl_TexCoord[7].xw);
    _r0089.x = dot(_TMP4.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0089.y = dot(_TMP6.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0089.z = dot(_TMP10.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0089.w = dot(_TMP8.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0099.x = dot(_TMP5.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0099.y = dot(_TMP3.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0099.z = dot(_TMP9.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0099.w = dot(_TMP11.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0109.x = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0109.y = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0109.z = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0109.w = dot(_TMP7.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0119.x = dot(_TMP20.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0119.y = dot(_TMP2.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0119.z = dot(_TMP15.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0119.w = dot(_TMP12.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0129.x = dot(_TMP14.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0129.y = dot(_TMP18.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0129.z = dot(_TMP0.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0129.w = dot(_TMP17.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0139.x = dot(_TMP13.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0139.y = dot(_TMP19.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0139.z = dot(_TMP1.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _r0139.w = dot(_TMP16.xyz, vec3( 1.43519993E+01, 2.81760006E+01, 5.47200012E+00));
    _interp_restriction_lv1 = bvec4(_r0109.x != _r0089.w && _r0109.x != _r0089.z, _r0109.y != _r0089.x && _r0109.y != _r0089.w, _r0109.z != _r0089.y && _r0109.z != _r0089.x, _r0109.w != _r0089.z && _r0109.w != _r0089.y);
    _interp_restriction_lv2_left = bvec4(_r0109.x != _r0099.z && _r0089.y != _r0099.z, _r0109.y != _r0099.w && _r0089.z != _r0099.w, _r0109.z != _r0099.x && _r0089.w != _r0099.x, _r0109.w != _r0099.y && _r0089.x != _r0099.y);
    _interp_restriction_lv2_up = bvec4(_r0109.x != _r0099.x && _r0089.x != _r0099.x, _r0109.y != _r0099.y && _r0089.y != _r0099.y, _r0109.z != _r0099.z && _r0089.z != _r0099.z, _r0109.w != _r0099.w && _r0089.w != _r0099.w);
    _a0153 = _r0109 - _r0099;
    _TMP150 = abs(_a0153);
    _a0157 = _r0109 - _r0099.zwxy;
    _TMP154 = abs(_a0157);
    _a0161 = _r0099.wxyz - _r0139;
    _TMP158 = abs(_a0161);
    _a0165 = _r0099.wxyz - _r0139.yzwx;
    _TMP162 = abs(_a0165);
    _a0169 = _r0089.zwxy - _r0089.wxyz;
    _TMP166 = abs(_a0169);
    _TMP21 = _TMP150 + _TMP154 + _TMP158 + _TMP162 + 4.00000000E+00*_TMP166;
    _a0175 = _r0089.zwxy - _r0089.yzwx;
    _TMP172 = abs(_a0175);
    _a0179 = _r0089.zwxy - _r0129;
    _TMP176 = abs(_a0179);
    _a0183 = _r0089.wxyz - _r0119;
    _TMP180 = abs(_a0183);
    _a0187 = _r0089.wxyz - _r0089;
    _TMP184 = abs(_a0187);
    _a0191 = _r0109 - _r0099.wxyz;
    _TMP188 = abs(_a0191);
    _TMP22 = _TMP172 + _TMP176 + _TMP180 + _TMP184 + 4.00000000E+00*_TMP188;
    _edr = bvec4(_TMP21.x < _TMP22.x && _interp_restriction_lv1.x, _TMP21.y < _TMP22.y && _interp_restriction_lv1.y, _TMP21.z < _TMP22.z && _interp_restriction_lv1.z, _TMP21.w < _TMP22.w && _interp_restriction_lv1.w);
    _a0195 = _r0089.wxyz - _r0099.zwxy;
    _TMP192 = abs(_a0195);
    _a0199 = _r0089.zwxy - _r0099;
    _TMP196 = abs(_a0199);
    _edr_left = bvec4((2.00000000E+00*_TMP192).x <= _TMP196.x && _interp_restriction_lv2_left.x && _edr.x, (2.00000000E+00*_TMP192).y <= _TMP196.y && _interp_restriction_lv2_left.y && _edr.y, (2.00000000E+00*_TMP192).z <= _TMP196.z && _interp_restriction_lv2_left.z && _edr.z, (2.00000000E+00*_TMP192).w <= _TMP196.w && _interp_restriction_lv2_left.w && _edr.w);
    _a0203 = _r0089.wxyz - _r0099.zwxy;
    _TMP200 = abs(_a0203);
    _a0207 = _r0089.zwxy - _r0099;
    _TMP204 = abs(_a0207);
    _edr_up = bvec4(_TMP200.x >= (2.00000000E+00*_TMP204).x && _interp_restriction_lv2_up.x && _edr.x, _TMP200.y >= (2.00000000E+00*_TMP204).y && _interp_restriction_lv2_up.y && _edr.y, _TMP200.z >= (2.00000000E+00*_TMP204).z && _interp_restriction_lv2_up.z && _edr.z, _TMP200.w >= (2.00000000E+00*_TMP204).w && _interp_restriction_lv2_up.w && _edr.w);
    _a0209 = vec4(float(_edr.x), float(_edr.y), float(_edr.z), float(_edr.w));
    _info.x = dot(_a0209, vec4( 8.00000000E+00, 4.00000000E+00, 2.00000000E+00, 1.00000000E+00));
    _a0211 = vec4(float(_edr_left.x), float(_edr_left.y), float(_edr_left.z), float(_edr_left.w));
    _info.y = dot(_a0211, vec4( 8.00000000E+00, 4.00000000E+00, 2.00000000E+00, 1.00000000E+00));
    _a0213 = vec4(float(_edr_up.x), float(_edr_up.y), float(_edr_up.z), float(_edr_up.w));
    _info.z = dot(_a0213, vec4( 8.00000000E+00, 4.00000000E+00, 2.00000000E+00, 1.00000000E+00));
    _x0217 = _info/vec3( 2.55000000E+02, 2.55000000E+02, 2.55000000E+02);
    _TMP33 = min(vec3( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00), _x0217);
    _TMP218 = max(vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00), _TMP33);
    _ret_0 = vec4(_TMP218.x, _TMP218.y, _TMP218.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
