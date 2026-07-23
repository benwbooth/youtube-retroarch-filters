// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3x3.cg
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

vec4 _TMP4;
uniform sampler2D _input_texture1;
vec3 _TMP9;
float _texel0to1ratio0012;
vec2 _sample0d_texel_offset0012;
vec2 _dxdy_mirror_x0012;
vec2 _dxdy_mirror_y0012;
vec2 _dxdy_mirror_xy0012;
vec3 _sample0a0012;
vec3 _sample0b0012;
vec3 _sample0c0012;
float _TMP13;
vec2 _tex_coords0018;
vec2 _tex_coords0024;
vec2 _tex_coords0030;
vec2 _tex_coords0036;
vec4 _color0042;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP13 = pow(2.71828198E+00, -1.27322698E+00);
    _texel0to1ratio0012 = _TMP13/(5.00000000E-01 + _TMP13);
    _sample0d_texel_offset0012 = vec2(_texel0to1ratio0012, _texel0to1ratio0012);
    _dxdy_mirror_x0012 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0012 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0012 = -gl_TexCoord[1].xy;
    _tex_coords0018 = gl_TexCoord[0].xy + _dxdy_mirror_xy0012*_sample0d_texel_offset0012;
    _TMP4 = texture2D(_input_texture1, _tex_coords0018);
    _sample0a0012 = _TMP4.xyz;
    _tex_coords0024 = gl_TexCoord[0].xy + _dxdy_mirror_y0012*_sample0d_texel_offset0012;
    _TMP4 = texture2D(_input_texture1, _tex_coords0024);
    _sample0b0012 = _TMP4.xyz;
    _tex_coords0030 = gl_TexCoord[0].xy + _dxdy_mirror_x0012*_sample0d_texel_offset0012;
    _TMP4 = texture2D(_input_texture1, _tex_coords0030);
    _sample0c0012 = _TMP4.xyz;
    _tex_coords0036 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample0d_texel_offset0012;
    _TMP4 = texture2D(_input_texture1, _tex_coords0036);
    _TMP9 = 2.50000000E-01*(_sample0a0012 + _sample0b0012 + _sample0c0012 + _TMP4.xyz);
    _color0042 = vec4(_TMP9.x, _TMP9.y, _TMP9.z, 1.00000000E+00);
    gl_FragColor = _color0042;
    return;
} // main end
