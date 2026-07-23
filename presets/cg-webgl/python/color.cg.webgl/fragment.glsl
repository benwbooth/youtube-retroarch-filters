// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/python -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: python/color.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.saturation
//semantic main_fragment.brightness
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float saturation :  : _saturation1 : 2 : 1
//var float brightness :  : _brightness1 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : TEX0 : 0 : 1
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

vec4 _ret_0;
vec4 _TMP0;
uniform sampler2D _decal1;
uniform float _saturation1;
uniform float _brightness1;
vec3 _TMP10;

 // main procedure, the original name was main_fragment
void main()
{

    float _gray;
    vec3 _TMP5;

    _TMP0 = texture2D(_decal1, gl_TexCoord[0].xy);
    _gray = dot(vec3( 2.89999992E-01, 6.00000024E-01, 1.09999999E-01), _TMP0.xyz);
    _TMP10 = vec3(_gray, _gray, _gray) + _saturation1*(_TMP0.xyz - vec3(_gray, _gray, _gray));
    _TMP5 = _TMP10*_brightness1;
    _ret_0 = vec4(_TMP5.x, _TMP5.y, _TMP5.z, 1.00000000E+00);
    gl_FragColor = _ret_0;
    return;
} // main end
