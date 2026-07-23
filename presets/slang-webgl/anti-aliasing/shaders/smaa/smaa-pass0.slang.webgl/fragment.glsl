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
    highp float SMAA_EDT;
    highp float SMAA_THRESHOLD;
    highp float SMAA_MAX_SEARCH_STEPS;
    highp float SMAA_MAX_SEARCH_STEPS_DIAG;
    highp float SMAA_LOCAL_CONTRAST_ADAPTATION_FACTOR;
};

uniform Push params;

uniform highp sampler2D Source;

layout(location = 0) out highp vec4 FragColor;
in highp vec2 vTexCoord;
in highp vec4 offset[3];
highp float THRESHOLD;
highp float MAX_SEARCH_STEPS;
highp float MAX_SEARCH_STEPS_DIAG;
highp float LOCAL_CONTRAST_ADAPTATION_FACTOR;

highp vec2 SMAALumaEdgeDetectionPS(highp vec2 texcoord, highp vec4 offset_1[3], highp sampler2D colorTex)
{
    highp vec2 threshold = vec2(THRESHOLD);
    highp vec3 weights = vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875);
    highp float L = dot(texture(colorTex, texcoord).xyz, weights);
    highp float Lleft = dot(texture(colorTex, offset_1[0].xy).xyz, weights);
    highp float Ltop = dot(texture(colorTex, offset_1[0].zw).xyz, weights);
    highp vec2 _95 = abs(vec2(L) - vec2(Lleft, Ltop));
    highp vec4 delta;
    delta.x = _95.x;
    delta.y = _95.y;
    highp vec2 edges = step(threshold, delta.xy);
    if (dot(edges, vec2(1.0)) == 0.0)
    {
        discard;
    }
    highp float Lright = dot(texture(colorTex, offset_1[1].xy).xyz, weights);
    highp float Lbottom = dot(texture(colorTex, offset_1[1].zw).xyz, weights);
    highp vec2 _142 = abs(vec2(L) - vec2(Lright, Lbottom));
    delta.z = _142.x;
    delta.w = _142.y;
    highp vec2 maxDelta = max(delta.xy, delta.zw);
    highp float Lleftleft = dot(texture(colorTex, offset_1[2].xy).xyz, weights);
    highp float Ltoptop = dot(texture(colorTex, offset_1[2].zw).xyz, weights);
    highp vec2 _180 = abs(vec2(Lleft, Ltop) - vec2(Lleftleft, Ltoptop));
    delta.z = _180.x;
    delta.w = _180.y;
    maxDelta = max(maxDelta, delta.zw);
    highp float finalDelta = max(maxDelta.x, maxDelta.y);
    edges *= step(vec2(finalDelta), delta.xy * LOCAL_CONTRAST_ADAPTATION_FACTOR);
    return edges;
}

highp vec2 SMAAColorEdgeDetectionPS(highp vec2 texcoord, highp vec4 offset_1[3], highp sampler2D colorTex)
{
    highp vec2 threshold = vec2(THRESHOLD);
    highp vec3 C = texture(colorTex, texcoord).xyz;
    highp vec3 Cleft = texture(colorTex, offset_1[0].xy).xyz;
    highp vec3 t = abs(C - Cleft);
    highp vec4 delta;
    delta.x = max(max(t.x, t.y), t.z);
    highp vec3 Ctop = texture(colorTex, offset_1[0].zw).xyz;
    t = abs(C - Ctop);
    delta.y = max(max(t.x, t.y), t.z);
    highp vec2 edges = step(threshold, delta.xy);
    if (dot(edges, vec2(1.0)) == 0.0)
    {
        discard;
    }
    highp vec3 Cright = texture(colorTex, offset_1[1].xy).xyz;
    t = abs(C - Cright);
    delta.z = max(max(t.x, t.y), t.z);
    highp vec3 Cbottom = texture(colorTex, offset_1[1].zw).xyz;
    t = abs(C - Cbottom);
    delta.w = max(max(t.x, t.y), t.z);
    highp vec2 maxDelta = max(delta.xy, delta.zw);
    highp vec3 Cleftleft = texture(colorTex, offset_1[2].xy).xyz;
    t = abs(Cleft - Cleftleft);
    delta.z = max(max(t.x, t.y), t.z);
    highp vec3 Ctoptop = texture(colorTex, offset_1[2].zw).xyz;
    t = abs(Ctop - Ctoptop);
    delta.w = max(max(t.x, t.y), t.z);
    maxDelta = max(maxDelta, delta.zw);
    highp float finalDelta = max(maxDelta.x, maxDelta.y);
    edges *= step(vec2(finalDelta), delta.xy * LOCAL_CONTRAST_ADAPTATION_FACTOR);
    return edges;
}

void main()
{
    THRESHOLD = params.SMAA_THRESHOLD;
    MAX_SEARCH_STEPS = params.SMAA_MAX_SEARCH_STEPS;
    MAX_SEARCH_STEPS_DIAG = params.SMAA_MAX_SEARCH_STEPS_DIAG;
    LOCAL_CONTRAST_ADAPTATION_FACTOR = params.SMAA_LOCAL_CONTRAST_ADAPTATION_FACTOR;
    if (params.SMAA_EDT == 0.0)
    {
        highp vec2 param = vTexCoord;
        highp vec4 param_1[3] = offset;
        highp vec2 _393 = SMAALumaEdgeDetectionPS(param, param_1, Source);
        FragColor = vec4(_393, 0.0, 0.0);
    }
    else
    {
        if (params.SMAA_EDT <= 1.0)
        {
            highp vec2 param_2 = vTexCoord;
            highp vec4 param_3[3] = offset;
            highp vec2 _407 = SMAAColorEdgeDetectionPS(param_2, param_3, Source);
            FragColor = vec4(_407, 0.0, 0.0);
        }
    }
}

