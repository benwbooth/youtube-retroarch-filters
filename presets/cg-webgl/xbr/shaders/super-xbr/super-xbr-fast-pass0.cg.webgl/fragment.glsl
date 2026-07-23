// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-xbr-fast-pass0.cg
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
bvec2 _a0060;
vec2 _c0062;
vec2 _c0064;
vec2 _c0066;
vec2 _c0068;
vec2 _c0070;
vec2 _c0072;
vec2 _c0074;
vec2 _c0078;
vec2 _c0080;
vec2 _c0082;
vec2 _c0084;
vec2 _c0086;
vec2 _c0088;
vec2 _c0090;
vec2 _c0092;
float _TMP93;
float _TMP97;
float _TMP101;
float _TMP105;
float _TMP109;
float _TMP113;
float _TMP117;
float _TMP121;
float _TMP125;
float _TMP133;
float _TMP141;
float _TMP149;
float _TMP159;
float _a0162;
float _TMP163;
float _a0166;
float _TMP167;
float _a0170;
float _TMP171;
float _a0174;
float _TMP191;
float _a0194;
float _TMP195;
float _a0198;
float _TMP199;
float _a0202;
float _TMP213;
float _a0216;
float _TMP217;
float _a0220;
float _TMP221;
float _a0224;
float _TMP225;
float _a0228;
float _TMP245;
float _a0248;
float _TMP249;
float _a0252;
float _TMP253;
float _a0256;
float _a0266;
float _x0268;
float _TMP269;
vec3 _r0276;
vec3 _r0278;
vec3 _TMP281;
vec3 _a0292;
vec3 _b0292;
vec3 _TMP293;
vec3 _a0304;
vec3 _b0304;
vec3 _TMP305;
uniform float _XBR_EDGE_STR;
uniform float _XBR_WEIGHT;
uniform float _XBR_ANTI_RINGING;

 // main procedure, the original name was main_fragment
void main()
{

    vec2 _g1;
    vec2 _g2;
    float _d_edge;
    float _limits;
    float _edge_strength;
    vec4 _w;
    vec3 _color1;
    vec3 _min_sample;
    vec3 _max_sample;

    _x0056 = gl_TexCoord[0].xy*_IN1._texture_size;
    _TMP0 = fract(_x0056);
    _a0060 = bvec2(_TMP0.x < 5.00000000E-01, _TMP0.y < 5.00000000E-01);
    if (_a0060.x || _a0060.y) { // if begin
        _ret_0 = texture2D(_s01, gl_TexCoord[0].xy);
        gl_FragColor = _ret_0;
        return;
    } // end if
    _g1 = vec2(1.00000000E+00/_IN1._texture_size.x, 0.00000000E+00);
    _g2 = vec2(0.00000000E+00, 1.00000000E+00/_IN1._texture_size.y);
    _c0062 = (gl_TexCoord[0].xy - _g1) - _g2;
    _TMP1 = texture2D(_s01, _c0062);
    _c0064 = (gl_TexCoord[0].xy + 2.00000000E+00*_g1) - _g2;
    _TMP2 = texture2D(_s01, _c0064);
    _c0066 = (gl_TexCoord[0].xy - _g1) + 2.00000000E+00*_g2;
    _TMP3 = texture2D(_s01, _c0066);
    _c0068 = gl_TexCoord[0].xy + 2.00000000E+00*_g1 + 2.00000000E+00*_g2;
    _TMP4 = texture2D(_s01, _c0068);
    _c0070 = gl_TexCoord[0].xy - _g2;
    _TMP5 = texture2D(_s01, _c0070);
    _c0072 = (gl_TexCoord[0].xy + _g1) - _g2;
    _TMP6 = texture2D(_s01, _c0072);
    _c0074 = gl_TexCoord[0].xy - _g1;
    _TMP7 = texture2D(_s01, _c0074);
    _TMP8 = texture2D(_s01, gl_TexCoord[0].xy);
    _c0078 = gl_TexCoord[0].xy + _g1;
    _TMP9 = texture2D(_s01, _c0078);
    _c0080 = (gl_TexCoord[0].xy - _g1) + _g2;
    _TMP10 = texture2D(_s01, _c0080);
    _c0082 = gl_TexCoord[0].xy + _g2;
    _TMP11 = texture2D(_s01, _c0082);
    _c0084 = gl_TexCoord[0].xy + _g1 + _g2;
    _TMP12 = texture2D(_s01, _c0084);
    _c0086 = gl_TexCoord[0].xy + 2.00000000E+00*_g1;
    _TMP13 = texture2D(_s01, _c0086);
    _c0088 = gl_TexCoord[0].xy + _g2 + 2.00000000E+00*_g1;
    _TMP14 = texture2D(_s01, _c0088);
    _c0090 = gl_TexCoord[0].xy + 2.00000000E+00*_g2;
    _TMP15 = texture2D(_s01, _c0090);
    _c0092 = gl_TexCoord[0].xy + 2.00000000E+00*_g2 + _g1;
    _TMP16 = texture2D(_s01, _c0092);
    _TMP93 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP97 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP101 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP105 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP109 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP113 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP117 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP121 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP125 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP133 = dot(_TMP16.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP141 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP149 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0162 = _TMP105 - _TMP97;
    _TMP159 = abs(_a0162);
    _a0166 = _TMP105 - _TMP113;
    _TMP163 = abs(_a0166);
    _a0170 = _TMP121 - _TMP141;
    _TMP167 = abs(_a0170);
    _a0174 = _TMP121 - _TMP149;
    _TMP171 = abs(_a0174);
    _a0194 = _TMP117 - _TMP109;
    _TMP191 = abs(_a0194);
    _a0198 = _TMP113 - _TMP97;
    _TMP195 = abs(_a0198);
    _a0202 = _TMP141 - _TMP149;
    _TMP199 = abs(_a0202);
    _TMP17 = _TMP159 + _TMP163 + _TMP167 + _TMP171 + 2.00000000E+00*_TMP191 + -(_TMP195 + _TMP199);
    _a0216 = _TMP109 - _TMP125;
    _TMP213 = abs(_a0216);
    _a0220 = _TMP109 - _TMP93;
    _TMP217 = abs(_a0220);
    _a0224 = _TMP117 - _TMP101;
    _TMP221 = abs(_a0224);
    _a0228 = _TMP117 - _TMP133;
    _TMP225 = abs(_a0228);
    _a0248 = _TMP105 - _TMP121;
    _TMP245 = abs(_a0248);
    _a0252 = _TMP93 - _TMP125;
    _TMP249 = abs(_a0252);
    _a0256 = _TMP101 - _TMP133;
    _TMP253 = abs(_a0256);
    _TMP18 = _TMP213 + _TMP217 + _TMP221 + _TMP225 + 2.00000000E+00*_TMP245 + -(_TMP249 + _TMP253);
    _d_edge = _TMP17 - _TMP18;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _a0266 = -_limits;
    _x0268 = (_d_edge - _a0266)/(_limits - _a0266);
    _TMP43 = min(1.00000000E+00, _x0268);
    _TMP269 = max(0.00000000E+00, _TMP43);
    _edge_strength = _TMP269*_TMP269*(3.00000000E+00 - 2.00000000E+00*_TMP269);
    _w = vec4(-((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01), (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, -((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01));
    _r0276 = _w.x*_TMP3.xyz;
    _r0276 = _r0276 + _w.y*_TMP11.xyz;
    _r0276 = _r0276 + _w.z*_TMP9.xyz;
    _r0276 = _r0276 + _w.w*_TMP2.xyz;
    _r0278 = _w.x*_TMP1.xyz;
    _r0278 = _r0278 + _w.y*_TMP8.xyz;
    _r0278 = _r0278 + _w.z*_TMP12.xyz;
    _r0278 = _r0278 + _w.w*_TMP4.xyz;
    _color1 = _r0276 + _edge_strength*(_r0278 - _r0276);
    _TMP38 = min(_TMP11.xyz, _TMP12.xyz);
    _TMP39 = min(_TMP9.xyz, _TMP38);
    _TMP281 = min(_TMP8.xyz, _TMP39);
    _TMP20 = float((_d_edge >= 0.00000000E+00));
    _a0292 = (_TMP3.xyz - _TMP11.xyz)*(_TMP9.xyz - _TMP2.xyz);
    _b0292 = (_TMP1.xyz - _TMP8.xyz)*(_TMP12.xyz - _TMP4.xyz);
    _TMP21 = _a0292 + _TMP20*(_b0292 - _a0292);
    _min_sample = _TMP281 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP21;
    _TMP40 = max(_TMP11.xyz, _TMP12.xyz);
    _TMP41 = max(_TMP9.xyz, _TMP40);
    _TMP293 = max(_TMP8.xyz, _TMP41);
    _TMP23 = float((_d_edge >= 0.00000000E+00));
    _a0304 = (_TMP3.xyz - _TMP11.xyz)*(_TMP9.xyz - _TMP2.xyz);
    _b0304 = (_TMP1.xyz - _TMP8.xyz)*(_TMP12.xyz - _TMP4.xyz);
    _TMP24 = _a0304 + _TMP23*(_b0304 - _a0304);
    _max_sample = _TMP293 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP24;
    _TMP42 = min(_max_sample, _color1);
    _TMP305 = max(_min_sample, _TMP42);
    _ret_0 = vec4(_TMP305.x, _TMP305.y, _TMP305.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
