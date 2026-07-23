// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur9x9-last-pass.cg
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
float _TMP39;
float _TMP38;
float _TMP37;
vec4 _TMP40;
float _TMP11;
float _TMP10;
float _TMP9;
float _TMP8;
float _TMP7;
float _TMP6;
float _TMP5;
float _TMP4;
float _TMP3;
float _TMP2;
uniform sampler2D _input_texture1;
vec3 _TMP46;
float _texel1to2ratio0049;
float _texel3to4ratio0049;
vec2 _sample1R_texel_offset0049;
vec2 _sample2R_texel_offset0049;
vec2 _sample3d_texel_offset0049;
vec2 _sample4d_texel_offset0049;
vec2 _sample5d_texel_offset0049;
vec2 _sample6d_texel_offset0049;
float _w10049;
float _w20049;
float _w30049;
float _w40049;
float _w60049;
float _weight_sum_inv0049;
vec2 _dxdy_mirror_x0049;
vec2 _dxdy_mirror_y0049;
vec2 _dxdy_mirror_xy0049;
vec3 _sample0C0049;
vec3 _sample1R0049;
vec3 _sample1D0049;
vec3 _sample1L0049;
vec3 _sample1U0049;
vec3 _sample2R0049;
vec3 _sample2D0049;
vec3 _sample2L0049;
vec3 _sample2U0049;
vec3 _sample3d0049;
vec3 _sample3c0049;
vec3 _sample3b0049;
vec3 _sample3a0049;
vec3 _sample4d0049;
vec3 _sample4c0049;
vec3 _sample4b0049;
vec3 _sample4a0049;
vec3 _sample5d0049;
vec3 _sample5c0049;
vec3 _sample5b0049;
vec3 _sample5a0049;
vec3 _sample6d0049;
vec3 _sample6c0049;
vec3 _sample6b0049;
vec3 _sum0049;
float _TMP50;
float _TMP54;
float _TMP58;
float _TMP62;
float _TMP68;
float _x0069;
float _TMP74;
float _x0075;
float _TMP80;
float _x0081;
float _TMP86;
float _x0087;
float _TMP92;
float _x0093;
float _TMP98;
float _x0099;
float _TMP104;
float _x0105;
float _TMP110;
float _x0111;
float _TMP116;
float _x0117;
float _TMP122;
float _x0123;
vec2 _tex_coords0133;
vec2 _tex_coords0139;
vec2 _tex_coords0145;
vec2 _tex_coords0151;
vec2 _tex_coords0157;
vec2 _tex_coords0163;
vec2 _tex_coords0169;
vec2 _tex_coords0175;
vec2 _tex_coords0181;
vec2 _tex_coords0187;
vec2 _tex_coords0193;
vec2 _tex_coords0199;
vec2 _tex_coords0205;
vec2 _tex_coords0211;
vec2 _tex_coords0217;
vec2 _tex_coords0223;
vec2 _tex_coords0229;
vec2 _tex_coords0235;
vec2 _tex_coords0241;
vec2 _tex_coords0247;
vec2 _tex_coords0253;
vec2 _tex_coords0259;
vec2 _tex_coords0265;
vec2 _tex_coords0271;
vec4 _color0277;

 // main procedure, the original name was main_fragment
void main()
{


    _TMP50 = pow(2.71828198E+00, -1.62647530E-01);
    _TMP54 = pow(2.71828198E+00, -6.50590122E-01);
    _TMP58 = pow(2.71828198E+00, -1.46382773E+00);
    _TMP62 = pow(2.71828198E+00, -2.60236049E+00);
    _texel1to2ratio0049 = _TMP54/(_TMP50 + _TMP54);
    _texel3to4ratio0049 = _TMP62/(_TMP58 + _TMP62);
    _sample1R_texel_offset0049 = vec2( 1.00000000E+00, 0.00000000E+00) + vec2(_texel1to2ratio0049, 0.00000000E+00);
    _sample2R_texel_offset0049 = vec2( 3.00000000E+00, 0.00000000E+00) + vec2(_texel3to4ratio0049, 0.00000000E+00);
    _sample3d_texel_offset0049 = vec2( 1.00000000E+00, 1.00000000E+00) + vec2(_texel1to2ratio0049, _texel1to2ratio0049);
    _sample4d_texel_offset0049 = vec2( 3.00000000E+00, 1.00000000E+00) + vec2(_texel3to4ratio0049, _texel1to2ratio0049);
    _sample5d_texel_offset0049 = vec2( 1.00000000E+00, 3.00000000E+00) + vec2(_texel1to2ratio0049, _texel3to4ratio0049);
    _sample6d_texel_offset0049 = vec2( 3.00000000E+00, 3.00000000E+00) + vec2(_texel3to4ratio0049, _texel3to4ratio0049);
    _TMP2 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0069 = -_TMP2*1.62647530E-01;
    _TMP68 = pow(2.71828198E+00, _x0069);
    _TMP3 = dot(vec2( 2.00000000E+00, 1.00000000E+00), vec2( 2.00000000E+00, 1.00000000E+00));
    _x0075 = -_TMP3*1.62647530E-01;
    _TMP74 = pow(2.71828198E+00, _x0075);
    _TMP4 = dot(vec2( 2.00000000E+00, 2.00000000E+00), vec2( 2.00000000E+00, 2.00000000E+00));
    _x0081 = -_TMP4*1.62647530E-01;
    _TMP80 = pow(2.71828198E+00, _x0081);
    _TMP5 = dot(vec2( 3.00000000E+00, 1.00000000E+00), vec2( 3.00000000E+00, 1.00000000E+00));
    _x0087 = -_TMP5*1.62647530E-01;
    _TMP86 = pow(2.71828198E+00, _x0087);
    _TMP6 = dot(vec2( 4.00000000E+00, 1.00000000E+00), vec2( 4.00000000E+00, 1.00000000E+00));
    _x0093 = -_TMP6*1.62647530E-01;
    _TMP92 = pow(2.71828198E+00, _x0093);
    _TMP7 = dot(vec2( 3.00000000E+00, 2.00000000E+00), vec2( 3.00000000E+00, 2.00000000E+00));
    _x0099 = -_TMP7*1.62647530E-01;
    _TMP98 = pow(2.71828198E+00, _x0099);
    _TMP8 = dot(vec2( 4.00000000E+00, 2.00000000E+00), vec2( 4.00000000E+00, 2.00000000E+00));
    _x0105 = -_TMP8*1.62647530E-01;
    _TMP104 = pow(2.71828198E+00, _x0105);
    _TMP9 = dot(vec2( 3.00000000E+00, 3.00000000E+00), vec2( 3.00000000E+00, 3.00000000E+00));
    _x0111 = -_TMP9*1.62647530E-01;
    _TMP110 = pow(2.71828198E+00, _x0111);
    _TMP10 = dot(vec2( 4.00000000E+00, 3.00000000E+00), vec2( 4.00000000E+00, 3.00000000E+00));
    _x0117 = -_TMP10*1.62647530E-01;
    _TMP116 = pow(2.71828198E+00, _x0117);
    _TMP11 = dot(vec2( 4.00000000E+00, 4.00000000E+00), vec2( 4.00000000E+00, 4.00000000E+00));
    _x0123 = -_TMP11*1.62647530E-01;
    _TMP122 = pow(2.71828198E+00, _x0123);
    _w10049 = _TMP50 + _TMP54;
    _w20049 = _TMP58 + _TMP62;
    _w30049 = _TMP68 + 2.00000000E+00*_TMP74 + _TMP80;
    _w40049 = _TMP86 + _TMP92 + _TMP98 + _TMP104;
    _w60049 = _TMP110 + 2.00000000E+00*_TMP116 + _TMP122;
    _weight_sum_inv0049 = 1.00000000E+00/(1.00000000E+00 + 4.00000000E+00*(_w10049 + _w20049 + _w30049 + _w40049 + _w40049 + _w60049));
    _dxdy_mirror_x0049 = gl_TexCoord[1].xy*vec2( -1.00000000E+00, 1.00000000E+00);
    _dxdy_mirror_y0049 = gl_TexCoord[1].xy*vec2( 1.00000000E+00, -1.00000000E+00);
    _dxdy_mirror_xy0049 = -gl_TexCoord[1].xy;
    _TMP40 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sample0C0049 = _TMP40.xyz;
    _tex_coords0133 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0133);
    _sample1R0049 = _TMP40.xyz;
    _tex_coords0139 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample1R_texel_offset0049.yx;
    _TMP40 = texture2D(_input_texture1, _tex_coords0139);
    _sample1D0049 = _TMP40.xyz;
    _tex_coords0145 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0145);
    _sample1L0049 = _TMP40.xyz;
    _tex_coords0151 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample1R_texel_offset0049.yx;
    _TMP40 = texture2D(_input_texture1, _tex_coords0151);
    _sample1U0049 = _TMP40.xyz;
    _tex_coords0157 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample2R_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0157);
    _sample2R0049 = _TMP40.xyz;
    _tex_coords0163 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample2R_texel_offset0049.yx;
    _TMP40 = texture2D(_input_texture1, _tex_coords0163);
    _sample2D0049 = _TMP40.xyz;
    _tex_coords0169 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample2R_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0169);
    _sample2L0049 = _TMP40.xyz;
    _tex_coords0175 = gl_TexCoord[0].xy - gl_TexCoord[1].xy*_sample2R_texel_offset0049.yx;
    _TMP40 = texture2D(_input_texture1, _tex_coords0175);
    _sample2U0049 = _TMP40.xyz;
    _tex_coords0181 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample3d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0181);
    _sample3d0049 = _TMP40.xyz;
    _tex_coords0187 = gl_TexCoord[0].xy + _dxdy_mirror_x0049*_sample3d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0187);
    _sample3c0049 = _TMP40.xyz;
    _tex_coords0193 = gl_TexCoord[0].xy + _dxdy_mirror_y0049*_sample3d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0193);
    _sample3b0049 = _TMP40.xyz;
    _tex_coords0199 = gl_TexCoord[0].xy + _dxdy_mirror_xy0049*_sample3d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0199);
    _sample3a0049 = _TMP40.xyz;
    _tex_coords0205 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample4d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0205);
    _sample4d0049 = _TMP40.xyz;
    _tex_coords0211 = gl_TexCoord[0].xy + _dxdy_mirror_x0049*_sample4d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0211);
    _sample4c0049 = _TMP40.xyz;
    _tex_coords0217 = gl_TexCoord[0].xy + _dxdy_mirror_y0049*_sample4d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0217);
    _sample4b0049 = _TMP40.xyz;
    _tex_coords0223 = gl_TexCoord[0].xy + _dxdy_mirror_xy0049*_sample4d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0223);
    _sample4a0049 = _TMP40.xyz;
    _tex_coords0229 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample5d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0229);
    _sample5d0049 = _TMP40.xyz;
    _tex_coords0235 = gl_TexCoord[0].xy + _dxdy_mirror_x0049*_sample5d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0235);
    _sample5c0049 = _TMP40.xyz;
    _tex_coords0241 = gl_TexCoord[0].xy + _dxdy_mirror_y0049*_sample5d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0241);
    _sample5b0049 = _TMP40.xyz;
    _tex_coords0247 = gl_TexCoord[0].xy + _dxdy_mirror_xy0049*_sample5d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0247);
    _sample5a0049 = _TMP40.xyz;
    _tex_coords0253 = gl_TexCoord[0].xy + gl_TexCoord[1].xy*_sample6d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0253);
    _sample6d0049 = _TMP40.xyz;
    _tex_coords0259 = gl_TexCoord[0].xy + _dxdy_mirror_x0049*_sample6d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0259);
    _sample6c0049 = _TMP40.xyz;
    _tex_coords0265 = gl_TexCoord[0].xy + _dxdy_mirror_y0049*_sample6d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0265);
    _sample6b0049 = _TMP40.xyz;
    _tex_coords0271 = gl_TexCoord[0].xy + _dxdy_mirror_xy0049*_sample6d_texel_offset0049;
    _TMP40 = texture2D(_input_texture1, _tex_coords0271);
    _sum0049 = _sample0C0049 + _w10049*(_sample1R0049 + _sample1D0049 + _sample1L0049 + _sample1U0049);
    _sum0049 = _sum0049 + _w20049*(_sample2R0049 + _sample2D0049 + _sample2L0049 + _sample2U0049);
    _sum0049 = _sum0049 + _w30049*(_sample3d0049 + _sample3c0049 + _sample3b0049 + _sample3a0049);
    _sum0049 = _sum0049 + _w40049*(_sample4d0049 + _sample4c0049 + _sample4b0049 + _sample4a0049);
    _sum0049 = _sum0049 + _w40049*(_sample5d0049 + _sample5c0049 + _sample5b0049 + _sample5a0049);
    _sum0049 = _sum0049 + _w60049*(_sample6d0049 + _sample6c0049 + _sample6b0049 + _TMP40.xyz);
    _TMP46 = _sum0049*_weight_sum_inv0049;
    _color0277 = vec4(_TMP46.x, _TMP46.y, _TMP46.z, 1.00000000E+00);
    _TMP37 = pow(_color0277.x, 4.54545438E-01);
    _TMP38 = pow(_color0277.y, 4.54545438E-01);
    _TMP39 = pow(_color0277.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP37, _TMP38, _TMP39);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0277.w);
    gl_FragColor = _ret_0;
    return;
} // main end
