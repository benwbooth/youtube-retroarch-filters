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
    highp float GRAIN_AMOUNT;
    highp float COLOR_AMOUNT;
    highp float GRAIN_SIZE;
    highp float LUM_AMOUNT;
    highp float COLORED;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float timer;

highp vec2 coordRot(highp vec2 tc, highp float angle, highp float width, highp float height)
{
    highp float aspect = width / height;
    highp float rotX = ((((tc.x * 2.0) - 1.0) * aspect) * cos(angle)) - (((tc.y * 2.0) - 1.0) * sin(angle));
    highp float rotY = ((((tc.x * 2.0) - 1.0) * aspect) * sin(angle)) + (((tc.y * 2.0) - 1.0) * cos(angle));
    rotX = ((rotX / aspect) * 0.5) + 0.5;
    rotY = (rotY * 0.5) + 0.5;
    return vec2(rotX, rotY);
}

highp float rnmA(highp vec2 tc)
{
    return (fract((sin(dot(tc + vec2(timer), vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875) * 1.36469995975494384765625) * 2.0) - 1.0;
}

highp vec2 rnmRG(highp vec2 tc)
{
    return (fract(vec2(1.0, 1.2153999805450439453125) * (sin(dot(tc + vec2(timer), vec2(12.98980045318603515625, 78.233001708984375))) * 43758.546875)) * 2.0) - vec2(1.0);
}

highp float noise2D_contr(highp vec2 pi, highp vec2 pf, highp vec2 pxy, highp vec2 ptu)
{
    highp vec2 param = pi + ptu;
    highp float perm = rnmA(param);
    highp vec2 param_1 = vec2(perm, 0.0);
    highp vec2 grad = (rnmRG(param_1) * 4.0) - vec2(1.0);
    return dot(grad, pf - pxy);
}

highp vec2 fade(highp vec2 t)
{
    return ((t * t) * t) * ((t * ((t * 6.0) - vec2(15.0))) + vec2(10.0));
}

highp float pnoise2D(highp vec2 p)
{
    highp vec2 pi = (floor(p) * 0.00390625) + vec2(0.001953125);
    highp vec2 pf = fract(p);
    highp vec2 param = pi;
    highp vec2 param_1 = pf;
    highp vec2 param_2 = vec2(0.0);
    highp vec2 param_3 = vec2(0.0);
    highp float n00 = noise2D_contr(param, param_1, param_2, param_3);
    highp vec2 param_4 = pi;
    highp vec2 param_5 = pf;
    highp vec2 param_6 = vec2(0.0, 1.0);
    highp vec2 param_7 = vec2(0.0, 0.00390625);
    highp float n01 = noise2D_contr(param_4, param_5, param_6, param_7);
    highp vec2 param_8 = pi;
    highp vec2 param_9 = pf;
    highp vec2 param_10 = vec2(1.0, 0.0);
    highp vec2 param_11 = vec2(0.00390625, 0.0);
    highp float n10 = noise2D_contr(param_8, param_9, param_10, param_11);
    highp vec2 param_12 = pi;
    highp vec2 param_13 = pf;
    highp vec2 param_14 = vec2(1.0);
    highp vec2 param_15 = vec2(0.00390625);
    highp float n11 = noise2D_contr(param_12, param_13, param_14, param_15);
    highp vec2 param_16 = pf;
    highp vec2 fd = fade(param_16);
    highp vec2 n_x = mix(vec2(n00, n01), vec2(n10, n11), vec2(fd.x));
    highp float n_xy = mix(n_x.x, n_x.y, fd.y);
    return n_xy;
}

void main()
{
    timer = mod(float(params.FrameCount), 4268.0);
    highp float width = params.SourceSize.x;
    highp float height = params.SourceSize.y;
    highp float dx = params.SourceSize.z;
    highp float dy = params.SourceSize.w;
    highp vec2 texCoord = vTexCoord;
    highp vec2 param = texCoord;
    highp float param_1 = timer + 1.4249999523162841796875;
    highp float param_2 = width;
    highp float param_3 = height;
    highp vec2 rotCoordsR = coordRot(param, param_1, param_2, param_3);
    highp vec2 param_4 = rotCoordsR * vec2(width / params.GRAIN_SIZE, height / params.GRAIN_SIZE);
    highp vec3 _noise = vec3(pnoise2D(param_4));
    if (params.COLORED == 1.0)
    {
        highp vec2 param_5 = texCoord;
        highp float param_6 = timer + 3.8919999599456787109375;
        highp float param_7 = width;
        highp float param_8 = height;
        highp vec2 rotCoordsG = coordRot(param_5, param_6, param_7, param_8);
        highp vec2 param_9 = texCoord;
        highp float param_10 = timer + 5.83500003814697265625;
        highp float param_11 = width;
        highp float param_12 = height;
        highp vec2 rotCoordsB = coordRot(param_9, param_10, param_11, param_12);
        highp vec2 param_13 = rotCoordsG * vec2(width / params.GRAIN_SIZE, height / params.GRAIN_SIZE);
        _noise.y = mix(_noise.x, pnoise2D(param_13), params.COLOR_AMOUNT);
        highp vec2 param_14 = rotCoordsB * vec2(width / params.GRAIN_SIZE, height / params.GRAIN_SIZE);
        _noise.z = mix(_noise.x, pnoise2D(param_14), params.COLOR_AMOUNT);
    }
    highp vec3 col = texture(Source, texCoord).xyz;
    highp float luminance = mix(0.0, dot(col, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)), params.LUM_AMOUNT);
    highp float lum = smoothstep(0.20000000298023223876953125, 0.0, luminance);
    lum += luminance;
    _noise = mix(_noise, vec3(0.0), vec3(pow(lum, 4.0)));
    col += (_noise * params.GRAIN_AMOUNT);
    FragColor = vec4(col, 1.0);
}

