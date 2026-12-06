#version 310 es

/*
* Available Macros:
*
* Passes:
* - DEPTH_ONLY_ALPHA_TEST_PASS (not used)
* - FORWARD_PBR_TRANSPARENT_PASS (not used)
* - FORWARD_PBR_TRANSPARENT_SKY_PROBE_PASS (not used)
* - MOTION_ONLY_PASS (not used)
*
* Instancing:
* - INSTANCING__OFF (not used)
* - INSTANCING__ON (not used)
*
* Available Resources:
*
* Buffers:
* - uniform lowp sampler2D s_BrdfLUT;
* - uniform lowp sampler2DArray s_CausticsTexture;
* - layout(binding = 7, std430) buffer s_GpuEntryBufferBuffer { GpuVolumeEntry s_GpuEntryBuffer[]; };
* - uniform lowp sampler2D s_PreviousFrameAverageLuminance;
* - uniform highp sampler2DArray s_ScatteringBuffer;
* - uniform highp sampler2DArray s_ShadowCascades;
* - uniform lowp sampler3D s_SkyAmbientSamples;
* - uniform highp samplerCubeArray s_SpecularIBLRecords;
* - layout(binding = 8, std430) buffer s_VoxelBufferBuffer { VoxelNode s_VoxelBuffer[]; };
*
* Uniforms:
* - uniform vec4 AmbientLightParams;
* - uniform vec4 AtmosphericScattering;
* - uniform vec4 AtmosphericScatteringToggles;
* - uniform vec4 BlockBaseAmbientLightColorIntensity;
* - uniform vec4 BlockLightIndirectSpecularIntensity;
* - uniform vec4 CameraAmbientContribution;
* - uniform vec4 CameraLightIntensity;
* - uniform vec4 CascadesParameters[8];
* - uniform vec4 CascadesPerSet;
* - uniform mat4 CascadesShadowInvProj[8];
* - uniform mat4 CascadesShadowProj[8];
* - uniform vec4 CausticsParameters;
* - uniform vec4 CausticsTextureParameters;
* - uniform vec4 CloudColor;
* - uniform vec4 CloudLightingToggles;
* - uniform vec4 CloudLightingUniforms;
* - uniform mat4 CloudShadowProj;
* - uniform vec4 CloudShadowsVisible;
* - uniform vec4 CloudViewport;
* - uniform vec4 ColorGrading_OptimizeGammaCorrection;
* - uniform vec4 ConvolutionType;
* - uniform vec4 DiffuseSpecularEmissiveAmbientTermToggles;
* - uniform vec4 DirectionalLightSkyLightHeuristicToggles;
* - uniform vec4 DirectionalLightSourceDiffuseColorAndIlluminance;
* - uniform vec4 DirectionalLightSourceShadowDirection;
* - uniform vec4 DirectionalLightSourceWorldSpaceDirection;
* - uniform vec4 DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled;
* - uniform vec4 DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle;
* - uniform vec4 DistanceControl;
* - uniform vec4 EmissiveMultiplierAndDesaturationAndCloudPCFAndContribution;
* - uniform vec4 FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions;
* - uniform vec4 FogAndDistanceControl;
* - uniform vec4 FogColor;
* - uniform vec4 FogSkyBlend;
* - uniform vec4 GpuEntryBufferCapacity;
* - uniform vec4 IBLParameters;
* - uniform vec4 IBLSkyFadeParameters;
* - uniform vec4 LastSpecularIBLIdx;
* - uniform vec4 LightDiffuseColorAndIlluminance;
* - uniform vec4 LightWorldSpaceDirection;
* - uniform vec4 MoonColor;
* - uniform vec4 MoonDir;
* - uniform vec4 NdLFloor;
* - uniform mat4 PlayerShadowProj;
* - uniform vec4 PointLightNdLFloor;
* - uniform vec4 PreExposureEnabled;
* - uniform mat4 PrevWorld;
* - uniform vec4 QuantizationParameters;
* - uniform vec4 QuantizationPrecisionRoundingParameters;
* - uniform vec4 RenderChunkFogAlpha;
* - uniform vec4 ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength;
* - uniform vec4 SkyAmbientLightColorIntensity;
* - uniform vec4 SkyHorizonColor;
* - uniform vec4 SkyProbeUVFadeParameters;
* - uniform vec4 SkySamplesConfig;
* - uniform vec4 SkyZenithColor;
* - uniform vec4 SubPixelOffset;
* - uniform vec4 SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale;
* - uniform vec4 SunColor;
* - uniform vec4 SunDir;
* - uniform vec4 Time;
* - uniform vec4 UndergroundFogColor;
* - uniform vec4 ViewportScale;
* - uniform vec4 VolumeDimensions;
* - uniform vec4 VolumeNearFar;
* - uniform vec4 VolumeScatteringEnabledAndPointLightVolumetricsEnabled;
* - uniform vec4 WaterAlbedoExtinction;
* - uniform vec4 WaterExtinctionCoefficients;
* - uniform vec4 WorldOrigin;
*/

#extension GL_EXT_texture_cube_map_array : require
precision mediump float;
precision highp int;
vec3 var_efc27;
uniform highp mat4 u_invProj;
uniform highp mat4 u_invView;
uniform highp mat4 u_proj;
uniform highp mat4 u_view;
uniform highp sampler2D s_BrdfLUT;
uniform highp sampler2DArray s_ScatteringBuffer;
uniform highp sampler3D s_SkyAmbientSamples;
uniform highp samplerCubeArray s_SpecularIBLRecords;
uniform highp vec4 AtmosphericScattering;
uniform highp vec4 AtmosphericScatteringToggles;
uniform highp vec4 CloudLightingToggles;
uniform highp vec4 CloudLightingUniforms;
uniform highp vec4 ConvolutionType;
uniform highp vec4 DiffuseSpecularEmissiveAmbientTermToggles;
uniform highp vec4 DirectionalLightSourceDiffuseColorAndIlluminance;
uniform highp vec4 DirectionalLightSourceWorldSpaceDirection;
uniform highp vec4 DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled;
uniform highp vec4 DistanceControl;
uniform highp vec4 FogColor;
uniform highp vec4 FogSkyBlend;
uniform highp vec4 IBLParameters;
uniform highp vec4 LastSpecularIBLIdx;
uniform highp vec4 MoonColor;
uniform highp vec4 MoonDir;
uniform highp vec4 PreExposureEnabled;
uniform highp vec4 QuantizationParameters;
uniform highp vec4 SkyAmbientLightColorIntensity;
uniform highp vec4 SkyHorizonColor;
uniform highp vec4 SkyProbeUVFadeParameters;
uniform highp vec4 SkySamplesConfig;
uniform highp vec4 SkyZenithColor;
uniform highp vec4 SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale;
uniform highp vec4 SunColor;
uniform highp vec4 SunDir;
uniform highp vec4 VolumeDimensions;
uniform highp vec4 VolumeNearFar;
uniform highp vec4 VolumeScatteringEnabledAndPointLightVolumetricsEnabled;
uniform highp vec4 WorldOrigin;
flat in int v_adjacentClouds;
in highp vec4 v_color0;
in highp vec3 v_normal;
in highp vec2 v_tilePosition;
in highp vec3 v_worldPos;
layout(location = 0) out highp vec4 bgfx_FragData0;
void func_1e7c4(inout highp vec3 arg_ee209, inout highp vec4 arg_78b9f) {
    if (dot(arg_ee209, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) >= 0.0)
    {
        arg_78b9f = vec4(0.0);
        return;
    }
    arg_78b9f = vec4(0.0, 0.0, 0.0, 1.0);
}
void func_275f9(inout highp vec4 arg_78b9f) {
    if (true)
    {
        arg_78b9f = vec4(0.0);
        return;
    }
    arg_78b9f = vec4(0.0, 0.0, 0.0, 1.0);
}
void func_2be34(inout highp vec3 arg_9f7bb, inout bool arg_13a99) {
    if (SkySamplesConfig.x > 0.5)
    {
        arg_9f7bb.y = 1.0 - arg_9f7bb.y;
        arg_9f7bb.z -= SkySamplesConfig.z;
        arg_9f7bb.z = (exp(4.0 * arg_9f7bb.z) - 1.0) * 0.0186573602259159088134765625;
        highp vec2 loc_d121e = textureLod(s_SkyAmbientSamples, arg_9f7bb, 0.0).xy;
        if (loc_d121e.y < SkySamplesConfig.w)
        {
            arg_13a99 = false;
            return;
        }
    }
    arg_13a99 = true;
}
void main() {
    highp float var_5eabe = clamp(max((length(v_worldPos) / DistanceControl.x) - 0.89999997615814208984375, 0.0), 0.0, 1.0);
    highp vec3 var_0c7de = (v_color0.xyz * (SkyAmbientLightColorIntensity.xyz * SkyAmbientLightColorIntensity.w)) * DiffuseSpecularEmissiveAmbientTermToggles.w;
    highp vec4 var_c4f09 = u_view * vec4(v_worldPos, 1.0);
    highp vec4 var_e87e0 = u_proj * var_c4f09;
    highp vec4 var_b8928 = var_e87e0;
    highp vec3 var_454e5 = var_e87e0.xyz / vec3(var_b8928.w);
    highp vec3 var_2c5a4;
    if (CloudLightingToggles.z != 0.0)
    {
        highp vec4 var_3b008 = vec4(v_normal, 0.0);
        highp vec4 var_07312 = u_view * var_3b008;
        highp vec3 var_425d9 = normalize(v_worldPos);
        highp vec3 var_76cbe = var_425d9;
        highp vec3 var_f303b = normalize(v_worldPos);
        highp float var_f20fd;
        if (var_f303b.y > 0.0)
        {
            var_f20fd = min(16.0, (196.3300018310546875 - (v_worldPos.y - WorldOrigin.y)) / var_f303b.y);
        }
        else
        {
            highp float var_098a7;
            if (var_f303b.y < 0.0)
            {
                var_098a7 = min(16.0, (192.3300018310546875 - (v_worldPos.y - WorldOrigin.y)) / var_f303b.y);
            }
            else
            {
                var_098a7 = 16.0;
            }
            var_f20fd = var_098a7;
        }
        highp float var_baba4;
        bool var_00a51;
        if (var_f303b.z > 0.0)
        {
            var_00a51 = (v_adjacentClouds & 64) != int(0u);
            var_baba4 = (16.0 - v_tilePosition.y) / var_f303b.z;
        }
        else
        {
            highp float var_45472;
            bool var_10f17;
            if (var_f303b.z < 0.0)
            {
                var_10f17 = (v_adjacentClouds & 2) != int(0u);
                var_45472 = (-v_tilePosition.y) / var_f303b.z;
            }
            else
            {
                var_10f17 = false;
                var_45472 = 16.0;
            }
            var_00a51 = var_10f17;
            var_baba4 = var_45472;
        }
        highp float var_cdf43;
        bool var_08006;
        if (var_f303b.x > 0.0)
        {
            var_08006 = (v_adjacentClouds & 16) != int(0u);
            var_cdf43 = (16.0 - v_tilePosition.x) / var_f303b.x;
        }
        else
        {
            highp float var_dea9d;
            bool var_ede0c;
            if (var_f303b.x < 0.0)
            {
                var_ede0c = (v_adjacentClouds & 8) != int(0u);
                var_dea9d = (-v_tilePosition.x) / var_f303b.x;
            }
            else
            {
                var_ede0c = false;
                var_dea9d = 16.0;
            }
            var_08006 = var_ede0c;
            var_cdf43 = var_dea9d;
        }
        bool var_887fe;
        highp float var_05227;
        if (var_cdf43 > var_baba4)
        {
            bool var_6e598;
            highp float var_2ad09;
            if (!var_00a51)
            {
                var_2ad09 = min(var_f20fd, var_baba4);
                var_6e598 = false;
            }
            else
            {
                var_2ad09 = var_f20fd;
                var_6e598 = true;
            }
            var_05227 = var_2ad09;
            var_887fe = var_6e598;
        }
        else
        {
            bool var_51cf3;
            highp float var_a4b3a;
            if (var_cdf43 < var_baba4)
            {
                bool var_3171c;
                highp float var_175e5;
                if (!var_08006)
                {
                    var_175e5 = min(var_f20fd, var_cdf43);
                    var_3171c = false;
                }
                else
                {
                    var_175e5 = var_f20fd;
                    var_3171c = true;
                }
                var_a4b3a = var_175e5;
                var_51cf3 = var_3171c;
            }
            else
            {
                var_a4b3a = var_f20fd;
                var_51cf3 = true;
            }
            var_05227 = var_a4b3a;
            var_887fe = var_51cf3;
        }
        highp float var_a6829;
        if (var_887fe)
        {
            bool var_65a08 = var_f303b.x > 0.0;
            bool var_bc5cb;
            if (var_65a08)
            {
                var_bc5cb = var_f303b.z > 0.0;
            }
            else
            {
                var_bc5cb = var_65a08;
            }
            highp float var_bb445;
            if (var_bc5cb)
            {
                highp float var_83e75;
                if (!((v_adjacentClouds & 128) != int(0u)))
                {
                    var_83e75 = min(var_05227, max(var_cdf43, var_baba4));
                }
                else
                {
                    var_83e75 = var_05227;
                }
                var_bb445 = var_83e75;
            }
            else
            {
                bool var_a2fb0 = var_f303b.x > 0.0;
                bool var_70c51;
                if (var_a2fb0)
                {
                    var_70c51 = var_f303b.z < 0.0;
                }
                else
                {
                    var_70c51 = var_a2fb0;
                }
                highp float var_b521d;
                if (var_70c51)
                {
                    highp float var_a1d18;
                    if (!((v_adjacentClouds & 4) != int(0u)))
                    {
                        var_a1d18 = min(var_05227, max(var_cdf43, var_baba4));
                    }
                    else
                    {
                        var_a1d18 = var_05227;
                    }
                    var_b521d = var_a1d18;
                }
                else
                {
                    bool var_fee36 = var_f303b.x < 0.0;
                    bool var_bd78b;
                    if (var_fee36)
                    {
                        var_bd78b = var_f303b.z > 0.0;
                    }
                    else
                    {
                        var_bd78b = var_fee36;
                    }
                    highp float var_2d2e7;
                    if (var_bd78b)
                    {
                        highp float var_3022e;
                        if (!((v_adjacentClouds & 32) != int(0u)))
                        {
                            var_3022e = min(var_05227, max(var_cdf43, var_baba4));
                        }
                        else
                        {
                            var_3022e = var_05227;
                        }
                        var_2d2e7 = var_3022e;
                    }
                    else
                    {
                        bool var_4801e = var_f303b.x < 0.0;
                        bool var_e9e76;
                        if (var_4801e)
                        {
                            var_e9e76 = var_f303b.z < 0.0;
                        }
                        else
                        {
                            var_e9e76 = var_4801e;
                        }
                        highp float var_e94ae;
                        if (var_e9e76)
                        {
                            highp float var_23d85;
                            if (!((v_adjacentClouds & 1) != int(0u)))
                            {
                                var_23d85 = min(var_05227, max(var_cdf43, var_baba4));
                            }
                            else
                            {
                                var_23d85 = var_05227;
                            }
                            var_e94ae = var_23d85;
                        }
                        else
                        {
                            var_e94ae = var_05227;
                        }
                        var_2d2e7 = var_e94ae;
                    }
                    var_b521d = var_2d2e7;
                }
                var_bb445 = var_b521d;
            }
            var_a6829 = var_bb445;
        }
        else
        {
            var_a6829 = var_05227;
        }
        highp float var_f5ebe = clamp(var_a6829, 0.0, 16.0);
        highp vec3 var_1b8d5 = normalize((u_view * DirectionalLightSourceWorldSpaceDirection).xyz);
        highp vec4 var_69c24 = DirectionalLightSourceDiffuseColorAndIlluminance;
        highp vec3 var_c988a = (DirectionalLightSourceDiffuseColorAndIlluminance.xyz * var_69c24.w) * DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled.x;
        highp vec3 var_33a04;
        if (CloudLightingToggles.y != 0.0)
        {
            highp float var_ca26b = v_worldPos.y + ((var_76cbe.y * var_f5ebe) * 0.5);
            highp vec2 var_f07ec = v_tilePosition + ((var_425d9.xz * var_f5ebe) * 0.5);
            highp vec3 var_41fbc = normalize(DirectionalLightSourceWorldSpaceDirection.xyz);
            highp float var_955fa;
            if (var_41fbc.y > 0.0)
            {
                var_955fa = min(16.0, (196.3300018310546875 - (var_ca26b - WorldOrigin.y)) / var_41fbc.y);
            }
            else
            {
                highp float var_72997;
                if (var_41fbc.y < 0.0)
                {
                    var_72997 = min(16.0, (192.3300018310546875 - (var_ca26b - WorldOrigin.y)) / var_41fbc.y);
                }
                else
                {
                    var_72997 = 16.0;
                }
                var_955fa = var_72997;
            }
            highp float var_cedac;
            bool var_20358;
            if (var_41fbc.z > 0.0)
            {
                var_20358 = (v_adjacentClouds & 64) != int(0u);
                var_cedac = (16.0 - var_f07ec.y) / var_41fbc.z;
            }
            else
            {
                highp float var_07cbe;
                bool var_24c8a;
                if (var_41fbc.z < 0.0)
                {
                    var_24c8a = (v_adjacentClouds & 2) != int(0u);
                    var_07cbe = (-var_f07ec.y) / var_41fbc.z;
                }
                else
                {
                    var_24c8a = false;
                    var_07cbe = 16.0;
                }
                var_20358 = var_24c8a;
                var_cedac = var_07cbe;
            }
            highp float var_5a819;
            bool var_b720c;
            if (var_41fbc.x > 0.0)
            {
                var_b720c = (v_adjacentClouds & 16) != int(0u);
                var_5a819 = (16.0 - var_f07ec.x) / var_41fbc.x;
            }
            else
            {
                highp float var_34373;
                bool var_ec04d;
                if (var_41fbc.x < 0.0)
                {
                    var_ec04d = (v_adjacentClouds & 8) != int(0u);
                    var_34373 = (-var_f07ec.x) / var_41fbc.x;
                }
                else
                {
                    var_ec04d = false;
                    var_34373 = 16.0;
                }
                var_b720c = var_ec04d;
                var_5a819 = var_34373;
            }
            bool var_78fb0;
            highp float var_8d09c;
            if (var_5a819 > var_cedac)
            {
                bool var_e5c2f;
                highp float var_9564b;
                if (!var_20358)
                {
                    var_9564b = min(var_955fa, var_cedac);
                    var_e5c2f = false;
                }
                else
                {
                    var_9564b = var_955fa;
                    var_e5c2f = true;
                }
                var_8d09c = var_9564b;
                var_78fb0 = var_e5c2f;
            }
            else
            {
                bool var_2b703;
                highp float var_aa4b8;
                if (var_5a819 < var_cedac)
                {
                    bool var_0061a;
                    highp float var_ab896;
                    if (!var_b720c)
                    {
                        var_ab896 = min(var_955fa, var_5a819);
                        var_0061a = false;
                    }
                    else
                    {
                        var_ab896 = var_955fa;
                        var_0061a = true;
                    }
                    var_aa4b8 = var_ab896;
                    var_2b703 = var_0061a;
                }
                else
                {
                    var_aa4b8 = var_955fa;
                    var_2b703 = true;
                }
                var_8d09c = var_aa4b8;
                var_78fb0 = var_2b703;
            }
            highp float var_70b43;
            if (var_78fb0)
            {
                bool var_3a872 = var_41fbc.x > 0.0;
                bool var_003ec;
                if (var_3a872)
                {
                    var_003ec = var_41fbc.z > 0.0;
                }
                else
                {
                    var_003ec = var_3a872;
                }
                highp float var_91110;
                if (var_003ec)
                {
                    highp float var_b101b;
                    if (!((v_adjacentClouds & 128) != int(0u)))
                    {
                        var_b101b = min(var_8d09c, max(var_5a819, var_cedac));
                    }
                    else
                    {
                        var_b101b = var_8d09c;
                    }
                    var_91110 = var_b101b;
                }
                else
                {
                    bool var_90ee1 = var_41fbc.x > 0.0;
                    bool var_eecb5;
                    if (var_90ee1)
                    {
                        var_eecb5 = var_41fbc.z < 0.0;
                    }
                    else
                    {
                        var_eecb5 = var_90ee1;
                    }
                    highp float var_efc5d;
                    if (var_eecb5)
                    {
                        highp float var_22b49;
                        if (!((v_adjacentClouds & 4) != int(0u)))
                        {
                            var_22b49 = min(var_8d09c, max(var_5a819, var_cedac));
                        }
                        else
                        {
                            var_22b49 = var_8d09c;
                        }
                        var_efc5d = var_22b49;
                    }
                    else
                    {
                        bool var_8f61e = var_41fbc.x < 0.0;
                        bool var_501b8;
                        if (var_8f61e)
                        {
                            var_501b8 = var_41fbc.z > 0.0;
                        }
                        else
                        {
                            var_501b8 = var_8f61e;
                        }
                        highp float var_4a43d;
                        if (var_501b8)
                        {
                            highp float var_27789;
                            if (!((v_adjacentClouds & 32) != int(0u)))
                            {
                                var_27789 = min(var_8d09c, max(var_5a819, var_cedac));
                            }
                            else
                            {
                                var_27789 = var_8d09c;
                            }
                            var_4a43d = var_27789;
                        }
                        else
                        {
                            bool var_e0787 = var_41fbc.x < 0.0;
                            bool var_e9ab2;
                            if (var_e0787)
                            {
                                var_e9ab2 = var_41fbc.z < 0.0;
                            }
                            else
                            {
                                var_e9ab2 = var_e0787;
                            }
                            highp float var_97871;
                            if (var_e9ab2)
                            {
                                highp float var_6db03;
                                if (!((v_adjacentClouds & 1) != int(0u)))
                                {
                                    var_6db03 = min(var_8d09c, max(var_5a819, var_cedac));
                                }
                                else
                                {
                                    var_6db03 = var_8d09c;
                                }
                                var_97871 = var_6db03;
                            }
                            else
                            {
                                var_97871 = var_8d09c;
                            }
                            var_4a43d = var_97871;
                        }
                        var_efc5d = var_4a43d;
                    }
                    var_91110 = var_efc5d;
                }
                var_70b43 = var_91110;
            }
            else
            {
                var_70b43 = var_8d09c;
            }
            highp float var_6d8a6 = (1.0 + (CloudLightingUniforms.y * CloudLightingUniforms.y)) + ((2.0 * CloudLightingUniforms.y) * dot(var_1b8d5, -normalize(var_c4f09.xyz)));
            var_33a04 = var_0c7de + (((var_c988a * ((0.079577468335628509521484375 * (1.0 - (CloudLightingUniforms.y * CloudLightingUniforms.y))) / (var_6d8a6 * sqrt(var_6d8a6)))) * exp((-clamp(var_70b43, 0.0, 16.0)) * CloudLightingUniforms.w)) * (1.0 - smoothstep(0.0, CloudLightingUniforms.x, var_f5ebe * 0.5)));
        }
        else
        {
            var_33a04 = var_0c7de;
        }
        highp vec3 var_da355;
        if (CloudLightingToggles.x != 0.0)
        {
            highp vec3 var_5b0e8 = var_07312.xyz;
            highp float var_627ce = 1.0 + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y;
            highp float var_2c7aa = 1.0 + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y;
            highp vec3 var_08896 = v_color0.xyz * 1.0;
            var_da355 = var_33a04 + (((((var_08896 * vec3(0.3183098733425140380859375)) * max((dot(var_5b0e8, var_1b8d5) + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y) / (var_627ce * var_627ce), 0.0)) + (((var_08896 * vec3(0.3183098733425140380859375)) * max((dot(-var_5b0e8, var_1b8d5) + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y) / (var_2c7aa * var_2c7aa), 0.0)) * (1.0 - smoothstep(0.0, CloudLightingUniforms.x, var_f5ebe)))) * var_c988a) * DiffuseSpecularEmissiveAmbientTermToggles.x);
        }
        else
        {
            var_da355 = var_33a04;
        }
        highp vec3 var_75b34 = var_c4f09.xyz;
        highp vec3 var_05132 = var_07312.xyz;
        highp vec3 var_ccb42;
        if (IBLParameters.x != 0.0)
        {
            highp vec3 var_4d856;
            if (QuantizationParameters.w > 0.0)
            {
                var_4d856 = (u_view * vec4(v_worldPos, 1.0)).xyz;
            }
            else
            {
                var_4d856 = var_75b34;
            }
            highp vec3 var_45e1c = reflect(normalize(v_worldPos - (u_invView * vec4(0.0, 0.0, 0.0, 1.0)).xyz), var_3b008.xyz);
            highp float var_b8116;
            if (int(ConvolutionType.x) == 1)
            {
                var_b8116 = IBLParameters.y - 1.0;
            }
            else
            {
                var_b8116 = IBLParameters.y - 1.0;
            }
            int var_13ff2 = int(LastSpecularIBLIdx.x);
            highp vec3 var_5eff1 = textureLod(s_SpecularIBLRecords, vec4(var_45e1c, float(var_13ff2)), var_b8116).xyz;
            highp vec3 var_32246;
            if (IBLParameters.w < 1.0)
            {
                var_32246 = mix(textureLod(s_SpecularIBLRecords, vec4(var_45e1c, float((var_13ff2 + 2) % 3)), var_b8116).xyz, var_5eff1, vec3(IBLParameters.w));
            }
            else
            {
                var_32246 = var_5eff1;
            }
            highp vec3 var_40fa6;
            if (PreExposureEnabled.x > 0.0)
            {
                var_40fa6 = var_32246 * vec3(301.72412109375);
            }
            else
            {
                var_40fa6 = var_32246;
            }
            highp vec3 var_d4ec7 = (var_40fa6 * 1.0) * IBLParameters.z;
            highp vec3 var_221c1;
            if (DiffuseSpecularEmissiveAmbientTermToggles.w != 0.0)
            {
                highp vec4 var_00310;
                func_1e7c4(var_d4ec7, var_00310);
                highp vec4 var_a4557 = var_00310;
                highp vec3 var_63a76;
                if (var_a4557.w == 1.0)
                {
                    var_63a76 = var_00310.xyz;
                }
                else
                {
                    var_63a76 = var_d4ec7;
                }
                var_221c1 = var_63a76;
            }
            else
            {
                var_221c1 = var_d4ec7;
            }
            highp vec2 var_2b431 = vec2(clamp(dot(var_05132, -normalize(var_4d856)), 0.0, 1.0), 1.0);
            var_2b431.y = 1.0 - var_2b431.y;
            highp vec2 var_02c1b = texture(s_BrdfLUT, var_2b431).xy;
            var_ccb42 = var_221c1 * ((vec3(0.039999999105930328369140625) * var_02c1b.x) + vec3(var_02c1b.y));
        }
        else
        {
            highp vec3 var_7f130;
            if (DiffuseSpecularEmissiveAmbientTermToggles.w != 0.0)
            {
                highp vec3 var_31b32;
                if (QuantizationParameters.w > 0.0)
                {
                    var_31b32 = (u_view * vec4(v_worldPos, 1.0)).xyz;
                }
                else
                {
                    var_31b32 = var_75b34;
                }
                highp vec4 var_d6ca6;
                func_275f9(var_d6ca6);
                highp vec2 var_9a8e6 = vec2(clamp(dot(var_05132, -normalize(var_31b32)), 0.0, 1.0), 1.0);
                var_9a8e6.y = 1.0 - var_9a8e6.y;
                highp vec2 var_89816 = texture(s_BrdfLUT, var_9a8e6).xy;
                var_7f130 = var_d6ca6.xyz * ((vec3(0.039999999105930328369140625) * var_89816.x) + vec3(var_89816.y));
            }
            else
            {
                var_7f130 = vec3(0.0);
            }
            var_ccb42 = var_7f130;
        }
        var_2c5a4 = var_da355 + (var_ccb42 * CloudLightingUniforms.z);
    }
    else
    {
        var_2c5a4 = var_0c7de;
    }
    highp vec3 var_3613e;
    if (AtmosphericScatteringToggles.x != 0.0)
    {
        highp vec3 var_a4d0b;
        if (var_5eabe > 0.0)
        {
            highp vec3 var_01183 = normalize(v_worldPos - (u_invView * vec4(0.0, 0.0, 0.0, 1.0)).xyz);
            highp vec4 var_e5cf9 = SunColor;
            highp vec4 var_0a854 = MoonColor;
            highp vec3 var_2b1f5 = var_01183;
            highp float var_f6039 = 1.0 - smoothstep(FogSkyBlend.x - FogSkyBlend.w, FogSkyBlend.z - FogSkyBlend.w, var_2b1f5.y);
            highp float var_fe1c1 = dot(var_01183, SunDir.xyz);
            highp float var_53465 = dot(var_01183, MoonDir.xyz);
            highp vec3 var_5c4f8 = var_01183;
            highp float var_4c567 = 1.0 - smoothstep(FogSkyBlend.x - FogSkyBlend.w, FogSkyBlend.y, var_5c4f8.y);
            highp float var_8374b = clamp(pow(max(var_fe1c1, 0.0), AtmosphericScattering.w), 0.0, 1.0);
            highp float var_35539 = clamp(pow(max(var_53465, 0.0), AtmosphericScattering.w), 0.0, 1.0);
            highp float var_2d3b9 = 1.809999942779541015625 - (var_8374b * 1.7999999523162841796875);
            highp float var_e5013 = 1.809999942779541015625 - (var_35539 * 1.7999999523162841796875);
            highp vec3 var_fb0d8 = mix(var_2c5a4, (((mix(SkyZenithColor.xyz, SkyHorizonColor.xyz, vec3((var_4c567 * var_4c567) * var_4c567)) * AtmosphericScattering.x) * 0.079577468335628509521484375) * ((var_e5cf9.w * (0.75 * ((var_fe1c1 * var_fe1c1) + 1.0))) + (var_0a854.w * (0.75 * ((var_53465 * var_53465) + 1.0))))) + (((SkyHorizonColor.xyz * ((var_f6039 * var_f6039) * var_f6039)) * 0.079577468335628509521484375) * (((((SunColor.xyz * var_e5cf9.w) * AtmosphericScattering.y) * var_8374b) * (0.0361000001430511474609375 / (var_2d3b9 * sqrt(var_2d3b9)))) + ((((MoonColor.xyz * var_0a854.w) * AtmosphericScattering.z) * var_35539) * (0.0361000001430511474609375 / (var_e5013 * sqrt(var_e5013)))))), vec3(var_5eabe));
            var_a4d0b = var_fb0d8;
        }
        else
        {
            var_a4d0b = var_2c5a4;
        }
        var_3613e = var_a4d0b;
    }
    else
    {
        var_3613e = mix(var_2c5a4, FogColor.xyz, vec3(var_5eabe));
    }
    highp vec3 var_2c946;
    highp vec3 var_c28fe;
    if (VolumeScatteringEnabledAndPointLightVolumetricsEnabled.x != 0.0)
    {
        highp vec2 var_65315 = VolumeNearFar.xy;
        highp vec2 var_7d045 = (var_454e5.xy + vec2(1.0)) * 0.5;
        highp vec4 var_92c8f = u_invProj * vec4(var_454e5, 1.0);
        highp float var_b4ccc = var_7d045.x;
        highp vec3 var_2d7e6 = vec3(var_b4ccc, var_7d045.y, log((53.598148345947265625 * ((((-var_92c8f.z) / var_92c8f.w) - var_65315.x) / (var_65315.y - var_65315.x))) + 1.0) * 0.25);
        ivec3 var_dbde4 = ivec3(VolumeDimensions.xyz);
        highp vec3 var_203f7 = var_2d7e6;
        highp float var_eb2d5 = (var_203f7.z * float(var_dbde4.z)) - 0.5;
        int var_b2370 = clamp(int(var_eb2d5), 0, var_dbde4.z - 2);
        highp vec4 var_5363d = mix(textureLod(s_ScatteringBuffer, vec3(var_b4ccc, var_7d045.y, float(var_b2370)), 0.0), textureLod(s_ScatteringBuffer, vec3(var_b4ccc, var_7d045.y, float(var_b2370 + 1)), 0.0), vec4(clamp(var_eb2d5 - float(var_b2370), 0.0, 1.0)));
        highp vec4 var_67b96 = var_5363d;
        var_c28fe = var_2d7e6;
        var_2c946 = var_5363d.xyz + (var_3613e * var_67b96.w);
    }
    else
    {
        var_c28fe = var_efc27;
        var_2c946 = var_3613e;
    }
    highp vec3 var_a871a = var_c28fe;
    bool var_0db97;
    func_2be34(var_a871a, var_0db97);
    highp float var_132c9;
    highp vec3 var_5e945;
    if (!var_0db97)
    {
        var_5e945 = vec3(0.0);
        var_132c9 = 0.0;
    }
    else
    {
        var_5e945 = var_2c946;
        var_132c9 = v_color0.w;
    }
    highp vec4 var_a7a58 = u_proj * (u_view * vec4(v_worldPos, 1.0));
    highp vec4 var_f3cab = var_a7a58;
    highp vec2 var_96bdb = ((var_a7a58.xyz / vec3(var_f3cab.w)).xy + vec2(1.0)) * vec2(0.5);
    highp vec3 var_2b08a;
    if (PreExposureEnabled.x > 0.0)
    {
        var_2b08a = var_5e945 * 0.0033142860047519207000732421875;
    }
    else
    {
        var_2b08a = var_5e945;
    }
    bgfx_FragData0 = vec4(var_2b08a, ((clamp(var_96bdb.y, SkyProbeUVFadeParameters.y, SkyProbeUVFadeParameters.x) - SkyProbeUVFadeParameters.y) / ((SkyProbeUVFadeParameters.x - SkyProbeUVFadeParameters.y) + 9.9999997473787516355514526367188e-06)) * var_132c9);
}
