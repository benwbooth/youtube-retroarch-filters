#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp float Protanopia;
    highp float Deuteranopia;
    highp float Tritanopia;
    highp float D_factor;
    highp float D_contrast;
    highp float D_brightness;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp mat3 RGBtoLMS;
highp mat3 LMStoRGB;

highp vec3 Daltonize(highp vec3 input_col)
{
    highp vec3 Dalton_col = input_col;
    highp vec3 LMS_col = RGBtoLMS * input_col;
    Dalton_col.x = mix(LMS_col.x, (2.023439884185791015625 * LMS_col.y) - (2.52810001373291015625 * LMS_col.z), params.Protanopia);
    Dalton_col.y = mix(LMS_col.y, (0.4942069947719573974609375 * LMS_col.x) + (1.2482700347900390625 * LMS_col.z), params.Deuteranopia);
    Dalton_col.z = mix(LMS_col.z, ((-0.39591300487518310546875) * LMS_col.x) + (0.801109015941619873046875 * LMS_col.y), params.Tritanopia);
    highp vec3 diff_col = input_col - (LMStoRGB * Dalton_col);
    highp vec3 shift_col;
    shift_col.x = 0.0;
    shift_col.y = diff_col.y + diff_col.x;
    shift_col.z = diff_col.z + diff_col.x;
    highp vec3 out_col = input_col + shift_col;
    out_col = clamp(out_col, vec3(0.0), vec3(1.0));
    return out_col;
}

void main()
{
    RGBtoLMS = mat3(vec3(17.8824005126953125, 43.516101837158203125, 4.11929988861083984375), vec3(3.455699920654296875, 27.155399322509765625, 3.8671000003814697265625), vec3(0.02996000088751316070556640625, 0.18431000411510467529296875, 1.46700000762939453125));
    LMStoRGB = mat3(vec3(0.08089999854564666748046875, -0.13050000369548797607421875, 0.116700001060962677001953125), vec3(-0.010200000368058681488037109375, 0.0540000014007091522216796875, -0.11360000073909759521484375), vec3(-0.0003000000142492353916168212890625, -0.0041000000201165676116943359375, 0.693499982357025146484375));
    highp vec3 frame = texture(Source, vTexCoord).xyz;
    frame = mix(frame, ((frame - vec3(0.5)) * (1.0 + (params.D_contrast * 5.0))) + vec3(0.5), vec3(params.D_factor));
    frame += vec3(params.D_brightness * params.D_factor);
    highp vec3 param = frame;
    highp vec3 Daltonized_frame = Daltonize(param);
    FragColor = vec4(mix(frame, Daltonized_frame, vec3(params.D_factor)), 1.0);
}

