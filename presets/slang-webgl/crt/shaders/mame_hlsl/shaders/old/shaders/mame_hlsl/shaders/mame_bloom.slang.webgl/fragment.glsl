#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp float bloomtoggle;
    highp float ntscsignal;
    highp float scanlinetoggle;
    highp float chromatoggle;
    highp float distortiontoggle;
    highp float screenscale_x;
    highp float screenscale_y;
    highp float screenoffset_x;
    highp float screenoffset_y;
    highp float swapxy;
    highp float bloomblendmode;
    highp float bloomscale;
    highp float bloomoverdrive_r;
    highp float bloomoverdrive_g;
    highp float bloomoverdrive_b;
    highp float level0weight;
    highp float level1weight;
    highp float level2weight;
    highp float level3weight;
    highp float level4weight;
    highp float level5weight;
    highp float level6weight;
    highp float level7weight;
    highp float level8weight;
    highp float mask_width;
    highp float mask_height;
    highp float mask_offset_x;
    highp float mask_offset_y;
    highp float preparebloom;
    highp float shadowtilemode;
    highp float power_r;
    highp float power_g;
    highp float power_b;
    highp float floor_r;
    highp float floor_g;
    highp float floor_b;
    highp float chromamode;
    highp float conversiongain_x;
    highp float conversiongain_y;
    highp float conversiongain_z;
    highp float humbaralpha;
    highp float backcolor_r;
    highp float backcolor_g;
    highp float backcolor_b;
    highp float shadowalpha;
    highp float shadowcount_x;
    highp float shadowcount_y;
    highp float shadowuv_x;
    highp float shadowuv_y;
    highp float avalue;
    highp float bvalue;
    highp float ccvalue;
    highp float ovalue;
    highp float pvalue;
    highp float scantime;
    highp float notchhalfwidth;
    highp float yfreqresponse;
    highp float ifreqresponse;
    highp float qfreqresponse;
    highp float signaloffset;
    highp float col_red;
    highp float col_grn;
    highp float col_blu;
    highp float col_offset_x;
    highp float col_offset_y;
    highp float col_offset_z;
    highp float col_scale_x;
    highp float col_scale_y;
    highp float col_scale_z;
    highp float col_saturation;
    highp float converge_x_r;
    highp float converge_x_g;
    highp float converge_x_b;
    highp float converge_y_r;
    highp float converge_y_g;
    highp float converge_y_b;
    highp float radial_conv_x_r;
    highp float radial_conv_x_g;
    highp float radial_conv_x_b;
    highp float radial_conv_y_r;
    highp float radial_conv_y_g;
    highp float radial_conv_y_b;
    highp float scanlinealpha;
    highp float scanlinescale;
    highp float scanlineheight;
    highp float scanlinevariation;
    highp float scanlineoffset;
    highp float scanlinebrightscale;
    highp float scanlinebrightoffset;
    highp float defocus_x;
    highp float defocus_y;
    highp float deltatime;
    highp float phosphor_r;
    highp float phosphor_g;
    highp float phosphor_b;
    highp float phosphortoggle;
    highp float ygain_r;
    highp float ygain_g;
    highp float ygain_b;
    highp float chromaa_x;
    highp float chromaa_y;
    highp float chromab_x;
    highp float chromab_y;
    highp float chromac_x;
    highp float chromac_y;
    highp float distortion_amount;
    highp float cubic_distortion_amount;
    highp float distort_corner_amount;
    highp float round_corner_amount;
    highp float smooth_border_amount;
    highp float vignette_amount;
    highp float reflection_amount;
    highp float reflection_col_r;
    highp float reflection_col_g;
    highp float reflection_col_b;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OutputSize;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec2 BloomCoord;
bool NTSCSignal;
bool ScanlineToggle;
bool BloomToggle;
bool Chromaticity;
bool Distortion;
bool Passthrough;
highp vec2 ScreenScale;
bool VectorScreen;
highp vec2 ScreenOffset;
bool SwapXY;
highp float Level0Weight;
highp float Level1Weight;
highp float Level2Weight;
highp float Level3Weight;
highp float Level4Weight;
highp float Level5Weight;
highp float Level6Weight;
highp float Level7Weight;
highp float Level8Weight;
int BloomBlendMode;
highp float BloomScale;
highp vec3 BloomOverdrive;

highp float random(highp vec2 seed)
{
    highp vec2 i = vec2(23.1406917572021484375, 2.6651442050933837890625);
    return fract(cos(dot(seed, i)) * 123456.0);
}

highp vec3 GetNoiseFactor(highp vec3 n, highp float random_1)
{
    highp vec3 NoiseFactor;
    NoiseFactor.x = 1.0 + (random_1 * max(0.0, 0.25 * pow(2.71828174591064453125, (-8.0) * n.x)));
    NoiseFactor.y = 1.0 + (random_1 * max(0.0, 0.25 * pow(2.71828174591064453125, (-8.0) * n.y)));
    NoiseFactor.z = 1.0 + (random_1 * max(0.0, 0.25 * pow(2.71828174591064453125, (-8.0) * n.z)));
    return NoiseFactor;
}

void main()
{
    NTSCSignal = global.ntscsignal != 0.0;
    ScanlineToggle = global.scanlinetoggle != 0.0;
    BloomToggle = global.bloomtoggle != 0.0;
    Chromaticity = global.chromatoggle != 0.0;
    Distortion = global.distortiontoggle != 0.0;
    Passthrough = !(global.phosphortoggle != 0.0);
    ScreenScale = vec2(global.screenscale_x, global.screenscale_y);
    VectorScreen = false;
    ScreenOffset = vec2(global.screenoffset_x, global.screenoffset_y);
    SwapXY = global.swapxy != 0.0;
    Level0Weight = global.level0weight;
    Level1Weight = global.level1weight;
    Level2Weight = global.level2weight;
    Level3Weight = global.level3weight;
    Level4Weight = global.level4weight;
    Level5Weight = global.level5weight;
    Level6Weight = global.level6weight;
    Level7Weight = global.level7weight;
    Level8Weight = global.level8weight;
    BloomBlendMode = int(global.bloomblendmode);
    BloomScale = global.bloomscale;
    BloomOverdrive = vec3(global.bloomoverdrive_r, global.bloomoverdrive_g, global.bloomoverdrive_b);
    if (!BloomToggle)
    {
        FragColor = texture(Source, vTexCoord);
        return;
    }
    else
    {
        highp vec3 texel = texture(Source, vTexCoord).xyz;
        highp vec3 texelA = texture(Source, BloomCoord).xyz;
        highp vec3 texelB = texture(Source, BloomCoord).xyz;
        highp vec3 texelC = texture(Source, BloomCoord).xyz;
        highp vec3 texelD = texture(Source, BloomCoord).xyz;
        highp vec3 texelE = texture(Source, BloomCoord).xyz;
        highp vec3 texelF = texture(Source, BloomCoord).xyz;
        highp vec3 texelG = texture(Source, BloomCoord).xyz;
        highp vec3 texelH = texture(Source, BloomCoord).xyz;
        highp vec3 texelI = vec3(0.0);
        highp vec3 texelJ = vec3(0.0);
        highp vec3 texelK = vec3(0.0);
        highp vec3 texelL = vec3(0.0);
        highp vec3 texelM = vec3(0.0);
        highp vec3 texelN = vec3(0.0);
        highp vec3 texelO = vec3(0.0);
        if (VectorScreen)
        {
            texelI = texture(Source, BloomCoord).xyz;
            texelJ = texture(Source, BloomCoord).xyz;
            texelK = texture(Source, BloomCoord).xyz;
            texelL = texture(Source, BloomCoord).xyz;
            texelM = texture(Source, BloomCoord).xyz;
            texelN = texture(Source, BloomCoord).xyz;
            texelO = texture(Source, BloomCoord).xyz;
        }
        highp vec3 blend;
        if (float(BloomBlendMode) < 0.5)
        {
            highp vec3 bloom = vec3(0.0);
            texel *= Level0Weight;
            if (VectorScreen)
            {
                bloom += (texelA * Level1Weight);
                bloom += (texelB * Level2Weight);
                bloom += (texelC * Level3Weight);
                bloom += (texelD * Level4Weight);
                bloom += (texelE * Level5Weight);
                bloom += (texelF * Level6Weight);
                bloom += (texelG * Level7Weight);
                bloom += (texelH * Level8Weight);
            }
            else
            {
                bloom += (texelA * Level1Weight);
                bloom += ((texelB * (Level1Weight + Level2Weight)) * 0.5);
                bloom += (texelC * Level2Weight);
                bloom += ((texelD * (Level2Weight + Level3Weight)) * 0.5);
                bloom += (texelE * Level3Weight);
                bloom += ((texelF * (Level3Weight + Level4Weight)) * 0.5);
                bloom += (texelG * Level4Weight);
                bloom += ((texelH * (Level4Weight + Level5Weight)) * 0.5);
                bloom += (texelI * Level5Weight);
                bloom += ((texelJ * (Level5Weight + Level6Weight)) * 0.5);
                bloom += (texelK * Level6Weight);
                bloom += ((texelL * (Level6Weight + Level7Weight)) * 0.5);
                bloom += (texelM * Level7Weight);
                bloom += ((texelN * (Level7Weight + Level8Weight)) * 0.5);
                bloom += (texelO * Level8Weight);
            }
            bloom *= BloomScale;
            highp vec3 bloomOverdrive;
            bloomOverdrive.x = max(0.0, (texel.x + bloom.x) - 1.0) * BloomOverdrive.x;
            bloomOverdrive.y = max(0.0, (texel.y + bloom.y) - 1.0) * BloomOverdrive.y;
            bloomOverdrive.z = max(0.0, (texel.z + bloom.z) - 1.0) * BloomOverdrive.z;
            bloom.x += (bloomOverdrive.y * 0.5);
            bloom.x += (bloomOverdrive.z * 0.5);
            bloom.y += (bloomOverdrive.x * 0.5);
            bloom.y += (bloomOverdrive.z * 0.5);
            bloom.z += (bloomOverdrive.x * 0.5);
            bloom.z += (bloomOverdrive.y * 0.5);
            highp vec2 NoiseCoord = vTexCoord;
            highp vec2 param = NoiseCoord;
            highp vec3 param_1 = bloom;
            highp float param_2 = random(param);
            highp vec3 NoiseFactor = GetNoiseFactor(param_1, param_2);
            blend = texel + (bloom * NoiseFactor);
        }
        else
        {
            texelA = min(texel, texelA);
            texelB = min(texel, texelB);
            texelC = min(texel, texelC);
            texelD = min(texel, texelD);
            texelE = min(texel, texelE);
            texelF = min(texel, texelF);
            texelG = min(texel, texelG);
            texelH = min(texel, texelH);
            blend = texel * Level0Weight;
            blend = mix(blend, texelA, vec3(Level1Weight * BloomScale));
            blend = mix(blend, texelB, vec3(Level2Weight * BloomScale));
            blend = mix(blend, texelC, vec3(Level3Weight * BloomScale));
            blend = mix(blend, texelD, vec3(Level4Weight * BloomScale));
            blend = mix(blend, texelE, vec3(Level5Weight * BloomScale));
            blend = mix(blend, texelF, vec3(Level6Weight * BloomScale));
            blend = mix(blend, texelG, vec3(Level7Weight * BloomScale));
            blend = mix(blend, texelH, vec3(Level8Weight * BloomScale));
        }
        FragColor = vec4(blend, 1.0);
    }
}

