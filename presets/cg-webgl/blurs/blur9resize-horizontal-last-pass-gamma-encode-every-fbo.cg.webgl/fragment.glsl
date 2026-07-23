// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur9resize-horizontal-last-pass-gamma-encode-every-fbo.cg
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
float _TMP13;
float _TMP12;
float _TMP11;
vec4 _TMP14;
vec3 _TMP16;
uniform sampler2D _input_texture1;
vec3 _TMP23;
float _weight_sum_inv0026;
vec3 _sum0026;
float _TMP27;
float _TMP31;
float _TMP35;
float _TMP39;
vec4 _TMP43;
vec2 _tex_coords0044;
vec4 _TMP61;
vec2 _tex_coords0062;
vec4 _TMP79;
vec2 _tex_coords0080;
vec4 _TMP97;
vec2 _tex_coords0098;
vec4 _TMP115;
vec4 _TMP133;
vec2 _tex_coords0134;
vec4 _TMP151;
vec2 _tex_coords0152;
vec4 _TMP169;
vec2 _tex_coords0170;
vec4 _TMP187;
vec2 _tex_coords0188;
vec4 _color0206;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP27 = pow(2.71828198E+00, -1.62647530E-01);
    _TMP31 = pow(2.71828198E+00, -6.50590122E-01);
    _TMP35 = pow(2.71828198E+00, -1.46382773E+00);
    _TMP39 = pow(2.71828198E+00, -2.60236049E+00);
    _weight_sum_inv0026 = 1.00000000E+00/(1.00000000E+00 + 2.00000000E+00*(_TMP27 + _TMP31 + _TMP35 + _TMP39));
    _tex_coords0044 = gl_TexCoord[0].xy - 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0044);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP43 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _TMP39*_TMP43.xyz;
    _tex_coords0062 = gl_TexCoord[0].xy - 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0062);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP61 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP35*_TMP61.xyz;
    _tex_coords0080 = gl_TexCoord[0].xy - 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0080);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP79 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP31*_TMP79.xyz;
    _tex_coords0098 = gl_TexCoord[0].xy - gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0098);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP97 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP27*_TMP97.xyz;
    _TMP14 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP115 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP115.xyz;
    _tex_coords0134 = gl_TexCoord[0].xy + gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0134);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP133 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP27*_TMP133.xyz;
    _tex_coords0152 = gl_TexCoord[0].xy + 2.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0152);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP151 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP31*_TMP151.xyz;
    _tex_coords0170 = gl_TexCoord[0].xy + 3.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0170);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP169 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP35*_TMP169.xyz;
    _tex_coords0188 = gl_TexCoord[0].xy + 4.00000000E+00*gl_TexCoord[1].xy;
    _TMP14 = texture2D(_input_texture1, _tex_coords0188);
    _TMP11 = pow(_TMP14.x, 2.20000005E+00);
    _TMP12 = pow(_TMP14.y, 2.20000005E+00);
    _TMP13 = pow(_TMP14.z, 2.20000005E+00);
    _TMP16 = vec3(_TMP11, _TMP12, _TMP13);
    _TMP187 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, _TMP14.w);
    _sum0026 = _sum0026 + _TMP39*_TMP187.xyz;
    _TMP23 = _sum0026*_weight_sum_inv0026;
    _color0206 = vec4(_TMP23.x, _TMP23.y, _TMP23.z, 1.00000000E+00);
    _TMP11 = pow(_color0206.x, 4.54545438E-01);
    _TMP12 = pow(_color0206.y, 4.54545438E-01);
    _TMP13 = pow(_color0206.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP11, _TMP12, _TMP13);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0206.w);
    gl_FragColor = _ret_0;
    return;
} // main end
