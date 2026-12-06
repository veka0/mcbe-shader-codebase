#version 310 es

/*
* Available Macros:
*
* Passes:
* - BUILD_HISTOGRAM_PASS (not used)
* - CALCULATE_AVERAGE_PASS (not used)
* - CALCULATE_AVERAGE_FRAGMENT_PASS (not used)
* - CLEAN_UP_PASS (not used)
* - FALLBACK_PASS (not used)
*
* ThreadLimit:
* - THREAD_LIMIT__LIMITED_AT128 (not used)
* - THREAD_LIMIT__NATIVE (not used)
*
* Available Resources:
*
* Buffers:
* - uniform lowp sampler2D s_AdaptedFrameAverageLuminance;
* - layout(binding = 3, std430) buffer s_CurFrameLuminanceHistogramBuffer { Histogram s_CurFrameLuminanceHistogram[]; };
* - uniform lowp sampler2D s_GameColor;
* - uniform lowp sampler2D s_PreviousFrameAverageLuminance;
*
* Uniforms:
* - uniform vec4 Adaptation;
* - uniform vec4 AdaptiveParameters;
* - uniform vec4 CenterWeight;
* - uniform vec4 LogLuminanceRange;
* - uniform vec4 MinLogLuminance;
* - uniform vec4 PreExposureEnabled;
* - uniform vec4 QuantileBounds;
* - uniform vec4 ScreenSize;
*/

precision mediump float;
precision highp int;
struct Histogram {
    uint count;
};

layout(binding = 3, std430) buffer s_CurFrameLuminanceHistogram { Histogram CurFrameLuminanceHistogram[]; } var_1eccb;
uniform highp sampler2D s_PreviousFrameAverageLuminance;
uniform highp vec4 Adaptation;
uniform highp vec4 AdaptiveParameters;
uniform highp vec4 LogLuminanceRange;
uniform highp vec4 MinLogLuminance;
uniform highp vec4 QuantileBounds;
layout(location = 0) out highp vec4 bgfx_FragData0;
void main() {
    highp float var_667f2;
    var_667f2 = 0.0;
    highp float var_9c7af;
    for (uint var_44ec2 = 1u; var_44ec2 < 256u; var_667f2 = var_9c7af, var_44ec2++)
    {
        var_9c7af = var_667f2 + (float(var_1eccb.CurFrameLuminanceHistogram[var_44ec2].count) * 0.001953125);
    }
    highp float var_f6a30 = var_667f2 * QuantileBounds.x;
    highp float var_eb933 = var_667f2 * QuantileBounds.y;
    highp float var_54186;
    highp float var_fd30c;
    var_fd30c = 0.0;
    var_54186 = 0.0;
    highp float var_ac7e9;
    highp float var_70cee;
    highp float var_335c2;
    uint var_4f8e6 = 1u;
    highp float var_f9f72 = 0.0;
    for (; var_4f8e6 < 256u; var_f9f72 = var_335c2, var_fd30c = var_70cee, var_54186 = var_ac7e9, var_4f8e6++)
    {
        highp float var_99ffc = float(var_1eccb.CurFrameLuminanceHistogram[var_4f8e6].count) * 0.001953125;
        highp float var_23720 = max(var_f9f72, var_f6a30);
        highp float var_c37ba = max(min(var_f9f72 + var_99ffc, var_eb933), var_23720) - var_23720;
        var_ac7e9 = var_54186 + (var_c37ba * float(var_4f8e6));
        var_70cee = var_fd30c + var_c37ba;
        var_335c2 = var_f9f72 + var_99ffc;
    }
    highp float var_d6eff = (((var_54186 / max(var_fd30c, 1.0)) - 1.0) * (LogLuminanceRange.x * 0.00393700785934925079345703125)) + MinLogLuminance.x;
    highp float var_e6c33;
    if (Adaptation.x > 0.5)
    {
        highp float var_b206c = clamp(log2(max(textureLod(s_PreviousFrameAverageLuminance, vec2(0.5), 0.0).x, exp2(MinLogLuminance.x))), MinLogLuminance.x, MinLogLuminance.x + LogLuminanceRange.x);
        highp float var_b0364;
        if (var_d6eff > var_b206c)
        {
            var_b0364 = AdaptiveParameters.y;
        }
        else
        {
            var_b0364 = AdaptiveParameters.z;
        }
        var_e6c33 = var_b206c + ((var_d6eff - var_b206c) * (1.0 - exp(((-Adaptation.y) * AdaptiveParameters.x) * var_b0364)));
    }
    else
    {
        var_e6c33 = var_d6eff;
    }
    bgfx_FragData0 = vec4(exp2(var_e6c33));
}
