#version 300 es
precision highp float;
precision highp int;

const vec4 _133[16] = vec4[](vec4(43.0, 74.0, 110.0, 110.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(0.0), vec4(0.0));
const vec4 _143[16] = vec4[](vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(43.0, 74.0, 110.0, 110.0), vec4(-12.0, 0.0, 34.0, 80.0), vec4(0.0), vec4(0.0));
const vec4 _161[16] = vec4[](vec4(26.0, 51.0, 82.0, 82.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-8.0), vec4(-8.0));
const vec4 _169[16] = vec4[](vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(26.0, 51.0, 82.0, 82.0), vec4(-17.0, -8.0, 19.0, 56.0), vec4(-8.0), vec4(-8.0));

struct CarrierPhaseConfig
{
    highp float h_freq_hz;
    highp float sc_freq_hz;
    highp float pixel_time_px;
    highp float field_phase;
    highp float field;
};

struct FamicomIRE
{
    highp float sync;
    highp float burst_low;
    highp float burst_high;
    highp float x0d;
    highp float x1d;
    highp float x2d;
    highp float x3d;
    highp float x00;
    highp float x10;
    highp float x20;
    highp float x30;
    highp float x0d_emph;
    highp float x1d_emph;
    highp float x2d_emph;
    highp float x3d_emph;
    highp float x00_emph;
    highp float x10_emph;
    highp float x20_emph;
    highp float x30_emph;
};

struct UBO
{
    highp mat4 MVP;
};

uniform UBO global;

struct Push
{
    highp vec4 OriginalSize;
    highp vec4 OutputSize;
    highp vec4 FrameHSize;
    highp float OriginalFPS;
    uint FrameCount;
    highp float SC_FREQ_MODE;
    highp float SC_FREQ;
    highp float PIXEL_CLOCK_MODE;
    highp float PIXEL_CLOCK;
    highp float H_FREQ_MODE;
    highp float H_FREQ;
    highp float V_FREQ_MODE;
    highp float V_FREQ;
    highp float H_BLANK_FUZZ;
    highp float SHORTEN_ODD_FIELD_TIME;
    highp float PAL;
};

uniform Push config;

uniform highp sampler2D Source;

in highp vec2 vTexCoord;
in highp float h_scale;
layout(location = 0) out highp vec4 FragColor;
in highp float carrier_h_freq_hz;
in highp float carrier_sc_freq_hz;
in highp float carrier_pixel_time_px;
in highp float carrier_field_phase;
in highp float carrier_field;

bool phase_gate_high(int color_phase, int phase_index)
{
    return int(mod(float(color_phase + phase_index), 12.0)) < 6;
}

void main()
{
    highp float output_x = vTexCoord.x * config.OutputSize.x;
    highp float active_width = config.OriginalSize.x * h_scale;
    highp float active_left = (config.OutputSize.x - active_width) * 0.5;
    highp float active_right = active_left + active_width;
    if ((output_x < active_left) || (output_x >= active_right))
    {
        FragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }
    highp vec3 rgb = texture(Source, vTexCoord).xyz;
    int color = int(floor((rgb.x * 15.0) + 0.5));
    int level = int(floor((rgb.y * 3.0) + 0.5));
    int emphasis = int(floor((rgb.z * 7.0) + 0.5));
    int color_index = clamp(color, 0, 15);
    int level_index = clamp(level, 0, 3);
    highp float voltage_low = _133[color_index][level_index] / 100.0;
    highp float voltage_high = _143[color_index][level_index] / 100.0;
    highp float voltage_low_emph = _161[color_index][level_index] / 100.0;
    highp float voltage_high_emph = _169[color_index][level_index] / 100.0;
    highp vec2 UV = vTexCoord * config.OutputSize.xy;
    highp float line = floor(UV.y);
    highp float base_center = floor(UV.x) + 0.5;
    highp float cycles_per_pixel = fract(carrier_sc_freq_hz * carrier_pixel_time_px);
    highp float cycles_per_line = fract(carrier_sc_freq_hz / carrier_h_freq_hz);
    highp float field_cycles = fract(carrier_field_phase / 6.283185482025146484375);
    highp float phase_offset_cycles = mix(-0.16666667163372039794921875, -0.20833332836627960205078125, config.PAL);
    highp float base_phase_cycles = fract((((base_center * cycles_per_pixel) + (line * cycles_per_line)) + field_cycles) + phase_offset_cycles);
    highp float pal_v_sign = 1.0 - ((2.0 * floor(mod(line, 2.0))) * config.PAL);
    highp float phase_cycles = fract(base_phase_cycles * pal_v_sign);
    int phase_index = int(mod(floor((12.0 * phase_cycles) + 9.9999997473787516355514526367188e-05), 12.0));
    int wave_phase = int(mod(float(color + phase_index), 12.0));
    bool emph_active = false;
    if (color < 14)
    {
        bool _276 = (emphasis & 1) != 0;
        bool _282;
        if (_276)
        {
            _282 = phase_gate_high(12, phase_index);
        }
        else
        {
            _282 = _276;
        }
        bool _295;
        if (!_282)
        {
            bool _288 = (emphasis & 2) != 0;
            bool _294;
            if (_288)
            {
                _294 = phase_gate_high(4, phase_index);
            }
            else
            {
                _294 = _288;
            }
            _295 = _294;
        }
        else
        {
            _295 = _282;
        }
        bool _308;
        if (!_295)
        {
            bool _301 = (emphasis & 4) != 0;
            bool _307;
            if (_301)
            {
                _307 = phase_gate_high(8, phase_index);
            }
            else
            {
                _307 = _301;
            }
            _308 = _307;
        }
        else
        {
            _308 = _295;
        }
        emph_active = _308;
    }
    if (emph_active)
    {
        voltage_low = voltage_low_emph;
        voltage_high = voltage_high_emph;
    }
    highp float voltage = (wave_phase < 6) ? voltage_high : voltage_low;
    FragColor = vec4(voltage, 0.0, 0.0, 1.0);
}

