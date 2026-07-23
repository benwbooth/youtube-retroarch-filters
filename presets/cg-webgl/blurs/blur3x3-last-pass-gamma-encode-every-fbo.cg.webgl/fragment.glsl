// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3x3-last-pass-gamma-encode-every-fbo.cg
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
vec3 _TMP11;
uniform sampler2D _input_texture1;
vec3 _TMP18;
float _texel0to1ratio0021;
vec2 _sample0d_texel_offset0021;
vec2 _dxdy_mirror_x0021;
vec2 _dxdy_mirror_y0021;
vec2 _dxdy_mirror_xy0021;
float _TMP22;
vec4 _TMP26;
vec2 _tex_coords0027;
vec4 _TMP44;
vec2 _tex_coords0045;
vec4 _TMP62;
vec2 _tex_coords0063;
vec4 _TMP80;
vec2 _tex_coords0081;
vec4 _color0099;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP22 = pow(2.71828198E+00, -1.27322698E+00);
    _texel0to1ratio0021 = _TMP22/(5.00000000E-01 + _TMP22);
    _sample0d_texel_offset0021 = vec2(_texel0to1ratio0021, _texel0to1ratio0021);
    _dxdy_mirror_x0021 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0021 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0021 = -gl_TexCoord[1].xy;
    _tex_coords0027 = gl_TexCoord[0].xy + _dxdy_mirror_xy0021*_sample0d_texel_offset0021;
    _TMP9 = texture2D(_input_texture1, _tex_coords0027);
    _TMP6 = pow(_TMP9.x, 2.20000005E+00);
    _TMP7 = pow(_TMP9.y, 2.20000005E+00);
    _TMP8 = pow(_TMP9.z, 2.20000005E+00);
    _TMP11 = vec3(_TMP6, _TMP7, _TMP8);
    _TMP26 = vec4(_TMP11.x, _TMP11.y, _TMP11.z, _TMP9.w);
    _tex_coords0045 = gl_TexCoord[0].xy + _dxdy_mirror_y0021*_sample0d_texel_offset0021;
    _TMP9 = texture2D(_input_texture1, _tex_coords0045);
    _TMP6 = pow(_TMP9.x, 2.20000005E+00);
    _TMP7 = pow(_TMP9.y, 2.20000005E+00);
    _TMP8 = pow(_TMP9.z, 2.20000005E+00);
    _TMP11 = vec3(_TMP6, _TMP7, _TMP8);
    _TMP44 = vec4(_TMP11.x, _TMP11.y, _TMP11.z, _TMP9.w);
    _tex_coords0063 = gl_TexCoord[0].xy + _dxdy_mirror_x0021*_sample0d_texel_offset0021;
    _TMP9 = texture2D(_input_texture1, _tex_coords0063);
    _TMP6 = pow(_TMP9.x, 2.20000005E+00);
    _TMP7 = pow(_TMP9.y, 2.20000005E+00);
    _TMP8 = pow(_TMP9.z, 2.20000005E+00);
    _TMP11 = vec3(_TMP6, _TMP7, _TMP8);
    _TMP62 = vec4(_TMP11.x, _TMP11.y, _TMP11.z, _TMP9.w);
    _tex_coords0081 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample0d_texel_offset0021;
    _TMP9 = texture2D(_input_texture1, _tex_coords0081);
    _TMP6 = pow(_TMP9.x, 2.20000005E+00);
    _TMP7 = pow(_TMP9.y, 2.20000005E+00);
    _TMP8 = pow(_TMP9.z, 2.20000005E+00);
    _TMP11 = vec3(_TMP6, _TMP7, _TMP8);
    _TMP80 = vec4(_TMP11.x, _TMP11.y, _TMP11.z, _TMP9.w);
    _TMP18 = 2.50000000E-01*(_TMP26.xyz + _TMP44.xyz + _TMP62.xyz + _TMP80.xyz);
    _color0099 = vec4(_TMP18.x, _TMP18.y, _TMP18.z, 1.00000000E+00);
    _TMP6 = pow(_color0099.x, 4.54545438E-01);
    _TMP7 = pow(_color0099.y, 4.54545438E-01);
    _TMP8 = pow(_color0099.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP6, _TMP7, _TMP8);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0099.w);
    gl_FragColor = _ret_0;
    return;
} // main end
