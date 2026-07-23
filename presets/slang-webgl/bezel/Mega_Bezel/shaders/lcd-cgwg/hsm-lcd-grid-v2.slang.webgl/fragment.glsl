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
    highp float LCD_RSUBPIX_R;
    highp float LCD_RSUBPIX_G;
    highp float LCD_RSUBPIX_B;
    highp float LCD_GSUBPIX_R;
    highp float LCD_GSUBPIX_G;
    highp float LCD_GSUBPIX_B;
    highp float LCD_BSUBPIX_R;
    highp float LCD_BSUBPIX_G;
    highp float LCD_BSUBPIX_B;
    highp float LCD_GAIN;
    highp float LCD_GAMMA;
    highp float LCD_BLACK_LEVEL;
    highp float LCD_AMBIENT;
    highp float LCD_BGR;
};

uniform Push param;

uniform highp sampler2D InfoCachePass;
uniform highp sampler2D AvgLumPass;
uniform highp sampler2D Source;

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
highp float HSM_BZL_INNER_EDGE_THICKNESS;
highp float HSM_BZL_INNER_EDGE_SHARPNESS;
highp float HSM_BZL_OUTER_POSITION_Y;
highp float HSM_BZL_OUTER_CURVATURE_SCALE;
highp float HSM_BZL_OUTER_CORNER_RADIUS_SCALE;
highp float HSM_BZL_NOISE;
highp float HSM_BZL_INNER_EDGE_SHADOW;
highp float HSM_BZL_BRIGHTNESS;
highp float HSM_BZL_BRIGHTNESS_MULT_TOP;
highp float HSM_BZL_BRIGHTNESS_MULT_BOTTOM;
highp float HSM_BZL_BRIGHTNESS_MULT_SIDES;
highp float HSM_BZL_BRIGHTNESS_MULT_SIDE_LEFT;
highp float HSM_BZL_BRIGHTNESS_MULT_SIDE_RIGHT;
highp float HSM_BZL_HIGHLIGHT;
highp float HSM_BZL_INNER_EDGE_HIGHLIGHT;
highp float HSM_BZL_COLOR_HUE;
highp float HSM_BZL_COLOR_SATURATION;
highp float HSM_BZL_COLOR_VALUE;
highp float HSM_BZL_AMBIENT_LIGHTING_MULTIPLIER;
highp float HSM_BZL_AMBIENT2_LIGHTING_MULTIPLIER;
highp float HSM_FRM_USE_INDEPENDENT_COLOR;
highp float HSM_FRM_COLOR_HUE;
highp float HSM_FRM_COLOR_SATURATION;
highp float HSM_FRM_COLOR_VALUE;
highp float HSM_FRM_OPACITY;
highp float HSM_FRM_BLEND_MODE;
highp float HSM_FRM_TEXTURE_OPACITY;
highp float HSM_FRM_TEXTURE_BLEND_MODE;
highp float HSM_FRM_NOISE;
highp float HSM_FRM_INNER_EDGE_THICKNESS;
highp float HSM_FRM_INNER_EDGE_HIGHLIGHT;
highp float HSM_FRM_THICKNESS;
highp float HSM_FRM_THICKNESS_SCALE_X;
highp float HSM_FRM_OUTER_POS_Y;
highp float HSM_FRM_OUTER_CURVATURE_SCALE;
highp float HSM_FRM_OUTER_CORNER_RADIUS;
highp float HSM_FRM_OUTER_EDGE_THICKNESS;
highp float HSM_FRM_OUTER_EDGE_SHADING;
highp float HSM_FRM_SHADOW_OPACITY;
highp float HSM_FRM_SHADOW_WIDTH;
highp float HSM_REFLECT_CORNER_FADE;
highp float HSM_REFLECT_CORNER_FADE_DISTANCE;
highp float HSM_REFLECT_CORNER_INNER_SPREAD;
highp float HSM_REFLECT_CORNER_OUTER_SPREAD;
highp float HSM_REFLECT_CORNER_ROTATION_OFFSET_TOP;
highp float HSM_REFLECT_CORNER_ROTATION_OFFSET_BOTTOM;
highp float HSM_REFLECT_CORNER_SPREAD_FALLOFF;
highp float MAX_LAYER_ORDER;
highp float coeffs_x[7];
highp float coeffs_y[7];

highp vec2 HSM_GetViewportCoordWithFlip(highp vec2 viewport_coord)
{
    highp vec2 out_coord = viewport_coord;
    if (HSM_FLIP_VIEWPORT_VERTICAL == (-1.0))
    {
        out_coord.y = 1.0 - out_coord.y;
    }
    if (HSM_FLIP_VIEWPORT_HORIZONTAL == (-1.0))
    {
        out_coord.x = 1.0 - out_coord.x;
    }
    return out_coord;
}

highp vec2 HSM_GetViewportCoordWithZoomAndPan(highp vec2 viewport_coord)
{
    highp vec2 param_1 = viewport_coord;
    highp vec2 out_coord = HSM_GetViewportCoordWithFlip(param_1);
    out_coord = ((out_coord - vec2(0.5)) / vec2(HSM_VIEWPORT_ZOOM)) + vec2(0.5);
    out_coord.x += HSM_VIEWPORT_POSITION_X;
    out_coord.y -= HSM_VIEWPORT_POSITION_Y;
    return out_coord;
}

highp float HSM_GetScreenIndex(highp vec2 viewport_coord)
{
    highp float out_index = 1.0;
    highp float output_aspect = global.FinalViewportSize.x / global.FinalViewportSize.y;
    if (HSM_DUALSCREEN_MODE == 0.0)
    {
        out_index = 1.0;
    }
    if (HSM_DUALSCREEN_MODE == 1.0)
    {
        out_index = float((viewport_coord.y < (0.5 + (HSM_DUALSCREEN_VIEWPORT_SPLIT_LOCATION / output_aspect))) ? 1 : 2);
    }
    if (HSM_DUALSCREEN_MODE == 2.0)
    {
        out_index = float((viewport_coord.x < (0.5 + (HSM_DUALSCREEN_VIEWPORT_SPLIT_LOCATION / output_aspect))) ? 1 : 2);
    }
    return out_index;
}

highp vec4 HSM_GetCacheSampleRange(highp float column_index, highp float row_index)
{
    highp float num_rows = 8.0;
    highp float num_columns = 8.0;
    highp float range_width = 1.0 / num_columns;
    highp float range_height = 1.0 / num_rows;
    highp float zero_based_row_index = row_index - 1.0;
    highp float zero_based_column_index = column_index - 1.0;
    highp vec4 out_sample_range = vec4(0.0);
    out_sample_range.x = zero_based_column_index * range_width;
    out_sample_range.y = zero_based_row_index * range_height;
    out_sample_range.z = out_sample_range.x + range_width;
    out_sample_range.w = out_sample_range.y + range_height;
    return out_sample_range;
}

highp vec2 HSM_GetCacheSampleCoord(highp float column_index, highp float row_index)
{
    highp float num_rows = 8.0;
    highp float num_columns = 8.0;
    highp float range_width = 1.0 / num_columns;
    highp float range_height = 1.0 / num_rows;
    highp float param_1 = column_index;
    highp float param_2 = row_index;
    highp vec4 sample_range = HSM_GetCacheSampleRange(param_1, param_2);
    return vec2(sample_range.x + (range_width / 2.0), sample_range.y + (range_height / 2.0));
}

highp vec2 HSM_GetCoordWithPositionOffset(highp vec2 in_coord, highp vec2 position_offset)
{
    return in_coord - position_offset;
}

highp vec2 HSM_GetInverseScaledCoord(highp vec2 in_coord, highp vec2 in_scale)
{
    highp vec2 middle = vec2(0.499989986419677734375);
    highp vec2 diff = in_coord - middle;
    highp vec2 screen_inverse_scale = vec2(1.0) / in_scale;
    highp vec2 scaled_coord = middle + (diff * screen_inverse_scale);
    return scaled_coord;
}

highp vec2 HSM_GetVTexCoordWithArgs(highp vec2 in_coord, highp vec2 in_scale, highp vec2 position_offset)
{
    highp vec2 param_1 = in_coord;
    highp vec2 param_2 = position_offset;
    highp vec2 param_3 = HSM_GetCoordWithPositionOffset(param_1, param_2);
    highp vec2 param_4 = in_scale;
    return HSM_GetInverseScaledCoord(param_3, param_4);
}

highp vec4 HSM_UpdateGlobalScreenValuesFromCache(highp sampler2D in_cache_pass, highp vec2 vTexCoord_1)
{
    highp float output_aspect = global.FinalViewportSize.x / global.FinalViewportSize.y;
    highp vec2 param_1 = vTexCoord_1;
    highp vec2 flipped_viewport_coord = HSM_GetViewportCoordWithZoomAndPan(param_1);
    highp vec2 param_2 = flipped_viewport_coord;
    SCREEN_INDEX = HSM_GetScreenIndex(param_2);
    highp vec2 sample_coord = vec2(0.0);
    highp vec4 texture_sample = vec4(0.0);
    highp float param_3 = 1.0;
    highp float param_4 = 1.0;
    sample_coord = HSM_GetCacheSampleCoord(param_3, param_4);
    texture_sample = texture(in_cache_pass, sample_coord);
    AVERAGE_LUMA = texture_sample.w;
    SAMPLING_SCANLINE_DIR_MULT = texture_sample.x;
    SAMPLING_OPPOSITE_DIR_MULT = texture_sample.y;
    highp float res_mult_size_sum = 0.0;
    highp float res_mult_size2_sum = 0.0;
    if (SCREEN_INDEX == 1.0)
    {
        highp float param_5 = 2.0;
        highp float param_6 = 1.0;
        sample_coord = HSM_GetCacheSampleCoord(param_5, param_6);
        texture_sample = texture(in_cache_pass, sample_coord);
        SCREEN_ASPECT = texture_sample.x;
        SCREEN_SCALE = texture_sample.zw;
        highp float param_7 = 3.0;
        highp float param_8 = 1.0;
        sample_coord = HSM_GetCacheSampleCoord(param_7, param_8);
        texture_sample = texture(in_cache_pass, sample_coord);
        TUBE_SCALE = texture_sample.xy;
        SCREEN_POS_OFFSET = texture_sample.zw;
        highp float param_9 = 3.0;
        highp float param_10 = 4.0;
        sample_coord = HSM_GetCacheSampleCoord(param_9, param_10);
        texture_sample = texture(in_cache_pass, sample_coord);
        TUBE_DIFFUSE_SCALE = texture_sample.xy;
        TUBE_DIFFUSE_ASPECT = (TUBE_DIFFUSE_SCALE.x / TUBE_DIFFUSE_SCALE.y) * output_aspect;
        highp float param_11 = 4.0;
        highp float param_12 = 1.0;
        sample_coord = HSM_GetCacheSampleCoord(param_11, param_12);
        texture_sample = texture(in_cache_pass, sample_coord);
        CROPPED_ROTATED_SIZE_WITH_RES_MULT = texture_sample.xy;
        res_mult_size_sum = CROPPED_ROTATED_SIZE_WITH_RES_MULT.x + CROPPED_ROTATED_SIZE_WITH_RES_MULT.y;
        ROTATED_CORE_PREPPED_SIZE = texture_sample.zw;
        highp float param_13 = 1.0;
        highp float param_14 = 2.0;
        sample_coord = HSM_GetCacheSampleCoord(param_13, param_14);
        texture_sample = texture(in_cache_pass, sample_coord);
        CROPPED_ROTATED_SIZE = texture_sample.xy;
        SAMPLE_AREA_START_PIXEL_COORD = texture_sample.zw;
        highp float param_15 = 4.0;
        highp float param_16 = 4.0;
        sample_coord = HSM_GetCacheSampleCoord(param_15, param_16);
        texture_sample = texture(in_cache_pass, sample_coord);
        SCREEN_SIZE = texture_sample.xy;
    }
    if (SCREEN_INDEX == 2.0)
    {
        highp float param_17 = 2.0;
        highp float param_18 = 2.0;
        sample_coord = HSM_GetCacheSampleCoord(param_17, param_18);
        texture_sample = texture(in_cache_pass, sample_coord);
        SCREEN_ASPECT = texture_sample.x;
        SCREEN_SCALE = texture_sample.yz;
        highp float param_19 = 3.0;
        highp float param_20 = 2.0;
        sample_coord = HSM_GetCacheSampleCoord(param_19, param_20);
        texture_sample = texture(in_cache_pass, sample_coord);
        TUBE_SCALE = texture_sample.xy;
        SCREEN_POS_OFFSET = texture_sample.zw;
        highp float param_21 = 3.0;
        highp float param_22 = 4.0;
        sample_coord = HSM_GetCacheSampleCoord(param_21, param_22);
        texture_sample = texture(in_cache_pass, sample_coord);
        TUBE_DIFFUSE_SCALE = texture_sample.zw;
        TUBE_DIFFUSE_ASPECT = (TUBE_DIFFUSE_SCALE.x / TUBE_DIFFUSE_SCALE.y) * output_aspect;
        highp float param_23 = 4.0;
        highp float param_24 = 2.0;
        sample_coord = HSM_GetCacheSampleCoord(param_23, param_24);
        texture_sample = texture(in_cache_pass, sample_coord);
        CROPPED_ROTATED_SIZE_WITH_RES_MULT = texture_sample.xy;
        res_mult_size2_sum = CROPPED_ROTATED_SIZE_WITH_RES_MULT.x + CROPPED_ROTATED_SIZE_WITH_RES_MULT.y;
        highp float param_25 = 1.0;
        highp float param_26 = 3.0;
        sample_coord = HSM_GetCacheSampleCoord(param_25, param_26);
        texture_sample = texture(in_cache_pass, sample_coord);
        CROPPED_ROTATED_SIZE = texture_sample.xy;
        SAMPLE_AREA_START_PIXEL_COORD = texture_sample.zw;
        highp float param_27 = 4.0;
        highp float param_28 = 4.0;
        sample_coord = HSM_GetCacheSampleCoord(param_27, param_28);
        texture_sample = texture(in_cache_pass, sample_coord);
        SCREEN_SIZE = texture_sample.zw;
    }
    highp float param_29 = 3.0;
    highp float param_30 = 1.0;
    sample_coord = HSM_GetCacheSampleCoord(param_29, param_30);
    texture_sample = texture(in_cache_pass, sample_coord);
    SCREEN_POS_OFFSET_1ST_SCREEN = texture_sample.zw;
    highp float param_31 = 3.0;
    highp float param_32 = 4.0;
    sample_coord = HSM_GetCacheSampleCoord(param_31, param_32);
    texture_sample = texture(in_cache_pass, sample_coord);
    TUBE_DIFFUSE_SCALE_1ST_SCREEN = texture_sample.xy;
    highp float param_33 = 3.0;
    highp float param_34 = 2.0;
    sample_coord = HSM_GetCacheSampleCoord(param_33, param_34);
    texture_sample = texture(in_cache_pass, sample_coord);
    SCREEN_POS_OFFSET_2ND_SCREEN = texture_sample.zw;
    highp float param_35 = 3.0;
    highp float param_36 = 4.0;
    sample_coord = HSM_GetCacheSampleCoord(param_35, param_36);
    texture_sample = texture(in_cache_pass, sample_coord);
    TUBE_DIFFUSE_SCALE_2ND_SCREEN = texture_sample.zw;
    highp float param_37 = 2.0;
    highp float param_38 = 3.0;
    sample_coord = HSM_GetCacheSampleCoord(param_37, param_38);
    texture_sample = texture(in_cache_pass, sample_coord);
    CORE_SIZE = texture_sample.xy;
    ROTATED_CORE_ORIGINAL_SIZE = texture_sample.zw;
    highp float param_39 = 3.0;
    highp float param_40 = 3.0;
    sample_coord = HSM_GetCacheSampleCoord(param_39, param_40);
    texture_sample = texture(in_cache_pass, sample_coord);
    VIEWPORT_SCALE = texture_sample.xy;
    VIEWPORT_POS = texture_sample.zw;
    highp float param_41 = 4.0;
    highp float param_42 = 3.0;
    sample_coord = HSM_GetCacheSampleCoord(param_41, param_42);
    texture_sample = texture(in_cache_pass, sample_coord);
    SCREEN_SCALE_2ND_SCREEN = texture_sample.xy;
    SCREEN_POS_OFFSET_2ND_SCREEN = texture_sample.zw;
    highp float param_43 = 1.0;
    highp float param_44 = 4.0;
    sample_coord = HSM_GetCacheSampleCoord(param_43, param_44);
    texture_sample = texture(in_cache_pass, sample_coord);
    CURRENT_FRAME_FROM_CACHE_INFO = texture_sample.y;
    ROTATED_DEREZED_SIZE = texture_sample.zw;
    highp float param_45 = 2.0;
    highp float param_46 = 4.0;
    sample_coord = HSM_GetCacheSampleCoord(param_45, param_46);
    texture_sample = texture(in_cache_pass, sample_coord);
    NEGATIVE_CROP_EXPAND_MULTIPLIER = texture_sample.x;
    MAX_NEGATIVE_CROP = texture_sample.y;
    USE_VERTICAL_SCANLINES = texture_sample.z;
    highp float param_47 = 8.0;
    highp float param_48 = 8.0;
    sample_coord = HSM_GetCacheSampleCoord(param_47, param_48);
    texture_sample = texture(in_cache_pass, sample_coord);
    CACHE_INFO_CHANGED = (texture_sample.x > 0.5) ? true : false;
    SCREEN_SCALE_WITH_ZOOM = SCREEN_SCALE * HSM_VIEWPORT_ZOOM;
    highp vec2 param_49 = flipped_viewport_coord;
    highp vec2 param_50 = SCREEN_SCALE;
    highp vec2 param_51 = SCREEN_POS_OFFSET;
    SCREEN_COORD = HSM_GetVTexCoordWithArgs(param_49, param_50, param_51);
    highp vec2 param_52 = flipped_viewport_coord;
    highp vec2 param_53 = TUBE_DIFFUSE_SCALE;
    highp vec2 param_54 = SCREEN_POS_OFFSET;
    TUBE_DIFFUSE_COORD = HSM_GetVTexCoordWithArgs(param_52, param_53, param_54);
    highp vec2 param_55 = flipped_viewport_coord;
    highp vec2 param_56 = TUBE_DIFFUSE_SCALE_1ST_SCREEN;
    highp vec2 param_57 = (SCREEN_POS_OFFSET_1ST_SCREEN + SCREEN_POS_OFFSET_2ND_SCREEN) / vec2(2.0);
    TUBE_DIFFUSE_COORD_MIXED_POS = HSM_GetVTexCoordWithArgs(param_55, param_56, param_57);
    return vec4(0.0);
}

highp vec2 HSM_GetOuterBezelScale(highp vec2 tube_diffuse_scale, highp float screen_aspect)
{
    highp vec2 bezel_outer_scale_offset = vec2((HSM_BZL_WIDTH / screen_aspect) + 1.0, HSM_BZL_HEIGHT + 1.0);
    return bezel_outer_scale_offset;
}

highp float intersect(highp vec2 in_coord, highp vec2 sinangle, highp vec2 cosangle, highp float in_radius, highp float in_distance)
{
    highp float A = dot(in_coord, in_coord) + (in_distance * in_distance);
    highp float B = 2.0 * ((in_radius * (dot(in_coord, sinangle) - ((in_distance * cosangle.x) * cosangle.y))) - (in_distance * in_distance));
    highp float C = (in_distance * in_distance) + ((((2.0 * in_radius) * in_distance) * cosangle.x) * cosangle.y);
    return ((-B) - sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
}

highp vec2 bkwtrans(highp vec2 in_coord, highp vec2 sinangle, highp vec2 cosangle, highp float in_radius, highp float in_distance)
{
    highp vec2 param_1 = in_coord;
    highp vec2 param_2 = sinangle;
    highp vec2 param_3 = cosangle;
    highp float param_4 = in_radius;
    highp float param_5 = in_distance;
    highp float c = intersect(param_1, param_2, param_3, param_4, param_5);
    highp vec2 pt = vec2(c) * in_coord;
    pt -= (vec2(-in_radius) * sinangle);
    pt /= vec2(in_radius);
    highp vec2 tang = sinangle / cosangle;
    highp vec2 poc = pt / cosangle;
    highp float A = dot(tang, tang) + 1.0;
    highp float B = (-2.0) * dot(poc, tang);
    highp float C = dot(poc, poc) - 1.0;
    highp float a = ((-B) + sqrt((B * B) - ((4.0 * A) * C))) / (2.0 * A);
    highp vec2 uv = (pt - (sinangle * a)) / cosangle;
    highp float r = max(abs(in_radius * acos(a)), 9.9999997473787516355514526367188e-06);
    return (uv * r) / vec2(sin(r / in_radius));
}

highp vec2 fwtrans(inout highp vec2 uv, highp vec2 sinangle, highp vec2 cosangle, highp float in_radius, highp float in_distance)
{
    highp float r = max(abs(sqrt(dot(uv, uv))), 9.9999997473787516355514526367188e-06);
    uv *= (sin(r / in_radius) / r);
    highp float x = 1.0 - cos(r / in_radius);
    highp float D = ((in_distance / in_radius) + ((x * cosangle.x) * cosangle.y)) + dot(uv, sinangle);
    return (((uv * cosangle) - (sinangle * x)) * in_distance) / vec2(D);
}

highp vec3 maxscale(highp vec2 sinangle, highp vec2 cosangle, highp float in_radius, highp float in_distance, highp float in_aspect)
{
    highp vec2 aspect_vec2 = vec2(1.0, 1.0 / in_aspect);
    highp vec2 param_1 = (sinangle * (-in_radius)) / vec2(1.0 + (((in_radius / in_distance) * cosangle.x) * cosangle.y));
    highp vec2 param_2 = sinangle;
    highp vec2 param_3 = cosangle;
    highp float param_4 = in_radius;
    highp float param_5 = in_distance;
    highp vec2 c = bkwtrans(param_1, param_2, param_3, param_4, param_5);
    highp vec2 a = vec2(0.5) * aspect_vec2;
    highp vec2 param_6 = vec2(-a.x, c.y);
    highp vec2 param_7 = sinangle;
    highp vec2 param_8 = cosangle;
    highp float param_9 = in_radius;
    highp float param_10 = in_distance;
    highp vec2 _3922 = fwtrans(param_6, param_7, param_8, param_9, param_10);
    highp vec2 param_11 = vec2(c.x, -a.y);
    highp vec2 param_12 = sinangle;
    highp vec2 param_13 = cosangle;
    highp float param_14 = in_radius;
    highp float param_15 = in_distance;
    highp vec2 _3939 = fwtrans(param_11, param_12, param_13, param_14, param_15);
    highp vec2 lo = vec2(_3922.x, _3939.y) / aspect_vec2;
    highp vec2 param_16 = vec2(a.x, c.y);
    highp vec2 param_17 = sinangle;
    highp vec2 param_18 = cosangle;
    highp float param_19 = in_radius;
    highp float param_20 = in_distance;
    highp vec2 _3959 = fwtrans(param_16, param_17, param_18, param_19, param_20);
    highp vec2 param_21 = vec2(c.x, a.y);
    highp vec2 param_22 = sinangle;
    highp vec2 param_23 = cosangle;
    highp float param_24 = in_radius;
    highp float param_25 = in_distance;
    highp vec2 _3975 = fwtrans(param_21, param_22, param_23, param_24, param_25);
    highp vec2 hi = vec2(_3959.x, _3975.y) / aspect_vec2;
    return vec3(((hi + lo) * aspect_vec2) * 0.5, max(hi.x - lo.x, hi.y - lo.y));
}

highp vec2 transform(inout highp vec2 coord, highp vec3 stretch, highp vec2 sinangle, highp vec2 cosangle, highp float in_radius, highp float in_distance, highp vec2 aspect)
{
    coord = (((coord - vec2(0.5)) * aspect) * stretch.z) + stretch.xy;
    highp vec2 param_1 = coord;
    highp vec2 param_2 = sinangle;
    highp vec2 param_3 = cosangle;
    highp float param_4 = in_radius;
    highp float param_5 = in_distance;
    return (bkwtrans(param_1, param_2, param_3, param_4, param_5) / aspect) + vec2(0.5);
}

highp vec2 HSM_GetGeomCurvedCoord(highp vec2 in_coord, highp float tilt_x, highp float tilt_y, highp float in_radius, inout highp float in_distance, highp float in_aspect)
{
    in_distance *= 1.39999997615814208984375;
    highp vec2 ang = vec2(tilt_x, tilt_y);
    highp vec2 v_sinangle = sin(ang);
    highp vec2 v_cosangle = cos(ang);
    highp vec2 param_1 = v_sinangle;
    highp vec2 param_2 = v_cosangle;
    highp float param_3 = in_radius;
    highp float param_4 = in_distance;
    highp float param_5 = in_aspect;
    highp vec3 v_stretch = maxscale(param_1, param_2, param_3, param_4, param_5);
    highp vec2 aspect_vec2 = vec2(1.0, 1.0 / in_aspect);
    highp vec2 param_6 = in_coord;
    highp vec3 param_7 = v_stretch;
    highp vec2 param_8 = v_sinangle;
    highp vec2 param_9 = v_cosangle;
    highp float param_10 = in_radius;
    highp float param_11 = in_distance;
    highp vec2 param_12 = aspect_vec2;
    highp vec2 _4072 = transform(param_6, param_7, param_8, param_9, param_10, param_11, param_12);
    highp vec2 curved_coord = _4072;
    return curved_coord;
}

highp vec2 HSM_GetGeomCurvedCoordRetainWidth(highp vec2 in_coord, highp float tilt_x, highp float tilt_y, highp float in_radius, highp float in_distance, highp float in_aspect)
{
    highp vec2 param_1 = in_coord;
    highp float param_2 = tilt_x;
    highp float param_3 = tilt_y;
    highp float param_4 = in_radius;
    highp float param_5 = in_distance;
    highp float param_6 = in_aspect;
    highp vec2 _4089 = HSM_GetGeomCurvedCoord(param_1, param_2, param_3, param_4, param_5, param_6);
    highp vec2 ctr_curved_coord = _4089 - vec2(0.5);
    highp vec2 param_7 = vec2(1.0, 0.5);
    highp float param_8 = tilt_x;
    highp float param_9 = tilt_y;
    highp float param_10 = in_radius;
    highp float param_11 = in_distance;
    highp float param_12 = in_aspect;
    highp vec2 _4104 = HSM_GetGeomCurvedCoord(param_7, param_8, param_9, param_10, param_11, param_12);
    highp vec2 right_edge_curved_ctr_coord = _4104 - vec2(0.5);
    ctr_curved_coord.x = (ctr_curved_coord.x * 0.5) / right_edge_curved_ctr_coord.x;
    return ctr_curved_coord + vec2(0.5);
}

highp vec2 hrg_get_aspect_vector(highp float geom_aspect_ratio)
{
    highp float geom_max_aspect_ratio = 1.0;
    highp float geom_clamped_aspect_ratio = min(geom_aspect_ratio, geom_max_aspect_ratio);
    highp vec2 output_aspect = normalize(vec2(geom_clamped_aspect_ratio, 1.0));
    return output_aspect;
}

highp vec3 hrg_sphere_uv_to_xyz(highp vec2 video_uv, highp vec2 output_aspect, highp float in_geom_radius)
{
    highp vec2 square_uv = video_uv * output_aspect;
    highp vec2 square_uv_unit = normalize(square_uv);
    highp float arc_len = square_uv.y / square_uv_unit.y;
    highp float angle_from_image_center = arc_len / in_geom_radius;
    highp float xy_dist_from_sphere_center = sin(angle_from_image_center) * in_geom_radius;
    highp vec2 xy_pos = square_uv_unit * xy_dist_from_sphere_center;
    highp float z_pos = cos(angle_from_image_center) * in_geom_radius;
    highp vec3 intersection_pos_local = vec3(xy_pos.x, -xy_pos.y, z_pos);
    return intersection_pos_local;
}

highp vec3 hrg_sphere_alt_uv_to_xyz(highp vec2 video_uv, highp vec2 output_aspect, highp float in_geom_radius)
{
    highp vec2 square_uv = video_uv * output_aspect;
    highp vec2 arc_len = square_uv;
    highp vec2 angle_from_image_center = arc_len / vec2(in_geom_radius);
    highp vec2 xy_pos = sin(angle_from_image_center) * in_geom_radius;
    highp float z_pos = sqrt((in_geom_radius * in_geom_radius) - dot(xy_pos, xy_pos));
    return vec3(xy_pos.x, -xy_pos.y, z_pos);
}

highp vec3 hrg_cylinder_uv_to_xyz(highp vec2 video_uv, highp vec2 output_aspect, highp float in_geom_radius)
{
    highp vec2 square_uv = video_uv * output_aspect;
    highp float arc_len = square_uv.x;
    highp float angle_from_image_center = arc_len / in_geom_radius;
    highp float x_pos = sin(angle_from_image_center) * in_geom_radius;
    highp float z_pos = cos(angle_from_image_center) * in_geom_radius;
    highp vec3 intersection_pos_local = vec3(x_pos, -square_uv.y, z_pos);
    return intersection_pos_local;
}

highp vec3 hrg_uv_to_xyz(highp vec2 uv, highp vec2 output_aspect, highp float in_geom_mode, highp float in_geom_radius)
{
    highp vec3 _2474;
    if (in_geom_mode < 1.5)
    {
        highp vec2 param_1 = uv;
        highp vec2 param_2 = output_aspect;
        highp float param_3 = in_geom_radius;
        _2474 = hrg_sphere_uv_to_xyz(param_1, param_2, param_3);
    }
    else
    {
        highp vec3 _2487;
        if (in_geom_mode < 2.5)
        {
            highp vec2 param_4 = uv;
            highp vec2 param_5 = output_aspect;
            highp float param_6 = in_geom_radius;
            _2487 = hrg_sphere_alt_uv_to_xyz(param_4, param_5, param_6);
        }
        else
        {
            highp vec2 param_7 = uv;
            highp vec2 param_8 = output_aspect;
            highp float param_9 = in_geom_radius;
            _2487 = hrg_cylinder_uv_to_xyz(param_7, param_8, param_9);
        }
        _2474 = _2487;
    }
    return _2474;
}

highp vec3 hrg_get_ideal_global_eye_pos_for_points(inout highp vec3 eye_pos, highp vec2 output_aspect, highp vec3 global_coords[9], int num_points, highp float in_geom_radius, highp float in_geom_view_dist)
{
    int max_centering_iters = 1;
    highp vec3 eyespace_coords[9];
    highp float _2718;
    highp float _2731;
    highp float _2744;
    highp float _2757;
    for (int iter = 0; iter < max_centering_iters; iter++)
    {
        for (int i = 0; i < num_points; i++)
        {
            eyespace_coords[i] = global_coords[i] - eye_pos;
        }
        highp float abs_radius = abs(in_geom_radius);
        highp vec2 offset_dr_min = vec2(10.0 * abs_radius, 10.0 * abs_radius);
        highp vec2 offset_ul_max = vec2((-10.0) * abs_radius, (-10.0) * abs_radius);
        for (int i_1 = 0; i_1 < num_points; i_1++)
        {
            highp vec2 flipy = vec2(1.0, -1.0);
            highp vec3 eyespace_xyz = eyespace_coords[i_1];
            highp vec2 offset_dr = eyespace_xyz.xy - ((vec2(-0.5) * (output_aspect * (-eyespace_xyz.z))) / (flipy * in_geom_view_dist));
            highp vec2 offset_ul = eyespace_xyz.xy - ((vec2(0.5) * (output_aspect * (-eyespace_xyz.z))) / (flipy * in_geom_view_dist));
            offset_dr_min = min(offset_dr_min, offset_dr);
            offset_ul_max = max(offset_ul_max, offset_ul);
        }
        highp vec2 center_offset = (offset_ul_max + offset_dr_min) * 0.5;
        highp vec3 _2653 = eye_pos;
        highp vec2 _2655 = _2653.xy + center_offset;
        eye_pos.x = _2655.x;
        eye_pos.y = _2655.y;
        for (int i_2 = 0; i_2 < num_points; i_2++)
        {
            eyespace_coords[i_2] = global_coords[i_2] - eye_pos;
        }
        highp float offset_z_max = ((-10.0) * in_geom_radius) * in_geom_view_dist;
        for (int i_3 = 0; i_3 < num_points; i_3++)
        {
            highp vec3 eyespace_xyz_flipy = eyespace_coords[i_3] * vec3(1.0, -1.0, 1.0);
            highp vec4 offset_zzzz = eyespace_xyz_flipy.zzzz + ((eyespace_xyz_flipy.xyxy * in_geom_view_dist) / (vec4(-0.5, -0.5, 0.5, 0.5) * vec4(output_aspect.xyxy)));
            if (eyespace_xyz_flipy.x < 0.0)
            {
                _2718 = max(offset_z_max, offset_zzzz.x);
            }
            else
            {
                _2718 = offset_z_max;
            }
            offset_z_max = _2718;
            if (eyespace_xyz_flipy.y < 0.0)
            {
                _2731 = max(offset_z_max, offset_zzzz.y);
            }
            else
            {
                _2731 = offset_z_max;
            }
            offset_z_max = _2731;
            if (eyespace_xyz_flipy.x > 0.0)
            {
                _2744 = max(offset_z_max, offset_zzzz.z);
            }
            else
            {
                _2744 = offset_z_max;
            }
            offset_z_max = _2744;
            if (eyespace_xyz_flipy.y > 0.0)
            {
                _2757 = max(offset_z_max, offset_zzzz.w);
            }
            else
            {
                _2757 = offset_z_max;
            }
            offset_z_max = _2757;
            offset_z_max = max(offset_z_max, eyespace_xyz_flipy.z);
        }
        eye_pos.z += offset_z_max;
    }
    return eye_pos;
}

highp vec3 hrg_get_ideal_global_eye_pos(highp mat3 local_to_global, highp vec2 output_aspect, highp float in_geom_mode, highp float in_geom_radius, highp float in_geom_view_dist)
{
    highp vec3 high_view = vec3(0.0, output_aspect.y, -in_geom_view_dist);
    highp vec3 low_view = high_view * vec3(1.0, -1.0, 1.0);
    highp float len_sq = dot(high_view, high_view);
    highp float fov = abs(acos(dot(high_view, low_view) / len_sq));
    highp float eye_z_spherical = in_geom_radius / sin(fov * 0.5);
    highp vec3 _2813;
    if (in_geom_mode < 2.5)
    {
        _2813 = vec3(0.0, 0.0, eye_z_spherical);
    }
    else
    {
        _2813 = vec3(0.0, 0.0, max(in_geom_view_dist, eye_z_spherical));
    }
    highp vec3 eye_pos = _2813;
    int num_points = 9;
    highp vec2 param_1 = vec2(0.0);
    highp vec2 param_2 = output_aspect;
    highp float param_3 = in_geom_mode;
    highp float param_4 = in_geom_radius;
    highp vec3 global_coords[9];
    global_coords[0] = hrg_uv_to_xyz(param_1, param_2, param_3, param_4) * local_to_global;
    highp vec2 param_5 = vec2(0.0, -0.5);
    highp vec2 param_6 = output_aspect;
    highp float param_7 = in_geom_mode;
    highp float param_8 = in_geom_radius;
    global_coords[1] = hrg_uv_to_xyz(param_5, param_6, param_7, param_8) * local_to_global;
    highp vec2 param_9 = vec2(0.0, 0.5);
    highp vec2 param_10 = output_aspect;
    highp float param_11 = in_geom_mode;
    highp float param_12 = in_geom_radius;
    global_coords[2] = hrg_uv_to_xyz(param_9, param_10, param_11, param_12) * local_to_global;
    highp vec2 param_13 = vec2(-0.5, 0.0);
    highp vec2 param_14 = output_aspect;
    highp float param_15 = in_geom_mode;
    highp float param_16 = in_geom_radius;
    global_coords[3] = hrg_uv_to_xyz(param_13, param_14, param_15, param_16) * local_to_global;
    highp vec2 param_17 = vec2(0.5, 0.0);
    highp vec2 param_18 = output_aspect;
    highp float param_19 = in_geom_mode;
    highp float param_20 = in_geom_radius;
    global_coords[4] = hrg_uv_to_xyz(param_17, param_18, param_19, param_20) * local_to_global;
    highp vec2 param_21 = vec2(-0.5);
    highp vec2 param_22 = output_aspect;
    highp float param_23 = in_geom_mode;
    highp float param_24 = in_geom_radius;
    global_coords[5] = hrg_uv_to_xyz(param_21, param_22, param_23, param_24) * local_to_global;
    highp vec2 param_25 = vec2(0.5, -0.5);
    highp vec2 param_26 = output_aspect;
    highp float param_27 = in_geom_mode;
    highp float param_28 = in_geom_radius;
    global_coords[6] = hrg_uv_to_xyz(param_25, param_26, param_27, param_28) * local_to_global;
    highp vec2 param_29 = vec2(-0.5, 0.5);
    highp vec2 param_30 = output_aspect;
    highp float param_31 = in_geom_mode;
    highp float param_32 = in_geom_radius;
    global_coords[7] = hrg_uv_to_xyz(param_29, param_30, param_31, param_32) * local_to_global;
    highp vec2 param_33 = vec2(0.5);
    highp vec2 param_34 = output_aspect;
    highp float param_35 = in_geom_mode;
    highp float param_36 = in_geom_radius;
    global_coords[8] = hrg_uv_to_xyz(param_33, param_34, param_35, param_36) * local_to_global;
    highp float num_negative_z_coords = 0.0;
    for (int i = 0; i < num_points; i++)
    {
        num_negative_z_coords += float(global_coords[0].z < 0.0);
    }
    highp vec3 _2955;
    if (num_negative_z_coords > 0.5)
    {
        _2955 = eye_pos;
    }
    else
    {
        highp vec3 param_37 = eye_pos;
        highp vec2 param_38 = output_aspect;
        highp vec3 param_39[9] = global_coords;
        int param_40 = num_points;
        highp float param_41 = in_geom_radius;
        highp float param_42 = in_geom_view_dist;
        highp vec3 _2972 = hrg_get_ideal_global_eye_pos_for_points(param_37, param_38, param_39, param_40, param_41, param_42);
        _2955 = _2972;
    }
    return _2955;
}

highp vec2 hrg_quadratic_solve(highp float a, highp float b_over_2, highp float c)
{
    highp float discriminant = (b_over_2 * b_over_2) - (a * c);
    highp float solution0 = c / ((-b_over_2) + sqrt(discriminant));
    return vec2(solution0, discriminant);
}

highp vec2 hrg_intersect_sphere(highp vec3 view_vec, highp vec3 eye_pos_vec, highp float in_geom_radius)
{
    highp float a = dot(view_vec, view_vec);
    highp float b_over_2 = dot(view_vec, eye_pos_vec);
    highp float c = dot(eye_pos_vec, eye_pos_vec) - (in_geom_radius * in_geom_radius);
    highp float param_1 = a;
    highp float param_2 = b_over_2;
    highp float param_3 = c;
    return hrg_quadratic_solve(param_1, param_2, param_3);
}

highp vec2 hrg_intersect_cylinder(highp vec3 view_vec, highp vec3 eye_pos_vec, highp float in_geom_radius)
{
    highp vec3 cylinder_top_vec = vec3(0.0, in_geom_radius, 0.0);
    highp vec3 cylinder_axis_vec = vec3(0.0, 1.0, 0.0);
    highp vec3 top_to_eye_vec = eye_pos_vec - cylinder_top_vec;
    highp vec3 axis_x_view = cross(cylinder_axis_vec, view_vec);
    highp vec3 axis_x_top_to_eye = cross(cylinder_axis_vec, top_to_eye_vec);
    highp float a = dot(axis_x_view, axis_x_view);
    highp float b_over_2 = dot(axis_x_top_to_eye, axis_x_view);
    highp float c = dot(axis_x_top_to_eye, axis_x_top_to_eye) - (in_geom_radius * in_geom_radius);
    highp float param_1 = a;
    highp float param_2 = b_over_2;
    highp float param_3 = c;
    return hrg_quadratic_solve(param_1, param_2, param_3);
}

highp vec2 hrg_intersect(highp vec3 view_vec_local, highp vec3 eye_pos_local, highp float in_geom_mode, highp float in_geom_radius)
{
    highp vec2 _2413;
    if (in_geom_mode < 2.5)
    {
        highp vec3 param_1 = view_vec_local;
        highp vec3 param_2 = eye_pos_local;
        highp float param_3 = in_geom_radius;
        _2413 = hrg_intersect_sphere(param_1, param_2, param_3);
    }
    else
    {
        highp vec3 param_4 = view_vec_local;
        highp vec3 param_5 = eye_pos_local;
        highp float param_6 = in_geom_radius;
        _2413 = hrg_intersect_cylinder(param_4, param_5, param_6);
    }
    return _2413;
}

highp vec2 hrg_sphere_xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 output_aspect, highp float in_geom_radius)
{
    highp vec3 image_center_pos_local = vec3(0.0, 0.0, in_geom_radius);
    highp float cp_len = length(cross(intersection_pos_local, image_center_pos_local));
    highp float dp = dot(intersection_pos_local, image_center_pos_local);
    highp float angle_from_image_center = atan(cp_len, dp);
    highp float arc_len = angle_from_image_center * in_geom_radius;
    highp vec2 square_uv_unit = normalize(vec2(intersection_pos_local.x, -intersection_pos_local.y));
    highp vec2 square_uv = square_uv_unit * arc_len;
    highp vec2 video_uv = square_uv / output_aspect;
    return video_uv;
}

highp vec2 hrg_sphere_alt_xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 output_aspect, highp float in_geom_radius)
{
    highp vec2 angle_from_image_center = atan(vec2(intersection_pos_local.x, -intersection_pos_local.y), intersection_pos_local.zz);
    highp vec2 signed_arc_len = angle_from_image_center * in_geom_radius;
    highp vec2 video_uv = signed_arc_len / output_aspect;
    return video_uv;
}

highp vec2 hrg_cylinder_xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 output_aspect, highp float in_geom_radius)
{
    highp float angle_from_image_center = atan(intersection_pos_local.x, intersection_pos_local.z);
    highp float signed_arc_len = angle_from_image_center * in_geom_radius;
    highp vec2 square_uv = vec2(signed_arc_len, -intersection_pos_local.y);
    highp vec2 video_uv = square_uv / output_aspect;
    return video_uv;
}

highp vec2 hrg_xyz_to_uv(highp vec3 intersection_pos_local, highp vec2 output_aspect, highp float in_geom_mode, highp float in_geom_radius)
{
    highp vec2 _2437;
    if (in_geom_mode < 1.5)
    {
        highp vec3 param_1 = intersection_pos_local;
        highp vec2 param_2 = output_aspect;
        highp float param_3 = in_geom_radius;
        _2437 = hrg_sphere_xyz_to_uv(param_1, param_2, param_3);
    }
    else
    {
        highp vec2 _2450;
        if (in_geom_mode < 2.5)
        {
            highp vec3 param_4 = intersection_pos_local;
            highp vec2 param_5 = output_aspect;
            highp float param_6 = in_geom_radius;
            _2450 = hrg_sphere_alt_xyz_to_uv(param_4, param_5, param_6);
        }
        else
        {
            highp vec3 param_7 = intersection_pos_local;
            highp vec2 param_8 = output_aspect;
            highp float param_9 = in_geom_radius;
            _2450 = hrg_cylinder_xyz_to_uv(param_7, param_8, param_9);
        }
        _2437 = _2450;
    }
    return _2437;
}

highp vec2 hrg_view_vec_to_uv(highp vec3 view_vec_local, highp vec3 eye_pos_local, highp vec2 output_aspect, highp float in_geom_mode, highp float in_geom_radius, out highp vec3 intersection_pos)
{
    highp vec3 param_1 = view_vec_local;
    highp vec3 param_2 = eye_pos_local;
    highp float param_3 = in_geom_mode;
    highp float param_4 = in_geom_radius;
    highp vec2 intersect_dist_and_discriminant = hrg_intersect(param_1, param_2, param_3, param_4);
    highp vec3 intersection_pos_local = eye_pos_local + (view_vec_local * intersect_dist_and_discriminant.x);
    intersection_pos = intersection_pos_local;
    highp vec2 _2531;
    if (intersect_dist_and_discriminant.y > 0.004999999888241291046142578125)
    {
        highp vec3 param_5 = intersection_pos_local;
        highp vec2 param_6 = output_aspect;
        highp float param_7 = in_geom_mode;
        highp float param_8 = in_geom_radius;
        _2531 = hrg_xyz_to_uv(param_5, param_6, param_7, param_8);
    }
    else
    {
        _2531 = vec2(1.0);
    }
    return _2531;
}

highp mat3 hrg_get_pixel_to_object_matrix(highp mat3 global_to_local, highp vec3 eye_pos_local, highp vec3 view_vec_global, highp vec3 intersection_pos_local, highp vec3 normal, highp vec2 output_pixel_size)
{
    highp vec3 pos = intersection_pos_local;
    highp vec3 eye_pos = eye_pos_local;
    highp vec3 view_vec_right_global = view_vec_global + vec3(output_pixel_size.x, 0.0, 0.0);
    highp vec3 view_vec_down_global = view_vec_global + vec3(0.0, -output_pixel_size.y, 0.0);
    highp vec3 view_vec_right_local = view_vec_right_global * global_to_local;
    highp vec3 view_vec_down_local = view_vec_down_global * global_to_local;
    highp vec3 intersection_vec_dot_normal = vec3(dot(pos - eye_pos, normal));
    highp vec3 right_pos = eye_pos + ((intersection_vec_dot_normal / vec3(dot(view_vec_right_local, normal))) * view_vec_right_local);
    highp vec3 down_pos = eye_pos + ((intersection_vec_dot_normal / vec3(dot(view_vec_down_local, normal))) * view_vec_down_local);
    highp vec3 object_right_vec = right_pos - pos;
    highp vec3 object_down_vec = down_pos - pos;
    highp mat3 pixel_to_object = mat3(vec3(object_right_vec.x, object_down_vec.x, 0.0), vec3(object_right_vec.y, object_down_vec.y, 0.0), vec3(object_right_vec.z, object_down_vec.z, 0.0));
    return pixel_to_object;
}

highp mat3 hrg_get_object_to_tangent_matrix(highp vec3 intersection_pos_local, highp vec3 normal, highp vec2 output_aspect, highp float in_geom_mode)
{
    highp vec3 pos = intersection_pos_local;
    highp vec3 x_vec = vec3(1.0, 0.0, 0.0);
    highp vec3 y_vec = vec3(0.0, 1.0, 0.0);
    highp vec3 cotangent_unscaled;
    highp vec3 cobitangent_unscaled;
    if (in_geom_mode < 1.5)
    {
        cotangent_unscaled = normalize(cross(y_vec, pos)) * output_aspect.y;
        cobitangent_unscaled = normalize(cross(x_vec, pos)) * output_aspect.x;
    }
    else
    {
        if (in_geom_mode < 2.5)
        {
            highp vec3 tangent = normalize(cross(y_vec, vec3(pos.x, 0.0, pos.z))) * output_aspect.x;
            highp vec3 bitangent = normalize(cross(x_vec, vec3(0.0, pos.yz))) * output_aspect.y;
            cotangent_unscaled = cross(normal, bitangent);
            cobitangent_unscaled = cross(tangent, normal);
        }
        else
        {
            cotangent_unscaled = cross(y_vec, normal) * output_aspect.y;
            cobitangent_unscaled = vec3(0.0, -output_aspect.x, 0.0);
        }
    }
    highp vec3 computed_normal = cross(cobitangent_unscaled, cotangent_unscaled);
    highp float inv_determinant = inversesqrt(dot(computed_normal, computed_normal));
    highp vec3 cotangent = cotangent_unscaled * inv_determinant;
    highp vec3 cobitangent = cobitangent_unscaled * inv_determinant;
    highp mat3 object_to_tangent = mat3(vec3(cotangent), vec3(cobitangent), vec3(normal));
    return object_to_tangent;
}

highp vec2 hrg_get_curved_video_uv_coords_and_tangent_matrix(highp vec2 flat_video_uv, highp vec3 eye_pos_local, highp vec2 output_pixel_size, highp vec2 output_aspect, highp float in_geom_mode, highp float in_geom_radius, highp float in_geom_view_dist, highp mat3 global_to_local, out highp mat2 pixel_to_tangent_video_uv)
{
    highp vec2 view_uv = (flat_video_uv - vec2(0.5)) * output_aspect;
    highp vec3 view_vec_global = vec3(view_uv.x, -view_uv.y, -in_geom_view_dist);
    highp vec3 view_vec_local = view_vec_global * global_to_local;
    highp vec3 param_1 = view_vec_local;
    highp vec3 param_2 = eye_pos_local;
    highp vec2 param_3 = output_aspect;
    highp float param_4 = in_geom_mode;
    highp float param_5 = in_geom_radius;
    highp vec3 param_6;
    highp vec2 _3197 = hrg_view_vec_to_uv(param_1, param_2, param_3, param_4, param_5, param_6);
    highp vec3 pos = param_6;
    highp vec2 centered_uv = _3197;
    highp vec2 video_uv = centered_uv + vec2(0.5);
    bool geom_force_correct_tangent_matrix = true;
    if (geom_force_correct_tangent_matrix)
    {
        highp vec3 _3209;
        if (in_geom_mode < 2.5)
        {
            _3209 = pos;
        }
        else
        {
            _3209 = vec3(pos.x, 0.0, pos.z);
        }
        highp vec3 normal_base = _3209;
        highp vec3 normal = normalize(normal_base);
        highp mat3 param_7 = global_to_local;
        highp vec3 param_8 = eye_pos_local;
        highp vec3 param_9 = view_vec_global;
        highp vec3 param_10 = pos;
        highp vec3 param_11 = normal;
        highp vec2 param_12 = output_pixel_size;
        highp mat3 pixel_to_object = hrg_get_pixel_to_object_matrix(param_7, param_8, param_9, param_10, param_11, param_12);
        highp vec3 param_13 = pos;
        highp vec3 param_14 = normal;
        highp vec2 param_15 = output_aspect;
        highp float param_16 = in_geom_mode;
        highp mat3 object_to_tangent = hrg_get_object_to_tangent_matrix(param_13, param_14, param_15, param_16);
        highp mat3 pixel_to_tangent3x3 = pixel_to_object * object_to_tangent;
        pixel_to_tangent_video_uv = mat2(vec2(pixel_to_tangent3x3[0].x, pixel_to_tangent3x3[0].y), vec2(pixel_to_tangent3x3[1].x, pixel_to_tangent3x3[1].y));
    }
    else
    {
        pixel_to_tangent_video_uv = mat2(vec2(output_pixel_size.x, 0.0), vec2(0.0, output_pixel_size.y));
    }
    return video_uv;
}

highp vec2 HRG_GetGeomCurvedCoord(highp vec2 in_coord, highp float in_geom_mode, highp float in_geom_radius, highp float in_geom_view_dist, highp float in_geom_tilt_angle_x, highp float in_geom_tilt_angle_y, highp float in_screen_aspect, highp float pin_inner_edge, highp vec2 in_source_size, highp vec2 in_output_size, out highp mat2 pixel_to_video_uv)
{
    highp vec2 output_pixel_size = vec2(1.0) / in_output_size;
    highp float geom_radius_scaled = in_geom_radius;
    highp float param_1 = in_screen_aspect;
    highp vec2 output_aspect = hrg_get_aspect_vector(param_1);
    highp vec2 geom_tilt_angle = vec2(in_geom_tilt_angle_x, in_geom_tilt_angle_y);
    highp vec2 sin_tilt = sin(geom_tilt_angle);
    highp vec2 cos_tilt = cos(geom_tilt_angle);
    highp mat3 rot_x_matrix = mat3(vec3(1.0, 0.0, 0.0), vec3(0.0, cos_tilt.y, -sin_tilt.y), vec3(0.0, sin_tilt.y, cos_tilt.y));
    highp mat3 rot_y_matrix = mat3(vec3(cos_tilt.x, 0.0, sin_tilt.x), vec3(0.0, 1.0, 0.0), vec3(-sin_tilt.x, 0.0, cos_tilt.x));
    highp mat3 local_to_global = rot_x_matrix * rot_y_matrix;
    highp mat3 global_to_local = transpose(local_to_global);
    highp mat3 param_2 = local_to_global;
    highp vec2 param_3 = output_aspect;
    highp float param_4 = in_geom_mode;
    highp float param_5 = geom_radius_scaled;
    highp float param_6 = in_geom_view_dist;
    highp vec3 eye_pos_global = hrg_get_ideal_global_eye_pos(param_2, param_3, param_4, param_5, param_6);
    highp vec3 eye_pos_local = eye_pos_global * global_to_local;
    highp vec2 curved_coord;
    if (in_geom_mode > 0.5)
    {
        highp vec2 param_7 = in_coord;
        highp vec3 param_8 = eye_pos_local;
        highp vec2 param_9 = output_pixel_size;
        highp vec2 param_10 = output_aspect;
        highp float param_11 = in_geom_mode;
        highp float param_12 = geom_radius_scaled;
        highp float param_13 = in_geom_view_dist;
        highp mat3 param_14 = global_to_local;
        highp mat2 param_15;
        highp vec2 _3377 = hrg_get_curved_video_uv_coords_and_tangent_matrix(param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15);
        pixel_to_video_uv = param_15;
        highp vec2 ctr_curved_coord = _3377 - vec2(0.5);
        if ((in_geom_tilt_angle_x == 0.0) && (in_geom_tilt_angle_y == 0.0))
        {
            highp vec2 param_16 = vec2(1.0, 0.5);
            highp vec3 param_17 = eye_pos_local;
            highp vec2 param_18 = output_pixel_size;
            highp vec2 param_19 = output_aspect;
            highp float param_20 = in_geom_mode;
            highp float param_21 = geom_radius_scaled;
            highp float param_22 = in_geom_view_dist;
            highp mat3 param_23 = global_to_local;
            highp mat2 param_24;
            highp vec2 _3406 = hrg_get_curved_video_uv_coords_and_tangent_matrix(param_16, param_17, param_18, param_19, param_20, param_21, param_22, param_23, param_24);
            pixel_to_video_uv = param_24;
            highp vec2 right_edge_curved_ctr_coord = _3406 - vec2(0.5);
            highp vec2 param_25 = vec2(0.5, 1.0);
            highp vec3 param_26 = eye_pos_local;
            highp vec2 param_27 = output_pixel_size;
            highp vec2 param_28 = output_aspect;
            highp float param_29 = in_geom_mode;
            highp float param_30 = geom_radius_scaled;
            highp float param_31 = in_geom_view_dist;
            highp mat3 param_32 = global_to_local;
            highp mat2 param_33;
            highp vec2 _3428 = hrg_get_curved_video_uv_coords_and_tangent_matrix(param_25, param_26, param_27, param_28, param_29, param_30, param_31, param_32, param_33);
            pixel_to_video_uv = param_33;
            highp vec2 bottom_edge_curved_ctr_coord = _3428 - vec2(0.5);
            ctr_curved_coord.x = (ctr_curved_coord.x * 0.5) / right_edge_curved_ctr_coord.x;
            ctr_curved_coord.y = (ctr_curved_coord.y * 0.5) / bottom_edge_curved_ctr_coord.y;
        }
        if (pin_inner_edge == 1.0)
        {
            if (in_geom_tilt_angle_y != 0.0)
            {
                highp vec2 param_34 = vec2(0.5, 0.0);
                highp vec3 param_35 = eye_pos_local;
                highp vec2 param_36 = output_pixel_size;
                highp vec2 param_37 = output_aspect;
                highp float param_38 = in_geom_mode;
                highp float param_39 = geom_radius_scaled;
                highp float param_40 = in_geom_view_dist;
                highp mat3 param_41 = global_to_local;
                highp mat2 param_42;
                highp vec2 _3471 = hrg_get_curved_video_uv_coords_and_tangent_matrix(param_34, param_35, param_36, param_37, param_38, param_39, param_40, param_41, param_42);
                pixel_to_video_uv = param_42;
                highp vec2 top_edge_curved_ctr_coord = _3471;
                ctr_curved_coord.y -= top_edge_curved_ctr_coord.y;
            }
            if (in_geom_tilt_angle_x != 0.0)
            {
                highp vec2 param_43 = vec2(0.0, 0.5);
                highp vec3 param_44 = eye_pos_local;
                highp vec2 param_45 = output_pixel_size;
                highp vec2 param_46 = output_aspect;
                highp float param_47 = in_geom_mode;
                highp float param_48 = geom_radius_scaled;
                highp float param_49 = in_geom_view_dist;
                highp mat3 param_50 = global_to_local;
                highp mat2 param_51;
                highp vec2 _3500 = hrg_get_curved_video_uv_coords_and_tangent_matrix(param_43, param_44, param_45, param_46, param_47, param_48, param_49, param_50, param_51);
                pixel_to_video_uv = param_51;
                highp vec2 left_edge_curved_ctr_coord = _3500;
                ctr_curved_coord.x -= left_edge_curved_ctr_coord.x;
            }
        }
        curved_coord = ctr_curved_coord + vec2(0.5);
    }
    else
    {
        curved_coord = in_coord;
        pixel_to_video_uv = mat2(vec2(output_pixel_size.x, 0.0), vec2(0.0, output_pixel_size.y));
    }
    return curved_coord;
}

highp vec2 HSM_GetCurvatureValues(highp float screen_aspect)
{
    highp vec2 _3633;
    if (screen_aspect < 1.0)
    {
        _3633 = vec2((((2.0 * global.HSM_CURVATURE_2D_SCALE_SHORT_AXIS) / 100.0) * 2.0) / 100.0, ((global.HSM_CURVATURE_2D_SCALE_LONG_AXIS / 100.0) * 3.0) / 100.0);
    }
    else
    {
        _3633 = vec2(((global.HSM_CURVATURE_2D_SCALE_LONG_AXIS / 100.0) * 3.0) / 100.0, (((2.0 * global.HSM_CURVATURE_2D_SCALE_SHORT_AXIS) / 100.0) * 2.0) / 100.0);
    }
    highp vec2 curvature_values = _3633;
    return curvature_values;
}

highp vec2 HSM_GetCrtPiCurvedCoord(inout highp vec2 in_coord, inout highp vec2 in_curvature)
{
    in_curvature *= 5.0;
    highp vec2 barrelScale = vec2(1.0) - (in_curvature * 0.23000000417232513427734375);
    in_coord -= vec2(0.5);
    highp float _4137;
    if (HSM_CURVATURE_MODE == 2.0)
    {
        _4137 = 0.0;
    }
    else
    {
        _4137 = in_coord.y * in_coord.y;
    }
    highp float rsq = (in_coord.x * in_coord.x) + _4137;
    in_coord += (in_coord * (in_curvature * rsq));
    in_coord *= barrelScale;
    in_coord += vec2(0.5);
    return in_coord;
}

highp vec2 HSM_Get2DCurvedCoord(highp vec2 in_coord, highp vec2 curvature_values)
{
    highp vec2 ctr_curved_coord = vec2(0.0);
    highp vec2 param_1 = in_coord;
    highp vec2 param_2 = curvature_values;
    highp vec2 _4168 = HSM_GetCrtPiCurvedCoord(param_1, param_2);
    ctr_curved_coord = _4168 - vec2(0.5);
    highp vec2 param_3 = vec2(1.0, 0.5);
    highp vec2 param_4 = curvature_values;
    highp vec2 _4175 = HSM_GetCrtPiCurvedCoord(param_3, param_4);
    highp vec2 right_edge_curved_ctr_coord = _4175 - vec2(0.5);
    ctr_curved_coord.x = (ctr_curved_coord.x * 0.5) / right_edge_curved_ctr_coord.x;
    highp vec2 param_5 = vec2(0.5, 1.0);
    highp vec2 param_6 = curvature_values;
    highp vec2 _4189 = HSM_GetCrtPiCurvedCoord(param_5, param_6);
    highp vec2 bottom_edge_curved_ctr_coord = _4189 - vec2(0.5);
    ctr_curved_coord.y = (ctr_curved_coord.y * 0.5) / bottom_edge_curved_ctr_coord.y;
    return ctr_curved_coord + vec2(0.5);
}

highp vec2 HSM_GetCurvedCoord(highp vec2 in_coord, highp float curvature_multiplier, highp float screen_aspect)
{
    if (HSM_CURVATURE_MODE == CURVATURE_MODE_OFF)
    {
        return in_coord;
    }
    highp float epsilon = 0.00200000009499490261077880859375;
    highp vec2 adjusted_coord = in_coord;
    highp float tilt_angle_y = HSM_CURVATURE_3D_TILT_ANGLE_Y;
    highp float tilt_angle_x = HSM_CURVATURE_3D_TILT_ANGLE_X;
    highp float pin_inner_edge = 0.0;
    highp vec2 curved_coord = vec2(0.0);
    if (HSM_CURVATURE_MODE > CURVATURE_MODE_2D_CYLINDER)
    {
        if (HSM_USE_GEOM > 0.5)
        {
            highp vec2 param_1 = in_coord;
            highp float param_2 = HSM_CURVATURE_3D_TILT_ANGLE_X;
            highp float param_3 = HSM_CURVATURE_3D_TILT_ANGLE_Y;
            highp float param_4 = HSM_CURVATURE_3D_RADIUS;
            highp float param_5 = HSM_CURVATURE_3D_VIEW_DIST;
            highp float param_6 = screen_aspect;
            curved_coord = HSM_GetGeomCurvedCoordRetainWidth(param_1, param_2, param_3, param_4, param_5, param_6);
        }
        else
        {
            highp float geom_radius_with_mult = HSM_CURVATURE_3D_RADIUS;
            if (HSM_CURVATURE_MODE == CURVATURE_MODE_3D_1)
            {
                geom_radius_with_mult -= 0.4000000059604644775390625;
            }
            if (HSM_CURVATURE_MODE == CURVATURE_MODE_3D_CYLINDER)
            {
                geom_radius_with_mult -= 1.0;
            }
            geom_radius_with_mult *= (1.0 / (curvature_multiplier + epsilon));
            highp float geom_mode = HSM_CURVATURE_MODE - 2.0;
            highp vec2 param_7 = adjusted_coord;
            highp float param_8 = geom_mode;
            highp float param_9 = geom_radius_with_mult;
            highp float param_10 = HSM_CURVATURE_3D_VIEW_DIST;
            highp float param_11 = tilt_angle_x;
            highp float param_12 = tilt_angle_y;
            highp float param_13 = screen_aspect;
            highp float param_14 = pin_inner_edge;
            highp vec2 param_15 = global.SourceSize.xy;
            highp vec2 param_16 = global.OutputSize.xy;
            highp mat2 param_17;
            highp vec2 _4296 = HRG_GetGeomCurvedCoord(param_7, param_8, param_9, param_10, param_11, param_12, param_13, param_14, param_15, param_16, param_17);
            highp mat2 pixel_to_video_uv = param_17;
            curved_coord = _4296;
        }
    }
    else
    {
        highp float param_18 = screen_aspect;
        highp vec2 curvature_values = HSM_GetCurvatureValues(param_18) * curvature_multiplier;
        highp vec2 param_19 = adjusted_coord;
        highp vec2 param_20 = curvature_values;
        curved_coord = HSM_Get2DCurvedCoord(param_19, param_20);
    }
    return curved_coord;
}

highp vec2 HSM_GetTubeCurvedCoord(highp vec2 screen_coord, highp float curvature_scale, highp vec2 screen_scale, highp vec2 tube_scale, highp float screen_aspect, highp float apply_black_edge_offset)
{
    highp vec2 black_edge_scale_offset = tube_scale / screen_scale;
    highp vec2 tube_curved_coord = vec2(0.5);
    if (global.HSM_BZL_USE_INDEPENDENT_CURVATURE == 1.0)
    {
        highp vec2 _4491;
        if (screen_aspect < 1.0)
        {
            _4491 = vec2((((2.0 * global.HSM_BZL_INDEPENDENT_CURVATURE_SCALE_SHORT_AXIS) / 100.0) * 2.0) / 100.0, ((global.HSM_BZL_INDEPENDENT_CURVATURE_SCALE_LONG_AXIS / 100.0) * 3.0) / 100.0);
        }
        else
        {
            _4491 = vec2(((global.HSM_BZL_INDEPENDENT_CURVATURE_SCALE_LONG_AXIS / 100.0) * 3.0) / 100.0, (((2.0 * global.HSM_BZL_INDEPENDENT_CURVATURE_SCALE_SHORT_AXIS) / 100.0) * 2.0) / 100.0);
        }
        highp vec2 curvature_values = _4491;
        curvature_values *= ((curvature_scale * global.HSM_BZL_INNER_CURVATURE_SCALE) / 100.0);
        highp vec2 param_1 = screen_coord;
        highp vec2 param_2 = curvature_values;
        tube_curved_coord = HSM_Get2DCurvedCoord(param_1, param_2);
    }
    else
    {
        highp vec2 param_3 = screen_coord;
        highp float param_4 = (curvature_scale * global.HSM_BZL_INNER_CURVATURE_SCALE) / 100.0;
        highp float param_5 = screen_aspect;
        tube_curved_coord = HSM_GetCurvedCoord(param_3, param_4, param_5);
    }
    if (apply_black_edge_offset == 1.0)
    {
        highp vec2 param_6 = tube_curved_coord;
        highp vec2 param_7 = black_edge_scale_offset;
        tube_curved_coord = HSM_GetInverseScaledCoord(param_6, param_7);
    }
    return tube_curved_coord;
}

highp vec2 GetDefaultScreenScale()
{
    highp float output_aspect = global.FinalViewportSize.x / global.FinalViewportSize.y;
    highp vec2 out_placement_scale = vec2(1.1058499813079833984375, 0.82959997653961181640625);
    out_placement_scale.x /= output_aspect;
    return out_placement_scale;
}

highp vec2 GetDefaultBezelScale()
{
    highp float output_aspect = global.FinalViewportSize.x / global.FinalViewportSize.y;
    highp vec2 out_placement_scale = vec2(1.20500004291534423828125, 0.9110000133514404296875);
    out_placement_scale.x /= output_aspect;
    return out_placement_scale;
}

highp float HSM_GetBezelCoords(highp vec2 tube_diffuse_coord, highp vec2 tube_diffuse_scale, highp vec2 tube_scale, highp float screen_aspect, bool curve_coords_on, out highp vec2 bezel_outside_scale, inout highp vec2 bezel_outside_coord, inout highp vec2 bezel_outside_curved_coord, inout highp vec2 frame_outside_curved_coord)
{
    highp float output_aspect = global.OutputSize.x / global.OutputSize.y;
    highp vec2 bezel_outer_pos_offset = vec2(0.0, HSM_BZL_OUTER_POSITION_Y);
    highp vec2 param_1 = tube_diffuse_scale;
    highp float param_2 = screen_aspect;
    highp vec2 bezel_outer_scale_offset = HSM_GetOuterBezelScale(param_1, param_2);
    bezel_outside_coord = tube_diffuse_coord + bezel_outer_pos_offset;
    bezel_outside_curved_coord = bezel_outside_coord;
    if (curve_coords_on)
    {
        bool _4804 = HSM_CURVATURE_MODE > 0.0;
        bool _4812;
        if (_4804)
        {
            _4812 = (HSM_CURVATURE_3D_TILT_ANGLE_X != 0.0) || (HSM_CURVATURE_3D_TILT_ANGLE_Y != 0.0);
        }
        else
        {
            _4812 = _4804;
        }
        if (_4812)
        {
            highp vec2 param_3 = bezel_outside_curved_coord;
            highp float param_4 = 0.0;
            highp float param_5 = (bezel_outer_scale_offset.x * output_aspect) / bezel_outer_scale_offset.y;
            bezel_outside_curved_coord = HSM_GetCurvedCoord(param_3, param_4, param_5);
        }
    }
    highp vec2 black_edge_scale_offset = tube_scale / tube_diffuse_scale;
    bezel_outside_scale = (tube_diffuse_scale * black_edge_scale_offset) * bezel_outer_scale_offset;
    highp vec2 param_6 = bezel_outside_coord;
    highp vec2 param_7 = black_edge_scale_offset * bezel_outer_scale_offset;
    bezel_outside_coord = HSM_GetInverseScaledCoord(param_6, param_7) + vec2(0.0, HSM_BZL_OUTER_POSITION_Y);
    highp vec2 param_8 = bezel_outside_curved_coord;
    highp vec2 param_9 = black_edge_scale_offset * bezel_outer_scale_offset;
    bezel_outside_curved_coord = HSM_GetInverseScaledCoord(param_8, param_9) + vec2(0.0, HSM_BZL_OUTER_POSITION_Y);
    frame_outside_curved_coord = (((bezel_outside_curved_coord + vec2(0.0, HSM_FRM_OUTER_POS_Y)) - vec2(0.5)) / vec2(((HSM_FRM_THICKNESS * HSM_FRM_THICKNESS_SCALE_X) / ((tube_diffuse_scale.x / tube_diffuse_scale.y) * output_aspect)) + 1.0, HSM_FRM_THICKNESS + 1.0)) + vec2(0.5);
    if (HSM_BZL_OUTER_CURVATURE_SCALE > 0.0)
    {
        if (curve_coords_on)
        {
            highp vec2 param_10 = bezel_outside_curved_coord;
            highp float param_11 = HSM_BZL_OUTER_CURVATURE_SCALE;
            highp vec2 param_12 = tube_diffuse_scale;
            highp vec2 param_13 = tube_scale;
            highp float param_14 = ((bezel_outer_scale_offset.x * global.OutputSize.x) / global.OutputSize.y) / bezel_outer_scale_offset.y;
            highp float param_15 = 0.0;
            bezel_outside_curved_coord = HSM_GetTubeCurvedCoord(param_10, param_11, param_12, param_13, param_14, param_15);
        }
        if (curve_coords_on)
        {
            if (HSM_FRM_OUTER_CURVATURE_SCALE > 0.0)
            {
                highp vec2 param_16 = frame_outside_curved_coord;
                highp float param_17 = HSM_BZL_OUTER_CURVATURE_SCALE * HSM_FRM_OUTER_CURVATURE_SCALE;
                highp vec2 param_18 = tube_diffuse_scale;
                highp vec2 param_19 = tube_scale;
                highp float param_20 = ((bezel_outer_scale_offset.x * global.OutputSize.x) / global.OutputSize.y) / bezel_outer_scale_offset.y;
                highp float param_21 = 0.0;
                frame_outside_curved_coord = HSM_GetTubeCurvedCoord(param_16, param_17, param_18, param_19, param_20, param_21);
            }
        }
    }
    DEFAULT_SCREEN_SCALE = GetDefaultScreenScale();
    DEFAULT_BEZEL_SCALE = GetDefaultBezelScale();
    return 0.0;
}

bool HHLP_IsOutsideCoordSpace(highp vec2 in_coord)
{
    bool _1630 = abs(in_coord.x - 0.5) > 0.500999987125396728515625;
    bool _1640;
    if (!_1630)
    {
        _1640 = abs(in_coord.y - 0.5) > 0.500999987125396728515625;
    }
    else
    {
        _1640 = _1630;
    }
    return _1640;
}

highp vec2 HSM_GetCRTShaderCurvedCoord(highp vec2 in_coord)
{
    highp vec2 param_1 = in_coord;
    highp float param_2 = 1.0;
    highp float param_3 = SCREEN_ASPECT;
    highp vec2 out_coord = HSM_GetCurvedCoord(param_1, param_2, param_3);
    highp vec2 param_4 = out_coord;
    if (HHLP_IsOutsideCoordSpace(param_4))
    {
        highp vec2 tube_scale_ratio = TUBE_SCALE / SCREEN_SCALE;
        out_coord = ((out_coord - vec2(0.5)) / tube_scale_ratio) + vec2(0.5);
    }
    else
    {
        if (HSM_CRT_CURVATURE_SCALE < 100.0)
        {
            highp vec2 param_5 = in_coord;
            highp float param_6 = HSM_CRT_CURVATURE_SCALE;
            highp float param_7 = SCREEN_ASPECT;
            out_coord = HSM_GetCurvedCoord(param_5, param_6, param_7);
        }
    }
    return out_coord;
}

highp vec2 HSM_GetMirrorWrappedCoord(inout highp vec2 in_coord)
{
    highp vec2 ctr_coord = in_coord - vec2(0.5);
    bool _4358 = abs(ctr_coord.x) > 0.5;
    bool _4366;
    if (!_4358)
    {
        _4366 = abs(ctr_coord.y) > 0.5;
    }
    else
    {
        _4366 = _4358;
    }
    if (_4366)
    {
        in_coord = ((ctr_coord / vec2(HSM_SCREEN_REFLECTION_SCALE)) + vec2(0.5)) + vec2(HSM_SCREEN_REFLECTION_POS_X, HSM_SCREEN_REFLECTION_POS_Y);
    }
    in_coord = mod(in_coord, vec2(2.0));
    highp vec2 ctr_mirror_coord = in_coord - vec2(0.5);
    highp float mirror_x = clamp(clamp(abs(ctr_mirror_coord.x) - 0.5, 0.0, 1.0) * 100000.0, 0.0, 1.0);
    highp float mirror_y = clamp(clamp(abs(ctr_mirror_coord.y) - 0.5, 0.0, 1.0) * 100000.0, 0.0, 1.0);
    ctr_mirror_coord.x -= (((mirror_x * 2.0) * sign(ctr_mirror_coord.x)) * (abs(ctr_mirror_coord.x) - 0.5));
    ctr_mirror_coord.y -= (((mirror_y * 2.0) * sign(ctr_mirror_coord.y)) * (abs(ctr_mirror_coord.y) - 0.5));
    return ctr_mirror_coord + vec2(0.5);
}

highp vec2 HSM_ApplyOverscan(highp vec2 in_coord, highp float overscan_x, highp float overscan_y)
{
    highp vec2 ctr_coord = (in_coord * 2.0) - vec2(1.0);
    ctr_coord /= (vec2(overscan_x, overscan_y) + vec2(1.0));
    return (ctr_coord * 0.5) + vec2(0.5);
}

highp float HHLP_EasePowerIn(inout highp float x, highp float in_exponent)
{
    x = max(0.0, min(x, 1.0));
    return pow(x, in_exponent);
}

highp float HHLP_EasePowerOut(inout highp float x, highp float in_exponent)
{
    x = 1.0 - max(0.0, min(x, 1.0));
    return 1.0 - pow(x, in_exponent);
}

highp float HSM_GetRasterBloomScale(highp float raster_bloom_overscan_mode, highp float raster_bloom_mult, highp float screen_avg_luma)
{
    highp float neutral_range = global.HSM_OVERSCAN_RASTER_BLOOM_NEUTRAL_RANGE;
    highp float bloom_scale = 1.0;
    highp float neutral_center = global.HSM_OVERSCAN_RASTER_BLOOM_NEUTRAL_RANGE_CENTER;
    highp float neutral_min = neutral_center - neutral_range;
    highp float neutral_max = neutral_center + neutral_range;
    highp float adjusted_luma = neutral_center;
    bool _4608 = screen_avg_luma < (0.5 - neutral_range);
    bool _4616;
    if (!_4608)
    {
        _4616 = screen_avg_luma > (0.5 + neutral_range);
    }
    else
    {
        _4616 = _4608;
    }
    if (_4616)
    {
        if (screen_avg_luma < neutral_min)
        {
            highp float param_1 = smoothstep(0.0, neutral_min, screen_avg_luma);
            highp float param_2 = 2.0;
            highp float _4630 = HHLP_EasePowerIn(param_1, param_2);
            adjusted_luma = neutral_center * _4630;
        }
        if (screen_avg_luma > neutral_max)
        {
            highp float param_3 = smoothstep(neutral_max, 1.0, screen_avg_luma);
            highp float param_4 = 2.0;
            highp float _4645 = HHLP_EasePowerOut(param_3, param_4);
            adjusted_luma = neutral_center + ((1.0 - neutral_center) * _4645);
        }
    }
    bloom_scale = 1.0 + (raster_bloom_mult * ((1.0 - (0.5 * raster_bloom_overscan_mode)) - adjusted_luma));
    return bloom_scale;
}

highp vec2 HSM_ApplyRasterBloomOverscan(highp vec2 in_coord, highp float raster_bloom_overscan_mode, highp float raster_bloom_mult, highp float screen_avg_luma)
{
    highp vec2 ctr_coord = (in_coord * 2.0) - vec2(1.0);
    highp float param_1 = raster_bloom_overscan_mode;
    highp float param_2 = raster_bloom_mult;
    highp float param_3 = screen_avg_luma;
    highp float raster_bloom_factor = HSM_GetRasterBloomScale(param_1, param_2, param_3);
    ctr_coord *= vec2(raster_bloom_factor);
    return (ctr_coord * 0.5) + vec2(0.5);
}

highp vec2 HSM_GetCrtShaderFinalCoord(highp vec2 screen_coord, highp vec2 screen_scale, highp float raster_bloom_avg_lum, inout highp vec2 screen_curved_coord)
{
    highp vec2 param_1 = screen_coord;
    screen_curved_coord = HSM_GetCRTShaderCurvedCoord(param_1);
    highp vec2 param_2 = screen_curved_coord;
    highp vec2 _4688 = HSM_GetMirrorWrappedCoord(param_2);
    highp vec2 screen_curved_coord_with_overscan_and_mirror = _4688;
    highp vec2 param_3 = screen_curved_coord_with_overscan_and_mirror;
    highp float param_4 = (global.HSM_OVERSCAN_AMOUNT / 100.0) + (global.HSM_OVERSCAN_X / 100.0);
    highp float param_5 = (global.HSM_OVERSCAN_AMOUNT / 100.0) + (global.HSM_OVERSCAN_Y / 100.0);
    screen_curved_coord_with_overscan_and_mirror = HSM_ApplyOverscan(param_3, param_4, param_5);
    if (global.HSM_OVERSCAN_RASTER_BLOOM_ON > 0.5)
    {
        highp vec2 param_6 = screen_curved_coord_with_overscan_and_mirror;
        highp float param_7 = global.HSM_OVERSCAN_RASTER_BLOOM_MODE;
        highp float param_8 = global.HSM_OVERSCAN_RASTER_BLOOM_AMOUNT / 100.0;
        highp float param_9 = raster_bloom_avg_lum;
        screen_curved_coord_with_overscan_and_mirror = HSM_ApplyRasterBloomOverscan(param_6, param_7, param_8, param_9);
    }
    return screen_curved_coord_with_overscan_and_mirror;
}

highp float HSM_GetCornerMask(highp vec2 in_coord, highp float screen_aspect, highp float corner_radius, highp float edge_sharpness)
{
    highp vec2 new_coord = min(in_coord, vec2(1.0) - in_coord) * vec2(screen_aspect, 1.0);
    highp vec2 corner_distance = vec2(max(corner_radius / 1000.0, (1.0 - edge_sharpness) * 0.00999999977648258209228515625));
    new_coord = corner_distance - min(new_coord, corner_distance);
    highp float _distance = sqrt(dot(new_coord, new_coord));
    return clamp((corner_distance.x - _distance) * ((edge_sharpness * 500.0) + 100.0), 0.0, 1.0);
}

highp float intsmear_func(highp float z, highp float coeffs[7])
{
    highp float z2 = z * z;
    highp float zn = z;
    highp float ret = 0.0;
    for (int i = 0; i < 7; i++)
    {
        ret += (zn * coeffs[i]);
        zn *= z2;
    }
    return ret;
}

highp float intsmear(highp float x, highp float dx, highp float d, highp float coeffs[7])
{
    highp float zl = clamp((x - (dx * 0.5)) / d, -1.0, 1.0);
    highp float zh = clamp((x + (dx * 0.5)) / d, -1.0, 1.0);
    highp float param_1 = zh;
    highp float param_2[7] = coeffs;
    highp float param_3 = zl;
    highp float param_4[7] = coeffs;
    return (d * (intsmear_func(param_1, param_2) - intsmear_func(param_3, param_4))) / dx;
}

highp vec2 HSM_GetRotatedDerezedSize()
{
    return (global.DerezedPassSize.yx * abs(HSM_ROTATE_CORE_IMAGE)) + (global.DerezedPassSize.xy * (1.0 - abs(HSM_ROTATE_CORE_IMAGE)));
}

highp vec2 HSM_RotateCoordinate(highp vec2 in_coord, highp float rotation)
{
    if (rotation == 0.0)
    {
        return in_coord;
    }
    highp float abs_rotation = abs(rotation);
    highp vec2 ctr_coord = in_coord - vec2(0.5);
    ctr_coord = ((ctr_coord * (1.0 - abs_rotation)) + (vec2(-ctr_coord.y, ctr_coord.x) * (clamp(abs_rotation, 0.0, 1.0) * abs_rotation))) + (vec2(ctr_coord.y, -ctr_coord.x) * (abs(clamp(abs_rotation, -1.0, 0.0)) * abs_rotation));
    if (rotation < 0.0)
    {
        ctr_coord *= (-1.0);
    }
    return ctr_coord + vec2(0.5);
}

highp vec4 HSM_GetTexSampleFromSampleStartAndSize(highp sampler2D in_sampler, inout highp vec2 in_screen_coord, highp vec2 sample_start_pixel_coord, highp vec2 window_size)
{
    highp vec2 core_prepped_size = HSM_GetRotatedDerezedSize();
    if (HSM_DUALSCREEN_MODE > 0.0)
    {
        if (HSM_FLIP_CORE_VERTICAL == (-1.0))
        {
            in_screen_coord.y = 1.0 - in_screen_coord.y;
        }
    }
    highp vec2 px_coord = SAMPLE_AREA_START_PIXEL_COORD + (in_screen_coord * window_size);
    highp vec2 sample_coord = px_coord / core_prepped_size;
    highp vec2 param_1 = sample_coord;
    highp float param_2 = HSM_ROTATE_CORE_IMAGE;
    sample_coord = HSM_RotateCoordinate(param_1, param_2);
    highp vec4 out_color = texture(in_sampler, sample_coord);
    return out_color;
}

highp vec4 HSM_GetCroppedTexSample(highp sampler2D in_sampler, highp vec2 in_screen_coord)
{
    highp vec2 param_1 = in_screen_coord;
    highp vec2 param_2 = SAMPLE_AREA_START_PIXEL_COORD;
    highp vec2 param_3 = CROPPED_ROTATED_SIZE;
    highp vec4 _4565 = HSM_GetTexSampleFromSampleStartAndSize(in_sampler, param_1, param_2, param_3);
    return _4565;
}

highp vec3 fetch_offset(highp sampler2D in_sampler, highp vec2 coord, inout highp vec2 offset)
{
    offset = vec2(0.0);
    highp vec2 texel_size = vec2(1.0) / CROPPED_ROTATED_SIZE;
    highp vec2 pixel_coord = (SAMPLE_AREA_START_PIXEL_COORD + (coord * CROPPED_ROTATED_SIZE)) + offset;
    highp vec2 param_1 = coord + (offset * texel_size);
    highp vec3 out_rgb = HSM_GetCroppedTexSample(in_sampler, param_1).xyz;
    out_rgb = pow(vec3(param.LCD_GAIN) * out_rgb, vec3(param.LCD_GAMMA));
    out_rgb += vec3(param.LCD_AMBIENT / 100.0);
    return out_rgb;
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
    highp float _694;
    if (HSM_USE_SNAP_TO_CLOSEST_INT_SCALE > 0.5)
    {
        _694 = global.HSM_SNAP_TO_CLOSEST_INT_SCALE_TOLERANCE / 100.0;
    }
    else
    {
        _694 = 0.0;
    }
    HSM_SNAP_TO_CLOSEST_INT_SCALE_TOLERANCE = _694;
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
    HSM_BZL_INNER_EDGE_THICKNESS = global.HSM_BZL_INNER_EDGE_THICKNESS * 7.0000001869630068540573120117188e-05;
    HSM_BZL_INNER_EDGE_SHARPNESS = global.HSM_BZL_INNER_EDGE_SHARPNESS / 100.0;
    HSM_BZL_OUTER_POSITION_Y = global.HSM_BZL_OUTER_POSITION_Y / 2000.0;
    HSM_BZL_OUTER_CURVATURE_SCALE = global.HSM_BZL_OUTER_CURVATURE_SCALE / 100.0;
    HSM_BZL_OUTER_CORNER_RADIUS_SCALE = (0.89999997615814208984375 * global.HSM_BZL_OUTER_CORNER_RADIUS_SCALE) / 100.0;
    HSM_BZL_NOISE = global.HSM_BZL_NOISE / 100.0;
    HSM_BZL_INNER_EDGE_SHADOW = global.HSM_BZL_INNER_EDGE_SHADOW / 100.0;
    HSM_BZL_BRIGHTNESS = global.HSM_BZL_BRIGHTNESS / 100.0;
    HSM_BZL_BRIGHTNESS_MULT_TOP = global.HSM_BZL_BRIGHTNESS_MULT_TOP / 100.0;
    HSM_BZL_BRIGHTNESS_MULT_BOTTOM = global.HSM_BZL_BRIGHTNESS_MULT_BOTTOM / 100.0;
    HSM_BZL_BRIGHTNESS_MULT_SIDES = global.HSM_BZL_BRIGHTNESS_MULT_SIDES / 100.0;
    HSM_BZL_BRIGHTNESS_MULT_SIDE_LEFT = global.HSM_BZL_BRIGHTNESS_MULT_SIDE_LEFT / 100.0;
    HSM_BZL_BRIGHTNESS_MULT_SIDE_RIGHT = global.HSM_BZL_BRIGHTNESS_MULT_SIDE_RIGHT / 100.0;
    HSM_BZL_HIGHLIGHT = global.HSM_BZL_HIGHLIGHT / 100.0;
    HSM_BZL_INNER_EDGE_HIGHLIGHT = global.HSM_BZL_INNER_EDGE_HIGHLIGHT / 100.0;
    HSM_BZL_COLOR_HUE = global.HSM_BZL_COLOR_HUE / 360.0;
    HSM_BZL_COLOR_SATURATION = global.HSM_BZL_COLOR_SATURATION / 100.0;
    HSM_BZL_COLOR_VALUE = global.HSM_BZL_COLOR_VALUE / 100.0;
    HSM_BZL_AMBIENT_LIGHTING_MULTIPLIER = global.HSM_BZL_AMBIENT_LIGHTING_MULTIPLIER / 100.0;
    HSM_BZL_AMBIENT2_LIGHTING_MULTIPLIER = global.HSM_BZL_AMBIENT2_LIGHTING_MULTIPLIER / 100.0;
    HSM_FRM_USE_INDEPENDENT_COLOR = global.HSM_FRM_USE_INDEPENDENT_COLOR;
    HSM_FRM_COLOR_HUE = global.HSM_FRM_COLOR_HUE / 360.0;
    HSM_FRM_COLOR_SATURATION = global.HSM_FRM_COLOR_SATURATION / 100.0;
    HSM_FRM_COLOR_VALUE = global.HSM_FRM_COLOR_VALUE / 100.0;
    HSM_FRM_OPACITY = global.HSM_FRM_OPACITY / 100.0;
    HSM_FRM_BLEND_MODE = 1.0;
    HSM_FRM_TEXTURE_OPACITY = global.HSM_FRM_TEXTURE_OPACITY / 100.0;
    HSM_FRM_TEXTURE_BLEND_MODE = global.HSM_FRM_TEXTURE_BLEND_MODE;
    HSM_FRM_NOISE = global.HSM_FRM_NOISE / 100.0;
    HSM_FRM_INNER_EDGE_THICKNESS = global.HSM_FRM_INNER_EDGE_THICKNESS * 2.9999999242136254906654357910156e-05;
    HSM_FRM_INNER_EDGE_HIGHLIGHT = global.HSM_FRM_INNER_EDGE_HIGHLIGHT * 0.001000000047497451305389404296875;
    HSM_FRM_THICKNESS = global.HSM_FRM_THICKNESS * 0.00069999997504055500030517578125;
    HSM_FRM_THICKNESS_SCALE_X = global.HSM_FRM_THICKNESS_SCALE_X / 100.0;
    HSM_FRM_OUTER_POS_Y = global.HSM_FRM_OUTER_POS_Y / 100.0;
    HSM_FRM_OUTER_CURVATURE_SCALE = global.HSM_FRM_OUTER_CURVATURE_SCALE / 100.0;
    HSM_FRM_OUTER_CORNER_RADIUS = global.HSM_FRM_OUTER_CORNER_RADIUS;
    HSM_FRM_OUTER_EDGE_THICKNESS = global.HSM_FRM_OUTER_EDGE_THICKNESS * 5.9999998484272509813308715820312e-05;
    HSM_FRM_OUTER_EDGE_SHADING = global.HSM_FRM_OUTER_EDGE_SHADING / 100.0;
    HSM_FRM_SHADOW_OPACITY = global.HSM_FRM_SHADOW_OPACITY / 100.0;
    HSM_FRM_SHADOW_WIDTH = global.HSM_FRM_SHADOW_WIDTH / 1000.0;
    HSM_REFLECT_CORNER_FADE = global.HSM_REFLECT_CORNER_FADE / 100.0;
    HSM_REFLECT_CORNER_FADE_DISTANCE = global.HSM_REFLECT_CORNER_FADE_DISTANCE / 100.0;
    HSM_REFLECT_CORNER_INNER_SPREAD = global.HSM_REFLECT_CORNER_INNER_SPREAD / 100.0;
    HSM_REFLECT_CORNER_OUTER_SPREAD = global.HSM_REFLECT_CORNER_OUTER_SPREAD / 100.0;
    HSM_REFLECT_CORNER_ROTATION_OFFSET_TOP = global.HSM_REFLECT_CORNER_ROTATION_OFFSET_TOP;
    HSM_REFLECT_CORNER_ROTATION_OFFSET_BOTTOM = global.HSM_REFLECT_CORNER_ROTATION_OFFSET_BOTTOM;
    HSM_REFLECT_CORNER_SPREAD_FALLOFF = global.HSM_REFLECT_CORNER_SPREAD_FALLOFF;
    MAX_LAYER_ORDER = 12.0;
    coeffs_x = float[](1.0, -0.666666686534881591796875, -0.20000000298023223876953125, 0.571428596973419189453125, -0.111111111938953399658203125, -0.181818187236785888671875, 0.076923079788684844970703125);
    coeffs_y = float[](1.0, 0.0, -0.800000011920928955078125, 0.2857142984867095947265625, 0.4444444477558135986328125, -0.36363637447357177734375, 0.076923079788684844970703125);
    highp vec2 param_1 = vTexCoord;
    highp vec2 viewportCoordTransformed = HSM_GetViewportCoordWithZoomAndPan(param_1);
    highp vec2 param_2 = vTexCoord;
    highp vec4 _5059 = HSM_UpdateGlobalScreenValuesFromCache(InfoCachePass, param_2);
    highp vec2 cache_bounds_coord = SCREEN_COORD;
    highp vec2 param_3 = TUBE_DIFFUSE_COORD;
    highp vec2 param_4 = TUBE_DIFFUSE_SCALE;
    highp vec2 param_5 = TUBE_SCALE;
    highp float param_6 = SCREEN_ASPECT;
    bool param_7 = false;
    highp vec2 param_8 = BEZEL_OUTSIDE_SCALE;
    highp vec2 param_9 = BEZEL_OUTSIDE_COORD;
    highp vec2 param_10 = BEZEL_OUTSIDE_CURVED_COORD;
    highp vec2 param_11 = FRAME_OUTSIDE_CURVED_COORD;
    highp float _5079 = HSM_GetBezelCoords(param_3, param_4, param_5, param_6, param_7, param_8, param_9, param_10, param_11);
    BEZEL_OUTSIDE_SCALE = param_8;
    BEZEL_OUTSIDE_COORD = param_9;
    BEZEL_OUTSIDE_CURVED_COORD = param_10;
    FRAME_OUTSIDE_CURVED_COORD = param_11;
    cache_bounds_coord = ((BEZEL_OUTSIDE_COORD - vec2(0.5)) * 0.89999997615814208984375) + vec2(0.5);
    highp vec2 param_12 = cache_bounds_coord;
    if (HHLP_IsOutsideCoordSpace(param_12))
    {
        FragColor = vec4(0.0);
        return;
    }
    highp float raster_bloom_avg_lum = texture(AvgLumPass, vec2(0.5)).w;
    highp vec2 screen_curved_coord = vec2(0.5);
    highp vec2 param_13 = SCREEN_COORD;
    highp vec2 param_14 = SCREEN_SCALE;
    highp float param_15 = raster_bloom_avg_lum;
    highp vec2 param_16 = screen_curved_coord;
    highp vec2 _5113 = HSM_GetCrtShaderFinalCoord(param_13, param_14, param_15, param_16);
    screen_curved_coord = param_16;
    highp vec2 screen_curved_coord_with_overscan_and_mirror = _5113;
    highp vec2 curved_coord = screen_curved_coord_with_overscan_and_mirror;
    highp vec2 texelSize = vec2(1.0) / CROPPED_ROTATED_SIZE_WITH_RES_MULT;
    highp vec2 param_17 = ((screen_curved_coord - vec2(0.5)) * 1.0) + vec2(0.5);
    highp float param_18 = SCREEN_ASPECT;
    highp float param_19 = global.HSM_GLOBAL_CORNER_RADIUS * (global.HSM_SCREEN_CORNER_RADIUS_SCALE / 100.0);
    highp float param_20 = 0.89999997615814208984375;
    highp float screen_mask = HSM_GetCornerMask(param_17, param_18, param_19, param_20);
    highp vec2 range = global.OutputSize.zw / SCREEN_SCALE;
    highp vec3 cred = pow(vec3(param.LCD_RSUBPIX_R, param.LCD_RSUBPIX_G, param.LCD_RSUBPIX_B), vec3(2.2000000476837158203125));
    highp vec3 cgreen = pow(vec3(param.LCD_GSUBPIX_R, param.LCD_GSUBPIX_G, param.LCD_GSUBPIX_B), vec3(2.2000000476837158203125));
    highp vec3 cblue = pow(vec3(param.LCD_BSUBPIX_R, param.LCD_BSUBPIX_G, param.LCD_BSUBPIX_B), vec3(2.2000000476837158203125));
    ivec2 tli = ivec2(floor((curved_coord / texelSize) - vec2(0.4999000132083892822265625)));
    highp float subpix = ((((curved_coord.x / texelSize.x) - 0.4999000132083892822265625) - float(tli.x)) * 3.0) - 0.3300000131130218505859375;
    highp float rsubpix = (range.x / texelSize.x) * 3.0;
    highp float param_21 = subpix + 1.0;
    highp float param_22 = rsubpix;
    highp float param_23 = 1.5;
    highp float param_24[7] = coeffs_x;
    highp float param_25 = subpix;
    highp float param_26 = rsubpix;
    highp float param_27 = 1.5;
    highp float param_28[7] = coeffs_x;
    highp float param_29 = subpix - 1.0;
    highp float param_30 = rsubpix;
    highp float param_31 = 1.5;
    highp float param_32[7] = coeffs_x;
    highp vec3 lcol = vec3(intsmear(param_21, param_22, param_23, param_24), intsmear(param_25, param_26, param_27, param_28), intsmear(param_29, param_30, param_31, param_32));
    highp float param_33 = subpix - 2.0;
    highp float param_34 = rsubpix;
    highp float param_35 = 1.5;
    highp float param_36[7] = coeffs_x;
    highp float param_37 = subpix - 3.0;
    highp float param_38 = rsubpix;
    highp float param_39 = 1.5;
    highp float param_40[7] = coeffs_x;
    highp float param_41 = subpix - 4.0;
    highp float param_42 = rsubpix;
    highp float param_43 = 1.5;
    highp float param_44[7] = coeffs_x;
    highp vec3 rcol = vec3(intsmear(param_33, param_34, param_35, param_36), intsmear(param_37, param_38, param_39, param_40), intsmear(param_41, param_42, param_43, param_44));
    if (param.LCD_BGR > 0.5)
    {
        lcol = lcol.zyx;
        rcol = rcol.zyx;
    }
    subpix = ((curved_coord.y / texelSize.y) - 0.4999000132083892822265625) - float(tli.y);
    rsubpix = range.y / texelSize.y;
    highp float param_45 = subpix;
    highp float param_46 = rsubpix;
    highp float param_47 = 0.62999999523162841796875;
    highp float param_48[7] = coeffs_y;
    highp float tcol = intsmear(param_45, param_46, param_47, param_48);
    highp float param_49 = subpix - 1.0;
    highp float param_50 = rsubpix;
    highp float param_51 = 0.62999999523162841796875;
    highp float param_52[7] = coeffs_y;
    highp float bcol = intsmear(param_49, param_50, param_51, param_52);
    highp vec2 param_53 = curved_coord;
    highp vec2 param_54 = vec2(-1.0);
    highp vec3 _5317 = fetch_offset(Source, param_53, param_54);
    highp vec3 topLeftColor = (_5317 * lcol) * vec3(tcol);
    highp vec2 param_55 = curved_coord;
    highp vec2 param_56 = vec2(1.0);
    highp vec3 _5327 = fetch_offset(Source, param_55, param_56);
    highp vec3 bottomRightColor = (_5327 * rcol) * vec3(bcol);
    highp vec2 param_57 = curved_coord;
    highp vec2 param_58 = vec2(-1.0, 1.0);
    highp vec3 _5338 = fetch_offset(Source, param_57, param_58);
    highp vec3 bottomLeftColor = (_5338 * lcol) * vec3(bcol);
    highp vec2 param_59 = curved_coord;
    highp vec2 param_60 = vec2(1.0, -1.0);
    highp vec3 _5348 = fetch_offset(Source, param_59, param_60);
    highp vec3 topRightColor = (_5348 * rcol) * vec3(tcol);
    highp vec3 averageColor = ((topLeftColor + bottomRightColor) + bottomLeftColor) + topRightColor;
    highp vec2 param_61 = curved_coord;
    highp vec3 source_color = HSM_GetCroppedTexSample(Source, param_61).xyz;
    highp vec3 averageColorOutsideScreen = mix(mat3(vec3(cred), vec3(cgreen), vec3(cblue)) * pow(source_color, vec3(2.2000000476837158203125)), pow(source_color, vec3(2.2000000476837158203125)), vec3(0.75));
    averageColor = mix(averageColorOutsideScreen, averageColor, vec3(screen_mask));
    FragColor = vec4(averageColor, 1.0);
    FragColor = pow(FragColor, vec4(1.0 / (global.gamma_out / 2.2000000476837158203125)));
}

