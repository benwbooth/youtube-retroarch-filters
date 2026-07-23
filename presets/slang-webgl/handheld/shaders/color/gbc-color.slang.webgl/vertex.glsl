#version 300 es

struct UBO
{
    mat4 MVP;
    vec4 OutputSize;
    vec4 OriginalSize;
    vec4 SourceSize;
    float mode;
};

uniform UBO global;

struct Push
{
    float lighten_screen;
};

uniform Push params;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;
out mat4 profile;
int color_mode;

void main()
{
    color_mode = int(global.mode);
    gl_Position = global.MVP * Position;
    vTexCoord = TexCoord;
    if (color_mode == 1)
    {
        profile = mat4(vec4(0.9049999713897705078125, 0.100000001490116119384765625, 0.1574999988079071044921875, 0.0), vec4(0.194999992847442626953125, 0.64999997615814208984375, 0.14249999821186065673828125, 0.0), vec4(-0.100000001490116119384765625, 0.25, 0.699999988079071044921875, 0.0), vec4(0.0, 0.0, 0.0, 0.910000026226043701171875));
    }
    else
    {
        if (color_mode == 2)
        {
            profile = mat4(vec4(0.7599999904632568359375, 0.125, 0.1599999964237213134765625, 0.0), vec4(0.2700000107288360595703125, 0.637499988079071044921875, 0.180000007152557373046875, 0.0), vec4(-0.02999999932944774627685546875, 0.23749999701976776123046875, 0.660000026226043701171875, 0.0), vec4(0.0, 0.0, 0.0, 0.9700000286102294921875));
        }
        else
        {
            if (color_mode == 3)
            {
                profile = mat4(vec4(0.61000001430511474609375, 0.1550000011920928955078125, 0.1599999964237213134765625, 0.0), vec4(0.3449999988079071044921875, 0.6150000095367431640625, 0.1875, 0.0), vec4(0.04500000178813934326171875, 0.23000000417232513427734375, 0.652499973773956298828125, 0.0), vec4(0.0, 0.0, 0.0, 1.0));
            }
        }
    }
}

