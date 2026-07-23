// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/misc -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: misc/colorimetry.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.IN
//semantic decal : TEXUNIT0
//semantic modelViewProj
//semantic color_mode
//semantic white_point_d93
//semantic clipping_method
//var sampler2D decal : TEXUNIT0 : _decal 0 : -1 : 1
//var float color_mode :  : _color_mode : -1 : 1
//var float white_point_d93 :  : _white_point_d93 : -1 : 1
//var float clipping_method :  : _clipping_method : -1 : 1
//var float2 VOUT.texCoord : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 VOUT.Color : $vin.COLOR :  : 0 : 0
//var float4 main_fragment : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
};

struct orig {
    vec2 _video_size1;
    vec2 _texture_size1;
    vec2 _output_size1;
    sampler2D _texture;
};

struct prev {
    vec2 _video_size2;
    vec2 _texture_size2;
    vec2 _output_size2;
    sampler2D _texture1;
};

struct in_vertex {
    bool _dummy;
};

struct out_vertex {
    vec2 _texCoord1;
    vec4 _Color;
};

vec4 _ret_0;
float _TMP0;
vec4 _c0012;
vec3 _rgb0012;
float _R0016;
float _G0016;
float _B0016;
float _Rx0016;
float _Ry0016;
float _Gx0016;
float _Gy0016;
float _Bx0016;
float _By0016;
float _Wx0016;
float _Wy0016;
float _Xr0016;
float _Xg0016;
float _Xb0016;
float _Xw0016;
float _Zr0016;
float _Zg0016;
float _Zb0016;
float _Zw0016;
float _sDet0016;
float _Sr0016;
float _Sg0016;
float _Sb0016;
float _convMatrix0016[9];
float _X0016;
float _Y0016;
float _Z0016;
vec3 _corrected_rgb0016;
float _TMP17;
float _TMP23;
float _TMP29;
float _ratio0036;
float _r0036;
float _g0036;
float _b0036;
float _max10036;
float _TMP37;
float _TMP43;
float _TMP49;
float _r0056;
float _g0056;
float _b0056;
bool _ovr0056;
float _ratio0056;
float _max10056;
float _TMP57;
float _TMP63;
float _TMP69;
uniform sampler2D _decal;
uniform float _color_mode;
uniform float _white_point_d93;
uniform float _clipping_method;

 // main procedure, the original name was main_fragment
void main()
{


    _c0012 = texture2D(_decal, gl_TexCoord[0].xy);
    _rgb0012 = vec3(_c0012.x, _c0012.y, _c0012.z);
    if (_white_point_d93 > 5.00000000E-01) { // if begin
        _Wx0016 = 3.10000002E-01;
        _Wy0016 = 3.16000015E-01;
    } else {
        _Wx0016 = 3.12700003E-01;
        _Wy0016 = 3.28999996E-01;
    } // end if
    if (_color_mode < 5.00000000E-01) { // if begin
        _Rx0016 = 6.70000017E-01;
        _Ry0016 = 3.30000013E-01;
        _Gx0016 = 2.09999993E-01;
        _Gy0016 = 7.09999979E-01;
        _Bx0016 = 1.40000001E-01;
        _By0016 = 7.99999982E-02;
    } else {
        if (_color_mode == 1.00000000E+00) { // if begin
            _Rx0016 = 6.29999995E-01;
            _Ry0016 = 3.40000004E-01;
            _Gx0016 = 3.10000002E-01;
            _Gy0016 = 5.95000029E-01;
            _Bx0016 = 1.55000001E-01;
            _By0016 = 7.00000003E-02;
        } else {
            _Rx0016 = 6.39999986E-01;
            _Ry0016 = 3.30000013E-01;
            _Gx0016 = 3.00000012E-01;
            _Gy0016 = 6.00000024E-01;
            _Bx0016 = 1.50000006E-01;
            _By0016 = 5.99999987E-02;
        } // end if
    } // end if
    _Xr0016 = _Rx0016/_Ry0016;
    _Xg0016 = _Gx0016/_Gy0016;
    _Xb0016 = _Bx0016/_By0016;
    _Xw0016 = _Wx0016/_Wy0016;
    _Zr0016 = ((1.00000000E+00 - _Rx0016) - _Ry0016)/_Ry0016;
    _Zg0016 = ((1.00000000E+00 - _Gx0016) - _Gy0016)/_Gy0016;
    _Zb0016 = ((1.00000000E+00 - _Bx0016) - _By0016)/_By0016;
    _Zw0016 = ((1.00000000E+00 - _Wx0016) - _Wy0016)/_Wy0016;
    _sDet0016 = (_Xr0016*(_Zb0016 - _Zg0016) - (_Zb0016*_Xg0016 - _Zg0016*_Xb0016)) + _Zr0016*(_Xg0016 - _Xb0016);
    _Sr0016 = ((_Zb0016 - _Zg0016)/_sDet0016)*_Xw0016 + -(_Zb0016*_Xg0016 - _Zg0016*_Xb0016)/_sDet0016 + ((_Xg0016 - _Xb0016)/_sDet0016)*_Zw0016;
    _Sg0016 = (-(_Zb0016 - _Zr0016)/_sDet0016)*_Xw0016 + (_Zb0016*_Xr0016 - _Zr0016*_Xb0016)/_sDet0016 + (-(_Xr0016 - _Xb0016)/_sDet0016)*_Zw0016;
    _Sb0016 = ((_Zg0016 - _Zr0016)/_sDet0016)*_Xw0016 + -(_Zg0016*_Xr0016 - _Zr0016*_Xg0016)/_sDet0016 + ((_Xr0016 - _Xg0016)/_sDet0016)*_Zw0016;
    _convMatrix0016[0] = _Sr0016*_Xr0016;
    _convMatrix0016[1] = _Sg0016*_Xg0016;
    _convMatrix0016[2] = _Sb0016*_Xb0016;
    _convMatrix0016[6] = _Sr0016*_Zr0016;
    _convMatrix0016[7] = _Sg0016*_Zg0016;
    _convMatrix0016[8] = _Sb0016*_Zb0016;
    _X0016 = _convMatrix0016[0]*_rgb0012.x + _convMatrix0016[1]*_rgb0012.y + _convMatrix0016[2]*_rgb0012.z;
    _Y0016 = _Sr0016*_rgb0012.x + _Sg0016*_rgb0012.y + _Sb0016*_rgb0012.z;
    _Z0016 = _convMatrix0016[6]*_rgb0012.x + _convMatrix0016[7]*_rgb0012.y + _convMatrix0016[8]*_rgb0012.z;
    _R0016 = 3.24040008E+00*_X0016 + -1.53709996E+00*_Y0016 + -4.98499990E-01*_Z0016;
    _G0016 = -9.69299972E-01*_X0016 + 1.87600005E+00*_Y0016 + 4.16000001E-02*_Z0016;
    _B0016 = 5.55999987E-02*_X0016 + -2.03999996E-01*_Y0016 + 1.05719995E+00*_Z0016;
    if (_clipping_method < 5.00000000E-01) { // if begin
        _TMP0 = min(1.00000000E+00, _R0016);
        _TMP17 = max(0.00000000E+00, _TMP0);
        _TMP0 = min(1.00000000E+00, _G0016);
        _TMP23 = max(0.00000000E+00, _TMP0);
        _TMP0 = min(1.00000000E+00, _B0016);
        _TMP29 = max(0.00000000E+00, _TMP0);
        _corrected_rgb0016 = vec3(_TMP17, _TMP23, _TMP29);
    } else {
        if (_clipping_method == 1.00000000E+00) { // if begin
            _ratio0036 = 1.00000000E+00;
            if (_R0016 > 1.00000000E+00 || _G0016 > 1.00000000E+00 || _B0016 > 1.00000000E+00) { // if begin
                _max10036 = _R0016;
                if (_G0016 > _R0016) { // if begin
                    _max10036 = _G0016;
                } // end if
                if (_B0016 > _max10036) { // if begin
                    _max10036 = _B0016;
                } // end if
                _ratio0036 = 1.00000000E+00/_max10036;
            } // end if
            _r0036 = _R0016*_ratio0036;
            _g0036 = _G0016*_ratio0036;
            _b0036 = _B0016*_ratio0036;
            _TMP0 = min(1.00000000E+00, _r0036);
            _TMP37 = max(0.00000000E+00, _TMP0);
            _TMP0 = min(1.00000000E+00, _g0036);
            _TMP43 = max(0.00000000E+00, _TMP0);
            _TMP0 = min(1.00000000E+00, _b0036);
            _TMP49 = max(0.00000000E+00, _TMP0);
            _corrected_rgb0016 = vec3(_TMP37, _TMP43, _TMP49);
        } else {
            if (_clipping_method == 2.00000000E+00) { // if begin
                _r0056 = _R0016;
                _g0056 = _G0016;
                _b0056 = _B0016;
                _ovr0056 = false;
                _ratio0056 = 1.00000000E+00;
                if (_R0016 > 1.00000000E+00 || _G0016 > 1.00000000E+00 || _B0016 > 1.00000000E+00) { // if begin
                    _ovr0056 = true;
                    _max10056 = _R0016;
                    if (_G0016 > _R0016) { // if begin
                        _max10056 = _G0016;
                    } // end if
                    if (_B0016 > _max10056) { // if begin
                        _max10056 = _B0016;
                    } // end if
                    _ratio0056 = 1.00000000E+00/_max10056;
                } // end if
                if (_ovr0056) { // if begin
                    _r0056 = _R0016 - 1.00000000E+00;
                    _g0056 = _G0016 - 1.00000000E+00;
                    _b0056 = _B0016 - 1.00000000E+00;
                    _r0056 = _r0056*_ratio0056;
                    _g0056 = _g0056*_ratio0056;
                    _b0056 = _b0056*_ratio0056;
                    _r0056 = _r0056 + 1.00000000E+00;
                    _g0056 = _g0056 + 1.00000000E+00;
                    _b0056 = _b0056 + 1.00000000E+00;
                } // end if
                _TMP0 = min(1.00000000E+00, _r0056);
                _TMP57 = max(0.00000000E+00, _TMP0);
                _TMP0 = min(1.00000000E+00, _g0056);
                _TMP63 = max(0.00000000E+00, _TMP0);
                _TMP0 = min(1.00000000E+00, _b0056);
                _TMP69 = max(0.00000000E+00, _TMP0);
                _corrected_rgb0016 = vec3(_TMP57, _TMP63, _TMP69);
            } // end if
        } // end if
    } // end if
    _ret_0 = vec4(_corrected_rgb0016.x, _corrected_rgb0016.y, _corrected_rgb0016.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
