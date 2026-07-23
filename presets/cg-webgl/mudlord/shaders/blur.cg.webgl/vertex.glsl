// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/mudlord/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: mudlord/shaders/blur.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic BLUR_FACTOR
//semantic samples
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 2 : 1
//var float BLUR_FACTOR :  : _BLUR_FACTOR : -1 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float2 tex : $vin.TEXCOORD0 : ATTR8 : 1 : 1
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float4 main_vertex.texCoord : $vout.TEXCOORD0 : TEX0 : -1 : 1
//var float4 main_vertex.t1 : $vout.TEXCOORD1 : TEX1 : -1 : 1
//var float4 main_vertex.t2 : $vout.TEXCOORD2 : TEX2 : -1 : 1
//var float4 main_vertex.t3 : $vout.TEXCOORD3 : TEX3 : -1 : 1
//var float4 main_vertex.t4 : $vout.TEXCOORD4 : TEX4 : -1 : 1
//var float4 main_vertex.t5 : $vout.TEXCOORD5 : TEX5 : -1 : 1
//var float4 main_vertex.t6 : $vout.TEXCOORD6 : TEX6 : -1 : 1

#version 110

struct out_vertex {
    vec4 _position2;
    vec4 _texCoord;
    vec4 _t1;
    vec4 _t2;
    vec4 _t3;
    vec4 _t4;
    vec4 _t5;
    vec4 _t6;
};

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

uniform vec4 _modelViewProj1[4];
vec4 _r0031;
uniform float _BLUR_FACTOR;

 // main procedure, the original name was main_vertex
void main()
{

    vec2 _TMP4;
    vec2 _TMP5;
    vec2 _TMP8;
    vec2 _TMP9;
    vec2 _TMP12;
    vec2 _TMP13;
    vec2 _TMP16;
    vec2 _TMP17;
    vec2 _TMP20;
    vec2 _TMP21;
    vec2 _TMP24;
    vec2 _TMP25;
    out_vertex _TMP29;

    _r0031.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0031.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0031.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0031.w = dot(_modelViewProj1[3], gl_Vertex);
    _TMP29._texCoord = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, 0.00000000E+00, 0.00000000E+00);
    _TMP24 = _BLUR_FACTOR*vec2( -3.26211989E-01, -4.05804992E-01);
    _TMP25 = _BLUR_FACTOR*vec2( -8.40143979E-01, -7.35799968E-02);
    _TMP29._t1 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_TMP24.x, _TMP24.y, _TMP25.x, _TMP25.y);
    _TMP20 = _BLUR_FACTOR*vec2( -6.95913970E-01, 4.57136989E-01);
    _TMP21 = _BLUR_FACTOR*vec2( -2.03345001E-01, 6.20715976E-01);
    _TMP29._t2 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_TMP20.x, _TMP20.y, _TMP21.x, _TMP21.y);
    _TMP16 = _BLUR_FACTOR*vec2( 9.62339997E-01, -1.94983006E-01);
    _TMP17 = _BLUR_FACTOR*vec2( 4.73434001E-01, -4.80026007E-01);
    _TMP29._t3 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_TMP16.x, _TMP16.y, _TMP17.x, _TMP17.y);
    _TMP12 = _BLUR_FACTOR*vec2( 5.19456029E-01, 7.67022014E-01);
    _TMP13 = _BLUR_FACTOR*vec2( 1.85461000E-01, -8.93123984E-01);
    _TMP29._t4 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_TMP12.x, _TMP12.y, _TMP13.x, _TMP13.y);
    _TMP8 = _BLUR_FACTOR*vec2( 5.07430971E-01, 6.44249991E-02);
    _TMP9 = _BLUR_FACTOR*vec2( 8.96420002E-01, 4.12458003E-01);
    _TMP29._t5 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_TMP8.x, _TMP8.y, _TMP9.x, _TMP9.y);
    _TMP4 = _BLUR_FACTOR*vec2( -3.21940005E-01, -9.32614982E-01);
    _TMP5 = _BLUR_FACTOR*vec2( -7.91558981E-01, -5.97705007E-01);
    _TMP29._t6 = vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y, gl_MultiTexCoord0.x, gl_MultiTexCoord0.y) + vec4(_TMP4.x, _TMP4.y, _TMP5.x, _TMP5.y);
    gl_TexCoord[2] = _TMP29._t2;
    gl_TexCoord[5] = _TMP29._t5;
    gl_TexCoord[0] = _TMP29._texCoord;
    gl_TexCoord[3] = _TMP29._t3;
    gl_TexCoord[6] = _TMP29._t6;
    gl_TexCoord[1] = _TMP29._t1;
    gl_TexCoord[4] = _TMP29._t4;
    gl_Position = _r0031;
    return;
} // main end
