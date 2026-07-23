// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur5x5-last-pass.cg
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
float _TMP16;
float _TMP15;
float _TMP14;
vec4 _TMP17;
float _TMP4;
float _TMP3;
float _TMP2;
uniform sampler2D _input_texture1;
vec3 _TMP23;
float _texel1to2ratio0026;
vec2 _sample1R_texel_offset0026;
vec2 _sample2d_texel_offset0026;
float _w10026;
float _w20026;
float _weight_sum_inv0026;
vec2 _dxdy_mirror_x0026;
vec2 _dxdy_mirror_y0026;
vec2 _dxdy_mirror_xy0026;
vec3 _sample0C0026;
vec3 _sample1R0026;
vec3 _sample1D0026;
vec3 _sample1L0026;
vec3 _sample1U0026;
vec3 _sample2d0026;
vec3 _sample2c0026;
vec3 _sample2b0026;
vec3 _sum0026;
float _TMP27;
float _TMP31;
float _TMP37;
float _x0038;
float _TMP43;
float _x0044;
float _TMP49;
float _x0050;
vec2 _tex_coords0060;
vec2 _tex_coords0066;
vec2 _tex_coords0072;
vec2 _tex_coords0078;
vec2 _tex_coords0084;
vec2 _tex_coords0090;
vec2 _tex_coords0096;
vec2 _tex_coords0102;
vec4 _color0108;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP27 = pow(2.71828198E+00, -5.15794277E-01);
    _TMP31 = pow(2.71828198E+00, -2.06317711E+00);
    _texel1to2ratio0026 = _TMP31/(_TMP27 + _TMP31);
    _sample1R_texel_offset0026 = vec2( 1.00000000E+00, 0.00000000E+00) + vec2(_texel1to2ratio0026, 0.00000000E+00);
    _sample2d_texel_offset0026 = vec2( 1.00000000E+00, 1.00000000E+00) + vec2(_texel1to2ratio0026, _texel1to2ratio0026);
    _TMP2 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0038 = -_TMP2*5.15794277E-01;
    _TMP37 = pow(2.71828198E+00, _x0038);
    _TMP3 = dot(vec2( 2.00000000E+00, 1.00000000E+00), vec2( 2.00000000E+00, 1.00000000E+00));
    _x0044 = -_TMP3*5.15794277E-01;
    _TMP43 = pow(2.71828198E+00, _x0044);
    _TMP4 = dot(vec2( 2.00000000E+00, 2.00000000E+00), vec2( 2.00000000E+00, 2.00000000E+00));
    _x0050 = -_TMP4*5.15794277E-01;
    _TMP49 = pow(2.71828198E+00, _x0050);
    _w10026 = _TMP27 + _TMP31;
    _w20026 = _TMP37 + 2.00000000E+00*_TMP43 + _TMP49;
    _weight_sum_inv0026 = 1.00000000E+00/(1.00000000E+00 + 4.00000000E+00*(_w10026 + _w20026));
    _dxdy_mirror_x0026 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0026 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0026 = -gl_TexCoord[1].xy;
    _TMP17 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sample0C0026 = _TMP17.xyz;
    _tex_coords0060 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0026;
    _TMP17 = texture2D(_input_texture1, _tex_coords0060);
    _sample1R0026 = _TMP17.xyz;
    _tex_coords0066 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0026.yx;
    _TMP17 = texture2D(_input_texture1, _tex_coords0066);
    _sample1D0026 = _TMP17.xyz;
    _tex_coords0072 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0026;
    _TMP17 = texture2D(_input_texture1, _tex_coords0072);
    _sample1L0026 = _TMP17.xyz;
    _tex_coords0078 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0026.yx;
    _TMP17 = texture2D(_input_texture1, _tex_coords0078);
    _sample1U0026 = _TMP17.xyz;
    _tex_coords0084 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample2d_texel_offset0026;
    _TMP17 = texture2D(_input_texture1, _tex_coords0084);
    _sample2d0026 = _TMP17.xyz;
    _tex_coords0090 = gl_TexCoord[0].xy + _dxdy_mirror_x0026*_sample2d_texel_offset0026;
    _TMP17 = texture2D(_input_texture1, _tex_coords0090);
    _sample2c0026 = _TMP17.xyz;
    _tex_coords0096 = gl_TexCoord[0].xy + _dxdy_mirror_y0026*_sample2d_texel_offset0026;
    _TMP17 = texture2D(_input_texture1, _tex_coords0096);
    _sample2b0026 = _TMP17.xyz;
    _tex_coords0102 = gl_TexCoord[0].xy + _dxdy_mirror_xy0026*_sample2d_texel_offset0026;
    _TMP17 = texture2D(_input_texture1, _tex_coords0102);
    _sum0026 = _sample0C0026 + _w10026*(_sample1R0026 + _sample1D0026 + _sample1L0026 + _sample1U0026);
    _sum0026 = _sum0026 + _w20026*(_TMP17.xyz + _sample2b0026 + _sample2c0026 + _sample2d0026);
    _TMP23 = _sum0026*_weight_sum_inv0026;
    _color0108 = vec4(_TMP23.x, _TMP23.y, _TMP23.z, 1.00000000E+00);
    _TMP14 = pow(_color0108.x, 4.54545438E-01);
    _TMP15 = pow(_color0108.y, 4.54545438E-01);
    _TMP16 = pow(_color0108.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP14, _TMP15, _TMP16);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0108.w);
    gl_FragColor = _ret_0;
    return;
} // main end
