// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/ntsc-pass2-3phase-gamma.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic NTSC_CRT_GAMMA
//semantic NTSC_MONITOR_GAMMA
//var float2 IN.video_size :  :  : 1 : 0
//var float2 IN.texture_size :  : _IN1._texture_size1 : 1 : 1
//var float2 IN.output_size :  :  : 1 : 0
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float NTSC_CRT_GAMMA :  : _NTSC_CRT_GAMMA : -1 : 1
//var float NTSC_MONITOR_GAMMA :  : _NTSC_MONITOR_GAMMA : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size1;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size2;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size3;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord;
    vec4 _Color;
};

vec4 _ret_0;
vec3 _TMP4;
float _TMP7;
float _TMP6;
float _TMP5;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
uniform input _IN1;
float _one_x0021;
vec3 _signal0021;
vec3 _sums10021;
vec3 _gamma_mod0021;
vec2 _c0023;
vec2 _c0025;
vec3 _r0031;
uniform sampler2D _decal;
uniform float _NTSC_CRT_GAMMA;
uniform float _NTSC_MONITOR_GAMMA;

 // main procedure, the original name was main_fragment
void main()
{


    _one_x0021 = 1.00000000E+00/_IN1._texture_size1.x;
    _c0023 = gl_TexCoord[0].xy + vec2(-2.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _sums10021*vec3( -1.20200002E-05, -1.18846998E-04, -1.18846998E-04);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -2.21459995E-05, -2.71305995E-04, -2.71305995E-04);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.31549996E-05, -5.02642011E-04, -5.02642011E-04);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.20200002E-05, -9.30832990E-04, -9.30832990E-04);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -4.99790003E-05, -1.45101303E-03, -1.45101303E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.90000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.90000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.13939997E-04, -2.06474401E-03, -2.06474401E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.80000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.80000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.22149999E-04, -2.70043197E-03, -2.70043197E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.70000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.70000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -5.61200022E-06, -3.24127590E-03, -3.24127590E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.60000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.60000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.70515996E-04, -3.52494791E-03, -3.52494791E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.50000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.50000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 2.37198998E-04, -3.35028395E-03, -3.35028395E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.69640000E-04, -2.49172910E-03, -2.49172910E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 2.85688002E-04, -7.21148972E-04, -7.21148972E-04);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 9.84573970E-04, 2.16465909E-03, 2.16465909E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 2.01868289E-03, 6.31363504E-03, 6.31363504E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 2.00227508E-03, 1.17891030E-02, 1.17891030E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-9.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(9.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -9.09882016E-04, 1.85456593E-02, 1.85456593E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-8.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(8.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -7.04908092E-03, 2.64143962E-02, 2.64143962E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-7.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(7.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.32228602E-02, 3.51007096E-02, 3.51007096E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-6.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(6.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.26069309E-02, 4.41965684E-02, 4.41965684E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-5.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(5.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 2.46085995E-03, 5.32072037E-02, 5.32072037E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-4.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(4.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 3.58682238E-02, 6.15902767E-02, 6.15902767E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-3.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(3.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 8.40164497E-02, 6.88036010E-02, 6.88036010E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.35563493E-01, 7.43561909E-02, 7.43561909E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.75261274E-01, 7.78565630E-02, 7.78565630E-02);
    _TMP3 = texture2D(_decal, gl_TexCoord[0].xy);
    _signal0021 = _signal0021 + _TMP3.xyz*vec3( 1.90176547E-01, 7.90523961E-02, 7.90523961E-02);
    _r0031.x = dot(vec3( 1.00000000E+00, 9.55999970E-01, 6.20999992E-01), _signal0021);
    _r0031.y = dot(vec3( 1.00000000E+00, -2.72000015E-01, -6.47400022E-01), _signal0021);
    _r0031.z = dot(vec3( 1.00000000E+00, -1.10599995E+00, 1.70459998E+00), _signal0021);
    _gamma_mod0021 = vec3(_NTSC_CRT_GAMMA/_NTSC_MONITOR_GAMMA, _NTSC_CRT_GAMMA/_NTSC_MONITOR_GAMMA, _NTSC_CRT_GAMMA/_NTSC_MONITOR_GAMMA);
    _TMP5 = pow(_r0031.x, _gamma_mod0021.x);
    _TMP6 = pow(_r0031.y, _gamma_mod0021.y);
    _TMP7 = pow(_r0031.z, _gamma_mod0021.z);
    _TMP4 = vec3(_TMP5, _TMP6, _TMP7);
    _ret_0 = vec4(_TMP4.x, _TMP4.y, _TMP4.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
