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
    highp float INTERLACED;
    highp float VGASIGNAL;
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 texcoord = vTexCoord;
    highp vec2 texcoord2 = vTexCoord;
    texcoord2.x *= params.SourceSize.x;
    texcoord2.y *= params.SourceSize.y;
    highp vec4 color = texture(Source, texcoord);
    highp float fc = mod(float(params.FrameCount), 2.0);
    if (params.INTERLACED != 0.0)
    {
        int taps = 3;
        highp float tap = 2.0 / float(taps);
        highp vec2 texcoord4 = vTexCoord;
        texcoord4.x = texcoord4.x;
        texcoord4.y += ((tap * float(taps / 2)) / 480.0);
        highp vec4 blur1 = texture(Source, texcoord4);
        highp vec4 ble;
        ble.x = 0.0;
        ble.y = 0.0;
        ble.z = 0.0;
        for (int bl = 0; bl < taps; bl++)
        {
            texcoord4.y += (tap / 480.0);
            highp vec4 _139 = ble;
            highp vec3 _141 = _139.xyz + (texture(Source, texcoord4).xyz / vec3(float(taps)));
            ble.x = _141.x;
            ble.y = _141.y;
            ble.z = _141.z;
        }
        color.x = ble.xyz.x;
        color.y = ble.xyz.y;
        color.z = ble.xyz.z;
    }
    int ditdex = (int(mod(texcoord2.x, 4.0)) * 4) + int(mod(texcoord2.y, 4.0));
    highp float ohyes;
    for (int yeh = ditdex; yeh < (ditdex + 16); yeh++)
    {
        ohyes = (_28[yeh - 15] - 1.0) * 0.100000001490116119384765625;
    }
    highp vec4 _197 = color;
    highp vec2 _200 = _197.xz - vec2(ohyes / 128.0);
    color.x = _200.x;
    color.z = _200.y;
    color.y -= (ohyes / 128.0);
    highp vec4 reduct;
    reduct.x = 32.0;
    reduct.y = 64.0;
    reduct.z = 32.0;
    highp vec4 how = color;
    how = pow(how, vec4(1.0));
    how *= reduct;
    how = floor(how);
    how /= reduct;
    how = pow(how, vec4(1.0));
    color.x = how.xz.x;
    color.z = how.xz.y;
    color.y = how.y;
    if (params.INTERLACED < 0.5)
    {
        if (mod(color.x * 32.0, 2.0) > 0.0)
        {
            color.x -= 0.02300000004470348358154296875;
        }
        if (mod(color.y * 64.0, 2.0) > 0.0)
        {
            color.y -= 0.00999999977648258209228515625;
        }
        if (mod(color.z * 32.0, 2.0) > 0.0)
        {
            color.z -= 0.02300000004470348358154296875;
        }
    }
    highp vec4 _282 = color;
    highp vec2 _287 = round(_282.xz * 32.0) / vec2(32.0);
    color.x = _287.x;
    color.z = _287.y;
    color.y = round(color.y * 64.0) / 64.0;
    if (params.VGASIGNAL != 0.0)
    {
        int taps_1 = 32;
        highp float tap_1 = 12.0 / float(taps_1);
        highp vec2 texcoord4_1 = vTexCoord;
        texcoord4_1.x += 0.00312500004656612873077392578125;
        texcoord4_1.y = texcoord4_1.y;
        highp vec4 blur1_1 = texture(Source, texcoord4_1);
        highp vec4 ble_1;
        for (int bl_1 = 0; bl_1 < taps_1; bl_1++)
        {
            highp float e = 1.0;
            if (bl_1 >= 3)
            {
                e = 0.3499999940395355224609375;
            }
            texcoord4_1.x -= (tap_1 / 640.0);
            highp vec4 _360 = ble_1;
            highp vec3 _362 = _360.xyz + ((texture(Source, texcoord4_1).xyz * e) / vec3(float(taps_1 / (bl_1 + 1))));
            ble_1.x = _362.x;
            ble_1.y = _362.y;
            ble_1.z = _362.z;
        }
        highp vec4 _375 = color;
        highp vec3 _377 = _375.xyz + (ble_1.xyz * 0.014999999664723873138427734375);
        color.x = _377.x;
        color.y = _377.y;
        color.z = _377.z;
        color.y += 0.0352941192686557769775390625;
    }
    FragColor = color;
}

