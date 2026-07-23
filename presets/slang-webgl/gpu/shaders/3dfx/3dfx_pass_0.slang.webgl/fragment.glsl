#version 300 es
precision highp float;
precision highp int;

const float _28[16] = float[](16.0, 4.0, 13.0, 1.0, 8.0, 12.0, 5.0, 9.0, 14.0, 2.0, 15.0, 3.0, 6.0, 10.0, 7.0, 11.0);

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
    highp float LEIFX_LINES;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 outcolor = texture(Source, vTexCoord).xyz;
    highp vec2 res;
    res.x = params.SourceSize.x;
    res.y = params.SourceSize.y;
    highp vec2 ditheu = vTexCoord * res;
    ditheu.x = vTexCoord.x * res.x;
    ditheu.y = vTexCoord.y * res.y;
    int ditdex = (int(mod(ditheu.x, 4.0)) * 4) + int(mod(ditheu.y, 4.0));
    highp vec3 color;
    color.x = outcolor.x * 255.0;
    color.y = outcolor.y * 255.0;
    color.z = outcolor.z * 255.0;
    highp float yeh = 0.0;
    highp float ohyes = 0.0;
    highp float _109 = yeh;
    yeh = _109 + 1.0;
    if (_109 == float(ditdex))
    {
        ohyes = _28[0];
    }
    else
    {
        highp float _121 = yeh;
        yeh = _121 + 1.0;
        if (_121 == float(ditdex))
        {
            ohyes = _28[1];
        }
        else
        {
            highp float _132 = yeh;
            yeh = _132 + 1.0;
            if (_132 == float(ditdex))
            {
                ohyes = _28[2];
            }
            else
            {
                highp float _143 = yeh;
                yeh = _143 + 1.0;
                if (_143 == float(ditdex))
                {
                    ohyes = _28[3];
                }
                else
                {
                    highp float _154 = yeh;
                    yeh = _154 + 1.0;
                    if (_154 == float(ditdex))
                    {
                        ohyes = _28[4];
                    }
                    else
                    {
                        highp float _164 = yeh;
                        yeh = _164 + 1.0;
                        if (_164 == float(ditdex))
                        {
                            ohyes = _28[5];
                        }
                        else
                        {
                            highp float _175 = yeh;
                            yeh = _175 + 1.0;
                            if (_175 == float(ditdex))
                            {
                                ohyes = _28[6];
                            }
                            else
                            {
                                highp float _186 = yeh;
                                yeh = _186 + 1.0;
                                if (_186 == float(ditdex))
                                {
                                    ohyes = _28[7];
                                }
                                else
                                {
                                    highp float _197 = yeh;
                                    yeh = _197 + 1.0;
                                    if (_197 == float(ditdex))
                                    {
                                        ohyes = _28[8];
                                    }
                                    else
                                    {
                                        highp float _208 = yeh;
                                        yeh = _208 + 1.0;
                                        if (_208 == float(ditdex))
                                        {
                                            ohyes = _28[9];
                                        }
                                        else
                                        {
                                            highp float _219 = yeh;
                                            yeh = _219 + 1.0;
                                            if (_219 == float(ditdex))
                                            {
                                                ohyes = _28[10];
                                            }
                                            else
                                            {
                                                highp float _230 = yeh;
                                                yeh = _230 + 1.0;
                                                if (_230 == float(ditdex))
                                                {
                                                    ohyes = _28[11];
                                                }
                                                else
                                                {
                                                    highp float _241 = yeh;
                                                    yeh = _241 + 1.0;
                                                    if (_241 == float(ditdex))
                                                    {
                                                        ohyes = _28[12];
                                                    }
                                                    else
                                                    {
                                                        highp float _252 = yeh;
                                                        yeh = _252 + 1.0;
                                                        if (_252 == float(ditdex))
                                                        {
                                                            ohyes = _28[13];
                                                        }
                                                        else
                                                        {
                                                            highp float _263 = yeh;
                                                            yeh = _263 + 1.0;
                                                            if (_263 == float(ditdex))
                                                            {
                                                                ohyes = _28[14];
                                                            }
                                                            else
                                                            {
                                                                highp float _274 = yeh;
                                                                yeh = _274 + 1.0;
                                                                if (_274 == float(ditdex))
                                                                {
                                                                    ohyes = _28[15];
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    ohyes = 17.0 - (ohyes - 1.0);
    ohyes *= 0.5;
    ohyes += (-1.0);
    highp vec3 colord;
    colord.x = color.x + ohyes;
    colord.y = color.y + (ohyes / 2.0);
    colord.z = color.z + ohyes;
    outcolor = colord * 0.0039215688593685626983642578125;
    highp vec3 why = vec3(1.0);
    highp vec3 reduceme = vec3(1.0);
    highp float radooct = 32.0;
    reduceme.x = pow(outcolor.x, why.x);
    reduceme.x *= radooct;
    reduceme.x = float(int(floor(reduceme.x)));
    reduceme.x /= radooct;
    reduceme.x = pow(reduceme.x, why.x);
    reduceme.y = pow(outcolor.y, why.y);
    reduceme.y *= (radooct * 2.0);
    reduceme.y = float(int(floor(reduceme.y)));
    reduceme.y /= (radooct * 2.0);
    reduceme.y = pow(reduceme.y, why.y);
    reduceme.z = pow(outcolor.z, why.z);
    reduceme.z *= radooct;
    reduceme.z = float(int(floor(reduceme.z)));
    reduceme.z /= radooct;
    reduceme.z = pow(reduceme.z, why.z);
    outcolor = reduceme;
    highp float leifx_linegamma = params.LEIFX_LINES / 10.0;
    highp float horzline1 = mod(ditheu.y, 2.0);
    if (horzline1 < 1.0)
    {
        leifx_linegamma = 0.0;
    }
    outcolor.x += leifx_linegamma;
    outcolor.z += leifx_linegamma;
    FragColor = vec4(outcolor, 1.0);
}

