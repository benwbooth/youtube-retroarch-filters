#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 OriginalSize;
    highp vec4 SourceSize;
    uint FrameCount;
};

uniform UBO global;

struct Push
{
    highp float Intensity;
    highp float Variance;
    highp float Mean;
    highp float SignalToNoiseRatio;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;

highp vec3 FilmGrainPass(highp vec4 vpos, highp vec2 texcoord)
{
    highp vec3 color = texture(Source, texcoord).xyz;
    highp float inv_luma = dot(color, vec3(-0.3333333432674407958984375)) + 1.0;
    highp float t = (float(global.FrameCount) * 16.66699981689453125) * 0.002233699895441532135009765625;
    highp float seed = dot(texcoord, vec2(12.98980045318603515625, 78.233001708984375));
    highp float sine = sin(seed);
    highp float cosine = cos(seed);
    highp float uniform_noise1 = fract((sine * 43758.546875) + t);
    highp float uniform_noise2 = fract((cosine * 53758.546875) - t);
    highp float _87;
    if (params.SignalToNoiseRatio < 1.0)
    {
        _87 = 1.0;
    }
    else
    {
        _87 = pow(abs(inv_luma), params.SignalToNoiseRatio);
    }
    highp float stn = _87;
    highp float variance = (params.Variance * params.Variance) * stn;
    highp float mean = params.Mean;
    uniform_noise1 = (uniform_noise1 < 9.9999997473787516355514526367188e-05) ? 9.9999997473787516355514526367188e-05 : uniform_noise1;
    highp float r = sqrt(-log(uniform_noise1));
    r = (uniform_noise1 < 9.9999997473787516355514526367188e-05) ? 3.1415927410125732421875 : r;
    highp float theta = 6.283185482025146484375 * uniform_noise2;
    highp float gauss_noise1 = ((variance * r) * cos(theta)) + mean;
    highp float grain = mix(1.0 + params.Intensity, 1.0 - params.Intensity, gauss_noise1);
    color *= grain;
    return color;
}

void main()
{
    highp vec4 param = FragColor;
    highp vec2 param_1 = vTexCoord;
    highp vec3 _162 = FilmGrainPass(param, param_1);
    FragColor.x = _162.x;
    FragColor.y = _162.y;
    FragColor.z = _162.z;
}

