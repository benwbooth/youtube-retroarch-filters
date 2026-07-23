// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/borders/resources -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: borders/resources/bigblur.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.IN
//semantic aspect_x
//semantic aspect_y
//semantic ZOOM
//semantic BRIGHTNESS
//semantic integer_scale
//semantic overscale
//semantic scanline_toggle
//semantic THICKNESS
//semantic DARKNESS
//semantic interp_toggle
//semantic OS_MASK_TOP
//semantic OS_MASK_BOTTOM
//semantic OS_MASK_LEFT
//semantic OS_MASK_RIGHT
//semantic decal : TEXUNIT0
//semantic modelViewProj
//var float2 IN.video_size :  : _IN1._video_size : 1 : 1
//var float2 IN.texture_size :  : _IN1._texture_size : 1 : 1
//var float2 IN.output_size :  : _IN1._output_size : 1 : 1
//var float IN.frame_count :  :  : 1 : 0
//var float IN.frame_direction :  :  : 1 : 0
//var float aspect_x :  : _aspect_x : -1 : 1
//var float aspect_y :  : _aspect_y : -1 : 1
//var float ZOOM :  : _ZOOM : -1 : 1
//var float integer_scale :  : _integer_scale : -1 : 1
//var float overscale :  : _overscale : -1 : 1
//var float4x4 modelViewProj :  : _modelViewProj[0], 4 : -1 : 1
//var bool VIN.dummy : $vin. :  : 0 : 0
//var float4 color : $vin.COLOR :  : 2 : 0
//var float4 position : $vin.POSITION : ATTR0 : 3 : 1
//var float2 texCoord : $vin.TEXCOORD0 : ATTR8 : 4 : 1
//var float2 t1 : $vin.TEXCOORD1 :  : 5 : 0
//var float4 main_vertex.position : $vout.POSITION : HPOS : -1 : 1
//var float2 main_vertex.texCoord : $vout.TEXCOORD : TEX0 : -1 : 1
//var float2 main_vertex.tex_border : $vout.TEXCOORD1 : TEX1 : -1 : 1

#version 110

#extension GL_EXT_gpu_shader4 : enable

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
    vec4 _position2;
    vec2 _texCoord2;
    vec2 _tex_border;
};

float _TMP0;
float _TMP1;
uniform input _IN1;
vec4 _r0021;
float _x0031;
uniform float _aspect_x;
uniform float _aspect_y;
uniform float _ZOOM;
uniform float _integer_scale;
uniform float _overscale;
uniform vec4 _modelViewProj[4];

 // main procedure, the original name was main_vertex
void main()
{

    out_vertex _OUT;
    vec2 _corrected_size;
    vec2 _scale;
    vec2 _middle;
    vec2 _diff;
    vec2 _zoom_coord;

    _r0021.x = dot(_modelViewProj[0], gl_Vertex);
    _r0021.y = dot(_modelViewProj[1], gl_Vertex);
    _r0021.z = dot(_modelViewProj[2], gl_Vertex);
    _r0021.w = dot(_modelViewProj[3], gl_Vertex);
    _corrected_size = _IN1._video_size*vec2(_aspect_x/_aspect_y, 1.00000000E+00)*vec2(_IN1._video_size.y/_IN1._video_size.x, 1.00000000E+00);
    if (_integer_scale > 5.00000000E-01) { // if begin
        _x0031 = _IN1._output_size.y/_IN1._video_size.y;
        _TMP1 = floor(_x0031);
        _TMP0 = _TMP1 + _overscale;
    } else {
        _TMP0 = _IN1._output_size.y/_IN1._video_size.y;
    } // end if
    _scale = (_IN1._output_size/_corrected_size)/_TMP0;
    _middle = (vec2( 4.99989986E-01, 4.99989986E-01)*_IN1._video_size)/_IN1._texture_size;
    _diff = gl_MultiTexCoord0.xy - _middle;
    _OUT._texCoord2 = _middle + _diff*_scale;
    _zoom_coord = (((gl_MultiTexCoord0.xy - _middle)/_ZOOM)*vec2(_IN1._output_size.x/_IN1._output_size.y, 1.00000000E+00))/vec2(_aspect_x/_aspect_y, 1.00000000E+00) + _middle;
    gl_TexCoord[0].xy = _OUT._texCoord2;
    gl_TexCoord[1].xy = _zoom_coord;
    gl_Position = _r0021;
    return;
} // main end
