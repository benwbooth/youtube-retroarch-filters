// glslv output by Cg compiler
// cgc version 3.1.0013, build date Apr 24 2012
// command line args: -profile glslv -DPARAMETER_UNIFORM=1 -I /home/ben/src/youtube-retroarch-filters/presets/cg/crt/shaders -I /home/ben/src/youtube-retroarch-filters/presets/cg
// source file: crt/shaders/phosphor-trails.cg
//vendor NVIDIA Corporation
//version 3.1.0.13
//profile glslv
//program main_vertex
//semantic main_vertex.modelViewProj
//semantic main_vertex.PREV
//semantic main_vertex.PREV1
//semantic main_vertex.PREV2
//semantic main_vertex.PREV3
//semantic main_vertex.PREV4
//semantic main_vertex.PREV5
//semantic main_vertex.PREV6
//semantic PHOSPHOR_TRAILS_RESPONSE_TIME
//semantic PHOSPHOR_TRAILS_THRESHOLD
//semantic RGB_to_YIQ
//var float4x4 modelViewProj :  : _modelViewProj1[0], 4 : 2 : 1
//var sampler2D PREV.texture :  :  : 4 : 0
//var float2 PREV.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 4 : 1
//var sampler2D PREV1.texture :  :  : 5 : 0
//var float2 PREV1.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 5 : 1
//var sampler2D PREV2.texture :  :  : 6 : 0
//var float2 PREV2.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 6 : 1
//var sampler2D PREV3.texture :  :  : 7 : 0
//var float2 PREV3.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 7 : 1
//var sampler2D PREV4.texture :  :  : 8 : 0
//var float2 PREV4.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 8 : 1
//var sampler2D PREV5.texture :  :  : 9 : 0
//var float2 PREV5.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 9 : 1
//var sampler2D PREV6.texture :  :  : 10 : 0
//var float2 PREV6.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 10 : 1
//var float4 position : $vin.POSITION : ATTR0 : 0 : 1
//var float4 oPosition : $vout.POSITION : HPOS : 1 : 1
//var float2 tex : $vin.TEXCOORD : ATTR8 : 3 : 1
//var sampler2D PREV.texture :  :  : 4 : 0
//var float2 PREV.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 4 : 1
//var sampler2D PREV1.texture :  :  : 5 : 0
//var float2 PREV1.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 5 : 1
//var sampler2D PREV2.texture :  :  : 6 : 0
//var float2 PREV2.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 6 : 1
//var sampler2D PREV3.texture :  :  : 7 : 0
//var float2 PREV3.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 7 : 1
//var sampler2D PREV4.texture :  :  : 8 : 0
//var float2 PREV4.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 8 : 1
//var sampler2D PREV5.texture :  :  : 9 : 0
//var float2 PREV5.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 9 : 1
//var sampler2D PREV6.texture :  :  : 10 : 0
//var float2 PREV6.tex_coord : $vin.gl_MultiTexCoord0 : gl_MultiTexCoord0 : 10 : 1
//var float2 coords.tex : $vout.gl_TexCoord[0].xy : gl_TexCoord[0].xy : 11 : 1
//var float2 coords.prev : $vout.gl_TexCoord[1].xy : gl_TexCoord[1].xy : 11 : 1
//var float2 coords.prev1 : $vout.gl_TexCoord[2].xy : gl_TexCoord[2].xy : 11 : 1
//var float2 coords.prev2 : $vout.gl_TexCoord[3].xy : gl_TexCoord[3].xy : 11 : 1
//var float2 coords.prev3 : $vout.gl_TexCoord[4].xy : gl_TexCoord[4].xy : 11 : 1
//var float2 coords.prev4 : $vout.gl_TexCoord[5].xy : gl_TexCoord[5].xy : 11 : 1
//var float2 coords.prev5 : $vout.gl_TexCoord[6].xy : gl_TexCoord[6].xy : 11 : 1
//var float2 coords.prev6 : $vout.gl_TexCoord[7].xy : gl_TexCoord[7].xy : 11 : 1
//default RGB_to_YIQ[0] = 0.299 0.587 0.114
//default RGB_to_YIQ[1] = 0.595716 -0.274453 -0.321263
//default RGB_to_YIQ[2] = 0.211456 -0.522591 0.311135

#version 110

struct input {
    vec2 _video_size;
    vec2 _texture_size;
    vec2 _output_size;
    float _frame_count;
    float _frame_direction;
    float _frame_rotation;
};

struct previous {
    sampler2D _texture;
    vec2 _tex_coord;
};

struct tex_coords {
    vec2 _tex2;
    vec2 _prev;
    vec2 _prev1;
    vec2 _prev2;
    vec2 _prev3;
    vec2 _prev4;
    vec2 _prev5;
    vec2 _prev6;
};

struct output {
    vec4 _col;
};

vec4 _oPosition1;
tex_coords _coords1;
uniform vec4 _modelViewProj1[4];
uniform previous _PREV7;
uniform previous _PREV11;
uniform previous _PREV21;
uniform previous _PREV31;
uniform previous _PREV41;
uniform previous _PREV51;
uniform previous _PREV61;
vec4 _r0013;

 // main procedure, the original name was main_vertex
void main()
{


    _r0013.x = dot(_modelViewProj1[0], gl_Vertex);
    _r0013.y = dot(_modelViewProj1[1], gl_Vertex);
    _r0013.z = dot(_modelViewProj1[2], gl_Vertex);
    _r0013.w = dot(_modelViewProj1[3], gl_Vertex);
    _oPosition1 = _r0013;
    gl_TexCoord[0].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[1].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[2].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[3].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[4].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[5].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[6].xy = gl_MultiTexCoord0.xy;
    gl_TexCoord[7].xy = gl_MultiTexCoord0.xy;
    gl_Position = _r0013;
} // main end
