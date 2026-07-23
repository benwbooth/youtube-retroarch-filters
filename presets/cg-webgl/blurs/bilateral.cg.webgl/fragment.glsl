// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/blurs -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: blurs/bilateral.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic RAD
//semantic CLR
//semantic CWGHT
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float RAD :  : _RAD : -1 : 1
//var float CLR :  : _CLR : -1 : 1
//var float CWGHT :  : _CWGHT : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float2 VOUT.t1 : $vin.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size3;
    vec2 _texture_size3;
    vec2 _output_size3;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec2 _t11;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP41;
float _TMP40;
float _TMP50;
float _TMP49;
float _TMP48;
float _TMP47;
vec4 _TMP37;
vec4 _TMP36;
vec4 _TMP35;
vec4 _TMP34;
vec4 _TMP33;
vec4 _TMP32;
vec4 _TMP31;
vec4 _TMP30;
float _TMP29;
float _TMP28;
vec4 _TMP25;
vec4 _TMP24;
vec4 _TMP23;
vec4 _TMP22;
vec4 _TMP21;
vec4 _TMP20;
vec4 _TMP19;
vec4 _TMP18;
vec4 _TMP17;
float _TMP3;
float _TMP2;
float _TMP16;
out_vertex _VOUT1;
float _x0067;
float _b0069;
float _TMP70;
float _x0071;
float _TMP74;
float _x0075;
float _TMP78;
float _x0079;
float _TMP82;
float _x0083;
float _TMP86;
float _x0087;
float _TMP90;
float _x0091;
float _TMP94;
float _x0095;
float _TMP98;
float _x0099;
float _TMP102;
float _x0103;
float _TMP106;
float _x0107;
float _TMP110;
float _x0111;
float _TMP114;
float _x0115;
vec3 _result0119;
float _norm0119;
int _x10119;
vec4 _wghtA0119;
vec4 _wghtB0119;
int _y10119;
vec3 _TMP580119;
vec2 _c0123;
vec2 _c0125;
vec2 _c0127;
vec2 _c0129;
vec2 _c0131;
vec2 _c0133;
vec2 _c0135;
vec2 _c0137;
float _TMP140;
vec3 _v0141;
float _TMP144;
vec3 _v0145;
float _TMP148;
vec3 _v0149;
float _TMP152;
vec3 _v0153;
vec4 _TMP156;
vec4 _x0157;
float _TMP170;
vec3 _v0171;
float _TMP174;
vec3 _v0175;
float _TMP178;
vec3 _v0179;
float _TMP182;
vec3 _v0183;
vec4 _TMP186;
vec4 _x0187;
vec3 _r0199;
vec3 _r0201;
vec2 _c0207;
vec2 _c0209;
vec2 _c0211;
vec2 _c0213;
vec2 _c0215;
vec2 _c0217;
vec2 _c0219;
vec2 _c0221;
float _TMP224;
vec3 _v0225;
float _TMP228;
vec3 _v0229;
float _TMP232;
vec3 _v0233;
float _TMP236;
vec3 _v0237;
vec4 _TMP240;
vec4 _x0241;
float _TMP254;
vec3 _v0255;
float _TMP258;
vec3 _v0259;
float _TMP262;
vec3 _v0263;
float _TMP266;
vec3 _v0267;
vec4 _TMP270;
vec4 _x0271;
vec3 _r0283;
vec3 _r0285;
uniform sampler2D _decal;
uniform float _RAD;
uniform float _CLR;
uniform float _CWGHT;
int _steps;
float _clr;
float _sigma;
float _cwght;

 // main procedure, the original name was main_fragment
void main()
{

    float _TMP63[13];

    _x0067 = -_RAD;
    _TMP16 = floor(_x0067);
    _TMP2 = -_TMP16;
    _steps = int(_TMP2);
    _clr = -_CLR*_CLR;
    _sigma = (_RAD*_RAD)/2.00000000E+00;
    _b0069 = (2.87029743E+00*_sigma + 4.31652427E-01*_RAD) - 2.52197474E-01;
    _TMP3 = max(1.00000000E+00, _b0069);
    _cwght = 1.00000000E+00 + _CWGHT*_TMP3;
    _x0071 = -1.00000000E+00/_sigma;
    _TMP70 = pow(2.71828198E+00, _x0071);
    _x0075 = -4.00000000E+00/_sigma;
    _TMP74 = pow(2.71828198E+00, _x0075);
    _x0079 = -9.00000000E+00/_sigma;
    _TMP78 = pow(2.71828198E+00, _x0079);
    _x0083 = -1.60000000E+01/_sigma;
    _TMP82 = pow(2.71828198E+00, _x0083);
    _x0087 = -2.50000000E+01/_sigma;
    _TMP86 = pow(2.71828198E+00, _x0087);
    _x0091 = -3.60000000E+01/_sigma;
    _TMP90 = pow(2.71828198E+00, _x0091);
    _x0095 = -4.90000000E+01/_sigma;
    _TMP94 = pow(2.71828198E+00, _x0095);
    _x0099 = -6.40000000E+01/_sigma;
    _TMP98 = pow(2.71828198E+00, _x0099);
    _x0103 = -8.10000000E+01/_sigma;
    _TMP102 = pow(2.71828198E+00, _x0103);
    _x0107 = -1.00000000E+02/_sigma;
    _TMP106 = pow(2.71828198E+00, _x0107);
    _x0111 = -1.21000000E+02/_sigma;
    _TMP110 = pow(2.71828198E+00, _x0111);
    _x0115 = -1.44000000E+02/_sigma;
    _TMP114 = pow(2.71828198E+00, _x0115);
    _TMP63[0] = 1.00000000E+00;
    _TMP63[1] = _TMP70;
    _TMP63[2] = _TMP74;
    _TMP63[3] = _TMP78;
    _TMP63[4] = _TMP82;
    _TMP63[5] = _TMP86;
    _TMP63[6] = _TMP90;
    _TMP63[7] = _TMP94;
    _TMP63[8] = _TMP98;
    _TMP63[9] = _TMP102;
    _TMP63[10] = _TMP106;
    _TMP63[11] = _TMP110;
    _TMP63[12] = _TMP114;
    _TMP17 = texture2D(_decal, gl_TexCoord[0].xy);
    _result0119 = _cwght*_TMP17.xyz;
    _norm0119 = _cwght;
    _x10119 = 1;
    for (; _x10119 <= _steps; _x10119 = _x10119 + 1) { // for begin
        _c0123 = gl_TexCoord[0].xy + vec2(float(_x10119), 0.00000000E+00)*gl_TexCoord[0].xy;
        _TMP18 = texture2D(_decal, _c0123);
        _c0125 = gl_TexCoord[0].xy + vec2(float(-_x10119), 0.00000000E+00)*gl_TexCoord[0].xy;
        _TMP19 = texture2D(_decal, _c0125);
        _c0127 = gl_TexCoord[0].xy + vec2(0.00000000E+00, float(_x10119))*gl_TexCoord[0].xy;
        _TMP20 = texture2D(_decal, _c0127);
        _c0129 = gl_TexCoord[0].xy + vec2(0.00000000E+00, float(-_x10119))*gl_TexCoord[0].xy;
        _TMP21 = texture2D(_decal, _c0129);
        _c0131 = gl_TexCoord[0].xy + vec2(float(_x10119), float(_x10119))*gl_TexCoord[0].xy;
        _TMP22 = texture2D(_decal, _c0131);
        _c0133 = gl_TexCoord[0].xy + vec2(float(_x10119), float(-_x10119))*gl_TexCoord[0].xy;
        _TMP23 = texture2D(_decal, _c0133);
        _c0135 = gl_TexCoord[0].xy + vec2(float(-_x10119), float(_x10119))*gl_TexCoord[0].xy;
        _TMP24 = texture2D(_decal, _c0135);
        _c0137 = gl_TexCoord[0].xy + vec2(float(-_x10119), float(-_x10119))*gl_TexCoord[0].xy;
        _TMP25 = texture2D(_decal, _c0137);
        _v0141 = _TMP17.xyz - _TMP18.xyz;
        _TMP140 = dot(_v0141, _v0141);
        _v0145 = _TMP17.xyz - _TMP19.xyz;
        _TMP144 = dot(_v0145, _v0145);
        _v0149 = _TMP17.xyz - _TMP20.xyz;
        _TMP148 = dot(_v0149, _v0149);
        _v0153 = _TMP17.xyz - _TMP21.xyz;
        _TMP152 = dot(_v0153, _v0153);
        _x0157 = vec4(_TMP140, _TMP144, _TMP148, _TMP152)/_clr;
        _TMP47 = pow(2.71828198E+00, _x0157.x);
        _TMP48 = pow(2.71828198E+00, _x0157.y);
        _TMP49 = pow(2.71828198E+00, _x0157.z);
        _TMP50 = pow(2.71828198E+00, _x0157.w);
        _TMP156 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
        _wghtA0119 = _TMP63[_x10119]*_TMP156;
        _v0171 = _TMP17.xyz - _TMP22.xyz;
        _TMP170 = dot(_v0171, _v0171);
        _v0175 = _TMP17.xyz - _TMP23.xyz;
        _TMP174 = dot(_v0175, _v0175);
        _v0179 = _TMP17.xyz - _TMP24.xyz;
        _TMP178 = dot(_v0179, _v0179);
        _v0183 = _TMP17.xyz - _TMP25.xyz;
        _TMP182 = dot(_v0183, _v0183);
        _x0187 = vec4(_TMP170, _TMP174, _TMP178, _TMP182)/_clr;
        _TMP47 = pow(2.71828198E+00, _x0187.x);
        _TMP48 = pow(2.71828198E+00, _x0187.y);
        _TMP49 = pow(2.71828198E+00, _x0187.z);
        _TMP50 = pow(2.71828198E+00, _x0187.w);
        _TMP186 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
        _wghtB0119 = (_TMP63[_x10119]*_TMP63[_x10119])*_TMP186;
        _r0199 = _wghtA0119.x*_TMP18.xyz;
        _r0199 = _r0199 + _wghtA0119.y*_TMP19.xyz;
        _r0199 = _r0199 + _wghtA0119.z*_TMP20.xyz;
        _r0199 = _r0199 + _wghtA0119.w*_TMP21.xyz;
        _r0201 = _wghtB0119.x*_TMP22.xyz;
        _r0201 = _r0201 + _wghtB0119.y*_TMP23.xyz;
        _r0201 = _r0201 + _wghtB0119.z*_TMP24.xyz;
        _r0201 = _r0201 + _wghtB0119.w*_TMP25.xyz;
        _result0119 = _result0119 + _r0199 + _r0201;
        _TMP28 = dot(_wghtA0119, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
        _TMP29 = dot(_wghtB0119, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
        _norm0119 = _norm0119 + _TMP28 + _TMP29;
        _y10119 = 1;
        for (; _y10119 < _x10119; _y10119 = _y10119 + 1) { // for begin
            _c0207 = gl_TexCoord[0].xy + vec2(float(_x10119), float(_y10119))*gl_TexCoord[0].xy;
            _TMP30 = texture2D(_decal, _c0207);
            _c0209 = gl_TexCoord[0].xy + vec2(float(_x10119), float(-_y10119))*gl_TexCoord[0].xy;
            _TMP31 = texture2D(_decal, _c0209);
            _c0211 = gl_TexCoord[0].xy + vec2(float(-_x10119), float(_y10119))*gl_TexCoord[0].xy;
            _TMP32 = texture2D(_decal, _c0211);
            _c0213 = gl_TexCoord[0].xy + vec2(float(-_x10119), float(-_y10119))*gl_TexCoord[0].xy;
            _TMP33 = texture2D(_decal, _c0213);
            _c0215 = gl_TexCoord[0].xy + vec2(float(_y10119), float(_x10119))*gl_TexCoord[0].xy;
            _TMP34 = texture2D(_decal, _c0215);
            _c0217 = gl_TexCoord[0].xy + vec2(float(_y10119), float(-_x10119))*gl_TexCoord[0].xy;
            _TMP35 = texture2D(_decal, _c0217);
            _c0219 = gl_TexCoord[0].xy + vec2(float(-_y10119), float(_x10119))*gl_TexCoord[0].xy;
            _TMP36 = texture2D(_decal, _c0219);
            _c0221 = gl_TexCoord[0].xy + vec2(float(-_y10119), float(-_x10119))*gl_TexCoord[0].xy;
            _TMP37 = texture2D(_decal, _c0221);
            _v0225 = _TMP17.xyz - _TMP30.xyz;
            _TMP224 = dot(_v0225, _v0225);
            _v0229 = _TMP17.xyz - _TMP31.xyz;
            _TMP228 = dot(_v0229, _v0229);
            _v0233 = _TMP17.xyz - _TMP32.xyz;
            _TMP232 = dot(_v0233, _v0233);
            _v0237 = _TMP17.xyz - _TMP33.xyz;
            _TMP236 = dot(_v0237, _v0237);
            _x0241 = vec4(_TMP224, _TMP228, _TMP232, _TMP236)/_clr;
            _TMP47 = pow(2.71828198E+00, _x0241.x);
            _TMP48 = pow(2.71828198E+00, _x0241.y);
            _TMP49 = pow(2.71828198E+00, _x0241.z);
            _TMP50 = pow(2.71828198E+00, _x0241.w);
            _TMP240 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
            _wghtA0119 = (_TMP63[_x10119]*_TMP63[_y10119])*_TMP240;
            _v0255 = _TMP17.xyz - _TMP34.xyz;
            _TMP254 = dot(_v0255, _v0255);
            _v0259 = _TMP17.xyz - _TMP35.xyz;
            _TMP258 = dot(_v0259, _v0259);
            _v0263 = _TMP17.xyz - _TMP36.xyz;
            _TMP262 = dot(_v0263, _v0263);
            _v0267 = _TMP17.xyz - _TMP37.xyz;
            _TMP266 = dot(_v0267, _v0267);
            _x0271 = vec4(_TMP254, _TMP258, _TMP262, _TMP266)/_clr;
            _TMP47 = pow(2.71828198E+00, _x0271.x);
            _TMP48 = pow(2.71828198E+00, _x0271.y);
            _TMP49 = pow(2.71828198E+00, _x0271.z);
            _TMP50 = pow(2.71828198E+00, _x0271.w);
            _TMP270 = vec4(_TMP47, _TMP48, _TMP49, _TMP50);
            _wghtB0119 = (_TMP63[_y10119]*_TMP63[_x10119])*_TMP270;
            _r0283 = _wghtA0119.x*_TMP30.xyz;
            _r0283 = _r0283 + _wghtA0119.y*_TMP31.xyz;
            _r0283 = _r0283 + _wghtA0119.z*_TMP32.xyz;
            _r0283 = _r0283 + _wghtA0119.w*_TMP33.xyz;
            _r0285 = _wghtB0119.x*_TMP34.xyz;
            _r0285 = _r0285 + _wghtB0119.y*_TMP35.xyz;
            _r0285 = _r0285 + _wghtB0119.z*_TMP36.xyz;
            _r0285 = _r0285 + _wghtB0119.w*_TMP37.xyz;
            _result0119 = _result0119 + _r0283 + _r0285;
            _TMP40 = dot(_wghtA0119, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
            _TMP41 = dot(_wghtB0119, vec4( 1.00000000E+00, 1.00000000E+00, 1.00000000E+00, 1.00000000E+00));
            _norm0119 = _norm0119 + _TMP40 + _TMP41;
        } // end for
    } // end for
    _TMP580119 = _result0119/_norm0119;
    _ret_0 = vec4(_TMP580119.x, _TMP580119.y, _TMP580119.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
