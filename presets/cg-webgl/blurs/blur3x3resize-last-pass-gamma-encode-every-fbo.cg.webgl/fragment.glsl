// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3x3resize-last-pass-gamma-encode-every-fbo.cg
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
float _TMP12;
float _TMP11;
vec4 _TMP16;
vec3 _TMP18;
uniform sampler2D _input_texture1;
vec3 _TMP25;
vec2 _dx0028;
vec2 _dy0028;
vec2 _sample1_uv0028;
vec2 _sample7_uv0028;
float _weight_sum_inv0028;
vec3 _sum0028;
vec4 _TMP29;
vec2 _tex_coords0030;
vec4 _TMP47;
vec4 _TMP65;
vec2 _tex_coords0066;
vec4 _TMP83;
vec2 _tex_coords0084;
vec4 _TMP101;
vec4 _TMP119;
vec2 _tex_coords0120;
vec4 _TMP137;
vec2 _tex_coords0138;
vec4 _TMP155;
vec4 _TMP173;
vec2 _tex_coords0174;
float _TMP193;
float _x0194;
float _TMP199;
float _x0200;
vec4 _color0204;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0028 = vec2(gl_TexCoord[1].x, 0.00000000E+00);
    _dy0028 = vec2(0.00000000E+00, gl_TexCoord[1].y);
    _sample1_uv0028 = gl_TexCoord[0].xy - _dy0028;
    _sample7_uv0028 = gl_TexCoord[0].xy + _dy0028;
    _tex_coords0030 = _sample1_uv0028 - _dx0028;
    _TMP16 = texture2D(_input_texture1, _tex_coords0030);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP29 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _TMP16 = texture2D(_input_texture1, _sample1_uv0028);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP47 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _tex_coords0066 = _sample1_uv0028 + _dx0028;
    _TMP16 = texture2D(_input_texture1, _tex_coords0066);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP65 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _tex_coords0084 = gl_TexCoord[0].xy - _dx0028;
    _TMP16 = texture2D(_input_texture1, _tex_coords0084);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP83 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _TMP16 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP101 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _tex_coords0120 = gl_TexCoord[0].xy + _dx0028;
    _TMP16 = texture2D(_input_texture1, _tex_coords0120);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP119 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _tex_coords0138 = _sample7_uv0028 - _dx0028;
    _TMP16 = texture2D(_input_texture1, _tex_coords0138);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP137 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _TMP16 = texture2D(_input_texture1, _sample7_uv0028);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP155 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _tex_coords0174 = _sample7_uv0028 + _dx0028;
    _TMP16 = texture2D(_input_texture1, _tex_coords0174);
    _TMP13 = pow(_TMP16.x, 2.20000005E+00);
    _TMP14 = pow(_TMP16.y, 2.20000005E+00);
    _TMP15 = pow(_TMP16.z, 2.20000005E+00);
    _TMP18 = vec3(_TMP13, _TMP14, _TMP15);
    _TMP173 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, _TMP16.w);
    _TMP11 = dot(vec2( 1.00000000E+00, 0.00000000E+00), vec2( 1.00000000E+00, 0.00000000E+00));
    _x0194 = -_TMP11*1.27322698E+00;
    _TMP193 = pow(2.71828198E+00, _x0194);
    _TMP12 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0200 = -_TMP12*1.27322698E+00;
    _TMP199 = pow(2.71828198E+00, _x0200);
    _weight_sum_inv0028 = 1.00000000E+00/(1.00000000E+00 + 4.00000000E+00*(_TMP193 + _TMP199));
    _sum0028 = _TMP101.xyz + _TMP193*(_TMP47.xyz + _TMP83.xyz + _TMP119.xyz + _TMP155.xyz) + _TMP199*(_TMP29.xyz + _TMP65.xyz + _TMP137.xyz + _TMP173.xyz);
    _TMP25 = _sum0028*_weight_sum_inv0028;
    _color0204 = vec4(_TMP25.x, _TMP25.y, _TMP25.z, 1.00000000E+00);
    _TMP13 = pow(_color0204.x, 4.54545438E-01);
    _TMP14 = pow(_color0204.y, 4.54545438E-01);
    _TMP15 = pow(_color0204.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP13, _TMP14, _TMP15);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0204.w);
    gl_FragColor = _ret_0;
    return;
} // main end
