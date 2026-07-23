#version 300 es
precision highp float;
precision highp int;

const int _16[16] = int[](0, 1, 0, 1, 16, 15, 16, 15, 0, 1, 0, 1, 16, 15, 16, 15);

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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 final = texture(Source, vTexCoord).xyz;
    highp vec2 ditheu = vTexCoord * params.SourceSize.xy;
    int ditdex = (int(mod(ditheu.x, 4.0)) * 4) + int(mod(ditheu.y, 4.0));
    ivec3 color;
    color.x = int(final.x) * 224;
    color.y = int(final.y) * 224;
    color.z = int(final.z) * 224;
    int ohyes = 0;
    for (int yeh = ditdex; yeh < (ditdex + 16); yeh++)
    {
        ohyes = _16[yeh - 15];
    }
    ivec3 colord;
    colord.x = color.x + ohyes;
    colord.y = color.y + ohyes;
    colord.z = color.z + ohyes;
    final += (vec3(colord) * 0.0039215688593685626983642578125);
    highp float why = 1.0;
    highp vec3 reduceme = vec3(1.0);
    highp float radooct = 4.400000095367431640625;
    reduceme.x = pow(final.x, why);
    reduceme.x *= radooct;
    reduceme.x = float(int(floor(reduceme.x)));
    reduceme.x /= radooct;
    reduceme.x = pow(reduceme.x, why);
    reduceme.y = pow(final.y, why);
    reduceme.y *= radooct;
    reduceme.y = float(int(floor(reduceme.y)));
    reduceme.y /= radooct;
    reduceme.y = pow(reduceme.y, why);
    reduceme.z = pow(final.z, why);
    reduceme.z *= radooct;
    reduceme.z = float(int(floor(reduceme.z)));
    reduceme.z /= radooct;
    reduceme.z = pow(reduceme.z, why);
    reduceme = clamp(reduceme, vec3(0.0), vec3(0.875));
    FragColor = vec4(reduceme, 1.0);
}

