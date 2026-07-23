#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp vec4 OutputSize;
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp float crtFrame;
    highp float crtReflection;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D TVLIGHTS1;
uniform highp sampler2D TVLIGHTS3;
uniform highp sampler2D MONITORLIGHTS;
uniform highp sampler2D BORDER_REFLECTION;
uniform highp sampler2D Original;

in highp vec2 vTexCoord;
in highp vec2 frame_coord;
in highp vec2 light_coord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec3 color = texture(Source, vTexCoord).xyz;
    if (params.crtReflection == 1.0)
    {
        highp vec3 lights;
        if (params.crtFrame <= 2.0)
        {
            lights = texture(TVLIGHTS1, frame_coord).xyz;
        }
        else
        {
            if (params.crtFrame == 3.0)
            {
                lights = texture(TVLIGHTS3, frame_coord).xyz;
            }
            else
            {
                lights = texture(MONITORLIGHTS, frame_coord).xyz;
            }
        }
        highp vec3 lightSource = vec3(0.0);
        bool _76 = lights.x > 0.00999999977648258209228515625;
        bool _83;
        if (_76)
        {
            _83 = lights.y > 0.00999999977648258209228515625;
        }
        else
        {
            _83 = _76;
        }
        bool _90;
        if (_83)
        {
            _90 = lights.z > 0.00999999977648258209228515625;
        }
        else
        {
            _90 = _83;
        }
        if (_90)
        {
            for (highp float d = 0.0; d < 6.283185482025146484375; d += 0.448798954486846923828125)
            {
                highp vec2 Radius = vec2(cos(d), sin(d));
                for (highp float e = 0.004999999888241291046142578125; e < 0.02999999932944774627685546875; e += 0.004999999888241291046142578125)
                {
                    lightSource += texture(BORDER_REFLECTION, light_coord + (Radius * e)).xyz;
                }
            }
        }
        lightSource /= vec3(220.0);
        color += (lightSource * lights);
    }
    FragColor = vec4(color, 1.0);
}

