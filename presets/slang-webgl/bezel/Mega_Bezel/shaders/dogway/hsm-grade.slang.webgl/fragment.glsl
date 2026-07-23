#version 300 es
precision highp float;
precision highp int;

struct UBO
{
    highp mat4 MVP;
    highp vec4 SourceSize;
    highp vec4 OriginalSize;
    highp vec4 OriginalFeedbackSize;
    highp vec4 OutputSize;
    highp vec4 FinalViewportSize;
    highp vec4 DerezedPassSize;
    int FrameDirection;
    uint FrameCount;
    highp float HSM_RESOLUTION_DEBUG_ON;
    highp float HSM_SINDEN_BORDER_ON;
    highp float HSM_SINDEN_BORDER_OPACITY;
    highp float HSM_SINDEN_BORDER_BRIGHTNESS;
    highp float HSM_SINDEN_AMBIENT_LIGHTING;
    highp float HSM_SINDEN_BORDER_THICKNESS;
    highp float HSM_SINDEN_BORDER_EMPTY_TUBE_COMPENSATION;
    highp float HSM_CACHE_GRAPHICS_ON;
    highp float HSM_CACHE_UPDATE_INDICATOR_MODE;
    highp float HSM_GLOBAL_GRAPHICS_BRIGHTNESS;
    highp float HSM_STATIC_LAYERS_GAMMA;
    highp float HSM_AMBIENT_LIGHTING_OPACITY;
    highp float HSM_AMBIENT1_OPACITY;
    highp float HSM_AMBIENT2_OPACITY;
    highp float HSM_AMBIENT_LIGHTING_SWAP_IMAGE_MODE;
    highp float HSM_AMBIENT1_HUE;
    highp float HSM_AMBIENT1_SATURATION;
    highp float HSM_AMBIENT1_VALUE;
    highp float HSM_AMBIENT1_CONTRAST;
    highp float HSM_AMBIENT1_SCALE_KEEP_ASPECT;
    highp float HSM_AMBIENT1_SCALE_INHERIT_MODE;
    highp float HSM_AMBIENT1_SCALE;
    highp float HSM_AMBIENT1_SCALE_X;
    highp float HSM_AMBIENT1_ROTATE;
    highp float HSM_AMBIENT1_MIRROR_HORZ;
    highp float HSM_AMBIENT1_POS_INHERIT_MODE;
    highp float HSM_AMBIENT1_POSITION_X;
    highp float HSM_AMBIENT1_POSITION_Y;
    highp float HSM_AMBIENT1_DITHERING_SAMPLES;
    highp float HSM_AMBIENT2_HUE;
    highp float HSM_AMBIENT2_SATURATION;
    highp float HSM_AMBIENT2_VALUE;
    highp float HSM_AMBIENT2_CONTRAST;
    highp float HSM_AMBIENT2_SCALE_KEEP_ASPECT;
    highp float HSM_AMBIENT2_SCALE_INHERIT_MODE;
    highp float HSM_AMBIENT2_SCALE;
    highp float HSM_AMBIENT2_SCALE_X;
    highp float HSM_AMBIENT2_ROTATE;
    highp float HSM_AMBIENT2_MIRROR_HORZ;
    highp float HSM_AMBIENT2_POS_INHERIT_MODE;
    highp float HSM_AMBIENT2_POSITION_X;
    highp float HSM_AMBIENT2_POSITION_Y;
    highp float HSM_VIEWPORT_ZOOM;
    highp float HSM_VIEWPORT_POSITION_X;
    highp float HSM_VIEWPORT_POSITION_Y;
    highp float HSM_VIEWPORT_ZOOM_MASK;
    highp float HSM_FLIP_VIEWPORT_VERTICAL;
    highp float HSM_FLIP_VIEWPORT_HORIZONTAL;
    highp float HSM_FLIP_CORE_VERTICAL;
    highp float HSM_FLIP_CORE_HORIZONTAL;
    highp float HSM_ROTATE_CORE_IMAGE;
    highp float HSM_ASPECT_RATIO_ORIENTATION;
    highp float HSM_ASPECT_RATIO_MODE;
    highp float HSM_ASPECT_RATIO_EXPLICIT;
    highp float HSM_INT_SCALE_MODE;
    highp float HSM_INT_SCALE_MULTIPLE_OFFSET;
    highp float HSM_INT_SCALE_MULTIPLE_OFFSET_LONG;
    highp float HSM_INT_SCALE_MAX_HEIGHT;
    highp float HSM_VERTICAL_PRESET;
    highp float HSM_NON_INTEGER_SCALE;
    highp float HSM_USE_PHYSICAL_SIZE_FOR_NON_INTEGER;
    highp float HSM_PHYSICAL_MONITOR_ASPECT_RATIO;
    highp float HSM_PHYSICAL_MONITOR_DIAGONAL_SIZE;
    highp float HSM_PHYSICAL_SIM_TUBE_DIAGONAL_SIZE;
    highp float HSM_USE_IMAGE_FOR_PLACEMENT;
    highp float HSM_PLACEMENT_IMAGE_USE_HORIZONTAL;
    highp float HSM_PLACEMENT_IMAGE_MODE;
    highp float HSM_NON_INTEGER_SCALE_OFFSET;
    highp float HSM_USE_SNAP_TO_CLOSEST_INT_SCALE;
    highp float HSM_SNAP_TO_CLOSEST_INT_SCALE_TOLERANCE;
    highp float HSM_SCREEN_POSITION_X;
    highp float HSM_SCREEN_POSITION_Y;
    highp float HSM_CROP_MODE;
    highp float HSM_CROP_PERCENT_ZOOM;
    highp float HSM_CROP_PERCENT_TOP;
    highp float HSM_CROP_PERCENT_BOTTOM;
    highp float HSM_CROP_PERCENT_LEFT;
    highp float HSM_CROP_PERCENT_RIGHT;
    highp float HSM_CROP_BLACK_THRESHOLD;
    highp float HSM_SCANLINE_DIRECTION;
    highp float HSM_CORE_RES_SAMPLING_MULT_SCANLINE_DIR;
    highp float HSM_DOWNSAMPLE_BLUR_SCANLINE_DIR;
    highp float HSM_CORE_RES_SAMPLING_MULT_OPPOSITE_DIR;
    highp float HSM_DOWNSAMPLE_BLUR_OPPOSITE_DIR;
    highp float HSM_CORE_RES_SAMPLING_SHIFT_OPPOSITE_DIR;
    highp float HSM_INTERLACE_TRIGGER_RES;
    highp float HSM_INTERLACE_MODE;
    highp float HSM_INTERLACE_EFFECT_SMOOTHNESS_INTERS;
    highp float HSM_INTERLACE_SCANLINE_EFFECT;
    highp float iscans;
    highp float vga_mode;
    highp float hiscan;
    highp float HSM_FAKE_SCANLINE_MODE;
    highp float HSM_FAKE_SCANLINE_OPACITY;
    highp float HSM_FAKE_SCANLINE_RES_MODE;
    highp float HSM_FAKE_SCANLINE_RES;
    highp float HSM_FAKE_SCANLINE_INT_SCALE;
    highp float HSM_FAKE_SCANLINE_ROLL;
    highp float HSM_FAKE_SCANLINE_CURVATURE;
    highp float HSM_FAKE_SCANLINE_BRIGHTNESS_CUTOFF;
    highp float HSM_DUALSCREEN_MODE;
    highp float HSM_DUALSCREEN_CORE_IMAGE_SPLIT_MODE;
    highp float HSM_DUALSCREEN_CORE_IMAGE_SWAP_SCREENS;
    highp float HSM_DUALSCREEN_CORE_IMAGE_SPLIT_OFFSET;
    highp float HSM_DUALSCREEN_VIEWPORT_SPLIT_LOCATION;
    highp float HSM_DUALSCREEN_SHIFT_POSITION_WITH_SCALE;
    highp float HSM_DUALSCREEN_POSITION_OFFSET_BETWEEN_SCREENS;
    highp float HSM_2ND_SCREEN_ASPECT_RATIO_MODE;
    highp float HSM_2ND_SCREEN_INDEPENDENT_SCALE;
    highp float HSM_2ND_SCREEN_SCALE_OFFSET;
    highp float HSM_2ND_SCREEN_POS_X;
    highp float HSM_2ND_SCREEN_POS_Y;
    highp float HSM_2ND_SCREEN_CROP_PERCENT_ZOOM;
    highp float HSM_2ND_SCREEN_CROP_PERCENT_TOP;
    highp float HSM_2ND_SCREEN_CROP_PERCENT_BOTTOM;
    highp float HSM_2ND_SCREEN_CROP_PERCENT_LEFT;
    highp float HSM_2ND_SCREEN_CROP_PERCENT_RIGHT;
    highp float HSM_CURVATURE_MODE;
    highp float HSM_CURVATURE_2D_SCALE_LONG_AXIS;
    highp float HSM_CURVATURE_2D_SCALE_SHORT_AXIS;
    highp float HSM_CURVATURE_3D_RADIUS;
    highp float HSM_CURVATURE_3D_VIEW_DIST;
    highp float HSM_CURVATURE_3D_TILT_ANGLE_X;
    highp float HSM_CURVATURE_3D_TILT_ANGLE_Y;
    highp float HSM_CRT_CURVATURE_SCALE;
    highp float HSM_SIGNAL_NOISE_ON;
    highp float HSM_SIGNAL_NOISE_AMOUNT;
    highp float HSM_SIGNAL_NOISE_BLACK_LEVEL;
    highp float HSM_SIGNAL_NOISE_SIZE_MODE;
    highp float HSM_SIGNAL_NOISE_SIZE_MULT;
    highp float HSM_SIGNAL_NOISE_TYPE;
    highp float HSM_ANTI_FLICKER_ON;
    highp float HSM_ANTI_FLICKER_THRESHOLD;
    highp float HSM_AB_COMPARE_SHOW_MODE;
    highp float HSM_AB_COMPARE_AREA;
    highp float HSM_AB_COMPARE_FREEZE_CRT_TUBE;
    highp float HSM_AB_COMPARE_FREEZE_GRAPHICS;
    highp float HSM_AB_COMPARE_SPLIT_AREA;
    highp float HSM_AB_COMPARE_SPLIT_POSITION;
    highp float HSM_SHOW_PASS_INDEX;
    highp float HSM_SHOW_PASS_ALPHA;
    highp float HSM_SHOW_PASS_APPLY_SCREEN_COORD;
    highp float HSM_SCREEN_VIGNETTE_ON;
    highp float HSM_SCREEN_VIGNETTE_DUALSCREEN_VIS_MODE;
    highp float HSM_SCREEN_VIGNETTE_STRENGTH;
    highp float HSM_SCREEN_VIGNETTE_POWER;
    highp float HSM_SCREEN_VIGNETTE_IN_REFLECTION;
    highp float HSM_MONOCHROME_MODE;
    highp float HSM_MONOCHROME_BRIGHTNESS;
    highp float HSM_MONOCHROME_GAMMA;
    highp float HSM_MONOCHROME_HUE_OFFSET;
    highp float HSM_MONOCHROME_SATURATION;
    highp float HSM_MONOCHROME_DUALSCREEN_VIS_MODE;
    highp float HSM_SCREEN_REFLECTION_SCALE;
    highp float HSM_SCREEN_REFLECTION_POS_X;
    highp float HSM_SCREEN_REFLECTION_POS_Y;
    highp float HSM_TUBE_DIFFUSE_MODE;
    highp float HSM_TUBE_DIFFUSE_IMAGE_DUALSCREEN_VIS_MODE;
    highp float HSM_TUBE_OPACITY;
    highp float HSM_TUBE_DIFFUSE_IMAGE_AMOUNT;
    highp float HSM_TUBE_DIFFUSE_IMAGE_HUE;
    highp float HSM_TUBE_DIFFUSE_IMAGE_COLORIZE_ON;
    highp float HSM_TUBE_DIFFUSE_IMAGE_SATURATION;
    highp float HSM_TUBE_DIFFUSE_IMAGE_BRIGHTNESS;
    highp float HSM_TUBE_DIFFUSE_IMAGE_GAMMA;
    highp float HSM_TUBE_DIFFUSE_IMAGE_AMBIENT_LIGHTING;
    highp float HSM_TUBE_DIFFUSE_IMAGE_AMBIENT2_LIGHTING;
    highp float HSM_TUBE_DIFFUSE_IMAGE_SCALE;
    highp float HSM_TUBE_DIFFUSE_IMAGE_SCALE_X;
    highp float HSM_TUBE_DIFFUSE_IMAGE_ROTATION;
    highp float HSM_TUBE_EMPTY_THICKNESS;
    highp float HSM_TUBE_EMPTY_THICKNESS_X_SCALE;
    highp float HSM_TUBE_DIFFUSE_FORCE_ASPECT;
    highp float HSM_TUBE_EXPLICIT_ASPECT;
    highp float HSM_SCREEN_CORNER_RADIUS_SCALE;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_ON;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_DUALSCREEN_VIS_MODE;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_MULTIPLY_AMOUNT;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_AMOUNT;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_BRIGHTNESS;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_VIGNETTE;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_TRANSPARENCY_THRESHOLD;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_ADDITIVE_AMOUNT;
    highp float HSM_SHOW_CRT_ON_TOP_OF_COLORED_GEL;
    highp float HSM_TUBE_SHADOW_IMAGE_ON;
    highp float HSM_TUBE_SHADOW_IMAGE_OPACITY;
    highp float HSM_TUBE_SHADOW_IMAGE_SCALE_X;
    highp float HSM_TUBE_SHADOW_IMAGE_SCALE_Y;
    highp float HSM_TUBE_SHADOW_IMAGE_POS_X;
    highp float HSM_TUBE_SHADOW_IMAGE_POS_Y;
    highp float HSM_TUBE_SHADOW_CURVATURE_SCALE;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT_LIGHTING;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT2_LIGHTING;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_FAKE_SCANLINE_AMOUNT;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_SCALE;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_FLIP_HORIZONTAL;
    highp float HSM_TUBE_COLORED_GEL_IMAGE_FLIP_VERTICAL;
    highp float HSM_TUBE_STATIC_REFLECTION_IMAGE_ON;
    highp float HSM_TUBE_STATIC_REFLECTION_IMAGE_DUALSCREEN_VIS_MODE;
    highp float HSM_TUBE_STATIC_REFLECTION_IMAGE_OPACITY;
    highp float HSM_TUBE_STATIC_OPACITY_DIFFUSE_MULTIPLY;
    highp float HSM_TUBE_STATIC_BLACK_LEVEL;
    highp float HSM_TUBE_STATIC_AMBIENT_LIGHTING;
    highp float HSM_TUBE_STATIC_AMBIENT2_LIGHTING;
    highp float HSM_TUBE_STATIC_SCALE;
    highp float HSM_TUBE_STATIC_SCALE_X;
    highp float HSM_TUBE_STATIC_POS_X;
    highp float HSM_TUBE_STATIC_POS_Y;
    highp float HSM_TUBE_STATIC_SHADOW_OPACITY;
    highp float HSM_TUBE_STATIC_DITHER_SAMPLES;
    highp float HSM_TUBE_STATIC_DITHER_DISTANCE;
    highp float HSM_TUBE_STATIC_DITHER_AMOUNT;
    highp float HSM_CRT_BLEND_MODE;
    highp float HSM_CRT_BLEND_AMOUNT;
    highp float HSM_CRT_SCREEN_BLEND_MODE;
    highp float HSM_GLOBAL_CORNER_RADIUS;
    highp float HSM_TUBE_BLACK_EDGE_CORNER_RADIUS_SCALE;
    highp float HSM_TUBE_BLACK_EDGE_SHARPNESS;
    highp float HSM_TUBE_BLACK_EDGE_CURVATURE_SCALE;
    highp float HSM_TUBE_BLACK_EDGE_THICKNESS;
    highp float HSM_TUBE_BLACK_EDGE_THICKNESS_X_SCALE;
    highp float HSM_BZL_USE_INDEPENDENT_SCALE;
    highp float HSM_BZL_INDEPENDENT_SCALE;
    highp float HSM_BZL_USE_INDEPENDENT_CURVATURE;
    highp float HSM_BZL_INDEPENDENT_CURVATURE_SCALE_LONG_AXIS;
    highp float HSM_BZL_INDEPENDENT_CURVATURE_SCALE_SHORT_AXIS;
    highp float HSM_BZL_OPACITY;
    highp float HSM_BZL_BLEND_MODE;
    highp float HSM_BZL_WIDTH;
    highp float HSM_BZL_HEIGHT;
    highp float HSM_BZL_SCALE_OFFSET;
    highp float HSM_BZL_INNER_CURVATURE_SCALE;
    highp float HSM_BZL_INNER_CORNER_RADIUS_SCALE;
    highp float HSM_BZL_OUTER_CURVATURE_SCALE;
    highp float HSM_BZL_INNER_EDGE_THICKNESS;
    highp float HSM_BZL_INNER_EDGE_SHARPNESS;
    highp float HSM_BZL_OUTER_CORNER_RADIUS_SCALE;
    highp float HSM_BZL_INNER_EDGE_SHADOW;
    highp float HSM_BZL_COLOR_HUE;
    highp float HSM_BZL_COLOR_SATURATION;
    highp float HSM_BZL_COLOR_VALUE;
    highp float HSM_BZL_NOISE;
    highp float HSM_BZL_BRIGHTNESS;
    highp float HSM_BZL_BRIGHTNESS_MULT_TOP;
    highp float HSM_BZL_BRIGHTNESS_MULT_BOTTOM;
    highp float HSM_BZL_BRIGHTNESS_MULT_SIDES;
    highp float HSM_BZL_BRIGHTNESS_MULT_SIDE_LEFT;
    highp float HSM_BZL_BRIGHTNESS_MULT_SIDE_RIGHT;
    highp float HSM_BZL_HIGHLIGHT;
    highp float HSM_BZL_INNER_EDGE_HIGHLIGHT;
    highp float HSM_BZL_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_BZL_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_FRM_USE_INDEPENDENT_COLOR;
    highp float HSM_FRM_COLOR_HUE;
    highp float HSM_FRM_COLOR_SATURATION;
    highp float HSM_FRM_COLOR_VALUE;
    highp float HSM_FRM_NOISE;
    highp float HSM_FRM_OUTER_CURVATURE_SCALE;
    highp float HSM_FRM_THICKNESS;
    highp float HSM_FRM_THICKNESS_SCALE_X;
    highp float HSM_FRM_OUTER_POS_Y;
    highp float HSM_FRM_INNER_EDGE_THICKNESS;
    highp float HSM_FRM_INNER_EDGE_HIGHLIGHT;
    highp float HSM_FRM_OUTER_EDGE_THICKNESS;
    highp float HSM_FRM_OUTER_EDGE_SHADING;
    highp float HSM_FRM_OUTER_CORNER_RADIUS;
    highp float HSM_BZL_OUTER_POSITION_Y;
    highp float HSM_FRM_SHADOW_OPACITY;
    highp float HSM_FRM_SHADOW_WIDTH;
    highp float HSM_REFLECT_CORNER_FADE;
    highp float HSM_REFLECT_CORNER_INNER_SPREAD;
    highp float HSM_REFLECT_CORNER_OUTER_SPREAD;
    highp float HSM_REFLECT_CORNER_ROTATION_OFFSET_TOP;
    highp float HSM_REFLECT_CORNER_ROTATION_OFFSET_BOTTOM;
    highp float HSM_REFLECT_CORNER_SPREAD_FALLOFF;
    highp float HSM_REFLECT_CORNER_FADE_DISTANCE;
    highp float HSM_REFLECT_GLOBAL_AMOUNT;
    highp float HSM_REFLECT_GLOBAL_GAMMA_ADJUST;
    highp float HSM_REFLECT_BEZEL_INNER_EDGE_AMOUNT;
    highp float HSM_REFLECT_BEZEL_INNER_EDGE_FULLSCREEN_GLOW;
    highp float HSM_REFLECT_FRAME_INNER_EDGE_AMOUNT;
    highp float HSM_REFLECT_FRAME_INNER_EDGE_SHARPNESS;
    highp float HSM_REFLECT_SHOW_TUBE_FX_AMOUNT;
    highp float HSM_REFLECT_DIRECT_AMOUNT;
    highp float HSM_REFLECT_DIFFUSED_AMOUNT;
    highp float HSM_REFLECT_FULLSCREEN_GLOW;
    highp float HSM_REFLECT_FULLSCREEN_GLOW_GAMMA;
    highp float HSM_REFLECT_FADE_AMOUNT;
    highp float HSM_REFLECT_RADIAL_FADE_WIDTH;
    highp float HSM_REFLECT_RADIAL_FADE_HEIGHT;
    highp float HSM_REFLECT_LATERAL_OUTER_FADE_POSITION;
    highp float HSM_REFLECT_LATERAL_OUTER_FADE_DISTANCE;
    highp float HSM_REFLECT_NOISE_AMOUNT;
    highp float HSM_REFLECT_NOISE_SAMPLES;
    highp float HSM_REFLECT_NOISE_SAMPLE_DISTANCE;
    highp float HSM_REFLECT_BLUR_NUM_SAMPLES;
    highp float HSM_REFLECT_BLUR_FALLOFF_DISTANCE;
    highp float HSM_REFLECT_BLUR_MIN;
    highp float HSM_REFLECT_BLUR_MAX;
    highp float HSM_REFLECT_MASK_IMAGE_AMOUNT;
    highp float HSM_REFLECT_MASK_FOLLOW_LAYER;
    highp float HSM_REFLECT_MASK_FOLLOW_MODE;
    highp float HSM_REFLECT_MASK_BRIGHTNESS;
    highp float HSM_REFLECT_MASK_BLACK_LEVEL;
    highp float HSM_REFLECT_MASK_MIPMAPPING_BLEND_BIAS;
    highp float HSM_GLASS_BORDER_ON;
    highp float HSM_REFLECT_VIGNETTE_AMOUNT;
    highp float HSM_REFLECT_VIGNETTE_SIZE;
    highp float HSM_POTATO_SHOW_BG_OVER_SCREEN;
    highp float HSM_POTATO_COLORIZE_CRT_WITH_BG;
    highp float HSM_POTATO_COLORIZE_BRIGHTNESS;
    highp float HSM_STANDARD_DECAL_SCALE_WITH_FRAME;
    highp float HSM_STANDARD_TOP_SCALE_WITH_FRAME;
    highp float HSM_BG_LAYER_ORDER;
    highp float HSM_VIEWPORT_VIGNETTE_LAYER_ORDER;
    highp float HSM_CRT_LAYER_ORDER;
    highp float HSM_DEVICE_LAYER_ORDER;
    highp float HSM_DEVICELED_LAYER_ORDER;
    highp float HSM_CAB_GLASS_LAYER_ORDER;
    highp float HSM_DECAL_LAYER_ORDER;
    highp float HSM_LED_LAYER_ORDER;
    highp float HSM_TOP_LAYER_ORDER;
    highp float HSM_CUTOUT_ASPECT_MODE;
    highp float HSM_CUTOUT_EXPLICIT_ASPECT;
    highp float HSM_CUTOUT_FOLLOW_LAYER;
    highp float HSM_CUTOUT_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_CUTOUT_SCALE;
    highp float HSM_CUTOUT_SCALE_X;
    highp float HSM_CUTOUT_CORNER_RADIUS;
    highp float HSM_CUTOUT_POS_X;
    highp float HSM_CUTOUT_POS_Y;
    highp float HSM_BG_OPACITY;
    highp float HSM_BG_HUE;
    highp float HSM_BG_COLORIZE_ON;
    highp float HSM_BG_SATURATION;
    highp float HSM_BG_BRIGHTNESS;
    highp float HSM_BG_GAMMA;
    highp float HSM_BG_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_BG_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_BG_APPLY_AMBIENT_IN_ADD_MODE;
    highp float HSM_BG_BLEND_MODE;
    highp float HSM_BG_SOURCE_MATTE_TYPE;
    highp float HSM_BG_MASK_MODE;
    highp float HSM_BG_CUTOUT_MODE;
    highp float HSM_BG_DUALSCREEN_VIS_MODE;
    highp float HSM_BG_FOLLOW_LAYER;
    highp float HSM_BG_FOLLOW_MODE;
    highp float HSM_BG_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_BG_FILL_MODE;
    highp float HSM_BG_SPLIT_PRESERVE_CENTER;
    highp float HSM_BG_SPLIT_REPEAT_WIDTH;
    highp float HSM_BG_SCALE;
    highp float HSM_BG_SCALE_X;
    highp float HSM_BG_POS_X;
    highp float HSM_BG_POS_Y;
    highp float HSM_BG_WRAP_MODE;
    highp float HSM_BG_MIPMAPPING_BLEND_BIAS;
    highp float HSM_VIEWPORT_VIGNETTE_OPACITY;
    highp float HSM_VIEWPORT_VIGNETTE_MASK_MODE;
    highp float HSM_VIEWPORT_VIGNETTE_CUTOUT_MODE;
    highp float HSM_VIEWPORT_VIGNETTE_FOLLOW_LAYER;
    highp float HSM_VIEWPORT_VIGNETTE_SCALE;
    highp float HSM_VIEWPORT_VIGNETTE_SCALE_X;
    highp float HSM_VIEWPORT_VIGNETTE_POS_X;
    highp float HSM_VIEWPORT_VIGNETTE_POS_Y;
    highp float HSM_LED_OPACITY;
    highp float HSM_LED_HUE;
    highp float HSM_LED_COLORIZE_ON;
    highp float HSM_LED_SATURATION;
    highp float HSM_LED_BRIGHTNESS;
    highp float HSM_LED_GAMMA;
    highp float HSM_LED_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_LED_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_LED_APPLY_AMBIENT_IN_ADD_MODE;
    highp float HSM_LED_BLEND_MODE;
    highp float HSM_LED_SOURCE_MATTE_TYPE;
    highp float HSM_LED_MASK_MODE;
    highp float HSM_LED_CUTOUT_MODE;
    highp float HSM_LED_DUALSCREEN_VIS_MODE;
    highp float HSM_LED_FOLLOW_LAYER;
    highp float HSM_LED_FOLLOW_MODE;
    highp float HSM_LED_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_LED_FILL_MODE;
    highp float HSM_LED_SPLIT_PRESERVE_CENTER;
    highp float HSM_LED_SPLIT_REPEAT_WIDTH;
    highp float HSM_LED_SCALE;
    highp float HSM_LED_SCALE_X;
    highp float HSM_LED_POS_X;
    highp float HSM_LED_POS_Y;
    highp float HSM_LED_MIPMAPPING_BLEND_BIAS;
    highp float HSM_DEVICE_OPACITY;
    highp float HSM_DEVICE_HUE;
    highp float HSM_DEVICE_COLORIZE_ON;
    highp float HSM_DEVICE_SATURATION;
    highp float HSM_DEVICE_BRIGHTNESS;
    highp float HSM_DEVICE_GAMMA;
    highp float HSM_DEVICE_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_DEVICE_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_DEVICE_APPLY_AMBIENT_IN_ADD_MODE;
    highp float HSM_DEVICE_BLEND_MODE;
    highp float HSM_DEVICE_SOURCE_MATTE_TYPE;
    highp float HSM_DEVICE_MASK_MODE;
    highp float HSM_DEVICE_CUTOUT_MODE;
    highp float HSM_DEVICE_DUALSCREEN_VIS_MODE;
    highp float HSM_DEVICE_FOLLOW_LAYER;
    highp float HSM_DEVICE_FOLLOW_MODE;
    highp float HSM_DEVICE_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_DEVICE_FILL_MODE;
    highp float HSM_DEVICE_SPLIT_PRESERVE_CENTER;
    highp float HSM_DEVICE_SPLIT_REPEAT_WIDTH;
    highp float HSM_DEVICE_SCALE;
    highp float HSM_DEVICE_SCALE_X;
    highp float HSM_DEVICE_POS_X;
    highp float HSM_DEVICE_POS_Y;
    highp float HSM_DEVICE_MIPMAPPING_BLEND_BIAS;
    highp float HSM_DEVICELED_OPACITY;
    highp float HSM_DEVICELED_HUE;
    highp float HSM_DEVICELED_COLORIZE_ON;
    highp float HSM_DEVICELED_SATURATION;
    highp float HSM_DEVICELED_BRIGHTNESS;
    highp float HSM_DEVICELED_GAMMA;
    highp float HSM_DEVICELED_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_DEVICELED_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_DEVICELED_APPLY_AMBIENT_IN_ADD_MODE;
    highp float HSM_DEVICELED_BLEND_MODE;
    highp float HSM_DEVICELED_SOURCE_MATTE_TYPE;
    highp float HSM_DEVICELED_MASK_MODE;
    highp float HSM_DEVICELED_CUTOUT_MODE;
    highp float HSM_DEVICELED_DUALSCREEN_VIS_MODE;
    highp float HSM_DEVICELED_FOLLOW_LAYER;
    highp float HSM_DEVICELED_FOLLOW_MODE;
    highp float HSM_DEVICELED_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_DEVICELED_FILL_MODE;
    highp float HSM_DEVICELED_SPLIT_PRESERVE_CENTER;
    highp float HSM_DEVICELED_SPLIT_REPEAT_WIDTH;
    highp float HSM_DEVICELED_SCALE;
    highp float HSM_DEVICELED_SCALE_X;
    highp float HSM_DEVICELED_POS_X;
    highp float HSM_DEVICELED_POS_Y;
    highp float HSM_DEVICELED_MIPMAPPING_BLEND_BIAS;
    highp float HSM_FRM_OPACITY;
    highp float HSM_FRM_BLEND_MODE;
    highp float HSM_FRM_TEXTURE_OPACITY;
    highp float HSM_FRM_TEXTURE_BLEND_MODE;
    highp float HSM_DECAL_OPACITY;
    highp float HSM_DECAL_HUE;
    highp float HSM_DECAL_COLORIZE_ON;
    highp float HSM_DECAL_SATURATION;
    highp float HSM_DECAL_BRIGHTNESS;
    highp float HSM_DECAL_GAMMA;
    highp float HSM_DECAL_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_DECAL_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_DECAL_APPLY_AMBIENT_IN_ADD_MODE;
    highp float HSM_DECAL_BLEND_MODE;
    highp float HSM_DECAL_SOURCE_MATTE_TYPE;
    highp float HSM_DECAL_MASK_MODE;
    highp float HSM_DECAL_CUTOUT_MODE;
    highp float HSM_DECAL_DUALSCREEN_VIS_MODE;
    highp float HSM_DECAL_FOLLOW_LAYER;
    highp float HSM_DECAL_FOLLOW_MODE;
    highp float HSM_DECAL_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_DECAL_FILL_MODE;
    highp float HSM_DECAL_SPLIT_PRESERVE_CENTER;
    highp float HSM_DECAL_SPLIT_REPEAT_WIDTH;
    highp float HSM_DECAL_SCALE;
    highp float HSM_DECAL_SCALE_X;
    highp float HSM_DECAL_POS_X;
    highp float HSM_DECAL_POS_Y;
    highp float HSM_DECAL_MIPMAPPING_BLEND_BIAS;
    highp float HSM_CAB_GLASS_OPACITY;
    highp float HSM_CAB_GLASS_HUE;
    highp float HSM_CAB_GLASS_COLORIZE_ON;
    highp float HSM_CAB_GLASS_SATURATION;
    highp float HSM_CAB_GLASS_BRIGHTNESS;
    highp float HSM_CAB_GLASS_GAMMA;
    highp float HSM_CAB_GLASS_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_CAB_GLASS_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_CAB_GLASS_APPLY_AMBIENT_IN_ADD_MODE;
    highp float HSM_CAB_GLASS_BLEND_MODE;
    highp float HSM_CAB_GLASS_SOURCE_MATTE_TYPE;
    highp float HSM_CAB_GLASS_MASK_MODE;
    highp float HSM_CAB_GLASS_CUTOUT_MODE;
    highp float HSM_CAB_GLASS_DUALSCREEN_VIS_MODE;
    highp float HSM_CAB_GLASS_FOLLOW_LAYER;
    highp float HSM_CAB_GLASS_FOLLOW_MODE;
    highp float HSM_CAB_GLASS_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_CAB_GLASS_FILL_MODE;
    highp float HSM_CAB_GLASS_SPLIT_PRESERVE_CENTER;
    highp float HSM_CAB_GLASS_SPLIT_REPEAT_WIDTH;
    highp float HSM_CAB_GLASS_SCALE;
    highp float HSM_CAB_GLASS_SCALE_X;
    highp float HSM_CAB_GLASS_POS_X;
    highp float HSM_CAB_GLASS_POS_Y;
    highp float HSM_CAB_GLASS_MIPMAPPING_BLEND_BIAS;
    highp float HSM_TOP_OPACITY;
    highp float HSM_TOP_HUE;
    highp float HSM_TOP_COLORIZE_ON;
    highp float HSM_TOP_SATURATION;
    highp float HSM_TOP_BRIGHTNESS;
    highp float HSM_TOP_GAMMA;
    highp float HSM_TOP_AMBIENT_LIGHTING_MULTIPLIER;
    highp float HSM_TOP_AMBIENT2_LIGHTING_MULTIPLIER;
    highp float HSM_TOP_APPLY_AMBIENT_IN_ADD_MODE;
    highp float HSM_TOP_BLEND_MODE;
    highp float HSM_TOP_SOURCE_MATTE_TYPE;
    highp float HSM_TOP_MASK_MODE;
    highp float HSM_TOP_CUTOUT_MODE;
    highp float HSM_TOP_DUALSCREEN_VIS_MODE;
    highp float HSM_TOP_FOLLOW_LAYER;
    highp float HSM_TOP_FOLLOW_MODE;
    highp float HSM_TOP_FOLLOW_FULL_USES_ZOOM;
    highp float HSM_TOP_FILL_MODE;
    highp float HSM_TOP_SPLIT_PRESERVE_CENTER;
    highp float HSM_TOP_SPLIT_REPEAT_WIDTH;
    highp float HSM_TOP_SCALE;
    highp float HSM_TOP_SCALE_X;
    highp float HSM_TOP_POS_X;
    highp float HSM_TOP_POS_Y;
    highp float HSM_TOP_MIRROR_WRAP;
    highp float HSM_TOP_MIPMAPPING_BLEND_BIAS;
    highp float HSM_RENDER_SIMPLE_MODE;
    highp float HSM_RENDER_SIMPLE_MASK_TYPE;
    highp float HSM_LAYERING_DEBUG_MASK_MODE;
    highp float HSM_INTRO_LOGO_BLEND_MODE;
    highp float HSM_INTRO_LOGO_FLIP_VERTICAL;
    highp float HSM_INTRO_NOISE_BLEND_MODE;
    highp float HSM_INTRO_NOISE_HOLD;
    highp float HSM_INTRO_NOISE_FADE_OUT;
    highp float HSM_INTRO_SOLID_BLACK_HOLD;
    highp float HSM_INTRO_SOLID_BLACK_FADE_OUT;
    highp float HSM_INTRO_SOLID_COLOR_BLEND_MODE;
    highp float HSM_INTRO_LOGO_OVER_SOLID_COLOR;
    highp float HSM_INTRO_LOGO_PLACEMENT;
    highp float HSM_INTRO_LOGO_HEIGHT;
    highp float HSM_INTRO_LOGO_POS_X;
    highp float HSM_INTRO_LOGO_POS_Y;
    highp float HSM_INTRO_WHEN_TO_SHOW;
    highp float HSM_INTRO_SPEED;
    highp float HSM_INTRO_LOGO_WAIT;
    highp float HSM_INTRO_LOGO_FADE_IN;
    highp float HSM_INTRO_LOGO_HOLD;
    highp float HSM_INTRO_LOGO_FADE_OUT;
    highp float HSM_INTRO_SOLID_COLOR_HUE;
    highp float HSM_INTRO_SOLID_COLOR_SAT;
    highp float HSM_INTRO_SOLID_COLOR_VALUE;
    highp float HSM_INTRO_SOLID_COLOR_HOLD;
    highp float HSM_INTRO_SOLID_COLOR_FADE_OUT;
    highp float GAMMA_INPUT;
    highp float gamma_out;
    highp float post_br;
    highp float post_br_affect_black_level;
    highp float m_glow;
    highp float m_glow_low;
    highp float m_glow_high;
    highp float m_glow_dist;
    highp float m_glow_mask;
    highp float smask_mit;
    highp float bmask;
    highp float bmask1;
    highp float hmask1;
    highp float glow;
    highp float bloom;
    highp float mask_bloom;
    highp float bloom_dist;
    highp float halation;
    highp float TATE;
    highp float IOS;
    highp float HSM_OVERSCAN_RASTER_BLOOM_ON;
    highp float HSM_OVERSCAN_RASTER_BLOOM_MODE;
    highp float HSM_OVERSCAN_RASTER_BLOOM_AMOUNT;
    highp float HSM_OVERSCAN_RASTER_BLOOM_NEUTRAL_RANGE;
    highp float HSM_OVERSCAN_RASTER_BLOOM_NEUTRAL_RANGE_CENTER;
    highp float HSM_OVERSCAN_AMOUNT;
    highp float HSM_OVERSCAN_X;
    highp float HSM_OVERSCAN_Y;
    highp float prescalex;
    highp float c_shape;
    highp float sborder;
    highp float csize;
    highp float bsize1;
    highp float warpX;
    highp float warpY;
    highp float gamma_c;
    highp float brightboost;
    highp float brightboost1;
    highp float clips;
    highp float blendMode;
    highp float gsl;
    highp float scanline1;
    highp float scanline2;
    highp float beam_min;
    highp float beam_max;
    highp float tds;
    highp float beam_size;
    highp float vertmask;
    highp float scans;
    highp float scan_falloff;
    highp float spike;
    highp float ssharp;
    highp float ring;
    highp float no_scanlines;
    highp float scangamma;
    highp float rolling_scan;
    highp float h_sharp;
    highp float s_sharp;
    highp float smart_ei;
    highp float ei_limit;
    highp float sth;
    highp float barspeed;
    highp float barintensity;
    highp float bardir;
    highp float shadowMask;
    highp float maskstr;
    highp float mcut;
    highp float maskboost;
    highp float masksize;
    highp float mask_zoom;
    highp float mzoom_sh;
    highp float masksizeautothreshold;
    highp float maskDark;
    highp float maskLight;
    highp float mask_gamma;
    highp float slotmask;
    highp float slotmask1;
    highp float slotwidth;
    highp float double_slot;
    highp float slotms;
    highp float smoothmask;
    highp float mshift;
    highp float mask_layout;
    highp float GDV_DECONVERGENCE_ON;
    highp float decons;
    highp float deconrr;
    highp float deconrg;
    highp float deconrb;
    highp float deconrry;
    highp float deconrgy;
    highp float deconrby;
    highp float deconsmooth;
    highp float dctypex;
    highp float dctypey;
    highp float dcscalemode;
    highp float GDV_NOISE_ON;
    highp float addnoised;
    highp float noisetype;
    highp float noiseresd;
    highp float noiseresd4kmult;
    highp float g_grade_on;
    highp float g_Dark_to_Dim;
    highp float g_GCompress;
    highp float wp_temperature;
    highp float g_analog;
    highp float g_digital;
    highp float g_sfixes;
    highp float g_MD_Pal;
    highp float g_SMS_bl;
    highp float g_CRT_br;
    highp float g_CRT_bg;
    highp float g_CRT_bb;
    highp float g_CRT_rf;
    highp float g_CRT_sl;
    highp float g_satr;
    highp float g_satg;
    highp float g_satb;
    highp float AS;
    highp float asat;
    highp float hcrt_h_size;
    highp float hcrt_v_size;
    highp float hcrt_h_cent;
    highp float hcrt_v_cent;
    highp float hcrt_pin_phase;
    highp float hcrt_pin_amp;
};

uniform UBO global;

struct Push
{
    highp float g_signal_type;
    highp float g_crtgamut;
    highp float g_space_out;
    highp float g_hue_degrees;
    highp float g_U_SHIFT;
    highp float g_V_SHIFT;
    highp float g_U_MUL;
    highp float g_V_MUL;
    highp float g_CRT_b;
    highp float g_CRT_c;
    highp float g_CRT_l;
    highp float g_lum_fix;
    highp float g_sat;
    highp float g_vibr;
    highp float g_lum;
    highp float g_cntrst;
    highp float g_mid;
    highp float g_lift;
    highp float blr;
    highp float blg;
    highp float blb;
    highp float wlr;
    highp float wlg;
    highp float wlb;
    highp float rg;
    highp float rb;
    highp float gr;
    highp float gb;
    highp float br;
    highp float bg;
};

uniform Push params;

uniform highp sampler2D Source;
uniform highp sampler2D SamplerLUT1;
uniform highp sampler2D SamplerLUT2;

in highp vec2 vTexCoord;
layout(location = 0) out highp vec4 FragColor;
highp float FOLLOW_MODE_SCALE_AND_POS;
highp float FOLLOW_MODE_EXACT;
highp float NEGATIVE_CROP_EXPAND_MULTIPLIER;
highp float MAX_NEGATIVE_CROP;
highp float DEFAULT_SCREEN_ASPECT;
highp float DEFAULT_BEZEL_ASPECT;
highp vec2 DEFAULT_SCREEN_SCALE;
highp vec2 DEFAULT_BEZEL_SCALE;
int INFOCACHE_MAX_INDEX;
bool CACHE_INFO_CHANGED;
highp float CURRENT_FRAME_FROM_CACHE_INFO;
highp float TUBE_DIFFUSE_MASK;
highp float TUBE_MASK;
highp float BEZEL_MASK;
highp float INSIDE_BEZEL_MASK;
highp float OUTSIDE_TUBE_MASK_FOR_IMAGE;
highp float FRAME_MASK;
highp float FRAME_MASK_FOR_IMAGE;
highp float OUTSIDE_BEZEL_MASK;
highp float OUTSIDE_FRAME_MASK_FOR_IMAGE;
highp float OUTSIDE_FRAME_MASK;
highp float CUTOUT_MASK;
highp float SCREEN_INDEX;
highp float SCREEN_ASPECT;
highp vec2 SCREEN_SCALE;
highp vec2 SCREEN_SCALE_WITH_ZOOM;
highp vec2 SCREEN_POS_OFFSET;
highp vec2 SCREEN_SCALE_2ND_SCREEN;
highp vec2 SCREEN_POS_OFFSET_1ST_SCREEN;
highp vec2 SCREEN_POS_OFFSET_2ND_SCREEN;
highp vec2 VIEWPORT_SCALE;
highp vec2 VIEWPORT_POS;
highp vec2 TUBE_SCALE;
highp vec2 TUBE_DIFFUSE_SCALE;
highp float TUBE_DIFFUSE_ASPECT;
highp vec2 TUBE_DIFFUSE_SCALE_1ST_SCREEN;
highp vec2 TUBE_DIFFUSE_SCALE_2ND_SCREEN;
highp vec2 FRAME_SCALE;
highp vec2 BEZEL_OUTSIDE_SCALE;
highp vec2 BACKGROUND_SCALE;
highp vec2 LED_SCALE;
highp vec2 DEVICE_SCALE;
highp vec2 DEVICELED_SCALE;
highp vec2 DECAL_SCALE;
highp vec2 CAB_GLASS_SCALE;
highp vec2 TOP_IMAGE_SCALE;
highp float AVERAGE_LUMA;
highp float USE_VERTICAL_SCANLINES;
highp float SAMPLING_SCANLINE_DIR_MULT;
highp float SAMPLING_OPPOSITE_DIR_MULT;
highp vec2 CORE_SIZE;
highp vec2 ROTATED_CORE_ORIGINAL_SIZE;
highp vec2 ROTATED_CORE_PREPPED_SIZE;
highp vec2 ROTATED_DEREZED_SIZE;
highp vec2 CROPPED_UNROTATED_SIZE;
highp vec2 CROPPED_UNROTATED_SIZE_WITH_RES_MULT;
highp vec2 CROPPED_ROTATED_SIZE;
highp vec2 CROPPED_ROTATED_SIZE_WITH_RES_MULT;
highp vec2 CROPPED_ROTATED_SIZE_WITH_RES_MULT_FEEDBACK;
highp vec2 SAMPLE_AREA_START_PIXEL_COORD;
highp vec2 SCREEN_SIZE;
highp vec2 VIEWPORT_UNSCALED_COORD;
highp vec2 SCREEN_COORD;
highp vec2 TUBE_COORD;
highp vec2 TUBE_DIFFUSE_COORD;
highp vec2 TUBE_DIFFUSE_COORD_MIXED_POS;
highp vec2 BEZEL_OUTSIDE_COORD;
highp vec2 BACKGROUND_COORD;
highp vec2 DEVICE_COORD;
highp vec2 DEVICELED_COORD;
highp vec2 LED_COORD;
highp vec2 DECAL_COORD;
highp vec2 CAB_GLASS_COORD;
highp vec2 TOP_IMAGE_COORD;
highp vec2 SCREEN_CURVED_COORD;
highp vec2 TUBE_CURVED_COORD;
highp vec2 TUBE_DIFFUSE_CURVED_COORD;
highp vec2 BEZEL_OUTSIDE_CURVED_COORD;
highp vec2 FRAME_OUTSIDE_CURVED_COORD;
highp vec2 BACKGROUND_CURVED_COORD;
highp vec2 LED_CURVED_COORD;
highp vec2 DEVICE_CURVED_COORD;
highp vec2 DEVICELED_CURVED_COORD;
highp vec2 DECAL_CURVED_COORD;
highp vec2 CAB_GLASS_CURVED_COORD;
highp vec2 TOP_IMAGE_CURVED_COORD;
highp float HSM_RESOLUTION_DEBUG_ON;
highp float HSM_GLOBAL_GRAPHICS_BRIGHTNESS;
highp float HSM_STATIC_LAYERS_GAMMA;
highp float HSM_AMBIENT_LIGHTING_OPACITY;
highp float HSM_AMBIENT1_OPACITY;
highp float HSM_AMBIENT2_OPACITY;
highp float HSM_AMBIENT_LIGHTING_SWAP_IMAGE_MODE;
highp float HSM_SINDEN_BORDER_ON;
highp float HSM_SINDEN_BORDER_BRIGHTNESS;
highp float HSM_SINDEN_BORDER_THICKNESS;
highp float HSM_SINDEN_BORDER_EMPTY_TUBE_COMPENSATION;
highp float HSM_VIEWPORT_ZOOM;
highp float HSM_VIEWPORT_ZOOM_MASK;
highp float HSM_VIEWPORT_POSITION_X;
highp float HSM_VIEWPORT_POSITION_Y;
highp float HSM_FLIP_VIEWPORT_VERTICAL;
highp float HSM_FLIP_VIEWPORT_HORIZONTAL;
highp float HSM_FLIP_CORE_VERTICAL;
highp float HSM_FLIP_CORE_HORIZONTAL;
highp float HSM_ROTATE_CORE_IMAGE;
highp float HSM_ASPECT_RATIO_ORIENTATION;
highp float HSM_ASPECT_RATIO_MODE;
highp float HSM_ASPECT_RATIO_EXPLICIT;
highp float HSM_VERTICAL_PRESET;
highp float HSM_INT_SCALE_MAX_HEIGHT;
highp float HSM_NON_INTEGER_SCALE;
highp float HSM_USE_PHYSICAL_SIZE_FOR_NON_INTEGER;
highp float HSM_PHYSICAL_MONITOR_ASPECT_RATIO;
highp float HSM_PHYSICAL_MONITOR_DIAGONAL_SIZE;
highp float HSM_PHYSICAL_SIM_TUBE_DIAGONAL_SIZE;
highp float HSM_USE_IMAGE_FOR_PLACEMENT;
highp float HSM_PLACEMENT_IMAGE_USE_HORIZONTAL;
highp float HSM_PLACEMENT_IMAGE_MODE;
highp float HSM_NON_INTEGER_SCALE_OFFSET;
highp float HSM_USE_SNAP_TO_CLOSEST_INT_SCALE;
highp float HSM_SNAP_TO_CLOSEST_INT_SCALE_TOLERANCE;
highp float HSM_SCREEN_POSITION_X;
highp float HSM_SCREEN_POSITION_Y;
highp float HSM_CROP_MODE;
highp float HSM_CROP_PERCENT_ZOOM;
highp float HSM_CROP_PERCENT_TOP;
highp float HSM_CROP_PERCENT_BOTTOM;
highp float HSM_CROP_PERCENT_LEFT;
highp float HSM_CROP_PERCENT_RIGHT;
highp float HSM_CROP_BLACK_THRESHOLD;
highp float HSM_CORE_RES_SAMPLING_MULT_SCANLINE_DIR;
highp float HSM_DOWNSAMPLE_BLUR_SCANLINE_DIR;
highp float HSM_CORE_RES_SAMPLING_MULT_OPPOSITE_DIR;
highp float HSM_DOWNSAMPLE_BLUR_OPPOSITE_DIR;
highp float HSM_SCANLINE_DIRECTION;
highp float HSM_USE_GEOM;
highp float HSM_CURVATURE_MODE;
highp float HSM_CURVATURE_3D_RADIUS;
highp float HSM_CURVATURE_3D_VIEW_DIST;
highp float HSM_CURVATURE_3D_TILT_ANGLE_X;
highp float HSM_CURVATURE_3D_TILT_ANGLE_Y;
highp float HSM_CRT_CURVATURE_SCALE;
highp float HSM_CACHE_GRAPHICS_ON;
highp float HSM_CACHE_UPDATE_INDICATOR_MODE;
highp float HSM_AB_COMPARE_SHOW_MODE;
highp float HSM_AB_COMPARE_AREA;
highp float HSM_AB_COMPARE_SPLIT_POSITION;
highp float HSM_AB_COMPARE_FREEZE_CRT_TUBE;
highp float HSM_AB_COMPARE_FREEZE_GRAPHICS;
highp float HSM_SHOW_PASS_INDEX;
highp float HSM_SHOW_PASS_APPLY_SCREEN_COORD;
highp float HSM_SHOW_PASS_ALPHA;
highp float HSM_SCREEN_VIGNETTE_DUALSCREEN_VIS_MODE;
highp float HSM_MONOCHROME_DUALSCREEN_VIS_MODE;
highp float HSM_TUBE_DIFFUSE_MODE;
highp float HSM_TUBE_DIFFUSE_IMAGE_AMOUNT;
highp float HSM_TUBE_DIFFUSE_IMAGE_DUALSCREEN_VIS_MODE;
highp float HSM_TUBE_DIFFUSE_IMAGE_COLORIZE_ON;
highp float HSM_TUBE_DIFFUSE_IMAGE_HUE;
highp float HSM_TUBE_DIFFUSE_IMAGE_SATURATION;
highp float HSM_TUBE_DIFFUSE_IMAGE_BRIGHTNESS;
highp float HSM_TUBE_DIFFUSE_IMAGE_GAMMA;
highp float HSM_TUBE_DIFFUSE_IMAGE_AMBIENT_LIGHTING;
highp float HSM_TUBE_DIFFUSE_IMAGE_AMBIENT2_LIGHTING;
highp float HSM_TUBE_DIFFUSE_IMAGE_SCALE;
highp float HSM_TUBE_DIFFUSE_IMAGE_SCALE_X;
highp float HSM_TUBE_DIFFUSE_IMAGE_ROTATION;
highp float HSM_TUBE_SHADOW_IMAGE_ON;
highp float HSM_TUBE_SHADOW_IMAGE_OPACITY;
highp float HSM_TUBE_SHADOW_IMAGE_POS_X;
highp float HSM_TUBE_SHADOW_IMAGE_POS_Y;
highp float HSM_TUBE_SHADOW_IMAGE_SCALE_X;
highp float HSM_TUBE_SHADOW_IMAGE_SCALE_Y;
highp float HSM_TUBE_SHADOW_CURVATURE_SCALE;
highp float HSM_TUBE_STATIC_REFLECTION_IMAGE_ON;
highp float HSM_TUBE_STATIC_REFLECTION_IMAGE_DUALSCREEN_VIS_MODE;
highp float HSM_TUBE_STATIC_REFLECTION_IMAGE_OPACITY;
highp float HSM_TUBE_STATIC_OPACITY_DIFFUSE_MULTIPLY;
highp float HSM_TUBE_STATIC_BLACK_LEVEL;
highp float HSM_TUBE_STATIC_AMBIENT_LIGHTING;
highp float HSM_TUBE_STATIC_AMBIENT2_LIGHTING;
highp float HSM_TUBE_STATIC_SCALE;
highp float HSM_TUBE_STATIC_SCALE_X;
highp float HSM_TUBE_STATIC_POS_X;
highp float HSM_TUBE_STATIC_POS_Y;
highp float HSM_TUBE_STATIC_SHADOW_OPACITY;
highp float HSM_TUBE_STATIC_DITHER_SAMPLES;
highp float HSM_TUBE_STATIC_DITHER_DISTANCE;
highp float HSM_TUBE_STATIC_DITHER_AMOUNT;
highp float HSM_TUBE_OPACITY;
highp float HSM_TUBE_COLORED_GEL_IMAGE_ON;
highp float HSM_TUBE_COLORED_GEL_IMAGE_SCALE;
highp float HSM_TUBE_COLORED_GEL_IMAGE_FLIP_HORIZONTAL;
highp float HSM_TUBE_COLORED_GEL_IMAGE_FLIP_VERTICAL;
highp float HSM_TUBE_COLORED_GEL_IMAGE_DUALSCREEN_VIS_MODE;
highp float HSM_TUBE_COLORED_GEL_IMAGE_MULTIPLY_AMOUNT;
highp float HSM_TUBE_COLORED_GEL_IMAGE_ADDITIVE_AMOUNT;
highp float HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_AMOUNT;
highp float HSM_TUBE_COLORED_GEL_IMAGE_TRANSPARENCY_THRESHOLD;
highp float HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_BRIGHTNESS;
highp float HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_VIGNETTE;
highp float HSM_TUBE_COLORED_GEL_IMAGE_FAKE_SCANLINE_AMOUNT;
highp float HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT_LIGHTING;
highp float HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT2_LIGHTING;
highp float HSM_SHOW_CRT_ON_TOP_OF_COLORED_GEL;
highp float HSM_DUALSCREEN_MODE;
highp float HSM_DUALSCREEN_CORE_IMAGE_SPLIT_MODE;
highp float HSM_DUALSCREEN_CORE_IMAGE_SWAP_SCREENS;
highp float HSM_DUALSCREEN_CORE_IMAGE_SPLIT_OFFSET;
highp float HSM_DUALSCREEN_VIEWPORT_SPLIT_LOCATION;
highp float HSM_DUALSCREEN_SHIFT_POSITION_WITH_SCALE;
highp float HSM_DUALSCREEN_POSITION_OFFSET_BETWEEN_SCREENS;
highp float HSM_2ND_SCREEN_ASPECT_RATIO_MODE;
highp float HSM_2ND_SCREEN_INDEPENDENT_SCALE;
highp float HSM_2ND_SCREEN_SCALE_OFFSET;
highp float HSM_2ND_SCREEN_POS_X;
highp float HSM_2ND_SCREEN_POS_Y;
highp float HSM_2ND_SCREEN_CROP_PERCENT_ZOOM;
highp float HSM_2ND_SCREEN_CROP_PERCENT_TOP;
highp float HSM_2ND_SCREEN_CROP_PERCENT_BOTTOM;
highp float HSM_2ND_SCREEN_CROP_PERCENT_LEFT;
highp float HSM_2ND_SCREEN_CROP_PERCENT_RIGHT;
highp float HSM_SCREEN_REFLECTION_SCALE;
highp float HSM_SCREEN_REFLECTION_POS_X;
highp float HSM_SCREEN_REFLECTION_POS_Y;
highp float HSM_AMBIENT1_HUE;
highp float HSM_AMBIENT1_SATURATION;
highp float HSM_AMBIENT1_VALUE;
highp float HSM_AMBIENT1_CONTRAST;
highp float HSM_AMBIENT1_SCALE_KEEP_ASPECT;
highp float HSM_AMBIENT1_SCALE_INHERIT_MODE;
highp float HSM_AMBIENT1_SCALE;
highp float HSM_AMBIENT1_SCALE_X;
highp float HSM_AMBIENT1_ROTATE;
highp float HSM_AMBIENT1_MIRROR_HORZ;
highp float HSM_AMBIENT1_POS_INHERIT_MODE;
highp float HSM_AMBIENT1_POSITION_X;
highp float HSM_AMBIENT1_POSITION_Y;
highp float HSM_AMBIENT1_DITHERING_SAMPLES;
highp float HSM_AMBIENT2_HUE;
highp float HSM_AMBIENT2_SATURATION;
highp float HSM_AMBIENT2_VALUE;
highp float HSM_AMBIENT2_CONTRAST;
highp float HSM_AMBIENT2_SCALE_KEEP_ASPECT;
highp float HSM_AMBIENT2_SCALE_INHERIT_MODE;
highp float HSM_AMBIENT2_SCALE;
highp float HSM_AMBIENT2_SCALE_X;
highp float HSM_AMBIENT2_ROTATE;
highp float HSM_AMBIENT2_MIRROR_HORZ;
highp float HSM_AMBIENT2_POS_INHERIT_MODE;
highp float HSM_AMBIENT2_POSITION_X;
highp float HSM_AMBIENT2_POSITION_Y;
highp float HSM_BZL_OPACITY;
highp float HSM_BZL_BLEND_MODE;
highp float HSM_BZL_WIDTH;
highp float HSM_BZL_HEIGHT;
highp float HSM_BZL_INNER_CORNER_RADIUS_SCALE;
highp float SOURCE_MATTE_PREMULTIPLIED;
highp float SOURCE_MATTE_WHITE;
highp float SOURCE_MATTE_NONE;
highp float BLEND_MODE_OFF;
highp float BLEND_MODE_NORMAL;
highp float BLEND_MODE_ADD;
highp float BLEND_MODE_MULTIPLY;
highp float CURVATURE_MODE_OFF;
highp float CURVATURE_MODE_2D;
highp float CURVATURE_MODE_2D_CYLINDER;
highp float CURVATURE_MODE_3D_1;
highp float CURVATURE_MODE_3D_2;
highp float CURVATURE_MODE_3D_CYLINDER;

highp float contrast_sigmoid_inv(inout highp float color, inout highp float cont, highp float pivot)
{
    cont = pow(cont - 1.0, 3.0);
    highp float knee = 1.0 / (1.0 + exp(cont * pivot));
    highp float shldr = 1.0 / (1.0 + exp(cont * (pivot - 1.0)));
    color = pivot - (log((1.0 / ((color * (shldr - knee)) + knee)) - 1.0) / cont);
    return color;
}

highp float Quantize8(inout highp float col)
{
    col = min(255.0, floor((col * 255.0) + 0.5));
    return col;
}

highp vec3 r601_YUV(highp vec3 RGB, highp float NTSC_U)
{
    highp mat3 conv_mat = mat3(vec3(0.298911988735198974609375, 0.586602985858917236328125, 0.114485003054141998291015625), vec3(-0.147111594676971435546875, -0.28870069980621337890625, 0.435812294483184814453125), vec3(0.61585772037506103515625, -0.5152904987335205078125, -0.100567214190959930419921875));
    highp vec3 YUV = RGB * conv_mat;
    highp float _2243;
    if (NTSC_U == 1.0)
    {
        _2243 = (YUV.x * 219.0) + 16.0;
    }
    else
    {
        _2243 = YUV.x * 235.0;
    }
    YUV.x = _2243;
    return vec3(YUV.x / 255.0, YUV.yz);
}

highp vec3 Quantize8_f3(inout highp vec3 col)
{
    highp float param = col.x;
    highp float _2307 = Quantize8(param);
    col.x = _2307;
    highp float param_1 = col.y;
    highp float _2312 = Quantize8(param_1);
    col.y = _2312;
    highp float param_2 = col.z;
    highp float _2317 = Quantize8(param_2);
    col.z = _2317;
    return col;
}

highp vec3 YUV_r601(inout highp vec3 YUV, highp float NTSC_U)
{
    YUV.x = (YUV.x - ((NTSC_U == 1.0) ? 0.062745101749897003173828125 : 0.0)) * (255.0 / ((NTSC_U == 1.0) ? 219.0 : 235.0));
    return YUV * mat3(vec3(1.0, -2.9378826482684416987467557191849e-08, 1.13839280605316162109375), vec3(1.0, -0.396552562713623046875, -0.580084383487701416015625), vec3(1.0, 2.0318725109100341796875, 0.0));
}

highp float EOTF_1886a(inout highp float color, highp float bl, highp float brightness, highp float contrast)
{
    highp float b = pow(bl, 0.4166666567325592041015625);
    highp float a = 6.81292057037353515625 - b;
    b = ((brightness - 50.0) / 250.0) + (b / a);
    highp float _1367;
    if (contrast != 50.0)
    {
        _1367 = pow(2.0, (contrast - 50.0) / 50.0);
    }
    else
    {
        _1367 = 1.0;
    }
    a = _1367;
    highp float Lw = 1.0 * a;
    highp float Lb = min(b * a, 0.3499999940395355224609375);
    highp float k = Lw / pow(1.0 + Lb, 2.599999904632568359375);
    highp float sl = k * pow(0.3499999940395355224609375 + Lb, -0.4000000059604644775390625);
    highp float _1401;
    if (color >= 0.3499999940395355224609375)
    {
        _1401 = k * pow(color + Lb, 2.599999904632568359375);
    }
    else
    {
        _1401 = sl * pow(color + Lb, 3.0);
    }
    color = _1401;
    highp float bc = 0.00446395017206668853759765625 * pow(bl, 1.234859943389892578125);
    color = min(max(color - bc, 0.0) * (1.0 / (1.0 - bc)), 1.0);
    color = pow(color, 1.0 - (0.00843282975256443023681640625 * pow(bl, 1.22743999958038330078125)));
    return color;
}

highp vec3 EOTF_1886a_f3(inout highp vec3 color, highp float BlackLevel, highp float brightness, highp float contrast)
{
    highp float param = color.x;
    highp float param_1 = BlackLevel;
    highp float param_2 = brightness;
    highp float param_3 = contrast;
    highp float _1453 = EOTF_1886a(param, param_1, param_2, param_3);
    color.x = _1453;
    highp float param_4 = color.y;
    highp float param_5 = BlackLevel;
    highp float param_6 = brightness;
    highp float param_7 = contrast;
    highp float _1464 = EOTF_1886a(param_4, param_5, param_6, param_7);
    color.y = _1464;
    highp float param_8 = color.z;
    highp float param_9 = BlackLevel;
    highp float param_10 = brightness;
    highp float param_11 = contrast;
    highp float _1475 = EOTF_1886a(param_8, param_9, param_10, param_11);
    color.z = _1475;
    return color;
}

highp mat3 RGB_to_XYZ_mat(highp mat3 primaries)
{
    highp vec3 T = vec3(0.950457394123077392578125, 1.0, 1.089436054229736328125) * inverse(primaries);
    highp mat3 TB = mat3(vec3(T.x, 0.0, 0.0), vec3(0.0, T.y, 0.0), vec3(0.0, 0.0, T.z));
    return TB * primaries;
}

highp vec3 wp_adjust(highp vec3 RGB, highp float temperature, highp mat3 primaries, highp mat3 display)
{
    highp float temp3 = 1000.0 / temperature;
    highp float temp6 = 1000000.0 / pow(temperature, 2.0);
    highp float temp9 = 1000000000.0 / pow(temperature, 3.0);
    highp vec3 wp = vec3(1.0);
    highp float _1204;
    if (temperature < 5500.0)
    {
        _1204 = ((0.24405799806118011474609375 + (0.09899710118770599365234375 * temp3)) + (2.9654500484466552734375 * temp6)) - (4.59673023223876953125 * temp9);
    }
    else
    {
        highp float _1224;
        if (temperature < 8000.0)
        {
            _1224 = ((0.20003299415111541748046875 + (0.95456302165985107421875 * temp3)) - (2.5316898822784423828125 * temp6)) + (7.08578014373779296875 * temp9);
        }
        else
        {
            _1224 = ((0.23704500496387481689453125 + (0.24374400079250335693359375 * temp3)) + (1.940619945526123046875 * temp6)) - (2.1100399494171142578125 * temp9);
        }
        _1204 = _1224;
    }
    wp.x = _1204;
    wp.y = (((-0.2752749919891357421875) + (2.873960018157958984375 * wp.x)) - (3.0203399658203125 * pow(wp.x, 2.0))) + (0.0297407992184162139892578125 * pow(wp.x, 3.0));
    wp.z = (1.0 - wp.x) - wp.y;
    highp vec3 VKV = (vec3(wp.x / wp.y, 1.0, wp.z / wp.y) * mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125))) / vec3(0.1288742125034332275390625, 1.87570583820343017578125, 1.0353133678436279296875);
    highp mat3 VK = mat3(vec3(VKV.x, 0.0, 0.0), vec3(0.0, VKV.y, 0.0), vec3(0.0, 0.0, VKV.z));
    highp mat3 _1327 = inverse(mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125)));
    highp mat3 CAM = mat3(vec3(0.4012880027294158935546875, -0.2502680122852325439453125, -0.00207899999804794788360595703125), vec3(0.650173008441925048828125, 1.20441401004791259765625, 0.04895199835300445556640625), vec3(-0.0514609999954700469970703125, 0.0458539985120296478271484375, 0.95312702655792236328125)) * (VK * _1327);
    highp mat3 param = primaries;
    highp mat3 mata = RGB_to_XYZ_mat(param);
    highp mat3 param_1 = display;
    highp mat3 matb = RGB_to_XYZ_mat(param_1);
    return RGB * ((mata * CAM) * inverse(matb));
}

highp vec3 RGB_to_XYZ(highp vec3 RGB, highp mat3 primaries)
{
    highp mat3 param = primaries;
    return RGB * RGB_to_XYZ_mat(param);
}

highp float SatMask(highp float color_r, highp float color_g, highp float color_b)
{
    highp float max_rgb = max(color_r, max(color_g, color_b));
    highp float min_rgb = min(color_r, min(color_g, color_b));
    highp float msk = clamp((max_rgb - min_rgb) / (max_rgb + min_rgb), 0.0, 1.0);
    return msk;
}

highp vec3 GamutCompression(highp vec3 rgb, highp float grey)
{
    highp vec3 beam = max(vec3(0.0), vec3(global.g_CRT_bg, (global.g_CRT_bb + global.g_CRT_br) / 2.0, (global.g_CRT_br + global.g_CRT_bg) / 2.0));
    highp vec3 sat = max(vec3(0.0), vec3(global.g_satg, (global.g_satb + global.g_satr) / 2.0, (global.g_satr + global.g_satg) / 2.0) + vec3(1.0));
    highp float temp = (max(0.0, abs(global.wp_temperature - 7000.0) - 1000.0) / 825.0) + 1.0;
    highp vec3 _1832;
    if (global.wp_temperature < 7000.0)
    {
        _1832 = vec3(1.0, temp, ((temp - 1.0) / 2.0) + 1.0);
    }
    else
    {
        _1832 = vec3(((temp - 1.0) / 2.0) + 1.0, temp, 1.0);
    }
    highp vec3 WPD = _1832;
    sat = ((sat * beam) * max(0.0, params.g_sat + 1.0)) * WPD;
    highp mat2x3 LimThres = mat2x3(vec3(0.100000001490116119384765625), vec3(0.125));
    if (params.g_space_out < 1.0)
    {
        highp mat2x3 _1881;
        if (params.g_crtgamut == 3.0)
        {
            _1881 = mat2x3(vec3(0.0, 0.044064998626708984375, 0.0), vec3(0.0, 0.095637999475002288818359375, 0.0));
        }
        else
        {
            highp mat2x3 _1893;
            if (params.g_crtgamut == 2.0)
            {
                _1893 = mat2x3(vec3(0.0069099999964237213134765625, 0.09213300049304962158203125, 0.0), vec3(0.0398360006511211395263671875, 0.12138999998569488525390625, 0.0));
            }
            else
            {
                highp mat2x3 _1907;
                if (params.g_crtgamut == 1.0)
                {
                    _1907 = mat2x3(vec3(0.01808300055563449859619140625, 0.0594890005886554718017578125, 0.01791100017726421356201171875), vec3(0.06656999886035919189453125, 0.10599599778652191162109375, 0.06627599895000457763671875));
                }
                else
                {
                    highp mat2x3 _1923;
                    if (params.g_crtgamut == (-1.0))
                    {
                        _1923 = mat2x3(vec3(0.014946999959647655487060546875, 0.098571002483367919921875, 0.01791100017726421356201171875), vec3(0.0608029998838901519775390625, 0.123792998492717742919921875, 0.06627599895000457763671875));
                    }
                    else
                    {
                        highp mat2x3 _1938;
                        if (params.g_crtgamut == (-2.0))
                        {
                            _1938 = mat2x3(vec3(0.0040730000473558902740478515625, 0.03030700050294399261474609375, 0.0126970000565052032470703125), vec3(0.02822200022637844085693359375, 0.08307500183582305908203125, 0.056028999388217926025390625));
                        }
                        else
                        {
                            highp mat2x3 _1955;
                            if (params.g_crtgamut == (-3.0))
                            {
                                _1955 = mat2x3(vec3(0.0184240005910396575927734375, 0.0534689985215663909912109375, 0.01684099994599819183349609375), vec3(0.067146003246307373046875, 0.1022939980030059814453125, 0.06439299881458282470703125));
                            }
                            else
                            {
                                _1955 = LimThres;
                            }
                            _1938 = _1955;
                        }
                        _1923 = _1938;
                    }
                    _1907 = _1923;
                }
                _1893 = _1907;
            }
            _1881 = _1893;
        }
        LimThres = _1881;
    }
    else
    {
        if (params.g_space_out == 1.0)
        {
            highp mat2x3 _1984;
            if (params.g_crtgamut == 3.0)
            {
                _1984 = mat2x3(vec3(0.0, 0.2342289984226226806640625, 0.007679999805986881256103515625), vec3(0.0, 0.15498299896717071533203125, 0.0424459986388683319091796875));
            }
            else
            {
                highp mat2x3 _1998;
                if (params.g_crtgamut == 2.0)
                {
                    _1998 = mat2x3(vec3(0.078525997698307037353515625, 0.108432002365589141845703125, 0.0061429999768733978271484375), vec3(0.1157310009002685546875, 0.12719400227069854736328125, 0.0370390005409717559814453125));
                }
                else
                {
                    highp mat2x3 _2014;
                    if (params.g_crtgamut == 1.0)
                    {
                        _2014 = mat2x3(vec3(0.02153100073337554931640625, 0.23718400299549102783203125, 0.013465999625623226165771484375), vec3(0.0720179975032806396484375, 0.155438005924224853515625, 0.0577309988439083099365234375));
                    }
                    else
                    {
                        highp mat2x3 _2030;
                        if (params.g_crtgamut == (-1.0))
                        {
                            _2030 = mat2x3(vec3(0.0516400001943111419677734375, 0.10333199799060821533203125, 0.01355000026524066925048828125), vec3(0.101092003285884857177734375, 0.1254740059375762939453125, 0.057911999523639678955078125));
                        }
                        else
                        {
                            highp mat2x3 _2046;
                            if (params.g_crtgamut == (-2.0))
                            {
                                _2046 = mat2x3(vec3(0.0327170006930828094482421875, 0.525361001491546630859375, 0.02392799966037273406982421875), vec3(0.085608996450901031494140625, 0.18449099361896514892578125, 0.075381003320217132568359375));
                            }
                            else
                            {
                                highp mat2x3 _2062;
                                if (params.g_crtgamut == (-3.0))
                                {
                                    _2062 = mat2x3(vec3(0.0, 0.377521991729736328125, 0.043076001107692718505859375), vec3(0.0, 0.17238999903202056884765625, 0.094873003661632537841796875));
                                }
                                else
                                {
                                    _2062 = LimThres;
                                }
                                _2046 = _2062;
                            }
                            _2030 = _2046;
                        }
                        _2014 = _2030;
                    }
                    _1998 = _2014;
                }
                _1984 = _1998;
            }
            LimThres = _1984;
        }
    }
    highp vec3 th = vec3(1.0) - (LimThres[1] * ((sat * 0.4000000059604644775390625) + vec3(0.300000011920928955078125)));
    highp vec3 dl = vec3(1.0) + (LimThres[0] * sat);
    highp vec3 s = (vec3(1.0) - th) / sqrt(max(vec3(1.00100004673004150390625), dl) - vec3(1.0));
    highp float ac = max(rgb.x, max(rgb.y, rgb.z));
    highp vec3 _2123;
    if (ac == 0.0)
    {
        _2123 = vec3(0.0);
    }
    else
    {
        _2123 = (vec3(ac) - rgb) / vec3(abs(ac));
    }
    highp vec3 d = _2123;
    highp vec3 sf = ((s * sqrt((d - th) + ((s * s) / vec3(4.0)))) - (s * sqrt((s * s) / vec3(4.0)))) + th;
    highp float _2166;
    if (d.x < th.x)
    {
        _2166 = d.x;
    }
    else
    {
        _2166 = sf.x;
    }
    highp vec3 cd;
    cd.x = _2166;
    highp float _2181;
    if (d.y < th.y)
    {
        _2181 = d.y;
    }
    else
    {
        _2181 = sf.y;
    }
    cd.y = _2181;
    highp float _2196;
    if (d.z < th.z)
    {
        _2196 = d.z;
    }
    else
    {
        _2196 = sf.z;
    }
    cd.z = _2196;
    return mix(rgb, vec3(ac) - (cd * abs(ac)), vec3(pow(grey, 1.0 / params.g_CRT_l)));
}

highp vec3 XYZtoYxy(highp vec3 XYZ)
{
    highp float XYZrgb = (XYZ.x + XYZ.y) + XYZ.z;
    highp float _1122;
    if (XYZrgb <= 0.0)
    {
        _1122 = 0.3804999887943267822265625;
    }
    else
    {
        _1122 = XYZ.x / XYZrgb;
    }
    highp float Yxyg = _1122;
    highp float _1135;
    if (XYZrgb <= 0.0)
    {
        _1135 = 0.3768999874591827392578125;
    }
    else
    {
        _1135 = XYZ.y / XYZrgb;
    }
    highp float Yxyb = _1135;
    return vec3(XYZ.y, Yxyg, Yxyb);
}

highp float moncurve_r(inout highp float color, highp float gamma, highp float offs)
{
    color = clamp(color, 0.0, 1.0);
    highp float yb = pow((offs * gamma) / ((gamma - 1.0) * (1.0 + offs)), gamma);
    highp float rs = pow((gamma - 1.0) / offs, gamma - 1.0) * pow((1.0 + offs) / gamma, gamma);
    highp float _1558;
    if (color > yb)
    {
        _1558 = ((1.0 + offs) * pow(color, 1.0 / gamma)) - offs;
    }
    else
    {
        _1558 = color * rs;
    }
    color = _1558;
    return color;
}

highp float contrast_sigmoid(inout highp float color, inout highp float cont, highp float pivot)
{
    cont = pow(cont + 1.0, 3.0);
    highp float knee = 1.0 / (1.0 + exp(cont * pivot));
    highp float shldr = 1.0 / (1.0 + exp(cont * (pivot - 1.0)));
    color = ((1.0 / (1.0 + exp(cont * (pivot - color)))) - knee) / (shldr - knee);
    return color;
}

highp float moncurve_f(inout highp float color, highp float gamma, highp float offs)
{
    color = clamp(color, 0.0, 1.0);
    highp float fs = ((gamma - 1.0) / offs) * pow((offs * gamma) / ((gamma - 1.0) * (1.0 + offs)), gamma);
    highp float xb = offs / (gamma - 1.0);
    highp float _1507;
    if (color > xb)
    {
        _1507 = pow((color + offs) / (1.0 + offs), gamma);
    }
    else
    {
        _1507 = color * fs;
    }
    color = _1507;
    return color;
}

highp vec3 YxytoXYZ(highp vec3 Yxy)
{
    highp float Xs = Yxy.x * (Yxy.y / Yxy.z);
    highp float Xsz = (Yxy.x <= 0.0) ? 0.0 : 1.0;
    highp vec3 XYZ = vec3(Xsz) * vec3(Xs, Yxy.x, ((Xs / Yxy.y) - Xs) - Yxy.x);
    return XYZ;
}

highp vec3 XYZ_to_RGB(highp vec3 XYZ, highp mat3 primaries)
{
    highp mat3 param = primaries;
    return XYZ * inverse(RGB_to_XYZ_mat(param));
}

highp float rolled_gain(inout highp float color, highp float gain)
{
    highp float gx = abs(gain) + 0.001000000047497451305389404296875;
    highp float _1686;
    if (gain > 0.0)
    {
        _1686 = 0.5 / (gx / 2.0);
    }
    else
    {
        _1686 = 0.5 / gx;
    }
    highp float anch = _1686;
    highp float _1698;
    if (gain > 0.0)
    {
        _1698 = color * ((color - anch) / (1.0 - anch));
    }
    else
    {
        _1698 = (color * ((1.0 - anch) / (color - anch))) * (1.0 - gain);
    }
    color = _1698;
    return color;
}

highp vec3 rolled_gain_v3(inout highp vec3 color, highp float gain)
{
    highp float param = color.x;
    highp float param_1 = gain;
    highp float _1730 = rolled_gain(param, param_1);
    color.x = _1730;
    highp float param_2 = color.y;
    highp float param_3 = gain;
    highp float _1737 = rolled_gain(param_2, param_3);
    color.y = _1737;
    highp float param_4 = color.z;
    highp float param_5 = gain;
    highp float _1744 = rolled_gain(param_4, param_5);
    color.z = _1744;
    return color;
}

highp vec3 moncurve_r_f3(inout highp vec3 color, highp float gamma, highp float offs)
{
    highp float param = color.x;
    highp float param_1 = gamma;
    highp float param_2 = offs;
    highp float _1585 = moncurve_r(param, param_1, param_2);
    color.x = _1585;
    highp float param_3 = color.y;
    highp float param_4 = gamma;
    highp float param_5 = offs;
    highp float _1594 = moncurve_r(param_3, param_4, param_5);
    color.y = _1594;
    highp float param_6 = color.z;
    highp float param_7 = gamma;
    highp float param_8 = offs;
    highp float _1603 = moncurve_r(param_6, param_7, param_8);
    color.z = _1603;
    return color;
}

void main()
{
    FOLLOW_MODE_SCALE_AND_POS = 0.0;
    FOLLOW_MODE_EXACT = 1.0;
    NEGATIVE_CROP_EXPAND_MULTIPLIER = 0.5;
    MAX_NEGATIVE_CROP = 0.5;
    DEFAULT_SCREEN_ASPECT = 1.3329918384552001953125;
    DEFAULT_BEZEL_ASPECT = 1.32272231578826904296875;
    DEFAULT_SCREEN_SCALE = vec2(0.0);
    DEFAULT_BEZEL_SCALE = vec2(0.0);
    INFOCACHE_MAX_INDEX = 4;
    CACHE_INFO_CHANGED = false;
    CURRENT_FRAME_FROM_CACHE_INFO = 0.0;
    TUBE_DIFFUSE_MASK = 0.0;
    TUBE_MASK = 0.0;
    BEZEL_MASK = 0.0;
    INSIDE_BEZEL_MASK = 0.0;
    OUTSIDE_TUBE_MASK_FOR_IMAGE = 0.0;
    FRAME_MASK = 0.0;
    FRAME_MASK_FOR_IMAGE = 0.0;
    OUTSIDE_BEZEL_MASK = 0.0;
    OUTSIDE_FRAME_MASK_FOR_IMAGE = 0.0;
    OUTSIDE_FRAME_MASK = 0.0;
    CUTOUT_MASK = 0.0;
    SCREEN_INDEX = 1.0;
    SCREEN_ASPECT = 1.0;
    SCREEN_SCALE = vec2(1.0);
    SCREEN_SCALE_WITH_ZOOM = vec2(1.0);
    SCREEN_POS_OFFSET = vec2(0.1500000059604644775390625);
    SCREEN_SCALE_2ND_SCREEN = vec2(1.0);
    SCREEN_POS_OFFSET_1ST_SCREEN = vec2(0.1500000059604644775390625);
    SCREEN_POS_OFFSET_2ND_SCREEN = vec2(0.1500000059604644775390625);
    VIEWPORT_SCALE = vec2(1.0);
    VIEWPORT_POS = vec2(1.0);
    TUBE_SCALE = vec2(1.0);
    TUBE_DIFFUSE_SCALE = vec2(1.0);
    TUBE_DIFFUSE_ASPECT = 1.0;
    TUBE_DIFFUSE_SCALE_1ST_SCREEN = vec2(1.0);
    TUBE_DIFFUSE_SCALE_2ND_SCREEN = vec2(1.0);
    FRAME_SCALE = vec2(1.0);
    BEZEL_OUTSIDE_SCALE = vec2(0.5);
    BACKGROUND_SCALE = vec2(0.5);
    LED_SCALE = vec2(0.5);
    DEVICE_SCALE = vec2(0.5);
    DEVICELED_SCALE = vec2(0.5);
    DECAL_SCALE = vec2(0.5);
    CAB_GLASS_SCALE = vec2(0.5);
    TOP_IMAGE_SCALE = vec2(0.5);
    AVERAGE_LUMA = 0.0;
    USE_VERTICAL_SCANLINES = 0.0;
    SAMPLING_SCANLINE_DIR_MULT = 0.0;
    SAMPLING_OPPOSITE_DIR_MULT = 0.0;
    CORE_SIZE = vec2(1.0);
    ROTATED_CORE_ORIGINAL_SIZE = vec2(1.0);
    ROTATED_CORE_PREPPED_SIZE = vec2(1.0);
    ROTATED_DEREZED_SIZE = vec2(1.0);
    CROPPED_UNROTATED_SIZE = vec2(1.0);
    CROPPED_UNROTATED_SIZE_WITH_RES_MULT = vec2(1.0);
    CROPPED_ROTATED_SIZE = vec2(1.0);
    CROPPED_ROTATED_SIZE_WITH_RES_MULT = vec2(1.0);
    CROPPED_ROTATED_SIZE_WITH_RES_MULT_FEEDBACK = vec2(1.0);
    SAMPLE_AREA_START_PIXEL_COORD = vec2(1.0);
    SCREEN_SIZE = vec2(1.0);
    VIEWPORT_UNSCALED_COORD = vec2(0.5);
    SCREEN_COORD = vec2(0.5);
    TUBE_COORD = vec2(0.5);
    TUBE_DIFFUSE_COORD = vec2(0.5);
    TUBE_DIFFUSE_COORD_MIXED_POS = vec2(0.5);
    BEZEL_OUTSIDE_COORD = vec2(0.5);
    BACKGROUND_COORD = vec2(0.5);
    DEVICE_COORD = vec2(0.5);
    DEVICELED_COORD = vec2(0.5);
    LED_COORD = vec2(0.5);
    DECAL_COORD = vec2(0.5);
    CAB_GLASS_COORD = vec2(0.5);
    TOP_IMAGE_COORD = vec2(0.5);
    SCREEN_CURVED_COORD = vec2(0.5);
    TUBE_CURVED_COORD = vec2(0.5);
    TUBE_DIFFUSE_CURVED_COORD = vec2(0.5);
    BEZEL_OUTSIDE_CURVED_COORD = vec2(0.5);
    FRAME_OUTSIDE_CURVED_COORD = vec2(0.5);
    BACKGROUND_CURVED_COORD = vec2(0.5);
    LED_CURVED_COORD = vec2(0.5);
    DEVICE_CURVED_COORD = vec2(0.5);
    DEVICELED_CURVED_COORD = vec2(0.5);
    DECAL_CURVED_COORD = vec2(0.5);
    CAB_GLASS_CURVED_COORD = vec2(0.5);
    TOP_IMAGE_CURVED_COORD = vec2(0.5);
    HSM_RESOLUTION_DEBUG_ON = global.HSM_RESOLUTION_DEBUG_ON;
    HSM_GLOBAL_GRAPHICS_BRIGHTNESS = global.HSM_GLOBAL_GRAPHICS_BRIGHTNESS / 100.0;
    HSM_STATIC_LAYERS_GAMMA = global.HSM_STATIC_LAYERS_GAMMA;
    HSM_AMBIENT_LIGHTING_OPACITY = global.HSM_AMBIENT_LIGHTING_OPACITY / 100.0;
    HSM_AMBIENT1_OPACITY = ((global.HSM_AMBIENT1_OPACITY / 100.0) * global.HSM_AMBIENT_LIGHTING_OPACITY) / 100.0;
    HSM_AMBIENT2_OPACITY = ((global.HSM_AMBIENT2_OPACITY / 100.0) * global.HSM_AMBIENT_LIGHTING_OPACITY) / 100.0;
    HSM_AMBIENT_LIGHTING_SWAP_IMAGE_MODE = global.HSM_AMBIENT_LIGHTING_SWAP_IMAGE_MODE;
    HSM_SINDEN_BORDER_ON = global.HSM_SINDEN_BORDER_ON;
    HSM_SINDEN_BORDER_BRIGHTNESS = global.HSM_SINDEN_BORDER_BRIGHTNESS / 100.0;
    HSM_SINDEN_BORDER_THICKNESS = global.HSM_SINDEN_BORDER_THICKNESS / 100.0;
    HSM_SINDEN_BORDER_EMPTY_TUBE_COMPENSATION = global.HSM_SINDEN_BORDER_EMPTY_TUBE_COMPENSATION;
    HSM_VIEWPORT_ZOOM = global.HSM_VIEWPORT_ZOOM / 100.0;
    HSM_VIEWPORT_ZOOM_MASK = global.HSM_VIEWPORT_ZOOM_MASK;
    HSM_VIEWPORT_POSITION_X = ((-1.0) * global.HSM_VIEWPORT_POSITION_X) / 1000.0;
    HSM_VIEWPORT_POSITION_Y = ((-1.0) * global.HSM_VIEWPORT_POSITION_Y) / 1000.0;
    HSM_FLIP_VIEWPORT_VERTICAL = -((global.HSM_FLIP_VIEWPORT_VERTICAL * 2.0) - 1.0);
    HSM_FLIP_VIEWPORT_HORIZONTAL = -((global.HSM_FLIP_VIEWPORT_HORIZONTAL * 2.0) - 1.0);
    HSM_FLIP_CORE_VERTICAL = -((global.HSM_FLIP_CORE_VERTICAL * 2.0) - 1.0);
    HSM_FLIP_CORE_HORIZONTAL = -((global.HSM_FLIP_CORE_HORIZONTAL * 2.0) - 1.0);
    HSM_ROTATE_CORE_IMAGE = global.HSM_ROTATE_CORE_IMAGE;
    HSM_ASPECT_RATIO_ORIENTATION = global.HSM_ASPECT_RATIO_ORIENTATION;
    HSM_ASPECT_RATIO_MODE = global.HSM_ASPECT_RATIO_MODE;
    HSM_ASPECT_RATIO_EXPLICIT = global.HSM_ASPECT_RATIO_EXPLICIT;
    HSM_VERTICAL_PRESET = global.HSM_VERTICAL_PRESET;
    HSM_INT_SCALE_MAX_HEIGHT = global.HSM_INT_SCALE_MAX_HEIGHT / 100.0;
    HSM_NON_INTEGER_SCALE = global.HSM_NON_INTEGER_SCALE / 100.0;
    HSM_USE_PHYSICAL_SIZE_FOR_NON_INTEGER = global.HSM_USE_PHYSICAL_SIZE_FOR_NON_INTEGER;
    HSM_PHYSICAL_MONITOR_ASPECT_RATIO = global.HSM_PHYSICAL_MONITOR_ASPECT_RATIO;
    HSM_PHYSICAL_MONITOR_DIAGONAL_SIZE = global.HSM_PHYSICAL_MONITOR_DIAGONAL_SIZE;
    HSM_PHYSICAL_SIM_TUBE_DIAGONAL_SIZE = global.HSM_PHYSICAL_SIM_TUBE_DIAGONAL_SIZE;
    HSM_USE_IMAGE_FOR_PLACEMENT = global.HSM_USE_IMAGE_FOR_PLACEMENT;
    HSM_PLACEMENT_IMAGE_USE_HORIZONTAL = global.HSM_PLACEMENT_IMAGE_USE_HORIZONTAL;
    HSM_PLACEMENT_IMAGE_MODE = global.HSM_PLACEMENT_IMAGE_MODE;
    HSM_NON_INTEGER_SCALE_OFFSET = global.HSM_NON_INTEGER_SCALE_OFFSET / 100.0;
    HSM_USE_SNAP_TO_CLOSEST_INT_SCALE = global.HSM_USE_SNAP_TO_CLOSEST_INT_SCALE;
    highp float _407;
    if (HSM_USE_SNAP_TO_CLOSEST_INT_SCALE > 0.5)
    {
        _407 = global.HSM_SNAP_TO_CLOSEST_INT_SCALE_TOLERANCE / 100.0;
    }
    else
    {
        _407 = 0.0;
    }
    HSM_SNAP_TO_CLOSEST_INT_SCALE_TOLERANCE = _407;
    HSM_SCREEN_POSITION_X = global.HSM_SCREEN_POSITION_X / 1000.0;
    HSM_SCREEN_POSITION_Y = ((-1.0) * global.HSM_SCREEN_POSITION_Y) / 1000.0;
    HSM_CROP_MODE = global.HSM_CROP_MODE;
    HSM_CROP_PERCENT_ZOOM = global.HSM_CROP_PERCENT_ZOOM / 100.0;
    HSM_CROP_PERCENT_TOP = global.HSM_CROP_PERCENT_TOP / 100.0;
    HSM_CROP_PERCENT_BOTTOM = global.HSM_CROP_PERCENT_BOTTOM / 100.0;
    HSM_CROP_PERCENT_LEFT = global.HSM_CROP_PERCENT_LEFT / 100.0;
    HSM_CROP_PERCENT_RIGHT = global.HSM_CROP_PERCENT_RIGHT / 100.0;
    HSM_CROP_BLACK_THRESHOLD = global.HSM_CROP_BLACK_THRESHOLD / 100.0;
    HSM_CORE_RES_SAMPLING_MULT_SCANLINE_DIR = global.HSM_CORE_RES_SAMPLING_MULT_SCANLINE_DIR / 100.0;
    HSM_DOWNSAMPLE_BLUR_SCANLINE_DIR = global.HSM_DOWNSAMPLE_BLUR_SCANLINE_DIR / 100.0;
    HSM_CORE_RES_SAMPLING_MULT_OPPOSITE_DIR = global.HSM_CORE_RES_SAMPLING_MULT_OPPOSITE_DIR / 100.0;
    HSM_DOWNSAMPLE_BLUR_OPPOSITE_DIR = global.HSM_DOWNSAMPLE_BLUR_OPPOSITE_DIR / 100.0;
    HSM_SCANLINE_DIRECTION = global.HSM_SCANLINE_DIRECTION;
    HSM_USE_GEOM = 0.0;
    HSM_CURVATURE_MODE = global.HSM_CURVATURE_MODE;
    HSM_CURVATURE_3D_RADIUS = global.HSM_CURVATURE_3D_RADIUS / 100.0;
    HSM_CURVATURE_3D_VIEW_DIST = global.HSM_CURVATURE_3D_VIEW_DIST / 100.0;
    HSM_CURVATURE_3D_TILT_ANGLE_X = global.HSM_CURVATURE_3D_TILT_ANGLE_X / 100.0;
    HSM_CURVATURE_3D_TILT_ANGLE_Y = global.HSM_CURVATURE_3D_TILT_ANGLE_Y / 100.0;
    HSM_CRT_CURVATURE_SCALE = global.HSM_CRT_CURVATURE_SCALE / 100.0;
    HSM_CACHE_GRAPHICS_ON = global.HSM_CACHE_GRAPHICS_ON;
    HSM_CACHE_UPDATE_INDICATOR_MODE = global.HSM_CACHE_UPDATE_INDICATOR_MODE;
    HSM_AB_COMPARE_SHOW_MODE = global.HSM_AB_COMPARE_SHOW_MODE;
    HSM_AB_COMPARE_AREA = global.HSM_AB_COMPARE_AREA;
    HSM_AB_COMPARE_SPLIT_POSITION = global.HSM_AB_COMPARE_SPLIT_POSITION / 100.0;
    HSM_AB_COMPARE_FREEZE_CRT_TUBE = global.HSM_AB_COMPARE_FREEZE_CRT_TUBE;
    HSM_AB_COMPARE_FREEZE_GRAPHICS = global.HSM_AB_COMPARE_FREEZE_GRAPHICS;
    HSM_SHOW_PASS_INDEX = global.HSM_SHOW_PASS_INDEX;
    HSM_SHOW_PASS_APPLY_SCREEN_COORD = global.HSM_SHOW_PASS_APPLY_SCREEN_COORD;
    HSM_SHOW_PASS_ALPHA = global.HSM_SHOW_PASS_ALPHA;
    HSM_SCREEN_VIGNETTE_DUALSCREEN_VIS_MODE = global.HSM_SCREEN_VIGNETTE_DUALSCREEN_VIS_MODE;
    HSM_MONOCHROME_DUALSCREEN_VIS_MODE = global.HSM_MONOCHROME_DUALSCREEN_VIS_MODE;
    HSM_TUBE_DIFFUSE_MODE = global.HSM_TUBE_DIFFUSE_MODE;
    HSM_TUBE_DIFFUSE_IMAGE_AMOUNT = global.HSM_TUBE_DIFFUSE_IMAGE_AMOUNT / 100.0;
    HSM_TUBE_DIFFUSE_IMAGE_DUALSCREEN_VIS_MODE = global.HSM_TUBE_DIFFUSE_IMAGE_DUALSCREEN_VIS_MODE;
    HSM_TUBE_DIFFUSE_IMAGE_COLORIZE_ON = global.HSM_TUBE_DIFFUSE_IMAGE_COLORIZE_ON;
    HSM_TUBE_DIFFUSE_IMAGE_HUE = global.HSM_TUBE_DIFFUSE_IMAGE_HUE / 360.0;
    HSM_TUBE_DIFFUSE_IMAGE_SATURATION = global.HSM_TUBE_DIFFUSE_IMAGE_SATURATION / 100.0;
    HSM_TUBE_DIFFUSE_IMAGE_BRIGHTNESS = global.HSM_TUBE_DIFFUSE_IMAGE_BRIGHTNESS / 100.0;
    HSM_TUBE_DIFFUSE_IMAGE_GAMMA = global.HSM_TUBE_DIFFUSE_IMAGE_GAMMA;
    HSM_TUBE_DIFFUSE_IMAGE_AMBIENT_LIGHTING = global.HSM_TUBE_DIFFUSE_IMAGE_AMBIENT_LIGHTING / 100.0;
    HSM_TUBE_DIFFUSE_IMAGE_AMBIENT2_LIGHTING = global.HSM_TUBE_DIFFUSE_IMAGE_AMBIENT2_LIGHTING / 100.0;
    HSM_TUBE_DIFFUSE_IMAGE_SCALE = global.HSM_TUBE_DIFFUSE_IMAGE_SCALE / 100.0;
    HSM_TUBE_DIFFUSE_IMAGE_SCALE_X = global.HSM_TUBE_DIFFUSE_IMAGE_SCALE_X / 100.0;
    HSM_TUBE_DIFFUSE_IMAGE_ROTATION = global.HSM_TUBE_DIFFUSE_IMAGE_ROTATION;
    HSM_TUBE_SHADOW_IMAGE_ON = global.HSM_TUBE_SHADOW_IMAGE_ON;
    HSM_TUBE_SHADOW_IMAGE_OPACITY = global.HSM_TUBE_SHADOW_IMAGE_OPACITY / 100.0;
    HSM_TUBE_SHADOW_IMAGE_POS_X = global.HSM_TUBE_SHADOW_IMAGE_POS_X / 100.0;
    HSM_TUBE_SHADOW_IMAGE_POS_Y = global.HSM_TUBE_SHADOW_IMAGE_POS_Y / 100.0;
    HSM_TUBE_SHADOW_IMAGE_SCALE_X = global.HSM_TUBE_SHADOW_IMAGE_SCALE_X / 100.0;
    HSM_TUBE_SHADOW_IMAGE_SCALE_Y = global.HSM_TUBE_SHADOW_IMAGE_SCALE_Y / 100.0;
    HSM_TUBE_SHADOW_CURVATURE_SCALE = global.HSM_TUBE_SHADOW_CURVATURE_SCALE / 100.0;
    HSM_TUBE_STATIC_REFLECTION_IMAGE_ON = global.HSM_TUBE_STATIC_REFLECTION_IMAGE_ON;
    HSM_TUBE_STATIC_REFLECTION_IMAGE_DUALSCREEN_VIS_MODE = global.HSM_TUBE_STATIC_REFLECTION_IMAGE_DUALSCREEN_VIS_MODE;
    HSM_TUBE_STATIC_REFLECTION_IMAGE_OPACITY = global.HSM_TUBE_STATIC_REFLECTION_IMAGE_OPACITY / 100.0;
    HSM_TUBE_STATIC_OPACITY_DIFFUSE_MULTIPLY = global.HSM_TUBE_STATIC_OPACITY_DIFFUSE_MULTIPLY / 100.0;
    HSM_TUBE_STATIC_BLACK_LEVEL = (global.HSM_TUBE_STATIC_BLACK_LEVEL / 1000.0) + 1.0;
    HSM_TUBE_STATIC_AMBIENT_LIGHTING = global.HSM_TUBE_STATIC_AMBIENT_LIGHTING / 100.0;
    HSM_TUBE_STATIC_AMBIENT2_LIGHTING = global.HSM_TUBE_STATIC_AMBIENT2_LIGHTING / 100.0;
    HSM_TUBE_STATIC_SCALE = global.HSM_TUBE_STATIC_SCALE / 100.0;
    HSM_TUBE_STATIC_SCALE_X = global.HSM_TUBE_STATIC_SCALE_X / 100.0;
    HSM_TUBE_STATIC_POS_X = global.HSM_TUBE_STATIC_POS_X / (-1000.0);
    HSM_TUBE_STATIC_POS_Y = global.HSM_TUBE_STATIC_POS_Y / 1000.0;
    HSM_TUBE_STATIC_SHADOW_OPACITY = global.HSM_TUBE_STATIC_SHADOW_OPACITY / 100.0;
    HSM_TUBE_STATIC_DITHER_SAMPLES = global.HSM_TUBE_STATIC_DITHER_SAMPLES;
    HSM_TUBE_STATIC_DITHER_DISTANCE = global.HSM_TUBE_STATIC_DITHER_DISTANCE;
    HSM_TUBE_STATIC_DITHER_AMOUNT = global.HSM_TUBE_STATIC_DITHER_AMOUNT;
    HSM_TUBE_OPACITY = global.HSM_TUBE_OPACITY / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_ON = global.HSM_TUBE_COLORED_GEL_IMAGE_ON;
    HSM_TUBE_COLORED_GEL_IMAGE_SCALE = global.HSM_TUBE_COLORED_GEL_IMAGE_SCALE / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_FLIP_HORIZONTAL = -((global.HSM_TUBE_COLORED_GEL_IMAGE_FLIP_HORIZONTAL * 2.0) - 1.0);
    HSM_TUBE_COLORED_GEL_IMAGE_FLIP_VERTICAL = -((global.HSM_TUBE_COLORED_GEL_IMAGE_FLIP_VERTICAL * 2.0) - 1.0);
    HSM_TUBE_COLORED_GEL_IMAGE_DUALSCREEN_VIS_MODE = global.HSM_TUBE_COLORED_GEL_IMAGE_DUALSCREEN_VIS_MODE;
    HSM_TUBE_COLORED_GEL_IMAGE_MULTIPLY_AMOUNT = global.HSM_TUBE_COLORED_GEL_IMAGE_MULTIPLY_AMOUNT / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_ADDITIVE_AMOUNT = global.HSM_TUBE_COLORED_GEL_IMAGE_ADDITIVE_AMOUNT / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_AMOUNT = global.HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_AMOUNT / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_TRANSPARENCY_THRESHOLD = global.HSM_TUBE_COLORED_GEL_IMAGE_TRANSPARENCY_THRESHOLD / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_BRIGHTNESS = global.HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_BRIGHTNESS / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_VIGNETTE = global.HSM_TUBE_COLORED_GEL_IMAGE_NORMAL_VIGNETTE / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_FAKE_SCANLINE_AMOUNT = global.HSM_TUBE_COLORED_GEL_IMAGE_FAKE_SCANLINE_AMOUNT / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT_LIGHTING = global.HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT_LIGHTING / 100.0;
    HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT2_LIGHTING = global.HSM_TUBE_COLORED_GEL_IMAGE_AMBIENT2_LIGHTING / 100.0;
    HSM_SHOW_CRT_ON_TOP_OF_COLORED_GEL = 0.0;
    HSM_DUALSCREEN_MODE = global.HSM_DUALSCREEN_MODE;
    HSM_DUALSCREEN_CORE_IMAGE_SPLIT_MODE = global.HSM_DUALSCREEN_CORE_IMAGE_SPLIT_MODE;
    HSM_DUALSCREEN_CORE_IMAGE_SWAP_SCREENS = global.HSM_DUALSCREEN_CORE_IMAGE_SWAP_SCREENS;
    HSM_DUALSCREEN_CORE_IMAGE_SPLIT_OFFSET = global.HSM_DUALSCREEN_CORE_IMAGE_SPLIT_OFFSET / 1000.0;
    HSM_DUALSCREEN_VIEWPORT_SPLIT_LOCATION = global.HSM_DUALSCREEN_VIEWPORT_SPLIT_LOCATION / 1000.0;
    HSM_DUALSCREEN_SHIFT_POSITION_WITH_SCALE = global.HSM_DUALSCREEN_SHIFT_POSITION_WITH_SCALE;
    HSM_DUALSCREEN_POSITION_OFFSET_BETWEEN_SCREENS = global.HSM_DUALSCREEN_POSITION_OFFSET_BETWEEN_SCREENS / 1000.0;
    HSM_2ND_SCREEN_ASPECT_RATIO_MODE = global.HSM_2ND_SCREEN_ASPECT_RATIO_MODE;
    HSM_2ND_SCREEN_INDEPENDENT_SCALE = global.HSM_2ND_SCREEN_INDEPENDENT_SCALE;
    HSM_2ND_SCREEN_SCALE_OFFSET = global.HSM_2ND_SCREEN_SCALE_OFFSET / 100.0;
    HSM_2ND_SCREEN_POS_X = global.HSM_2ND_SCREEN_POS_X / 1000.0;
    HSM_2ND_SCREEN_POS_Y = global.HSM_2ND_SCREEN_POS_Y / 1000.0;
    HSM_2ND_SCREEN_CROP_PERCENT_ZOOM = global.HSM_2ND_SCREEN_CROP_PERCENT_ZOOM / 100.0;
    HSM_2ND_SCREEN_CROP_PERCENT_TOP = global.HSM_2ND_SCREEN_CROP_PERCENT_TOP / 100.0;
    HSM_2ND_SCREEN_CROP_PERCENT_BOTTOM = global.HSM_2ND_SCREEN_CROP_PERCENT_BOTTOM / 100.0;
    HSM_2ND_SCREEN_CROP_PERCENT_LEFT = global.HSM_2ND_SCREEN_CROP_PERCENT_LEFT / 100.0;
    HSM_2ND_SCREEN_CROP_PERCENT_RIGHT = global.HSM_2ND_SCREEN_CROP_PERCENT_RIGHT / 100.0;
    HSM_SCREEN_REFLECTION_SCALE = global.HSM_SCREEN_REFLECTION_SCALE / 100.0;
    HSM_SCREEN_REFLECTION_POS_X = global.HSM_SCREEN_REFLECTION_POS_X / 600.0;
    HSM_SCREEN_REFLECTION_POS_Y = global.HSM_SCREEN_REFLECTION_POS_Y / 600.0;
    HSM_AMBIENT1_HUE = global.HSM_AMBIENT1_HUE / 360.0;
    HSM_AMBIENT1_SATURATION = global.HSM_AMBIENT1_SATURATION / 100.0;
    HSM_AMBIENT1_VALUE = global.HSM_AMBIENT1_VALUE / 100.0;
    HSM_AMBIENT1_CONTRAST = global.HSM_AMBIENT1_CONTRAST / 100.0;
    HSM_AMBIENT1_SCALE_KEEP_ASPECT = global.HSM_AMBIENT1_SCALE_KEEP_ASPECT;
    HSM_AMBIENT1_SCALE_INHERIT_MODE = global.HSM_AMBIENT1_SCALE_INHERIT_MODE;
    HSM_AMBIENT1_SCALE = global.HSM_AMBIENT1_SCALE / 100.0;
    HSM_AMBIENT1_SCALE_X = global.HSM_AMBIENT1_SCALE_X / 100.0;
    HSM_AMBIENT1_ROTATE = global.HSM_AMBIENT1_ROTATE;
    HSM_AMBIENT1_MIRROR_HORZ = global.HSM_AMBIENT1_MIRROR_HORZ;
    HSM_AMBIENT1_POS_INHERIT_MODE = global.HSM_AMBIENT1_POS_INHERIT_MODE;
    HSM_AMBIENT1_POSITION_X = global.HSM_AMBIENT1_POSITION_X / (-1000.0);
    HSM_AMBIENT1_POSITION_Y = ((-1.0) * global.HSM_AMBIENT1_POSITION_Y) / (-1000.0);
    HSM_AMBIENT1_DITHERING_SAMPLES = 0.0;
    HSM_AMBIENT2_HUE = global.HSM_AMBIENT2_HUE / 360.0;
    HSM_AMBIENT2_SATURATION = global.HSM_AMBIENT2_SATURATION / 100.0;
    HSM_AMBIENT2_VALUE = global.HSM_AMBIENT2_VALUE / 100.0;
    HSM_AMBIENT2_CONTRAST = global.HSM_AMBIENT2_CONTRAST / 100.0;
    HSM_AMBIENT2_SCALE_KEEP_ASPECT = global.HSM_AMBIENT2_SCALE_KEEP_ASPECT;
    HSM_AMBIENT2_SCALE_INHERIT_MODE = global.HSM_AMBIENT2_SCALE_INHERIT_MODE;
    HSM_AMBIENT2_SCALE = global.HSM_AMBIENT2_SCALE / 100.0;
    HSM_AMBIENT2_SCALE_X = global.HSM_AMBIENT2_SCALE_X / 100.0;
    HSM_AMBIENT2_ROTATE = global.HSM_AMBIENT2_ROTATE;
    HSM_AMBIENT2_MIRROR_HORZ = global.HSM_AMBIENT2_MIRROR_HORZ;
    HSM_AMBIENT2_POS_INHERIT_MODE = global.HSM_AMBIENT2_POS_INHERIT_MODE;
    HSM_AMBIENT2_POSITION_X = global.HSM_AMBIENT2_POSITION_X / (-1000.0);
    HSM_AMBIENT2_POSITION_Y = ((-1.0) * global.HSM_AMBIENT2_POSITION_Y) / (-1000.0);
    HSM_BZL_OPACITY = global.HSM_BZL_OPACITY / 100.0;
    HSM_BZL_BLEND_MODE = global.HSM_BZL_BLEND_MODE;
    HSM_BZL_WIDTH = global.HSM_BZL_WIDTH * 0.0008623999892733991146087646484375;
    HSM_BZL_HEIGHT = global.HSM_BZL_HEIGHT * 0.000873200013302266597747802734375;
    HSM_BZL_INNER_CORNER_RADIUS_SCALE = global.HSM_BZL_INNER_CORNER_RADIUS_SCALE / 100.0;
    SOURCE_MATTE_PREMULTIPLIED = 0.0;
    SOURCE_MATTE_WHITE = 1.0;
    SOURCE_MATTE_NONE = 2.0;
    BLEND_MODE_OFF = 0.0;
    BLEND_MODE_NORMAL = 1.0;
    BLEND_MODE_ADD = 2.0;
    BLEND_MODE_MULTIPLY = 3.0;
    CURVATURE_MODE_OFF = 0.0;
    CURVATURE_MODE_2D = 1.0;
    CURVATURE_MODE_2D_CYLINDER = 2.0;
    CURVATURE_MODE_3D_1 = 3.0;
    CURVATURE_MODE_3D_2 = 4.0;
    CURVATURE_MODE_3D_CYLINDER = 5.0;
    highp float lum_exp = (params.g_lum_fix == 1.0) ? 1.066945552825927734375 : 1.0;
    highp vec4 src_rgba = texture(Source, vTexCoord);
    highp vec3 src = src_rgba.xyz * lum_exp;
    if (global.g_grade_on == 0.0)
    {
        FragColor = src_rgba;
        return;
    }
    highp vec3 _2359;
    if (global.g_SMS_bl > 0.0)
    {
        _2359 = pow(src, vec3(1.0, 1.0, 0.862068951129913330078125));
    }
    else
    {
        _2359 = src;
    }
    src = _2359;
    highp vec3 _2373;
    if (global.g_MD_Pal > 0.0)
    {
        highp float param = src.x;
        highp float param_1 = 2.5784199237823486328125;
        highp float param_2 = 0.5206739902496337890625;
        highp float _2383 = contrast_sigmoid_inv(param, param_1, param_2);
        highp float param_3 = src.y;
        highp float param_4 = 2.5784199237823486328125;
        highp float param_5 = 0.5206739902496337890625;
        highp float _2389 = contrast_sigmoid_inv(param_3, param_4, param_5);
        highp float param_6 = src.z;
        highp float param_7 = 2.5784199237823486328125;
        highp float param_8 = 0.5206739902496337890625;
        highp float _2395 = contrast_sigmoid_inv(param_6, param_7, param_8);
        _2373 = vec3(_2383, _2389, _2395);
    }
    else
    {
        _2373 = src;
    }
    src = _2373;
    bool NTSC_U = params.g_crtgamut < 2.0;
    highp float param_9 = 0.435812294483184814453125;
    highp float _2408 = Quantize8(param_9);
    highp float param_10 = 0.61585772037506103515625;
    highp float _2410 = Quantize8(param_10);
    highp vec2 UVmax = vec2(_2408, _2410);
    bvec2 _2417 = bvec2(NTSC_U);
    highp vec2 Ymax = vec2(_2417.x ? vec2(16.0, 235.0).x : vec2(0.0, 235.0).x, _2417.y ? vec2(16.0, 235.0).y : vec2(0.0, 235.0).y);
    highp vec3 param_11 = src;
    highp float param_12 = float(NTSC_U);
    highp vec3 param_13 = r601_YUV(param_11, param_12);
    highp vec3 _2427 = Quantize8_f3(param_13);
    highp vec3 col = clamp(_2427, vec3(Ymax.x, -UVmax.x, -UVmax.y), vec3(Ymax.y, UVmax.x, UVmax.y)) / vec3(255.0);
    highp float hue_radians = (params.g_hue_degrees * 3.1415927410125732421875) / 180.0;
    bool _2459 = col.z == 0.0;
    bool _2465;
    if (_2459)
    {
        _2465 = col.y == 0.0;
    }
    else
    {
        _2465 = _2459;
    }
    highp float _2466;
    if (_2465)
    {
        _2466 = 0.0;
    }
    else
    {
        _2466 = atan(col.z, col.y);
    }
    highp float hue = hue_radians + _2466;
    highp float chroma = sqrt((col.z * col.z) + (col.y * col.y));
    col.y = (mod(((chroma * cos(hue)) + 1.0) + params.g_U_SHIFT, 2.0) - 1.0) * params.g_U_MUL;
    col.z = (mod(((chroma * sin(hue)) + 1.0) + params.g_V_SHIFT, 2.0) - 1.0) * params.g_V_MUL;
    highp vec3 _2524;
    if (params.g_signal_type > 0.0)
    {
        highp vec3 param_14 = col;
        highp float param_15 = float(NTSC_U);
        highp vec3 _2532 = YUV_r601(param_14, param_15);
        highp vec3 param_16 = _2532;
        highp vec3 _2534 = Quantize8_f3(param_16);
        _2524 = max(_2534 / vec3(255.0), vec3(0.0));
    }
    else
    {
        _2524 = src;
    }
    col = _2524;
    highp vec3 param_17 = col;
    highp float param_18 = (-(100000.0 * log((72981.0 - (500000.0 / (3.0 * max(2.2999999523162841796875, params.g_CRT_l)))) / 9058.0))) / 945461.0;
    highp float param_19 = params.g_CRT_b;
    highp float param_20 = params.g_CRT_c;
    highp vec3 _2569 = EOTF_1886a_f3(param_17, param_18, param_19, param_20);
    col = _2569;
    highp vec4 screen = vec4(max(col, vec3(0.0)), 1.0);
    highp mat4 color = mat4(vec4(params.wlr, params.rg, params.rb, 0.0), vec4(params.gr, params.wlg, params.gb, 0.0), vec4(params.br, params.bg, params.wlb, 0.0), vec4(params.blr / 20.0, params.blg / 20.0, params.blb / 20.0, 0.0));
    screen *= transpose(color);
    highp mat3 m_in;
    if (params.g_crtgamut == (-3.0))
    {
        m_in = mat3(vec3(0.62999999523162841796875, 0.310000002384185791015625, 0.1550000011920928955078125), vec3(0.3400000035762786865234375, 0.5950000286102294921875, 0.070000000298023223876953125), vec3(0.02999999932944774627685546875, 0.0949999988079071044921875, 0.77499997615814208984375));
    }
    else
    {
        if (params.g_crtgamut == (-2.0))
        {
            m_in = mat3(vec3(0.63999998569488525390625, 0.3409999907016754150390625, 0.1500000059604644775390625), vec3(0.3350000083446502685546875, 0.586000025272369384765625, 0.070000000298023223876953125), vec3(0.02500000037252902984619140625, 0.07299999892711639404296875, 0.7799999713897705078125));
        }
        else
        {
            if (params.g_crtgamut == (-1.0))
            {
                m_in = mat3(vec3(0.647000014781951904296875, 0.282000005245208740234375, 0.14720000326633453369140625), vec3(0.342999994754791259765625, 0.62000000476837158203125, 0.06419999897480010986328125), vec3(0.00999999977648258209228515625, 0.097999997437000274658203125, 0.788600027561187744140625));
            }
            else
            {
                if (params.g_crtgamut == 1.0)
                {
                    m_in = mat3(vec3(0.666100025177001953125, 0.3134000003337860107421875, 0.14720000326633453369140625), vec3(0.332899987697601318359375, 0.630999982357025146484375, 0.06419999897480010986328125), vec3(0.001000000047497451305389404296875, 0.0555999986827373504638671875, 0.788600027561187744140625));
                }
                else
                {
                    if (params.g_crtgamut == 2.0)
                    {
                        m_in = mat3(vec3(0.625, 0.2800000011920928955078125, 0.15199999511241912841796875), vec3(0.3499999940395355224609375, 0.605000019073486328125, 0.061999998986721038818359375), vec3(0.02500000037252902984619140625, 0.115000002086162567138671875, 0.7860000133514404296875));
                    }
                    else
                    {
                        if (params.g_crtgamut == 3.0)
                        {
                            m_in = mat3(vec3(0.63999998569488525390625, 0.2899999916553497314453125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.10999999940395355224609375, 0.790000021457672119140625));
                        }
                        else
                        {
                            m_in = mat3(vec3(0.63999998569488525390625, 0.300000011920928955078125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.100000001490116119384765625, 0.790000021457672119140625));
                        }
                    }
                }
            }
        }
    }
    highp mat3 m_ou;
    if (params.g_space_out == 1.0)
    {
        m_ou = mat3(vec3(0.680000007152557373046875, 0.26499998569488525390625, 0.1500000059604644775390625), vec3(0.319999992847442626953125, 0.689999997615814208984375, 0.0599999986588954925537109375), vec3(0.0, 0.04500000178813934326171875, 0.790000021457672119140625));
    }
    else
    {
        if (params.g_space_out == 2.0)
        {
            m_ou = mat3(vec3(0.70791780948638916015625, 0.17023719847202301025390625, 0.1313706338405609130859375), vec3(0.29202711582183837890625, 0.7965185642242431640625, 0.0458759777247905731201171875), vec3(5.5099000746849924325942993164062e-05, 0.0332442633807659149169921875, 0.822753369808197021484375));
        }
        else
        {
            if (params.g_space_out == 3.0)
            {
                m_ou = mat3(vec3(0.63999998569488525390625, 0.20999999344348907470703125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.709999978542327880859375, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.07999999821186065673828125, 0.790000021457672119140625));
            }
            else
            {
                m_ou = mat3(vec3(0.63999998569488525390625, 0.300000011920928955078125, 0.1500000059604644775390625), vec3(0.3300000131130218505859375, 0.60000002384185791015625, 0.0599999986588954925537109375), vec3(0.02999999932944774627685546875, 0.100000001490116119384765625, 0.790000021457672119140625));
            }
        }
    }
    bool _2792 = (params.g_signal_type == 0.0) && ((all(equal(m_in[0], m_ou[0])) && all(equal(m_in[1], m_ou[1]))) && all(equal(m_in[2], m_ou[2])));
    bool _2799;
    if (_2792)
    {
        _2799 = 6499.0 < global.wp_temperature;
    }
    else
    {
        _2799 = _2792;
    }
    bool _2806;
    if (_2799)
    {
        _2806 = global.wp_temperature < 6505.0;
    }
    else
    {
        _2806 = _2799;
    }
    highp vec3 _2807;
    if (_2806)
    {
        _2807 = screen.xyz;
    }
    else
    {
        highp vec3 param_21 = screen.xyz;
        highp float param_22 = global.wp_temperature;
        highp mat3 param_23 = m_in;
        highp mat3 param_24 = m_ou;
        _2807 = wp_adjust(param_21, param_22, param_23, param_24);
    }
    col = _2807;
    highp mat3 param_25 = m_in;
    highp vec3 coeff = RGB_to_XYZ_mat(param_25)[1];
    highp vec3 param_26 = screen.xyz;
    highp mat3 param_27 = m_in;
    highp vec3 src_h = RGB_to_XYZ(param_26, param_27) * mat3(vec3(0.40020000934600830078125, 0.707499980926513671875, -0.080700002610683441162109375), vec3(-0.22800000011920928955078125, 1.14999997615814208984375, 0.061200000345706939697265625), vec3(0.0, 0.0, 0.918399989604949951171875));
    highp float _2852;
    if (src_h.x >= 0.0)
    {
        _2852 = pow(src_h.x, 0.430000007152557373046875);
    }
    else
    {
        _2852 = -pow(-src_h.x, 0.430000007152557373046875);
    }
    src_h.x = _2852;
    highp float _2870;
    if (src_h.y >= 0.0)
    {
        _2870 = pow(src_h.y, 0.430000007152557373046875);
    }
    else
    {
        _2870 = -pow(-src_h.y, 0.430000007152557373046875);
    }
    src_h.y = _2870;
    highp float _2887;
    if (src_h.z >= 0.0)
    {
        _2887 = pow(src_h.z, 0.430000007152557373046875);
    }
    else
    {
        _2887 = -pow(-src_h.z, 0.430000007152557373046875);
    }
    src_h.z = _2887;
    src_h *= mat3(vec3(0.4000000059604644775390625, 0.4000000059604644775390625, 0.20000000298023223876953125), vec3(4.4549999237060546875, -4.8509998321533203125, 0.3959999978542327880859375), vec3(0.805599987506866455078125, 0.3571999967098236083984375, -1.16279995441436767578125));
    highp float hue_at = atan(src_h.z, src_h.y);
    chroma = sqrt((src_h.z * src_h.z) + (src_h.y * src_h.y));
    highp float hue_radians_r = 5.58505344390869140625;
    highp float hue_r = cos(hue_at + hue_radians_r);
    highp float hue_radians_g = 3.8397243022918701171875;
    highp float hue_g = cos(hue_at + hue_radians_g);
    highp float hue_radians_b = 1.74532926082611083984375;
    highp float hue_b = cos(hue_at + hue_radians_b);
    highp float msk = dot(clamp((vec3(hue_r, hue_g, hue_b) * chroma) * 2.0, vec3(0.0), vec3(1.0)), -vec3(global.g_satr, global.g_satg, global.g_satb));
    src_h = mix(col, vec3(dot(coeff, col)), vec3(msk));
    highp float _2986;
    if (params.g_vibr < 0.0)
    {
        highp float param_28 = src_h.x;
        highp float param_29 = src_h.y;
        highp float param_30 = src_h.z;
        _2986 = 1.0 - (abs(SatMask(param_28, param_29, param_30) - 1.0) * abs(params.g_vibr));
    }
    else
    {
        highp float param_31 = src_h.x;
        highp float param_32 = src_h.y;
        highp float param_33 = src_h.z;
        _2986 = 1.0 - (SatMask(param_31, param_32, param_33) * params.g_vibr);
    }
    highp float sat_msk = _2986;
    highp float sat = params.g_sat + 1.0;
    highp float msat = 1.0 - sat;
    highp float msatx = msat * coeff.x;
    highp float msaty = msat * coeff.y;
    highp float msatz = msat * coeff.z;
    highp mat3 adjust = mat3(vec3(msatx + sat, msatx, msatx), vec3(msaty, msaty + sat, msaty), vec3(msatz, msatz, msatz + sat));
    src_h = mix(src_h, adjust * src_h, vec3(clamp(sat_msk, 0.0, 1.0)));
    src_h *= vec3(global.g_CRT_br, global.g_CRT_bg, global.g_CRT_bb);
    highp mat3 param_34 = m_ou;
    coeff = RGB_to_XYZ_mat(param_34)[1];
    highp vec3 _3087;
    if (global.g_GCompress == 1.0)
    {
        highp vec3 param_35 = src_h;
        highp float param_36 = dot(coeff, src_h);
        _3087 = clamp(GamutCompression(param_35, param_36), vec3(0.0), vec3(1.0));
    }
    else
    {
        _3087 = clamp(src_h, vec3(0.0), vec3(1.0));
    }
    src_h = _3087;
    highp vec3 param_37 = src_h;
    highp mat3 param_38 = m_ou;
    highp vec3 param_39 = RGB_to_XYZ(param_37, param_38);
    highp vec3 Yxy = XYZtoYxy(param_39);
    highp float param_40 = Yxy.x;
    highp float param_41 = 2.400000095367431640625;
    highp float param_42 = 0.054999999701976776123046875;
    highp float _3122 = moncurve_r(param_40, param_41, param_42);
    highp float toGamma = clamp(_3122, 0.0, 1.0);
    highp float _3127;
    if (Yxy.x > 0.5)
    {
        highp float param_43 = toGamma;
        highp float param_44 = 2.2999999523162841796875;
        highp float param_45 = 0.5;
        highp float _3134 = contrast_sigmoid_inv(param_43, param_44, param_45);
        _3127 = _3134;
    }
    else
    {
        _3127 = toGamma;
    }
    toGamma = _3127;
    highp float _3142;
    if (params.g_cntrst > 0.0)
    {
        highp float param_46 = toGamma;
        highp float param_47 = params.g_cntrst;
        highp float param_48 = params.g_mid;
        highp float _3153 = contrast_sigmoid(param_46, param_47, param_48);
        _3142 = _3153;
    }
    else
    {
        highp float param_49 = toGamma;
        highp float param_50 = params.g_cntrst;
        highp float param_51 = params.g_mid;
        highp float _3163 = contrast_sigmoid_inv(param_49, param_50, param_51);
        _3142 = _3163;
    }
    highp float sigmoid = _3142;
    highp float param_52 = sigmoid;
    highp float param_53 = 2.400000095367431640625;
    highp float param_54 = 0.054999999701976776123046875;
    highp float _3170 = moncurve_f(param_52, param_53, param_54);
    highp vec3 contrast = vec3(_3170, Yxy.y, Yxy.z);
    highp vec3 param_55 = contrast;
    highp vec3 param_56 = YxytoXYZ(param_55);
    highp mat3 param_57 = m_ou;
    highp vec3 XYZsrgb = XYZ_to_RGB(param_56, param_57);
    bvec3 _3189 = bvec3(params.g_cntrst == 0.0);
    contrast = vec3(_3189.x ? src_h.x : XYZsrgb.x, _3189.y ? src_h.y : XYZsrgb.y, _3189.z ? src_h.z : XYZsrgb.z);
    highp vec3 param_58 = contrast;
    highp float param_59 = clamp(params.g_lum, -0.4900000095367431640625, 0.9900000095367431640625);
    highp vec3 _3199 = rolled_gain_v3(param_58, param_59);
    src_h = clamp(_3199, vec3(0.0), vec3(1.0));
    highp float post_compensation_multiplier = mix(1.0 / global.post_br, 1.0, global.post_br_affect_black_level / 100.0);
    highp float _3217;
    if (params.g_space_out == 0.0)
    {
        highp float param_60 = abs(params.g_lift) / 255.0;
        highp float param_61 = 2.400000095367431640625;
        highp float param_62 = 0.054999999701976776123046875;
        highp float _3227 = moncurve_f(param_60, param_61, param_62);
        _3217 = _3227;
    }
    else
    {
        _3217 = pow(abs(params.g_lift) / 255.0, (params.g_space_out == 3.0) ? 2.198999881744384765625 : 2.400000095367431640625);
    }
    highp float adjusted_lift = (_3217 * sign(params.g_lift)) * post_compensation_multiplier;
    src_h += ((vec3(1.0) - contrast) * adjusted_lift);
    highp float DtD = (global.g_Dark_to_Dim > 0.0) ? 1.01926410198211669921875 : 1.0;
    highp vec3 _3264;
    if (params.g_space_out == 3.0)
    {
        _3264 = clamp(pow(src_h, vec3(0.4547069370746612548828125)), vec3(0.0), vec3(1.0));
    }
    else
    {
        highp vec3 _3278;
        if (params.g_space_out == 0.0)
        {
            highp vec3 param_63 = src_h;
            highp float param_64 = 2.400000095367431640625;
            highp float param_65 = 0.054999999701976776123046875;
            highp vec3 _3285 = moncurve_r_f3(param_63, param_64, param_65);
            _3278 = _3285;
        }
        else
        {
            _3278 = clamp(pow(src_h, vec3(1.0 / (2.400000095367431640625 * DtD))), vec3(0.0), vec3(1.0));
        }
        _3264 = _3278;
    }
    highp vec3 TRC = _3264;
    highp vec3 Flare = vec3(1.12001645565032958984375, 1.0, 0.3148389756679534912109375) * ((0.00999999977648258209228515625 * (global.g_CRT_rf / 5.0)) * ((0.049433000385761260986328125 * global.g_CRT_sl) - 0.18836699426174163818359375));
    Flare *= post_compensation_multiplier;
    highp vec3 _3322;
    if (global.g_CRT_sl > 0.0)
    {
        _3322 = min(TRC + Flare, vec3(1.0));
    }
    else
    {
        _3322 = TRC;
    }
    TRC = _3322;
    FragColor = vec4(TRC, src_rgba.w);
}

