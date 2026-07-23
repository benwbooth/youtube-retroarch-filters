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
    highp float lut_toggle;
    highp float lut_index;
    highp float lut_chroma_adapt;
};

uniform Push params;

uniform highp sampler2D PhosphorSamplerLUT1;
uniform highp sampler2D Source;
uniform highp sampler2D PhosphorSamplerLUT5;
uniform highp sampler2D PhosphorSamplerLUT6;
uniform highp sampler2D PhosphorSamplerLUT2;
uniform highp sampler2D PhosphorSamplerLUT3;
uniform highp sampler2D PhosphorSamplerLUT4;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;

void main()
{
    highp vec2 LUT_Size = vec2(textureSize(PhosphorSamplerLUT1, 0));
    highp vec3 imgColor = texture(Source, vTexCoord).xyz;
    bool _44 = params.lut_toggle > 2.5;
    bool _52;
    if (_44)
    {
        _52 = params.lut_index > 1.5;
    }
    else
    {
        _52 = _44;
    }
    bool _60;
    if (_52)
    {
        _60 = params.lut_chroma_adapt > 0.5;
    }
    else
    {
        _60 = _52;
    }
    bool doChromaAdapt = _60;
    if (!doChromaAdapt)
    {
        highp float Wx;
        highp float Wy;
        if (params.lut_index < 0.5)
        {
            Wx = 0.3126614093780517578125;
            Wy = 0.3289588987827301025390625;
        }
        else
        {
            if (params.lut_index < 1.5)
            {
                Wx = 0.310000002384185791015625;
                Wy = 0.3160000145435333251953125;
            }
            else
            {
                Wx = 0.2809999883174896240234375;
                Wy = 0.31099998950958251953125;
            }
        }
        highp vec3 d65 = vec3(0.950457394123077392578125, 1.0, 1.089436054229736328125);
        highp vec3 c = vec3(Wx, Wy, (1.0 - Wx) - Wy) / vec3(Wy);
        highp mat3 primaries;
        if (params.lut_toggle < 0.5)
        {
            primaries = mat3(vec3(0.63999998569488525390625, 0.300000011920928955078125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.100000001490116119384765625, 0.790000021457672119140625));
        }
        else
        {
            if (params.lut_toggle < 1.5)
            {
                primaries = mat3(vec3(0.647000014781951904296875, 0.282000005245208740234375, 0.14720000326633453369140625), vec3(0.342999994754791259765625, 0.62000000476837158203125, 0.06419999897480010986328125), vec3(0.00999999977648258209228515625, 0.097999997437000274658203125, 0.788600027561187744140625));
            }
            else
            {
                if (params.lut_toggle < 2.5)
                {
                    primaries = mat3(vec3(0.666100025177001953125, 0.3134000003337860107421875, 0.14720000326633453369140625), vec3(0.332899987697601318359375, 0.630999982357025146484375, 0.06419999897480010986328125), vec3(0.001000000047497451305389404296875, 0.0555999986827373504638671875, 0.788600027561187744140625));
                }
                else
                {
                    if (params.lut_toggle < 3.5)
                    {
                        primaries = mat3(vec3(0.625, 0.2800000011920928955078125, 0.15199999511241912841796875), vec3(0.3499999940395355224609375, 0.605000019073486328125, 0.061999998986721038818359375), vec3(0.02500000037252902984619140625, 0.115000002086162567138671875, 0.7860000133514404296875));
                    }
                    else
                    {
                        primaries = mat3(vec3(0.620999991893768310546875, 0.2809999883174896240234375, 0.15199999511241912841796875), vec3(0.3300000131130218505859375, 0.606000006198883056640625, 0.0670000016689300537109375), vec3(0.0489999987185001373291015625, 0.112999998033046722412109375, 0.78100001811981201171875));
                    }
                }
            }
        }
        highp mat3 unbalanced = mat3(vec3(primaries[0].x / primaries[1].x, 1.0, primaries[2].x / primaries[1].x), vec3(primaries[0].y / primaries[1].y, 1.0, primaries[2].y / primaries[1].y), vec3(primaries[0].z / primaries[1].z, 1.0, primaries[2].z / primaries[1].z));
        highp mat3 unbInv = inverse(unbalanced);
        highp vec3 d65NormConsts = unbInv * d65;
        highp vec3 cNormConsts = unbInv * c;
        highp vec3 normConsts = cNormConsts / d65NormConsts;
        normConsts /= vec3(max(normConsts.x, max(normConsts.y, normConsts.z)));
        imgColor *= normConsts;
    }
    if (params.lut_toggle < 0.5)
    {
        FragColor = vec4(imgColor, 1.0);
        return;
    }
    highp vec3 temp = imgColor * vec3(LUT_Size.y - 1.0);
    highp vec3 floors = floor(imgColor * vec3(LUT_Size.y - 1.0));
    highp vec3 ceils = ceil(imgColor * vec3(LUT_Size.y - 1.0));
    highp vec3 weights = clamp(temp - floors, vec3(0.0), vec3(1.0));
    floors += vec3(0.4999000132083892822265625, 0.4999000132083892822265625, 0.0);
    ceils += vec3(0.4999000132083892822265625, 0.4999000132083892822265625, 0.0);
    floors /= vec3(LUT_Size.y * LUT_Size.y, LUT_Size.y, LUT_Size.y);
    ceils /= vec3(LUT_Size.y * LUT_Size.y, LUT_Size.y, LUT_Size.y);
    highp vec3 RfGfBf;
    highp vec3 RfGfBc;
    highp vec3 RfGcBf;
    highp vec3 RfGcBc;
    highp vec3 RcGfBf;
    highp vec3 RcGfBc;
    highp vec3 RcGcBf;
    highp vec3 RcGcBc;
    if (doChromaAdapt)
    {
        if (params.lut_toggle < 3.5)
        {
            RfGfBf = texture(PhosphorSamplerLUT5, vec2(floors.z + floors.x, floors.y)).xyz;
            RfGfBc = texture(PhosphorSamplerLUT5, vec2(ceils.z + floors.x, floors.y)).xyz;
            RfGcBf = texture(PhosphorSamplerLUT5, vec2(floors.z + floors.x, ceils.y)).xyz;
            RfGcBc = texture(PhosphorSamplerLUT5, vec2(ceils.z + floors.x, ceils.y)).xyz;
            RcGfBf = texture(PhosphorSamplerLUT5, vec2(floors.z + ceils.x, floors.y)).xyz;
            RcGfBc = texture(PhosphorSamplerLUT5, vec2(ceils.z + ceils.x, floors.y)).xyz;
            RcGcBf = texture(PhosphorSamplerLUT5, vec2(floors.z + ceils.x, ceils.y)).xyz;
            RcGcBc = texture(PhosphorSamplerLUT5, vec2(ceils.z + ceils.x, ceils.y)).xyz;
        }
        else
        {
            RfGfBf = texture(PhosphorSamplerLUT6, vec2(floors.z + floors.x, floors.y)).xyz;
            RfGfBc = texture(PhosphorSamplerLUT6, vec2(ceils.z + floors.x, floors.y)).xyz;
            RfGcBf = texture(PhosphorSamplerLUT6, vec2(floors.z + floors.x, ceils.y)).xyz;
            RfGcBc = texture(PhosphorSamplerLUT6, vec2(ceils.z + floors.x, ceils.y)).xyz;
            RcGfBf = texture(PhosphorSamplerLUT6, vec2(floors.z + ceils.x, floors.y)).xyz;
            RcGfBc = texture(PhosphorSamplerLUT6, vec2(ceils.z + ceils.x, floors.y)).xyz;
            RcGcBf = texture(PhosphorSamplerLUT6, vec2(floors.z + ceils.x, ceils.y)).xyz;
            RcGcBc = texture(PhosphorSamplerLUT6, vec2(ceils.z + ceils.x, ceils.y)).xyz;
        }
    }
    else
    {
        if (params.lut_toggle < 1.5)
        {
            RfGfBf = texture(PhosphorSamplerLUT1, vec2(floors.z + floors.x, floors.y)).xyz;
            RfGfBc = texture(PhosphorSamplerLUT1, vec2(ceils.z + floors.x, floors.y)).xyz;
            RfGcBf = texture(PhosphorSamplerLUT1, vec2(floors.z + floors.x, ceils.y)).xyz;
            RfGcBc = texture(PhosphorSamplerLUT1, vec2(ceils.z + floors.x, ceils.y)).xyz;
            RcGfBf = texture(PhosphorSamplerLUT1, vec2(floors.z + ceils.x, floors.y)).xyz;
            RcGfBc = texture(PhosphorSamplerLUT1, vec2(ceils.z + ceils.x, floors.y)).xyz;
            RcGcBf = texture(PhosphorSamplerLUT1, vec2(floors.z + ceils.x, ceils.y)).xyz;
            RcGcBc = texture(PhosphorSamplerLUT1, vec2(ceils.z + ceils.x, ceils.y)).xyz;
        }
        else
        {
            if (params.lut_toggle < 2.5)
            {
                RfGfBf = texture(PhosphorSamplerLUT2, vec2(floors.z + floors.x, floors.y)).xyz;
                RfGfBc = texture(PhosphorSamplerLUT2, vec2(ceils.z + floors.x, floors.y)).xyz;
                RfGcBf = texture(PhosphorSamplerLUT2, vec2(floors.z + floors.x, ceils.y)).xyz;
                RfGcBc = texture(PhosphorSamplerLUT2, vec2(ceils.z + floors.x, ceils.y)).xyz;
                RcGfBf = texture(PhosphorSamplerLUT2, vec2(floors.z + ceils.x, floors.y)).xyz;
                RcGfBc = texture(PhosphorSamplerLUT2, vec2(ceils.z + ceils.x, floors.y)).xyz;
                RcGcBf = texture(PhosphorSamplerLUT2, vec2(floors.z + ceils.x, ceils.y)).xyz;
                RcGcBc = texture(PhosphorSamplerLUT2, vec2(ceils.z + ceils.x, ceils.y)).xyz;
            }
            else
            {
                if (params.lut_toggle < 3.5)
                {
                    RfGfBf = texture(PhosphorSamplerLUT3, vec2(floors.z + floors.x, floors.y)).xyz;
                    RfGfBc = texture(PhosphorSamplerLUT3, vec2(ceils.z + floors.x, floors.y)).xyz;
                    RfGcBf = texture(PhosphorSamplerLUT3, vec2(floors.z + floors.x, ceils.y)).xyz;
                    RfGcBc = texture(PhosphorSamplerLUT3, vec2(ceils.z + floors.x, ceils.y)).xyz;
                    RcGfBf = texture(PhosphorSamplerLUT3, vec2(floors.z + ceils.x, floors.y)).xyz;
                    RcGfBc = texture(PhosphorSamplerLUT3, vec2(ceils.z + ceils.x, floors.y)).xyz;
                    RcGcBf = texture(PhosphorSamplerLUT3, vec2(floors.z + ceils.x, ceils.y)).xyz;
                    RcGcBc = texture(PhosphorSamplerLUT3, vec2(ceils.z + ceils.x, ceils.y)).xyz;
                }
                else
                {
                    RfGfBf = texture(PhosphorSamplerLUT4, vec2(floors.z + floors.x, floors.y)).xyz;
                    RfGfBc = texture(PhosphorSamplerLUT4, vec2(ceils.z + floors.x, floors.y)).xyz;
                    RfGcBf = texture(PhosphorSamplerLUT4, vec2(floors.z + floors.x, ceils.y)).xyz;
                    RfGcBc = texture(PhosphorSamplerLUT4, vec2(ceils.z + floors.x, ceils.y)).xyz;
                    RcGfBf = texture(PhosphorSamplerLUT4, vec2(floors.z + ceils.x, floors.y)).xyz;
                    RcGfBc = texture(PhosphorSamplerLUT4, vec2(ceils.z + ceils.x, floors.y)).xyz;
                    RcGcBf = texture(PhosphorSamplerLUT4, vec2(floors.z + ceils.x, ceils.y)).xyz;
                    RcGcBc = texture(PhosphorSamplerLUT4, vec2(ceils.z + ceils.x, ceils.y)).xyz;
                }
            }
        }
    }
    highp vec3 RfGf = clamp(mix(RfGfBf, RfGfBc, vec3(weights.z)), vec3(0.0), vec3(1.0));
    highp vec3 RfGc = clamp(mix(RfGcBf, RfGcBc, vec3(weights.z)), vec3(0.0), vec3(1.0));
    highp vec3 RcGf = clamp(mix(RcGfBf, RcGfBc, vec3(weights.z)), vec3(0.0), vec3(1.0));
    highp vec3 RcGc = clamp(mix(RcGcBf, RcGcBc, vec3(weights.z)), vec3(0.0), vec3(1.0));
    highp vec3 Rf = clamp(mix(RfGf, RfGc, vec3(weights.y)), vec3(0.0), vec3(1.0));
    highp vec3 Rc = clamp(mix(RcGf, RcGc, vec3(weights.y)), vec3(0.0), vec3(1.0));
    highp vec3 finalcolor = clamp(mix(Rf, Rc, vec3(weights.x)), vec3(0.0), vec3(1.0));
    FragColor = vec4(finalcolor, 1.0);
}

