#version 310 es

/*
* Available Macros:
*
* Passes:
* - DEPTH_ONLY_ALPHA_TEST_PASS (not used)
* - DEPTH_ONLY_OPAQUE_PASS (not used)
* - FORWARD_PBR_ALPHA_TEST_PASS (not used)
* - FORWARD_PBR_OPAQUE_PASS (not used)
* - FORWARD_PBR_TRANSPARENT_PASS (not used)
*
* Fancy:
* - FANCY__OFF (not used)
* - FANCY__ON (not used)
*
* Instancing:
* - INSTANCING__OFF (not used)
* - INSTANCING__ON (not used)
*
* MultiColorTint:
* - MULTI_COLOR_TINT__OFF
* - MULTI_COLOR_TINT__ON
*
* PointLightShading:
* - POINT_LIGHT_SHADING__OFF
* - POINT_LIGHT_SHADING__ON
*
* Available Resources:
*
* Buffers:
* - uniform lowp sampler2D s_BrdfLUT;
* - uniform lowp sampler2DArray s_CausticsTexture;
* - layout(binding = 8, std430) buffer s_GpuEntryBufferBuffer { GpuVolumeEntry s_GpuEntryBuffer[]; };
* - uniform lowp sampler2D s_MatTexture;
* - layout(binding = 9, std430) buffer s_PBRDataBuffer { PBRTextureData s_PBRData[]; };
* - uniform lowp sampler2D s_PointLightShadowTextureAtlas;
* - uniform lowp sampler2D s_PreviousFrameAverageLuminance;
* - uniform highp sampler2DArray s_ScatteringBuffer;
* - uniform highp sampler2DArray s_ShadowCascades;
* - uniform highp samplerCubeArray s_SpecularIBLRecords;
* - layout(binding = 10, std430) buffer s_VoxelBufferBuffer { VoxelNode s_VoxelBuffer[]; };
* - layout(binding = 11, std430) buffer s_zLightLookupArrayBuffer { LightData s_zLightLookupArray[]; };
* - layout(binding = 12, std430) buffer s_zLightsBuffer { Light s_zLights[]; };
*
* Uniforms:
* - uniform vec4 AlphaMaskedTint;
* - uniform vec4 AmbientLightParams;
* - uniform vec4 AtmosphericScattering;
* - uniform vec4 AtmosphericScatteringToggles;
* - uniform vec4 BlockBaseAmbientLightColorIntensity;
* - uniform vec4 BlockLightColor;
* - uniform vec4 BlockLightIndirectSpecularIntensity;
* - uniform vec4 CameraAmbientContribution;
* - uniform vec4 CameraLightIntensity;
* - uniform vec4 CascadesParameters[8];
* - uniform vec4 CascadesPerSet;
* - uniform mat4 CascadesShadowInvProj[8];
* - uniform mat4 CascadesShadowProj[8];
* - uniform vec4 CausticsParameters;
* - uniform vec4 CausticsTextureParameters;
* - uniform vec4 ChangeColor;
* - uniform mat4 CloudShadowProj;
* - uniform vec4 CloudShadowsVisible;
* - uniform vec4 ClusterDepthBounds;
* - uniform vec4 ClusterDimensions;
* - uniform vec4 ClusterNearFarWidthHeight;
* - uniform vec4 ClusterSize;
* - uniform vec4 ColorBased;
* - uniform vec4 ColorGrading_OptimizeGammaCorrection;
* - uniform vec4 ConvolutionType;
* - uniform vec4 DiffuseSpecularEmissiveAmbientTermToggles;
* - uniform vec4 DirectionalLightSkyLightHeuristicToggles;
* - uniform vec4 DirectionalLightSourceDiffuseColorAndIlluminance;
* - uniform vec4 DirectionalLightSourceShadowDirection;
* - uniform vec4 DirectionalLightSourceWorldSpaceDirection;
* - uniform vec4 DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled;
* - uniform vec4 DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle;
* - uniform vec4 DitherParams;
* - uniform vec4 DitherParams2[3];
* - uniform vec4 DitheringEnabledToggle;
* - uniform vec4 EmissiveMultiplierAndDesaturationAndCloudPCFAndContribution;
* - uniform vec4 FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions;
* - uniform vec4 FogAndDistanceControl;
* - uniform vec4 FogColor;
* - uniform vec4 FogControl;
* - uniform vec4 FogSkyBlend;
* - uniform vec4 GpuEntryBufferCapacity;
* - uniform vec4 IBLParameters;
* - uniform vec4 IBLSkyFadeParameters;
* - uniform vec4 LastSpecularIBLIdx;
* - uniform vec4 LightDiffuseColorAndIlluminance;
* - uniform vec4 LightWorldSpaceDirection;
* - uniform vec4 ManhattanDistAttenuationEnabled;
* - uniform vec4 MatColor;
* - uniform vec4 MoonColor;
* - uniform vec4 MoonDir;
* - uniform vec4 MultiplicativeTintColor;
* - uniform vec4 NdLFloor;
* - uniform vec4 OverlayColor;
* - uniform mat4 PlayerShadowProj;
* - uniform vec4 PointLightAttenuationWindow;
* - uniform vec4 PointLightAttenuationWindowEnabled;
* - uniform mat4 PointLightInvProj;
* - uniform vec4 PointLightNdLFloor;
* - uniform vec4 PointLightPreCalcValuesAndAmbientScalar;
* - uniform mat4 PointLightProj;
* - uniform vec4 PointLightShadowAtlasResolution;
* - uniform vec4 PointLightShadowParams1;
* - uniform vec4 PreExposureEnabled;
* - uniform mat4 PrevWorld;
* - uniform vec4 QuantizationParameters;
* - uniform vec4 QuantizationPrecisionRoundingParameters;
* - uniform vec4 RenderChunkFogAlpha;
* - uniform vec4 ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength;
* - uniform vec4 SkyAmbientLightColorIntensity;
* - uniform vec4 SkyHorizonColor;
* - uniform vec4 SkyZenithColor;
* - uniform vec4 SubPixelOffset;
* - uniform vec4 SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale;
* - uniform vec4 SunColor;
* - uniform vec4 SunDir;
* - uniform vec4 TileLightColor;
* - uniform vec4 TileLightIntensity;
* - uniform vec4 Time;
* - uniform vec4 UndergroundFogColor;
* - uniform vec4 ViewportScale;
* - uniform vec4 VolumeDimensions;
* - uniform vec4 VolumeNearFar;
* - uniform vec4 VolumeScatteringEnabledAndPointLightVolumetricsEnabled;
* - uniform vec4 WaterAlbedoExtinction;
* - uniform vec4 WaterExtinctionCoefficients;
* - uniform vec4 WaterSurfaceEnabledAndExtinctionDistShift;
* - uniform vec4 WaterSurfaceOctaveParameters;
* - uniform vec4 WaterSurfaceParameters;
* - uniform vec4 WaterSurfaceWaveParameters;
* - uniform vec4 WorldOrigin;
*/

#extension GL_EXT_texture_cube_map_array : require
precision mediump float;
precision highp int;
struct PBRTextureData {
    highp float colourToMaterialUvScale0;
    highp float colourToMaterialUvScale1;
    highp float colourToMaterialUvBias0;
    highp float colourToMaterialUvBias1;
    highp float colourToNormalUvScale0;
    highp float colourToNormalUvScale1;
    highp float colourToNormalUvBias0;
    highp float colourToNormalUvBias1;
    int flags;
    highp float uniformRoughness;
    highp float uniformEmissive;
    highp float uniformMetalness;
    highp float uniformSubsurface;
    highp float maxMipColour;
    highp float maxMipMer;
    highp float maxMipNormal;
};

const int var_f62be[64] = int[](-1, 2, 3, -1, 0, 6, 7, -1, 1, 10, 11, -1, -1, -1, -1, -1, 4, 14, 16, -1, 8, 18, 20, -1, 12, 22, 24, -1, -1, -1, -1, -1, 5, 15, 17, -1, 9, 19, 21, -1, 13, 23, 25, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1);
struct VoxelNode {
    uint data;
};

struct GpuVolumeEntry {
    int packed_xy;
    int packed_zw;
    int hash;
    int user_data;
};

#ifdef POINT_LIGHT_SHADING__ON
struct Light {
    highp vec4 position;
    highp vec4 color;
    highp vec4 shadowFaceUV0;
    highp vec4 shadowFaceUV1;
    highp vec4 shadowFaceUV2;
    highp vec4 shadowFaceUV3;
    highp vec4 shadowFaceUV4;
    highp vec4 shadowFaceUV5;
};

struct LightData {
    highp float lookup;
};

int var_e7b23;
#endif
float var_33fae;
layout(binding = 9, std430) buffer s_PBRData { PBRTextureData PBRData[]; } var_e93c0;
layout(binding = 10, std430) buffer s_VoxelBuffer { VoxelNode VoxelBuffer[]; } var_47c50;
layout(binding = 8, std430) buffer s_GpuEntryBuffer { GpuVolumeEntry GpuEntryBuffer[]; } var_dc4fd;
#ifdef POINT_LIGHT_SHADING__ON
layout(binding = 12, std430) buffer s_zLights { Light zLights[]; } var_4e0c5;
layout(binding = 11, std430) buffer s_zLightLookupArray { LightData zLightLookupArray[]; } var_0ff9a;
#endif
uniform highp mat4 CascadesShadowInvProj[8];
uniform highp mat4 CascadesShadowProj[8];
uniform highp mat4 CloudShadowProj;
uniform highp mat4 PlayerShadowProj;
#ifdef POINT_LIGHT_SHADING__ON
uniform highp mat4 PointLightInvProj;
uniform highp mat4 PointLightProj;
#endif
uniform highp mat4 u_invProj;
uniform highp mat4 u_invView;
uniform highp mat4 u_model[4];
uniform highp mat4 u_prevViewProj;
uniform highp mat4 u_proj;
uniform highp mat4 u_view;
uniform highp mat4 u_viewProj;
uniform highp sampler2D s_BrdfLUT;
uniform highp sampler2D s_MatTexture;
#ifdef POINT_LIGHT_SHADING__ON
uniform highp sampler2D s_PointLightShadowTextureAtlas;
#endif
uniform highp sampler2D s_PreviousFrameAverageLuminance;
uniform highp sampler2DArray s_CausticsTexture;
uniform highp sampler2DArray s_ScatteringBuffer;
uniform highp sampler2DArray s_ShadowCascades;
uniform highp samplerCubeArray s_SpecularIBLRecords;
uniform highp vec4 AlphaMaskedTint;
uniform highp vec4 AmbientLightParams;
uniform highp vec4 AtmosphericScattering;
uniform highp vec4 AtmosphericScatteringToggles;
uniform highp vec4 BlockBaseAmbientLightColorIntensity;
uniform highp vec4 BlockLightColor;
uniform highp vec4 BlockLightIndirectSpecularIntensity;
uniform highp vec4 CameraAmbientContribution;
uniform highp vec4 CameraLightIntensity;
uniform highp vec4 CascadesParameters[8];
uniform highp vec4 CascadesPerSet;
uniform highp vec4 CausticsParameters;
uniform highp vec4 CausticsTextureParameters;
uniform highp vec4 ChangeColor;
uniform highp vec4 CloudShadowsVisible;
#ifdef POINT_LIGHT_SHADING__ON
uniform highp vec4 ClusterDepthBounds;
uniform highp vec4 ClusterDimensions;
#endif
uniform highp vec4 ColorBased;
uniform highp vec4 ColorGrading_OptimizeGammaCorrection;
uniform highp vec4 ConvolutionType;
uniform highp vec4 DiffuseSpecularEmissiveAmbientTermToggles;
uniform highp vec4 DirectionalLightSkyLightHeuristicToggles;
uniform highp vec4 DirectionalLightSourceDiffuseColorAndIlluminance;
uniform highp vec4 DirectionalLightSourceShadowDirection;
uniform highp vec4 DirectionalLightSourceWorldSpaceDirection;
uniform highp vec4 DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled;
uniform highp vec4 DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle;
uniform highp vec4 DitherParams2[3];
uniform highp vec4 DitherParams;
uniform highp vec4 DitheringEnabledToggle;
uniform highp vec4 EmissiveMultiplierAndDesaturationAndCloudPCFAndContribution;
uniform highp vec4 FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions;
uniform highp vec4 FogAndDistanceControl;
uniform highp vec4 FogColor;
uniform highp vec4 FogSkyBlend;
uniform highp vec4 GpuEntryBufferCapacity;
uniform highp vec4 IBLParameters;
uniform highp vec4 IBLSkyFadeParameters;
uniform highp vec4 LastSpecularIBLIdx;
#ifdef POINT_LIGHT_SHADING__ON
uniform highp vec4 ManhattanDistAttenuationEnabled;
#endif
uniform highp vec4 MatColor;
uniform highp vec4 MoonColor;
uniform highp vec4 MoonDir;
#ifdef MULTI_COLOR_TINT__ON
uniform highp vec4 MultiplicativeTintColor;
#endif
uniform highp vec4 NdLFloor;
uniform highp vec4 OverlayColor;
#ifdef POINT_LIGHT_SHADING__ON
uniform highp vec4 PointLightAttenuationWindow;
uniform highp vec4 PointLightAttenuationWindowEnabled;
uniform highp vec4 PointLightNdLFloor;
uniform highp vec4 PointLightPreCalcValuesAndAmbientScalar;
uniform highp vec4 PointLightShadowAtlasResolution;
uniform highp vec4 PointLightShadowParams1;
#endif
uniform highp vec4 PreExposureEnabled;
uniform highp vec4 QuantizationParameters;
uniform highp vec4 QuantizationPrecisionRoundingParameters;
uniform highp vec4 RenderChunkFogAlpha;
uniform highp vec4 ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength;
uniform highp vec4 SkyAmbientLightColorIntensity;
uniform highp vec4 SkyHorizonColor;
uniform highp vec4 SkyZenithColor;
uniform highp vec4 SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale;
uniform highp vec4 SunColor;
uniform highp vec4 SunDir;
uniform highp vec4 TileLightIntensity;
uniform highp vec4 UndergroundFogColor;
uniform highp vec4 VolumeDimensions;
uniform highp vec4 VolumeNearFar;
uniform highp vec4 VolumeScatteringEnabledAndPointLightVolumetricsEnabled;
uniform highp vec4 WorldOrigin;
in highp vec3 v_bitangent;
in highp vec4 v_clipPosition;
in highp vec4 v_color0;
in highp vec3 v_normal;
flat in int v_pbrTextureId;
in highp vec3 v_prevWorldPos;
in highp vec3 v_tangent;
in highp vec2 v_texcoord0;
in highp vec3 v_worldPos;
layout(location = 0) out highp vec4 bgfx_FragData0;
layout(location = 1) out highp vec4 bgfx_FragData1;
void func_66b9c(inout highp vec3 arg_5a7d1, inout highp vec4 arg_37ddf) {
    if (ColorGrading_OptimizeGammaCorrection.x != 0.0)
    {
        arg_5a7d1 = pow(max(arg_37ddf.xyz, vec3(0.0)), vec3(2.2000000476837158203125));
        return;
    }
    else
    {
        highp vec3 loc_be4c0 = arg_37ddf.xyz;
        highp vec3 loc_d634f = arg_37ddf.xyz * vec3(0.077399380505084991455078125);
        highp vec3 loc_1f157 = pow((arg_37ddf.xyz + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        highp float loc_e81ff;
        if (loc_be4c0.x <= 0.040449999272823333740234375)
        {
            loc_e81ff = loc_d634f.x;
        }
        else
        {
            loc_e81ff = loc_1f157.x;
        }
        loc_be4c0.x = loc_e81ff;
        highp float loc_007b0;
        if (loc_be4c0.y <= 0.040449999272823333740234375)
        {
            loc_007b0 = loc_d634f.y;
        }
        else
        {
            loc_007b0 = loc_1f157.y;
        }
        loc_be4c0.y = loc_007b0;
        highp float loc_fa4a6;
        if (loc_be4c0.z <= 0.040449999272823333740234375)
        {
            loc_fa4a6 = loc_d634f.z;
        }
        else
        {
            loc_fa4a6 = loc_1f157.z;
        }
        loc_be4c0.z = loc_fa4a6;
        arg_5a7d1 = loc_be4c0;
        return;
    }
}
void func_cfdfc(inout highp float arg_6a625, inout highp float arg_9eee0, inout highp float arg_a50e1, inout highp float arg_d2a5b, inout highp vec3 arg_2dec6) {
    if (v_pbrTextureId == 65535)
    {
        arg_6a625 = 0.0;
        arg_9eee0 = 1.0;
        arg_a50e1 = 0.0;
        arg_d2a5b = 0.0;
        arg_2dec6 = v_normal;
        return;
    }
    highp vec2 loc_e8046 = vec2(var_e93c0.PBRData[v_pbrTextureId].colourToNormalUvScale0, var_e93c0.PBRData[v_pbrTextureId].colourToNormalUvScale1);
    highp vec2 loc_3128d = vec2(var_e93c0.PBRData[v_pbrTextureId].colourToNormalUvBias0, var_e93c0.PBRData[v_pbrTextureId].colourToNormalUvBias1);
    highp vec3 loc_b4ff6;
    if ((var_e93c0.PBRData[v_pbrTextureId].flags & 4) == 4)
    {
        loc_b4ff6 = (texture(s_MatTexture, (v_texcoord0 * loc_e8046) + loc_3128d).xyz * 2.0) - vec3(1.0);
    }
    else
    {
        highp vec3 loc_a4d0b;
        if ((var_e93c0.PBRData[v_pbrTextureId].flags & 8) == 8)
        {
            highp vec2 loc_218fe = (v_texcoord0 * loc_e8046) + loc_3128d;
            highp vec3 loc_646d4 = vec3(0.0, 0.0, 1.0);
            highp float loc_b88fd = clamp((min(var_e93c0.PBRData[v_pbrTextureId].maxMipNormal - var_e93c0.PBRData[v_pbrTextureId].maxMipColour, var_e93c0.PBRData[v_pbrTextureId].maxMipNormal) * (-1.0)) + 2.0, 0.0, 1.0);
            if (loc_b88fd > 0.0)
            {
                highp vec2 loc_f388f = loc_218fe;
                highp vec2 loc_a836e = loc_f388f * vec2(textureSize(s_MatTexture, 0));
                highp vec2 loc_f7221 = fract(loc_a836e);
                if (abs(loc_f7221.x - 0.5) < 0.0625)
                {
                    loc_218fe.x += ((loc_f7221.x > 0.5) ? 3.814697265625e-06 : (-3.814697265625e-06));
                }
                if (abs(loc_f7221.y - 0.5) < 0.0625)
                {
                    loc_218fe.y += ((loc_f7221.y > 0.5) ? 3.814697265625e-06 : (-3.814697265625e-06));
                }
                highp vec4 loc_224f0 = textureGather(s_MatTexture, loc_218fe);
                highp vec2 loc_3f7bc = fract(loc_a836e + vec2(0.5));
                highp vec2 loc_ed03c;
                if (loc_3f7bc.y > 0.5)
                {
                    loc_ed03c = loc_224f0.xy;
                }
                else
                {
                    loc_ed03c = loc_224f0.wz;
                }
                highp vec2 loc_ef5f3 = loc_ed03c;
                highp float loc_9d93f = loc_3f7bc.x + ((loc_ef5f3.x > loc_ef5f3.y) ? 0.0 : (-0.0));
                ivec2 loc_91736 = ivec2(clamp(vec2(loc_9d93f - 0.083333335816860198974609375, loc_9d93f + 0.083333335816860198974609375) * 2.0, vec2(0.0), vec2(1.0)));
                loc_646d4.x = loc_ef5f3[loc_91736.x] - loc_ef5f3[loc_91736.y];
                highp vec2 loc_a6d82;
                if (loc_3f7bc.x > 0.5)
                {
                    loc_a6d82 = loc_224f0.zy;
                }
                else
                {
                    loc_a6d82 = loc_224f0.wx;
                }
                loc_ef5f3 = loc_a6d82;
                highp float loc_7b54d = loc_3f7bc.y + ((loc_ef5f3.x > loc_ef5f3.y) ? 0.0 : (-0.0));
                loc_91736 = ivec2(clamp(vec2(loc_7b54d - 0.083333335816860198974609375, loc_7b54d + 0.083333335816860198974609375) * 2.0, vec2(0.0), vec2(1.0)));
                loc_646d4.y = loc_ef5f3[loc_91736.x] - loc_ef5f3[loc_91736.y];
                loc_646d4.z = 0.25;
                highp vec3 loc_3f9e3 = loc_646d4;
                highp vec3 loc_d29bb = normalize(loc_3f9e3);
                loc_646d4 = loc_d29bb;
                highp vec2 loc_0d55c = loc_d29bb.xy * loc_b88fd;
                loc_646d4.x = loc_0d55c.x;
                loc_646d4.y = loc_0d55c.y;
            }
            loc_a4d0b = loc_646d4;
        }
        else
        {
            highp vec3 loc_8d6b3;
            if ((var_e93c0.PBRData[v_pbrTextureId].flags & 16) == 16)
            {
                highp vec2 loc_268f9 = (v_texcoord0 * loc_e8046) + loc_3128d;
                highp float loc_d849b = min(var_e93c0.PBRData[v_pbrTextureId].maxMipNormal - var_e93c0.PBRData[v_pbrTextureId].maxMipColour, var_e93c0.PBRData[v_pbrTextureId].maxMipNormal);
                highp vec4 loc_946d4 = textureLod(s_MatTexture, loc_268f9, 0.0);
                highp vec4 loc_97cb6 = loc_946d4;
                bool loc_b06a0 = loc_97cb6.x == loc_97cb6.y;
                bool loc_5d1d0;
                if (loc_b06a0)
                {
                    loc_5d1d0 = loc_97cb6.y == loc_97cb6.z;
                }
                else
                {
                    loc_5d1d0 = loc_b06a0;
                }
                highp vec3 loc_049a7;
                if (loc_5d1d0)
                {
                    highp vec2 loc_eaa59 = loc_268f9;
                    highp vec3 loc_b875d = vec3(0.0, 0.0, 1.0);
                    highp float loc_0725d = clamp((loc_d849b * (-1.0)) + 2.0, 0.0, 1.0);
                    if (loc_0725d > 0.0)
                    {
                        highp vec2 loc_7e76e = loc_eaa59;
                        highp vec2 loc_65dec = loc_7e76e * vec2(textureSize(s_MatTexture, 0));
                        highp vec2 loc_3af9d = fract(loc_65dec);
                        if (abs(loc_3af9d.x - 0.5) < 0.0625)
                        {
                            loc_eaa59.x += ((loc_3af9d.x > 0.5) ? 3.814697265625e-06 : (-3.814697265625e-06));
                        }
                        if (abs(loc_3af9d.y - 0.5) < 0.0625)
                        {
                            loc_eaa59.y += ((loc_3af9d.y > 0.5) ? 3.814697265625e-06 : (-3.814697265625e-06));
                        }
                        highp vec4 loc_e61ed = textureGather(s_MatTexture, loc_eaa59);
                        highp vec2 loc_fdc33 = fract(loc_65dec + vec2(0.5));
                        highp vec2 loc_9413e;
                        if (loc_fdc33.y > 0.5)
                        {
                            loc_9413e = loc_e61ed.xy;
                        }
                        else
                        {
                            loc_9413e = loc_e61ed.wz;
                        }
                        highp vec2 loc_4bffc = loc_9413e;
                        highp float loc_1b0af = loc_fdc33.x + ((loc_4bffc.x > loc_4bffc.y) ? 0.0 : (-0.0));
                        ivec2 loc_0e8c4 = ivec2(clamp(vec2(loc_1b0af - 0.083333335816860198974609375, loc_1b0af + 0.083333335816860198974609375) * 2.0, vec2(0.0), vec2(1.0)));
                        loc_b875d.x = loc_4bffc[loc_0e8c4.x] - loc_4bffc[loc_0e8c4.y];
                        highp vec2 loc_11531;
                        if (loc_fdc33.x > 0.5)
                        {
                            loc_11531 = loc_e61ed.zy;
                        }
                        else
                        {
                            loc_11531 = loc_e61ed.wx;
                        }
                        loc_4bffc = loc_11531;
                        highp float loc_f2939 = loc_fdc33.y + ((loc_4bffc.x > loc_4bffc.y) ? 0.0 : (-0.0));
                        loc_0e8c4 = ivec2(clamp(vec2(loc_f2939 - 0.083333335816860198974609375, loc_f2939 + 0.083333335816860198974609375) * 2.0, vec2(0.0), vec2(1.0)));
                        loc_b875d.y = loc_4bffc[loc_0e8c4.x] - loc_4bffc[loc_0e8c4.y];
                        loc_b875d.z = 0.25;
                        highp vec3 loc_b2631 = loc_b875d;
                        highp vec3 loc_8a8c2 = normalize(loc_b2631);
                        loc_b875d = loc_8a8c2;
                        highp vec2 loc_3f5e9 = loc_8a8c2.xy * loc_0725d;
                        loc_b875d.x = loc_3f5e9.x;
                        loc_b875d.y = loc_3f5e9.y;
                    }
                    loc_049a7 = loc_b875d;
                }
                else
                {
                    highp vec4 loc_807fe = loc_946d4;
                    highp vec3 loc_70cf3 = vec3(0.0, 0.0, 1.0);
                    highp float loc_3e159 = clamp((loc_d849b * (-1.0)) + 2.0, 0.0, 1.0);
                    if (loc_3e159 > 0.0)
                    {
                        highp vec2 loc_6c8bb = fract(loc_268f9 * vec2(textureSize(s_MatTexture, 0)));
                        loc_70cf3.x = (step(0.916666686534881591796875, loc_6c8bb.x) * ((loc_807fe.y * 2.0) - 1.0)) + (step(loc_6c8bb.x, 0.083333335816860198974609375) * (1.0 - (loc_807fe.w * 2.0)));
                        loc_70cf3.y = (step(0.916666686534881591796875, loc_6c8bb.y) * ((loc_807fe.z * 2.0) - 1.0)) + (step(loc_6c8bb.y, 0.083333335816860198974609375) * (1.0 - (loc_807fe.x * 2.0)));
                        loc_70cf3.x = step(0.004999999888241291046142578125, abs(loc_70cf3.x)) * loc_70cf3.x;
                        loc_70cf3.y = step(0.004999999888241291046142578125, abs(loc_70cf3.y)) * loc_70cf3.y;
                        loc_70cf3.z = 0.25;
                        highp vec3 loc_b8a95 = loc_70cf3;
                        highp vec3 loc_ee313 = normalize(loc_b8a95);
                        loc_70cf3 = loc_ee313;
                        highp vec2 loc_dc230 = loc_ee313.xy * loc_3e159;
                        loc_70cf3.x = loc_dc230.x;
                        loc_70cf3.y = loc_dc230.y;
                    }
                    loc_049a7 = loc_70cf3;
                }
                loc_8d6b3 = loc_049a7;
            }
            else
            {
                loc_8d6b3 = vec3(0.0, 0.0, 1.0);
            }
            loc_a4d0b = loc_8d6b3;
        }
        loc_b4ff6 = loc_a4d0b;
    }
    highp float loc_659d6;
    highp float loc_73c14;
    highp float loc_00c14;
    highp float loc_d7d8a;
    if ((var_e93c0.PBRData[v_pbrTextureId].flags & 1) == 1)
    {
        highp vec4 loc_300fb = texture(s_MatTexture, (v_texcoord0 * vec2(var_e93c0.PBRData[v_pbrTextureId].colourToMaterialUvScale0, var_e93c0.PBRData[v_pbrTextureId].colourToMaterialUvScale1)) + vec2(var_e93c0.PBRData[v_pbrTextureId].colourToMaterialUvBias0, var_e93c0.PBRData[v_pbrTextureId].colourToMaterialUvBias1));
        highp float loc_c4db1;
        if ((var_e93c0.PBRData[v_pbrTextureId].flags & 2) == 2)
        {
            loc_c4db1 = loc_300fb.w;
        }
        else
        {
            loc_c4db1 = var_e93c0.PBRData[v_pbrTextureId].uniformSubsurface;
        }
        loc_d7d8a = loc_c4db1;
        loc_00c14 = loc_300fb.y;
        loc_73c14 = loc_300fb.x;
        loc_659d6 = loc_300fb.z;
    }
    else
    {
        loc_d7d8a = var_e93c0.PBRData[v_pbrTextureId].uniformSubsurface;
        loc_00c14 = var_e93c0.PBRData[v_pbrTextureId].uniformEmissive;
        loc_73c14 = var_e93c0.PBRData[v_pbrTextureId].uniformMetalness;
        loc_659d6 = var_e93c0.PBRData[v_pbrTextureId].uniformRoughness;
    }
    highp vec3 loc_93b23;
    if (gl_FrontFacing)
    {
        loc_93b23 = -v_normal;
    }
    else
    {
        loc_93b23 = v_normal;
    }
    arg_6a625 = loc_73c14;
    arg_9eee0 = loc_659d6;
    arg_a50e1 = loc_00c14;
    arg_d2a5b = loc_d7d8a;
    arg_2dec6 = transpose(transpose(mat3(normalize(v_tangent), normalize(v_bitangent), normalize(loc_93b23)))) * loc_b4ff6;
}
void func_feb11(inout highp vec3 arg_3a8bb, inout highp float arg_13db0, inout highp vec4 arg_f7c69, inout highp float arg_7a26d) {
    highp vec4 loc_0024a = PlayerShadowProj * vec4(arg_3a8bb, 1.0);
    highp float loc_fcb6d = clamp(arg_13db0, arg_f7c69.x, 1.0);
    loc_0024a.z -= (CascadesParameters[0].y + (CascadesParameters[0].z * (sqrt(1.0 - (loc_fcb6d * loc_fcb6d)) / loc_fcb6d)));
    loc_0024a.z = min(loc_0024a.z, 1.0);
    bool loc_48c34 = QuantizationParameters.x != 0.0;
    int loc_c767c = loc_48c34 ? 1 : 2;
    int loc_8e71e = loc_48c34 ? 0 : 1;
    highp vec2 loc_a2590 = ((loc_0024a.xy * 0.5) + vec2(0.5)) * FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions.y;
    loc_a2590.y += (1.0 - FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions.y);
    loc_0024a.z = (loc_0024a.z * 0.5) + 0.5;
    highp vec2 loc_8a24c = loc_a2590;
    highp vec2 loc_76046 = vec2(loc_8a24c.x, 1.0 - loc_8a24c.y);
    bool loc_2c837 = loc_76046.x >= 0.0;
    bool loc_d06e3;
    if (loc_2c837)
    {
        loc_d06e3 = loc_76046.x < FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions.y;
    }
    else
    {
        loc_d06e3 = loc_2c837;
    }
    bool loc_da85e;
    if (loc_d06e3)
    {
        loc_da85e = loc_76046.y >= 0.0;
    }
    else
    {
        loc_da85e = loc_d06e3;
    }
    bool loc_e80f2;
    if (loc_da85e)
    {
        loc_e80f2 = loc_76046.y < FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions.y;
    }
    else
    {
        loc_e80f2 = loc_da85e;
    }
    if (!loc_e80f2)
    {
        arg_7a26d = 1.0;
        return;
    }
    highp float loc_51c21 = dot(CascadesPerSet, vec4(1.0)) + 1.0;
    highp float loc_9af5f;
    loc_9af5f = 0.0;
    highp float loc_72f9e;
    for (int loc_467f0 = 0; loc_467f0 < loc_c767c; loc_9af5f = loc_72f9e, loc_467f0++)
    {
        loc_72f9e = loc_9af5f;
        highp float loc_8daf8;
        for (int loc_02668 = 0; loc_02668 < loc_c767c; loc_72f9e = loc_8daf8, loc_02668++)
        {
            highp vec2 loc_6d158 = loc_a2590 + ((vec2(float(loc_02668 - loc_8e71e) + 0.5, float(loc_467f0 - loc_8e71e) + 0.5) * FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions.z) * FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions.y);
            highp vec3 loc_f4800 = vec3(loc_6d158.x, loc_6d158.y, loc_51c21);
            if (QuantizationParameters.x != 0.0)
            {
                loc_8daf8 = loc_72f9e + float(textureLod(s_ShadowCascades, loc_f4800, 0.0).x >= loc_0024a.z);
            }
            else
            {
                highp vec4 loc_1f2f1 = step(vec4(loc_0024a.z), textureGather(s_ShadowCascades, loc_f4800));
                highp vec2 loc_127fb = fract((loc_f4800.xy * ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.z) + vec2(0.5));
                loc_8daf8 = loc_72f9e + mix(mix(loc_1f2f1.w, loc_1f2f1.z, loc_127fb.x), mix(loc_1f2f1.x, loc_1f2f1.y, loc_127fb.x), loc_127fb.y);
            }
        }
    }
    arg_7a26d = loc_9af5f / float(loc_c767c * loc_c767c);
}
void func_c95ce(inout highp vec3 arg_87514, inout highp vec3 arg_c03dc, inout highp vec3 arg_58fab, inout highp vec3 arg_adf73, inout highp vec3 arg_c100b, inout highp vec3 arg_ae81a, inout highp float arg_bfb77, inout highp vec3 arg_2e152, inout highp vec3 arg_98874, inout highp float arg_e0484, inout highp vec3 arg_08b90, inout highp vec3 arg_bcfb6, inout highp float arg_b14d8, inout highp float arg_67b92) {
    bool loc_10906 = DirectionalLightSkyLightHeuristicToggles.x != 0.0;
    bool loc_050e1;
    if (loc_10906)
    {
        loc_050e1 = abs(TileLightIntensity.y) < 9.9999997473787516355514526367188e-05;
    }
    else
    {
        loc_050e1 = loc_10906;
    }
    if (loc_050e1)
    {
        arg_87514 = vec3(0.0);
        arg_c03dc = vec3(0.0);
        return;
    }
    highp float loc_0f714;
    highp float loc_f89fe;
    if (int(DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle.x) == 1)
    {
        highp float loc_05e4d = max(dot(arg_58fab, normalize((u_view * DirectionalLightSourceShadowDirection).xyz)), 0.0);
        highp vec3 loc_28854 = arg_adf73 + ((arg_c100b * ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.w) * clamp(1.0 - loc_05e4d, 0.0, 1.0));
        int loc_933da = int(dot(clamp(CascadesPerSet, vec4(0.0), vec4(1.0)), vec4(1.0)));
        highp float loc_b1e8b;
        highp float loc_84203;
        loc_84203 = 1.0;
        loc_b1e8b = 1.0;
        int loc_9517d;
        highp float loc_a77da;
        highp float loc_288b6;
        for (int loc_840b5 = 0, loc_8c11c = 0; loc_840b5 < loc_933da; loc_8c11c = loc_9517d, loc_84203 = loc_288b6, loc_b1e8b = loc_a77da, loc_840b5++)
        {
            int loc_3ddd0 = min((loc_8c11c + int(CascadesPerSet[loc_840b5])), 8);
            loc_288b6 = loc_84203;
            loc_a77da = loc_b1e8b;
            loc_9517d = loc_8c11c;
            int loc_620dd;
            highp float loc_ac3e2;
            highp float loc_6ac75;
            for (; loc_9517d < loc_3ddd0; loc_288b6 = loc_6ac75, loc_a77da = loc_ac3e2, loc_9517d = loc_620dd)
            {
                highp vec4 loc_03329 = CascadesShadowProj[loc_9517d] * vec4(loc_28854, 1.0);
                highp vec3 loc_f82b9 = abs(loc_03329.xyz);
                bool loc_54586 = loc_f82b9.x <= 1.0;
                bool loc_d55ba;
                if (loc_54586)
                {
                    loc_d55ba = loc_f82b9.y <= 1.0;
                }
                else
                {
                    loc_d55ba = loc_54586;
                }
                bool loc_18633;
                if (loc_d55ba)
                {
                    loc_18633 = loc_f82b9.z <= 1.0;
                }
                else
                {
                    loc_18633 = loc_d55ba;
                }
                if (loc_18633)
                {
                    highp vec4 loc_9a7eb = loc_03329;
                    highp vec4 loc_49c0e = NdLFloor;
                    highp float loc_34935 = clamp(loc_05e4d, loc_49c0e[loc_9517d], 1.0);
                    highp float loc_bac6a = CascadesParameters[loc_9517d].y + (CascadesParameters[loc_9517d].z * (sqrt(1.0 - (loc_34935 * loc_34935)) / loc_34935));
                    highp float loc_d3a5b = SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.z * length(CascadesShadowInvProj[loc_9517d] * vec4(0.0, 0.0, 1.0, 0.0));
                    int loc_98038;
                    if (QuantizationParameters.x != 0.0)
                    {
                        loc_98038 = 1;
                    }
                    else
                    {
                        loc_98038 = clamp(int(CascadesParameters[loc_9517d].w + 0.5), 1, 9);
                    }
                    int loc_960ef = loc_98038 / 2;
                    highp vec2 loc_81ff2 = ((loc_03329.xy * 0.5) + vec2(0.5)) * CascadesParameters[loc_9517d].x;
                    highp float loc_7263a = (loc_9a7eb.z * 0.5) + 0.5;
                    loc_81ff2.y += (1.0 - CascadesParameters[loc_9517d].x);
                    highp float loc_94392;
                    highp float loc_89b67;
                    loc_89b67 = 0.0;
                    loc_94392 = 0.0;
                    highp float loc_bb531;
                    highp float loc_c824b;
                    for (int loc_8ad4e = 0; loc_8ad4e < loc_98038; loc_89b67 = loc_c824b, loc_94392 = loc_bb531, loc_8ad4e++)
                    {
                        loc_c824b = loc_89b67;
                        loc_bb531 = loc_94392;
                        highp float loc_8794a;
                        highp float loc_befb6;
                        for (int loc_6a5e1 = 0; loc_6a5e1 < loc_98038; loc_c824b = loc_befb6, loc_bb531 = loc_8794a, loc_6a5e1++)
                        {
                            highp vec2 loc_3cc8b = loc_81ff2 + ((vec2(float(loc_6a5e1 - loc_960ef) + 0.5, float(loc_8ad4e - loc_960ef) + 0.5) * ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.x) * CascadesParameters[loc_9517d].x);
                            highp vec4 loc_0c1b5 = textureGather(s_ShadowCascades, vec3(loc_3cc8b, float(loc_9517d)));
                            highp vec4 loc_1e988 = loc_0c1b5;
                            highp vec2 loc_89c3c = fract((loc_3cc8b * ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.z) + vec2(0.5));
                            highp vec4 loc_0edfa = vec4(1.0) - smoothstep(vec4(0.0), vec4(1.0), (vec4(loc_7263a) - loc_0c1b5) * loc_d3a5b);
                            highp vec2 loc_df6bc = loc_89c3c;
                            loc_8794a = loc_bb531 + mix(mix(loc_0edfa.w, loc_0edfa.z, loc_df6bc.x), mix(loc_0edfa.x, loc_0edfa.y, loc_df6bc.x), loc_df6bc.y);
                            if (QuantizationParameters.x != 0.0)
                            {
                                loc_befb6 = loc_c824b + float(loc_1e988.w >= (loc_7263a - loc_bac6a));
                            }
                            else
                            {
                                highp vec4 loc_6da26 = step(vec4(loc_7263a - loc_bac6a), loc_0c1b5);
                                highp vec2 loc_4ce21 = loc_89c3c;
                                loc_befb6 = loc_c824b + mix(mix(loc_6da26.w, loc_6da26.z, loc_4ce21.x), mix(loc_6da26.x, loc_6da26.y, loc_4ce21.x), loc_4ce21.y);
                            }
                        }
                    }
                    loc_6ac75 = min(loc_288b6, loc_94392 / float(loc_98038 * loc_98038));
                    loc_ac3e2 = min(loc_a77da, loc_89b67 / float(loc_98038 * loc_98038));
                    loc_620dd = loc_3ddd0;
                }
                else
                {
                    loc_6ac75 = loc_288b6;
                    loc_ac3e2 = loc_a77da;
                    loc_620dd = loc_9517d + 1;
                }
            }
        }
        highp float loc_55d77;
        if (int(FirstPersonPlayerShadowsEnabledAndResolutionAndFilterWidthAndTextureDimensions.x) > 0)
        {
            highp vec4 loc_a39dc = NdLFloor;
            highp float loc_80bb3;
            func_feb11(loc_28854, loc_05e4d, loc_a39dc, loc_80bb3);
            loc_55d77 = loc_80bb3;
        }
        else
        {
            loc_55d77 = 1.0;
        }
        bool loc_77735 = int(CloudShadowsVisible.x) > 0;
        bool loc_34091;
        if (loc_77735)
        {
            loc_34091 = int(DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle.y) > 0;
        }
        else
        {
            loc_34091 = loc_77735;
        }
        highp float loc_80289;
        if (loc_34091)
        {
            highp vec4 loc_c8015 = NdLFloor;
            highp vec4 loc_8ad63 = CloudShadowProj * vec4(loc_28854, 1.0);
            highp vec4 loc_d3526 = loc_8ad63;
            loc_d3526 = loc_8ad63 / vec4(loc_d3526.w);
            highp float loc_12cc8 = clamp(loc_05e4d, loc_c8015.x, 1.0);
            loc_d3526.z -= ((CascadesParameters[0].y + (CascadesParameters[0].z * (sqrt(1.0 - (loc_12cc8 * loc_12cc8)) / loc_12cc8))) / loc_d3526.w);
            int loc_44da4;
            if (QuantizationParameters.x != 0.0)
            {
                loc_44da4 = 1;
            }
            else
            {
                loc_44da4 = clamp(int(EmissiveMultiplierAndDesaturationAndCloudPCFAndContribution.z + 0.5), 1, 9);
            }
            int loc_15bcb = loc_44da4 / 2;
            highp vec2 loc_38f48 = ((loc_d3526.xy * 0.5) + vec2(0.5)) * CascadesParameters[0].x;
            loc_38f48.y += (1.0 - CascadesParameters[0].x);
            loc_d3526.z = (loc_d3526.z * 0.5) + 0.5;
            highp float loc_0e3bc = dot(CascadesPerSet, vec4(1.0));
            highp float loc_99071;
            loc_99071 = 0.0;
            highp float loc_894a5;
            for (int loc_5837b = 0; loc_5837b < loc_44da4; loc_99071 = loc_894a5, loc_5837b++)
            {
                loc_894a5 = loc_99071;
                highp float loc_003c8;
                for (int loc_e18e2 = 0; loc_e18e2 < loc_44da4; loc_894a5 = loc_003c8, loc_e18e2++)
                {
                    highp vec3 loc_53ff4 = vec3(loc_38f48 + ((vec2(float(loc_e18e2 - loc_15bcb) + 0.5, float(loc_5837b - loc_15bcb) + 0.5) * ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.x) * CascadesParameters[0].x), loc_0e3bc);
                    if (QuantizationParameters.x != 0.0)
                    {
                        loc_003c8 = loc_894a5 + float(textureLod(s_ShadowCascades, loc_53ff4, 0.0).x >= loc_d3526.z);
                    }
                    else
                    {
                        highp vec4 loc_bf06a = step(vec4(loc_d3526.z), textureGather(s_ShadowCascades, loc_53ff4));
                        highp vec2 loc_8d41d = fract((loc_53ff4.xy * ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.z) + vec2(0.5));
                        loc_003c8 = loc_894a5 + mix(mix(loc_bf06a.w, loc_bf06a.z, loc_8d41d.x), mix(loc_bf06a.x, loc_bf06a.y, loc_8d41d.x), loc_8d41d.y);
                    }
                }
            }
            highp float loc_a9287 = loc_99071 / float(loc_44da4 * loc_44da4);
            highp float loc_1bbb8;
            if (loc_a9287 < 1.0)
            {
                loc_1bbb8 = min(1.0, max(loc_a9287, 1.0 - EmissiveMultiplierAndDesaturationAndCloudPCFAndContribution.w));
            }
            else
            {
                loc_1bbb8 = 1.0;
            }
            loc_80289 = loc_1bbb8;
        }
        else
        {
            loc_80289 = 1.0;
        }
        loc_f89fe = loc_84203;
        loc_0f714 = mix(min(loc_b1e8b, min(loc_55d77, loc_80289)), 1.0, smoothstep(max(0.0, ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.y - min(ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.y * 0.100000001490116119384765625, 8.0)), ShadowFilterOffsetAndRangeFarAndMapSizeAndNormalOffsetStrength.y, -arg_ae81a.z));
    }
    else
    {
        loc_f89fe = 1.0;
        loc_0f714 = 1.0;
    }
    highp vec3 loc_cf6d3 = normalize((u_view * DirectionalLightSourceWorldSpaceDirection).xyz);
    highp vec4 loc_77e5a = DirectionalLightSourceDiffuseColorAndIlluminance;
    highp vec3 loc_f0a2f = ((DirectionalLightSourceDiffuseColorAndIlluminance.xyz * loc_77e5a.w) * arg_bfb77) * DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled.x;
    highp float loc_947b2 = max(dot(arg_58fab, loc_cf6d3), 0.0);
    highp float loc_fefd5 = max(dot(arg_58fab, arg_2e152), 0.0);
    highp float loc_d8782 = 1.0 + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y;
    highp float loc_65d74 = 1.0 + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y;
    highp vec3 loc_2e87d = normalize(loc_cf6d3 - arg_98874);
    highp float loc_b831c = max(arg_e0484, 0.0500000007450580596923828125);
    highp float loc_009bf = loc_b831c * loc_b831c;
    highp float loc_3da81 = loc_009bf * loc_009bf;
    highp float loc_206e3 = max(dot(arg_58fab, loc_2e87d), 0.0);
    highp float loc_c16ab = (((loc_3da81 - 1.0) * loc_206e3) * loc_206e3) + 1.0;
    highp float loc_4fd72 = loc_009bf * 0.5;
    highp float loc_e86cf = clamp(1.0 - max(dot(arg_2e152, loc_2e87d), 0.0), 0.0, 1.0);
    highp float loc_9b2bc = loc_e86cf * loc_e86cf;
    highp vec3 loc_00b7f = arg_08b90 + ((vec3(1.0) - arg_08b90) * ((loc_9b2bc * loc_9b2bc) * loc_e86cf));
    highp vec3 loc_82e5e = arg_bcfb6 * (1.0 - arg_b14d8);
    arg_87514 = ((((((vec3(1.0) - loc_00b7f) * mix(loc_947b2, max((dot(arg_58fab, loc_cf6d3) + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y) / (loc_d8782 * loc_d8782), 0.0), arg_67b92)) * (loc_82e5e * vec3(0.3183098733425140380859375))) * loc_0f714) + (((loc_82e5e * vec3(0.3183098733425140380859375)) * (arg_67b92 * max((dot(-arg_58fab, loc_cf6d3) + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y) / (loc_65d74 * loc_65d74), 0.0))) * loc_f89fe)) * loc_f0a2f) * DiffuseSpecularEmissiveAmbientTermToggles.x;
    arg_c03dc = ((((((loc_00b7f * (loc_3da81 / ((loc_c16ab * loc_c16ab) * 3.1415927410125732421875))) * ((loc_fefd5 / (((loc_fefd5 * (1.0 - loc_4fd72)) + loc_4fd72) + 9.9999997473787516355514526367188e-05)) * (loc_947b2 / (((loc_947b2 * (1.0 - loc_4fd72)) + loc_4fd72) + 9.9999997473787516355514526367188e-05)))) / vec3(((4.0 * loc_947b2) * loc_fefd5) + 9.9999997473787516355514526367188e-05)) * loc_947b2) * loc_0f714) * loc_f0a2f) * DiffuseSpecularEmissiveAmbientTermToggles.y;
}
#ifdef POINT_LIGHT_SHADING__ON
void func_e3b7a(inout highp vec3 arg_8d32a, inout int arg_e45b8, inout int arg_fadf1, inout bool arg_d7f4c) {
    highp vec3 loc_f1110 = arg_8d32a;
    highp vec3 loc_75f4e = ClusterDimensions.xyz;
    highp vec2 loc_7c1c9 = ClusterDepthBounds.xy;
    highp vec4 loc_21c5a = PointLightPreCalcValuesAndAmbientScalar;
    highp float loc_ac0eb = -loc_f1110.z;
    highp float loc_9e40d = loc_ac0eb * ClusterDepthBounds.z;
    highp float loc_fbce7 = loc_9e40d * ClusterDepthBounds.w;
    highp float loc_bee80;
    if (loc_ac0eb < loc_7c1c9.x)
    {
        loc_bee80 = 0.0;
    }
    else
    {
        highp float loc_a71e8;
        if (loc_ac0eb < loc_7c1c9.y)
        {
            loc_a71e8 = 1.0;
        }
        else
        {
            loc_a71e8 = min(floor(clamp((log2(loc_ac0eb) - loc_21c5a.z) * loc_21c5a.x, 0.0, 1.0) * (loc_75f4e.z - 2.0)) + 2.0, loc_75f4e.z - 1.0);
        }
        loc_bee80 = loc_a71e8;
    }
    highp vec3 loc_05e3f = vec3(min(floor(clamp((loc_f1110.x + loc_fbce7) / (2.0 * loc_fbce7), 0.0, 1.0) * loc_75f4e.x), loc_75f4e.x - 1.0), min(floor(clamp((loc_f1110.y + loc_9e40d) / (2.0 * loc_9e40d), 0.0, 1.0) * loc_75f4e.y), loc_75f4e.y - 1.0), loc_bee80);
    bool loc_ce27d = loc_05e3f.x < 0.0;
    bool loc_f15a5;
    if (!loc_ce27d)
    {
        loc_f15a5 = loc_05e3f.y < 0.0;
    }
    else
    {
        loc_f15a5 = loc_ce27d;
    }
    bool loc_7bab6;
    if (!loc_f15a5)
    {
        loc_7bab6 = loc_05e3f.z < 0.0;
    }
    else
    {
        loc_7bab6 = loc_f15a5;
    }
    bool loc_a526b;
    if (!loc_7bab6)
    {
        loc_a526b = loc_05e3f.x >= ClusterDimensions.x;
    }
    else
    {
        loc_a526b = loc_7bab6;
    }
    bool loc_6d7c9;
    if (!loc_a526b)
    {
        loc_6d7c9 = loc_05e3f.y >= ClusterDimensions.y;
    }
    else
    {
        loc_6d7c9 = loc_a526b;
    }
    bool loc_fc058;
    if (!loc_6d7c9)
    {
        loc_fc058 = loc_05e3f.z >= ClusterDimensions.z;
    }
    else
    {
        loc_fc058 = loc_6d7c9;
    }
    if (loc_fc058)
    {
        arg_e45b8 = var_e7b23;
        arg_fadf1 = var_e7b23;
        arg_d7f4c = false;
        return;
    }
    int loc_14533 = int((loc_05e3f.x + (loc_05e3f.y * ClusterDimensions.x)) + ((loc_05e3f.z * ClusterDimensions.x) * ClusterDimensions.y)) * int(ClusterDimensions.w);
    arg_e45b8 = loc_14533 + int(ClusterDimensions.w);
    arg_fadf1 = loc_14533;
    arg_d7f4c = true;
}
void func_e37a7(inout int arg_7070b, inout highp float arg_43b7a, inout highp float arg_9499a, inout highp vec3 arg_aee55, inout highp vec3 arg_1111c, inout highp float arg_77c90) {
    if (arg_7070b < 0)
    {
        arg_43b7a = 1.0;
        arg_9499a = 0.0;
        return;
    }
    highp vec3 loc_8868e = arg_aee55 - var_4e0c5.zLights[arg_7070b].position.xyz;
    highp vec3 loc_8a9f7 = loc_8868e;
    highp vec3 loc_7c88a = abs(loc_8868e);
    bool loc_ab77c = loc_7c88a.x >= loc_7c88a.y;
    bool loc_ca7f9;
    if (loc_ab77c)
    {
        loc_ca7f9 = loc_7c88a.x >= loc_7c88a.z;
    }
    else
    {
        loc_ca7f9 = loc_ab77c;
    }
    int loc_f3fad;
    if (loc_ca7f9)
    {
        loc_f3fad = (loc_8a9f7.x >= 0.0) ? 0 : 1;
    }
    else
    {
        int loc_1358b;
        if (loc_7c88a.y >= loc_7c88a.z)
        {
            loc_1358b = (loc_8a9f7.y >= 0.0) ? 2 : 3;
        }
        else
        {
            loc_1358b = (loc_8a9f7.z >= 0.0) ? 4 : 5;
        }
        loc_f3fad = loc_1358b;
    }
    highp vec4 loc_87a38 = var_4e0c5.zLights[arg_7070b].shadowFaceUV0;
    highp vec3 loc_baa89;
    if (loc_f3fad == 1)
    {
        loc_87a38 = var_4e0c5.zLights[arg_7070b].shadowFaceUV1;
        loc_baa89 = vec3(-loc_8a9f7.z, loc_8a9f7.y, loc_8a9f7.x);
    }
    else
    {
        highp vec3 loc_a4212;
        if (loc_f3fad == 2)
        {
            loc_87a38 = var_4e0c5.zLights[arg_7070b].shadowFaceUV2;
            loc_a4212 = vec3(-loc_8a9f7.x, -loc_8a9f7.z, -loc_8a9f7.y);
        }
        else
        {
            highp vec3 loc_38505;
            if (loc_f3fad == 3)
            {
                loc_87a38 = var_4e0c5.zLights[arg_7070b].shadowFaceUV3;
                loc_38505 = vec3(-loc_8a9f7.x, loc_8a9f7.z, loc_8a9f7.y);
            }
            else
            {
                highp vec3 loc_fd3cf;
                if (loc_f3fad == 4)
                {
                    loc_87a38 = var_4e0c5.zLights[arg_7070b].shadowFaceUV4;
                    loc_fd3cf = vec3(-loc_8a9f7.x, loc_8a9f7.y, -loc_8a9f7.z);
                }
                else
                {
                    highp vec3 loc_0c356;
                    if (loc_f3fad == 5)
                    {
                        loc_87a38 = var_4e0c5.zLights[arg_7070b].shadowFaceUV5;
                        loc_0c356 = vec3(loc_8a9f7.x, loc_8a9f7.y, loc_8a9f7.z);
                    }
                    else
                    {
                        loc_0c356 = vec3(loc_8a9f7.z, loc_8a9f7.y, -loc_8a9f7.x);
                    }
                    loc_fd3cf = loc_0c356;
                }
                loc_38505 = loc_fd3cf;
            }
            loc_a4212 = loc_38505;
        }
        loc_baa89 = loc_a4212;
    }
    bool loc_da9b7 = loc_87a38.z == 0.0;
    bool loc_20dc6;
    if (loc_da9b7)
    {
        loc_20dc6 = loc_87a38.w == 0.0;
    }
    else
    {
        loc_20dc6 = loc_da9b7;
    }
    if (loc_20dc6)
    {
        arg_43b7a = 1.0;
        arg_9499a = 0.0;
        return;
    }
    highp vec4 loc_6a946 = PointLightProj * vec4(loc_baa89, 1.0);
    highp float loc_ee959 = clamp(dot(normalize(-loc_8868e), normalize(arg_1111c)), PointLightNdLFloor.x, 1.0);
    loc_6a946.z -= ((PointLightShadowParams1.x + (PointLightShadowParams1.y * (sqrt(1.0 - (loc_ee959 * loc_ee959)) / loc_ee959))) * (PointLightShadowAtlasResolution.z / max((loc_87a38.z - loc_87a38.x) * PointLightShadowAtlasResolution.x, 1.0)));
    highp float loc_d799e = loc_6a946.w;
    highp vec4 loc_9858b = loc_6a946;
    highp vec4 loc_87f4b = loc_9858b / vec4(loc_d799e);
    loc_6a946 = loc_87f4b;
    highp vec2 loc_329bf = vec2(0.5) / PointLightShadowAtlasResolution.xy;
    highp vec2 loc_dbd7f = loc_87a38.zw - loc_87a38.xy;
    highp vec2 loc_4a8b9 = loc_dbd7f * PointLightShadowAtlasResolution.xy;
    highp float loc_ad7d9 = (textureLod(s_PointLightShadowTextureAtlas, clamp(loc_87a38.xy + (((floor(((loc_87f4b.xy * 0.5) + vec2(0.5)) * loc_4a8b9) + vec2(0.5)) / loc_4a8b9) * loc_dbd7f), loc_87a38.xy + loc_329bf, loc_87a38.zw - loc_329bf), 0.0).x * 2.0) - 1.0;
    highp float loc_591c8;
    if (loc_ad7d9 >= loc_6a946.z)
    {
        loc_591c8 = 1.0;
    }
    else
    {
        loc_591c8 = 0.0;
    }
    highp float loc_d7fd8;
    if (arg_77c90 > 0.0)
    {
        highp vec4 loc_cb0be = PointLightInvProj * vec4(loc_6a946.xy, loc_ad7d9, 1.0);
        highp vec4 loc_05114 = loc_cb0be;
        highp float loc_0585d = loc_05114.w;
        highp vec3 loc_af870 = loc_cb0be.xyz / vec3(loc_0585d);
        loc_05114.x = loc_af870.x;
        loc_05114.y = loc_af870.y;
        loc_05114.z = loc_af870.z;
        loc_d7fd8 = 1.0 - smoothstep(0.0, 1.0, (length(loc_baa89) - length(loc_05114.xyz)) * SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.z);
    }
    else
    {
        loc_d7fd8 = 1.0;
    }
    arg_43b7a = loc_d7fd8;
    arg_9499a = loc_591c8;
}
void func_8e599(inout int arg_2f7cd, inout highp float arg_43b7a, inout highp float arg_7f337, inout highp vec3 arg_0a2b9, inout highp vec3 arg_f6a53, inout highp vec3 arg_4f9dc, inout highp float arg_8bccf) {
    if (arg_2f7cd < 0)
    {
        arg_43b7a = 1.0;
        arg_7f337 = 1.0;
        arg_0a2b9 = vec3(0.0);
        return;
    }
    highp vec3 loc_a4b3e = var_4e0c5.zLights[arg_2f7cd].position.xyz - v_worldPos;
    highp vec3 loc_8cb9b = loc_a4b3e;
    highp float loc_16a27;
    if (ManhattanDistAttenuationEnabled.x > 0.0)
    {
        highp float loc_1829d = (abs(loc_8cb9b.x) + abs(loc_8cb9b.y)) + abs(loc_8cb9b.z);
        loc_16a27 = loc_1829d * loc_1829d;
    }
    else
    {
        loc_16a27 = dot(loc_a4b3e, loc_a4b3e);
    }
    if (loc_16a27 >= (var_4e0c5.zLights[arg_2f7cd].position.w * var_4e0c5.zLights[arg_2f7cd].position.w))
    {
        arg_43b7a = 1.0;
        arg_7f337 = 1.0;
        arg_0a2b9 = vec3(0.0);
        return;
    }
    highp float loc_a011d;
    highp float loc_22c1c;
    if (DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle.z != 0.0)
    {
        highp float loc_412fd;
        highp float loc_b2a04;
        func_e37a7(arg_2f7cd, loc_b2a04, loc_412fd, arg_f6a53, arg_4f9dc, arg_8bccf);
        loc_22c1c = loc_b2a04;
        loc_a011d = loc_412fd;
    }
    else
    {
        loc_22c1c = 1.0;
        loc_a011d = 1.0;
    }
    highp float loc_4c5a5 = loc_16a27 / ((var_4e0c5.zLights[arg_2f7cd].position.w * var_4e0c5.zLights[arg_2f7cd].position.w) + 9.9999997473787516355514526367188e-05);
    highp float loc_ef515 = clamp(1.0 - (loc_4c5a5 * loc_4c5a5), 0.0, 1.0);
    highp float loc_5f09f = (1.0 / max(loc_16a27, 0.100000001490116119384765625)) * (loc_ef515 * loc_ef515);
    highp float loc_ae18a;
    if (PointLightAttenuationWindowEnabled.x > 0.0)
    {
        loc_ae18a = loc_5f09f * clamp((smoothstep(PointLightAttenuationWindow.x, PointLightAttenuationWindow.y, 1.0 - loc_5f09f) * PointLightAttenuationWindow.z) + PointLightAttenuationWindow.w, 0.0, 1.0);
    }
    else
    {
        loc_ae18a = loc_5f09f;
    }
    arg_43b7a = loc_22c1c;
    arg_7f337 = loc_a011d;
    arg_0a2b9 = (var_4e0c5.zLights[arg_2f7cd].color.xyz * var_4e0c5.zLights[arg_2f7cd].color.w) * loc_ae18a;
}
void func_ee3fd(inout highp vec3 arg_33c3b, inout highp vec3 arg_534d1, inout highp vec3 arg_90b60, inout highp vec3 arg_efe4b, inout highp vec3 arg_21cfa, inout highp vec3 arg_93eb2, inout highp float arg_d565c, inout highp vec3 arg_58ffc, inout highp vec3 arg_cff01, inout highp float arg_5416d, inout highp vec3 arg_3ec33, inout highp vec3 arg_8f7d6, inout highp float arg_a6fcb) {
    bool loc_a0bb1;
    int loc_5afa9;
    int loc_3379d;
    func_e3b7a(arg_33c3b, loc_3379d, loc_5afa9, loc_a0bb1);
    if (!loc_a0bb1)
    {
        arg_534d1 = vec3(0.0);
        arg_90b60 = vec3(0.0);
        return;
    }
    highp vec3 loc_15ce8;
    highp vec3 loc_728b6;
    loc_728b6 = vec3(0.0);
    loc_15ce8 = vec3(0.0);
    highp vec3 loc_334a8;
    highp vec3 loc_5937c;
    for (int loc_6165e = loc_5afa9; loc_6165e < loc_3379d; loc_728b6 = loc_5937c, loc_15ce8 = loc_334a8, loc_6165e++)
    {
        int loc_95ec7 = int(var_0ff9a.zLightLookupArray[loc_6165e].lookup);
        if (loc_95ec7 < 0)
        {
            break;
        }
        highp vec3 loc_b929b = normalize((u_view * vec4(var_4e0c5.zLights[loc_95ec7].position.xyz, 1.0)).xyz - arg_33c3b);
        highp float loc_1e1bf = max(dot(arg_efe4b, loc_b929b), 0.0);
        highp float loc_af6fd = max(dot(arg_efe4b, arg_21cfa), 0.0);
        highp float loc_2d61b = 1.0 + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y;
        highp float loc_c20a0 = 1.0 + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y;
        highp vec3 loc_4b95b = normalize(loc_b929b - arg_93eb2);
        highp float loc_a4858 = max(arg_d565c, 0.0500000007450580596923828125);
        highp float loc_a68f1 = loc_a4858 * loc_a4858;
        highp float loc_ad517 = loc_a68f1 * loc_a68f1;
        highp float loc_cd10e = max(dot(arg_efe4b, loc_4b95b), 0.0);
        highp float loc_6be3a = (((loc_ad517 - 1.0) * loc_cd10e) * loc_cd10e) + 1.0;
        highp float loc_ad7fb = loc_a68f1 * 0.5;
        highp float loc_00ee9 = clamp(1.0 - max(dot(arg_21cfa, loc_4b95b), 0.0), 0.0, 1.0);
        highp float loc_a177b = loc_00ee9 * loc_00ee9;
        highp vec3 loc_d5257 = arg_58ffc + ((vec3(1.0) - arg_58ffc) * ((loc_a177b * loc_a177b) * loc_00ee9));
        highp vec3 loc_b92e1 = arg_cff01 * (1.0 - arg_5416d);
        highp vec3 loc_94598;
        highp float loc_f5fea;
        highp float loc_458ab;
        func_8e599(loc_95ec7, loc_458ab, loc_f5fea, loc_94598, arg_3ec33, arg_8f7d6, arg_a6fcb);
        loc_334a8 = loc_15ce8 + (((((((vec3(1.0) - loc_d5257) * mix(loc_1e1bf, max((dot(arg_efe4b, loc_b929b) + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y) / (loc_2d61b * loc_2d61b), 0.0), arg_a6fcb)) * (loc_b92e1 * vec3(0.3183098733425140380859375))) * loc_f5fea) + (((loc_b92e1 * vec3(0.3183098733425140380859375)) * (arg_a6fcb * max((dot(-arg_efe4b, loc_b929b) + SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.y) / (loc_c20a0 * loc_c20a0), 0.0))) * loc_458ab)) * loc_94598) * DiffuseSpecularEmissiveAmbientTermToggles.x);
        loc_5937c = loc_728b6 + (((((((loc_d5257 * (loc_ad517 / ((loc_6be3a * loc_6be3a) * 3.1415927410125732421875))) * ((loc_af6fd / (((loc_af6fd * (1.0 - loc_ad7fb)) + loc_ad7fb) + 9.9999997473787516355514526367188e-05)) * (loc_1e1bf / (((loc_1e1bf * (1.0 - loc_ad7fb)) + loc_ad7fb) + 9.9999997473787516355514526367188e-05)))) / vec3(((4.0 * loc_1e1bf) * loc_af6fd) + 9.9999997473787516355514526367188e-05)) * loc_1e1bf) * loc_f5fea) * loc_94598) * DiffuseSpecularEmissiveAmbientTermToggles.y);
    }
    arg_534d1 = loc_15ce8;
    arg_90b60 = loc_728b6;
}
void func_ffe2e(inout highp vec3 arg_4b291, inout highp vec3 arg_f72e9, inout highp vec3 arg_2f4d1, inout highp vec3 arg_cfcc4, inout highp vec3 arg_b40e7, inout highp vec3 arg_6f73b, inout highp vec3 arg_5a116, inout highp vec3 arg_56f56, inout highp vec3 arg_9c753, inout highp float arg_a995c, inout highp vec3 arg_7e9dc, inout highp vec3 arg_4e72a, inout highp float arg_e9876, inout highp vec3 arg_602b8, inout highp float arg_15153) {
    if (DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle.z == 0.0)
    {
        arg_4b291 = arg_f72e9;
        arg_2f4d1 = arg_cfcc4;
        return;
    }
    highp vec3 loc_bd0c6;
    if (int(QuantizationParameters.y) > 0)
    {
        loc_bd0c6 = arg_b40e7;
    }
    else
    {
        loc_bd0c6 = v_worldPos;
    }
    highp vec3 loc_46898;
    highp vec3 loc_58838;
    func_ee3fd(arg_6f73b, loc_58838, loc_46898, arg_5a116, arg_56f56, arg_9c753, arg_a995c, arg_7e9dc, arg_4e72a, arg_e9876, loc_bd0c6, arg_602b8, arg_15153);
    arg_4b291 = arg_f72e9 + (loc_58838 * (1.0 - PointLightPreCalcValuesAndAmbientScalar.w));
    arg_2f4d1 = arg_cfcc4 + (loc_46898 * (1.0 - PointLightPreCalcValuesAndAmbientScalar.w));
}
#endif
void func_8e8ff(inout uint arg_45009, inout ivec3 arg_25482, inout uint arg_a965a, inout ivec3 arg_f7dc9) {
    uint loc_4ce31 = (arg_45009 + 4123u) + ((uint(arg_25482.z - (-1)) * 18u) + uint(arg_25482.x - (-1)));
    uint loc_97999 = loc_4ce31 + 1u;
    bool loc_11974 = arg_25482.y >= 0;
    bool loc_6fa15;
    if (loc_11974)
    {
        loc_6fa15 = arg_25482.y < 15;
    }
    else
    {
        loc_6fa15 = loc_11974;
    }
    if (loc_6fa15)
    {
        uint loc_131ef = uint(arg_25482.y);
        uint loc_a252d = var_47c50.VoxelBuffer[loc_4ce31].data >> loc_131ef;
        uint loc_83013 = (var_47c50.VoxelBuffer[loc_4ce31].data >> 16u) >> loc_131ef;
        uint loc_889b0 = var_47c50.VoxelBuffer[loc_97999].data >> loc_131ef;
        uint loc_28e3a = (var_47c50.VoxelBuffer[loc_97999].data >> 16u) >> loc_131ef;
        arg_a965a = ((((loc_a252d & 1u) | ((loc_a252d & 2u) << 1u)) | (((loc_83013 & 1u) | ((loc_83013 & 2u) << 1u)) << 1u)) | (((loc_889b0 & 1u) | ((loc_889b0 & 2u) << 1u)) << 4u)) | (((loc_28e3a & 1u) | ((loc_28e3a & 2u) << 1u)) << 5u);
        return;
    }
    if (arg_25482.y < 0)
    {
        ivec3 loc_9596e = arg_f7dc9;
        uint loc_9e3a2 = (uint(loc_9596e.x - (-1)) * 18u) + uint(loc_9596e.z - (-1));
        uint loc_f2544 = loc_9e3a2 / 32u;
        uint loc_2dbd6 = loc_9e3a2 % 32u;
        uint loc_9766b = arg_45009 + 4429u;
        uint loc_a4225 = var_47c50.VoxelBuffer[loc_9766b + loc_f2544].data >> loc_2dbd6;
        uint loc_63c72;
        if (loc_2dbd6 > 12u)
        {
            loc_63c72 = loc_a4225 | (var_47c50.VoxelBuffer[(loc_9766b + loc_f2544) + 1u].data << (32u - loc_2dbd6));
        }
        else
        {
            loc_63c72 = loc_a4225;
        }
        uint loc_680e3 = (loc_63c72 & 3u) | ((loc_63c72 >> 16u) & 12u);
        uint loc_9a4d6 = (((var_47c50.VoxelBuffer[loc_4ce31].data & 1u) | (((var_47c50.VoxelBuffer[loc_4ce31].data >> 16u) & 1u) << 1u)) | ((var_47c50.VoxelBuffer[loc_97999].data & 1u) << 2u)) | (((var_47c50.VoxelBuffer[loc_97999].data >> 16u) & 1u) << 3u);
        arg_a965a = ((loc_680e3 & 3u) | ((loc_680e3 & 12u) << 2u)) | (((loc_9a4d6 & 3u) | ((loc_9a4d6 & 12u) << 2u)) << 2u);
        return;
    }
    uint loc_3413e = ((((var_47c50.VoxelBuffer[loc_4ce31].data >> 15u) & 1u) | (((var_47c50.VoxelBuffer[loc_4ce31].data >> 31u) & 1u) << 1u)) | (((var_47c50.VoxelBuffer[loc_97999].data >> 15u) & 1u) << 2u)) | (((var_47c50.VoxelBuffer[loc_97999].data >> 31u) & 1u) << 3u);
    ivec3 loc_f0131 = arg_f7dc9;
    uint loc_3a44a = (uint(loc_f0131.x - (-1)) * 18u) + uint(loc_f0131.z - (-1));
    uint loc_1d03f = loc_3a44a / 32u;
    uint loc_dcf35 = loc_3a44a % 32u;
    uint loc_38235 = arg_45009 + 4440u;
    uint loc_c3396 = var_47c50.VoxelBuffer[loc_38235 + loc_1d03f].data >> loc_dcf35;
    uint loc_f671b;
    if (loc_dcf35 > 12u)
    {
        loc_f671b = loc_c3396 | (var_47c50.VoxelBuffer[(loc_38235 + loc_1d03f) + 1u].data << (32u - loc_dcf35));
    }
    else
    {
        loc_f671b = loc_c3396;
    }
    uint loc_88411 = (loc_f671b & 3u) | ((loc_f671b >> 16u) & 12u);
    arg_a965a = ((loc_3413e & 3u) | ((loc_3413e & 12u) << 2u)) | (((loc_88411 & 3u) | ((loc_88411 & 12u) << 2u)) << 2u);
}
void func_17ae8(inout int arg_88c79, inout uint arg_ca0f2, inout highp vec3 arg_aa7d7, inout highp vec3 arg_13804, inout highp vec3 arg_18a62, inout uint arg_92f3d) {
    bool loc_c7009 = var_f62be[arg_88c79] >= 0;
    bool loc_ba5eb;
    if (loc_c7009)
    {
        loc_ba5eb = (arg_ca0f2 & (1u << uint(var_f62be[arg_88c79]))) == 0u;
    }
    else
    {
        loc_ba5eb = loc_c7009;
    }
    if (loc_ba5eb)
    {
        arg_aa7d7 = vec3(0.0);
        return;
    }
    uint loc_b098c;
    if (var_f62be[arg_88c79] < 0)
    {
        uvec3 loc_1af67 = uvec3(arg_13804 - arg_18a62) & uvec3(15u);
        loc_b098c = arg_92f3d + ((loc_1af67.y + (loc_1af67.z * 16u)) + (loc_1af67.x * 256u));
    }
    else
    {
        uvec3 loc_441ec = uvec3(arg_13804 - (floor(arg_13804 * 0.0625) * 16.0)) & uvec3(15u);
        loc_b098c = (var_47c50.VoxelBuffer[(arg_92f3d + 4097u) + uint(var_f62be[arg_88c79])].data >> 2u) + ((loc_441ec.y + (loc_441ec.z * 16u)) + (loc_441ec.x * 256u));
    }
    highp vec4 loc_11fc1 = vec4(uvec4(var_47c50.VoxelBuffer[loc_b098c].data, var_47c50.VoxelBuffer[loc_b098c].data >> 8u, var_47c50.VoxelBuffer[loc_b098c].data >> 16u, var_47c50.VoxelBuffer[loc_b098c].data >> 24u) & uvec4(255u)) * vec4(0.0039215688593685626983642578125);
    highp vec4 loc_3ff2a = loc_11fc1;
    arg_aa7d7 = (loc_11fc1.xyz * loc_3ff2a.w) * 6.0;
}
void func_d903a(inout highp vec4 arg_d4081, inout highp float arg_19032, inout highp vec3 arg_ec4b7, inout highp vec4 arg_85834) {
    highp vec3 loc_94d26 = (arg_d4081.xyz * BlockBaseAmbientLightColorIntensity.w) * BlockLightIndirectSpecularIntensity.x;
    highp vec3 loc_cfa08 = mix(AmbientLightParams.xyz * AmbientLightParams.w, loc_94d26, vec3(clamp(dot(loc_94d26, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0, 1.0))) * arg_19032;
    if (dot(arg_ec4b7, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)) >= dot(loc_cfa08, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)))
    {
        arg_85834 = vec4(0.0);
        return;
    }
    arg_85834 = vec4(loc_cfa08, 1.0);
}
void func_769bb(inout highp vec4 arg_d4081, inout highp float arg_19032, inout highp vec4 arg_85834) {
    highp vec3 loc_94d26 = (arg_d4081.xyz * BlockBaseAmbientLightColorIntensity.w) * BlockLightIndirectSpecularIntensity.x;
    highp vec3 loc_4c5f3 = mix(AmbientLightParams.xyz * AmbientLightParams.w, loc_94d26, vec3(clamp(dot(loc_94d26, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)), 0.0, 1.0))) * arg_19032;
    if (0.0 >= dot(loc_4c5f3, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875)))
    {
        arg_85834 = vec4(0.0);
        return;
    }
    arg_85834 = vec4(loc_4c5f3, 1.0);
}
void main() {
    highp vec4 var_216b8 = texture(s_MatTexture, v_texcoord0);
    if (AlphaMaskedTint.x != 0.0)
    {
        highp vec4 var_ec353 = var_216b8;
        highp float var_7a181 = var_216b8.w;
        highp vec3 var_d8fa6 = mix(var_ec353.xyz, var_ec353.xyz * v_color0.xyz, vec3(var_7a181));
        var_216b8.x = var_d8fa6.x;
        var_216b8.y = var_d8fa6.y;
        var_216b8.z = var_d8fa6.z;
        highp vec4 var_8e56a = var_216b8;
        highp vec3 var_a3d7a = var_8e56a.xyz * v_color0.w;
        var_216b8.x = var_a3d7a.x;
        var_216b8.y = var_a3d7a.y;
        var_216b8.z = var_a3d7a.z;
        var_216b8.w = 1.0;
    }
    else
    {
        highp vec4 var_bc465 = var_216b8;
        highp vec3 var_30e20 = var_bc465.xyz * v_color0.xyz;
        var_216b8.x = var_30e20.x;
        var_216b8.y = var_30e20.y;
        var_216b8.z = var_30e20.z;
    }
    highp vec4 var_74395 = var_216b8;
    highp vec4 var_7479c = var_74395 * MatColor;
    var_216b8 = var_7479c;
    highp vec4 var_1d897 = var_7479c;
    highp vec3 var_6f9dd = var_7479c.xyz * mix(vec3(1.0), v_color0.xyz, vec3(ColorBased.x));
    var_1d897.x = var_6f9dd.x;
    var_1d897.y = var_6f9dd.y;
    var_1d897.z = var_6f9dd.z;
    highp vec4 var_9d23e = var_1d897;
#ifdef MULTI_COLOR_TINT__OFF
    highp vec4 var_754d5 = mix(var_1d897, var_1d897 * ChangeColor, vec4(v_color0.w));
#endif
#ifdef MULTI_COLOR_TINT__ON
    highp vec2 var_e1236 = var_1d897.xy;
    highp vec3 var_754d5 = var_1d897.xxx * ChangeColor.xyz;
#endif
    var_9d23e.x = var_754d5.x;
    var_9d23e.y = var_754d5.y;
    var_9d23e.z = var_754d5.z;
#ifdef MULTI_COLOR_TINT__OFF
    highp vec4 var_28bc5 = var_9d23e;
#endif
#ifdef MULTI_COLOR_TINT__ON
    highp vec4 var_60355 = var_9d23e;
    highp vec3 var_ef570 = mix(var_60355.xyz, var_1d897.yyy * MultiplicativeTintColor.xyz, vec3(ceil(var_e1236.y)));
    var_9d23e.x = var_ef570.x;
    var_9d23e.y = var_ef570.y;
    var_9d23e.z = var_ef570.z;
    highp vec4 var_28bc5 = var_9d23e;
#endif
    highp vec3 var_2a9cf = mix(var_9d23e.xyz, OverlayColor.xyz, vec3(OverlayColor.w));
    var_28bc5.x = var_2a9cf.x;
    var_28bc5.y = var_2a9cf.y;
    var_28bc5.z = var_2a9cf.z;
    var_1d897 = var_28bc5;
    highp vec4 var_73a19 = var_28bc5;
    highp vec2 var_7c9c5 = DitherParams2[0].xy;
    bool var_ab7ce;
    if (DitheringEnabledToggle.x != 0.0)
    {
        highp mat4 var_4971e = u_view;
        highp vec2 var_2c6b3 = floor(((((v_clipPosition.xyz / vec3(v_clipPosition.w)).xy * 0.5) + vec2(0.5)) * DitherParams.xy) / vec2(DitherParams2[0].z)) * DitherParams2[0].z;
        highp vec2 var_f4989 = floor(var_2c6b3 * 0.25);
        highp vec2 var_85686 = floor(var_2c6b3 * 0.5);
        highp vec2 var_09c49 = floor(var_2c6b3);
        var_ab7ce = smoothstep(var_7c9c5.x, var_7c9c5.y, dot(-normalize(vec4(var_4971e[0].z, var_4971e[1].z, var_4971e[2].z, var_33fae).xyz), v_worldPos - (u_invView * vec4(0.0, 0.0, 0.0, 1.0)).xyz)) <= (((((((fract((var_f4989.x * 0.5) + ((var_f4989.y * var_f4989.y) * 0.75)) * 0.25) + fract((var_85686.x * 0.5) + ((var_85686.y * var_85686.y) * 0.75))) * 0.25) + fract((var_09c49.x * 0.5) + ((var_09c49.y * var_09c49.y) * 0.75))) * 64.0) + 0.5) * 0.015625);
    }
    else
    {
        var_ab7ce = false;
    }
    if (var_ab7ce || (var_73a19.w < 0.5))
    {
        discard;
    }
    highp vec3 var_d23c8;
    func_66b9c(var_d23c8, var_73a19);
    highp vec3 var_d2ce2;
    highp float var_5e5e9;
    highp float var_b5039;
    highp float var_6415d;
    highp float var_26f8f;
    func_cfdfc(var_26f8f, var_6415d, var_b5039, var_5e5e9, var_d2ce2);
    highp vec4 var_9f386 = u_view * (u_model[0] * vec4(v_worldPos, 1.0));
    highp vec4 var_e87e0 = u_proj * var_9f386;
    highp vec4 var_b8928 = var_e87e0;
    highp vec3 var_12830 = var_e87e0.xyz / vec3(var_b8928.w);
    highp vec3 var_b4b34 = normalize(var_d2ce2);
    highp vec4 var_e14aa = vec4(var_b4b34, 0.0);
    highp vec3 var_f67db = var_9f386.xyz;
    highp vec3 var_219ab = v_worldPos - WorldOrigin.xyz;
    highp vec3 var_eebcb = dFdx(var_f67db);
    highp vec3 var_211c8 = dFdy(var_f67db);
    highp vec3 var_322a5 = normalize(round(normalize((u_invView * vec4(normalize(cross(normalize(var_eebcb), normalize(var_211c8))), 0.0)).xyz) / vec3(QuantizationPrecisionRoundingParameters.x)) * QuantizationPrecisionRoundingParameters.x);
    highp vec3 var_fddd0 = vec3(QuantizationParameters.z * 0.5) - mod(var_219ab, vec3(QuantizationParameters.z));
    highp vec3 var_b01ac = (var_219ab + (var_fddd0 - (var_322a5 * dot(var_fddd0, var_322a5)))) + WorldOrigin.xyz;
    highp vec3 var_e7c6c = var_e14aa.xyz;
    highp vec3 var_d5706 = (u_view * var_e14aa).xyz;
    highp vec3 var_d1d69 = normalize(v_normal);
    bvec3 var_8d14e = greaterThanEqual(abs(var_d1d69), vec3(0.9900000095367431640625));
    highp vec3 var_b9aeb = vec3(ivec3(any(lessThan(var_d1d69, vec3(-0.5))) ? (-1) : 1) * ivec3(int(var_8d14e.x), int(var_8d14e.y), int(var_8d14e.z)));
    highp vec3 var_edc41 = vec3(0.039999999105930328369140625 * (1.0 - var_26f8f)) + (var_d23c8 * var_26f8f);
    highp vec3 var_f88c4 = BlockLightColor.xyz;
    highp vec3 var_b1b29;
    if ((((var_f88c4.x + var_f88c4.y) + var_f88c4.z) < 9.9999997473787516355514526367188e-05) && (TileLightIntensity.x > 9.9999997473787516355514526367188e-05))
    {
        highp float var_c1e8f = TileLightIntensity.x * TileLightIntensity.x;
        var_b1b29 = clamp(vec3(var_c1e8f, var_c1e8f * ((((var_c1e8f * 0.60000002384185791015625) + 0.4000000059604644775390625) * 0.60000002384185791015625) + 0.4000000059604644775390625), var_c1e8f * (((var_c1e8f * var_c1e8f) * 0.60000002384185791015625) + 0.4000000059604644775390625)), vec3(0.0), vec3(1.0));
    }
    else
    {
        var_b1b29 = BlockLightColor.xyz;
    }
    highp vec4 var_75f14 = vec4(var_b1b29, BlockLightColor.w);
    bool var_ff669 = CausticsParameters.x != 0.0;
    bool var_94c07;
    if (var_ff669)
    {
        var_94c07 = CausticsParameters.w != 0.0;
    }
    else
    {
        var_94c07 = var_ff669;
    }
    highp float var_40746;
    if (var_94c07)
    {
        var_40746 = pow((texture(s_CausticsTexture, vec3((v_worldPos - WorldOrigin.xyz).xz * CausticsParameters.y, CausticsTextureParameters.y)).x * 2.0) * clamp(var_b4b34.y, 0.0, 1.0), CausticsParameters.z) * (CausticsParameters.z + 1.0);
    }
    else
    {
        var_40746 = 1.0;
    }
    highp float var_995a5 = clamp(((TileLightIntensity.y * 16.0) - IBLSkyFadeParameters.y) / max(IBLSkyFadeParameters.x - IBLSkyFadeParameters.y, 1.0), 0.0, 1.0);
    highp float var_106e2 = length(var_f67db);
    highp vec3 var_5bd0a = var_12830;
    highp vec3 var_48867;
    highp vec3 var_1163d;
    highp vec3 var_e51b8;
    highp vec3 var_f7210;
    if (var_5bd0a.z != 1.0)
    {
        highp vec3 var_d1bec = var_f67db / vec3(length(var_f67db) + 9.9999997473787516355514526367188e-05);
        highp vec3 var_595ad = -var_d1bec;
        highp float var_a712c = var_5e5e9 * SubsurfaceScatteringContributionAndDiffuseWrapValueAndFalloffScale.x;
        highp vec3 var_f23b0 = var_f67db;
        highp vec3 var_79edf;
        if (int(QuantizationParameters.y) > 0)
        {
            var_79edf = var_b01ac;
        }
        else
        {
            var_79edf = v_worldPos;
        }
        highp vec3 var_ef552;
        highp vec3 var_dfaf2;
        func_c95ce(var_dfaf2, var_ef552, var_d5706, var_79edf, var_e7c6c, var_f23b0, var_40746, var_595ad, var_d1bec, var_6415d, var_edc41, var_d23c8, var_26f8f, var_a712c);
#ifdef POINT_LIGHT_SHADING__ON
        highp vec3 var_aae12;
        highp vec3 var_e318f;
        func_ffe2e(var_e318f, var_dfaf2, var_aae12, var_ef552, var_b01ac, var_f67db, var_d5706, var_595ad, var_d1bec, var_6415d, var_edc41, var_d23c8, var_26f8f, var_e7c6c, var_a712c);
#endif
        highp vec4 var_fd1d3 = var_75f14;
        bool var_f91fc = any(notEqual(var_b9aeb, vec3(0.0)));
        highp vec3 var_2111b;
        if (var_f91fc)
        {
            var_2111b = var_b9aeb;
        }
        else
        {
            var_2111b = var_e7c6c;
        }
#ifdef POINT_LIGHT_SHADING__ON
        bool var_8b355 = DirectionalShadowModeAndCloudShadowToggleAndPointLightToggle.z != 0.0;
        bool var_c5375;
        if (var_8b355)
        {
            var_c5375 = DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled.z != 0.0;
        }
        else
        {
            var_c5375 = var_8b355;
        }
#endif
        highp vec3 var_b9249;
#ifdef POINT_LIGHT_SHADING__OFF
        if ((DirectionalLightToggleAndMaxCascadesPerLightAndGPUBlockLightingEnabled.z != 0.0) && ((uint(floor(var_fd1d3.w * 255.0)) & 1u) == 0u))
#endif
#ifdef POINT_LIGHT_SHADING__ON
        if (var_c5375 && ((uint(floor(var_fd1d3.w * 255.0)) & 1u) == 0u))
#endif
        {
            highp vec3 var_bde2b = v_worldPos - WorldOrigin.xyz;
            bool var_2b694;
            if (var_f91fc)
            {
                highp float var_78b3d = dot(var_bde2b, abs(var_2111b));
                var_2b694 = abs(var_78b3d - round(var_78b3d)) > 0.001000000047497451305389404296875;
            }
            else
            {
                var_2b694 = var_f91fc;
            }
            highp vec3 var_5dc97 = (var_bde2b - vec3(0.5)) + (var_2111b * 0.0199999995529651641845703125);
            highp vec3 var_8ac5d = var_2111b;
            highp vec3 var_f1c8c = floor(var_5dc97 * 0.0625) * 16.0;
            highp vec3 var_be08f = var_5dc97 - var_f1c8c;
#ifdef POINT_LIGHT_SHADING__OFF
            ivec4 var_88ff4 = ivec4(ivec3(floor(vec3(ivec3(floor(var_5dc97))) * vec3(0.0625))), 0);
#endif
#ifdef POINT_LIGHT_SHADING__ON
            ivec4 var_88ff4 = ivec4(ivec3(floor(vec3(ivec3(floor(var_5dc97))) * vec3(0.0625))), 2);
#endif
            ivec4 var_a2c78 = var_88ff4;
            int var_89e4d = (var_a2c78.x & 65535) | (var_a2c78.y << 16);
            int var_83e05 = (var_a2c78.z & 65535) | (var_a2c78.w << 16);
            ivec4 var_e83d2 = var_88ff4;
            uint var_dbe8c = uint(var_e83d2.x) * 1540483477u;
            uint var_35207 = uint(var_e83d2.y) * 1540483477u;
            uint var_c7c69 = uint(var_e83d2.z) * 1540483477u;
            uint var_7c89d = uint(var_e83d2.w) * 1540483477u;
            uint var_ea647 = ((((((2293326976u ^ ((var_dbe8c ^ (var_dbe8c >> uint(24))) * 1540483477u)) * 1540483477u) ^ ((var_35207 ^ (var_35207 >> uint(24))) * 1540483477u)) * 1540483477u) ^ ((var_c7c69 ^ (var_c7c69 >> uint(24))) * 1540483477u)) * 1540483477u) ^ ((var_7c89d ^ (var_7c89d >> uint(24))) * 1540483477u);
            uint var_66e52 = (var_ea647 ^ (var_ea647 >> uint(13))) * 1540483477u;
            uint var_02650 = var_66e52 ^ (var_66e52 >> uint(15));
            uint var_b516a = (var_02650 ^ (var_02650 >> uint(16))) & 65535u;
            uint var_8bd37 = var_b516a | uint(var_b516a == 0u);
            uint var_0fd8c = uint(GpuEntryBufferCapacity.x);
            int var_4bfc3;
            uint var_83ce8;
            bool var_59b60;
            uint var_e4d40;
            var_e4d40 = 0u;
            var_59b60 = false;
            var_83ce8 = var_8bd37 & (var_0fd8c - 1u);
            var_4bfc3 = 0;
            bool var_40c1a;
            uint var_d40b4;
            uint var_8d8f4;
            uint var_d9aef;
            bool var_4680b;
            for (;;)
            {
                if (var_4bfc3 < 8)
                {
                    uint var_1f076 = uint(var_dc4fd.GpuEntryBuffer[var_83ce8].hash) & 65535u;
                    bool var_fa92a = all(bvec2(all(bvec2(var_1f076 == var_8bd37, var_dc4fd.GpuEntryBuffer[var_83ce8].packed_xy == var_89e4d)), var_dc4fd.GpuEntryBuffer[var_83ce8].packed_zw == var_83e05));
                    if (var_59b60)
                    {
                        var_8d8f4 = var_e4d40;
                    }
                    else
                    {
                        uint var_fbc90;
                        if (var_fa92a)
                        {
                            var_fbc90 = uint(var_dc4fd.GpuEntryBuffer[var_83ce8].user_data);
                        }
                        else
                        {
                            var_fbc90 = var_e4d40;
                        }
                        var_8d8f4 = var_fbc90;
                    }
                    var_40c1a = var_59b60 || var_fa92a;
                    var_d40b4 = (var_83ce8 + 1u) & (var_0fd8c - 1u);
                    if (var_40c1a || (var_1f076 == 0u))
                    {
                        var_4680b = var_40c1a;
                        var_d9aef = var_8d8f4;
                        break;
                    }
                    var_e4d40 = var_8d8f4;
                    var_59b60 = var_40c1a;
                    var_83ce8 = var_d40b4;
                    var_4bfc3++;
                    continue;
                }
                else
                {
                    var_4680b = var_59b60;
                    var_d9aef = var_e4d40;
                    break;
                }
            }
            uint var_b548d = var_d9aef >> 2u;
            highp vec3 var_740c9;
            if (var_4680b)
            {
                highp vec3 var_d3ea7 = var_5dc97 + vec3(0.5);
                highp vec3 var_83391 = var_d3ea7;
                highp float var_b37f4;
                if (var_8ac5d.x > 0.0)
                {
                    var_b37f4 = ceil(var_83391.x) - 1.0;
                }
                else
                {
                    var_b37f4 = floor(var_83391.x);
                }
                highp float var_b0d7b;
                if (var_8ac5d.y > 0.0)
                {
                    var_b0d7b = ceil(var_83391.y) - 1.0;
                }
                else
                {
                    var_b0d7b = floor(var_83391.y);
                }
                highp float var_7f87a;
                if (var_8ac5d.z > 0.0)
                {
                    var_7f87a = ceil(var_83391.z) - 1.0;
                }
                else
                {
                    var_7f87a = floor(var_83391.z);
                }
                ivec3 var_935ea = ivec3(int(var_b37f4), int(var_b0d7b), int(var_7f87a));
                ivec3 var_bf341 = clamp(ivec3(round(var_d3ea7)) - ivec3(1), var_935ea - ivec3(1), var_935ea);
                ivec3 var_0a72f = var_bf341 - ivec3(var_f1c8c);
                ivec3 var_bfc97 = var_0a72f;
                uint var_6fcab;
                func_8e8ff(var_b548d, var_bfc97, var_6fcab, var_0a72f);
                uint var_5fb86;
                uint var_a6fc9;
                if (dot(var_2111b, var_2111b) > 0.0)
                {
                    uvec3 var_c205b = uvec3(var_935ea - var_bf341);
                    uint var_ab5f4 = ((var_c205b.x * 4u) + (var_c205b.y * 2u)) + var_c205b.z;
                    uint var_bdca4;
                    if (var_2b694)
                    {
                        var_bdca4 = var_6fcab & (~(1u << var_ab5f4));
                    }
                    else
                    {
                        var_bdca4 = var_6fcab;
                    }
                    highp vec3 var_64cec = abs(var_2111b);
                    bool var_a9495 = var_64cec.x >= var_64cec.y;
                    bool var_73031;
                    if (var_a9495)
                    {
                        var_73031 = var_64cec.x >= var_64cec.z;
                    }
                    else
                    {
                        var_73031 = var_a9495;
                    }
                    uint var_d8d47;
                    uint var_31a82;
                    if (var_73031)
                    {
                        var_31a82 = 240u;
                        var_d8d47 = 4u;
                    }
                    else
                    {
                        uint var_d675c;
                        uint var_65b2b;
                        if (var_64cec.y >= var_64cec.z)
                        {
                            var_65b2b = 204u;
                            var_d675c = 2u;
                        }
                        else
                        {
                            var_65b2b = 170u;
                            var_d675c = 1u;
                        }
                        var_31a82 = var_65b2b;
                        var_d8d47 = var_d675c;
                    }
                    uint var_44881;
                    if ((var_bdca4 & (1u << var_ab5f4)) != 0u)
                    {
                        var_44881 = var_ab5f4 ^ var_d8d47;
                    }
                    else
                    {
                        var_44881 = var_ab5f4;
                    }
                    uint var_4eacf;
                    if ((var_44881 & var_d8d47) != 0u)
                    {
                        var_4eacf = var_31a82 ^ 255u;
                    }
                    else
                    {
                        var_4eacf = var_31a82;
                    }
                    uint var_c027a = (var_d8d47 == 4u) ? 2u : 4u;
                    uint var_bfcb1 = (var_d8d47 == 1u) ? 2u : 1u;
                    uint var_233b3 = (1u << (var_44881 ^ var_c027a)) | (1u << (var_44881 ^ var_bfcb1));
                    uint var_94d03;
                    if ((var_bdca4 & var_233b3) == var_233b3)
                    {
                        var_94d03 = var_4eacf | (1u << ((var_44881 ^ var_c027a) ^ var_bfcb1));
                    }
                    else
                    {
                        var_94d03 = var_4eacf;
                    }
                    var_a6fc9 = var_44881;
                    var_5fb86 = var_94d03 | var_bdca4;
                }
                else
                {
                    var_a6fc9 = 0u;
                    var_5fb86 = var_6fcab;
                }
                highp vec3 var_049a7;
                if (var_f91fc)
                {
                    highp vec3 var_b22a1 = abs(var_2111b);
                    highp vec3 var_a369c = var_b22a1.zxy;
                    highp vec3 var_73f90 = var_b22a1.yzx;
                    highp float var_cbae7 = dot(var_be08f, var_a369c);
                    highp float var_743bb = dot(var_be08f, var_73f90);
                    highp float var_a9e19 = floor(var_cbae7);
                    highp float var_b5d82 = floor(var_743bb);
                    highp vec3 var_0c8db = ((var_b22a1 * dot(vec3(var_0a72f + ivec3(uvec3(uint((var_a6fc9 & 4u) != 0u), uint((var_a6fc9 & 2u) != 0u), uint((var_a6fc9 & 1u) != 0u)))), var_b22a1)) + (var_a369c * var_a9e19)) + (var_73f90 * var_b5d82);
                    ivec3 var_7e508 = ivec3(var_0c8db);
                    ivec3 var_3675d = ivec3(var_0c8db + var_a369c);
                    ivec3 var_a2765 = var_3675d - var_7e508;
                    ivec3 var_197f4 = ivec3(var_0c8db + var_73f90) - var_7e508;
                    highp vec2 var_10632 = vec2(var_cbae7 - var_a9e19, var_743bb - var_b5d82);
                    ivec3 var_52739 = var_7e508;
                    ivec3 var_d1289 = var_a2765;
                    ivec3 var_130a5 = var_197f4;
                    uvec3 var_c0c7e = uvec3(var_a2765);
                    uint var_61f05 = ((var_c0c7e.x * 4u) + (var_c0c7e.y * 2u)) + var_c0c7e.z;
                    uvec3 var_2c751 = uvec3(var_197f4);
                    uint var_8c783 = ((var_2c751.x * 4u) + (var_2c751.y * 2u)) + var_2c751.z;
                    uvec3 var_fb5c6 = uvec3(abs(var_7e508 - var_0a72f));
                    uint var_5e7fc = ((var_fb5c6.x * 4u) + (var_fb5c6.y * 2u)) + var_fb5c6.z;
                    bool var_f2e69 = all(greaterThanEqual(var_7e508, ivec3(0)));
                    bool var_1adf6;
                    if (var_f2e69)
                    {
                        var_1adf6 = all(lessThan((var_3675d + var_197f4), ivec3(16)));
                    }
                    else
                    {
                        var_1adf6 = var_f2e69;
                    }
                    uint var_104c1;
                    uint var_dbb81;
                    uint var_e9198;
                    uint var_c88d4;
                    if (var_1adf6)
                    {
                        var_c88d4 = (uint(var_130a5.y) + (uint(var_130a5.z) * 16u)) + (uint(var_130a5.x) * 256u);
                        var_e9198 = (uint(var_d1289.y) + (uint(var_d1289.z) * 16u)) + (uint(var_d1289.x) * 256u);
                        var_dbb81 = var_b548d + ((uint(var_52739.y) + (uint(var_52739.z) * 16u)) + (uint(var_52739.x) * 256u));
                        var_104c1 = 0u;
                    }
                    else
                    {
                        var_c88d4 = 0u;
                        var_e9198 = 0u;
                        var_dbb81 = 0u;
                        var_104c1 = var_47c50.VoxelBuffer[var_b548d + 4096u].data;
                    }
                    highp vec3 var_fe6ff;
                    highp float var_41ca7;
                    var_41ca7 = 0.0;
                    var_fe6ff = vec3(0.0);
                    highp vec3 var_c68ef;
                    highp float var_1c492;
                    for (uint var_146a6 = 0u; var_146a6 < 4u; var_41ca7 = var_1c492, var_fe6ff = var_c68ef, var_146a6++)
                    {
                        uint var_70228 = var_146a6 & 1u;
                        uint var_0ce17 = var_146a6 >> 1u;
                        if ((var_5fb86 & (1u << ((var_5e7fc ^ (var_70228 * var_61f05)) ^ (var_0ce17 * var_8c783)))) != 0u)
                        {
                            var_1c492 = var_41ca7;
                            var_c68ef = var_fe6ff;
                            continue;
                        }
                        highp vec2 var_289b9 = mix(vec2(1.0) - var_10632, var_10632, vec2(float(var_70228), float(var_0ce17)));
                        highp float var_ec0d4 = var_289b9.x * var_289b9.y;
                        highp vec3 var_9ff1a;
                        if (var_1adf6)
                        {
                            uint var_67087 = (var_dbb81 + (var_70228 * var_e9198)) + (var_0ce17 * var_c88d4);
                            highp vec4 var_b6be8 = vec4(uvec4(var_47c50.VoxelBuffer[var_67087].data, var_47c50.VoxelBuffer[var_67087].data >> 8u, var_47c50.VoxelBuffer[var_67087].data >> 16u, var_47c50.VoxelBuffer[var_67087].data >> 24u) & uvec4(255u)) * vec4(0.0039215688593685626983642578125);
                            highp vec4 var_aab3b = var_b6be8;
                            var_9ff1a = (var_b6be8.xyz * var_aab3b.w) * 6.0;
                        }
                        else
                        {
                            highp vec3 var_24c48 = var_f1c8c + vec3((var_7e508 + (ivec3(int(var_70228)) * var_a2765)) + (ivec3(int(var_0ce17)) * var_197f4));
                            highp vec3 var_26dbb = var_24c48 - var_f1c8c;
                            int var_4bb16 = ((((int(var_26dbb.x < 0.0) | ((var_26dbb.x >= 16.0) ? 2 : 0)) | ((var_26dbb.y < 0.0) ? 4 : 0)) | ((var_26dbb.y >= 16.0) ? 8 : 0)) | ((var_26dbb.z < 0.0) ? 16 : 0)) | ((var_26dbb.z >= 16.0) ? 32 : 0);
                            highp vec3 var_59d3d;
                            func_17ae8(var_4bb16, var_104c1, var_59d3d, var_24c48, var_f1c8c, var_b548d);
                            var_9ff1a = var_59d3d;
                        }
                        var_1c492 = var_41ca7 + var_ec0d4;
                        var_c68ef = var_fe6ff + (var_9ff1a * var_ec0d4);
                    }
                    highp vec3 var_680df;
                    if (var_41ca7 > 0.0)
                    {
                        var_680df = var_fe6ff / vec3(var_41ca7);
                    }
                    else
                    {
                        var_680df = vec3(0.0);
                    }
                    var_049a7 = var_680df;
                }
                else
                {
                    highp vec3 var_6f53f = clamp(fract(var_5dc97), vec3(0.0), vec3(1.0));
                    ivec3 var_e0f98 = var_bf341 - ivec3(var_f1c8c);
                    bool var_f14fb = all(greaterThanEqual(var_e0f98, ivec3(0)));
                    bool var_e3f61;
                    if (var_f14fb)
                    {
                        var_e3f61 = all(lessThan(var_e0f98, ivec3(15)));
                    }
                    else
                    {
                        var_e3f61 = var_f14fb;
                    }
                    uint var_62b8a;
                    if (!var_e3f61)
                    {
                        var_62b8a = var_47c50.VoxelBuffer[var_b548d + 4096u].data;
                    }
                    else
                    {
                        var_62b8a = 0u;
                    }
                    highp vec3 var_d3d7a;
                    highp float var_a0d46;
                    var_a0d46 = 0.0;
                    var_d3d7a = vec3(0.0);
                    highp vec3 var_42244;
                    highp float var_86b5c;
                    for (uint var_3902d = 0u; var_3902d < 8u; var_a0d46 = var_86b5c, var_d3d7a = var_42244, var_3902d++)
                    {
                        if ((var_5fb86 & (1u << var_3902d)) != 0u)
                        {
                            var_86b5c = var_a0d46;
                            var_42244 = var_d3d7a;
                            continue;
                        }
                        uvec3 var_73bc0 = uvec3(uint((var_3902d & 4u) != 0u), uint((var_3902d & 2u) != 0u), uint((var_3902d & 1u) != 0u));
                        highp vec3 var_97016 = mix(vec3(1.0) - var_6f53f, var_6f53f, vec3(var_73bc0));
                        highp float var_5bd3f = (var_97016.x * var_97016.y) * var_97016.z;
                        highp vec3 var_19e3e;
                        if (var_e3f61)
                        {
                            uvec3 var_f4699 = uvec3(var_e0f98) + var_73bc0;
                            uint var_b83e5 = var_b548d + ((var_f4699.y + (var_f4699.z * 16u)) + (var_f4699.x * 256u));
                            highp vec4 var_2eacf = vec4(uvec4(var_47c50.VoxelBuffer[var_b83e5].data, var_47c50.VoxelBuffer[var_b83e5].data >> 8u, var_47c50.VoxelBuffer[var_b83e5].data >> 16u, var_47c50.VoxelBuffer[var_b83e5].data >> 24u) & uvec4(255u)) * vec4(0.0039215688593685626983642578125);
                            highp vec4 var_710e5 = var_2eacf;
                            var_19e3e = (var_2eacf.xyz * var_710e5.w) * 6.0;
                        }
                        else
                        {
                            highp vec3 var_da4aa = vec3(var_bf341 + ivec3(var_73bc0));
                            highp vec3 var_ca07c = var_da4aa - var_f1c8c;
                            int var_f195e = ((((int(var_ca07c.x < 0.0) | ((var_ca07c.x >= 16.0) ? 2 : 0)) | ((var_ca07c.y < 0.0) ? 4 : 0)) | ((var_ca07c.y >= 16.0) ? 8 : 0)) | ((var_ca07c.z < 0.0) ? 16 : 0)) | ((var_ca07c.z >= 16.0) ? 32 : 0);
                            highp vec3 var_404a7;
                            func_17ae8(var_f195e, var_62b8a, var_404a7, var_da4aa, var_f1c8c, var_b548d);
                            var_19e3e = var_404a7;
                        }
                        var_86b5c = var_a0d46 + var_5bd3f;
                        var_42244 = var_d3d7a + (var_19e3e * var_5bd3f);
                    }
                    highp vec3 var_d7b6a;
                    if (var_a0d46 > 0.0)
                    {
                        var_d7b6a = var_d3d7a / vec3(var_a0d46);
                    }
                    else
                    {
                        var_d7b6a = vec3(0.0);
                    }
                    var_049a7 = var_d7b6a;
                }
                var_740c9 = var_049a7;
            }
            else
            {
                var_740c9 = vec3(0.0);
            }
            var_b9249 = var_740c9;
        }
        else
        {
            var_b9249 = var_75f14.xyz;
        }
        highp vec4 var_3df32 = SkyAmbientLightColorIntensity;
        highp float var_fc65f = TileLightIntensity.y * TileLightIntensity.y;
#ifdef POINT_LIGHT_SHADING__ON
        var_f7210 = var_e318f;
#endif
#ifdef POINT_LIGHT_SHADING__OFF
        var_f7210 = var_dfaf2;
#endif
#ifdef POINT_LIGHT_SHADING__ON
        var_e51b8 = var_aae12;
#endif
#ifdef POINT_LIGHT_SHADING__OFF
        var_e51b8 = var_ef552;
#endif
        var_1163d = ((var_d23c8 * (1.0 - var_26f8f)) * max((var_b9249 * BlockBaseAmbientLightColorIntensity.w) + ((SkyAmbientLightColorIntensity.xyz * mix((var_fc65f * var_fc65f) * TileLightIntensity.y, (TileLightIntensity.y * TileLightIntensity.y) * TileLightIntensity.y, CameraLightIntensity.y)) * var_3df32.w), AmbientLightParams.xyz * AmbientLightParams.w)) * DiffuseSpecularEmissiveAmbientTermToggles.w;
        var_48867 = ((mix(var_d23c8, vec3(dot(var_d23c8, vec3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), vec3(EmissiveMultiplierAndDesaturationAndCloudPCFAndContribution.y)) * DiffuseSpecularEmissiveAmbientTermToggles.z) * vec3(var_b5039)) * EmissiveMultiplierAndDesaturationAndCloudPCFAndContribution.x;
    }
    else
    {
        var_f7210 = vec3(0.0);
        var_e51b8 = vec3(0.0);
        var_1163d = vec3(0.0);
        var_48867 = vec3(0.0);
    }
    highp vec3 var_d4470 = normalize(v_worldPos - (u_invView * vec4(0.0, 0.0, 0.0, 1.0)).xyz);
    bool var_9b186 = AtmosphericScatteringToggles.y != 0.0;
    bool var_2b2d2;
    if (var_9b186)
    {
        var_2b2d2 = AtmosphericScatteringToggles.z != 0.0;
    }
    else
    {
        var_2b2d2 = var_9b186;
    }
    bool var_68aa1;
    if (var_2b2d2)
    {
        var_68aa1 = DiffuseSpecularEmissiveAmbientTermToggles.w != 0.0;
    }
    else
    {
        var_68aa1 = var_2b2d2;
    }
    highp vec3 var_9e815;
    if (var_68aa1)
    {
        highp vec4 var_38d79 = SkyAmbientLightColorIntensity;
        var_9e815 = max((vec3(1.0) * BlockBaseAmbientLightColorIntensity.w) + ((SkyAmbientLightColorIntensity.xyz * mix(1.0, 1.0, CameraLightIntensity.y)) * var_38d79.w), AmbientLightParams.xyz * AmbientLightParams.w) * AtmosphericScatteringToggles.z;
    }
    else
    {
        var_9e815 = vec3(0.0);
    }
    highp vec3 var_1bb57;
    highp float var_bdb1d;
    if (AtmosphericScatteringToggles.x != 0.0)
    {
        highp float var_79b3e = clamp((((length(var_f67db) / FogAndDistanceControl.z) + RenderChunkFogAlpha.x) - FogAndDistanceControl.x) * FogAndDistanceControl.y, 0.0, 1.0);
        highp vec3 var_138a7;
        if (var_79b3e > 0.0)
        {
            highp vec3 var_44083;
            if (AtmosphericScatteringToggles.y != 0.0)
            {
                var_44083 = FogColor.xyz * max(var_9e815, vec3(1.0));
            }
            else
            {
                highp vec4 var_a0aa2 = SunColor;
                highp vec4 var_ea036 = MoonColor;
                highp vec3 var_bacde = var_d4470;
                highp float var_9281d = 1.0 - smoothstep(FogSkyBlend.x - FogSkyBlend.w, FogSkyBlend.z - FogSkyBlend.w, var_bacde.y);
                highp float var_99d92 = dot(var_d4470, SunDir.xyz);
                highp float var_b6eed = dot(var_d4470, MoonDir.xyz);
                highp vec3 var_5d345 = var_d4470;
                highp float var_070ce = 1.0 - smoothstep(FogSkyBlend.x - FogSkyBlend.w, FogSkyBlend.y, var_5d345.y);
                highp float var_824a6 = clamp(pow(max(var_99d92, 0.0), AtmosphericScattering.w), 0.0, 1.0);
                highp float var_3b3ff = clamp(pow(max(var_b6eed, 0.0), AtmosphericScattering.w), 0.0, 1.0);
                highp float var_3d1af = 1.809999942779541015625 - (var_824a6 * 1.7999999523162841796875);
                highp float var_db5e0 = 1.809999942779541015625 - (var_3b3ff * 1.7999999523162841796875);
                highp vec3 var_ddcf5 = (((mix(SkyZenithColor.xyz, SkyHorizonColor.xyz, vec3((var_070ce * var_070ce) * var_070ce)) * AtmosphericScattering.x) * 0.079577468335628509521484375) * ((var_a0aa2.w * (0.75 * ((var_99d92 * var_99d92) + 1.0))) + (var_ea036.w * (0.75 * ((var_b6eed * var_b6eed) + 1.0))))) + (((SkyHorizonColor.xyz * ((var_9281d * var_9281d) * var_9281d)) * 0.079577468335628509521484375) * (((((SunColor.xyz * var_a0aa2.w) * AtmosphericScattering.y) * var_824a6) * (0.0361000001430511474609375 / (var_3d1af * sqrt(var_3d1af)))) + ((((MoonColor.xyz * var_ea036.w) * AtmosphericScattering.z) * var_3b3ff) * (0.0361000001430511474609375 / (var_db5e0 * sqrt(var_db5e0))))));
                highp vec3 var_8b238;
                if (AtmosphericScatteringToggles.w != 0.0)
                {
                    var_8b238 = mix(UndergroundFogColor.xyz, var_ddcf5, vec3(max(CameraAmbientContribution.y, TileLightIntensity.y)));
                }
                else
                {
                    var_8b238 = var_ddcf5;
                }
                var_44083 = var_8b238;
            }
            var_138a7 = var_44083;
        }
        else
        {
            var_138a7 = vec3(0.0);
        }
        var_bdb1d = var_79b3e;
        var_1bb57 = var_138a7;
    }
    else
    {
        var_bdb1d = 0.0;
        var_1bb57 = vec3(0.0);
    }
    highp vec4 var_164a6 = vec4(var_1bb57, var_bdb1d);
    highp vec4 var_45187 = var_164a6;
    highp vec4 var_bde45;
    if (VolumeScatteringEnabledAndPointLightVolumetricsEnabled.x != 0.0)
    {
        highp vec2 var_65315 = VolumeNearFar.xy;
        highp vec2 var_115ba = (var_12830.xy + vec2(1.0)) * 0.5;
        highp vec4 var_92c8f = u_invProj * vec4(var_12830, 1.0);
        highp float var_8cf8f = var_115ba.x;
        ivec3 var_dbde4 = ivec3(VolumeDimensions.xyz);
        highp vec3 var_9bf69 = vec3(var_8cf8f, var_115ba.y, log((53.598148345947265625 * ((((-var_92c8f.z) / var_92c8f.w) - var_65315.x) / (var_65315.y - var_65315.x))) + 1.0) * 0.25);
        highp float var_14f4f = (var_9bf69.z * float(var_dbde4.z)) - 0.5;
        int var_0e80b = clamp(int(var_14f4f), 0, var_dbde4.z - 2);
        var_bde45 = mix(textureLod(s_ScatteringBuffer, vec3(var_8cf8f, var_115ba.y, float(var_0e80b)), 0.0), textureLod(s_ScatteringBuffer, vec3(var_8cf8f, var_115ba.y, float(var_0e80b + 1)), 0.0), vec4(clamp(var_14f4f - float(var_0e80b), 0.0, 1.0)));
    }
    else
    {
        var_bde45 = vec4(0.0, 0.0, 0.0, 1.0);
    }
    highp vec4 var_063c9 = var_bde45;
    highp vec3 var_083e8;
    if (IBLParameters.x != 0.0)
    {
        highp vec3 var_a8715;
        highp vec3 var_dd3fd;
        if (QuantizationParameters.w > 0.0)
        {
            var_dd3fd = (u_view * vec4(var_b01ac, 1.0)).xyz;
            var_a8715 = var_b01ac;
        }
        else
        {
            var_dd3fd = var_f67db;
            var_a8715 = v_worldPos;
        }
        highp vec3 var_fa1fb = reflect(normalize(var_a8715 - (u_invView * vec4(0.0, 0.0, 0.0, 1.0)).xyz), var_e7c6c);
        highp float var_17782;
        if (int(ConvolutionType.x) == 1)
        {
            highp float var_9a0e5 = 1.0 - var_6415d;
            var_17782 = (1.0 - (var_9a0e5 * var_9a0e5)) * (IBLParameters.y - 1.0);
        }
        else
        {
            highp float var_c17b7 = 1.0 - var_6415d;
            highp float var_e5afa = var_c17b7 * var_c17b7;
            highp float var_d59d7 = var_e5afa * var_e5afa;
            var_17782 = (1.0 - (var_d59d7 * var_d59d7)) * (IBLParameters.y - 1.0);
        }
        int var_96b17 = int(LastSpecularIBLIdx.x);
        highp vec3 var_5c105 = textureLod(s_SpecularIBLRecords, vec4(var_fa1fb, float(var_96b17)), var_17782).xyz;
        highp vec3 var_39faf;
        if (IBLParameters.w < 1.0)
        {
            var_39faf = mix(textureLod(s_SpecularIBLRecords, vec4(var_fa1fb, float((var_96b17 + 2) % 3)), var_17782).xyz, var_5c105, vec3(IBLParameters.w));
        }
        else
        {
            var_39faf = var_5c105;
        }
        highp vec3 var_99477;
        if (PreExposureEnabled.x > 0.0)
        {
            var_99477 = var_39faf * vec3(301.72412109375);
        }
        else
        {
            var_99477 = var_39faf;
        }
        highp vec3 var_713f8 = (var_99477 * (((var_995a5 * var_995a5) * var_995a5) * IBLParameters.x)) * IBLParameters.z;
        highp vec3 var_da3af;
        if (DiffuseSpecularEmissiveAmbientTermToggles.w != 0.0)
        {
            highp vec4 var_26642;
            func_d903a(var_75f14, var_26f8f, var_713f8, var_26642);
            highp vec4 var_fb83f = var_26642;
            highp vec3 var_5279b;
            if (var_fb83f.w == 1.0)
            {
                var_5279b = var_26642.xyz;
            }
            else
            {
                var_5279b = var_713f8;
            }
            var_da3af = var_5279b;
        }
        else
        {
            var_da3af = var_713f8;
        }
        highp vec2 var_dea35 = vec2(clamp(dot(var_d5706, -normalize(var_dd3fd)), 0.0, 1.0), var_6415d);
        var_dea35.y = 1.0 - var_dea35.y;
        highp vec2 var_7d2be = texture(s_BrdfLUT, var_dea35).xy;
        highp vec3 var_fe0f6 = var_da3af * ((var_edc41 * var_7d2be.x) + vec3(var_7d2be.y));
        highp vec3 var_67472;
        if (AtmosphericScatteringToggles.x != 0.0)
        {
            var_67472 = var_fe0f6 * (1.0 - clamp((((var_106e2 / FogAndDistanceControl.z) + RenderChunkFogAlpha.x) - FogAndDistanceControl.x) * FogAndDistanceControl.y, 0.0, 1.0));
        }
        else
        {
            var_67472 = var_fe0f6 * (1.0 - clamp((((var_106e2 / FogAndDistanceControl.z) + RenderChunkFogAlpha.x) - FogAndDistanceControl.x) / (FogAndDistanceControl.y - FogAndDistanceControl.x), 0.0, 1.0));
        }
        highp vec3 var_0ffc6;
        if (VolumeScatteringEnabledAndPointLightVolumetricsEnabled.x != 0.0)
        {
            highp vec2 var_0a57b = VolumeNearFar.xy;
            highp vec2 var_9ec98 = (var_12830.xy + vec2(1.0)) * 0.5;
            highp vec4 var_197cc = u_invProj * vec4(var_12830, 1.0);
            highp float var_80ecf = var_9ec98.x;
            ivec3 var_1d618 = ivec3(VolumeDimensions.xyz);
            highp vec3 var_1dd8d = vec3(var_80ecf, var_9ec98.y, log((53.598148345947265625 * ((((-var_197cc.z) / var_197cc.w) - var_0a57b.x) / (var_0a57b.y - var_0a57b.x))) + 1.0) * 0.25);
            highp float var_372cd = (var_1dd8d.z * float(var_1d618.z)) - 0.5;
            int var_a3560 = clamp(int(var_372cd), 0, var_1d618.z - 2);
            highp vec4 var_af436 = mix(textureLod(s_ScatteringBuffer, vec3(var_80ecf, var_9ec98.y, float(var_a3560)), 0.0), textureLod(s_ScatteringBuffer, vec3(var_80ecf, var_9ec98.y, float(var_a3560 + 1)), 0.0), vec4(clamp(var_372cd - float(var_a3560), 0.0, 1.0)));
            var_0ffc6 = var_67472 * var_af436.w;
        }
        else
        {
            var_0ffc6 = var_67472;
        }
        var_083e8 = var_0ffc6;
    }
    else
    {
        highp vec3 var_e2657;
        if (DiffuseSpecularEmissiveAmbientTermToggles.w != 0.0)
        {
            highp vec3 var_21df9;
            if (QuantizationParameters.w > 0.0)
            {
                var_21df9 = (u_view * vec4(var_b01ac, 1.0)).xyz;
            }
            else
            {
                var_21df9 = var_f67db;
            }
            highp vec4 var_da70a;
            func_769bb(var_75f14, var_26f8f, var_da70a);
            highp vec2 var_c297e = vec2(clamp(dot(var_d5706, -normalize(var_21df9)), 0.0, 1.0), var_6415d);
            var_c297e.y = 1.0 - var_c297e.y;
            highp vec2 var_864a0 = texture(s_BrdfLUT, var_c297e).xy;
            var_e2657 = var_da70a.xyz * ((var_edc41 * var_864a0.x) + vec3(var_864a0.y));
        }
        else
        {
            var_e2657 = vec3(0.0);
        }
        var_083e8 = var_e2657;
    }
    highp vec3 var_42f1f = vec4(var_bde45.xyz + (mix(((var_1163d + var_f7210) + var_e51b8) + var_48867, var_164a6.xyz, vec3(var_45187.w)) * var_063c9.w), 1.0).xyz + var_083e8;
    highp vec4 var_a4d45 = vec4(var_42f1f, var_73a19.w);
    highp vec4 var_270e7 = vec4(0.0);
    highp vec3 var_005bf;
    if (PreExposureEnabled.x > 0.0)
    {
        var_005bf = var_42f1f * ((0.180000007152557373046875 / texture(s_PreviousFrameAverageLuminance, vec2(0.5)).x) + 9.9999997473787516355514526367188e-05);
    }
    else
    {
        var_005bf = var_42f1f;
    }
    var_a4d45.x = var_005bf.x;
    var_a4d45.y = var_005bf.y;
    var_a4d45.z = var_005bf.z;
    highp vec4 var_5dd1c = u_viewProj * vec4(v_worldPos, 1.0);
    highp vec4 var_46c40 = var_5dd1c;
    highp float var_bc97b = var_46c40.w;
    highp vec4 var_7ed87 = ((var_5dd1c / vec4(var_bc97b)) * 0.5) + vec4(0.5);
    var_46c40 = var_7ed87;
    highp vec4 var_c6f70 = u_prevViewProj * vec4(v_prevWorldPos, 1.0);
    highp vec4 var_96bda = var_c6f70;
    highp float var_9ef48 = var_96bda.w;
    highp vec4 var_82203 = ((var_c6f70 / vec4(var_9ef48)) * 0.5) + vec4(0.5);
    var_96bda = var_82203;
    highp vec2 var_fd2cd = var_7ed87.xy - var_82203.xy;
    var_270e7.z = var_fd2cd.x;
    var_270e7.w = var_fd2cd.y;
    bgfx_FragData0 = var_a4d45;
    bgfx_FragData1 = var_270e7;
}
