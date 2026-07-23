// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/ntsc/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: ntsc/shaders/ntsc-pass2-2phase-gamma.cg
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
    _c0023 = gl_TexCoord[0].xy + vec2(-3.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(3.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _sums10021*vec3( -1.74843997E-04, 1.38476200E-03, 1.38476200E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-3.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(3.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -2.05844000E-04, 1.67831196E-03, 1.67831196E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-3.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(3.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.49453001E-04, 2.02171504E-03, 2.02171504E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.90000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.90000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -5.16930013E-05, 2.42056209E-03, 2.42056209E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.80000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.80000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 0.00000000E+00, 2.88045988E-03, 2.88045988E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.70000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.70000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -6.61710001E-05, 3.40687903E-03, 3.40687903E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.60000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.60000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -2.45058007E-04, 4.00498509E-03, 4.00498509E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.50000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.50000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -4.32928005E-04, 4.67944518E-03, 4.67944518E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -4.72643995E-04, 5.43421786E-03, 5.43421786E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -2.52236001E-04, 6.27233181E-03, 6.27233181E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.98929003E-04, 7.19565386E-03, 7.19565386E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 6.87058026E-04, 8.20466504E-03, 8.20466504E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 9.44112020E-04, 9.29823797E-03, 9.29823797E-03);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.90000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.90000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 8.03467003E-04, 1.04734497E-02, 1.04734497E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.80000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.80000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 3.63199011E-04, 1.17254127E-02, 1.17254127E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.70000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.70000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.34219999E-05, 1.30471550E-02, 1.30471550E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.60000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.60000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 2.53401988E-04, 1.44295478E-02, 1.44295478E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.50000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.50000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.33946096E-03, 1.58613063E-02, 1.58613063E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.40000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 2.93297204E-03, 1.73290372E-02, 1.73290372E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.30000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 3.98348505E-03, 1.88173819E-02, 1.88173819E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.20000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 3.02668312E-03, 2.03092191E-02, 2.03092191E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.10000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.10205601E-03, 2.17859522E-02, 2.17859522E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-1.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(1.00000000E+01*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -8.37302580E-03, 2.32278574E-02, 2.32278574E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-9.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(9.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -1.68977007E-02, 2.46144999E-02, 2.46144999E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-8.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(8.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -2.29144804E-02, 2.59252023E-02, 2.59252023E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-7.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(7.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -2.16423478E-02, 2.71395463E-02, 2.71395463E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-6.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(6.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( -8.86327308E-03, 2.82378923E-02, 2.82378923E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-5.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(5.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.72719564E-02, 2.92019099E-02, 2.92019099E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-4.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(4.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 5.49219213E-02, 3.00150812E-02, 3.00150812E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-3.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(3.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 9.83425826E-02, 3.06631699E-02, 3.06631699E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-2.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(2.00000000E+00*_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.39044285E-01, 3.11346408E-02, 3.11346408E-02);
    _c0023 = gl_TexCoord[0].xy + vec2(-_one_x0021, 0.00000000E+00);
    _TMP1 = texture2D(_decal, _c0023);
    _c0025 = gl_TexCoord[0].xy + vec2(_one_x0021, 0.00000000E+00);
    _TMP2 = texture2D(_decal, _c0025);
    _sums10021 = _TMP1.xyz + _TMP2.xyz;
    _signal0021 = _signal0021 + _sums10021*vec3( 1.68055832E-01, 3.14209945E-02, 3.14209945E-02);
    _TMP3 = texture2D(_decal, gl_TexCoord[0].xy);
    _signal0021 = _signal0021 + _TMP3.xyz*vec3( 1.78571433E-01, 3.15170325E-02, 3.15170325E-02);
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
