// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/blur3x3resize.cg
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

float _TMP10;
float _TMP9;
vec4 _TMP11;
uniform sampler2D _input_texture1;
vec3 _TMP16;
vec2 _dx0019;
vec2 _dy0019;
vec2 _sample1_uv0019;
vec2 _sample7_uv0019;
vec3 _sample00019;
vec3 _sample10019;
vec3 _sample20019;
vec3 _sample30019;
vec3 _sample40019;
vec3 _sample50019;
vec3 _sample60019;
vec3 _sample70019;
float _weight_sum_inv0019;
vec3 _sum0019;
vec2 _tex_coords0021;
vec2 _tex_coords0033;
vec2 _tex_coords0039;
vec2 _tex_coords0051;
vec2 _tex_coords0057;
vec2 _tex_coords0069;
float _TMP76;
float _x0077;
float _TMP82;
float _x0083;
vec4 _color0087;

 // main procedure, the original name was main_fragment
void main()
{


    _dx0019 = vec2(gl_TexCoord[1].x, 0.00000000E+00);
    _dy0019 = vec2(0.00000000E+00, gl_TexCoord[1].y);
    _sample1_uv0019 = gl_TexCoord[0].xy - _dy0019;
    _sample7_uv0019 = gl_TexCoord[0].xy + _dy0019;
    _tex_coords0021 = _sample1_uv0019 - _dx0019;
    _TMP11 = texture2D(_input_texture1, _tex_coords0021);
    _sample00019 = _TMP11.xyz;
    _TMP11 = texture2D(_input_texture1, _sample1_uv0019);
    _sample10019 = _TMP11.xyz;
    _tex_coords0033 = _sample1_uv0019 + _dx0019;
    _TMP11 = texture2D(_input_texture1, _tex_coords0033);
    _sample20019 = _TMP11.xyz;
    _tex_coords0039 = gl_TexCoord[0].xy - _dx0019;
    _TMP11 = texture2D(_input_texture1, _tex_coords0039);
    _sample30019 = _TMP11.xyz;
    _TMP11 = texture2D(_input_texture1, gl_TexCoord[0].xy);
    _sample40019 = _TMP11.xyz;
    _tex_coords0051 = gl_TexCoord[0].xy + _dx0019;
    _TMP11 = texture2D(_input_texture1, _tex_coords0051);
    _sample50019 = _TMP11.xyz;
    _tex_coords0057 = _sample7_uv0019 - _dx0019;
    _TMP11 = texture2D(_input_texture1, _tex_coords0057);
    _sample60019 = _TMP11.xyz;
    _TMP11 = texture2D(_input_texture1, _sample7_uv0019);
    _sample70019 = _TMP11.xyz;
    _tex_coords0069 = _sample7_uv0019 + _dx0019;
    _TMP11 = texture2D(_input_texture1, _tex_coords0069);
    _TMP9 = dot(vec2( 1.00000000E+00, 0.00000000E+00), vec2( 1.00000000E+00, 0.00000000E+00));
    _x0077 = -_TMP9*1.27322698E+00;
    _TMP76 = pow(2.71828198E+00, _x0077);
    _TMP10 = dot(vec2( 1.00000000E+00, 1.00000000E+00), vec2( 1.00000000E+00, 1.00000000E+00));
    _x0083 = -_TMP10*1.27322698E+00;
    _TMP82 = pow(2.71828198E+00, _x0083);
    _weight_sum_inv0019 = 1.00000000E+00/(1.00000000E+00 + 4.00000000E+00*(_TMP76 + _TMP82));
    _sum0019 = _sample40019 + _TMP76*(_sample10019 + _sample30019 + _sample50019 + _sample70019) + _TMP82*(_sample00019 + _sample20019 + _sample60019 + _TMP11.xyz);
    _TMP16 = _sum0019*_weight_sum_inv0019;
    _color0087 = vec4(_TMP16.x, _TMP16.y, _TMP16.z, 1.00000000E+00);
    gl_FragColor = _color0087;
    return;
} // main end
