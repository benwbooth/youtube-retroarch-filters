// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur5x5-last-pass-gamma-encode-every-fbo.cg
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
vec3 _TMP19;
float _TMP4;
float _TMP3;
float _TMP2;
uniform sampler2D _input_texture1;
vec3 _TMP26;
float _texel1to2ratio0029;
vec2 _sample1R_texel_offset0029;
vec2 _sample2d_texel_offset0029;
float _w10029;
float _w20029;
float _weight_sum_inv0029;
vec2 _dxdy_mirror_x0029;
vec2 _dxdy_mirror_y0029;
vec2 _dxdy_mirror_xy0029;
vec3 _sum0029;
float _TMP30;
float _TMP34;
float _TMP40;
float _x0041;
float _TMP46;
float _x0047;
float _TMP52;
float _x0053;
vec4 _TMP56;
vec4 _TMP74;
vec2 _tex_coords0075;
vec4 _TMP92;
vec2 _tex_coords0093;
vec4 _TMP110;
vec2 _tex_coords0111;
vec4 _TMP128;
vec2 _tex_coords0129;
vec4 _TMP146;
vec2 _tex_coords0147;
vec4 _TMP164;
vec2 _tex_coords0165;
vec4 _TMP182;
vec2 _tex_coords0183;
vec4 _TMP200;
vec2 _tex_coords0201;
vec4 _color0219;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP30 = pow(2.71828198E+00, -5.15794277E-01);
    _TMP34 = pow(2.71828198E+00, -2.06317711E+00);
    _texel1to2ratio0029 = _TMP34/(_TMP30 + _TMP34);
    _sample1R_texel_offset0029 = vec2( 1.00000000E+00, 0.00000000E+00) + vec2(_texel1to2ratio0029, 0.00000000E+00);
    _sample2d_texel_offset0029 = vec2( 1.00000000E+00, 1.00000000E+00) + vec2(_texel1to2ratio0029, _texel1to2ratio0029);
    _TMP2 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0041 = -_TMP2*5.15794277E-01;
    _TMP40 = pow(2.71828198E+00, _x0041);
    _TMP3 = dot(vec2( 2.00000000E+00, 1.00000000E+00), vec2( 2.00000000E+00, 1.00000000E+00));
    _x0047 = -_TMP3*5.15794277E-01;
    _TMP46 = pow(2.71828198E+00, _x0047);
    _TMP4 = dot(vec2( 2.00000000E+00, 2.00000000E+00), vec2( 2.00000000E+00, 2.00000000E+00));
    _x0053 = -_TMP4*5.15794277E-01;
    _TMP52 = pow(2.71828198E+00, _x0053);
    _w10029 = _TMP30 + _TMP34;
    _w20029 = _TMP40 + 2.00000000E+00*_TMP46 + _TMP52;
    _weight_sum_inv0029 = 1.00000000E+00/(1.00000000E+00 + 4.00000000E+00*(_w10029 + _w20029));
    _dxdy_mirror_x0029 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0029 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0029 = -gl_TexCoord[1].xy;
    _TMP17 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP56 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0075 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0029;
    _TMP17 = texture2D(_input_texture1, _tex_coords0075);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP74 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0093 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0029.yx;
    _TMP17 = texture2D(_input_texture1, _tex_coords0093);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP92 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0111 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0029;
    _TMP17 = texture2D(_input_texture1, _tex_coords0111);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP110 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0129 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0029.yx;
    _TMP17 = texture2D(_input_texture1, _tex_coords0129);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP128 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0147 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample2d_texel_offset0029;
    _TMP17 = texture2D(_input_texture1, _tex_coords0147);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP146 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0165 = gl_TexCoord[0].xy + _dxdy_mirror_x0029*_sample2d_texel_offset0029;
    _TMP17 = texture2D(_input_texture1, _tex_coords0165);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP164 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0183 = gl_TexCoord[0].xy + _dxdy_mirror_y0029*_sample2d_texel_offset0029;
    _TMP17 = texture2D(_input_texture1, _tex_coords0183);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP182 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _tex_coords0201 = gl_TexCoord[0].xy + _dxdy_mirror_xy0029*_sample2d_texel_offset0029;
    _TMP17 = texture2D(_input_texture1, _tex_coords0201);
    _TMP14 = pow(_TMP17.x, 2.20000005E+00);
    _TMP15 = pow(_TMP17.y, 2.20000005E+00);
    _TMP16 = pow(_TMP17.z, 2.20000005E+00);
    _TMP19 = vec3(_TMP14, _TMP15, _TMP16);
    _TMP200 = vec4(_TMP19.x, _TMP19.y, _TMP19.z, _TMP17.w);
    _sum0029 = _TMP56.xyz + _w10029*(_TMP74.xyz + _TMP92.xyz + _TMP110.xyz + _TMP128.xyz);
    _sum0029 = _sum0029 + _w20029*(_TMP200.xyz + _TMP182.xyz + _TMP164.xyz + _TMP146.xyz);
    _TMP26 = _sum0029*_weight_sum_inv0029;
    _color0219 = vec4(_TMP26.x, _TMP26.y, _TMP26.z, 1.00000000E+00);
    _TMP14 = pow(_color0219.x, 4.54545438E-01);
    _TMP15 = pow(_color0219.y, 4.54545438E-01);
    _TMP16 = pow(_color0219.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP14, _TMP15, _TMP16);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0219.w);
    gl_FragColor = _ret_0;
    return;
} // main end
