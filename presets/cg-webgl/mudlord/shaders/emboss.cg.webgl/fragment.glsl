// glslf output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslf -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/emboss.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslf
//program main_fragment
//semantic main_fragment.decal : TEXUNIT0
//semantic main_fragment.IN
//var sampler2D decal : TEXUNIT0 : _decal1 0 : 1 : 1
//var float2 VAR.CT : $vin.TEXCOORD0 : TEXCOORD0 : 0 : 1
//var float4 main_fragment.color : $vout.COLOR : COL : -1 : 1

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct VERTEX_OUTPUT {
    vec2 _texCoord;
};

struct output {
    vec4 _color;
};

struct VERTEX_INPUT {
    vec2 _CT;
};

vec4 _TMP1;
vec4 _TMP0;
uniform sampler2D _decal1;
vec2 _c0008;
vec2 _c0010;

 // main procedure, the original name was main_fragment
void main()
{

    vec4 _Color;

    _c0008 = gl_TexCoord[0].xy - 1.00000005E-03;
    _TMP0 = texture2D(_decal1, _c0008);
    _Color = vec4( 5.00000000E-01, 5.00000000E-01, 5.00000000E-01, 1.00000000E+00) - _TMP0*2.00000000E+00;
    _c0010 = gl_TexCoord[0].xy + 1.00000005E-03;
    _TMP1 = texture2D(_decal1, _c0010);
    _Color = _Color + _TMP1*2.00000000E+00;
    _Color.xyz = vec3((_Color.x + _Color.y + _Color.z)/3.00000000E+00, (_Color.x + _Color.y + _Color.z)/3.00000000E+00, (_Color.x + _Color.y + _Color.z)/3.00000000E+00);
    gl_FragColor = _Color;
    return;
} // main end
