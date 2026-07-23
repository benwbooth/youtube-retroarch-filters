// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur11resize-horizontal-last-pass-gamma-encode-every-fbo.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.input_texture : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D input_texture : TEXUNIT0 : _input_texture1 0 : 1 : 1
//var float2 VAR.tex_uv : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VAR.blur_dxdy : $vin.TEXCOORD1 : TEXCOORD1 : 0 : 1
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
    vec2 _tex_uv1;
    vec2 _blur_dxdy;
};

vec4 _ret_0;
vec3 _TMP1;
float _TMP15;
float _TMP14;
float _TMP13;
vec4 _TMP16;
vec3 _TMP18;
uniform sampler2D _input_texture1;
vec3 _TMP25;
float _weight_sum_inv0028;
vec3 _sum0028;
float _TMP29;
float _TMP33;
float _TMP37;
float _TMP41;
float _TMP45;
vec4 _TMP49;
vec2 _tex_coords0050;
vec4 _TMP67;
vec2 _tex_coords0068;
vec4 _TMP85;
vec2 _tex_coords0086;
vec4 _TMP103;
vec2 _tex_coords0104;
vec4 _TMP121;
vec2 _tex_coords0122;
vec4 _TMP139;
vec4 _TMP157;
vec2 _tex_coords0158;
vec4 _TMP175;
vec2 _tex_coords0176;
vec4 _TMP193;
vec2 _tex_coords0194;
vec4 _TMP211;
vec2 _tex_coords0212;
vec4 _TMP229;
vec2 _tex_coords0230;
vec4 _color0248;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP29 = pow(2.71828198E+00, -1.07180931E-01);
    _TMP33 = pow(2.71828198E+00, -4.28723723E-01);
    _TMP37 = pow(2.71828198E+00, -9.64628398E-01);
    _TMP41 = pow(2.71828198E+00, -1.71489489E+00);
    _TMP45 = pow(2.71828198E+00, -2.67952323E+00);
    _weight_sum_inv0028 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP29 + _TMP33 + _TMP37 + _TMP41 + _TMP45));
    _tex_coords0050 = gl_TexCoord[0].xy - 5.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0050);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP49 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _TMP45*_TMP49.xyz;
    _tex_coords0068 = gl_TexCoord[0].xy - 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0068);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP67 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP41*_TMP67.xyz;
    _tex_coords0086 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0086);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP85 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP37*_TMP85.xyz;
    _tex_coords0104 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0104);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP103 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP33*_TMP103.xyz;
    _tex_coords0122 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0122);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP121 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP29*_TMP121.xyz;
    _TMP16 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP139 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP139.xyz;
    _tex_coords0158 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0158);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP157 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP29*_TMP157.xyz;
    _tex_coords0176 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0176);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP175 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP33*_TMP175.xyz;
    _tex_coords0194 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0194);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP193 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP37*_TMP193.xyz;
    _tex_coords0212 = gl_TexCoord[0].xy + 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0212);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP211 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP41*_TMP211.xyz;
    _tex_coords0230 = gl_TexCoord[0].xy + 5.00000000E+00*gl_TexCoord[1].xy;
    _TMP16 = texture2D(_input_texture1, _tex_coords0230);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP229 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _sum0028 = _sum0028 + _TMP45*_TMP229.xyz;
    _TMP25 = _sum0028*_weight_sum_inv0028;
    _color0248 = vec4(_TMP25.x, _TMP25.y, _TMP25.z, 1.00000000E+00);
    _TMP13 = pow(_color0248.x, 4.54545438E-01);
    _TMP14 = pow(_color0248.y, 4.54545438E-01);
    _TMP15 = pow(_color0248.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP13, _TMP14, _TMP15);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0248.w);
    gl_FragColor = _ret_0;
    return;
} // main end
