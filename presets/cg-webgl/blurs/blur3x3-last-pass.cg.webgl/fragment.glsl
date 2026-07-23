// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3x3-last-pass.cg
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
float _TMP8;
float _TMP7;
float _TMP6;
vec4 _TMP9;
uniform sampler2D _input_texture1;
vec3 _TMP15;
float _texel0to1ratio0018;
vec2 _sample0d_texel_offset0018;
vec2 _dxdy_mirror_x0018;
vec2 _dxdy_mirror_y0018;
vec2 _dxdy_mirror_xy0018;
vec3 _sample0a0018;
vec3 _sample0b0018;
vec3 _sample0c0018;
float _TMP19;
vec2 _tex_coords0024;
vec2 _tex_coords0030;
vec2 _tex_coords0036;
vec2 _tex_coords0042;
vec4 _color0048;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP19 = pow(2.71828198E+00, -1.27322698E+00);
    _texel0to1ratio0018 = _TMP19/(5.00000000E-01 + _TMP19);
    _sample0d_texel_offset0018 = vec2(_texel0to1ratio0018, _texel0to1ratio0018);
    _dxdy_mirror_x0018 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0018 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0018 = -gl_TexCoord[1].xy;
    _tex_coords0024 = gl_TexCoord[0].xy + _dxdy_mirror_xy0018*_sample0d_texel_offset0018;
    _TMP9 = texture2D(_input_texture1, _tex_coords0024);
    _sample0a0018 = _TMP9.xyz;
    _tex_coords0030 = gl_TexCoord[0].xy + _dxdy_mirror_y0018*_sample0d_texel_offset0018;
    _TMP9 = texture2D(_input_texture1, _tex_coords0030);
    _sample0b0018 = _TMP9.xyz;
    _tex_coords0036 = gl_TexCoord[0].xy + _dxdy_mirror_x0018*_sample0d_texel_offset0018;
    _TMP9 = texture2D(_input_texture1, _tex_coords0036);
    _sample0c0018 = _TMP9.xyz;
    _tex_coords0042 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample0d_texel_offset0018;
    _TMP9 = texture2D(_input_texture1, _tex_coords0042);
    _TMP15 = 2.50000000E-01*(_sample0a0018 + _sample0b0018 + _sample0c0018 + _TMP9.xyz);
    _color0048 = vec4(_TMP15.x, _TMP15.y, _TMP15.z, 1.00000000E+00);
    _TMP6 = pow(_color0048.x, 4.54545438E-01);
    _TMP7 = pow(_color0048.y, 4.54545438E-01);
    _TMP8 = pow(_color0048.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP6, _TMP7, _TMP8);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0048.w);
    gl_FragColor = _ret_0;
    return;
} // main end
