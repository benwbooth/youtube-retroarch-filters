// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/bloom.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic BLOOM_LUMINANCE
//semantic BLOOM_MIDDLE_GRAY
//semantic BLOOM_WHITE_CUTOFF
//semantic PixelOffsets
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float BLOOM_LUMINANCE :  : _BLOOM_LUMINANCE : -1 : 1
//var float BLOOM_MIDDLE_GRAY :  : _BLOOM_MIDDLE_GRAY : -1 : 1
//var float BLOOM_WHITE_CUTOFF :  : _BLOOM_WHITE_CUTOFF : -1 : 1
//var float2 PixelOffsets[0] :  : _PixelOffsets[0] : -1 : 1
//var float2 PixelOffsets[1] :  : _PixelOffsets[1] : -1 : 1
//var float2 PixelOffsets[2] :  : _PixelOffsets[2] : -1 : 1
//var float2 PixelOffsets[3] :  : _PixelOffsets[3] : -1 : 1
//var float2 PixelOffsets[4] :  : _PixelOffsets[4] : -1 : 1
//var float2 PixelOffsets[5] :  : _PixelOffsets[5] : -1 : 1
//var float2 PixelOffsets[6] :  : _PixelOffsets[6] : -1 : 1
//var float2 PixelOffsets[7] :  : _PixelOffsets[7] : -1 : 1
//var float2 PixelOffsets[8] :  : _PixelOffsets[8] : -1 : 1
//var float2 PixelOffsets[9] :  : _PixelOffsets[9] : -1 : 1
//var float2 PixelOffsets[10] :  : _PixelOffsets[10] : -1 : 1
//var float2 PixelOffsets[11] :  : _PixelOffsets[11] : -1 : 1
//var float2 PixelOffsets[12] :  : _PixelOffsets[12] : -1 : 1
//var float2 Tex : $vin.TEXCOORD0 : TEX0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1
//default PixelOffsets[0] = -0.006 -0.006
//default PixelOffsets[1] = -0.005 -0.005
//default PixelOffsets[2] = -0.004 -0.004
//default PixelOffsets[3] = -0.003 -0.003
//default PixelOffsets[4] = -0.002 -0.002
//default PixelOffsets[5] = -0.001 -0.001
//default PixelOffsets[6] = 0 0
//default PixelOffsets[7] = 0.001 0.001
//default PixelOffsets[8] = 0.002 0.002
//default PixelOffsets[9] = 0.003 0.003
//default PixelOffsets[10] = 0.004 0.004
//default PixelOffsets[11] = 0.005 0.005
//default PixelOffsets[12] = 0.006 0.006

#version 110

struct output {
    vec4 _color;
};

vec4 _TMP2;
vec4 _TMP1;
uniform sampler2D _s01;
vec2 _c0011;
vec3 _TMP12;
uniform float _BLOOM_LUMINANCE;
uniform float _BLOOM_MIDDLE_GRAY;
uniform float _BLOOM_WHITE_CUTOFF;
uniform vec2 _PixelOffsets[13];

 // main procedure, the original name was main_fragment
void main()
{

    vec3 _pixel;
    vec3 _Color;
    output _OUT;

    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[0]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _pixel*2.21600011E-03;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[1]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*8.76399968E-03;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[2]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*2.69949995E-02;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[3]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*6.47590011E-02;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[4]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*1.20985001E-01;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[5]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*1.76033005E-01;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[6]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*1.99470997E-01;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[7]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*1.76033005E-01;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[8]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*1.20985001E-01;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[9]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*6.47590011E-02;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[10]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*2.69949995E-02;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[11]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*8.76399968E-03;
    _c0011 = gl_TexCoord[0].xy + _PixelOffsets[12]*5.00000000E+00;
    _TMP1 = texture2D(_s01, _c0011);
    _pixel = (_TMP1 + 3.00000012E-01).xyz;
    _pixel = _pixel*(_BLOOM_MIDDLE_GRAY/(_BLOOM_LUMINANCE + 1.00000005E-03));
    _pixel = _pixel*(1.00000000E+00 + _pixel/(_BLOOM_WHITE_CUTOFF*_BLOOM_WHITE_CUTOFF));
    _pixel = _pixel - 5.00000000E+00;
    _TMP12 = max(_pixel, vec3( 0.00000000E+00, 0.00000000E+00, 0.00000000E+00));
    _pixel = _TMP12/(1.00000000E+01 + _TMP12);
    _Color = _Color + _pixel*2.21600011E-03;
    _TMP2 = texture2D(_s01, gl_TexCoord[0].xy);
    _OUT._color = vec4(_Color.x, _Color.y, _Color.z, 1.00000000E+00) + _TMP2;
    gl_FragColor = _OUT._color;
    return;
} // main end
