#version 300 es
precision highp float;
precision highp int;

const vec2 _606[64] = vec2[](vec2(-0.61339199542999267578125, 0.6174809932708740234375), vec2(0.1700190007686614990234375, -0.0402540005743503570556640625), vec2(-0.2994169890880584716796875, 0.791925013065338134765625), vec2(0.645680010318756103515625, 0.4932099878787994384765625), vec2(-0.651784002780914306640625, 0.717886984348297119140625), vec2(0.4210030138492584228515625, 0.02707000076770782470703125), vec2(-0.8171939849853515625, -0.2710959911346435546875), vec2(-0.7053740024566650390625, -0.66820299625396728515625), vec2(0.977050006389617919921875, -0.108615003526210784912109375), vec2(0.06332600116729736328125, 0.1423690021038055419921875), vec2(0.20352800190448760986328125, 0.2143310010433197021484375), vec2(-0.66753101348876953125, 0.3260900080204010009765625), vec2(-0.098421998322010040283203125, -0.2957549989223480224609375), vec2(-0.885922014713287353515625, 0.21536900103092193603515625), vec2(0.566636979579925537109375, 0.605212986469268798828125), vec2(0.03976599872112274169921875, -0.3961000144481658935546875), vec2(0.751945972442626953125, 0.4533520042896270751953125), vec2(0.078707002103328704833984375, -0.715322971343994140625), vec2(-0.0758379995822906494140625, -0.529344022274017333984375), vec2(0.724479019641876220703125, -0.580797970294952392578125), vec2(0.2229990065097808837890625, -0.2151249945163726806640625), vec2(-0.46757400035858154296875, -0.405438005924224853515625), vec2(-0.24826799333095550537109375, -0.814752995967864990234375), vec2(0.35441100597381591796875, -0.88757002353668212890625), vec2(0.17581699788570404052734375, 0.382366001605987548828125), vec2(0.487471997737884521484375, -0.063082002103328704833984375), vec2(-0.08407799899578094482421875, 0.89831197261810302734375), vec2(0.48887598514556884765625, -0.783441007137298583984375), vec2(0.470016002655029296875, 0.217932999134063720703125), vec2(-0.69688999652862548828125, -0.54979097843170166015625), vec2(-0.14969299733638763427734375, 0.605762004852294921875), vec2(0.0342109985649585723876953125, 0.979979991912841796875), vec2(0.503098011016845703125, -0.308878004550933837890625), vec2(-0.01620499975979328155517578125, -0.872920989990234375), vec2(0.3857840001583099365234375, -0.393902003765106201171875), vec2(-0.14688600599765777587890625, -0.85924899578094482421875), vec2(0.64336097240447998046875, 0.1640979945659637451171875), vec2(0.634388029575347900390625, -0.049470998346805572509765625), vec2(-0.688893973827362060546875, 0.007842999882996082305908203125), vec2(0.4640339910984039306640625, -0.18881799280643463134765625), vec2(-0.4408400058746337890625, 0.13748599588871002197265625), vec2(0.36448299884796142578125, 0.511704027652740478515625), vec2(0.034028001129627227783203125, 0.3259679973125457763671875), vec2(0.0990940034389495849609375, -0.3080230057239532470703125), vec2(0.693960011005401611328125, -0.3662529885768890380859375), vec2(0.678884029388427734375, -0.20468799769878387451171875), vec2(0.001800999976694583892822265625, 0.780327975749969482421875), vec2(0.14517700672149658203125, -0.898984014987945556640625), vec2(0.0626550018787384033203125, -0.611865997314453125), vec2(0.3152259886264801025390625, -0.604296982288360595703125), vec2(-0.780144989490509033203125, 0.48625099658966064453125), vec2(-0.37186801433563232421875, 0.8821380138397216796875), vec2(0.20047600567340850830078125, 0.494430005550384521484375), vec2(-0.4945519864559173583984375, -0.71105098724365234375), vec2(0.61247599124908447265625, 0.705251991748809814453125), vec2(-0.57884502410888671875, -0.768791973590850830078125), vec2(-0.7724540233612060546875, -0.0909759998321533203125), vec2(0.504440009593963623046875, 0.3722949922084808349609375), vec2(0.1557359993457794189453125, 0.065157003700733184814453125), vec2(0.391521990299224853515625, 0.849605023860931396484375), vec2(-0.6201059818267822265625, -0.3281039893627166748046875), vec2(0.789238989353179931640625, -0.4199649989604949951171875), vec2(-0.54539597034454345703125, 0.53813302516937255859375), vec2(-0.17856399714946746826171875, -0.596056997776031494140625));

struct UBO
{
    highp mat4 MVP;
    highp vec4 OriginalSize;
    highp float cb_first_start;
    highp float cb_last_start;
    highp float cb_phase_inc;
    highp float cb_samples;
    highp float horz_track_scale;
    highp float minlum;
    highp float colorpower;
    highp float composite;
    highp float sig_pad;
    highp float ghost_vis;
    highp float ghost_dist;
    highp float ghost_spread;
    highp float noise_strength;
    highp float tint;
    highp float cat_sat;
    highp float cat_bright;
    highp float cat_white_lvl;
    highp float cat_black_lvl;
    highp float temp_artifact_blend;
    highp float blurStrength;
    highp float stepSize;
    highp float persistence;
    highp float scan_intens;
    highp float diffusion;
    highp float mask_intens;
    highp float mask_depth;
    highp float cat_mask_picker;
    highp float mask_scale;
    highp float anim_noise;
    highp float div0;
    highp float div1;
    highp float div2;
    highp float div3;
};

uniform UBO global;

struct Push
{
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    uint FrameCount;
    highp vec4 FinalViewportSize;
    highp float warpX;
    highp float warpY;
    highp float corner;
    highp float noise_seed;
};

uniform Push params;

uniform highp sampler2D g_maskTexture;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float animate;
highp vec2 g_viewScale;
highp vec2 g_overscanScale;
highp vec2 g_overscanOffset;
highp vec2 g_distortion;
highp vec2 g_maskDistortion;
highp vec2 g_maskScale;
highp float g_aspect;
highp float g_roundedCornerSize;

highp vec2 ApproxAtan2(inout highp vec2 x, highp vec2 y)
{
    x /= y;
    highp vec2 x2 = x * x;
    return x * (vec2(1.0) + (x2 * ((x2 * 0.20000000298023223876953125) - vec2(0.3333333432674407958984375))));
}

highp vec2 DistortCRTCoordinates(highp vec2 texCoord, inout highp vec2 distortion)
{
    bool _102 = distortion.x == 0.0;
    bool _109;
    if (_102)
    {
        _109 = distortion.y == 0.0;
    }
    else
    {
        _109 = _102;
    }
    if (_109)
    {
        return texCoord;
    }
    distortion = max(vec2(9.9999997473787516355514526367188e-05), distortion);
    highp vec3 ray = vec3(texCoord * distortion, -2.0);
    highp float rayLenSq = dot(ray, ray);
    highp float b = 4.0 / rayLenSq;
    highp float c = 3.0 / rayLenSq;
    highp float t = b - sqrt(max(0.0, (b * b) - c));
    highp vec2 param = ray.xy * t;
    highp vec2 param_1 = vec2(2.0) + (ray.zz * t);
    highp vec2 _164 = ApproxAtan2(param, param_1);
    highp vec2 uv = _164;
    highp vec3 maxRayDiagonal = vec3(distortion, -2.0);
    highp vec2 maxRayLenSq = vec2(dot(maxRayDiagonal.xz, maxRayDiagonal.xz), dot(maxRayDiagonal.yz, maxRayDiagonal.yz));
    highp vec2 maxB = vec2(4.0) / maxRayLenSq;
    highp vec2 maxC = vec2(3.0) / maxRayLenSq;
    highp vec2 maxT = maxB - sqrt(max(vec2(0.0), (maxB * maxB) - maxC));
    highp vec2 param_2 = maxRayDiagonal.xy * maxT;
    highp vec2 param_3 = vec2(2.0) + (maxRayDiagonal.zz * maxT);
    highp vec2 _213 = ApproxAtan2(param_2, param_3);
    highp vec2 maxUV = _213;
    return uv / maxUV;
}

highp float Noise2D(highp vec2 coord, highp float iseed)
{
    highp float fseed = fract(iseed / 10000.0);
    highp float angle = fract(distance(coord, (vec2(fseed + 0.300000011920928955078125, 0.100000001490116119384765625) + vec2(1.0)) * 1000.0));
    return fract(tan(angle) * distance(coord, (vec2(fseed + 0.100000001490116119384765625, fseed + 0.20000000298023223876953125) - vec2(2.0)) * 1000.0));
}

void main()
{
    animate = 1.0 + (mod(float(params.FrameCount), 46375.0) * global.anim_noise);
    g_viewScale = vec2(1.0);
    g_overscanScale = vec2(1.0);
    g_overscanOffset = vec2(0.0);
    g_distortion = vec2(params.warpX, params.warpY);
    g_maskDistortion = vec2(0.0);
    g_maskScale = vec2(global.mask_scale);
    g_aspect = 1.0;
    g_roundedCornerSize = params.corner;
    uvec2 pixelCoord8k = uvec2(round(vTexCoord * vec2(7680.0, 4320.0)));
    highp vec2 scaledTexCoord = ((vTexCoord * 2.0) - vec2(1.0)) * g_viewScale;
    highp vec2 param = scaledTexCoord;
    highp vec2 param_1 = g_distortion;
    highp vec2 _277 = DistortCRTCoordinates(param, param_1);
    highp vec2 t = _277;
    highp vec2 param_2 = t;
    highp vec2 param_3 = g_maskDistortion.yx;
    highp vec2 _284 = DistortCRTCoordinates(param_2, param_3);
    highp vec2 maskT = _284;
    t = (t * g_overscanScale) + (g_overscanOffset * 2.0);
    highp vec2 sq = vec2(g_aspect, 1.0) / vec2(max(1.0, g_aspect));
    highp vec2 upperQuadrantT = abs(maskT);
    highp vec2 q = ((upperQuadrantT * sq) - sq) + vec2(g_roundedCornerSize);
    highp float edgeDist = (min(max(q.x, q.y), 0.0) + length(max(q, vec2(0.0)))) - g_roundedCornerSize;
    highp float maskAlpha = 1.0 - smoothstep(-length(dFdx(maskT) + dFdy(maskT)), 0.0, edgeDist);
    if (max(abs(scaledTexCoord.x), abs(scaledTexCoord.y)) > 1.10000002384185791015625)
    {
        maskAlpha = 0.0;
    }
    highp vec2 param_4 = t * 1000.0;
    highp float param_5 = 10.0 * animate;
    highp float angle = Noise2D(param_4, param_5) * 6.283185482025146484375;
    highp vec2 rotX = vec2(sin(angle), cos(angle)) * 1.414000034332275390625;
    highp vec2 rotY = vec2(-rotX.y, rotX.x);
    highp vec2 dxT = vec2(dot(rotX, dFdx(t)), dot(rotY, dFdx(t)));
    highp vec2 dyT = vec2(dot(rotX, dFdy(t)), dot(rotY, dFdy(t)));
    highp vec3 color = vec3(0.0);
    for (int i = 0; i < 64; i++)
    {
        color += texture(g_maskTexture, ((((t + (dxT * _606[i].x)) + (dyT * _606[i].y)) * 0.5) * 1.0) + vec2(0.5), -2.0).xyz;
    }
    color /= vec3(64.0);
    FragColor = vec4(color, maskAlpha);
}

