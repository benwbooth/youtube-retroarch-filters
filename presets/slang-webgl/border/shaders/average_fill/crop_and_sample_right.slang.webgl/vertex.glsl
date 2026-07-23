#version 300 es

struct UBO
{
    mat4 MVP;
};

uniform UBO global;

struct Push
{
    vec4 InputSize;
    uint Rotation;
    float SAMPLE_SIZE;
    float OS_CROP_TOP;
    float OS_CROP_BOTTOM;
    float OS_CROP_LEFT;
    float OS_CROP_RIGHT;
};

uniform Push param;

layout(location = 0) in vec4 Position;
out vec2 vTexCoord;
layout(location = 1) in vec2 TexCoord;

vec4 get_rotated_crop(vec4 crop, uint rotation)
{
    switch (rotation)
    {
        case 1u:
        {
            return crop.yzwx;
        }
        case 2u:
        {
            return crop.zwxy;
        }
        case 3u:
        {
            return crop.wxyz;
        }
        default:
        {
            return crop;
        }
    }
}

vec4 get_effective_corners(vec4 crop, vec4 input_size, float sample_size)
{
    return input_size.zwzw * vec4((input_size.x - crop.w) - sample_size, crop.x, input_size.x - crop.w, input_size.y - crop.z);
}

void main()
{
    gl_Position = global.MVP * Position;
    vec4 param_1 = vec4(param.OS_CROP_TOP, param.OS_CROP_LEFT, param.OS_CROP_BOTTOM, param.OS_CROP_RIGHT);
    uint param_2 = param.Rotation;
    vec4 rotated_crop = get_rotated_crop(param_1, param_2);
    vec4 param_3 = rotated_crop;
    vec4 param_4 = param.InputSize;
    float param_5 = param.SAMPLE_SIZE;
    vec4 effective_corners = get_effective_corners(param_3, param_4, param_5);
    vTexCoord = mix(effective_corners.xy, effective_corners.zw, TexCoord);
}

