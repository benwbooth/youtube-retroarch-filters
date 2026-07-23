#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 OutputSize;
    highp vec4 SourceSize;
};

uniform UBO _255;

struct Push
{
    highp float cus;
    highp float vstr;
    highp float marginv;
    highp float dts;
    highp float AAz;
    highp float vex;
    highp float capa;
    highp float capaiter;
    highp float capashape;
    highp float scl;
    highp float gma;
    highp float sling;
};

uniform Push _79;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void pinc(highp vec2 uv, inout highp vec2 uv2, out highp float mxbf, out highp float vign, highp float ar)
{
    uv2 = ((uv * vec2(2.0)) - vec2(1.0)) * vec2(1.0 + _79.marginv, 1.0 + (_79.marginv * ar));
    uv2 = vec2(uv2.x / cos((abs(uv2.y * _79.cus) * 6.283185482025146484375) / 4.0), uv2.y / cos((abs((uv2.x * _79.cus) * ar) * 6.283185482025146484375) / 4.0));
    highp vec2 uvbef = abs(uv2) - vec2(1.0);
    mxbf = max(uvbef.x, uvbef.y);
    vign = max(uvbef.x * uvbef.y, 0.0);
    uv2 = (uv2 + vec2(1.0)) * vec2(0.5);
}

highp float scimpresp(highp float range)
{
    return sin(pow(range, _79.capashape) * 6.283185482025146484375) + 1.0;
}

highp float sawtooth(highp float inp)
{
    return inp - floor(inp);
}

highp float triangle(highp float zed)
{
    highp float param = zed + 0.5;
    return abs(sawtooth(param) - 0.5) * 2.0;
}

highp vec3 tpscany(highp vec3 bef, highp vec3 ucj, highp vec3 dcj, highp float temp)
{
    highp vec3 scan = vec3(0.0);
    highp float param = temp;
    scan += max(vec3(triangle(param) - 1.0) + (bef * _79.sling), vec3(0.0));
    scan += max(vec3(clamp(0.0, 1.0, (temp * 2.0) - 1.0) - 2.0) + (ucj * _79.sling), vec3(0.0));
    scan += max(vec3(clamp(0.0, 1.0, -((temp * 2.0) - 1.0)) - 2.0) + (dcj * _79.sling), vec3(0.0));
    return scan / vec3(_79.sling * 0.5);
}

highp float square(highp float zed, highp float marchpoint, highp float floaz)
{
    highp float param = zed / floaz;
    return step(sawtooth(param), marchpoint / floaz);
}

highp float grd(inout highp vec2 uv, highp vec2 disp)
{
    uv += (disp * _79.dts);
    uv /= vec2(_79.dts);
    highp float param = uv.x;
    highp float param_1 = 2.0;
    highp float param_2 = 6.0;
    highp float param_3 = uv.y;
    highp float param_4 = 1.0;
    highp float param_5 = 2.0;
    return square(param, param_1, param_2) * square(param_3, param_4, param_5);
}

void main()
{
    highp float scanline = ((1.0 - min(_79.scl, 1.0)) * _255.SourceSize.y) + _79.scl;
    highp vec2 ratd = vTexCoord * _255.OutputSize.xy;
    highp vec2 uv = vTexCoord;
    highp vec2 param = uv;
    highp vec2 uv2;
    highp vec2 param_1 = uv2;
    highp float mxbf;
    highp float param_2 = mxbf;
    highp float vign;
    highp float param_3 = vign;
    highp float param_4 = _255.OutputSize.x / _255.OutputSize.y;
    pinc(param, param_1, param_2, param_3, param_4);
    uv2 = param_1;
    mxbf = param_2;
    vign = param_3;
    highp vec2 nuv = uv2;
    highp vec2 nuvyud = vec2(floor((nuv.y * scanline) - 1.0) / scanline, floor((nuv.y * scanline) + 1.0) / scanline);
    nuv.y = floor(nuv.y * scanline) / scanline;
    highp vec3 bef = vec3(0.0);
    highp vec3 ucj = vec3(0.0);
    highp vec3 dcj = vec3(0.0);
    highp float capainteg = 0.0;
    highp float _333 = (-_79.capaiter) / 2.0;
    for (highp float i = _333; i <= (_79.capaiter / 2.0); i += 1.0)
    {
        highp float param_5 = (i + (_79.capaiter / 2.0)) / _79.capaiter;
        highp float capatemp = scimpresp(param_5);
        capainteg += capatemp;
        highp float param_6 = nuv.x - (((_79.capa / scanline) * i) / (_79.capaiter / 2.0));
        bef += (texture(Source, vec2(sawtooth(param_6), nuv.y)).xyz * capatemp);
        highp float param_7 = nuv.x - (((_79.capa / scanline) * i) / (_79.capaiter / 2.0));
        ucj += (texture(Source, vec2(sawtooth(param_7), nuvyud.y)).xyz * capatemp);
        highp float param_8 = nuv.x - (((_79.capa / scanline) * i) / (_79.capaiter / 2.0));
        dcj += (texture(Source, vec2(sawtooth(param_8), nuvyud.x)).xyz * capatemp);
    }
    dcj /= vec3(capainteg);
    bef /= vec3(capainteg);
    ucj /= vec3(capainteg);
    highp vec3 scan = vec3(0.0);
    highp float integral = 0.0;
    highp float _460 = (-_79.AAz) / 2.0;
    for (highp float i_1 = _460; i_1 <= (_79.AAz / 2.0); i_1 += 1.0)
    {
        highp float snippet = (((_79.AAz / 2.0) - abs(i_1)) / _79.AAz) / 2.0;
        integral += snippet;
        highp float param_9 = uv2.y * scanline;
        highp float temp = sawtooth(param_9);
        highp vec3 param_10 = bef;
        highp vec3 param_11 = ucj;
        highp vec3 param_12 = dcj;
        highp float param_13 = temp + (((((i_1 / _79.AAz) * 2.0) * _79.vex) / _255.OutputSize.y) * scanline);
        scan += (tpscany(param_10, param_11, param_12, param_13) * snippet);
    }
    scan /= vec3(integral);
    highp float brd = step(mxbf, 0.0);
    vign = pow(vign, _79.vstr);
    highp vec2 param_14 = ratd;
    highp vec2 param_15 = vec2(4.0, 0.0);
    highp float _538 = grd(param_14, param_15);
    highp vec2 param_16 = ratd;
    highp vec2 param_17 = vec2(0.0);
    highp float _543 = grd(param_16, param_17);
    highp vec2 param_18 = ratd;
    highp vec2 param_19 = vec2(2.0, 0.0);
    highp float _548 = grd(param_18, param_19);
    highp vec3 grid = vec3(_538, _543, _548);
    highp vec2 param_20 = ratd;
    highp vec2 param_21 = vec2(7.0, 1.0);
    highp float _555 = grd(param_20, param_21);
    highp vec2 param_22 = ratd;
    highp vec2 param_23 = vec2(3.0, 1.0);
    highp float _561 = grd(param_22, param_23);
    highp vec2 param_24 = ratd;
    highp vec2 param_25 = vec2(5.0, 1.0);
    highp float _567 = grd(param_24, param_25);
    grid += vec3(_555, _561, _567);
    highp float mask = brd * vign;
    scan /= vec3(_79.sling);
    scan = pow(scan, vec3(0.5));
    scan = pow(scan, vec3(1.33333337306976318359375));
    scan = pow(scan, vec3(_79.gma));
    highp vec3 grided = (scan * grid) * 3.0;
    highp vec3 final = min(mix(grided, scan, scan), vec3(1.0)) * mask;
    FragColor = vec4(final, 1.0);
}

