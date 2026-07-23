// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur7x7.cg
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

vec4 _TMP25;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
float _TMP1;
float _TMP0;
uniform sampler2D _input_texture1;
vec3 _TMP30;
float _texel0to1ratio0033;
float _texel2to3ratio0033;
vec2 _sample1d_texel_offset0033;
vec2 _sample2d_texel_offset0033;
vec2 _sample3d_texel_offset0033;
vec2 _sample4d_texel_offset0033;
float _w10033;
float _w2_30033;
float _w40033;
float _weight_sum_inv0033;
vec2 _dxdy_mirror_x0033;
vec2 _dxdy_mirror_y0033;
vec2 _dxdy_mirror_xy0033;
vec3 _sample1a0033;
vec3 _sample2a0033;
vec3 _sample3a0033;
vec3 _sample4a0033;
vec3 _sample1b0033;
vec3 _sample2b0033;
vec3 _sample3b0033;
vec3 _sample4b0033;
vec3 _sample1c0033;
vec3 _sample2c0033;
vec3 _sample3c0033;
vec3 _sample4c0033;
vec3 _sample1d0033;
vec3 _sample2d0033;
vec3 _sample3d0033;
vec3 _sum0033;
float _TMP34;
float _TMP38;
float _TMP42;
float _TMP48;
float _x0049;
float _TMP54;
float _x0055;
float _TMP60;
float _x0061;
float _TMP66;
float _x0067;
float _TMP72;
float _x0073;
float _TMP78;
float _x0079;
float _TMP84;
float _x0085;
float _TMP90;
float _x0091;
float _TMP96;
float _x0097;
vec2 _tex_coords0101;
vec2 _tex_coords0107;
vec2 _tex_coords0113;
vec2 _tex_coords0119;
vec2 _tex_coords0125;
vec2 _tex_coords0131;
vec2 _tex_coords0137;
vec2 _tex_coords0143;
vec2 _tex_coords0149;
vec2 _tex_coords0155;
vec2 _tex_coords0161;
vec2 _tex_coords0167;
vec2 _tex_coords0173;
vec2 _tex_coords0179;
vec2 _tex_coords0185;
vec2 _tex_coords0191;
vec4 _color0197;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP34 = pow(2.71828198E+00, -2.69917697E-01);
    _TMP38 = pow(2.71828198E+00, -1.07967079E+00);
    _TMP42 = pow(2.71828198E+00, -2.42925930E+00);
    _texel0to1ratio0033 = _TMP34/(5.00000000E-01 + _TMP34);
    _texel2to3ratio0033 = _TMP42/(_TMP38 + _TMP42);
    _sample1d_texel_offset0033 = vec2(_texel0to1ratio0033, _texel0to1ratio0033);
    _sample2d_texel_offset0033 = vec2( 2.00000000E+00, 0.00000000E+00) + vec2(_texel2to3ratio0033, _texel0to1ratio0033);
    _sample3d_texel_offset0033 = vec2( 0.00000000E+00, 2.00000000E+00) + vec2(_texel0to1ratio0033, _texel2to3ratio0033);
    _sample4d_texel_offset0033 = vec2( 2.00000000E+00, 2.00000000E+00) + vec2(_texel2to3ratio0033, _texel2to3ratio0033);
    _TMP0 = dot(vec2( 1.00000000E+00, 0.00000000E+00), vec2( 1.00000000E+00, 0.00000000E+00));
    _x0049 = -_TMP0*2.69917697E-01;
    _TMP48 = pow(2.71828198E+00, _x0049);
    _TMP1 = dot(vec2( 2.00000000E+00, 0.00000000E+00), vec2( 2.00000000E+00, 0.00000000E+00));
    _x0055 = -_TMP1*2.69917697E-01;
    _TMP54 = pow(2.71828198E+00, _x0055);
    _TMP2 = dot(vec2( 3.00000000E+00, 0.00000000E+00), vec2( 3.00000000E+00, 0.00000000E+00));
    _x0061 = -_TMP2*2.69917697E-01;
    _TMP60 = pow(2.71828198E+00, _x0061);
    _TMP3 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0067 = -_TMP3*2.69917697E-01;
    _TMP66 = pow(2.71828198E+00, _x0067);
    _TMP4 = dot(vec2( 2.00000000E+00, 1.00000000E+00), vec2( 2.00000000E+00, 1.00000000E+00));
    _x0073 = -_TMP4*2.69917697E-01;
    _TMP72 = pow(2.71828198E+00, _x0073);
    _TMP5 = dot(vec2( 3.00000000E+00, 1.00000000E+00), vec2( 3.00000000E+00, 1.00000000E+00));
    _x0079 = -_TMP5*2.69917697E-01;
    _TMP78 = pow(2.71828198E+00, _x0079);
    _TMP6 = dot(vec2( 2.00000000E+00, 2.00000000E+00), vec2( 2.00000000E+00, 2.00000000E+00));
    _x0085 = -_TMP6*2.69917697E-01;
    _TMP84 = pow(2.71828198E+00, _x0085);
    _TMP7 = dot(vec2( 3.00000000E+00, 2.00000000E+00), vec2( 3.00000000E+00, 2.00000000E+00));
    _x0091 = -_TMP7*2.69917697E-01;
    _TMP90 = pow(2.71828198E+00, _x0091);
    _TMP8 = dot(vec2( 3.00000000E+00, 3.00000000E+00), vec2( 3.00000000E+00, 3.00000000E+00));
    _x0097 = -_TMP8*2.69917697E-01;
    _TMP96 = pow(2.71828198E+00, _x0097);
    _w10033 = 2.50000000E-01 + _TMP48 + _TMP66;
    _w2_30033 = (_TMP54 + _TMP60)*5.00000000E-01 + _TMP72 + _TMP78;
    _w40033 = _TMP84 + 2.00000000E+00*_TMP90 + _TMP96;
    _weight_sum_inv0033 = 1.00000000E+00/(4.00000000E+00*(_w10033 + 2.00000000E+00*_w2_30033 + _w40033));
    _dxdy_mirror_x0033 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0033 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0033 = -gl_TexCoord[1].xy;
    _tex_coords0101 = gl_TexCoord[0].xy + _dxdy_mirror_xy0033*_sample1d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0101);
    _sample1a0033 = _TMP25.xyz;
    _tex_coords0107 = gl_TexCoord[0].xy + _dxdy_mirror_xy0033*_sample2d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0107);
    _sample2a0033 = _TMP25.xyz;
    _tex_coords0113 = gl_TexCoord[0].xy + _dxdy_mirror_xy0033*_sample3d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0113);
    _sample3a0033 = _TMP25.xyz;
    _tex_coords0119 = gl_TexCoord[0].xy + _dxdy_mirror_xy0033*_sample4d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0119);
    _sample4a0033 = _TMP25.xyz;
    _tex_coords0125 = gl_TexCoord[0].xy + _dxdy_mirror_y0033*_sample1d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0125);
    _sample1b0033 = _TMP25.xyz;
    _tex_coords0131 = gl_TexCoord[0].xy + _dxdy_mirror_y0033*_sample2d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0131);
    _sample2b0033 = _TMP25.xyz;
    _tex_coords0137 = gl_TexCoord[0].xy + _dxdy_mirror_y0033*_sample3d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0137);
    _sample3b0033 = _TMP25.xyz;
    _tex_coords0143 = gl_TexCoord[0].xy + _dxdy_mirror_y0033*_sample4d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0143);
    _sample4b0033 = _TMP25.xyz;
    _tex_coords0149 = gl_TexCoord[0].xy + _dxdy_mirror_x0033*_sample1d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0149);
    _sample1c0033 = _TMP25.xyz;
    _tex_coords0155 = gl_TexCoord[0].xy + _dxdy_mirror_x0033*_sample2d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0155);
    _sample2c0033 = _TMP25.xyz;
    _tex_coords0161 = gl_TexCoord[0].xy + _dxdy_mirror_x0033*_sample3d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0161);
    _sample3c0033 = _TMP25.xyz;
    _tex_coords0167 = gl_TexCoord[0].xy + _dxdy_mirror_x0033*_sample4d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0167);
    _sample4c0033 = _TMP25.xyz;
    _tex_coords0173 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0173);
    _sample1d0033 = _TMP25.xyz;
    _tex_coords0179 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample2d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0179);
    _sample2d0033 = _TMP25.xyz;
    _tex_coords0185 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample3d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0185);
    _sample3d0033 = _TMP25.xyz;
    _tex_coords0191 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample4d_texel_offset0033;
    _TMP25 = texture2D(_input_texture1, _tex_coords0191);
    _sum0033 = _w10033*(_sample1a0033 + _sample1b0033 + _sample1c0033 + _sample1d0033);
    _sum0033 = _sum0033 + _w2_30033*(_sample2a0033 + _sample2b0033 + _sample2c0033 + _sample2d0033);
    _sum0033 = _sum0033 + _w2_30033*(_sample3a0033 + _sample3b0033 + _sample3c0033 + _sample3d0033);
    _sum0033 = _sum0033 + _w40033*(_sample4a0033 + _sample4b0033 + _sample4c0033 + _TMP25.xyz);
    _TMP30 = _sum0033*_weight_sum_inv0033;
    _color0197 = vec4(_TMP30.x, _TMP30.y, _TMP30.z, 1.00000000E+00);
    gl_FragColor = _color0197;
    return;
} // main end
