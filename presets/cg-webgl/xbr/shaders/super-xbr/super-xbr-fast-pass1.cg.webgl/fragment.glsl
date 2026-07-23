// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-xbr-fast-pass1.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.s0 : TEXUNIT0
//semantic main_fragment.IN
//semantic XBR_EDGE_STR
//semantic XBR_WEIGHT
//semantic XBR_EDGE_SHP
//semantic XBR_TEXTURE_SHP
//semantic XBR_ANTI_RINGING
//var sampler2D s0 : TEXUNIT0 : _s01 0 : 1 : 1
//var float2 IN.video_size :  :  : 2 : 0
//var float2 IN.texture_size :  : _IN1._texture_size : 2 : 1
//var float2 IN.output_size :  :  : 2 : 0
//var float IN.frame_count :  :  : 2 : 0
//var float IN.frame_direction :  :  : 2 : 0
//var float IN.frame_rotation :  :  : 2 : 0
//var float XBR_EDGE_STR :  : _XBR_EDGE_STR : -1 : 1
//var float XBR_WEIGHT :  : _XBR_WEIGHT : -1 : 1
//var float XBR_ANTI_RINGING :  : _XBR_ANTI_RINGING : -1 : 1
//var float4 VAR.color : $vin.COLOR :  : 0 : 0
//var float2 VAR.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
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
    vec4 _color2;
    vec2 _texCoord;
};

vec4 _ret_0;
vec3 _TMP42;
vec3 _TMP24;
float _TMP23;
vec3 _TMP41;
vec3 _TMP40;
vec3 _TMP21;
float _TMP20;
vec3 _TMP39;
vec3 _TMP38;
float _TMP43;
float _TMP18;
float _TMP17;
vec4 _TMP16;
vec4 _TMP15;
vec4 _TMP14;
vec4 _TMP13;
vec4 _TMP12;
vec4 _TMP11;
vec4 _TMP10;
vec4 _TMP9;
vec4 _TMP8;
vec4 _TMP7;
vec4 _TMP6;
vec4 _TMP5;
vec4 _TMP4;
vec4 _TMP3;
vec4 _TMP2;
vec4 _TMP1;
vec2 _TMP0;
uniform sampler2D _s01;
uniform input _IN1;
vec2 _x0056;
vec2 _c0060;
vec2 _c0062;
vec2 _c0064;
vec2 _c0066;
vec2 _c0068;
vec2 _c0070;
vec2 _c0072;
vec2 _c0074;
vec2 _c0076;
vec2 _c0078;
vec2 _c0080;
vec2 _c0082;
vec2 _c0084;
vec2 _c0086;
vec2 _c0088;
vec2 _c0090;
float _TMP91;
float _TMP95;
float _TMP99;
float _TMP103;
float _TMP107;
float _TMP111;
float _TMP115;
float _TMP119;
float _TMP123;
float _TMP131;
float _TMP139;
float _TMP147;
float _TMP157;
float _a0160;
float _TMP161;
float _a0164;
float _TMP165;
float _a0168;
float _TMP169;
float _a0172;
float _TMP189;
float _a0192;
float _TMP211;
float _a0214;
float _TMP215;
float _a0218;
float _TMP219;
float _a0222;
float _TMP223;
float _a0226;
float _TMP243;
float _a0246;
float _a0264;
float _x0266;
float _TMP267;
vec3 _r0274;
vec3 _r0276;
vec3 _TMP279;
vec3 _a0290;
vec3 _b0290;
vec3 _TMP291;
vec3 _a0302;
vec3 _b0302;
vec3 _TMP303;
uniform float _XBR_EDGE_STR;
uniform float _XBR_WEIGHT;
uniform float _XBR_ANTI_RINGING;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _dir;
    vec2 _g1;
    vec2 _g2;
    float _d_edge;
    float _limits;
    float _edge_strength;
    vec4 _w;
    vec3 _color1;
    vec3 _min_sample;
    vec3 _max_sample;

    _x0056 = (gl_TexCoord[0].xy*_IN1._texture_size)/2.00000000E+00;
    _TMP0 = fract(_x0056);
    _dir = _TMP0 - vec2( 5.00000000E-01, 5.00000000E-01);
    if (_dir.x*_dir.y > 0.00000000E+00) { // if begin
        _ret_0 = texture2D(_s01, gl_TexCoord[0].xy);
        gl_FragColor = _ret_0;
        return;
    } // end if
    _g1 = vec2(1.00000000E+00/_IN1._texture_size.x, 0.00000000E+00);
    _g2 = vec2(0.00000000E+00, 1.00000000E+00/_IN1._texture_size.y);
    _c0060 = gl_TexCoord[0].xy - 3.00000000E+00*_g1;
    _TMP1 = texture2D(_s01, _c0060);
    _c0062 = gl_TexCoord[0].xy - 3.00000000E+00*_g2;
    _TMP2 = texture2D(_s01, _c0062);
    _c0064 = gl_TexCoord[0].xy + 3.00000000E+00*_g2;
    _TMP3 = texture2D(_s01, _c0064);
    _c0066 = gl_TexCoord[0].xy + 3.00000000E+00*_g1;
    _TMP4 = texture2D(_s01, _c0066);
    _c0068 = (gl_TexCoord[0].xy - 2.00000000E+00*_g1) - _g2;
    _TMP5 = texture2D(_s01, _c0068);
    _c0070 = (gl_TexCoord[0].xy - _g1) - 2.00000000E+00*_g2;
    _TMP6 = texture2D(_s01, _c0070);
    _c0072 = (gl_TexCoord[0].xy - 2.00000000E+00*_g1) + _g2;
    _TMP7 = texture2D(_s01, _c0072);
    _c0074 = gl_TexCoord[0].xy - _g1;
    _TMP8 = texture2D(_s01, _c0074);
    _c0076 = gl_TexCoord[0].xy - _g2;
    _TMP9 = texture2D(_s01, _c0076);
    _c0078 = (gl_TexCoord[0].xy - _g1) + 2.00000000E+00*_g2;
    _TMP10 = texture2D(_s01, _c0078);
    _c0080 = gl_TexCoord[0].xy + _g2;
    _TMP11 = texture2D(_s01, _c0080);
    _c0082 = gl_TexCoord[0].xy + _g1;
    _TMP12 = texture2D(_s01, _c0082);
    _c0084 = (gl_TexCoord[0].xy + _g1) - 2.00000000E+00*_g2;
    _TMP13 = texture2D(_s01, _c0084);
    _c0086 = (gl_TexCoord[0].xy + 2.00000000E+00*_g1) - _g2;
    _TMP14 = texture2D(_s01, _c0086);
    _c0088 = gl_TexCoord[0].xy + _g1 + 2.00000000E+00*_g2;
    _TMP15 = texture2D(_s01, _c0088);
    _c0090 = gl_TexCoord[0].xy + 2.00000000E+00*_g1 + _g2;
    _TMP16 = texture2D(_s01, _c0090);
    _TMP91 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP95 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP99 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP103 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP107 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP111 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP115 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP119 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP123 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP131 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP139 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP147 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0160 = _TMP103 - _TMP95;
    _TMP157 = abs(_a0160);
    _a0164 = _TMP103 - _TMP111;
    _TMP161 = abs(_a0164);
    _a0168 = _TMP119 - _TMP139;
    _TMP165 = abs(_a0168);
    _a0172 = _TMP119 - _TMP147;
    _TMP169 = abs(_a0172);
    _a0192 = _TMP115 - _TMP107;
    _TMP189 = abs(_a0192);
    _TMP17 = _TMP157 + _TMP161 + _TMP165 + _TMP169 + 4.00000000E+00*_TMP189;
    _a0214 = _TMP107 - _TMP123;
    _TMP211 = abs(_a0214);
    _a0218 = _TMP107 - _TMP91;
    _TMP215 = abs(_a0218);
    _a0222 = _TMP115 - _TMP99;
    _TMP219 = abs(_a0222);
    _a0226 = _TMP115 - _TMP131;
    _TMP223 = abs(_a0226);
    _a0246 = _TMP103 - _TMP119;
    _TMP243 = abs(_a0246);
    _TMP18 = _TMP211 + _TMP215 + _TMP219 + _TMP223 + 4.00000000E+00*_TMP243;
    _d_edge = _TMP17 - _TMP18;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _a0264 = -_limits;
    _x0266 = (_d_edge - _a0264)/(_limits - _a0264);
    _TMP43 = min(1.00000000E+00, _x0266);
    _TMP267 = max(0.00000000E+00, _TMP43);
    _edge_strength = _TMP267*_TMP267*(3.00000000E+00 - 2.00000000E+00*_TMP267);
    _w = vec4(-((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01), (_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01 + 5.00000000E-01, (_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01 + 5.00000000E-01, -((_XBR_WEIGHT*1.75067997E+00)/1.00000000E+01));
    _r0274 = _w.x*_TMP3.xyz;
    _r0274 = _r0274 + _w.y*_TMP11.xyz;
    _r0274 = _r0274 + _w.z*_TMP9.xyz;
    _r0274 = _r0274 + _w.w*_TMP2.xyz;
    _r0276 = _w.x*_TMP1.xyz;
    _r0276 = _r0276 + _w.y*_TMP8.xyz;
    _r0276 = _r0276 + _w.z*_TMP12.xyz;
    _r0276 = _r0276 + _w.w*_TMP4.xyz;
    _color1 = _r0274 + _edge_strength*(_r0276 - _r0274);
    _TMP38 = min(_TMP11.xyz, _TMP12.xyz);
    _TMP39 = min(_TMP9.xyz, _TMP38);
    _TMP279 = min(_TMP8.xyz, _TMP39);
    _TMP20 = float((_d_edge >= 0.00000000E+00));
    _a0290 = (_TMP3.xyz - _TMP11.xyz)*(_TMP9.xyz - _TMP2.xyz);
    _b0290 = (_TMP1.xyz - _TMP8.xyz)*(_TMP12.xyz - _TMP4.xyz);
    _TMP21 = _a0290 + _TMP20*(_b0290 - _a0290);
    _min_sample = _TMP279 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP21;
    _TMP40 = max(_TMP11.xyz, _TMP12.xyz);
    _TMP41 = max(_TMP9.xyz, _TMP40);
    _TMP291 = max(_TMP8.xyz, _TMP41);
    _TMP23 = float((_d_edge >= 0.00000000E+00));
    _a0302 = (_TMP3.xyz - _TMP11.xyz)*(_TMP9.xyz - _TMP2.xyz);
    _b0302 = (_TMP1.xyz - _TMP8.xyz)*(_TMP12.xyz - _TMP4.xyz);
    _TMP24 = _a0302 + _TMP23*(_b0302 - _a0302);
    _max_sample = _TMP291 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP24;
    _TMP42 = min(_max_sample, _color1);
    _TMP303 = max(_min_sample, _TMP42);
    _ret_0 = vec4(_TMP303.x, _TMP303.y, _TMP303.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
