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
};

uniform Push params;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp vec2 size;

highp vec3 monitor(highp vec2 p)
{
    highp vec2 pos = floor(p * size);
    highp vec2 uv = vTexCoord;
    highp vec4 res = texture(Source, uv);
    highp vec3 yuv = res.xyz * mat3(vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875), vec3(-0.099909998476505279541015625, -0.3360899984836578369140625, 0.43599998950958251953125), vec3(0.6150000095367431640625, -0.558610022068023681640625, -0.0563899986445903778076171875));
    highp float alpha = (floor((p.x * size.x) * 4.0) / 2.0) * 3.1415927410125732421875;
    highp vec2 sincv = vec2(cos(alpha), sin(alpha));
    if (mod(pos.y + 5.0, 4.0) < 2.0)
    {
        sincv.x = -sincv.x;
    }
    if (mod(pos.y, 4.0) >= 2.0)
    {
        sincv.y = -sincv.y;
    }
    highp float mc = 1.0 + (dot(sincv, yuv.zy) / yuv.x);
    return res.xyz * mc;
}

highp vec4 monitor_sample(highp vec2 p, inout highp vec2 tex_sample)
{
    highp vec2 next = vec2(0.25, 1.0) / size;
    highp vec2 f = fract((vec2(4.0, 1.0) * size) * p);
    tex_sample *= (vec2(4.0, 1.0) * size);
    highp vec2 l;
    highp vec2 r;
    if ((f.x + tex_sample.x) < 1.0)
    {
        l.x = f.x + tex_sample.x;
        r.x = 0.0;
    }
    else
    {
        l.x = 1.0 - f.x;
        r.x = min(1.0, (f.x + tex_sample.x) - 1.0);
    }
    if ((f.y + tex_sample.y) < 1.0)
    {
        l.y = f.y + tex_sample.y;
        r.y = 0.0;
    }
    else
    {
        l.y = 1.0 - f.y;
        r.y = min(1.0, (f.y + tex_sample.y) - 1.0);
    }
    highp vec2 param = p;
    highp vec2 param_1 = p + vec2(next.x, 0.0);
    highp vec3 top = mix(monitor(param), monitor(param_1), vec3(r.x / (l.x + r.x)));
    highp vec2 param_2 = p + vec2(0.0, next.y);
    highp vec2 param_3 = p + next;
    highp vec3 bottom = mix(monitor(param_2), monitor(param_3), vec3(r.x / (l.x + r.x)));
    return vec4(mix(top, bottom, vec3(r.y / (l.y + r.y))), 1.0);
}

void main()
{
    size = params.SourceSize.xy;
    highp float zoom = 1.0;
    highp vec2 param = vTexCoord;
    highp vec2 param_1 = vec2(1.0);
    highp vec4 _275 = monitor_sample(param, param_1);
    FragColor = _275;
}

