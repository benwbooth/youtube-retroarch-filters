// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3x3resize-last-pass.cg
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
uniform sampler2D _input_texture1;
vec3 _TMP22;
vec2 _dx0025;
vec2 _dy0025;
vec2 _sample1_uv0025;
vec2 _sample7_uv0025;
vec3 _sample00025;
vec3 _sample10025;
vec3 _sample20025;
vec3 _sample30025;
vec3 _sample40025;
vec3 _sample50025;
vec3 _sample60025;
vec3 _sample70025;
float _weight_sum_inv0025;
vec3 _sum0025;
vec2 _tex_coords0027;
vec2 _tex_coords0039;
vec2 _tex_coords0045;
vec2 _tex_coords0057;
vec2 _tex_coords0063;
vec2 _tex_coords0075;
float _TMP82;
float _x0083;
float _TMP88;
float _x0089;
vec4 _color0093;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0025 = vec2(gl_TexCoord[1].x, 0.00000000E+00);
    _dy0025 = vec2(0.00000000E+00, gl_TexCoord[1].y);
    _sample1_uv0025 = gl_TexCoord[0].xy - _dy0025;
    _sample7_uv0025 = gl_TexCoord[0].xy + _dy0025;
    _tex_coords0027 = _sample1_uv0025 - _dx0025;
    _TMP16 = texture2D(_input_texture1, _tex_coords0027);
    _sample00025 = _TMP16.xyz;
    _TMP16 = texture2D(_input_texture1, _sample1_uv0025);
    _sample10025 = _TMP16.xyz;
    _tex_coords0039 = _sample1_uv0025 + _dx0025;
    _TMP16 = texture2D(_input_texture1, _tex_coords0039);
    _sample20025 = _TMP16.xyz;
    _tex_coords0045 = gl_TexCoord[0].xy - _dx0025;
    _TMP16 = texture2D(_input_texture1, _tex_coords0045);
    _sample30025 = _TMP16.xyz;
    _TMP16 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sample40025 = _TMP16.xyz;
    _tex_coords0057 = gl_TexCoord[0].xy + _dx0025;
    _TMP16 = texture2D(_input_texture1, _tex_coords0057);
    _sample50025 = _TMP16.xyz;
    _tex_coords0063 = _sample7_uv0025 - _dx0025;
    _TMP16 = texture2D(_input_texture1, _tex_coords0063);
    _sample60025 = _TMP16.xyz;
    _TMP16 = texture2D(_input_texture1, _sample7_uv0025);
    _sample70025 = _TMP16.xyz;
    _tex_coords0075 = _sample7_uv0025 + _dx0025;
    _TMP16 = texture2D(_input_texture1, _tex_coords0075);
    _TMP11 = dot(vec2( 1.00000000E+00, 0.00000000E+00), vec2( 1.00000000E+00, 0.00000000E+00));
    _x0083 = -_TMP11*1.27322698E+00;
    _TMP82 = pow(2.71828198E+00, _x0083);
    _TMP12 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0089 = -_TMP12*1.27322698E+00;
    _TMP88 = pow(2.71828198E+00, _x0089);
    _weight_sum_inv0025 = 1.00000000E+00/(1.00000000E+00 + 4.00000000E+00*(_TMP82 + _TMP88));
    _sum0025 = _sample40025 + _TMP82*(_sample10025 + _sample30025 + _sample50025 + _sample70025) + _TMP88*(_sample00025 + _sample20025 + _sample60025 + _TMP16.xyz);
    _TMP22 = _sum0025*_weight_sum_inv0025;
    _color0093 = vec4(_TMP22.x, _TMP22.y, _TMP22.z, 1.00000000E+00);
    _TMP13 = pow(_color0093.x, 4.54545438E-01);
    _TMP14 = pow(_color0093.y, 4.54545438E-01);
    _TMP15 = pow(_color0093.z, 4.54545438E-01);
    _TMP1 = vec3(_TMP13, _TMP14, _TMP15);
    _ret_0 = vec4(_TMP1.x, _TMP1.y, _TMP1.z, _color0093.w);
    gl_FragColor = _ret_0;
    return;
} // main end
