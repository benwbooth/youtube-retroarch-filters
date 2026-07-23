// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/xbr/shaders/super-xbr -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: xbr/shaders/super-xbr/super-xbr-fast-pass2.cg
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
vec3 _TMP41;
vec3 _TMP23;
float _TMP22;
vec3 _TMP40;
vec3 _TMP39;
vec3 _TMP20;
float _TMP19;
vec3 _TMP38;
vec3 _TMP37;
float _TMP42;
float _TMP17;
float _TMP16;
vec4 _TMP15;
out_vertex _TMP43;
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
vec4 _TMP0;
uniform sampler2D _s01;
uniform input _IN1;
vec2 _c0055;
vec2 _c0057;
vec2 _c0059;
vec2 _c0061;
vec2 _c0063;
vec2 _c0065;
vec2 _c0067;
vec2 _c0071;
vec2 _c0073;
vec2 _c0075;
vec2 _c0077;
vec2 _c0079;
vec2 _c0081;
vec2 _c0083;
vec2 _c0085;
float _TMP86;
float _TMP90;
float _TMP94;
float _TMP98;
float _TMP102;
float _TMP106;
float _TMP110;
float _TMP114;
float _TMP118;
float _TMP126;
float _TMP134;
float _TMP142;
float _TMP152;
float _a0155;
float _TMP156;
float _a0159;
float _TMP160;
float _a0163;
float _TMP164;
float _a0167;
float _TMP188;
float _a0191;
float _TMP192;
float _a0195;
float _TMP206;
float _a0209;
float _TMP210;
float _a0213;
float _TMP214;
float _a0217;
float _TMP218;
float _a0221;
float _TMP242;
float _a0245;
float _TMP246;
float _a0249;
float _a0259;
float _x0261;
float _TMP262;
vec3 _r0269;
vec3 _r0271;
vec3 _TMP274;
vec3 _a0285;
vec3 _b0285;
vec3 _TMP286;
vec3 _a0297;
vec3 _b0297;
vec3 _TMP298;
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

    _g1 = vec2(1.00000000E+00/_IN1._texture_size.x, 0.00000000E+00);
    _g2 = vec2(0.00000000E+00, 1.00000000E+00/_IN1._texture_size.y);
    _TMP43._texCoord = gl_TexCoord[0].xy - 1.00000000E+00/_IN1._texture_size;
    _c0055 = (_TMP43._texCoord - _g1) - _g2;
    _TMP0 = texture2D(_s01, _c0055);
    _c0057 = (_TMP43._texCoord + 2.00000000E+00*_g1) - _g2;
    _TMP1 = texture2D(_s01, _c0057);
    _c0059 = (_TMP43._texCoord - _g1) + 2.00000000E+00*_g2;
    _TMP2 = texture2D(_s01, _c0059);
    _c0061 = _TMP43._texCoord + 2.00000000E+00*_g1 + 2.00000000E+00*_g2;
    _TMP3 = texture2D(_s01, _c0061);
    _c0063 = _TMP43._texCoord - _g2;
    _TMP4 = texture2D(_s01, _c0063);
    _c0065 = (_TMP43._texCoord + _g1) - _g2;
    _TMP5 = texture2D(_s01, _c0065);
    _c0067 = _TMP43._texCoord - _g1;
    _TMP6 = texture2D(_s01, _c0067);
    _TMP7 = texture2D(_s01, _TMP43._texCoord);
    _c0071 = _TMP43._texCoord + _g1;
    _TMP8 = texture2D(_s01, _c0071);
    _c0073 = (_TMP43._texCoord - _g1) + _g2;
    _TMP9 = texture2D(_s01, _c0073);
    _c0075 = _TMP43._texCoord + _g2;
    _TMP10 = texture2D(_s01, _c0075);
    _c0077 = _TMP43._texCoord + _g1 + _g2;
    _TMP11 = texture2D(_s01, _c0077);
    _c0079 = _TMP43._texCoord + 2.00000000E+00*_g1;
    _TMP12 = texture2D(_s01, _c0079);
    _c0081 = _TMP43._texCoord + _g2 + 2.00000000E+00*_g1;
    _TMP13 = texture2D(_s01, _c0081);
    _c0083 = _TMP43._texCoord + 2.00000000E+00*_g2;
    _TMP14 = texture2D(_s01, _c0083);
    _c0085 = _TMP43._texCoord + 2.00000000E+00*_g2 + _g1;
    _TMP15 = texture2D(_s01, _c0085);
    _TMP86 = dot(_TMP4.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP90 = dot(_TMP5.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP94 = dot(_TMP6.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP98 = dot(_TMP7.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP102 = dot(_TMP8.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP106 = dot(_TMP9.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP110 = dot(_TMP10.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP114 = dot(_TMP11.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP118 = dot(_TMP13.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP126 = dot(_TMP15.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP134 = dot(_TMP14.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _TMP142 = dot(_TMP12.xyz, vec3( 2.12599993E-01, 7.15200007E-01, 7.22000003E-02));
    _a0155 = _TMP98 - _TMP90;
    _TMP152 = abs(_a0155);
    _a0159 = _TMP98 - _TMP106;
    _TMP156 = abs(_a0159);
    _a0163 = _TMP114 - _TMP134;
    _TMP160 = abs(_a0163);
    _a0167 = _TMP114 - _TMP142;
    _TMP164 = abs(_a0167);
    _a0191 = _TMP106 - _TMP90;
    _TMP188 = abs(_a0191);
    _a0195 = _TMP134 - _TMP142;
    _TMP192 = abs(_a0195);
    _TMP16 = _TMP152 + _TMP156 + _TMP160 + _TMP164 + -(_TMP188 + _TMP192);
    _a0209 = _TMP102 - _TMP118;
    _TMP206 = abs(_a0209);
    _a0213 = _TMP102 - _TMP86;
    _TMP210 = abs(_a0213);
    _a0217 = _TMP110 - _TMP94;
    _TMP214 = abs(_a0217);
    _a0221 = _TMP110 - _TMP126;
    _TMP218 = abs(_a0221);
    _a0245 = _TMP86 - _TMP118;
    _TMP242 = abs(_a0245);
    _a0249 = _TMP94 - _TMP126;
    _TMP246 = abs(_a0249);
    _TMP17 = _TMP206 + _TMP210 + _TMP214 + _TMP218 + -(_TMP242 + _TMP246);
    _d_edge = _TMP16 - _TMP17;
    _limits = _XBR_EDGE_STR + 9.99999997E-07;
    _a0259 = -_limits;
    _x0261 = (_d_edge - _a0259)/(_limits - _a0259);
    _TMP42 = min(1.00000000E+00, _x0261);
    _TMP262 = max(0.00000000E+00, _TMP42);
    _edge_strength = _TMP262*_TMP262*(3.00000000E+00 - 2.00000000E+00*_TMP262);
    _w = vec4(-((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01), (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, (_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01 + 5.00000000E-01, -((_XBR_WEIGHT*1.29632998E+00)/1.00000000E+01));
    _r0269 = _w.x*_TMP2.xyz;
    _r0269 = _r0269 + _w.y*_TMP10.xyz;
    _r0269 = _r0269 + _w.z*_TMP8.xyz;
    _r0269 = _r0269 + _w.w*_TMP1.xyz;
    _r0271 = _w.x*_TMP0.xyz;
    _r0271 = _r0271 + _w.y*_TMP7.xyz;
    _r0271 = _r0271 + _w.z*_TMP11.xyz;
    _r0271 = _r0271 + _w.w*_TMP3.xyz;
    _color1 = _r0269 + _edge_strength*(_r0271 - _r0269);
    _TMP37 = min(_TMP10.xyz, _TMP11.xyz);
    _TMP38 = min(_TMP8.xyz, _TMP37);
    _TMP274 = min(_TMP7.xyz, _TMP38);
    _TMP19 = float((_d_edge >= 0.00000000E+00));
    _a0285 = (_TMP2.xyz - _TMP10.xyz)*(_TMP8.xyz - _TMP1.xyz);
    _b0285 = (_TMP0.xyz - _TMP7.xyz)*(_TMP11.xyz - _TMP3.xyz);
    _TMP20 = _a0285 + _TMP19*(_b0285 - _a0285);
    _min_sample = _TMP274 + (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP20;
    _TMP39 = max(_TMP10.xyz, _TMP11.xyz);
    _TMP40 = max(_TMP8.xyz, _TMP39);
    _TMP286 = max(_TMP7.xyz, _TMP40);
    _TMP22 = float((_d_edge >= 0.00000000E+00));
    _a0297 = (_TMP2.xyz - _TMP10.xyz)*(_TMP8.xyz - _TMP1.xyz);
    _b0297 = (_TMP0.xyz - _TMP7.xyz)*(_TMP11.xyz - _TMP3.xyz);
    _TMP23 = _a0297 + _TMP22*(_b0297 - _a0297);
    _max_sample = _TMP286 - (1.00000000E+00 - _XBR_ANTI_RINGING)*_TMP23;
    _TMP41 = min(_max_sample, _color1);
    _TMP298 = max(_min_sample, _TMP41);
    _ret_0 = vec4(_TMP298.x, _TMP298.y, _TMP298.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
