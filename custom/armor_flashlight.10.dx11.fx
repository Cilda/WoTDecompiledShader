// Decompiled by fxopack.

struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
};

struct VFogParams
{
    float fogStart;
    float fogDistance;
    uint fogTextureDepth;
    uint fogEnabled;
    float curveCConst;
    float curvePConst;
};

struct WindParamsPack
{
    float4 p0;
    float4 p1;
};

struct SunLight
{
    float4 m_color;
    float4 m_ambient;
    float4 m_ambientTint;
    float3 m_dir;
};

struct VisibilityTunnelParams
{
    float workingDistance;
    float screenSpaceFactor;
    float nearConeRadius;
    float farConeRadius;
    float opacityPower;
    float maxAspectRatio;
    float minimumFade;
    int enabled;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct SimplifiedDeferredParams
{
    float terrainBakedShadowFactor;
    float bakedAOToShadowsMult;
    float bakedAOPower;
    float vegetationMetallicMult;
    float transmissionMult;
    float simplifiedRenderer;
    float waterReflectionAttenuation;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 lightmaskParams;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
    float4 lightmaskParams;
};

shared ubuffer PerFrame
{
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    bool g_decalsBufferEnable : DecalsBufferEnable;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    float4 g_localFogForwardParams : LocalFogForwardParams;
    float4 g_localFogForwardEnable : LocalFogForwardEnable;
    FogParams g_fogParams : FogParams;
    VFogParams g_volumetricFogParams : VolumetricFogParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_envLumMultipliers : EnvLumMultipliers = float4(1.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMMipsNumber : PMREMMipsNumber;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    float4 g_particlesParams : ParticlesParams;
    float g_maxDetailDistance : MaxDetailDistance;
    VisibilityTunnelParams g_visTunnelParticlesParams : VisibilityTunnelParticlesParams;
    VisibilityTunnelParams g_visTunnelObjectsParams : VisibilityTunnelObjectsParams;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterShadingParams : ClusterShadingParams;
    SimplifiedDeferredParams g_simplifiedDeferredParams : SimplifiedDeferredParams;
    float4 g_TAAParams2 : TAAParams2;
};

shared ubuffer PerScreen
{
    float4 g_screen : Screen;
};

shared ubuffer PerView
{
    float4x4 g_viewMat : View;
    float4x4 g_invViewMat : InvView;
    float4x4 g_projMat : Projection;
    float4x4 g_viewProjMat : ViewProjection;
    float4x4 g_invViewProjMat : InvViewProjection;
    float4x4 g_lastViewProjMat : LastViewProjection;
    float4x4 g_jitteredViewProjMat : JitteredViewProjection;
    float4x4 g_jitteredProjMat : JitteredProjection;
    float4x4 g_environmentMat : EnvironmentTransform;
    float4x4 g_cameraDirsWS : CameraDirsWS;
    float4x4 g_cameraDirsVS : CameraDirsVS;
    float4x4 g_asmDistantIndexTexMat : AsmDistantIndexTexMat;
    float4x4 g_asmIndexTexMat : AsmIndexTexMat;
    float4x4 g_asmInvDistantIndexTexMat : AsmInvDistantIndexTexMat;
    float4x4 g_asmInvIndexTexMat : AsmInvIndexTexMat;
    float4x4 g_worldReconstructionMat : WorldReconstructionMat;
    float4 g_fogParamsView : FogParamsView;
    float4 g_cameraPos : CameraPos;
    float4 g_lastCameraPos : LastCameraPos;
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
uint g_triangleOffsets[5];
float4 g_toneMappingParams;
float4x4 g_viewProjMatrix;
float4x4 g_worldMatrix;
float4 g_maskSettings < string xName = "Fadeoff"; string yName = "MaxAlpha"; string zName = "NoiseIntensityMultiplier"; string wName = "MaskAspectRatioRes"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_maskRadius;
float4 g_colors[3];
float4 g_HEShellInfo;
float4 g_shellPiercingInfo;
float4 g_shotOrigin;
float4 g_clientMarkerUVs;
float4 g_shotDirection;
float g_shellCaliber;
float g_normalizationAngle;
float g_ricochetAngleCos;
float g_shellJetLossPPByDist;
bool g_shellMayRicochet;
bool g_shellCheckCaliberForRicochet;
float4x4 g_partModelInv[4];
float4x4 g_partModel[4];
int g_currentPartID;
float4 g_maskDimensions;
float4 g_customTextureParams < string xName = "Tiling Factor"; string yName = "Scaled zoom factor"; string zName = "Screen ratio"; > = float4(1.0, 1.0, 1.0, 1.0);

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < bool exposed = true; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < bool exposed = true; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
('ONE', 2);
('SRCCOLOR', 3);
('INVSRCCOLOR', 4);
('SRCALPHA', 5);
('INVSRCALPHA', 6);
('DESTALPHA', 7);
('INVDESTALPHA', 8);
('DESTCOLOR', 9);
('INVDESTCOLOR', 10);
('SRCALPHASAT', 11);"; > = 5 : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
selection int destBlend < bool exposed = true; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
('ONE', 2);
('SRCCOLOR', 3);
('INVSRCCOLOR', 4);
('SRCALPHA', 5);
('INVSRCALPHA', 6);
('DESTALPHA', 7);
('INVDESTALPHA', 8);
('DESTCOLOR', 9);
('INVDESTCOLOR', 10);
('SRCALPHASAT', 11);"; > = 6 : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection int g_toneMappingFilter = 0 : [0, 1, 2];
selection bool g_useCustomPattern = false : [true, false];
selection bool g_useModernHE = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_decalsBuffer0 : DecalsBuffer0;
shared Texture2D g_decalsBuffer1 : DecalsBuffer1;
shared Texture2D g_decalsBuffer2 : DecalsBuffer2;
shared Texture2D g_decalsBuffer3 : DecalsBuffer3;
shared Texture2D g_decalsBufferDepth : DecalsBufferDepth;
shared Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
shared Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
shared Texture2D g_ditherTexture : DitherTexture;
shared Texture2D g_moments : OITMoments;
shared Texture2D g_opticalDepth : OITOpticalDepth;
shared Texture3D g_volumetricFogTexture : VolumetricFogTexture;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
shared Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
shared Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
struct fxo_structured_element_32 { uint words[8]; };
StructuredBuffer<fxo_structured_element_32> g_allBvhs;
struct fxo_structured_element_52 { uint words[13]; };
StructuredBuffer<fxo_structured_element_52> g_allTriangles;
Texture2D g_avgLumMap;
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_tankMatInfos;
StructuredBuffer g_hitPointSRV;
StructuredBuffer<fxo_structured_element_16> g_localizedShotPosSRV;
Texture2D<uint4> g_armorMaskSRV;
Texture2D g_armorDepthSRV;
Texture2D g_customPattern;
RWStructuredBuffer<fxo_structured_element_16> g_hitPointUAV;
RWStructuredBuffer<fxo_structured_element_16> g_localizedShotPosUAV;
RWTexture2D g_armorMaskUAV;

SamplerState SS_FILTER_POINT_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_avgLumMapSampler = sampler_state
{
    Texture = g_avgLumMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_customPatternSampler = sampler_state
{
    Texture = g_customPattern;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_noiseMapSampler = sampler_state
{
    Texture = g_noiseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_POSITION0;
    float4 texcoord0 : TEXCOORD0;
    nointerpolation float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    int sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VERTEXID0;
};

struct VS_INPUT_1
{
    float3 position0 : POSITION0;
};

static const float2 fxo_table0_0[4] = {
    float2(-0.5, -0.5), float2(0.5, -0.5), float2(-0.5, 0.5), float2(0.5, 0.5)
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 tableValue = fxo_table0_0[min(input.sv_vertexid0, 3u)];
    float factor = saturate(g_maskRadius / g_maskSettings.w * tableValue.x * 2.0 + g_clientMarkerUVs.x);
    float factor1 = saturate(g_maskRadius * tableValue.y * 2.0 + g_clientMarkerUVs.y);
    output.sv_position0 = float4(factor * 2.0 - 1.0, 1.0 - factor1 * 2.0, 1.0, 1.0);
    output.texcoord0 = float2(factor, factor1);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int ToneMappingFilter, uniform bool UseCustomPattern)
{
    PS_OUTPUT output;
    uint4 armorMaskSRVSample = g_armorMaskSRV.GatherRed(SS_FILTER_POINT_shared, input.texcoord0);
    float4 product = float4(armorMaskSRVSample.zzww >> uint4(8u, 16u, 8u, 16u) & 255u) * 0.003921569;
    float4 product1 = float4(armorMaskSRVSample & 255u) * 0.003921569;
    float4 product2 = float4(armorMaskSRVSample.xxyy >> uint4(8u, 16u, 8u, 16u) & 255u) * 0.003921569;
    float4 product3 = float4(armorMaskSRVSample >> 24u) * 0.003921569;
    float2 value = frac(input.texcoord0 * g_maskDimensions.xy);
    float2 blended = lerp(product1.xz, product1.yw, value.x);
    float2 blended1 = lerp(product3.xz, product3.yw, value.x);
    float blended2 = lerp(blended1.x, blended1.y, value.y);
    if (UseCustomPattern)
    {
        blended2 *= tex2Dlod(g_customPatternSampler,
            float4(float2(input.texcoord0.x * g_customTextureParams.z * g_customTextureParams.x, input.texcoord0.y
            * g_customTextureParams.x), 0.0, 0.0)).x;
    }
    float value1 = min(pow(lerp(blended.x, blended.y, value.y), g_gammaCorrection.z), 0.7);
    float2 value2 = min(pow(lerp(lerp(product2.xy, product2.zw, value.x), lerp(product.xy, product.zw, value.x),
        value.y), g_gammaCorrection.z), 0.7);
    float product4 = input.texcoord0.x * g_maskSettings.w;
    float value4 = product4 * 2.0;
    float value5;
    if (ToneMappingFilter == 0)
    {
        value5 = input.texcoord0.y * 2.0;
    }
    else
    {
        value5 = 2.0 * input.texcoord0.y;
    }
    float2 sum = input.texcoord0 - g_clientMarkerUVs.xy;
    float product5 = -g_maskSettings.x * g_maskRadius;
    float factor = saturate(1.0 / (product5 + g_maskRadius)
        * (product5 + length(float2(sum.x * g_maskSettings.w, sum.y))));
    float sum1 = 3.0 - factor * 2.0;
    float product6 = factor * factor;
    float product7 = product6 * sum1;
    float sum2 = 1.0 - sum1 * product6;
    float4 avgLumMapSample = tex2D(g_avgLumMapSampler, float2(0.0, 0.0));
    output.sv_target0.w = blended2
        * (saturate((tex2D(g_noiseMapSampler, float2(value4, value5)).y * product7 - product7) * g_maskSettings.z
        + 1.0) * sum2);
    float ratio1, ratio;
    float2 value3;
    if (ToneMappingFilter == 0)
    {
        value3 = log2(value2 / g_toneMappingParams.x + g_toneMappingParams.w);
        ratio = -1.0 / log2(value1 / g_toneMappingParams.x + g_toneMappingParams.w);
        ratio1 = avgLumMapSample.x / (g_toneMappingParams.z + 1.0);
    }
    else
    {
        float sum3 = 2.51 - value1 * 2.43;
        float2 sum4 = 2.51 - value2 * 2.43;
        float sum5 = sum3 * 2.0 + 0.0001;
        float2 sum6 = sum4 * 2.0 + 0.0001;
        float sum7 = 0.03 - value1 * 0.59;
        float2 sum8 = 0.03 - value2 * 0.59;
        float2 value6 = sqrt(sum8 * sum8 - sum4 * value2 * -0.56);
        float sum9 = sqrt(sum7 * sum7 - sum3 * value1 * -0.56) - sum7;
        output.sv_target0.xyz = float3(max(avgLumMapSample.x * (sum9 / sum5), 0.0),
            max(avgLumMapSample.x * ((value6 - sum8) / sum6), 0.0));
    }
    if (ToneMappingFilter == 0)
    {
        output.sv_target0.xyz = float3((ratio - g_toneMappingParams.z) * ratio1 * 0.5,
            (-1.0 / value3 - g_toneMappingParams.z) * ratio1 * 0.5);
    }
    return output;
}

[numthreads(4, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    float4 x0[10];
    float4 x1[32];
    float4 fxo_cb_0[62];
    fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_cb_0[1] = float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[2] = float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[3] = float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[4] = float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[5] = float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[6] = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w);
    fxo_cb_0[7] = float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]);
    fxo_cb_0[8] = float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]);
    fxo_cb_0[9] = float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]);
    fxo_cb_0[10] = float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]);
    fxo_cb_0[11] = float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]);
    fxo_cb_0[12] = float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]);
    fxo_cb_0[13] = float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]);
    fxo_cb_0[14] = float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]);
    fxo_cb_0[15] = float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w);
    fxo_cb_0[16] = float4(g_maskRadius, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[17] = float4(g_colors[0].x, g_colors[0].y, g_colors[0].z, g_colors[0].w);
    fxo_cb_0[18] = float4(g_colors[1].x, g_colors[1].y, g_colors[1].z, g_colors[1].w);
    fxo_cb_0[19] = float4(g_colors[2].x, g_colors[2].y, g_colors[2].z, g_colors[2].w);
    fxo_cb_0[20] = float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w);
    fxo_cb_0[21] = float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w);
    fxo_cb_0[22] = float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w);
    fxo_cb_0[23] = float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w);
    fxo_cb_0[24] = float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w);
    fxo_cb_0[25] = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist);
    fxo_cb_0[26] = float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_cb_0[27] = float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]);
    fxo_cb_0[28] = float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]);
    fxo_cb_0[29] = float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]);
    fxo_cb_0[30] = float4(g_partModelInv[0][3][0], g_partModelInv[0][3][1], g_partModelInv[0][3][2], g_partModelInv[0][3][3]);
    fxo_cb_0[31] = float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]);
    fxo_cb_0[32] = float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]);
    fxo_cb_0[33] = float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]);
    fxo_cb_0[34] = float4(g_partModelInv[1][3][0], g_partModelInv[1][3][1], g_partModelInv[1][3][2], g_partModelInv[1][3][3]);
    fxo_cb_0[35] = float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]);
    fxo_cb_0[36] = float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]);
    fxo_cb_0[37] = float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]);
    fxo_cb_0[38] = float4(g_partModelInv[2][3][0], g_partModelInv[2][3][1], g_partModelInv[2][3][2], g_partModelInv[2][3][3]);
    fxo_cb_0[39] = float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]);
    fxo_cb_0[40] = float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]);
    fxo_cb_0[41] = float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]);
    fxo_cb_0[42] = float4(g_partModelInv[3][3][0], g_partModelInv[3][3][1], g_partModelInv[3][3][2], g_partModelInv[3][3][3]);
    fxo_cb_0[43] = float4(g_partModel[0][0][0], g_partModel[0][0][1], g_partModel[0][0][2], g_partModel[0][0][3]);
    fxo_cb_0[44] = float4(g_partModel[0][1][0], g_partModel[0][1][1], g_partModel[0][1][2], g_partModel[0][1][3]);
    fxo_cb_0[45] = float4(g_partModel[0][2][0], g_partModel[0][2][1], g_partModel[0][2][2], g_partModel[0][2][3]);
    fxo_cb_0[46] = float4(g_partModel[0][3][0], g_partModel[0][3][1], g_partModel[0][3][2], g_partModel[0][3][3]);
    fxo_cb_0[47] = float4(g_partModel[1][0][0], g_partModel[1][0][1], g_partModel[1][0][2], g_partModel[1][0][3]);
    fxo_cb_0[48] = float4(g_partModel[1][1][0], g_partModel[1][1][1], g_partModel[1][1][2], g_partModel[1][1][3]);
    fxo_cb_0[49] = float4(g_partModel[1][2][0], g_partModel[1][2][1], g_partModel[1][2][2], g_partModel[1][2][3]);
    fxo_cb_0[50] = float4(g_partModel[1][3][0], g_partModel[1][3][1], g_partModel[1][3][2], g_partModel[1][3][3]);
    fxo_cb_0[51] = float4(g_partModel[2][0][0], g_partModel[2][0][1], g_partModel[2][0][2], g_partModel[2][0][3]);
    fxo_cb_0[52] = float4(g_partModel[2][1][0], g_partModel[2][1][1], g_partModel[2][1][2], g_partModel[2][1][3]);
    fxo_cb_0[53] = float4(g_partModel[2][2][0], g_partModel[2][2][1], g_partModel[2][2][2], g_partModel[2][2][3]);
    fxo_cb_0[54] = float4(g_partModel[2][3][0], g_partModel[2][3][1], g_partModel[2][3][2], g_partModel[2][3][3]);
    fxo_cb_0[55] = float4(g_partModel[3][0][0], g_partModel[3][0][1], g_partModel[3][0][2], g_partModel[3][0][3]);
    fxo_cb_0[56] = float4(g_partModel[3][1][0], g_partModel[3][1][1], g_partModel[3][1][2], g_partModel[3][1][3]);
    fxo_cb_0[57] = float4(g_partModel[3][2][0], g_partModel[3][2][1], g_partModel[3][2][2], g_partModel[3][2][3]);
    fxo_cb_0[58] = float4(g_partModel[3][3][0], g_partModel[3][3][1], g_partModel[3][3][2], g_partModel[3][3][3]);
    fxo_cb_0[59] = float4(asfloat(g_currentPartID), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[60] = float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w);
    fxo_cb_0[61] = float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w);

    g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(2139095022u, 2139095022u, 2139095022u, 2139095022u)).x;
    g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(2139095022u, 2139095022u, 2139095022u, 2139095022u)).y;
    g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(2139095022u, 2139095022u, 2139095022u, 2139095022u)).z;
    g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(2139095022u, 2139095022u, 2139095022u, 2139095022u)).w;
    r0.x = (uint4(dispatchThreadID, 0u).xxxx << ((2u).xxxx & 31u)).x;
    precise float4 fxo_tmp_precise_s1 = (float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).yyyy * fxo_cb_0[(28 + asuint((asfloat(r0.xxxx)).x))].xxyz);
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    precise float4 fxo_tmp_precise_s3 = mad(float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).xxxx, fxo_cb_0[(27 + asuint((asfloat(uint4(r0.x, r0.x, r0.x, r0.x))).x))].xxyz, asfloat(uint4(asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).w)));
    uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
    precise float4 fxo_tmp_precise_s5 = mad(float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).zzzz, fxo_cb_0[(29 + asuint((asfloat(uint4(r0.x, r0.x, r0.x, r0.x))).x))].xxyz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).w)));
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    precise float4 fxo_tmp_precise_s7 = mad(float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).wwww, fxo_cb_0[(30 + asuint((asfloat(uint4(r0.x, r0.x, r0.x, r0.x))).x))].xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).w, asuint(fxo_tmp_ssa_s6).y)));
    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
    precise float4 fxo_tmp_precise_s9 = (float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w).yyyy * fxo_cb_0[(28 + asuint((asfloat(uint4(r0.x, r0.x, r0.x, r0.x))).x))].xxyz);
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    precise float4 fxo_tmp_precise_s11 = mad(float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w).xxxx, fxo_cb_0[(27 + asuint((asfloat(uint4(r0.x, r0.x, r0.x, r0.x))).x))].xxyz, asfloat(uint4(asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).w)));
    uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
    precise float4 fxo_tmp_precise_s13 = mad(float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w).zzzz, fxo_cb_0[(29 + asuint((asfloat(uint4(r0.x, r0.x, r0.x, r0.x))).x))].xxyz, asfloat(uint4(asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).w)));
    uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
    uint4 fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s14);
    uint4 fxo_tmp_expr_s16 = uint4(fxo_tmp_expr_s15.y, fxo_tmp_expr_s15.z, fxo_tmp_expr_s15.w, fxo_tmp_expr_s15.y);
    float4 fxo_tmp_expr_s17 = asfloat(fxo_tmp_expr_s16);
    float4 fxo_tmp_expr_s18 = dot(fxo_tmp_expr_s17.xyz, fxo_tmp_expr_s17.xyz).xxxx;
    uint4 fxo_tmp_ssa_s19 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s18).x, asuint(fxo_tmp_expr_s18).x, asuint(fxo_tmp_expr_s18).x, asuint(fxo_tmp_expr_s18).x)))));
    precise float4 fxo_tmp_precise_s20 = (asfloat(uint4(asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).y, asuint(fxo_tmp_ssa_s14).z, asuint(fxo_tmp_ssa_s14).w)) * asfloat(uint4(fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x)));
    uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
    uint4 fxo_tmp_ssa_s22 = asuint(((1.0f).xxxx));
    g_localizedShotPosUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).z, fxo_tmp_ssa_s22.w)).x;
    g_localizedShotPosUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).z, fxo_tmp_ssa_s22.w)).y;
    g_localizedShotPosUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).z, fxo_tmp_ssa_s22.w)).z;
    g_localizedShotPosUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).z, fxo_tmp_ssa_s22.w)).w;
    r0.yzw = asuint(fxo_tmp_ssa_s21).yzw;
    r1.xyz = asuint(fxo_tmp_ssa_s8).xyz;
    r1.w = fxo_tmp_ssa_s22.w;
    r2.x = fxo_tmp_ssa_s19.x;
    x0[0].y = ((3.40282e+38f).xxxx).y;
    x0[1].y = ((3.40282e+38f).xxxx).y;
    x0[2].y = ((3.40282e+38f).xxxx).y;
    x0[3].y = ((3.40282e+38f).xxxx).y;
    x0[4].y = ((3.40282e+38f).xxxx).y;
    x0[5].y = ((3.40282e+38f).xxxx).y;
    x0[6].y = ((3.40282e+38f).xxxx).y;
    x0[7].y = ((3.40282e+38f).xxxx).y;
    x0[8].y = ((3.40282e+38f).xxxx).y;
    x0[9].y = ((3.40282e+38f).xxxx).y;
    uint4 fxo_tmp_ssa_s23 = uint4(dispatchThreadID, 0u).xxxx;
    uint4 fxo_tmp_ssa_s24 = (asint(((0u - asuint(fxo_cb_0[(1 + asuint((asfloat(uint4(fxo_tmp_ssa_s23.w, fxo_tmp_ssa_s23.w, fxo_tmp_ssa_s23.w, fxo_tmp_ssa_s23.w))).x))].xxxx)) + asuint(fxo_cb_0[(2 + asuint((asfloat(uint4(fxo_tmp_ssa_s23.w, fxo_tmp_ssa_s23.w, fxo_tmp_ssa_s23.w, fxo_tmp_ssa_s23.w))).x))].xxxx))));
    r1.w = fxo_tmp_ssa_s23.w;
    r2.x = fxo_tmp_ssa_s24.x;
    if (asuint((r2.xxxx).x) != 0u) {
        r2.yzw = asuint(((1.0f / asfloat(r0.yyzw)))).yzw;
        r3.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
        r3.x = asuint((rsqrt(asfloat(r3.xxxx)))).x;
        precise float4 fxo_tmp_precise_s50 = (asfloat(r2.yyzw) * asfloat(r3.xxxx));
        uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
        r2.yzw = fxo_tmp_ssa_s51.yzw;
        r3.x = (asuint(fxo_cb_0[(1 + asuint((asfloat(r1.wwww)).x))].xxxx) << ((1u).xxxx & 31u)).x;
        r2.x = (asint((r2.xxxx + r3.xxxx))).x;
        r2.x = (asint((r2.xxxx + (4294967295u).xxxx))).x;
        x1[0].x = (asfloat(r3.xxxx)).x;
        r4.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_tmp_precise_s52 = ((-asfloat(r1.xxyz)) + asfloat(r4.xxyz));
        uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
        r3.yzw = fxo_tmp_ssa_s53.yzw;
        precise float4 fxo_tmp_precise_s54 = (asfloat(r2.yyzw) * asfloat(r3.yyzw));
        uint4 fxo_tmp_ssa_s55 = asuint((fxo_tmp_precise_s54));
        r3.yzw = fxo_tmp_ssa_s55.yzw;
        precise float4 fxo_tmp_precise_s56 = ((-asfloat(r1.xyzx)) + asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
        r4.xyz = fxo_tmp_ssa_s57.xyz;
        precise float4 fxo_tmp_precise_s58 = (asfloat(r2.yzwy) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
        r4.xyz = fxo_tmp_ssa_s59.xyz;
        r5.xyz = asuint((min(asfloat(r3.yzwy), asfloat(r4.xyzx)))).xyz;
        r5.x = asuint((max(asfloat(r5.yyyy), asfloat(r5.xxxx)))).x;
        r5.x = asuint((max(asfloat(r5.zzzz), asfloat(r5.xxxx)))).x;
        r3.yzw = asuint((max(asfloat(r3.yyzw), asfloat(r4.xxyz)))).yzw;
        r3.y = asuint((min(asfloat(r3.zzzz), asfloat(r3.yyyy)))).y;
        r3.y = asuint((min(asfloat(r3.wwww), asfloat(r3.yyyy)))).y;
        r3.z = asuint((asfloat((((0.0f).xxxx < asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
        r3.y = asuint((asfloat(((asfloat(r3.yyyy) >= asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
        r3.y = ((r3.yyyy & r3.zzzz)).y;
        if (asuint((r3.yyyy).x) != 0u) {
            r3.y = asuint((asfloat(((asuint(r3.xxxx) >= asuint(r2.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((r3.yyyy).x) != 0u) {
                r3.y = (asint((r4.wwww + asuint(fxo_cb_0[(1 + asuint((asfloat(r1.wwww)).x))].xxxx)))).y;
                r6.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
                r4.z = asuint((asfloat(uint4(g_allTriangles[asuint(r3.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u])))).z;
                r5.z = r6.wwww.z;
                r5.xy = r7.xyxx.xy;
                precise float4 fxo_tmp_precise_s60 = ((-asfloat(r6.yyzx)) + asfloat(r5.xxyz));
                uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
                r3.yzw = fxo_tmp_ssa_s61.yzw;
                r4.xy = r7.zwzz.xy;
                precise float4 fxo_tmp_precise_s62 = ((-asfloat(r6.xyzx)) + asfloat(r4.xyzx));
                uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
                r4.xyz = fxo_tmp_ssa_s63.xyz;
                precise float4 fxo_tmp_precise_s64 = (asfloat(r0.wyzw) * asfloat(r4.yzxy));
                uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
                r5.xyz = fxo_tmp_ssa_s65.xyz;
                precise float4 fxo_tmp_precise_s66 = mad(asfloat(r0.zwyz), asfloat(r4.zxyz), (-asfloat(r5.xyzx)));
                uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
                r5.xyz = fxo_tmp_ssa_s67.xyz;
                r6.w = asuint((dot(asfloat(r3.wyzw).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
                r7.x = asuint((asfloat(((abs(asfloat(r6.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).x;
                r6.w = asuint(((1.0f / asfloat(r6.wwww)))).w;
                precise float4 fxo_tmp_precise_s68 = (asfloat(r1.zxyz) + (-asfloat(r6.zxyz)));
                uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
                r6.xyz = fxo_tmp_ssa_s69.xyz;
                r5.x = asuint((dot(asfloat(r6.yzxy).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s70 = (asfloat(r6.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
                r5.y = fxo_tmp_ssa_s71.y;
                r5.z = asuint((asfloat(((asfloat(r5.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                r5.y = asuint((asfloat((((1.0f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).y;
                r5.y = ((uint4)((asuint(r5.yyyy) | asuint(r5.zzzz)))).y;
                precise float4 fxo_tmp_precise_s72 = (asfloat(r3.yyzw) * asfloat(r6.xxyz));
                uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
                r7.yzw = fxo_tmp_ssa_s73.yzw;
                precise float4 fxo_tmp_precise_s74 = mad(asfloat(r6.zzxy), asfloat(r3.zzwy), (-asfloat(r7.yyzw)));
                uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
                r3.yzw = fxo_tmp_ssa_s75.yzw;
                r5.z = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r3.yzwy).xyz).xxxx)).z;
                precise float4 fxo_tmp_precise_s76 = (asfloat(r6.wwww) * asfloat(r5.zzzz));
                uint4 fxo_tmp_ssa_s77 = asuint((fxo_tmp_precise_s76));
                r5.z = fxo_tmp_ssa_s77.z;
                r6.x = asuint((asfloat(((asfloat(r5.zzzz) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).x;
                precise float4 fxo_tmp_precise_s78 = mad(asfloat(r5.xxxx), asfloat(r6.wwww), asfloat(r5.zzzz));
                uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
                r5.x = fxo_tmp_ssa_s79.x;
                r5.x = asuint((asfloat((((1.0f).xxxx < asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).x;
                r5.x = ((uint4)((asuint(r5.xxxx) | asuint(r6.xxxx)))).x;
                r3.y = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r3.yzwy).xyz).xxxx)).y;
                precise float4 fxo_tmp_precise_s80 = (asfloat(r6.wwww) * asfloat(r3.yyyy));
                uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
                r4.x = fxo_tmp_ssa_s81.x;
                r4.y = asuint((asfloat((((1e-05f).xxxx < asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
                r3.y = ((uint4)((asuint(r5.yyyy) | asuint(r5.xxxx)))).y;
                r3.yz = asuint((asuint(asfloat(r3.yyyy)) != 0u ? float4(0.0f, 3.40282e+38f, 0.0f, 0.0f) : asfloat(r4.xxyx))).yz;
                r3.yz = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r3.yyzy) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r3.y = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.yyyy) : (3.40282e+38f).xxxx)).y;
                x0[0].y = (asfloat(r3.yyyy)).y;
                r3.y = ((r3.zzzz & (1u).xxxx)).y;
                r3.z = asuint(((0.0f).xxxx)).z;
            }
            else {
                r3.w = (asint((r3.xxxx + r4.wwww))).w;
                x1[0].x = (asfloat(r3.wwww)).x;
                r3.w = (asint((r3.xxxx + r5.wwww))).w;
                x1[1].x = (asfloat(r3.wwww)).x;
                r3.yz = asuint((float4(0.0f, 0.0f, asfloat(2u), 0.0f))).yz;
            }
        }
        else {
            r3.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
        }
        r3.w = r3.yyyy.w;
        r4.x = r3.zzzz.x;
        while (true) {
            r4.y = asuint((asfloat(((asuint((0u).xxxx) >= asuint(r4.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((r4.yyyy).x) != 0u) {
                break;
            }
            r4.y = (asint((r4.xxxx + (4294967295u).xxxx))).y;
            r4.z = asuint((x1[asuint((asfloat(r4.yyyy)).x)].xxxx)).z;
            r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_tmp_precise_s82 = ((-asfloat(r1.xyzx)) + asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
            r5.xyz = fxo_tmp_ssa_s83.xyz;
            precise float4 fxo_tmp_precise_s84 = (asfloat(r2.yzwy) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
            r5.xyz = fxo_tmp_ssa_s85.xyz;
            precise float4 fxo_tmp_precise_s86 = ((-asfloat(r1.xyzx)) + asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s87 = asuint((fxo_tmp_precise_s86));
            r6.xyz = fxo_tmp_ssa_s87.xyz;
            precise float4 fxo_tmp_precise_s88 = (asfloat(r2.yzwy) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
            r6.xyz = fxo_tmp_ssa_s89.xyz;
            r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
            r4.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
            r4.w = asuint((max(asfloat(r7.zzzz), asfloat(r4.wwww)))).w;
            r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
            r5.x = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).x;
            r5.x = asuint((min(asfloat(r5.zzzz), asfloat(r5.xxxx)))).x;
            r5.y = asuint((asfloat((((0.0f).xxxx < asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
            r4.w = asuint((asfloat(((asfloat(r5.xxxx) >= asfloat(r4.wwww))) ? 0xffffffffu : 0u))).w;
            r4.w = ((r4.wwww & r5.yyyy)).w;
            if (asuint((r4.wwww).x) != 0u) {
                r4.z = asuint((asfloat(((asuint(r4.zzzz) >= asuint(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                if (asuint((r4.zzzz).x) != 0u) {
                    r4.z = (asint((r5.wwww + asuint(fxo_cb_0[(1 + asuint((asfloat(r1.wwww)).x))].xxxx)))).z;
                    r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r5.z = asuint((asfloat(uint4(g_allTriangles[asuint(r4.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r4.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u])))).z;
                    r6.z = r7.wwww.z;
                    r6.xy = r8.xyxx.xy;
                    precise float4 fxo_tmp_precise_s90 = ((-asfloat(r7.yzxy)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
                    r6.xyz = fxo_tmp_ssa_s91.xyz;
                    r5.xy = r8.zwzz.xy;
                    precise float4 fxo_tmp_precise_s92 = ((-asfloat(r7.xyzx)) + asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
                    r5.xyz = fxo_tmp_ssa_s93.xyz;
                    precise float4 fxo_tmp_precise_s94 = (asfloat(r0.wyzw) * asfloat(r5.yzxy));
                    uint4 fxo_tmp_ssa_s95 = asuint((fxo_tmp_precise_s94));
                    r8.xyz = fxo_tmp_ssa_s95.xyz;
                    precise float4 fxo_tmp_precise_s96 = mad(asfloat(r0.zwyz), asfloat(r5.zxyz), (-asfloat(r8.xyzx)));
                    uint4 fxo_tmp_ssa_s97 = asuint((fxo_tmp_precise_s96));
                    r8.xyz = fxo_tmp_ssa_s97.xyz;
                    r4.z = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).z;
                    r4.w = asuint((asfloat(((abs(asfloat(r4.zzzz)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r4.z = asuint(((1.0f / asfloat(r4.zzzz)))).z;
                    precise float4 fxo_tmp_precise_s98 = (asfloat(r1.zxyz) + (-asfloat(r7.zxyz)));
                    uint4 fxo_tmp_ssa_s99 = asuint((fxo_tmp_precise_s98));
                    r7.xyz = fxo_tmp_ssa_s99.xyz;
                    r7.w = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                    precise float4 fxo_tmp_precise_s100 = (asfloat(r4.zzzz) * asfloat(r7.wwww));
                    uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
                    r8.x = fxo_tmp_ssa_s101.x;
                    r8.y = asuint((asfloat(((asfloat(r8.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                    r8.x = asuint((asfloat((((1.0f).xxxx < asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
                    r8.x = ((uint4)((asuint(r8.xxxx) | asuint(r8.yyyy)))).x;
                    precise float4 fxo_tmp_precise_s102 = (asfloat(r6.xxyz) * asfloat(r7.xxyz));
                    uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
                    r8.yzw = fxo_tmp_ssa_s103.yzw;
                    precise float4 fxo_tmp_precise_s104 = mad(asfloat(r7.zxyz), asfloat(r6.yzxy), (-asfloat(r8.yzwy)));
                    uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
                    r6.xyz = fxo_tmp_ssa_s105.xyz;
                    r7.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s106 = (asfloat(r4.zzzz) * asfloat(r7.xxxx));
                    uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
                    r7.x = fxo_tmp_ssa_s107.x;
                    r7.y = asuint((asfloat(((asfloat(r7.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_tmp_precise_s108 = mad(asfloat(r7.wwww), asfloat(r4.zzzz), asfloat(r7.xxxx));
                    uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
                    r7.x = fxo_tmp_ssa_s109.x;
                    r7.x = asuint((asfloat((((1.0f).xxxx < asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).x;
                    r7.x = ((uint4)((asuint(r7.xxxx) | asuint(r7.yyyy)))).x;
                    r5.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s110 = (asfloat(r4.zzzz) * asfloat(r5.xxxx));
                    uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
                    r5.x = fxo_tmp_ssa_s111.x;
                    r5.y = asuint((asfloat((((1e-05f).xxxx < asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
                    r4.z = ((uint4)((asuint(r8.xxxx) | asuint(r7.xxxx)))).z;
                    r5.xy = asuint((asuint(asfloat(r4.zzzz)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.xyxx))).xy;
                    r4.zw = asuint((asuint(asfloat(r4.wwww)) != 0u ? asfloat(r5.xxxy) : float4(0.0f, 0.0f, 3.40282e+38f, 0.0f))).zw;
                    if (asuint((r4.wwww).x) != 0u) {
                        r4.w = (asint((r3.wwww + (1u).xxxx))).w;
                        x0[asuint((asfloat(r3.wwww)).x)].y = (asfloat(r4.zzzz)).y;
                        r4.z = asuint((asfloat(((asint(r4.wwww) == asint((10u).xxxx))) ? 0xffffffffu : 0u))).z;
                        if (asuint((r4.zzzz).x) != 0u) {
                            r3.w = asuint(((asfloat(10u)).xxxx)).w;
                            break;
                        }
                        r3.w = r4.wwww.w;
                    }
                    r4.x = r4.yyyy.x;
                }
                else {
                    r4.z = asuint((asfloat(((asuint(r4.yyyy) < asuint((31u).xxxx))) ? 0xffffffffu : 0u))).z;
                    if (asuint((r4.zzzz).x) != 0u) {
                        r4.z = (asint((r3.xxxx + r5.wwww))).z;
                        x1[asuint((asfloat(r4.yyyy)).x)].x = (asfloat(r4.zzzz)).x;
                        r4.z = (asint((r4.xxxx + (1u).xxxx))).z;
                        r4.w = (asint((r3.xxxx + r6.wwww))).w;
                        x1[asuint((asfloat(r4.xxxx)).x)].x = (asfloat(r4.wwww)).x;
                        r4.x = r4.zzzz.x;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r4.x = r4.yyyy.x;
            }
        }
    }
    else {
        r3.w = asuint(((0.0f).xxxx)).w;
    }
    if (asuint((r3.wwww).x) != 0u) {
        r1.w = asuint((x0[0].yyyy)).w;
        r2.x = asuint((x0[1].yyyy)).x;
        r2.y = asuint((x0[2].yyyy)).y;
        r2.z = asuint((x0[3].yyyy)).z;
        r2.w = asuint((x0[4].yyyy)).w;
        r3.x = asuint((x0[5].yyyy)).x;
        r3.y = asuint((x0[6].yyyy)).y;
        r3.z = asuint((x0[7].yyyy)).z;
        r3.w = asuint((x0[8].yyyy)).w;
        r4.x = asuint((x0[9].yyyy)).x;
        r4.y = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r1.wwww))) ? 0xffffffffu : 0u))).y;
        r1.w = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r3.wwww) : asfloat(r1.wwww))).w;
        r3.w = asuint((asfloat(((asfloat(r4.xxxx) < asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
        r2.x = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r4.xxxx) : asfloat(r2.xxxx))).x;
        r3.w = asuint((asfloat(((asfloat(r3.zzzz) < asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
        r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.zzzz) : asfloat(r2.yyyy))).y;
        r3.z = asuint((asfloat(((asfloat(r3.xxxx) < asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).z;
        r2.z = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r2.zzzz))).z;
        r3.x = asuint((asfloat(((asfloat(r3.yyyy) < asfloat(r2.wwww))) ? 0xffffffffu : 0u))).x;
        r2.w = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r3.yyyy) : asfloat(r2.wwww))).w;
        r3.x = asuint((asfloat(((asfloat(r2.yyyy) < asfloat(r1.wwww))) ? 0xffffffffu : 0u))).x;
        r1.w = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.wwww))).w;
        r2.y = asuint((asfloat(((asfloat(r2.wwww) < asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
        r2.x = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.wwww) : asfloat(r2.xxxx))).x;
        r2.y = asuint((asfloat(((asfloat(r2.zzzz) < asfloat(r1.wwww))) ? 0xffffffffu : 0u))).y;
        r1.w = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.wwww))).w;
        r2.y = asuint((asfloat(((asfloat(r2.xxxx) < asfloat(r1.wwww))) ? 0xffffffffu : 0u))).y;
        r2.w = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.wwww))).w;
        precise float4 fxo_tmp_precise_s112 = mad(asfloat(r0.yyzw), asfloat(r2.wwww), asfloat(r1.xxyz));
        uint4 fxo_tmp_ssa_s113 = asuint((fxo_tmp_precise_s112));
        r0.yzw = fxo_tmp_ssa_s113.yzw;
        precise float4 fxo_tmp_precise_s114 = (asfloat(r0.zzzz) * fxo_cb_0[(44 + asuint((asfloat(r0.xxxx)).x))].xyzx);
        uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
        r1.xyz = fxo_tmp_ssa_s115.xyz;
        precise float4 fxo_tmp_precise_s116 = mad(asfloat(r0.yyyy), fxo_cb_0[(43 + asuint((asfloat(r0.xxxx)).x))].xyzx, asfloat(r1.xyzx));
        uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
        r1.xyz = fxo_tmp_ssa_s117.xyz;
        precise float4 fxo_tmp_precise_s118 = mad(asfloat(r0.wwww), fxo_cb_0[(45 + asuint((asfloat(r0.xxxx)).x))].xxyz, asfloat(r1.xxyz));
        uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
        r0.yzw = fxo_tmp_ssa_s119.yzw;
        precise float4 fxo_tmp_precise_s120 = (asfloat(r0.yzwy) + fxo_cb_0[(46 + asuint((asfloat(r0.xxxx)).x))].xyzx);
        uint4 fxo_tmp_ssa_s121 = asuint((fxo_tmp_precise_s120));
        r2.xyz = fxo_tmp_ssa_s121.xyz;
        g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r2.xyzw).x;
        g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r2.xyzw).y;
        g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r2.xyzw).z;
        g_hitPointUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r2.xyzw).w;
    }
    if (dispatchThreadID.x != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s25 = asuint((asfloat(uint4(g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s26 = asuint((asfloat(uint4(g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u]))));
    float4 fxo_tmp_expr_s28 = asfloat(fxo_tmp_ssa_s26.wwww);
    float4 fxo_tmp_expr_s29 = asfloat(fxo_tmp_ssa_s25.wwww);
    bool4 fxo_tmp_expr_s30 = (fxo_tmp_expr_s28 < fxo_tmp_expr_s29);
    float4 fxo_tmp_expr_s31 = asfloat((fxo_tmp_expr_s30) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s32 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s31).x, asuint(fxo_tmp_expr_s31).x, asuint(fxo_tmp_expr_s31).x, asuint(fxo_tmp_expr_s31).x))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s27.w)) : asfloat(fxo_tmp_ssa_s25)));
    uint4 fxo_tmp_ssa_s33 = asuint((asfloat(uint4(g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s34 = asuint((asfloat(uint4(g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((2u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u]))));
    float4 fxo_tmp_expr_s35 = asfloat(fxo_tmp_ssa_s33.wwww);
    float4 fxo_tmp_expr_s36 = asfloat(fxo_tmp_ssa_s32.wwww);
    bool4 fxo_tmp_expr_s37 = (fxo_tmp_expr_s35 < fxo_tmp_expr_s36);
    float4 fxo_tmp_expr_s38 = asfloat((fxo_tmp_expr_s37) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s39 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s38).x, asuint(fxo_tmp_expr_s38).x, asuint(fxo_tmp_expr_s38).x, asuint(fxo_tmp_expr_s38).x))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s33.x, fxo_tmp_ssa_s33.y, fxo_tmp_ssa_s33.z, fxo_tmp_ssa_s34.w)) : asfloat(fxo_tmp_ssa_s32)));
    uint4 fxo_tmp_ssa_s40 = asuint((asfloat(uint4(g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s41 = asuint((asfloat(uint4(g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((3u).xxxx).x].words[(asuint((12u).xxxx).x >> 2u) + 0u]))));
    float4 fxo_tmp_expr_s42 = asfloat(fxo_tmp_ssa_s40.wwww);
    float4 fxo_tmp_expr_s43 = asfloat(fxo_tmp_ssa_s39.wwww);
    bool4 fxo_tmp_expr_s44 = (fxo_tmp_expr_s42 < fxo_tmp_expr_s43);
    float4 fxo_tmp_expr_s45 = asfloat((fxo_tmp_expr_s44) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s46 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s45).x, asuint(fxo_tmp_expr_s45).x, asuint(fxo_tmp_expr_s45).x, asuint(fxo_tmp_expr_s45).x))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s40.z, fxo_tmp_ssa_s41.w)) : asfloat(fxo_tmp_ssa_s39)));
    g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(fxo_tmp_ssa_s46.xyzw.xyzw).x;
    g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(fxo_tmp_ssa_s46.xyzw.xyzw).y;
    g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(fxo_tmp_ssa_s46.xyzw.xyzw).z;
    g_hitPointUAV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(fxo_tmp_ssa_s46.xyzw.xyzw).w;
    precise float4 fxo_tmp_precise_s47 = (asfloat(fxo_tmp_ssa_s46.xyzx) + (-float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).xyzx));
    uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
    uint4 fxo_tmp_ssa_s49 = asuint(((0.0f).xxxx));
    g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).z, fxo_tmp_ssa_s49.w)).x;
    g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).z, fxo_tmp_ssa_s49.w)).y;
    g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).z, fxo_tmp_ssa_s49.w)).z;
    g_hitPointUAV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).z, fxo_tmp_ssa_s49.w)).w;
    r0.xyz = asuint(fxo_tmp_ssa_s48).xyz;
    r0.w = fxo_tmp_ssa_s49.w;
    r1.xyz = fxo_tmp_ssa_s40.xyz;
    r1.w = fxo_tmp_ssa_s41.w;
    r2.x = asuint(asfloat(((asfloat(fxo_tmp_ssa_s40.wwww) < asfloat(fxo_tmp_ssa_s39.wwww))) ? 0xffffffffu : 0u)).x;
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool UseModernHE)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;
    float4 x0[50];
    float4 x1[10];
    float4 x2[32];
    float4 x3[10];
    float4 x4[32];
    float4 x5[10];
    float4 x6[32];
    float4 x7[10];
    float4 x8[32];
    float4 x9[4];
    float4 fxo_cb_0[62];
    fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_cb_0[1] = float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[2] = float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[3] = float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[4] = float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[5] = float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[6] = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w);
    fxo_cb_0[7] = float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]);
    fxo_cb_0[8] = float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]);
    fxo_cb_0[9] = float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]);
    fxo_cb_0[10] = float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]);
    fxo_cb_0[11] = float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]);
    fxo_cb_0[12] = float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]);
    fxo_cb_0[13] = float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]);
    fxo_cb_0[14] = float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]);
    fxo_cb_0[15] = float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w);
    fxo_cb_0[16] = float4(g_maskRadius, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[17] = float4(g_colors[0].x, g_colors[0].y, g_colors[0].z, g_colors[0].w);
    fxo_cb_0[18] = float4(g_colors[1].x, g_colors[1].y, g_colors[1].z, g_colors[1].w);
    fxo_cb_0[19] = float4(g_colors[2].x, g_colors[2].y, g_colors[2].z, g_colors[2].w);
    fxo_cb_0[20] = float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w);
    fxo_cb_0[21] = float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w);
    fxo_cb_0[22] = float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w);
    fxo_cb_0[23] = float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w);
    fxo_cb_0[24] = float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w);
    fxo_cb_0[25] = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist);
    fxo_cb_0[26] = float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_cb_0[27] = float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]);
    fxo_cb_0[28] = float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]);
    fxo_cb_0[29] = float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]);
    fxo_cb_0[30] = float4(g_partModelInv[0][3][0], g_partModelInv[0][3][1], g_partModelInv[0][3][2], g_partModelInv[0][3][3]);
    fxo_cb_0[31] = float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]);
    fxo_cb_0[32] = float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]);
    fxo_cb_0[33] = float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]);
    fxo_cb_0[34] = float4(g_partModelInv[1][3][0], g_partModelInv[1][3][1], g_partModelInv[1][3][2], g_partModelInv[1][3][3]);
    fxo_cb_0[35] = float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]);
    fxo_cb_0[36] = float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]);
    fxo_cb_0[37] = float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]);
    fxo_cb_0[38] = float4(g_partModelInv[2][3][0], g_partModelInv[2][3][1], g_partModelInv[2][3][2], g_partModelInv[2][3][3]);
    fxo_cb_0[39] = float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]);
    fxo_cb_0[40] = float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]);
    fxo_cb_0[41] = float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]);
    fxo_cb_0[42] = float4(g_partModelInv[3][3][0], g_partModelInv[3][3][1], g_partModelInv[3][3][2], g_partModelInv[3][3][3]);
    fxo_cb_0[43] = float4(g_partModel[0][0][0], g_partModel[0][0][1], g_partModel[0][0][2], g_partModel[0][0][3]);
    fxo_cb_0[44] = float4(g_partModel[0][1][0], g_partModel[0][1][1], g_partModel[0][1][2], g_partModel[0][1][3]);
    fxo_cb_0[45] = float4(g_partModel[0][2][0], g_partModel[0][2][1], g_partModel[0][2][2], g_partModel[0][2][3]);
    fxo_cb_0[46] = float4(g_partModel[0][3][0], g_partModel[0][3][1], g_partModel[0][3][2], g_partModel[0][3][3]);
    fxo_cb_0[47] = float4(g_partModel[1][0][0], g_partModel[1][0][1], g_partModel[1][0][2], g_partModel[1][0][3]);
    fxo_cb_0[48] = float4(g_partModel[1][1][0], g_partModel[1][1][1], g_partModel[1][1][2], g_partModel[1][1][3]);
    fxo_cb_0[49] = float4(g_partModel[1][2][0], g_partModel[1][2][1], g_partModel[1][2][2], g_partModel[1][2][3]);
    fxo_cb_0[50] = float4(g_partModel[1][3][0], g_partModel[1][3][1], g_partModel[1][3][2], g_partModel[1][3][3]);
    fxo_cb_0[51] = float4(g_partModel[2][0][0], g_partModel[2][0][1], g_partModel[2][0][2], g_partModel[2][0][3]);
    fxo_cb_0[52] = float4(g_partModel[2][1][0], g_partModel[2][1][1], g_partModel[2][1][2], g_partModel[2][1][3]);
    fxo_cb_0[53] = float4(g_partModel[2][2][0], g_partModel[2][2][1], g_partModel[2][2][2], g_partModel[2][2][3]);
    fxo_cb_0[54] = float4(g_partModel[2][3][0], g_partModel[2][3][1], g_partModel[2][3][2], g_partModel[2][3][3]);
    fxo_cb_0[55] = float4(g_partModel[3][0][0], g_partModel[3][0][1], g_partModel[3][0][2], g_partModel[3][0][3]);
    fxo_cb_0[56] = float4(g_partModel[3][1][0], g_partModel[3][1][1], g_partModel[3][1][2], g_partModel[3][1][3]);
    fxo_cb_0[57] = float4(g_partModel[3][2][0], g_partModel[3][2][1], g_partModel[3][2][2], g_partModel[3][2][3]);
    fxo_cb_0[58] = float4(g_partModel[3][3][0], g_partModel[3][3][1], g_partModel[3][3][2], g_partModel[3][3][3]);
    fxo_cb_0[59] = float4(asfloat(g_currentPartID), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[60] = float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w);
    fxo_cb_0[61] = float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w);

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint(uint4(dispatchThreadID, 0u).yyyy) & ~(((0xffffffffu >> ((32u - min(asuint((31u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((31u).xxxx), 32u) != 0u))) << (asuint((1u).xxxx) & 31u))) | ((asuint(uint4(dispatchThreadID, 0u).xxxx) << (asuint((1u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((31u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((31u).xxxx), 32u) != 0u))) << (asuint((1u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((float4(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))));
    uint4 fxo_tmp_ssa_s3 = asuint((float4(uint4(dispatchThreadID, 0u).yyyy)));
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y)) >= float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxxy)) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = fxo_tmp_ssa_s3.y;
    r1.z = (asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)) | asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z))).z;
    r1.w = fxo_tmp_ssa_s4.w;
    if (asuint((r1.zzzz).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s5 = uint4(dispatchThreadID, 0u).yyyy;
    uint4 fxo_tmp_ssa_s6 = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(uint4(r0.x, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.y)).xy]))).yzxw));
    r0.y = fxo_tmp_ssa_s5.y;
    r1.z = fxo_tmp_ssa_s6.z;
    r1.w = ((r1.zzzz & (255u).xxxx)).w;
    uint4 fxo_tmp_ssa_s7 = asuint((float4(r1.wwww)));
    precise float4 fxo_tmp_precise_s8 = (asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)) * (0.003921569f).xxxx);
    uint4 fxo_tmp_ssa_s9 = asuint((fxo_tmp_precise_s8));
    uint4 fxo_tmp_ssa_s10 = ((uint4)((asuint(uint4(r1.z, r1.z, r1.z, r1.z)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
    uint4 fxo_tmp_ssa_s11 = asuint((float4(uint4(fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x))));
    precise float4 fxo_tmp_precise_s12 = (asfloat(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.y, fxo_tmp_ssa_s11.x)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.0f));
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    r1.w = fxo_tmp_ssa_s7.w;
    r2.x = asuint(fxo_tmp_ssa_s9).x;
    r2.yz = asuint(fxo_tmp_ssa_s13).yz;
    r3.xy = fxo_tmp_ssa_s11.xy;
    r1.z = (r1.zzzz >> ((24u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s14 = asuint((float4(r1.zzzz)));
    float4 fxo_tmp_expr_s15 = asfloat(r2.xyzx);
    bool4 fxo_tmp_expr_s16 = (float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < fxo_tmp_expr_s15);
    float4 fxo_tmp_expr_s17 = asfloat((fxo_tmp_expr_s16) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s18 = asuint(fxo_tmp_expr_s17);
    bool4 fxo_tmp_expr_s19 = (float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < asfloat(r2.xyzx));
    float4 fxo_tmp_expr_s20 = asfloat((fxo_tmp_expr_s19) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s21 = uint4(fxo_tmp_expr_s18.y, fxo_tmp_expr_s18.y, fxo_tmp_expr_s18.y, fxo_tmp_expr_s18.y);
    uint4 fxo_tmp_expr_s22 = uint4(fxo_tmp_expr_s18.x, fxo_tmp_expr_s18.x, fxo_tmp_expr_s18.x, fxo_tmp_expr_s18.x);
    uint4 fxo_tmp_expr_s23 = (asuint(fxo_tmp_expr_s21) | asuint(fxo_tmp_expr_s22));
    uint fxo_tmp_expr_s24 = fxo_tmp_ssa_s14.z;
    uint4 fxo_tmp_expr_s25 = uint4(fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24);
    bool4 fxo_tmp_expr_s26 = (asfloat(fxo_tmp_expr_s25) < (0.0025499999f).xxxx);
    float4 fxo_tmp_expr_s27 = asfloat((fxo_tmp_expr_s26) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s28 = asuint(fxo_tmp_expr_s20);
    uint4 fxo_tmp_expr_s29 = uint4(fxo_tmp_expr_s28.z, fxo_tmp_expr_s28.z, fxo_tmp_expr_s28.z, fxo_tmp_expr_s28.z);
    uint4 fxo_tmp_expr_s30 = uint4(fxo_tmp_expr_s23.x, fxo_tmp_expr_s23.x, fxo_tmp_expr_s23.x, fxo_tmp_expr_s23.x);
    uint4 fxo_tmp_expr_s31 = (asuint(fxo_tmp_expr_s29) | asuint(fxo_tmp_expr_s30));
    uint4 fxo_tmp_ssa_s32 = ((uint4)((asuint(uint4(asuint(fxo_tmp_expr_s27).w, asuint(fxo_tmp_expr_s27).w, asuint(fxo_tmp_expr_s27).w, asuint(fxo_tmp_expr_s27).w)) | asuint(uint4(fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x)))));
    uint4 fxo_tmp_ssa_s33 = asuint(asfloat(((float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < asfloat(r2.xyzx))) ? 0xffffffffu : 0u));
    r1.z = fxo_tmp_ssa_s14.z;
    r1.w = fxo_tmp_ssa_s32.w;
    r2.x = (asuint(uint4(asuint(fxo_tmp_expr_s20).z, asuint(fxo_tmp_expr_s20).z, asuint(fxo_tmp_expr_s20).z, asuint(fxo_tmp_expr_s20).z)) | asuint(uint4(fxo_tmp_expr_s23.x, fxo_tmp_expr_s23.x, fxo_tmp_expr_s23.x, fxo_tmp_expr_s23.x))).x;
    r2.yz = fxo_tmp_ssa_s33.yz;
    if (asuint((r1.wwww).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s34 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s35 = asuint((g_armorDepthSRV.Load(asint(uint4(r0.x, r0.y, fxo_tmp_ssa_s34.z, fxo_tmp_ssa_s34.w)).xyz).yzxw));
    precise float4 fxo_tmp_expr_s36 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    precise float4 fxo_tmp_precise_s37 = ((-fxo_tmp_expr_s36.xxxx) + fxo_tmp_expr_s36.zzzz);
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_ssa_s35.z, fxo_tmp_ssa_s35.z, fxo_tmp_ssa_s35.z, fxo_tmp_ssa_s35.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s38).w, asuint(fxo_tmp_ssa_s38).w, asuint(fxo_tmp_ssa_s38).w, asuint(fxo_tmp_ssa_s38).w)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    precise float4 fxo_tmp_precise_s41 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).z)));
    uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
    precise float4 fxo_tmp_precise_s43 = mad(asfloat(r1.xyxx), float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).zwzz, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
    uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
    precise float4 fxo_tmp_precise_s45 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).z)));
    uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
    precise float4 fxo_tmp_precise_s47 = (asfloat(uint4(asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).y)) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).x)), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s47);
    precise float4 fxo_tmp_precise_s49 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s48);
    precise float4 fxo_tmp_precise_s50 = (fxo_tmp_precise_s49 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_tmp_precise_s51 = (fxo_tmp_precise_s50.xyxz / fxo_tmp_precise_s50.wwww);
    uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));
    precise float4 fxo_tmp_precise_s53 = (asfloat(uint4(asuint(fxo_tmp_ssa_s52).x, asuint(fxo_tmp_ssa_s52).y, asuint(fxo_tmp_ssa_s52).x, asuint(fxo_tmp_ssa_s52).w)) + (-float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).xyxz));
    uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
    uint4 fxo_tmp_expr_s55 = asuint(fxo_tmp_ssa_s54);
    uint4 fxo_tmp_expr_s56 = uint4(fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.y, fxo_tmp_expr_s55.w, fxo_tmp_expr_s55.x);
    float4 fxo_tmp_expr_s57 = asfloat(fxo_tmp_expr_s56);
    float4 fxo_tmp_expr_s58 = dot(fxo_tmp_expr_s57.xyz, fxo_tmp_expr_s57.xyz).xxxx;
    uint4 fxo_tmp_ssa_s59 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s58).z, asuint(fxo_tmp_expr_s58).z, asuint(fxo_tmp_expr_s58).z, asuint(fxo_tmp_expr_s58).z)))));
    precise float4 fxo_tmp_precise_s60 = (asfloat(uint4(fxo_tmp_ssa_s59.z, fxo_tmp_ssa_s59.z, fxo_tmp_ssa_s59.z, fxo_tmp_ssa_s59.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).w)));
    uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
    r0.z = fxo_tmp_ssa_s59.z;
    r0.w = asuint(fxo_tmp_ssa_s38).w;
    r1.xy = asuint(fxo_tmp_ssa_s61).xy;
    r1.w = asuint(fxo_tmp_ssa_s61).w;
    r2.xyzw = asuint(fxo_tmp_precise_s50).xyzw;
    x0[40].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[41].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[42].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[43].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[44].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[45].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[46].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[47].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[48].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[49].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    uint4 fxo_tmp_ssa_s62 = (asint(((0u - asuint(float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx))));
    r0.z = fxo_tmp_ssa_s62.z;
    if (asuint((r0.zzzz).x) != 0u) {
        precise float4 fxo_tmp_precise_s492 = (asfloat(r1.yyyy) * float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]).xyzx);
        uint4 fxo_tmp_ssa_s493 = asuint((fxo_tmp_precise_s492));
        r2.xyz = fxo_tmp_ssa_s493.xyz;
        precise float4 fxo_tmp_precise_s494 = mad(asfloat(r1.xxxx), float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s495 = asuint((fxo_tmp_precise_s494));
        r2.xyz = fxo_tmp_ssa_s495.xyz;
        precise float4 fxo_tmp_precise_s496 = mad(asfloat(r1.wwww), float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s497 = asuint((fxo_tmp_precise_s496));
        r2.xyz = fxo_tmp_ssa_s497.xyz;
        r3.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((0u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_tmp_precise_s498 = (asfloat(r0.wwww) * asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s499 = asuint((fxo_tmp_precise_s498));
        r2.xyz = fxo_tmp_ssa_s499.xyz;
        r4.xyz = asuint(((1.0f / asfloat(r2.xyzx)))).xyz;
        r0.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_tmp_precise_s500 = (asfloat(r0.wwww) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s501 = asuint((fxo_tmp_precise_s500));
        r4.xyz = fxo_tmp_ssa_s501.xyz;
        r0.w = (asuint(float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.z = (asint((r0.zzzz + r0.wwww))).z;
        r0.z = (asint((r0.zzzz + (4294967295u).xxxx))).z;
        x2[0].x = (asfloat(r0.wwww)).x;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r0.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r0.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r0.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r0.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_tmp_precise_s502 = ((-asfloat(r3.xyzx)) + asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s503 = asuint((fxo_tmp_precise_s502));
        r5.xyz = fxo_tmp_ssa_s503.xyz;
        precise float4 fxo_tmp_precise_s504 = (asfloat(r4.xyzx) * asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s505 = asuint((fxo_tmp_precise_s504));
        r5.xyz = fxo_tmp_ssa_s505.xyz;
        precise float4 fxo_tmp_precise_s506 = ((-asfloat(r3.xyzx)) + asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s507 = asuint((fxo_tmp_precise_s506));
        r6.xyz = fxo_tmp_ssa_s507.xyz;
        precise float4 fxo_tmp_precise_s508 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s509 = asuint((fxo_tmp_precise_s508));
        r6.xyz = fxo_tmp_ssa_s509.xyz;
        r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r2.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
        r2.w = asuint((max(asfloat(r7.zzzz), asfloat(r2.wwww)))).w;
        r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r3.w = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).w;
        r3.w = asuint((min(asfloat(r5.zzzz), asfloat(r3.wwww)))).w;
        r4.w = asuint((asfloat((((0.0f).xxxx < asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
        r2.w = asuint((asfloat(((asfloat(r3.wwww) >= asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
        r2.w = ((r2.wwww & r4.wwww)).w;
        if (asuint((r2.wwww).x) != 0u) {
            r2.w = asuint((asfloat(((asuint(r0.wwww) >= asuint(r0.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((r2.wwww).x) != 0u) {
                r2.w = (asint((r5.wwww + asuint(float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx)))).w;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                r2.w = asuint((asfloat(uint4(g_allTriangles[asuint(r2.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r2.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).w;
                r5.z = r7.wwww.z;
                r5.xy = r8.zwzz.xy;
                precise float4 fxo_tmp_precise_s510 = ((-asfloat(r7.yzxy)) + asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s511 = asuint((fxo_tmp_precise_s510));
                r5.xyz = fxo_tmp_ssa_s511.xyz;
                r8.z = r9.xxxx.z;
                precise float4 fxo_tmp_precise_s512 = ((-asfloat(r7.xyzx)) + asfloat(r8.xyzx));
                uint4 fxo_tmp_ssa_s513 = asuint((fxo_tmp_precise_s512));
                r6.xyz = fxo_tmp_ssa_s513.xyz;
                precise float4 fxo_tmp_precise_s514 = (asfloat(r2.zxyz) * asfloat(r6.yzxy));
                uint4 fxo_tmp_ssa_s515 = asuint((fxo_tmp_precise_s514));
                r8.xyz = fxo_tmp_ssa_s515.xyz;
                precise float4 fxo_tmp_precise_s516 = mad(asfloat(r2.yzxy), asfloat(r6.zxyz), (-asfloat(r8.xyzx)));
                uint4 fxo_tmp_ssa_s517 = asuint((fxo_tmp_precise_s516));
                r8.xyz = fxo_tmp_ssa_s517.xyz;
                r3.w = asuint((dot(asfloat(r5.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                r4.w = asuint((asfloat(((abs(asfloat(r3.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                r3.w = asuint(((1.0f / asfloat(r3.wwww)))).w;
                precise float4 fxo_tmp_precise_s518 = (asfloat(r3.zxyz) + (-asfloat(r7.zxyz)));
                uint4 fxo_tmp_ssa_s519 = asuint((fxo_tmp_precise_s518));
                r7.xyz = fxo_tmp_ssa_s519.xyz;
                r7.w = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                precise float4 fxo_tmp_precise_s520 = (asfloat(r3.wwww) * asfloat(r7.wwww));
                uint4 fxo_tmp_ssa_s521 = asuint((fxo_tmp_precise_s520));
                r8.x = fxo_tmp_ssa_s521.x;
                r8.y = asuint((asfloat(((asfloat(r8.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                r8.x = asuint((asfloat((((1.0f).xxxx < asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
                r8.x = ((uint4)((asuint(r8.xxxx) | asuint(r8.yyyy)))).x;
                precise float4 fxo_tmp_precise_s522 = (asfloat(r5.xxyz) * asfloat(r7.xxyz));
                uint4 fxo_tmp_ssa_s523 = asuint((fxo_tmp_precise_s522));
                r8.yzw = fxo_tmp_ssa_s523.yzw;
                precise float4 fxo_tmp_precise_s524 = mad(asfloat(r7.zxyz), asfloat(r5.yzxy), (-asfloat(r8.yzwy)));
                uint4 fxo_tmp_ssa_s525 = asuint((fxo_tmp_precise_s524));
                r5.xyz = fxo_tmp_ssa_s525.xyz;
                r7.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s526 = (asfloat(r3.wwww) * asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s527 = asuint((fxo_tmp_precise_s526));
                r7.x = fxo_tmp_ssa_s527.x;
                r7.y = asuint((asfloat(((asfloat(r7.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_tmp_precise_s528 = mad(asfloat(r7.wwww), asfloat(r3.wwww), asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s529 = asuint((fxo_tmp_precise_s528));
                r7.x = fxo_tmp_ssa_s529.x;
                r7.x = asuint((asfloat((((1.0f).xxxx < asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).x;
                r7.x = ((uint4)((asuint(r7.xxxx) | asuint(r7.yyyy)))).x;
                r5.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s530 = (asfloat(r3.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s531 = asuint((fxo_tmp_precise_s530));
                r5.y = fxo_tmp_ssa_s531.y;
                r5.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
                r3.w = ((uint4)((asuint(r8.xxxx) | asuint(r7.xxxx)))).w;
                r5.xy = asuint((asuint(asfloat(r3.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.yzyy))).xy;
                r7.yz = asuint((asuint(asfloat(r4.wwww)) != 0u ? asfloat(r5.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r3.w = asuint((dot(asfloat(r9.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                r7.w = asuint((abs(asfloat(r3.wwww)))).w;
                r2.w = asuint((float4(asint(r2.wwww)))).w;
                precise float4 fxo_tmp_precise_s532 = (asfloat(r2.wwww) + (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s533 = asuint((fxo_tmp_precise_s532));
                r7.x = fxo_tmp_ssa_s533.x;
                r5.xyz = asuint((asuint(asfloat(r7.zzzz)) != 0u ? asfloat(r7.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x1[0].xyz = (asfloat(r5.xyzx)).xyz;
                r2.w = ((r7.zzzz & (1u).xxxx)).w;
                r3.w = asuint(((0.0f).xxxx)).w;
            }
            else {
                r4.w = (asint((r0.wwww + r5.wwww))).w;
                x2[0].x = (asfloat(r4.wwww)).x;
                r4.w = (asint((r0.wwww + r6.wwww))).w;
                x2[1].x = (asfloat(r4.wwww)).x;
                r2.w = asuint(((0.0f).xxxx)).w;
                r3.w = asuint(((asfloat(2u)).xxxx)).w;
            }
        }
        else {
            r2.w = asuint(((0.0f).xxxx)).w;
            r3.w = asuint(((0.0f).xxxx)).w;
        }
        r4.w = r2.wwww.w;
        r5.x = r3.wwww.x;
        while (true) {
            r5.y = asuint((asfloat(((asuint((0u).xxxx) >= asuint(r5.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((r5.yyyy).x) != 0u) {
                break;
            }
            r5.y = (asint((r5.xxxx + (4294967295u).xxxx))).y;
            r5.z = asuint((x2[asuint((asfloat(r5.yyyy)).x)].xxxx)).z;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_tmp_precise_s534 = ((-asfloat(r3.xyzx)) + asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s535 = asuint((fxo_tmp_precise_s534));
            r6.xyz = fxo_tmp_ssa_s535.xyz;
            precise float4 fxo_tmp_precise_s536 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s537 = asuint((fxo_tmp_precise_s536));
            r6.xyz = fxo_tmp_ssa_s537.xyz;
            precise float4 fxo_tmp_precise_s538 = ((-asfloat(r3.xyzx)) + asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s539 = asuint((fxo_tmp_precise_s538));
            r7.xyz = fxo_tmp_ssa_s539.xyz;
            precise float4 fxo_tmp_precise_s540 = (asfloat(r4.xyzx) * asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s541 = asuint((fxo_tmp_precise_s540));
            r7.xyz = fxo_tmp_ssa_s541.xyz;
            r8.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r5.w = asuint((max(asfloat(r8.yyyy), asfloat(r8.xxxx)))).w;
            r5.w = asuint((max(asfloat(r8.zzzz), asfloat(r5.wwww)))).w;
            r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r6.x = asuint((min(asfloat(r6.yyyy), asfloat(r6.xxxx)))).x;
            r6.x = asuint((min(asfloat(r6.zzzz), asfloat(r6.xxxx)))).x;
            r6.y = asuint((asfloat((((0.0f).xxxx < asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
            r5.w = asuint((asfloat(((asfloat(r6.xxxx) >= asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
            r5.w = ((r5.wwww & r6.yyyy)).w;
            if (asuint((r5.wwww).x) != 0u) {
                r5.z = asuint((asfloat(((asuint(r5.zzzz) >= asuint(r0.zzzz))) ? 0xffffffffu : 0u))).z;
                if (asuint((r5.zzzz).x) != 0u) {
                    r5.z = (asint((r6.wwww + asuint(float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx)))).z;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = r8.wwww.z;
                    r6.xy = r9.zwzz.xy;
                    precise float4 fxo_tmp_precise_s542 = ((-asfloat(r8.yzxy)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s543 = asuint((fxo_tmp_precise_s542));
                    r6.xyz = fxo_tmp_ssa_s543.xyz;
                    r9.z = r10.xxxx.z;
                    precise float4 fxo_tmp_precise_s544 = ((-asfloat(r8.xyzx)) + asfloat(r9.xyzx));
                    uint4 fxo_tmp_ssa_s545 = asuint((fxo_tmp_precise_s544));
                    r7.xyz = fxo_tmp_ssa_s545.xyz;
                    precise float4 fxo_tmp_precise_s546 = (asfloat(r2.zxyz) * asfloat(r7.yzxy));
                    uint4 fxo_tmp_ssa_s547 = asuint((fxo_tmp_precise_s546));
                    r9.xyz = fxo_tmp_ssa_s547.xyz;
                    precise float4 fxo_tmp_precise_s548 = mad(asfloat(r2.yzxy), asfloat(r7.zxyz), (-asfloat(r9.xyzx)));
                    uint4 fxo_tmp_ssa_s549 = asuint((fxo_tmp_precise_s548));
                    r9.xyz = fxo_tmp_ssa_s549.xyz;
                    r5.w = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r9.xyzx).xyz).xxxx)).w;
                    r8.w = asuint((asfloat(((abs(asfloat(r5.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r5.w = asuint(((1.0f / asfloat(r5.wwww)))).w;
                    precise float4 fxo_tmp_precise_s550 = (asfloat(r3.zxyz) + (-asfloat(r8.zxyz)));
                    uint4 fxo_tmp_ssa_s551 = asuint((fxo_tmp_precise_s550));
                    r8.xyz = fxo_tmp_ssa_s551.xyz;
                    r9.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r9.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s552 = (asfloat(r5.wwww) * asfloat(r9.xxxx));
                    uint4 fxo_tmp_ssa_s553 = asuint((fxo_tmp_precise_s552));
                    r9.y = fxo_tmp_ssa_s553.y;
                    r9.z = asuint((asfloat(((asfloat(r9.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                    r9.y = asuint((asfloat((((1.0f).xxxx < asfloat(r9.yyyy))) ? 0xffffffffu : 0u))).y;
                    r9.y = ((uint4)((asuint(r9.yyyy) | asuint(r9.zzzz)))).y;
                    precise float4 fxo_tmp_precise_s554 = (asfloat(r6.xyzx) * asfloat(r8.xyzx));
                    uint4 fxo_tmp_ssa_s555 = asuint((fxo_tmp_precise_s554));
                    r11.xyz = fxo_tmp_ssa_s555.xyz;
                    precise float4 fxo_tmp_precise_s556 = mad(asfloat(r8.zxyz), asfloat(r6.yzxy), (-asfloat(r11.xyzx)));
                    uint4 fxo_tmp_ssa_s557 = asuint((fxo_tmp_precise_s556));
                    r6.xyz = fxo_tmp_ssa_s557.xyz;
                    r8.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s558 = (asfloat(r5.wwww) * asfloat(r8.xxxx));
                    uint4 fxo_tmp_ssa_s559 = asuint((fxo_tmp_precise_s558));
                    r8.x = fxo_tmp_ssa_s559.x;
                    r8.y = asuint((asfloat(((asfloat(r8.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_tmp_precise_s560 = mad(asfloat(r9.xxxx), asfloat(r5.wwww), asfloat(r8.xxxx));
                    uint4 fxo_tmp_ssa_s561 = asuint((fxo_tmp_precise_s560));
                    r8.x = fxo_tmp_ssa_s561.x;
                    r8.x = asuint((asfloat((((1.0f).xxxx < asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
                    r8.x = ((uint4)((asuint(r8.xxxx) | asuint(r8.yyyy)))).x;
                    r6.x = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s562 = (asfloat(r5.wwww) * asfloat(r6.xxxx));
                    uint4 fxo_tmp_ssa_s563 = asuint((fxo_tmp_precise_s562));
                    r6.y = fxo_tmp_ssa_s563.y;
                    r6.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r6.yyyy))) ? 0xffffffffu : 0u))).z;
                    r5.w = ((uint4)((asuint(r9.yyyy) | asuint(r8.xxxx)))).w;
                    r6.xy = asuint((asuint(asfloat(r5.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r6.yzyy))).xy;
                    r8.yz = asuint((asuint(asfloat(r8.wwww)) != 0u ? asfloat(r6.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((r8.zzzz).x) != 0u) {
                        r5.z = asuint((asfloat(uint4(g_allTriangles[asuint(r5.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).z;
                        r5.w = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                        r8.w = asuint((abs(asfloat(r5.wwww)))).w;
                        r5.w = (asint((r4.wwww + (1u).xxxx))).w;
                        r5.z = asuint((float4(asint(r5.zzzz)))).z;
                        precise float4 fxo_tmp_precise_s564 = (asfloat(r5.zzzz) + (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s565 = asuint((fxo_tmp_precise_s564));
                        r8.x = fxo_tmp_ssa_s565.x;
                        x1[asuint((asfloat(r4.wwww)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.z = asuint((asfloat(((asint(r5.wwww) == asint((10u).xxxx))) ? 0xffffffffu : 0u))).z;
                        if (asuint((r5.zzzz).x) != 0u) {
                            r4.w = asuint(((asfloat(10u)).xxxx)).w;
                            break;
                        }
                        r4.w = r5.wwww.w;
                    }
                    r5.x = r5.yyyy.x;
                }
                else {
                    r5.z = asuint((asfloat(((asuint(r5.yyyy) < asuint((31u).xxxx))) ? 0xffffffffu : 0u))).z;
                    if (asuint((r5.zzzz).x) != 0u) {
                        r5.z = (asint((r0.wwww + r6.wwww))).z;
                        x2[asuint((asfloat(r5.yyyy)).x)].x = (asfloat(r5.zzzz)).x;
                        r5.z = (asint((r5.xxxx + (1u).xxxx))).z;
                        r5.w = (asint((r0.wwww + r7.wwww))).w;
                        x2[asuint((asfloat(r5.xxxx)).x)].x = (asfloat(r5.wwww)).x;
                        r5.x = r5.zzzz.x;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r5.x = r5.yyyy.x;
            }
        }
    }
    else {
        r4.w = asuint(((0.0f).xxxx)).w;
    }
    uint4 fxo_tmp_ssa_s63 = asuint((x1[0].xyzx));
    uint4 fxo_tmp_ssa_s64 = asuint((x1[1].xyzx));
    uint4 fxo_tmp_ssa_s65 = asuint((x1[2].xyzx));
    uint4 fxo_tmp_ssa_s66 = asuint((x1[3].xyzx));
    uint4 fxo_tmp_ssa_s67 = asuint((x1[4].xyzx));
    uint4 fxo_tmp_ssa_s68 = asuint((x1[5].xyzx));
    uint4 fxo_tmp_ssa_s69 = asuint((x1[6].xyzx));
    uint4 fxo_tmp_ssa_s70 = asuint((x1[7].xyzx));
    uint4 fxo_tmp_ssa_s71 = asuint((x1[8].xyzx));
    uint4 fxo_tmp_ssa_s72 = asuint((x1[9].xyzx));
    uint4 fxo_tmp_ssa_s73 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s71.y, fxo_tmp_ssa_s71.y, fxo_tmp_ssa_s71.y, fxo_tmp_ssa_s71.y)) < asfloat(uint4(fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s74 = (asuint(asfloat(uint4(fxo_tmp_ssa_s73.z, fxo_tmp_ssa_s73.z, fxo_tmp_ssa_s73.z, fxo_tmp_ssa_s73.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.z, fxo_tmp_ssa_s63.x)) : asfloat(uint4(fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.y, fxo_tmp_ssa_s71.z, fxo_tmp_ssa_s71.x));
    float4 fxo_tmp_swap_second_s75 = (asuint(asfloat(uint4(fxo_tmp_ssa_s73.z, fxo_tmp_ssa_s73.z, fxo_tmp_ssa_s73.z, fxo_tmp_ssa_s73.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s71.x, fxo_tmp_ssa_s71.y, fxo_tmp_ssa_s71.z, fxo_tmp_ssa_s71.x)) : asfloat(uint4(fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.z, fxo_tmp_ssa_s63.x));
    uint4 fxo_tmp_ssa_s76 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.y)) < asfloat(uint4(fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s77 = (asuint(asfloat(uint4(fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s64.x, fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.z, fxo_tmp_ssa_s64.x)) : asfloat(uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.z, fxo_tmp_ssa_s72.x));
    float4 fxo_tmp_swap_second_s78 = (asuint(asfloat(uint4(fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.z, fxo_tmp_ssa_s72.x)) : asfloat(uint4(fxo_tmp_ssa_s64.x, fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.z, fxo_tmp_ssa_s64.x));
    uint4 fxo_tmp_ssa_s79 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.y)) < asfloat(uint4(fxo_tmp_ssa_s65.y, fxo_tmp_ssa_s65.y, fxo_tmp_ssa_s65.y, fxo_tmp_ssa_s65.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s80 = (asuint(asfloat(uint4(fxo_tmp_ssa_s79.z, fxo_tmp_ssa_s79.z, fxo_tmp_ssa_s79.z, fxo_tmp_ssa_s79.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s65.x, fxo_tmp_ssa_s65.y, fxo_tmp_ssa_s65.z, fxo_tmp_ssa_s65.x)) : asfloat(uint4(fxo_tmp_ssa_s70.x, fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.z, fxo_tmp_ssa_s70.x));
    float4 fxo_tmp_swap_second_s81 = (asuint(asfloat(uint4(fxo_tmp_ssa_s79.z, fxo_tmp_ssa_s79.z, fxo_tmp_ssa_s79.z, fxo_tmp_ssa_s79.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s70.x, fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.z, fxo_tmp_ssa_s70.x)) : asfloat(uint4(fxo_tmp_ssa_s65.x, fxo_tmp_ssa_s65.y, fxo_tmp_ssa_s65.z, fxo_tmp_ssa_s65.x));
    uint4 fxo_tmp_ssa_s82 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y)) < asfloat(uint4(fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s83 = (asuint(asfloat(uint4(fxo_tmp_ssa_s82.z, fxo_tmp_ssa_s82.z, fxo_tmp_ssa_s82.z, fxo_tmp_ssa_s82.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s66.x, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.z, fxo_tmp_ssa_s66.x)) : asfloat(uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.x));
    float4 fxo_tmp_swap_second_s84 = (asuint(asfloat(uint4(fxo_tmp_ssa_s82.z, fxo_tmp_ssa_s82.z, fxo_tmp_ssa_s82.z, fxo_tmp_ssa_s82.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.x)) : asfloat(uint4(fxo_tmp_ssa_s66.x, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.z, fxo_tmp_ssa_s66.x));
    uint4 fxo_tmp_ssa_s85 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.y)) < asfloat(uint4(fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s86 = (asuint(asfloat(uint4(fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s67.x, fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.z, fxo_tmp_ssa_s67.x)) : asfloat(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.z, fxo_tmp_ssa_s69.x));
    float4 fxo_tmp_swap_second_s87 = (asuint(asfloat(uint4(fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.z, fxo_tmp_ssa_s69.x)) : asfloat(uint4(fxo_tmp_ssa_s67.x, fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.z, fxo_tmp_ssa_s67.x));
    uint4 fxo_tmp_ssa_s88 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s81)).y, asuint((fxo_tmp_swap_second_s81)).y, asuint((fxo_tmp_swap_second_s81)).y, asuint((fxo_tmp_swap_second_s81)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s75)).y, asuint((fxo_tmp_swap_second_s75)).y, asuint((fxo_tmp_swap_second_s75)).y, asuint((fxo_tmp_swap_second_s75)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s89 = (asuint(asfloat(uint4(fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s75)).x, asuint((fxo_tmp_swap_second_s75)).y, asuint((fxo_tmp_swap_second_s75)).z, asuint((fxo_tmp_swap_second_s75)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s81)).x, asuint((fxo_tmp_swap_second_s81)).y, asuint((fxo_tmp_swap_second_s81)).z, asuint((fxo_tmp_swap_second_s81)).x));
    float4 fxo_tmp_swap_second_s90 = (asuint(asfloat(uint4(fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s81)).x, asuint((fxo_tmp_swap_second_s81)).y, asuint((fxo_tmp_swap_second_s81)).z, asuint((fxo_tmp_swap_second_s81)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s75)).x, asuint((fxo_tmp_swap_second_s75)).y, asuint((fxo_tmp_swap_second_s75)).z, asuint((fxo_tmp_swap_second_s75)).x));
    uint4 fxo_tmp_ssa_s91 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s87)).y, asuint((fxo_tmp_swap_second_s87)).y, asuint((fxo_tmp_swap_second_s87)).y, asuint((fxo_tmp_swap_second_s87)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s78)).y, asuint((fxo_tmp_swap_second_s78)).y, asuint((fxo_tmp_swap_second_s78)).y, asuint((fxo_tmp_swap_second_s78)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s92 = (asuint(asfloat(uint4(fxo_tmp_ssa_s91.z, fxo_tmp_ssa_s91.z, fxo_tmp_ssa_s91.z, fxo_tmp_ssa_s91.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s78)).x, asuint((fxo_tmp_swap_second_s78)).y, asuint((fxo_tmp_swap_second_s78)).z, asuint((fxo_tmp_swap_second_s78)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s87)).x, asuint((fxo_tmp_swap_second_s87)).y, asuint((fxo_tmp_swap_second_s87)).z, asuint((fxo_tmp_swap_second_s87)).x));
    float4 fxo_tmp_swap_second_s93 = (asuint(asfloat(uint4(fxo_tmp_ssa_s91.z, fxo_tmp_ssa_s91.z, fxo_tmp_ssa_s91.z, fxo_tmp_ssa_s91.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s87)).x, asuint((fxo_tmp_swap_second_s87)).y, asuint((fxo_tmp_swap_second_s87)).z, asuint((fxo_tmp_swap_second_s87)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s78)).x, asuint((fxo_tmp_swap_second_s78)).y, asuint((fxo_tmp_swap_second_s78)).z, asuint((fxo_tmp_swap_second_s78)).x));
    uint4 fxo_tmp_ssa_s94 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s74)).y, asuint((fxo_tmp_swap_first_s74)).y, asuint((fxo_tmp_swap_first_s74)).y, asuint((fxo_tmp_swap_first_s74)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s83)).y, asuint((fxo_tmp_swap_first_s83)).y, asuint((fxo_tmp_swap_first_s83)).y, asuint((fxo_tmp_swap_first_s83)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s95 = (asuint(asfloat(uint4(fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s83)).x, asuint((fxo_tmp_swap_first_s83)).y, asuint((fxo_tmp_swap_first_s83)).z, asuint((fxo_tmp_swap_first_s83)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s74)).x, asuint((fxo_tmp_swap_first_s74)).y, asuint((fxo_tmp_swap_first_s74)).z, asuint((fxo_tmp_swap_first_s74)).x));
    float4 fxo_tmp_swap_second_s96 = (asuint(asfloat(uint4(fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s74)).x, asuint((fxo_tmp_swap_first_s74)).y, asuint((fxo_tmp_swap_first_s74)).z, asuint((fxo_tmp_swap_first_s74)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s83)).x, asuint((fxo_tmp_swap_first_s83)).y, asuint((fxo_tmp_swap_first_s83)).z, asuint((fxo_tmp_swap_first_s83)).x));
    uint4 fxo_tmp_ssa_s97 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s77)).y, asuint((fxo_tmp_swap_first_s77)).y, asuint((fxo_tmp_swap_first_s77)).y, asuint((fxo_tmp_swap_first_s77)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s80)).y, asuint((fxo_tmp_swap_first_s80)).y, asuint((fxo_tmp_swap_first_s80)).y, asuint((fxo_tmp_swap_first_s80)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s98 = (asuint(asfloat(uint4(fxo_tmp_ssa_s97.z, fxo_tmp_ssa_s97.z, fxo_tmp_ssa_s97.z, fxo_tmp_ssa_s97.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s80)).x, asuint((fxo_tmp_swap_first_s80)).y, asuint((fxo_tmp_swap_first_s80)).z, asuint((fxo_tmp_swap_first_s80)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s77)).x, asuint((fxo_tmp_swap_first_s77)).y, asuint((fxo_tmp_swap_first_s77)).z, asuint((fxo_tmp_swap_first_s77)).x));
    float4 fxo_tmp_swap_second_s99 = (asuint(asfloat(uint4(fxo_tmp_ssa_s97.z, fxo_tmp_ssa_s97.z, fxo_tmp_ssa_s97.z, fxo_tmp_ssa_s97.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s77)).x, asuint((fxo_tmp_swap_first_s77)).y, asuint((fxo_tmp_swap_first_s77)).z, asuint((fxo_tmp_swap_first_s77)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s80)).x, asuint((fxo_tmp_swap_first_s80)).y, asuint((fxo_tmp_swap_first_s80)).z, asuint((fxo_tmp_swap_first_s80)).x));
    uint4 fxo_tmp_ssa_s100 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s84)).y, asuint((fxo_tmp_swap_second_s84)).y, asuint((fxo_tmp_swap_second_s84)).y, asuint((fxo_tmp_swap_second_s84)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s90)).y, asuint((fxo_tmp_swap_second_s90)).y, asuint((fxo_tmp_swap_second_s90)).y, asuint((fxo_tmp_swap_second_s90)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s101 = (asuint(asfloat(uint4(fxo_tmp_ssa_s100.z, fxo_tmp_ssa_s100.z, fxo_tmp_ssa_s100.z, fxo_tmp_ssa_s100.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s90)).x, asuint((fxo_tmp_swap_second_s90)).y, asuint((fxo_tmp_swap_second_s90)).z, asuint((fxo_tmp_swap_second_s90)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s84)).x, asuint((fxo_tmp_swap_second_s84)).y, asuint((fxo_tmp_swap_second_s84)).z, asuint((fxo_tmp_swap_second_s84)).x));
    float4 fxo_tmp_swap_second_s102 = (asuint(asfloat(uint4(fxo_tmp_ssa_s100.z, fxo_tmp_ssa_s100.z, fxo_tmp_ssa_s100.z, fxo_tmp_ssa_s100.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s84)).x, asuint((fxo_tmp_swap_second_s84)).y, asuint((fxo_tmp_swap_second_s84)).z, asuint((fxo_tmp_swap_second_s84)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s90)).x, asuint((fxo_tmp_swap_second_s90)).y, asuint((fxo_tmp_swap_second_s90)).z, asuint((fxo_tmp_swap_second_s90)).x));
    uint4 fxo_tmp_ssa_s103 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s92)).y, asuint((fxo_tmp_swap_first_s92)).y, asuint((fxo_tmp_swap_first_s92)).y, asuint((fxo_tmp_swap_first_s92)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s89)).y, asuint((fxo_tmp_swap_first_s89)).y, asuint((fxo_tmp_swap_first_s89)).y, asuint((fxo_tmp_swap_first_s89)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s104 = (asuint(asfloat(uint4(fxo_tmp_ssa_s103.z, fxo_tmp_ssa_s103.z, fxo_tmp_ssa_s103.z, fxo_tmp_ssa_s103.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s89)).x, asuint((fxo_tmp_swap_first_s89)).y, asuint((fxo_tmp_swap_first_s89)).z, asuint((fxo_tmp_swap_first_s89)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s92)).x, asuint((fxo_tmp_swap_first_s92)).y, asuint((fxo_tmp_swap_first_s92)).z, asuint((fxo_tmp_swap_first_s92)).x));
    float4 fxo_tmp_swap_second_s105 = (asuint(asfloat(uint4(fxo_tmp_ssa_s103.z, fxo_tmp_ssa_s103.z, fxo_tmp_ssa_s103.z, fxo_tmp_ssa_s103.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s92)).x, asuint((fxo_tmp_swap_first_s92)).y, asuint((fxo_tmp_swap_first_s92)).z, asuint((fxo_tmp_swap_first_s92)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s89)).x, asuint((fxo_tmp_swap_first_s89)).y, asuint((fxo_tmp_swap_first_s89)).z, asuint((fxo_tmp_swap_first_s89)).x));
    uint4 fxo_tmp_ssa_s106 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s99)).y, asuint((fxo_tmp_swap_second_s99)).y, asuint((fxo_tmp_swap_second_s99)).y, asuint((fxo_tmp_swap_second_s99)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s96)).y, asuint((fxo_tmp_swap_second_s96)).y, asuint((fxo_tmp_swap_second_s96)).y, asuint((fxo_tmp_swap_second_s96)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s107 = (asuint(asfloat(uint4(fxo_tmp_ssa_s106.z, fxo_tmp_ssa_s106.z, fxo_tmp_ssa_s106.z, fxo_tmp_ssa_s106.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s96)).x, asuint((fxo_tmp_swap_second_s96)).y, asuint((fxo_tmp_swap_second_s96)).z, asuint((fxo_tmp_swap_second_s96)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s99)).x, asuint((fxo_tmp_swap_second_s99)).y, asuint((fxo_tmp_swap_second_s99)).z, asuint((fxo_tmp_swap_second_s99)).x));
    float4 fxo_tmp_swap_second_s108 = (asuint(asfloat(uint4(fxo_tmp_ssa_s106.z, fxo_tmp_ssa_s106.z, fxo_tmp_ssa_s106.z, fxo_tmp_ssa_s106.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s99)).x, asuint((fxo_tmp_swap_second_s99)).y, asuint((fxo_tmp_swap_second_s99)).z, asuint((fxo_tmp_swap_second_s99)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s96)).x, asuint((fxo_tmp_swap_second_s96)).y, asuint((fxo_tmp_swap_second_s96)).z, asuint((fxo_tmp_swap_second_s96)).x));
    uint4 fxo_tmp_ssa_s109 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s98)).y, asuint((fxo_tmp_swap_first_s98)).y, asuint((fxo_tmp_swap_first_s98)).y, asuint((fxo_tmp_swap_first_s98)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s86)).y, asuint((fxo_tmp_swap_first_s86)).y, asuint((fxo_tmp_swap_first_s86)).y, asuint((fxo_tmp_swap_first_s86)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s110 = (asuint(asfloat(uint4(fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s86)).x, asuint((fxo_tmp_swap_first_s86)).y, asuint((fxo_tmp_swap_first_s86)).z, asuint((fxo_tmp_swap_first_s86)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s98)).x, asuint((fxo_tmp_swap_first_s98)).y, asuint((fxo_tmp_swap_first_s98)).z, asuint((fxo_tmp_swap_first_s98)).x));
    float4 fxo_tmp_swap_second_s111 = (asuint(asfloat(uint4(fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s98)).x, asuint((fxo_tmp_swap_first_s98)).y, asuint((fxo_tmp_swap_first_s98)).z, asuint((fxo_tmp_swap_first_s98)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s86)).x, asuint((fxo_tmp_swap_first_s86)).y, asuint((fxo_tmp_swap_first_s86)).z, asuint((fxo_tmp_swap_first_s86)).x));
    uint4 fxo_tmp_ssa_s112 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s93)).y, asuint((fxo_tmp_swap_second_s93)).y, asuint((fxo_tmp_swap_second_s93)).y, asuint((fxo_tmp_swap_second_s93)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s102)).y, asuint((fxo_tmp_swap_second_s102)).y, asuint((fxo_tmp_swap_second_s102)).y, asuint((fxo_tmp_swap_second_s102)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s113 = (asuint(asfloat(uint4(fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s102)).x, asuint((fxo_tmp_swap_second_s102)).y, asuint((fxo_tmp_swap_second_s102)).z, asuint((fxo_tmp_swap_second_s102)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s93)).x, asuint((fxo_tmp_swap_second_s93)).y, asuint((fxo_tmp_swap_second_s93)).z, asuint((fxo_tmp_swap_second_s93)).x));
    float4 fxo_tmp_swap_second_s114 = (asuint(asfloat(uint4(fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s93)).x, asuint((fxo_tmp_swap_second_s93)).y, asuint((fxo_tmp_swap_second_s93)).z, asuint((fxo_tmp_swap_second_s93)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s102)).x, asuint((fxo_tmp_swap_second_s102)).y, asuint((fxo_tmp_swap_second_s102)).z, asuint((fxo_tmp_swap_second_s102)).x));
    uint4 fxo_tmp_ssa_s115 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s111)).y, asuint((fxo_tmp_swap_second_s111)).y, asuint((fxo_tmp_swap_second_s111)).y, asuint((fxo_tmp_swap_second_s111)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s101)).y, asuint((fxo_tmp_swap_first_s101)).y, asuint((fxo_tmp_swap_first_s101)).y, asuint((fxo_tmp_swap_first_s101)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s116 = (asuint(asfloat(uint4(fxo_tmp_ssa_s115.z, fxo_tmp_ssa_s115.z, fxo_tmp_ssa_s115.z, fxo_tmp_ssa_s115.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s101)).x, asuint((fxo_tmp_swap_first_s101)).y, asuint((fxo_tmp_swap_first_s101)).z, asuint((fxo_tmp_swap_first_s101)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s111)).x, asuint((fxo_tmp_swap_second_s111)).y, asuint((fxo_tmp_swap_second_s111)).z, asuint((fxo_tmp_swap_second_s111)).x));
    float4 fxo_tmp_swap_second_s117 = (asuint(asfloat(uint4(fxo_tmp_ssa_s115.z, fxo_tmp_ssa_s115.z, fxo_tmp_ssa_s115.z, fxo_tmp_ssa_s115.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s111)).x, asuint((fxo_tmp_swap_second_s111)).y, asuint((fxo_tmp_swap_second_s111)).z, asuint((fxo_tmp_swap_second_s111)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s101)).x, asuint((fxo_tmp_swap_first_s101)).y, asuint((fxo_tmp_swap_first_s101)).z, asuint((fxo_tmp_swap_first_s101)).x));
    uint4 fxo_tmp_ssa_s118 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s110)).y, asuint((fxo_tmp_swap_first_s110)).y, asuint((fxo_tmp_swap_first_s110)).y, asuint((fxo_tmp_swap_first_s110)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s95)).y, asuint((fxo_tmp_swap_first_s95)).y, asuint((fxo_tmp_swap_first_s95)).y, asuint((fxo_tmp_swap_first_s95)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s119 = (asuint(asfloat(uint4(fxo_tmp_ssa_s118.z, fxo_tmp_ssa_s118.z, fxo_tmp_ssa_s118.z, fxo_tmp_ssa_s118.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s95)).x, asuint((fxo_tmp_swap_first_s95)).y, asuint((fxo_tmp_swap_first_s95)).z, asuint((fxo_tmp_swap_first_s95)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s110)).x, asuint((fxo_tmp_swap_first_s110)).y, asuint((fxo_tmp_swap_first_s110)).z, asuint((fxo_tmp_swap_first_s110)).x));
    float4 fxo_tmp_swap_second_s120 = (asuint(asfloat(uint4(fxo_tmp_ssa_s118.z, fxo_tmp_ssa_s118.z, fxo_tmp_ssa_s118.z, fxo_tmp_ssa_s118.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s110)).x, asuint((fxo_tmp_swap_first_s110)).y, asuint((fxo_tmp_swap_first_s110)).z, asuint((fxo_tmp_swap_first_s110)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s95)).x, asuint((fxo_tmp_swap_first_s95)).y, asuint((fxo_tmp_swap_first_s95)).z, asuint((fxo_tmp_swap_first_s95)).x));
    uint4 fxo_tmp_ssa_s121 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s108)).y, asuint((fxo_tmp_swap_second_s108)).y, asuint((fxo_tmp_swap_second_s108)).y, asuint((fxo_tmp_swap_second_s108)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s113)).y, asuint((fxo_tmp_swap_first_s113)).y, asuint((fxo_tmp_swap_first_s113)).y, asuint((fxo_tmp_swap_first_s113)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s122 = (asuint(asfloat(uint4(fxo_tmp_ssa_s121.z, fxo_tmp_ssa_s121.z, fxo_tmp_ssa_s121.z, fxo_tmp_ssa_s121.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s113)).x, asuint((fxo_tmp_swap_first_s113)).y, asuint((fxo_tmp_swap_first_s113)).z, asuint((fxo_tmp_swap_first_s113)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s108)).x, asuint((fxo_tmp_swap_second_s108)).y, asuint((fxo_tmp_swap_second_s108)).z, asuint((fxo_tmp_swap_second_s108)).x));
    float4 fxo_tmp_swap_second_s123 = (asuint(asfloat(uint4(fxo_tmp_ssa_s121.z, fxo_tmp_ssa_s121.z, fxo_tmp_ssa_s121.z, fxo_tmp_ssa_s121.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s108)).x, asuint((fxo_tmp_swap_second_s108)).y, asuint((fxo_tmp_swap_second_s108)).z, asuint((fxo_tmp_swap_second_s108)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s113)).x, asuint((fxo_tmp_swap_first_s113)).y, asuint((fxo_tmp_swap_first_s113)).z, asuint((fxo_tmp_swap_first_s113)).x));
    uint4 fxo_tmp_ssa_s124 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s117)).y, asuint((fxo_tmp_swap_second_s117)).y, asuint((fxo_tmp_swap_second_s117)).y, asuint((fxo_tmp_swap_second_s117)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s105)).y, asuint((fxo_tmp_swap_second_s105)).y, asuint((fxo_tmp_swap_second_s105)).y, asuint((fxo_tmp_swap_second_s105)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s125 = (asuint(asfloat(uint4(fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s105)).x, asuint((fxo_tmp_swap_second_s105)).y, asuint((fxo_tmp_swap_second_s105)).z, asuint((fxo_tmp_swap_second_s105)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s117)).x, asuint((fxo_tmp_swap_second_s117)).y, asuint((fxo_tmp_swap_second_s117)).z, asuint((fxo_tmp_swap_second_s117)).x));
    float4 fxo_tmp_swap_second_s126 = (asuint(asfloat(uint4(fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s117)).x, asuint((fxo_tmp_swap_second_s117)).y, asuint((fxo_tmp_swap_second_s117)).z, asuint((fxo_tmp_swap_second_s117)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s105)).x, asuint((fxo_tmp_swap_second_s105)).y, asuint((fxo_tmp_swap_second_s105)).z, asuint((fxo_tmp_swap_second_s105)).x));
    uint4 fxo_tmp_ssa_s127 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s120)).y, asuint((fxo_tmp_swap_second_s120)).y, asuint((fxo_tmp_swap_second_s120)).y, asuint((fxo_tmp_swap_second_s120)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s104)).y, asuint((fxo_tmp_swap_first_s104)).y, asuint((fxo_tmp_swap_first_s104)).y, asuint((fxo_tmp_swap_first_s104)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s128 = (asuint(asfloat(uint4(fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s104)).x, asuint((fxo_tmp_swap_first_s104)).y, asuint((fxo_tmp_swap_first_s104)).z, asuint((fxo_tmp_swap_first_s104)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s120)).x, asuint((fxo_tmp_swap_second_s120)).y, asuint((fxo_tmp_swap_second_s120)).z, asuint((fxo_tmp_swap_second_s120)).x));
    float4 fxo_tmp_swap_second_s129 = (asuint(asfloat(uint4(fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s120)).x, asuint((fxo_tmp_swap_second_s120)).y, asuint((fxo_tmp_swap_second_s120)).z, asuint((fxo_tmp_swap_second_s120)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s104)).x, asuint((fxo_tmp_swap_first_s104)).y, asuint((fxo_tmp_swap_first_s104)).z, asuint((fxo_tmp_swap_first_s104)).x));
    uint4 fxo_tmp_ssa_s130 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s107)).y, asuint((fxo_tmp_swap_first_s107)).y, asuint((fxo_tmp_swap_first_s107)).y, asuint((fxo_tmp_swap_first_s107)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s116)).y, asuint((fxo_tmp_swap_first_s116)).y, asuint((fxo_tmp_swap_first_s116)).y, asuint((fxo_tmp_swap_first_s116)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s131 = (asuint(asfloat(uint4(fxo_tmp_ssa_s130.z, fxo_tmp_ssa_s130.z, fxo_tmp_ssa_s130.z, fxo_tmp_ssa_s130.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s116)).x, asuint((fxo_tmp_swap_first_s116)).y, asuint((fxo_tmp_swap_first_s116)).z, asuint((fxo_tmp_swap_first_s116)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s107)).x, asuint((fxo_tmp_swap_first_s107)).y, asuint((fxo_tmp_swap_first_s107)).z, asuint((fxo_tmp_swap_first_s107)).x));
    float4 fxo_tmp_swap_second_s132 = (asuint(asfloat(uint4(fxo_tmp_ssa_s130.z, fxo_tmp_ssa_s130.z, fxo_tmp_ssa_s130.z, fxo_tmp_ssa_s130.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s107)).x, asuint((fxo_tmp_swap_first_s107)).y, asuint((fxo_tmp_swap_first_s107)).z, asuint((fxo_tmp_swap_first_s107)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s116)).x, asuint((fxo_tmp_swap_first_s116)).y, asuint((fxo_tmp_swap_first_s116)).z, asuint((fxo_tmp_swap_first_s116)).x));
    uint4 fxo_tmp_ssa_s133 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s126)).y, asuint((fxo_tmp_swap_second_s126)).y, asuint((fxo_tmp_swap_second_s126)).y, asuint((fxo_tmp_swap_second_s126)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s123)).y, asuint((fxo_tmp_swap_second_s123)).y, asuint((fxo_tmp_swap_second_s123)).y, asuint((fxo_tmp_swap_second_s123)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s134 = (asuint(asfloat(uint4(fxo_tmp_ssa_s133.z, fxo_tmp_ssa_s133.z, fxo_tmp_ssa_s133.z, fxo_tmp_ssa_s133.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s123)).x, asuint((fxo_tmp_swap_second_s123)).y, asuint((fxo_tmp_swap_second_s123)).z, asuint((fxo_tmp_swap_second_s123)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s126)).x, asuint((fxo_tmp_swap_second_s126)).y, asuint((fxo_tmp_swap_second_s126)).z, asuint((fxo_tmp_swap_second_s126)).x));
    float4 fxo_tmp_swap_second_s135 = (asuint(asfloat(uint4(fxo_tmp_ssa_s133.z, fxo_tmp_ssa_s133.z, fxo_tmp_ssa_s133.z, fxo_tmp_ssa_s133.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s126)).x, asuint((fxo_tmp_swap_second_s126)).y, asuint((fxo_tmp_swap_second_s126)).z, asuint((fxo_tmp_swap_second_s126)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s123)).x, asuint((fxo_tmp_swap_second_s123)).y, asuint((fxo_tmp_swap_second_s123)).z, asuint((fxo_tmp_swap_second_s123)).x));
    uint4 fxo_tmp_ssa_s136 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s122)).y, asuint((fxo_tmp_swap_first_s122)).y, asuint((fxo_tmp_swap_first_s122)).y, asuint((fxo_tmp_swap_first_s122)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s125)).y, asuint((fxo_tmp_swap_first_s125)).y, asuint((fxo_tmp_swap_first_s125)).y, asuint((fxo_tmp_swap_first_s125)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s137 = (asuint(asfloat(uint4(fxo_tmp_ssa_s136.z, fxo_tmp_ssa_s136.z, fxo_tmp_ssa_s136.z, fxo_tmp_ssa_s136.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s125)).x, asuint((fxo_tmp_swap_first_s125)).y, asuint((fxo_tmp_swap_first_s125)).z, asuint((fxo_tmp_swap_first_s125)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s122)).x, asuint((fxo_tmp_swap_first_s122)).y, asuint((fxo_tmp_swap_first_s122)).z, asuint((fxo_tmp_swap_first_s122)).x));
    float4 fxo_tmp_swap_second_s138 = (asuint(asfloat(uint4(fxo_tmp_ssa_s136.z, fxo_tmp_ssa_s136.z, fxo_tmp_ssa_s136.z, fxo_tmp_ssa_s136.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s122)).x, asuint((fxo_tmp_swap_first_s122)).y, asuint((fxo_tmp_swap_first_s122)).z, asuint((fxo_tmp_swap_first_s122)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s125)).x, asuint((fxo_tmp_swap_first_s125)).y, asuint((fxo_tmp_swap_first_s125)).z, asuint((fxo_tmp_swap_first_s125)).x));
    uint4 fxo_tmp_ssa_s139 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s132)).y, asuint((fxo_tmp_swap_second_s132)).y, asuint((fxo_tmp_swap_second_s132)).y, asuint((fxo_tmp_swap_second_s132)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s129)).y, asuint((fxo_tmp_swap_second_s129)).y, asuint((fxo_tmp_swap_second_s129)).y, asuint((fxo_tmp_swap_second_s129)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s140 = (asuint(asfloat(uint4(fxo_tmp_ssa_s139.z, fxo_tmp_ssa_s139.z, fxo_tmp_ssa_s139.z, fxo_tmp_ssa_s139.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s129)).x, asuint((fxo_tmp_swap_second_s129)).y, asuint((fxo_tmp_swap_second_s129)).z, asuint((fxo_tmp_swap_second_s129)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s132)).x, asuint((fxo_tmp_swap_second_s132)).y, asuint((fxo_tmp_swap_second_s132)).z, asuint((fxo_tmp_swap_second_s132)).x));
    float4 fxo_tmp_swap_second_s141 = (asuint(asfloat(uint4(fxo_tmp_ssa_s139.z, fxo_tmp_ssa_s139.z, fxo_tmp_ssa_s139.z, fxo_tmp_ssa_s139.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s132)).x, asuint((fxo_tmp_swap_second_s132)).y, asuint((fxo_tmp_swap_second_s132)).z, asuint((fxo_tmp_swap_second_s132)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s129)).x, asuint((fxo_tmp_swap_second_s129)).y, asuint((fxo_tmp_swap_second_s129)).z, asuint((fxo_tmp_swap_second_s129)).x));
    uint4 fxo_tmp_ssa_s142 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s128)).y, asuint((fxo_tmp_swap_first_s128)).y, asuint((fxo_tmp_swap_first_s128)).y, asuint((fxo_tmp_swap_first_s128)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s131)).y, asuint((fxo_tmp_swap_first_s131)).y, asuint((fxo_tmp_swap_first_s131)).y, asuint((fxo_tmp_swap_first_s131)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s143 = (asuint(asfloat(uint4(fxo_tmp_ssa_s142.z, fxo_tmp_ssa_s142.z, fxo_tmp_ssa_s142.z, fxo_tmp_ssa_s142.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s131)).x, asuint((fxo_tmp_swap_first_s131)).y, asuint((fxo_tmp_swap_first_s131)).z, asuint((fxo_tmp_swap_first_s131)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s128)).x, asuint((fxo_tmp_swap_first_s128)).y, asuint((fxo_tmp_swap_first_s128)).z, asuint((fxo_tmp_swap_first_s128)).x));
    float4 fxo_tmp_swap_second_s144 = (asuint(asfloat(uint4(fxo_tmp_ssa_s142.z, fxo_tmp_ssa_s142.z, fxo_tmp_ssa_s142.z, fxo_tmp_ssa_s142.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s128)).x, asuint((fxo_tmp_swap_first_s128)).y, asuint((fxo_tmp_swap_first_s128)).z, asuint((fxo_tmp_swap_first_s128)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s131)).x, asuint((fxo_tmp_swap_first_s131)).y, asuint((fxo_tmp_swap_first_s131)).z, asuint((fxo_tmp_swap_first_s131)).x));
    uint4 fxo_tmp_ssa_s145 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s138)).y, asuint((fxo_tmp_swap_second_s138)).y, asuint((fxo_tmp_swap_second_s138)).y, asuint((fxo_tmp_swap_second_s138)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s134)).y, asuint((fxo_tmp_swap_first_s134)).y, asuint((fxo_tmp_swap_first_s134)).y, asuint((fxo_tmp_swap_first_s134)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s146 = (asuint(asfloat(uint4(fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s145.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s134)).x, asuint((fxo_tmp_swap_first_s134)).y, asuint((fxo_tmp_swap_first_s134)).z, asuint((fxo_tmp_swap_first_s134)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s138)).x, asuint((fxo_tmp_swap_second_s138)).y, asuint((fxo_tmp_swap_second_s138)).z, asuint((fxo_tmp_swap_second_s138)).x));
    float4 fxo_tmp_swap_second_s147 = (asuint(asfloat(uint4(fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s145.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s138)).x, asuint((fxo_tmp_swap_second_s138)).y, asuint((fxo_tmp_swap_second_s138)).z, asuint((fxo_tmp_swap_second_s138)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s134)).x, asuint((fxo_tmp_swap_first_s134)).y, asuint((fxo_tmp_swap_first_s134)).z, asuint((fxo_tmp_swap_first_s134)).x));
    uint4 fxo_tmp_ssa_s148 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s137)).y, asuint((fxo_tmp_swap_first_s137)).y, asuint((fxo_tmp_swap_first_s137)).y, asuint((fxo_tmp_swap_first_s137)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s141)).y, asuint((fxo_tmp_swap_second_s141)).y, asuint((fxo_tmp_swap_second_s141)).y, asuint((fxo_tmp_swap_second_s141)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s149 = (asuint(asfloat(uint4(fxo_tmp_ssa_s148.z, fxo_tmp_ssa_s148.z, fxo_tmp_ssa_s148.z, fxo_tmp_ssa_s148.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s141)).x, asuint((fxo_tmp_swap_second_s141)).y, asuint((fxo_tmp_swap_second_s141)).z, asuint((fxo_tmp_swap_second_s141)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s137)).x, asuint((fxo_tmp_swap_first_s137)).y, asuint((fxo_tmp_swap_first_s137)).z, asuint((fxo_tmp_swap_first_s137)).x));
    float4 fxo_tmp_swap_second_s150 = (asuint(asfloat(uint4(fxo_tmp_ssa_s148.z, fxo_tmp_ssa_s148.z, fxo_tmp_ssa_s148.z, fxo_tmp_ssa_s148.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s137)).x, asuint((fxo_tmp_swap_first_s137)).y, asuint((fxo_tmp_swap_first_s137)).z, asuint((fxo_tmp_swap_first_s137)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s141)).x, asuint((fxo_tmp_swap_second_s141)).y, asuint((fxo_tmp_swap_second_s141)).z, asuint((fxo_tmp_swap_second_s141)).x));
    uint4 fxo_tmp_ssa_s151 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s144)).y, asuint((fxo_tmp_swap_second_s144)).y, asuint((fxo_tmp_swap_second_s144)).y, asuint((fxo_tmp_swap_second_s144)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s140)).y, asuint((fxo_tmp_swap_first_s140)).y, asuint((fxo_tmp_swap_first_s140)).y, asuint((fxo_tmp_swap_first_s140)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s152 = (asuint(asfloat(uint4(fxo_tmp_ssa_s151.z, fxo_tmp_ssa_s151.z, fxo_tmp_ssa_s151.z, fxo_tmp_ssa_s151.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s140)).x, asuint((fxo_tmp_swap_first_s140)).y, asuint((fxo_tmp_swap_first_s140)).z, asuint((fxo_tmp_swap_first_s140)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s144)).x, asuint((fxo_tmp_swap_second_s144)).y, asuint((fxo_tmp_swap_second_s144)).z, asuint((fxo_tmp_swap_second_s144)).x));
    float4 fxo_tmp_swap_second_s153 = (asuint(asfloat(uint4(fxo_tmp_ssa_s151.z, fxo_tmp_ssa_s151.z, fxo_tmp_ssa_s151.z, fxo_tmp_ssa_s151.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s144)).x, asuint((fxo_tmp_swap_second_s144)).y, asuint((fxo_tmp_swap_second_s144)).z, asuint((fxo_tmp_swap_second_s144)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s140)).x, asuint((fxo_tmp_swap_first_s140)).y, asuint((fxo_tmp_swap_first_s140)).z, asuint((fxo_tmp_swap_first_s140)).x));
    uint4 fxo_tmp_ssa_s154 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s150)).y, asuint((fxo_tmp_swap_second_s150)).y, asuint((fxo_tmp_swap_second_s150)).y, asuint((fxo_tmp_swap_second_s150)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s146)).y, asuint((fxo_tmp_swap_first_s146)).y, asuint((fxo_tmp_swap_first_s146)).y, asuint((fxo_tmp_swap_first_s146)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s155 = (asuint(asfloat(uint4(fxo_tmp_ssa_s154.z, fxo_tmp_ssa_s154.z, fxo_tmp_ssa_s154.z, fxo_tmp_ssa_s154.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s146)).x, asuint((fxo_tmp_swap_first_s146)).y, asuint((fxo_tmp_swap_first_s146)).z, asuint((fxo_tmp_swap_first_s146)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s150)).x, asuint((fxo_tmp_swap_second_s150)).y, asuint((fxo_tmp_swap_second_s150)).z, asuint((fxo_tmp_swap_second_s150)).x));
    float4 fxo_tmp_swap_second_s156 = (asuint(asfloat(uint4(fxo_tmp_ssa_s154.z, fxo_tmp_ssa_s154.z, fxo_tmp_ssa_s154.z, fxo_tmp_ssa_s154.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s150)).x, asuint((fxo_tmp_swap_second_s150)).y, asuint((fxo_tmp_swap_second_s150)).z, asuint((fxo_tmp_swap_second_s150)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s146)).x, asuint((fxo_tmp_swap_first_s146)).y, asuint((fxo_tmp_swap_first_s146)).z, asuint((fxo_tmp_swap_first_s146)).x));
    uint4 fxo_tmp_ssa_s157 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s153)).y, asuint((fxo_tmp_swap_second_s153)).y, asuint((fxo_tmp_swap_second_s153)).y, asuint((fxo_tmp_swap_second_s153)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s149)).y, asuint((fxo_tmp_swap_first_s149)).y, asuint((fxo_tmp_swap_first_s149)).y, asuint((fxo_tmp_swap_first_s149)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s158 = (asuint(asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s149)).x, asuint((fxo_tmp_swap_first_s149)).y, asuint((fxo_tmp_swap_first_s149)).z, asuint((fxo_tmp_swap_first_s149)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s153)).x, asuint((fxo_tmp_swap_second_s153)).y, asuint((fxo_tmp_swap_second_s153)).z, asuint((fxo_tmp_swap_second_s153)).x));
    float4 fxo_tmp_swap_second_s159 = (asuint(asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s153)).x, asuint((fxo_tmp_swap_second_s153)).y, asuint((fxo_tmp_swap_second_s153)).z, asuint((fxo_tmp_swap_second_s153)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s149)).x, asuint((fxo_tmp_swap_first_s149)).y, asuint((fxo_tmp_swap_first_s149)).z, asuint((fxo_tmp_swap_first_s149)).x));
    r0.z = fxo_tmp_ssa_s157.z;
    r2.xyz = asuint((fxo_tmp_swap_first_s119)).xyz;
    r3.xyz = asuint((fxo_tmp_swap_first_s143)).xyz;
    r4.xyz = asuint((fxo_tmp_swap_first_s152)).xyz;
    r5.xyz = asuint((fxo_tmp_swap_first_s158)).xyz;
    r6.xyz = asuint((fxo_tmp_swap_second_s159)).xyz;
    r7.xyz = asuint((fxo_tmp_swap_first_s155)).xyz;
    r8.xyz = asuint((fxo_tmp_swap_second_s156)).xyz;
    r9.xyz = asuint((fxo_tmp_swap_second_s147)).xyz;
    r10.xyz = asuint((fxo_tmp_swap_second_s135)).xyz;
    r11.xyz = asuint((fxo_tmp_swap_second_s114)).xyz;
    x0[0].xyz = (asfloat(r11.xyzx)).xyz;
    x0[1].xyz = (asfloat(r10.xyzx)).xyz;
    x0[2].xyz = (asfloat(r9.xyzx)).xyz;
    x0[3].xyz = (asfloat(r8.xyzx)).xyz;
    x0[4].xyz = (asfloat(r7.xyzx)).xyz;
    x0[5].xyz = (asfloat(r6.xyzx)).xyz;
    x0[6].xyz = (asfloat(r5.xyzx)).xyz;
    x0[7].xyz = (asfloat(r4.xyzx)).xyz;
    x0[8].xyz = (asfloat(r3.xyzx)).xyz;
    x0[9].xyz = (asfloat(r2.xyzx)).xyz;
    r0.z = asuint(asfloat(((asint((0u).xxxx) < asint(r4.wwww))) ? 0xffffffffu : 0u)).z;
    x3[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    uint4 fxo_tmp_ssa_s160 = (asint(((0u - asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx))));
    r0.w = fxo_tmp_ssa_s160.w;
    if (asuint((r0.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s566 = (asfloat(r1.yyyy) * float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]).xyzx);
        uint4 fxo_tmp_ssa_s567 = asuint((fxo_tmp_precise_s566));
        r2.xyz = fxo_tmp_ssa_s567.xyz;
        precise float4 fxo_tmp_precise_s568 = mad(asfloat(r1.xxxx), float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s569 = asuint((fxo_tmp_precise_s568));
        r2.xyz = fxo_tmp_ssa_s569.xyz;
        precise float4 fxo_tmp_precise_s570 = mad(asfloat(r1.wwww), float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s571 = asuint((fxo_tmp_precise_s570));
        r2.xyz = fxo_tmp_ssa_s571.xyz;
        r3.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((1u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_tmp_precise_s572 = (asfloat(r2.wwww) * asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s573 = asuint((fxo_tmp_precise_s572));
        r2.xyz = fxo_tmp_ssa_s573.xyz;
        r4.xyz = asuint(((1.0f / asfloat(r2.xyzx)))).xyz;
        r2.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_tmp_precise_s574 = (asfloat(r2.wwww) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s575 = asuint((fxo_tmp_precise_s574));
        r4.xyz = fxo_tmp_ssa_s575.xyz;
        r2.w = (asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.w = (asint((r0.wwww + r2.wwww))).w;
        r0.w = (asint((r0.wwww + (4294967295u).xxxx))).w;
        x4[0].x = (asfloat(r2.wwww)).x;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_tmp_precise_s576 = ((-asfloat(r3.xyzx)) + asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s577 = asuint((fxo_tmp_precise_s576));
        r5.xyz = fxo_tmp_ssa_s577.xyz;
        precise float4 fxo_tmp_precise_s578 = (asfloat(r4.xyzx) * asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s579 = asuint((fxo_tmp_precise_s578));
        r5.xyz = fxo_tmp_ssa_s579.xyz;
        precise float4 fxo_tmp_precise_s580 = ((-asfloat(r3.xyzx)) + asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s581 = asuint((fxo_tmp_precise_s580));
        r6.xyz = fxo_tmp_ssa_s581.xyz;
        precise float4 fxo_tmp_precise_s582 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s583 = asuint((fxo_tmp_precise_s582));
        r6.xyz = fxo_tmp_ssa_s583.xyz;
        r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r3.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
        r3.w = asuint((max(asfloat(r7.zzzz), asfloat(r3.wwww)))).w;
        r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r4.w = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).w;
        r4.w = asuint((min(asfloat(r5.zzzz), asfloat(r4.wwww)))).w;
        r5.x = asuint((asfloat((((0.0f).xxxx < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).x;
        r3.w = asuint((asfloat(((asfloat(r4.wwww) >= asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
        r3.w = ((r3.wwww & r5.xxxx)).w;
        if (asuint((r3.wwww).x) != 0u) {
            r3.w = asuint((asfloat(((asuint(r2.wwww) >= asuint(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((r3.wwww).x) != 0u) {
                r3.w = (asint((r5.wwww + asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx)))).w;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                r3.w = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).w;
                r5.z = r7.wwww.z;
                r5.xy = r8.zwzz.xy;
                precise float4 fxo_tmp_precise_s584 = ((-asfloat(r7.yzxy)) + asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s585 = asuint((fxo_tmp_precise_s584));
                r5.xyz = fxo_tmp_ssa_s585.xyz;
                r8.z = r9.xxxx.z;
                precise float4 fxo_tmp_precise_s586 = ((-asfloat(r7.xyzx)) + asfloat(r8.xyzx));
                uint4 fxo_tmp_ssa_s587 = asuint((fxo_tmp_precise_s586));
                r6.xyz = fxo_tmp_ssa_s587.xyz;
                precise float4 fxo_tmp_precise_s588 = (asfloat(r2.zxyz) * asfloat(r6.yzxy));
                uint4 fxo_tmp_ssa_s589 = asuint((fxo_tmp_precise_s588));
                r8.xyz = fxo_tmp_ssa_s589.xyz;
                precise float4 fxo_tmp_precise_s590 = mad(asfloat(r2.yzxy), asfloat(r6.zxyz), (-asfloat(r8.xyzx)));
                uint4 fxo_tmp_ssa_s591 = asuint((fxo_tmp_precise_s590));
                r8.xyz = fxo_tmp_ssa_s591.xyz;
                r4.w = asuint((dot(asfloat(r5.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                r7.w = asuint((asfloat(((abs(asfloat(r4.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                r4.w = asuint(((1.0f / asfloat(r4.wwww)))).w;
                precise float4 fxo_tmp_precise_s592 = (asfloat(r3.zxyz) + (-asfloat(r7.zxyz)));
                uint4 fxo_tmp_ssa_s593 = asuint((fxo_tmp_precise_s592));
                r7.xyz = fxo_tmp_ssa_s593.xyz;
                r8.x = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s594 = (asfloat(r4.wwww) * asfloat(r8.xxxx));
                uint4 fxo_tmp_ssa_s595 = asuint((fxo_tmp_precise_s594));
                r8.y = fxo_tmp_ssa_s595.y;
                r8.z = asuint((asfloat(((asfloat(r8.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                r8.y = asuint((asfloat((((1.0f).xxxx < asfloat(r8.yyyy))) ? 0xffffffffu : 0u))).y;
                r8.y = ((uint4)((asuint(r8.yyyy) | asuint(r8.zzzz)))).y;
                precise float4 fxo_tmp_precise_s596 = (asfloat(r5.xyzx) * asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s597 = asuint((fxo_tmp_precise_s596));
                r10.xyz = fxo_tmp_ssa_s597.xyz;
                precise float4 fxo_tmp_precise_s598 = mad(asfloat(r7.zxyz), asfloat(r5.yzxy), (-asfloat(r10.xyzx)));
                uint4 fxo_tmp_ssa_s599 = asuint((fxo_tmp_precise_s598));
                r5.xyz = fxo_tmp_ssa_s599.xyz;
                r7.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s600 = (asfloat(r4.wwww) * asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s601 = asuint((fxo_tmp_precise_s600));
                r7.x = fxo_tmp_ssa_s601.x;
                r7.y = asuint((asfloat(((asfloat(r7.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_tmp_precise_s602 = mad(asfloat(r8.xxxx), asfloat(r4.wwww), asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s603 = asuint((fxo_tmp_precise_s602));
                r7.x = fxo_tmp_ssa_s603.x;
                r7.x = asuint((asfloat((((1.0f).xxxx < asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).x;
                r7.x = ((uint4)((asuint(r7.xxxx) | asuint(r7.yyyy)))).x;
                r5.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s604 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s605 = asuint((fxo_tmp_precise_s604));
                r5.y = fxo_tmp_ssa_s605.y;
                r5.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
                r4.w = ((uint4)((asuint(r8.yyyy) | asuint(r7.xxxx)))).w;
                r5.xy = asuint((asuint(asfloat(r4.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.yzyy))).xy;
                r7.yz = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r5.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r4.w = asuint((dot(asfloat(r9.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                r7.w = asuint((abs(asfloat(r4.wwww)))).w;
                r3.w = asuint((float4(asint(r3.wwww)))).w;
                precise float4 fxo_tmp_precise_s606 = (asfloat(r3.wwww) + (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s607 = asuint((fxo_tmp_precise_s606));
                r7.x = fxo_tmp_ssa_s607.x;
                r5.xyz = asuint((asuint(asfloat(r7.zzzz)) != 0u ? asfloat(r7.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x3[0].xyz = (asfloat(r5.xyzx)).xyz;
                r3.w = ((r7.zzzz & (1u).xxxx)).w;
                r4.w = asuint(((0.0f).xxxx)).w;
            }
            else {
                r5.x = (asint((r2.wwww + r5.wwww))).x;
                x4[0].x = (asfloat(r5.xxxx)).x;
                r5.x = (asint((r2.wwww + r6.wwww))).x;
                x4[1].x = (asfloat(r5.xxxx)).x;
                r3.w = asuint(((0.0f).xxxx)).w;
                r4.w = asuint(((asfloat(2u)).xxxx)).w;
            }
        }
        else {
            r3.w = asuint(((0.0f).xxxx)).w;
            r4.w = asuint(((0.0f).xxxx)).w;
        }
        r5.x = r3.wwww.x;
        r5.y = r4.wwww.y;
        while (true) {
            r5.z = asuint((asfloat(((asuint((0u).xxxx) >= asuint(r5.yyyy))) ? 0xffffffffu : 0u))).z;
            if (asuint((r5.zzzz).x) != 0u) {
                break;
            }
            r5.z = (asint((r5.yyyy + (4294967295u).xxxx))).z;
            r5.w = asuint((x4[asuint((asfloat(r5.zzzz)).x)].xxxx)).w;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_tmp_precise_s608 = ((-asfloat(r3.xyzx)) + asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s609 = asuint((fxo_tmp_precise_s608));
            r6.xyz = fxo_tmp_ssa_s609.xyz;
            precise float4 fxo_tmp_precise_s610 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s611 = asuint((fxo_tmp_precise_s610));
            r6.xyz = fxo_tmp_ssa_s611.xyz;
            precise float4 fxo_tmp_precise_s612 = ((-asfloat(r3.xyzx)) + asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s613 = asuint((fxo_tmp_precise_s612));
            r7.xyz = fxo_tmp_ssa_s613.xyz;
            precise float4 fxo_tmp_precise_s614 = (asfloat(r4.xyzx) * asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s615 = asuint((fxo_tmp_precise_s614));
            r7.xyz = fxo_tmp_ssa_s615.xyz;
            r8.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r8.x = asuint((max(asfloat(r8.yyyy), asfloat(r8.xxxx)))).x;
            r8.x = asuint((max(asfloat(r8.zzzz), asfloat(r8.xxxx)))).x;
            r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r6.x = asuint((min(asfloat(r6.yyyy), asfloat(r6.xxxx)))).x;
            r6.x = asuint((min(asfloat(r6.zzzz), asfloat(r6.xxxx)))).x;
            r6.y = asuint((asfloat((((0.0f).xxxx < asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
            r6.x = asuint((asfloat(((asfloat(r6.xxxx) >= asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
            r6.x = ((r6.xxxx & r6.yyyy)).x;
            if (asuint((r6.xxxx).x) != 0u) {
                r5.w = asuint((asfloat(((asuint(r5.wwww) >= asuint(r0.wwww))) ? 0xffffffffu : 0u))).w;
                if (asuint((r5.wwww).x) != 0u) {
                    r5.w = (asint((r6.wwww + asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx)))).w;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = r8.wwww.z;
                    r6.xy = r9.zwzz.xy;
                    precise float4 fxo_tmp_precise_s616 = ((-asfloat(r8.yzxy)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s617 = asuint((fxo_tmp_precise_s616));
                    r6.xyz = fxo_tmp_ssa_s617.xyz;
                    r9.z = r10.xxxx.z;
                    precise float4 fxo_tmp_precise_s618 = ((-asfloat(r8.xyzx)) + asfloat(r9.xyzx));
                    uint4 fxo_tmp_ssa_s619 = asuint((fxo_tmp_precise_s618));
                    r7.xyz = fxo_tmp_ssa_s619.xyz;
                    precise float4 fxo_tmp_precise_s620 = (asfloat(r2.zxyz) * asfloat(r7.yzxy));
                    uint4 fxo_tmp_ssa_s621 = asuint((fxo_tmp_precise_s620));
                    r9.xyz = fxo_tmp_ssa_s621.xyz;
                    precise float4 fxo_tmp_precise_s622 = mad(asfloat(r2.yzxy), asfloat(r7.zxyz), (-asfloat(r9.xyzx)));
                    uint4 fxo_tmp_ssa_s623 = asuint((fxo_tmp_precise_s622));
                    r9.xyz = fxo_tmp_ssa_s623.xyz;
                    r8.w = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r9.xyzx).xyz).xxxx)).w;
                    r9.w = asuint((asfloat(((abs(asfloat(r8.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r8.w = asuint(((1.0f / asfloat(r8.wwww)))).w;
                    precise float4 fxo_tmp_precise_s624 = (asfloat(r3.zxyz) + (-asfloat(r8.zxyz)));
                    uint4 fxo_tmp_ssa_s625 = asuint((fxo_tmp_precise_s624));
                    r8.xyz = fxo_tmp_ssa_s625.xyz;
                    r9.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r9.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s626 = (asfloat(r8.wwww) * asfloat(r9.xxxx));
                    uint4 fxo_tmp_ssa_s627 = asuint((fxo_tmp_precise_s626));
                    r9.y = fxo_tmp_ssa_s627.y;
                    r9.z = asuint((asfloat(((asfloat(r9.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                    r9.y = asuint((asfloat((((1.0f).xxxx < asfloat(r9.yyyy))) ? 0xffffffffu : 0u))).y;
                    r9.y = ((uint4)((asuint(r9.yyyy) | asuint(r9.zzzz)))).y;
                    precise float4 fxo_tmp_precise_s628 = (asfloat(r6.xyzx) * asfloat(r8.xyzx));
                    uint4 fxo_tmp_ssa_s629 = asuint((fxo_tmp_precise_s628));
                    r11.xyz = fxo_tmp_ssa_s629.xyz;
                    precise float4 fxo_tmp_precise_s630 = mad(asfloat(r8.zxyz), asfloat(r6.yzxy), (-asfloat(r11.xyzx)));
                    uint4 fxo_tmp_ssa_s631 = asuint((fxo_tmp_precise_s630));
                    r6.xyz = fxo_tmp_ssa_s631.xyz;
                    r8.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s632 = (asfloat(r8.wwww) * asfloat(r8.xxxx));
                    uint4 fxo_tmp_ssa_s633 = asuint((fxo_tmp_precise_s632));
                    r8.x = fxo_tmp_ssa_s633.x;
                    r8.y = asuint((asfloat(((asfloat(r8.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_tmp_precise_s634 = mad(asfloat(r9.xxxx), asfloat(r8.wwww), asfloat(r8.xxxx));
                    uint4 fxo_tmp_ssa_s635 = asuint((fxo_tmp_precise_s634));
                    r8.x = fxo_tmp_ssa_s635.x;
                    r8.x = asuint((asfloat((((1.0f).xxxx < asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
                    r8.x = ((uint4)((asuint(r8.xxxx) | asuint(r8.yyyy)))).x;
                    r6.x = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s636 = (asfloat(r8.wwww) * asfloat(r6.xxxx));
                    uint4 fxo_tmp_ssa_s637 = asuint((fxo_tmp_precise_s636));
                    r6.y = fxo_tmp_ssa_s637.y;
                    r6.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r6.yyyy))) ? 0xffffffffu : 0u))).z;
                    r6.x = ((uint4)((asuint(r9.yyyy) | asuint(r8.xxxx)))).x;
                    r6.xy = asuint((asuint(asfloat(r6.xxxx)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r6.yzyy))).xy;
                    r8.yz = asuint((asuint(asfloat(r9.wwww)) != 0u ? asfloat(r6.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((r8.zzzz).x) != 0u) {
                        r5.w = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).w;
                        r6.x = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).x;
                        r8.w = asuint((abs(asfloat(r6.xxxx)))).w;
                        r6.x = (asint((r5.xxxx + (1u).xxxx))).x;
                        r5.w = asuint((float4(asint(r5.wwww)))).w;
                        precise float4 fxo_tmp_precise_s638 = (asfloat(r5.wwww) + (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s639 = asuint((fxo_tmp_precise_s638));
                        r8.x = fxo_tmp_ssa_s639.x;
                        x3[asuint((asfloat(r5.xxxx)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.w = asuint((asfloat(((asint(r6.xxxx) == asint((10u).xxxx))) ? 0xffffffffu : 0u))).w;
                        if (asuint((r5.wwww).x) != 0u) {
                            r5.x = asuint(((asfloat(10u)).xxxx)).x;
                            break;
                        }
                        r5.x = r6.xxxx.x;
                    }
                    r5.y = r5.zzzz.y;
                }
                else {
                    r5.w = asuint((asfloat(((asuint(r5.zzzz) < asuint((31u).xxxx))) ? 0xffffffffu : 0u))).w;
                    if (asuint((r5.wwww).x) != 0u) {
                        r5.w = (asint((r2.wwww + r6.wwww))).w;
                        x4[asuint((asfloat(r5.zzzz)).x)].x = (asfloat(r5.wwww)).x;
                        r5.w = (asint((r5.yyyy + (1u).xxxx))).w;
                        r6.x = (asint((r2.wwww + r7.wwww))).x;
                        x4[asuint((asfloat(r5.yyyy)).x)].x = (asfloat(r6.xxxx)).x;
                        r5.y = r5.wwww.y;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r5.y = r5.zzzz.y;
            }
        }
    }
    else {
        r5.x = asuint(((0.0f).xxxx)).x;
    }
    uint4 fxo_tmp_ssa_s161 = asuint((x3[0].xyzx));
    uint4 fxo_tmp_ssa_s162 = asuint((x3[1].xyzx));
    uint4 fxo_tmp_ssa_s163 = asuint((x3[2].xyzx));
    uint4 fxo_tmp_ssa_s164 = asuint((x3[3].xxyz));
    uint4 fxo_tmp_ssa_s165 = asuint((x3[4].xyzx));
    uint4 fxo_tmp_ssa_s166 = asuint((x3[5].xyzx));
    uint4 fxo_tmp_ssa_s167 = asuint((x3[6].xyzx));
    uint4 fxo_tmp_ssa_s168 = asuint((x3[7].xyzx));
    uint4 fxo_tmp_ssa_s169 = asuint((x3[8].xyzx));
    uint4 fxo_tmp_ssa_s170 = asuint((x3[9].xyzx));
    uint4 fxo_tmp_ssa_s171 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s169.y, fxo_tmp_ssa_s169.y, fxo_tmp_ssa_s169.y, fxo_tmp_ssa_s169.y)) < asfloat(uint4(fxo_tmp_ssa_s161.y, fxo_tmp_ssa_s161.y, fxo_tmp_ssa_s161.y, fxo_tmp_ssa_s161.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s172 = (asuint(asfloat(uint4(fxo_tmp_ssa_s171.w, fxo_tmp_ssa_s171.w, fxo_tmp_ssa_s171.w, fxo_tmp_ssa_s171.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s161.x, fxo_tmp_ssa_s161.y, fxo_tmp_ssa_s161.z, fxo_tmp_ssa_s161.x)) : asfloat(uint4(fxo_tmp_ssa_s169.x, fxo_tmp_ssa_s169.y, fxo_tmp_ssa_s169.z, fxo_tmp_ssa_s169.x));
    float4 fxo_tmp_swap_second_s173 = (asuint(asfloat(uint4(fxo_tmp_ssa_s171.w, fxo_tmp_ssa_s171.w, fxo_tmp_ssa_s171.w, fxo_tmp_ssa_s171.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s169.x, fxo_tmp_ssa_s169.y, fxo_tmp_ssa_s169.z, fxo_tmp_ssa_s169.x)) : asfloat(uint4(fxo_tmp_ssa_s161.x, fxo_tmp_ssa_s161.y, fxo_tmp_ssa_s161.z, fxo_tmp_ssa_s161.x));
    uint4 fxo_tmp_ssa_s174 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s170.y, fxo_tmp_ssa_s170.y, fxo_tmp_ssa_s170.y, fxo_tmp_ssa_s170.y)) < asfloat(uint4(fxo_tmp_ssa_s162.y, fxo_tmp_ssa_s162.y, fxo_tmp_ssa_s162.y, fxo_tmp_ssa_s162.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s175 = (asuint(asfloat(uint4(fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s162.x, fxo_tmp_ssa_s162.y, fxo_tmp_ssa_s162.z, fxo_tmp_ssa_s162.x)) : asfloat(uint4(fxo_tmp_ssa_s170.x, fxo_tmp_ssa_s170.y, fxo_tmp_ssa_s170.z, fxo_tmp_ssa_s170.x));
    float4 fxo_tmp_swap_second_s176 = (asuint(asfloat(uint4(fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s170.x, fxo_tmp_ssa_s170.y, fxo_tmp_ssa_s170.z, fxo_tmp_ssa_s170.x)) : asfloat(uint4(fxo_tmp_ssa_s162.x, fxo_tmp_ssa_s162.y, fxo_tmp_ssa_s162.z, fxo_tmp_ssa_s162.x));
    uint4 fxo_tmp_ssa_s177 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s168.y, fxo_tmp_ssa_s168.y, fxo_tmp_ssa_s168.y, fxo_tmp_ssa_s168.y)) < asfloat(uint4(fxo_tmp_ssa_s163.y, fxo_tmp_ssa_s163.y, fxo_tmp_ssa_s163.y, fxo_tmp_ssa_s163.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s178 = (asuint(asfloat(uint4(fxo_tmp_ssa_s177.w, fxo_tmp_ssa_s177.w, fxo_tmp_ssa_s177.w, fxo_tmp_ssa_s177.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s163.x, fxo_tmp_ssa_s163.y, fxo_tmp_ssa_s163.z, fxo_tmp_ssa_s163.x)) : asfloat(uint4(fxo_tmp_ssa_s168.x, fxo_tmp_ssa_s168.y, fxo_tmp_ssa_s168.z, fxo_tmp_ssa_s168.x));
    float4 fxo_tmp_swap_second_s179 = (asuint(asfloat(uint4(fxo_tmp_ssa_s177.w, fxo_tmp_ssa_s177.w, fxo_tmp_ssa_s177.w, fxo_tmp_ssa_s177.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s168.x, fxo_tmp_ssa_s168.y, fxo_tmp_ssa_s168.z, fxo_tmp_ssa_s168.x)) : asfloat(uint4(fxo_tmp_ssa_s163.x, fxo_tmp_ssa_s163.y, fxo_tmp_ssa_s163.z, fxo_tmp_ssa_s163.x));
    uint4 fxo_tmp_ssa_s180 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s166.y, fxo_tmp_ssa_s166.y, fxo_tmp_ssa_s166.y, fxo_tmp_ssa_s166.y)) < asfloat(uint4(fxo_tmp_ssa_s164.z, fxo_tmp_ssa_s164.z, fxo_tmp_ssa_s164.z, fxo_tmp_ssa_s164.z)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s181 = (asuint(asfloat(uint4(fxo_tmp_ssa_s180.w, fxo_tmp_ssa_s180.w, fxo_tmp_ssa_s180.w, fxo_tmp_ssa_s180.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.z, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.y)) : asfloat(uint4(fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.y, fxo_tmp_ssa_s166.z, fxo_tmp_ssa_s166.x));
    float4 fxo_tmp_swap_second_s182 = (asuint(asfloat(uint4(fxo_tmp_ssa_s180.w, fxo_tmp_ssa_s180.w, fxo_tmp_ssa_s180.w, fxo_tmp_ssa_s180.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.y, fxo_tmp_ssa_s166.z, fxo_tmp_ssa_s166.x)) : asfloat(uint4(fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.z, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.y));
    uint4 fxo_tmp_ssa_s183 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y)) < asfloat(uint4(fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s184 = (asuint(asfloat(uint4(fxo_tmp_ssa_s183.w, fxo_tmp_ssa_s183.w, fxo_tmp_ssa_s183.w, fxo_tmp_ssa_s183.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.x)) : asfloat(uint4(fxo_tmp_ssa_s167.x, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.z, fxo_tmp_ssa_s167.x));
    float4 fxo_tmp_swap_second_s185 = (asuint(asfloat(uint4(fxo_tmp_ssa_s183.w, fxo_tmp_ssa_s183.w, fxo_tmp_ssa_s183.w, fxo_tmp_ssa_s183.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s167.x, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.z, fxo_tmp_ssa_s167.x)) : asfloat(uint4(fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.x));
    uint4 fxo_tmp_ssa_s186 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s179)).y, asuint((fxo_tmp_swap_second_s179)).y, asuint((fxo_tmp_swap_second_s179)).y, asuint((fxo_tmp_swap_second_s179)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s173)).y, asuint((fxo_tmp_swap_second_s173)).y, asuint((fxo_tmp_swap_second_s173)).y, asuint((fxo_tmp_swap_second_s173)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s187 = (asuint(asfloat(uint4(fxo_tmp_ssa_s186.w, fxo_tmp_ssa_s186.w, fxo_tmp_ssa_s186.w, fxo_tmp_ssa_s186.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s173)).x, asuint((fxo_tmp_swap_second_s173)).y, asuint((fxo_tmp_swap_second_s173)).z, asuint((fxo_tmp_swap_second_s173)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s179)).x, asuint((fxo_tmp_swap_second_s179)).y, asuint((fxo_tmp_swap_second_s179)).z, asuint((fxo_tmp_swap_second_s179)).x));
    float4 fxo_tmp_swap_second_s188 = (asuint(asfloat(uint4(fxo_tmp_ssa_s186.w, fxo_tmp_ssa_s186.w, fxo_tmp_ssa_s186.w, fxo_tmp_ssa_s186.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s179)).x, asuint((fxo_tmp_swap_second_s179)).y, asuint((fxo_tmp_swap_second_s179)).z, asuint((fxo_tmp_swap_second_s179)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s173)).x, asuint((fxo_tmp_swap_second_s173)).y, asuint((fxo_tmp_swap_second_s173)).z, asuint((fxo_tmp_swap_second_s173)).x));
    uint4 fxo_tmp_ssa_s189 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s185)).y, asuint((fxo_tmp_swap_second_s185)).y, asuint((fxo_tmp_swap_second_s185)).y, asuint((fxo_tmp_swap_second_s185)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s176)).y, asuint((fxo_tmp_swap_second_s176)).y, asuint((fxo_tmp_swap_second_s176)).y, asuint((fxo_tmp_swap_second_s176)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s190 = (asuint(asfloat(uint4(fxo_tmp_ssa_s189.w, fxo_tmp_ssa_s189.w, fxo_tmp_ssa_s189.w, fxo_tmp_ssa_s189.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s176)).x, asuint((fxo_tmp_swap_second_s176)).y, asuint((fxo_tmp_swap_second_s176)).z, asuint((fxo_tmp_swap_second_s176)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s185)).x, asuint((fxo_tmp_swap_second_s185)).y, asuint((fxo_tmp_swap_second_s185)).z, asuint((fxo_tmp_swap_second_s185)).x));
    float4 fxo_tmp_swap_second_s191 = (asuint(asfloat(uint4(fxo_tmp_ssa_s189.w, fxo_tmp_ssa_s189.w, fxo_tmp_ssa_s189.w, fxo_tmp_ssa_s189.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s185)).x, asuint((fxo_tmp_swap_second_s185)).y, asuint((fxo_tmp_swap_second_s185)).z, asuint((fxo_tmp_swap_second_s185)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s176)).x, asuint((fxo_tmp_swap_second_s176)).y, asuint((fxo_tmp_swap_second_s176)).z, asuint((fxo_tmp_swap_second_s176)).x));
    uint4 fxo_tmp_ssa_s192 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s172)).y, asuint((fxo_tmp_swap_first_s172)).y, asuint((fxo_tmp_swap_first_s172)).y, asuint((fxo_tmp_swap_first_s172)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s181)).y, asuint((fxo_tmp_swap_first_s181)).y, asuint((fxo_tmp_swap_first_s181)).y, asuint((fxo_tmp_swap_first_s181)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s193 = (asuint(asfloat(uint4(fxo_tmp_ssa_s192.w, fxo_tmp_ssa_s192.w, fxo_tmp_ssa_s192.w, fxo_tmp_ssa_s192.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s181)).x, asuint((fxo_tmp_swap_first_s181)).y, asuint((fxo_tmp_swap_first_s181)).z, asuint((fxo_tmp_swap_first_s181)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s172)).x, asuint((fxo_tmp_swap_first_s172)).y, asuint((fxo_tmp_swap_first_s172)).z, asuint((fxo_tmp_swap_first_s172)).x));
    float4 fxo_tmp_swap_second_s194 = (asuint(asfloat(uint4(fxo_tmp_ssa_s192.w, fxo_tmp_ssa_s192.w, fxo_tmp_ssa_s192.w, fxo_tmp_ssa_s192.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s172)).x, asuint((fxo_tmp_swap_first_s172)).y, asuint((fxo_tmp_swap_first_s172)).z, asuint((fxo_tmp_swap_first_s172)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s181)).x, asuint((fxo_tmp_swap_first_s181)).y, asuint((fxo_tmp_swap_first_s181)).z, asuint((fxo_tmp_swap_first_s181)).x));
    uint4 fxo_tmp_ssa_s195 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s175)).y, asuint((fxo_tmp_swap_first_s175)).y, asuint((fxo_tmp_swap_first_s175)).y, asuint((fxo_tmp_swap_first_s175)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s178)).y, asuint((fxo_tmp_swap_first_s178)).y, asuint((fxo_tmp_swap_first_s178)).y, asuint((fxo_tmp_swap_first_s178)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s196 = (asuint(asfloat(uint4(fxo_tmp_ssa_s195.w, fxo_tmp_ssa_s195.w, fxo_tmp_ssa_s195.w, fxo_tmp_ssa_s195.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s178)).x, asuint((fxo_tmp_swap_first_s178)).y, asuint((fxo_tmp_swap_first_s178)).z, asuint((fxo_tmp_swap_first_s178)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s175)).x, asuint((fxo_tmp_swap_first_s175)).y, asuint((fxo_tmp_swap_first_s175)).z, asuint((fxo_tmp_swap_first_s175)).x));
    float4 fxo_tmp_swap_second_s197 = (asuint(asfloat(uint4(fxo_tmp_ssa_s195.w, fxo_tmp_ssa_s195.w, fxo_tmp_ssa_s195.w, fxo_tmp_ssa_s195.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s175)).x, asuint((fxo_tmp_swap_first_s175)).y, asuint((fxo_tmp_swap_first_s175)).z, asuint((fxo_tmp_swap_first_s175)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s178)).x, asuint((fxo_tmp_swap_first_s178)).y, asuint((fxo_tmp_swap_first_s178)).z, asuint((fxo_tmp_swap_first_s178)).x));
    uint4 fxo_tmp_ssa_s198 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s182)).y, asuint((fxo_tmp_swap_second_s182)).y, asuint((fxo_tmp_swap_second_s182)).y, asuint((fxo_tmp_swap_second_s182)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s188)).y, asuint((fxo_tmp_swap_second_s188)).y, asuint((fxo_tmp_swap_second_s188)).y, asuint((fxo_tmp_swap_second_s188)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s199 = (asuint(asfloat(uint4(fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s188)).x, asuint((fxo_tmp_swap_second_s188)).y, asuint((fxo_tmp_swap_second_s188)).z, asuint((fxo_tmp_swap_second_s188)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s182)).x, asuint((fxo_tmp_swap_second_s182)).y, asuint((fxo_tmp_swap_second_s182)).z, asuint((fxo_tmp_swap_second_s182)).x));
    float4 fxo_tmp_swap_second_s200 = (asuint(asfloat(uint4(fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s182)).x, asuint((fxo_tmp_swap_second_s182)).y, asuint((fxo_tmp_swap_second_s182)).z, asuint((fxo_tmp_swap_second_s182)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s188)).x, asuint((fxo_tmp_swap_second_s188)).y, asuint((fxo_tmp_swap_second_s188)).z, asuint((fxo_tmp_swap_second_s188)).x));
    uint4 fxo_tmp_ssa_s201 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s190)).y, asuint((fxo_tmp_swap_first_s190)).y, asuint((fxo_tmp_swap_first_s190)).y, asuint((fxo_tmp_swap_first_s190)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s187)).y, asuint((fxo_tmp_swap_first_s187)).y, asuint((fxo_tmp_swap_first_s187)).y, asuint((fxo_tmp_swap_first_s187)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s202 = (asuint(asfloat(uint4(fxo_tmp_ssa_s201.w, fxo_tmp_ssa_s201.w, fxo_tmp_ssa_s201.w, fxo_tmp_ssa_s201.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s187)).x, asuint((fxo_tmp_swap_first_s187)).y, asuint((fxo_tmp_swap_first_s187)).z, asuint((fxo_tmp_swap_first_s187)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s190)).x, asuint((fxo_tmp_swap_first_s190)).y, asuint((fxo_tmp_swap_first_s190)).z, asuint((fxo_tmp_swap_first_s190)).x));
    float4 fxo_tmp_swap_second_s203 = (asuint(asfloat(uint4(fxo_tmp_ssa_s201.w, fxo_tmp_ssa_s201.w, fxo_tmp_ssa_s201.w, fxo_tmp_ssa_s201.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s190)).x, asuint((fxo_tmp_swap_first_s190)).y, asuint((fxo_tmp_swap_first_s190)).z, asuint((fxo_tmp_swap_first_s190)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s187)).x, asuint((fxo_tmp_swap_first_s187)).y, asuint((fxo_tmp_swap_first_s187)).z, asuint((fxo_tmp_swap_first_s187)).x));
    uint4 fxo_tmp_ssa_s204 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s197)).y, asuint((fxo_tmp_swap_second_s197)).y, asuint((fxo_tmp_swap_second_s197)).y, asuint((fxo_tmp_swap_second_s197)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s194)).y, asuint((fxo_tmp_swap_second_s194)).y, asuint((fxo_tmp_swap_second_s194)).y, asuint((fxo_tmp_swap_second_s194)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s205 = (asuint(asfloat(uint4(fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s194)).x, asuint((fxo_tmp_swap_second_s194)).y, asuint((fxo_tmp_swap_second_s194)).z, asuint((fxo_tmp_swap_second_s194)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s197)).x, asuint((fxo_tmp_swap_second_s197)).y, asuint((fxo_tmp_swap_second_s197)).z, asuint((fxo_tmp_swap_second_s197)).x));
    float4 fxo_tmp_swap_second_s206 = (asuint(asfloat(uint4(fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s197)).x, asuint((fxo_tmp_swap_second_s197)).y, asuint((fxo_tmp_swap_second_s197)).z, asuint((fxo_tmp_swap_second_s197)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s194)).x, asuint((fxo_tmp_swap_second_s194)).y, asuint((fxo_tmp_swap_second_s194)).z, asuint((fxo_tmp_swap_second_s194)).x));
    uint4 fxo_tmp_ssa_s207 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s196)).y, asuint((fxo_tmp_swap_first_s196)).y, asuint((fxo_tmp_swap_first_s196)).y, asuint((fxo_tmp_swap_first_s196)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s184)).y, asuint((fxo_tmp_swap_first_s184)).y, asuint((fxo_tmp_swap_first_s184)).y, asuint((fxo_tmp_swap_first_s184)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s208 = (asuint(asfloat(uint4(fxo_tmp_ssa_s207.w, fxo_tmp_ssa_s207.w, fxo_tmp_ssa_s207.w, fxo_tmp_ssa_s207.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s184)).x, asuint((fxo_tmp_swap_first_s184)).y, asuint((fxo_tmp_swap_first_s184)).z, asuint((fxo_tmp_swap_first_s184)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s196)).x, asuint((fxo_tmp_swap_first_s196)).y, asuint((fxo_tmp_swap_first_s196)).z, asuint((fxo_tmp_swap_first_s196)).x));
    float4 fxo_tmp_swap_second_s209 = (asuint(asfloat(uint4(fxo_tmp_ssa_s207.w, fxo_tmp_ssa_s207.w, fxo_tmp_ssa_s207.w, fxo_tmp_ssa_s207.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s196)).x, asuint((fxo_tmp_swap_first_s196)).y, asuint((fxo_tmp_swap_first_s196)).z, asuint((fxo_tmp_swap_first_s196)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s184)).x, asuint((fxo_tmp_swap_first_s184)).y, asuint((fxo_tmp_swap_first_s184)).z, asuint((fxo_tmp_swap_first_s184)).x));
    uint4 fxo_tmp_ssa_s210 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s191)).y, asuint((fxo_tmp_swap_second_s191)).y, asuint((fxo_tmp_swap_second_s191)).y, asuint((fxo_tmp_swap_second_s191)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s200)).y, asuint((fxo_tmp_swap_second_s200)).y, asuint((fxo_tmp_swap_second_s200)).y, asuint((fxo_tmp_swap_second_s200)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s211 = (asuint(asfloat(uint4(fxo_tmp_ssa_s210.w, fxo_tmp_ssa_s210.w, fxo_tmp_ssa_s210.w, fxo_tmp_ssa_s210.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s200)).x, asuint((fxo_tmp_swap_second_s200)).y, asuint((fxo_tmp_swap_second_s200)).z, asuint((fxo_tmp_swap_second_s200)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s191)).x, asuint((fxo_tmp_swap_second_s191)).y, asuint((fxo_tmp_swap_second_s191)).z, asuint((fxo_tmp_swap_second_s191)).x));
    float4 fxo_tmp_swap_second_s212 = (asuint(asfloat(uint4(fxo_tmp_ssa_s210.w, fxo_tmp_ssa_s210.w, fxo_tmp_ssa_s210.w, fxo_tmp_ssa_s210.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s191)).x, asuint((fxo_tmp_swap_second_s191)).y, asuint((fxo_tmp_swap_second_s191)).z, asuint((fxo_tmp_swap_second_s191)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s200)).x, asuint((fxo_tmp_swap_second_s200)).y, asuint((fxo_tmp_swap_second_s200)).z, asuint((fxo_tmp_swap_second_s200)).x));
    uint4 fxo_tmp_ssa_s213 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s209)).y, asuint((fxo_tmp_swap_second_s209)).y, asuint((fxo_tmp_swap_second_s209)).y, asuint((fxo_tmp_swap_second_s209)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s199)).y, asuint((fxo_tmp_swap_first_s199)).y, asuint((fxo_tmp_swap_first_s199)).y, asuint((fxo_tmp_swap_first_s199)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s214 = (asuint(asfloat(uint4(fxo_tmp_ssa_s213.w, fxo_tmp_ssa_s213.w, fxo_tmp_ssa_s213.w, fxo_tmp_ssa_s213.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s199)).x, asuint((fxo_tmp_swap_first_s199)).y, asuint((fxo_tmp_swap_first_s199)).z, asuint((fxo_tmp_swap_first_s199)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s209)).x, asuint((fxo_tmp_swap_second_s209)).y, asuint((fxo_tmp_swap_second_s209)).z, asuint((fxo_tmp_swap_second_s209)).x));
    float4 fxo_tmp_swap_second_s215 = (asuint(asfloat(uint4(fxo_tmp_ssa_s213.w, fxo_tmp_ssa_s213.w, fxo_tmp_ssa_s213.w, fxo_tmp_ssa_s213.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s209)).x, asuint((fxo_tmp_swap_second_s209)).y, asuint((fxo_tmp_swap_second_s209)).z, asuint((fxo_tmp_swap_second_s209)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s199)).x, asuint((fxo_tmp_swap_first_s199)).y, asuint((fxo_tmp_swap_first_s199)).z, asuint((fxo_tmp_swap_first_s199)).x));
    uint4 fxo_tmp_ssa_s216 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s208)).y, asuint((fxo_tmp_swap_first_s208)).y, asuint((fxo_tmp_swap_first_s208)).y, asuint((fxo_tmp_swap_first_s208)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s193)).y, asuint((fxo_tmp_swap_first_s193)).y, asuint((fxo_tmp_swap_first_s193)).y, asuint((fxo_tmp_swap_first_s193)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s217 = (asuint(asfloat(uint4(fxo_tmp_ssa_s216.w, fxo_tmp_ssa_s216.w, fxo_tmp_ssa_s216.w, fxo_tmp_ssa_s216.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s193)).x, asuint((fxo_tmp_swap_first_s193)).y, asuint((fxo_tmp_swap_first_s193)).z, asuint((fxo_tmp_swap_first_s193)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s208)).x, asuint((fxo_tmp_swap_first_s208)).y, asuint((fxo_tmp_swap_first_s208)).z, asuint((fxo_tmp_swap_first_s208)).x));
    float4 fxo_tmp_swap_second_s218 = (asuint(asfloat(uint4(fxo_tmp_ssa_s216.w, fxo_tmp_ssa_s216.w, fxo_tmp_ssa_s216.w, fxo_tmp_ssa_s216.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s208)).x, asuint((fxo_tmp_swap_first_s208)).y, asuint((fxo_tmp_swap_first_s208)).z, asuint((fxo_tmp_swap_first_s208)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s193)).x, asuint((fxo_tmp_swap_first_s193)).y, asuint((fxo_tmp_swap_first_s193)).z, asuint((fxo_tmp_swap_first_s193)).x));
    uint4 fxo_tmp_ssa_s219 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s206)).y, asuint((fxo_tmp_swap_second_s206)).y, asuint((fxo_tmp_swap_second_s206)).y, asuint((fxo_tmp_swap_second_s206)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s211)).y, asuint((fxo_tmp_swap_first_s211)).y, asuint((fxo_tmp_swap_first_s211)).y, asuint((fxo_tmp_swap_first_s211)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s220 = (asuint(asfloat(uint4(fxo_tmp_ssa_s219.w, fxo_tmp_ssa_s219.w, fxo_tmp_ssa_s219.w, fxo_tmp_ssa_s219.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s211)).x, asuint((fxo_tmp_swap_first_s211)).y, asuint((fxo_tmp_swap_first_s211)).z, asuint((fxo_tmp_swap_first_s211)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s206)).x, asuint((fxo_tmp_swap_second_s206)).y, asuint((fxo_tmp_swap_second_s206)).z, asuint((fxo_tmp_swap_second_s206)).x));
    float4 fxo_tmp_swap_second_s221 = (asuint(asfloat(uint4(fxo_tmp_ssa_s219.w, fxo_tmp_ssa_s219.w, fxo_tmp_ssa_s219.w, fxo_tmp_ssa_s219.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s206)).x, asuint((fxo_tmp_swap_second_s206)).y, asuint((fxo_tmp_swap_second_s206)).z, asuint((fxo_tmp_swap_second_s206)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s211)).x, asuint((fxo_tmp_swap_first_s211)).y, asuint((fxo_tmp_swap_first_s211)).z, asuint((fxo_tmp_swap_first_s211)).x));
    uint4 fxo_tmp_ssa_s222 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s215)).y, asuint((fxo_tmp_swap_second_s215)).y, asuint((fxo_tmp_swap_second_s215)).y, asuint((fxo_tmp_swap_second_s215)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s203)).y, asuint((fxo_tmp_swap_second_s203)).y, asuint((fxo_tmp_swap_second_s203)).y, asuint((fxo_tmp_swap_second_s203)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s223 = (asuint(asfloat(uint4(fxo_tmp_ssa_s222.w, fxo_tmp_ssa_s222.w, fxo_tmp_ssa_s222.w, fxo_tmp_ssa_s222.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s203)).x, asuint((fxo_tmp_swap_second_s203)).y, asuint((fxo_tmp_swap_second_s203)).z, asuint((fxo_tmp_swap_second_s203)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s215)).x, asuint((fxo_tmp_swap_second_s215)).y, asuint((fxo_tmp_swap_second_s215)).z, asuint((fxo_tmp_swap_second_s215)).x));
    float4 fxo_tmp_swap_second_s224 = (asuint(asfloat(uint4(fxo_tmp_ssa_s222.w, fxo_tmp_ssa_s222.w, fxo_tmp_ssa_s222.w, fxo_tmp_ssa_s222.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s215)).x, asuint((fxo_tmp_swap_second_s215)).y, asuint((fxo_tmp_swap_second_s215)).z, asuint((fxo_tmp_swap_second_s215)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s203)).x, asuint((fxo_tmp_swap_second_s203)).y, asuint((fxo_tmp_swap_second_s203)).z, asuint((fxo_tmp_swap_second_s203)).x));
    uint4 fxo_tmp_ssa_s225 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s218)).y, asuint((fxo_tmp_swap_second_s218)).y, asuint((fxo_tmp_swap_second_s218)).y, asuint((fxo_tmp_swap_second_s218)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s202)).y, asuint((fxo_tmp_swap_first_s202)).y, asuint((fxo_tmp_swap_first_s202)).y, asuint((fxo_tmp_swap_first_s202)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s226 = (asuint(asfloat(uint4(fxo_tmp_ssa_s225.w, fxo_tmp_ssa_s225.w, fxo_tmp_ssa_s225.w, fxo_tmp_ssa_s225.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s202)).x, asuint((fxo_tmp_swap_first_s202)).y, asuint((fxo_tmp_swap_first_s202)).z, asuint((fxo_tmp_swap_first_s202)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s218)).x, asuint((fxo_tmp_swap_second_s218)).y, asuint((fxo_tmp_swap_second_s218)).z, asuint((fxo_tmp_swap_second_s218)).x));
    float4 fxo_tmp_swap_second_s227 = (asuint(asfloat(uint4(fxo_tmp_ssa_s225.w, fxo_tmp_ssa_s225.w, fxo_tmp_ssa_s225.w, fxo_tmp_ssa_s225.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s218)).x, asuint((fxo_tmp_swap_second_s218)).y, asuint((fxo_tmp_swap_second_s218)).z, asuint((fxo_tmp_swap_second_s218)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s202)).x, asuint((fxo_tmp_swap_first_s202)).y, asuint((fxo_tmp_swap_first_s202)).z, asuint((fxo_tmp_swap_first_s202)).x));
    uint4 fxo_tmp_ssa_s228 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s205)).y, asuint((fxo_tmp_swap_first_s205)).y, asuint((fxo_tmp_swap_first_s205)).y, asuint((fxo_tmp_swap_first_s205)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s214)).y, asuint((fxo_tmp_swap_first_s214)).y, asuint((fxo_tmp_swap_first_s214)).y, asuint((fxo_tmp_swap_first_s214)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s229 = (asuint(asfloat(uint4(fxo_tmp_ssa_s228.w, fxo_tmp_ssa_s228.w, fxo_tmp_ssa_s228.w, fxo_tmp_ssa_s228.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s214)).x, asuint((fxo_tmp_swap_first_s214)).y, asuint((fxo_tmp_swap_first_s214)).z, asuint((fxo_tmp_swap_first_s214)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s205)).x, asuint((fxo_tmp_swap_first_s205)).y, asuint((fxo_tmp_swap_first_s205)).z, asuint((fxo_tmp_swap_first_s205)).x));
    float4 fxo_tmp_swap_second_s230 = (asuint(asfloat(uint4(fxo_tmp_ssa_s228.w, fxo_tmp_ssa_s228.w, fxo_tmp_ssa_s228.w, fxo_tmp_ssa_s228.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s205)).x, asuint((fxo_tmp_swap_first_s205)).y, asuint((fxo_tmp_swap_first_s205)).z, asuint((fxo_tmp_swap_first_s205)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s214)).x, asuint((fxo_tmp_swap_first_s214)).y, asuint((fxo_tmp_swap_first_s214)).z, asuint((fxo_tmp_swap_first_s214)).x));
    uint4 fxo_tmp_ssa_s231 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s224)).y, asuint((fxo_tmp_swap_second_s224)).y, asuint((fxo_tmp_swap_second_s224)).y, asuint((fxo_tmp_swap_second_s224)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s221)).y, asuint((fxo_tmp_swap_second_s221)).y, asuint((fxo_tmp_swap_second_s221)).y, asuint((fxo_tmp_swap_second_s221)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s232 = (asuint(asfloat(uint4(fxo_tmp_ssa_s231.w, fxo_tmp_ssa_s231.w, fxo_tmp_ssa_s231.w, fxo_tmp_ssa_s231.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s221)).x, asuint((fxo_tmp_swap_second_s221)).y, asuint((fxo_tmp_swap_second_s221)).z, asuint((fxo_tmp_swap_second_s221)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s224)).x, asuint((fxo_tmp_swap_second_s224)).y, asuint((fxo_tmp_swap_second_s224)).z, asuint((fxo_tmp_swap_second_s224)).x));
    float4 fxo_tmp_swap_second_s233 = (asuint(asfloat(uint4(fxo_tmp_ssa_s231.w, fxo_tmp_ssa_s231.w, fxo_tmp_ssa_s231.w, fxo_tmp_ssa_s231.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s224)).x, asuint((fxo_tmp_swap_second_s224)).y, asuint((fxo_tmp_swap_second_s224)).z, asuint((fxo_tmp_swap_second_s224)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s221)).x, asuint((fxo_tmp_swap_second_s221)).y, asuint((fxo_tmp_swap_second_s221)).z, asuint((fxo_tmp_swap_second_s221)).x));
    uint4 fxo_tmp_ssa_s234 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s220)).y, asuint((fxo_tmp_swap_first_s220)).y, asuint((fxo_tmp_swap_first_s220)).y, asuint((fxo_tmp_swap_first_s220)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s223)).y, asuint((fxo_tmp_swap_first_s223)).y, asuint((fxo_tmp_swap_first_s223)).y, asuint((fxo_tmp_swap_first_s223)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s235 = (asuint(asfloat(uint4(fxo_tmp_ssa_s234.w, fxo_tmp_ssa_s234.w, fxo_tmp_ssa_s234.w, fxo_tmp_ssa_s234.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s223)).x, asuint((fxo_tmp_swap_first_s223)).y, asuint((fxo_tmp_swap_first_s223)).z, asuint((fxo_tmp_swap_first_s223)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s220)).x, asuint((fxo_tmp_swap_first_s220)).y, asuint((fxo_tmp_swap_first_s220)).z, asuint((fxo_tmp_swap_first_s220)).x));
    float4 fxo_tmp_swap_second_s236 = (asuint(asfloat(uint4(fxo_tmp_ssa_s234.w, fxo_tmp_ssa_s234.w, fxo_tmp_ssa_s234.w, fxo_tmp_ssa_s234.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s220)).x, asuint((fxo_tmp_swap_first_s220)).y, asuint((fxo_tmp_swap_first_s220)).z, asuint((fxo_tmp_swap_first_s220)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s223)).x, asuint((fxo_tmp_swap_first_s223)).y, asuint((fxo_tmp_swap_first_s223)).z, asuint((fxo_tmp_swap_first_s223)).x));
    uint4 fxo_tmp_ssa_s237 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s230)).y, asuint((fxo_tmp_swap_second_s230)).y, asuint((fxo_tmp_swap_second_s230)).y, asuint((fxo_tmp_swap_second_s230)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s227)).y, asuint((fxo_tmp_swap_second_s227)).y, asuint((fxo_tmp_swap_second_s227)).y, asuint((fxo_tmp_swap_second_s227)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s238 = (asuint(asfloat(uint4(fxo_tmp_ssa_s237.w, fxo_tmp_ssa_s237.w, fxo_tmp_ssa_s237.w, fxo_tmp_ssa_s237.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s227)).x, asuint((fxo_tmp_swap_second_s227)).y, asuint((fxo_tmp_swap_second_s227)).z, asuint((fxo_tmp_swap_second_s227)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s230)).x, asuint((fxo_tmp_swap_second_s230)).y, asuint((fxo_tmp_swap_second_s230)).z, asuint((fxo_tmp_swap_second_s230)).x));
    float4 fxo_tmp_swap_second_s239 = (asuint(asfloat(uint4(fxo_tmp_ssa_s237.w, fxo_tmp_ssa_s237.w, fxo_tmp_ssa_s237.w, fxo_tmp_ssa_s237.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s230)).x, asuint((fxo_tmp_swap_second_s230)).y, asuint((fxo_tmp_swap_second_s230)).z, asuint((fxo_tmp_swap_second_s230)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s227)).x, asuint((fxo_tmp_swap_second_s227)).y, asuint((fxo_tmp_swap_second_s227)).z, asuint((fxo_tmp_swap_second_s227)).x));
    uint4 fxo_tmp_ssa_s240 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s226)).y, asuint((fxo_tmp_swap_first_s226)).y, asuint((fxo_tmp_swap_first_s226)).y, asuint((fxo_tmp_swap_first_s226)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s229)).y, asuint((fxo_tmp_swap_first_s229)).y, asuint((fxo_tmp_swap_first_s229)).y, asuint((fxo_tmp_swap_first_s229)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s241 = (asuint(asfloat(uint4(fxo_tmp_ssa_s240.w, fxo_tmp_ssa_s240.w, fxo_tmp_ssa_s240.w, fxo_tmp_ssa_s240.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s229)).x, asuint((fxo_tmp_swap_first_s229)).y, asuint((fxo_tmp_swap_first_s229)).z, asuint((fxo_tmp_swap_first_s229)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s226)).x, asuint((fxo_tmp_swap_first_s226)).y, asuint((fxo_tmp_swap_first_s226)).z, asuint((fxo_tmp_swap_first_s226)).x));
    float4 fxo_tmp_swap_second_s242 = (asuint(asfloat(uint4(fxo_tmp_ssa_s240.w, fxo_tmp_ssa_s240.w, fxo_tmp_ssa_s240.w, fxo_tmp_ssa_s240.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s226)).x, asuint((fxo_tmp_swap_first_s226)).y, asuint((fxo_tmp_swap_first_s226)).z, asuint((fxo_tmp_swap_first_s226)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s229)).x, asuint((fxo_tmp_swap_first_s229)).y, asuint((fxo_tmp_swap_first_s229)).z, asuint((fxo_tmp_swap_first_s229)).x));
    uint4 fxo_tmp_ssa_s243 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s236)).y, asuint((fxo_tmp_swap_second_s236)).y, asuint((fxo_tmp_swap_second_s236)).y, asuint((fxo_tmp_swap_second_s236)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s232)).y, asuint((fxo_tmp_swap_first_s232)).y, asuint((fxo_tmp_swap_first_s232)).y, asuint((fxo_tmp_swap_first_s232)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s244 = (asuint(asfloat(uint4(fxo_tmp_ssa_s243.w, fxo_tmp_ssa_s243.w, fxo_tmp_ssa_s243.w, fxo_tmp_ssa_s243.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s232)).x, asuint((fxo_tmp_swap_first_s232)).y, asuint((fxo_tmp_swap_first_s232)).z, asuint((fxo_tmp_swap_first_s232)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s236)).x, asuint((fxo_tmp_swap_second_s236)).y, asuint((fxo_tmp_swap_second_s236)).z, asuint((fxo_tmp_swap_second_s236)).x));
    float4 fxo_tmp_swap_second_s245 = (asuint(asfloat(uint4(fxo_tmp_ssa_s243.w, fxo_tmp_ssa_s243.w, fxo_tmp_ssa_s243.w, fxo_tmp_ssa_s243.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s236)).x, asuint((fxo_tmp_swap_second_s236)).y, asuint((fxo_tmp_swap_second_s236)).z, asuint((fxo_tmp_swap_second_s236)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s232)).x, asuint((fxo_tmp_swap_first_s232)).y, asuint((fxo_tmp_swap_first_s232)).z, asuint((fxo_tmp_swap_first_s232)).x));
    uint4 fxo_tmp_ssa_s246 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s235)).y, asuint((fxo_tmp_swap_first_s235)).y, asuint((fxo_tmp_swap_first_s235)).y, asuint((fxo_tmp_swap_first_s235)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s239)).y, asuint((fxo_tmp_swap_second_s239)).y, asuint((fxo_tmp_swap_second_s239)).y, asuint((fxo_tmp_swap_second_s239)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s247 = (asuint(asfloat(uint4(fxo_tmp_ssa_s246.w, fxo_tmp_ssa_s246.w, fxo_tmp_ssa_s246.w, fxo_tmp_ssa_s246.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s239)).x, asuint((fxo_tmp_swap_second_s239)).y, asuint((fxo_tmp_swap_second_s239)).z, asuint((fxo_tmp_swap_second_s239)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s235)).x, asuint((fxo_tmp_swap_first_s235)).y, asuint((fxo_tmp_swap_first_s235)).z, asuint((fxo_tmp_swap_first_s235)).x));
    float4 fxo_tmp_swap_second_s248 = (asuint(asfloat(uint4(fxo_tmp_ssa_s246.w, fxo_tmp_ssa_s246.w, fxo_tmp_ssa_s246.w, fxo_tmp_ssa_s246.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s235)).x, asuint((fxo_tmp_swap_first_s235)).y, asuint((fxo_tmp_swap_first_s235)).z, asuint((fxo_tmp_swap_first_s235)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s239)).x, asuint((fxo_tmp_swap_second_s239)).y, asuint((fxo_tmp_swap_second_s239)).z, asuint((fxo_tmp_swap_second_s239)).x));
    uint4 fxo_tmp_ssa_s249 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s242)).y, asuint((fxo_tmp_swap_second_s242)).y, asuint((fxo_tmp_swap_second_s242)).y, asuint((fxo_tmp_swap_second_s242)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s238)).y, asuint((fxo_tmp_swap_first_s238)).y, asuint((fxo_tmp_swap_first_s238)).y, asuint((fxo_tmp_swap_first_s238)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s250 = (asuint(asfloat(uint4(fxo_tmp_ssa_s249.w, fxo_tmp_ssa_s249.w, fxo_tmp_ssa_s249.w, fxo_tmp_ssa_s249.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s238)).x, asuint((fxo_tmp_swap_first_s238)).y, asuint((fxo_tmp_swap_first_s238)).z, asuint((fxo_tmp_swap_first_s238)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s242)).x, asuint((fxo_tmp_swap_second_s242)).y, asuint((fxo_tmp_swap_second_s242)).z, asuint((fxo_tmp_swap_second_s242)).x));
    float4 fxo_tmp_swap_second_s251 = (asuint(asfloat(uint4(fxo_tmp_ssa_s249.w, fxo_tmp_ssa_s249.w, fxo_tmp_ssa_s249.w, fxo_tmp_ssa_s249.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s242)).x, asuint((fxo_tmp_swap_second_s242)).y, asuint((fxo_tmp_swap_second_s242)).z, asuint((fxo_tmp_swap_second_s242)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s238)).x, asuint((fxo_tmp_swap_first_s238)).y, asuint((fxo_tmp_swap_first_s238)).z, asuint((fxo_tmp_swap_first_s238)).x));
    uint4 fxo_tmp_ssa_s252 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s248)).y, asuint((fxo_tmp_swap_second_s248)).y, asuint((fxo_tmp_swap_second_s248)).y, asuint((fxo_tmp_swap_second_s248)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s244)).y, asuint((fxo_tmp_swap_first_s244)).y, asuint((fxo_tmp_swap_first_s244)).y, asuint((fxo_tmp_swap_first_s244)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s253 = (asuint(asfloat(uint4(fxo_tmp_ssa_s252.w, fxo_tmp_ssa_s252.w, fxo_tmp_ssa_s252.w, fxo_tmp_ssa_s252.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s244)).x, asuint((fxo_tmp_swap_first_s244)).y, asuint((fxo_tmp_swap_first_s244)).z, asuint((fxo_tmp_swap_first_s244)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s248)).x, asuint((fxo_tmp_swap_second_s248)).y, asuint((fxo_tmp_swap_second_s248)).z, asuint((fxo_tmp_swap_second_s248)).x));
    float4 fxo_tmp_swap_second_s254 = (asuint(asfloat(uint4(fxo_tmp_ssa_s252.w, fxo_tmp_ssa_s252.w, fxo_tmp_ssa_s252.w, fxo_tmp_ssa_s252.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s248)).x, asuint((fxo_tmp_swap_second_s248)).y, asuint((fxo_tmp_swap_second_s248)).z, asuint((fxo_tmp_swap_second_s248)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s244)).x, asuint((fxo_tmp_swap_first_s244)).y, asuint((fxo_tmp_swap_first_s244)).z, asuint((fxo_tmp_swap_first_s244)).x));
    uint4 fxo_tmp_ssa_s255 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s251)).y, asuint((fxo_tmp_swap_second_s251)).y, asuint((fxo_tmp_swap_second_s251)).y, asuint((fxo_tmp_swap_second_s251)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s247)).y, asuint((fxo_tmp_swap_first_s247)).y, asuint((fxo_tmp_swap_first_s247)).y, asuint((fxo_tmp_swap_first_s247)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s256 = (asuint(asfloat(uint4(fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s247)).x, asuint((fxo_tmp_swap_first_s247)).y, asuint((fxo_tmp_swap_first_s247)).z, asuint((fxo_tmp_swap_first_s247)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s251)).x, asuint((fxo_tmp_swap_second_s251)).y, asuint((fxo_tmp_swap_second_s251)).z, asuint((fxo_tmp_swap_second_s251)).x));
    float4 fxo_tmp_swap_second_s257 = (asuint(asfloat(uint4(fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s251)).x, asuint((fxo_tmp_swap_second_s251)).y, asuint((fxo_tmp_swap_second_s251)).z, asuint((fxo_tmp_swap_second_s251)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s247)).x, asuint((fxo_tmp_swap_first_s247)).y, asuint((fxo_tmp_swap_first_s247)).z, asuint((fxo_tmp_swap_first_s247)).x));
    r0.w = fxo_tmp_ssa_s255.w;
    r2.xyz = asuint((fxo_tmp_swap_first_s217)).xyz;
    r3.xyz = asuint((fxo_tmp_swap_first_s241)).xyz;
    r4.xyz = asuint((fxo_tmp_swap_first_s250)).xyz;
    r5.yzw = fxo_tmp_ssa_s164.yzw;
    r6.xyz = asuint((fxo_tmp_swap_first_s256)).xyz;
    r7.xyz = asuint((fxo_tmp_swap_second_s257)).xyz;
    r8.xyz = asuint((fxo_tmp_swap_first_s253)).xyz;
    r9.xyz = asuint((fxo_tmp_swap_second_s254)).xyz;
    r10.xyz = asuint((fxo_tmp_swap_second_s245)).xyz;
    r11.xyz = asuint((fxo_tmp_swap_second_s233)).xyz;
    r12.xyz = asuint((fxo_tmp_swap_second_s212)).xyz;
    x0[10].xyz = (asfloat(r12.xyzx)).xyz;
    x0[11].xyz = (asfloat(r11.xyzx)).xyz;
    x0[12].xyz = (asfloat(r10.xyzx)).xyz;
    x0[13].xyz = (asfloat(r9.xyzx)).xyz;
    x0[14].xyz = (asfloat(r8.xyzx)).xyz;
    x0[15].xyz = (asfloat(r7.xyzx)).xyz;
    x0[16].xyz = (asfloat(r6.xyzx)).xyz;
    x0[17].xyz = (asfloat(r4.xyzx)).xyz;
    x0[18].xyz = (asfloat(r3.xyzx)).xyz;
    x0[19].xyz = (asfloat(r2.xyzx)).xyz;
    bool4 fxo_expr_22 = (asint((0u).xxxx) < asint(r5.xxxx));
    float4 fxo_expr_23 = asfloat((fxo_expr_22) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_1 = (asuint(uint4(asuint(fxo_expr_23).w, asuint(fxo_expr_23).w, asuint(fxo_expr_23).w, asuint(fxo_expr_23).w)) | asuint(uint4(r0.z, r0.z, r0.z, r0.z)));
    r0.z = fxo_ssa_1.z;
    r0.w = asuint(asfloat(((asint((0u).xxxx) < asint(r5.xxxx))) ? 0xffffffffu : 0u)).w;
    x5[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    uint4 fxo_tmp_ssa_s261 = (asint(((0u - asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx))));
    r0.w = fxo_tmp_ssa_s261.w;
    if (asuint((r0.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s640 = (asfloat(r1.yyyy) * float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]).xyzx);
        uint4 fxo_tmp_ssa_s641 = asuint((fxo_tmp_precise_s640));
        r2.xyz = fxo_tmp_ssa_s641.xyz;
        precise float4 fxo_tmp_precise_s642 = mad(asfloat(r1.xxxx), float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s643 = asuint((fxo_tmp_precise_s642));
        r2.xyz = fxo_tmp_ssa_s643.xyz;
        precise float4 fxo_tmp_precise_s644 = mad(asfloat(r1.wwww), float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s645 = asuint((fxo_tmp_precise_s644));
        r2.xyz = fxo_tmp_ssa_s645.xyz;
        r3.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((2u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_tmp_precise_s646 = (asfloat(r2.wwww) * asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s647 = asuint((fxo_tmp_precise_s646));
        r2.xyz = fxo_tmp_ssa_s647.xyz;
        r4.xyz = asuint(((1.0f / asfloat(r2.xyzx)))).xyz;
        r2.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_tmp_precise_s648 = (asfloat(r2.wwww) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s649 = asuint((fxo_tmp_precise_s648));
        r4.xyz = fxo_tmp_ssa_s649.xyz;
        r2.w = (asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.w = (asint((r0.wwww + r2.wwww))).w;
        r0.w = (asint((r0.wwww + (4294967295u).xxxx))).w;
        x6[0].x = (asfloat(r2.wwww)).x;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_tmp_precise_s650 = ((-asfloat(r3.xyzx)) + asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s651 = asuint((fxo_tmp_precise_s650));
        r5.xyz = fxo_tmp_ssa_s651.xyz;
        precise float4 fxo_tmp_precise_s652 = (asfloat(r4.xyzx) * asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s653 = asuint((fxo_tmp_precise_s652));
        r5.xyz = fxo_tmp_ssa_s653.xyz;
        precise float4 fxo_tmp_precise_s654 = ((-asfloat(r3.xyzx)) + asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s655 = asuint((fxo_tmp_precise_s654));
        r6.xyz = fxo_tmp_ssa_s655.xyz;
        precise float4 fxo_tmp_precise_s656 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s657 = asuint((fxo_tmp_precise_s656));
        r6.xyz = fxo_tmp_ssa_s657.xyz;
        r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r3.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
        r3.w = asuint((max(asfloat(r7.zzzz), asfloat(r3.wwww)))).w;
        r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r4.w = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).w;
        r4.w = asuint((min(asfloat(r5.zzzz), asfloat(r4.wwww)))).w;
        r5.x = asuint((asfloat((((0.0f).xxxx < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).x;
        r3.w = asuint((asfloat(((asfloat(r4.wwww) >= asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
        r3.w = ((r3.wwww & r5.xxxx)).w;
        if (asuint((r3.wwww).x) != 0u) {
            r3.w = asuint((asfloat(((asuint(r2.wwww) >= asuint(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((r3.wwww).x) != 0u) {
                r3.w = (asint((r5.wwww + asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx)))).w;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                r3.w = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).w;
                r5.z = r7.wwww.z;
                r5.xy = r8.zwzz.xy;
                precise float4 fxo_tmp_precise_s658 = ((-asfloat(r7.yzxy)) + asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s659 = asuint((fxo_tmp_precise_s658));
                r5.xyz = fxo_tmp_ssa_s659.xyz;
                r8.z = r9.xxxx.z;
                precise float4 fxo_tmp_precise_s660 = ((-asfloat(r7.xyzx)) + asfloat(r8.xyzx));
                uint4 fxo_tmp_ssa_s661 = asuint((fxo_tmp_precise_s660));
                r6.xyz = fxo_tmp_ssa_s661.xyz;
                precise float4 fxo_tmp_precise_s662 = (asfloat(r2.zxyz) * asfloat(r6.yzxy));
                uint4 fxo_tmp_ssa_s663 = asuint((fxo_tmp_precise_s662));
                r8.xyz = fxo_tmp_ssa_s663.xyz;
                precise float4 fxo_tmp_precise_s664 = mad(asfloat(r2.yzxy), asfloat(r6.zxyz), (-asfloat(r8.xyzx)));
                uint4 fxo_tmp_ssa_s665 = asuint((fxo_tmp_precise_s664));
                r8.xyz = fxo_tmp_ssa_s665.xyz;
                r4.w = asuint((dot(asfloat(r5.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                r7.w = asuint((asfloat(((abs(asfloat(r4.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                r4.w = asuint(((1.0f / asfloat(r4.wwww)))).w;
                precise float4 fxo_tmp_precise_s666 = (asfloat(r3.zxyz) + (-asfloat(r7.zxyz)));
                uint4 fxo_tmp_ssa_s667 = asuint((fxo_tmp_precise_s666));
                r7.xyz = fxo_tmp_ssa_s667.xyz;
                r8.x = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s668 = (asfloat(r4.wwww) * asfloat(r8.xxxx));
                uint4 fxo_tmp_ssa_s669 = asuint((fxo_tmp_precise_s668));
                r8.y = fxo_tmp_ssa_s669.y;
                r8.z = asuint((asfloat(((asfloat(r8.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                r8.y = asuint((asfloat((((1.0f).xxxx < asfloat(r8.yyyy))) ? 0xffffffffu : 0u))).y;
                r8.y = ((uint4)((asuint(r8.yyyy) | asuint(r8.zzzz)))).y;
                precise float4 fxo_tmp_precise_s670 = (asfloat(r5.xyzx) * asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s671 = asuint((fxo_tmp_precise_s670));
                r10.xyz = fxo_tmp_ssa_s671.xyz;
                precise float4 fxo_tmp_precise_s672 = mad(asfloat(r7.zxyz), asfloat(r5.yzxy), (-asfloat(r10.xyzx)));
                uint4 fxo_tmp_ssa_s673 = asuint((fxo_tmp_precise_s672));
                r5.xyz = fxo_tmp_ssa_s673.xyz;
                r7.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s674 = (asfloat(r4.wwww) * asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s675 = asuint((fxo_tmp_precise_s674));
                r7.x = fxo_tmp_ssa_s675.x;
                r7.y = asuint((asfloat(((asfloat(r7.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_tmp_precise_s676 = mad(asfloat(r8.xxxx), asfloat(r4.wwww), asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s677 = asuint((fxo_tmp_precise_s676));
                r7.x = fxo_tmp_ssa_s677.x;
                r7.x = asuint((asfloat((((1.0f).xxxx < asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).x;
                r7.x = ((uint4)((asuint(r7.xxxx) | asuint(r7.yyyy)))).x;
                r5.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s678 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s679 = asuint((fxo_tmp_precise_s678));
                r5.y = fxo_tmp_ssa_s679.y;
                r5.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
                r4.w = ((uint4)((asuint(r8.yyyy) | asuint(r7.xxxx)))).w;
                r5.xy = asuint((asuint(asfloat(r4.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.yzyy))).xy;
                r7.yz = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r5.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r4.w = asuint((dot(asfloat(r9.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                r7.w = asuint((abs(asfloat(r4.wwww)))).w;
                r3.w = asuint((float4(asint(r3.wwww)))).w;
                precise float4 fxo_tmp_precise_s680 = (asfloat(r3.wwww) + (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s681 = asuint((fxo_tmp_precise_s680));
                r7.x = fxo_tmp_ssa_s681.x;
                r5.xyz = asuint((asuint(asfloat(r7.zzzz)) != 0u ? asfloat(r7.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x5[0].xyz = (asfloat(r5.xyzx)).xyz;
                r3.w = ((r7.zzzz & (1u).xxxx)).w;
                r4.w = asuint(((0.0f).xxxx)).w;
            }
            else {
                r5.x = (asint((r2.wwww + r5.wwww))).x;
                x6[0].x = (asfloat(r5.xxxx)).x;
                r5.x = (asint((r2.wwww + r6.wwww))).x;
                x6[1].x = (asfloat(r5.xxxx)).x;
                r3.w = asuint(((0.0f).xxxx)).w;
                r4.w = asuint(((asfloat(2u)).xxxx)).w;
            }
        }
        else {
            r3.w = asuint(((0.0f).xxxx)).w;
            r4.w = asuint(((0.0f).xxxx)).w;
        }
        r5.x = r3.wwww.x;
        r5.y = r4.wwww.y;
        while (true) {
            r5.z = asuint((asfloat(((asuint((0u).xxxx) >= asuint(r5.yyyy))) ? 0xffffffffu : 0u))).z;
            if (asuint((r5.zzzz).x) != 0u) {
                break;
            }
            r5.z = (asint((r5.yyyy + (4294967295u).xxxx))).z;
            r5.w = asuint((x6[asuint((asfloat(r5.zzzz)).x)].xxxx)).w;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_tmp_precise_s682 = ((-asfloat(r3.xyzx)) + asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s683 = asuint((fxo_tmp_precise_s682));
            r6.xyz = fxo_tmp_ssa_s683.xyz;
            precise float4 fxo_tmp_precise_s684 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s685 = asuint((fxo_tmp_precise_s684));
            r6.xyz = fxo_tmp_ssa_s685.xyz;
            precise float4 fxo_tmp_precise_s686 = ((-asfloat(r3.xyzx)) + asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s687 = asuint((fxo_tmp_precise_s686));
            r7.xyz = fxo_tmp_ssa_s687.xyz;
            precise float4 fxo_tmp_precise_s688 = (asfloat(r4.xyzx) * asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s689 = asuint((fxo_tmp_precise_s688));
            r7.xyz = fxo_tmp_ssa_s689.xyz;
            r8.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r8.x = asuint((max(asfloat(r8.yyyy), asfloat(r8.xxxx)))).x;
            r8.x = asuint((max(asfloat(r8.zzzz), asfloat(r8.xxxx)))).x;
            r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r6.x = asuint((min(asfloat(r6.yyyy), asfloat(r6.xxxx)))).x;
            r6.x = asuint((min(asfloat(r6.zzzz), asfloat(r6.xxxx)))).x;
            r6.y = asuint((asfloat((((0.0f).xxxx < asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
            r6.x = asuint((asfloat(((asfloat(r6.xxxx) >= asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
            r6.x = ((r6.xxxx & r6.yyyy)).x;
            if (asuint((r6.xxxx).x) != 0u) {
                r5.w = asuint((asfloat(((asuint(r5.wwww) >= asuint(r0.wwww))) ? 0xffffffffu : 0u))).w;
                if (asuint((r5.wwww).x) != 0u) {
                    r5.w = (asint((r6.wwww + asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx)))).w;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = r8.wwww.z;
                    r6.xy = r9.zwzz.xy;
                    precise float4 fxo_tmp_precise_s690 = ((-asfloat(r8.yzxy)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s691 = asuint((fxo_tmp_precise_s690));
                    r6.xyz = fxo_tmp_ssa_s691.xyz;
                    r9.z = r10.xxxx.z;
                    precise float4 fxo_tmp_precise_s692 = ((-asfloat(r8.xyzx)) + asfloat(r9.xyzx));
                    uint4 fxo_tmp_ssa_s693 = asuint((fxo_tmp_precise_s692));
                    r7.xyz = fxo_tmp_ssa_s693.xyz;
                    precise float4 fxo_tmp_precise_s694 = (asfloat(r2.zxyz) * asfloat(r7.yzxy));
                    uint4 fxo_tmp_ssa_s695 = asuint((fxo_tmp_precise_s694));
                    r9.xyz = fxo_tmp_ssa_s695.xyz;
                    precise float4 fxo_tmp_precise_s696 = mad(asfloat(r2.yzxy), asfloat(r7.zxyz), (-asfloat(r9.xyzx)));
                    uint4 fxo_tmp_ssa_s697 = asuint((fxo_tmp_precise_s696));
                    r9.xyz = fxo_tmp_ssa_s697.xyz;
                    r8.w = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r9.xyzx).xyz).xxxx)).w;
                    r9.w = asuint((asfloat(((abs(asfloat(r8.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r8.w = asuint(((1.0f / asfloat(r8.wwww)))).w;
                    precise float4 fxo_tmp_precise_s698 = (asfloat(r3.zxyz) + (-asfloat(r8.zxyz)));
                    uint4 fxo_tmp_ssa_s699 = asuint((fxo_tmp_precise_s698));
                    r8.xyz = fxo_tmp_ssa_s699.xyz;
                    r9.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r9.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s700 = (asfloat(r8.wwww) * asfloat(r9.xxxx));
                    uint4 fxo_tmp_ssa_s701 = asuint((fxo_tmp_precise_s700));
                    r9.y = fxo_tmp_ssa_s701.y;
                    r9.z = asuint((asfloat(((asfloat(r9.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                    r9.y = asuint((asfloat((((1.0f).xxxx < asfloat(r9.yyyy))) ? 0xffffffffu : 0u))).y;
                    r9.y = ((uint4)((asuint(r9.yyyy) | asuint(r9.zzzz)))).y;
                    precise float4 fxo_tmp_precise_s702 = (asfloat(r6.xyzx) * asfloat(r8.xyzx));
                    uint4 fxo_tmp_ssa_s703 = asuint((fxo_tmp_precise_s702));
                    r11.xyz = fxo_tmp_ssa_s703.xyz;
                    precise float4 fxo_tmp_precise_s704 = mad(asfloat(r8.zxyz), asfloat(r6.yzxy), (-asfloat(r11.xyzx)));
                    uint4 fxo_tmp_ssa_s705 = asuint((fxo_tmp_precise_s704));
                    r6.xyz = fxo_tmp_ssa_s705.xyz;
                    r8.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s706 = (asfloat(r8.wwww) * asfloat(r8.xxxx));
                    uint4 fxo_tmp_ssa_s707 = asuint((fxo_tmp_precise_s706));
                    r8.x = fxo_tmp_ssa_s707.x;
                    r8.y = asuint((asfloat(((asfloat(r8.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_tmp_precise_s708 = mad(asfloat(r9.xxxx), asfloat(r8.wwww), asfloat(r8.xxxx));
                    uint4 fxo_tmp_ssa_s709 = asuint((fxo_tmp_precise_s708));
                    r8.x = fxo_tmp_ssa_s709.x;
                    r8.x = asuint((asfloat((((1.0f).xxxx < asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).x;
                    r8.x = ((uint4)((asuint(r8.xxxx) | asuint(r8.yyyy)))).x;
                    r6.x = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s710 = (asfloat(r8.wwww) * asfloat(r6.xxxx));
                    uint4 fxo_tmp_ssa_s711 = asuint((fxo_tmp_precise_s710));
                    r6.y = fxo_tmp_ssa_s711.y;
                    r6.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r6.yyyy))) ? 0xffffffffu : 0u))).z;
                    r6.x = ((uint4)((asuint(r9.yyyy) | asuint(r8.xxxx)))).x;
                    r6.xy = asuint((asuint(asfloat(r6.xxxx)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r6.yzyy))).xy;
                    r8.yz = asuint((asuint(asfloat(r9.wwww)) != 0u ? asfloat(r6.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((r8.zzzz).x) != 0u) {
                        r5.w = asuint((asfloat(uint4(g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).w;
                        r6.x = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).x;
                        r8.w = asuint((abs(asfloat(r6.xxxx)))).w;
                        r6.x = (asint((r5.xxxx + (1u).xxxx))).x;
                        r5.w = asuint((float4(asint(r5.wwww)))).w;
                        precise float4 fxo_tmp_precise_s712 = (asfloat(r5.wwww) + (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s713 = asuint((fxo_tmp_precise_s712));
                        r8.x = fxo_tmp_ssa_s713.x;
                        x5[asuint((asfloat(r5.xxxx)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.w = asuint((asfloat(((asint(r6.xxxx) == asint((10u).xxxx))) ? 0xffffffffu : 0u))).w;
                        if (asuint((r5.wwww).x) != 0u) {
                            r5.x = asuint(((asfloat(10u)).xxxx)).x;
                            break;
                        }
                        r5.x = r6.xxxx.x;
                    }
                    r5.y = r5.zzzz.y;
                }
                else {
                    r5.w = asuint((asfloat(((asuint(r5.zzzz) < asuint((31u).xxxx))) ? 0xffffffffu : 0u))).w;
                    if (asuint((r5.wwww).x) != 0u) {
                        r5.w = (asint((r2.wwww + r6.wwww))).w;
                        x6[asuint((asfloat(r5.zzzz)).x)].x = (asfloat(r5.wwww)).x;
                        r5.w = (asint((r5.yyyy + (1u).xxxx))).w;
                        r6.x = (asint((r2.wwww + r7.wwww))).x;
                        x6[asuint((asfloat(r5.yyyy)).x)].x = (asfloat(r6.xxxx)).x;
                        r5.y = r5.wwww.y;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r5.y = r5.zzzz.y;
            }
        }
    }
    else {
        r5.x = asuint(((0.0f).xxxx)).x;
    }
    uint4 fxo_tmp_ssa_s262 = asuint((x5[0].xyzx));
    uint4 fxo_tmp_ssa_s263 = asuint((x5[1].xyzx));
    uint4 fxo_tmp_ssa_s264 = asuint((x5[2].xyzx));
    uint4 fxo_tmp_ssa_s265 = asuint((x5[3].xxyz));
    uint4 fxo_tmp_ssa_s266 = asuint((x5[4].xyzx));
    uint4 fxo_tmp_ssa_s267 = asuint((x5[5].xyzx));
    uint4 fxo_tmp_ssa_s268 = asuint((x5[6].xyzx));
    uint4 fxo_tmp_ssa_s269 = asuint((x5[7].xyzx));
    uint4 fxo_tmp_ssa_s270 = asuint((x5[8].xyzx));
    uint4 fxo_tmp_ssa_s271 = asuint((x5[9].xyzx));
    uint4 fxo_tmp_ssa_s272 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.y)) < asfloat(uint4(fxo_tmp_ssa_s262.y, fxo_tmp_ssa_s262.y, fxo_tmp_ssa_s262.y, fxo_tmp_ssa_s262.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s273 = (asuint(asfloat(uint4(fxo_tmp_ssa_s272.w, fxo_tmp_ssa_s272.w, fxo_tmp_ssa_s272.w, fxo_tmp_ssa_s272.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s262.x, fxo_tmp_ssa_s262.y, fxo_tmp_ssa_s262.z, fxo_tmp_ssa_s262.x)) : asfloat(uint4(fxo_tmp_ssa_s270.x, fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.z, fxo_tmp_ssa_s270.x));
    float4 fxo_tmp_swap_second_s274 = (asuint(asfloat(uint4(fxo_tmp_ssa_s272.w, fxo_tmp_ssa_s272.w, fxo_tmp_ssa_s272.w, fxo_tmp_ssa_s272.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s270.x, fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.z, fxo_tmp_ssa_s270.x)) : asfloat(uint4(fxo_tmp_ssa_s262.x, fxo_tmp_ssa_s262.y, fxo_tmp_ssa_s262.z, fxo_tmp_ssa_s262.x));
    uint4 fxo_tmp_ssa_s275 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s271.y, fxo_tmp_ssa_s271.y, fxo_tmp_ssa_s271.y, fxo_tmp_ssa_s271.y)) < asfloat(uint4(fxo_tmp_ssa_s263.y, fxo_tmp_ssa_s263.y, fxo_tmp_ssa_s263.y, fxo_tmp_ssa_s263.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s276 = (asuint(asfloat(uint4(fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s263.x, fxo_tmp_ssa_s263.y, fxo_tmp_ssa_s263.z, fxo_tmp_ssa_s263.x)) : asfloat(uint4(fxo_tmp_ssa_s271.x, fxo_tmp_ssa_s271.y, fxo_tmp_ssa_s271.z, fxo_tmp_ssa_s271.x));
    float4 fxo_tmp_swap_second_s277 = (asuint(asfloat(uint4(fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s271.x, fxo_tmp_ssa_s271.y, fxo_tmp_ssa_s271.z, fxo_tmp_ssa_s271.x)) : asfloat(uint4(fxo_tmp_ssa_s263.x, fxo_tmp_ssa_s263.y, fxo_tmp_ssa_s263.z, fxo_tmp_ssa_s263.x));
    uint4 fxo_tmp_ssa_s278 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s269.y, fxo_tmp_ssa_s269.y, fxo_tmp_ssa_s269.y, fxo_tmp_ssa_s269.y)) < asfloat(uint4(fxo_tmp_ssa_s264.y, fxo_tmp_ssa_s264.y, fxo_tmp_ssa_s264.y, fxo_tmp_ssa_s264.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s279 = (asuint(asfloat(uint4(fxo_tmp_ssa_s278.w, fxo_tmp_ssa_s278.w, fxo_tmp_ssa_s278.w, fxo_tmp_ssa_s278.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s264.x, fxo_tmp_ssa_s264.y, fxo_tmp_ssa_s264.z, fxo_tmp_ssa_s264.x)) : asfloat(uint4(fxo_tmp_ssa_s269.x, fxo_tmp_ssa_s269.y, fxo_tmp_ssa_s269.z, fxo_tmp_ssa_s269.x));
    float4 fxo_tmp_swap_second_s280 = (asuint(asfloat(uint4(fxo_tmp_ssa_s278.w, fxo_tmp_ssa_s278.w, fxo_tmp_ssa_s278.w, fxo_tmp_ssa_s278.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s269.x, fxo_tmp_ssa_s269.y, fxo_tmp_ssa_s269.z, fxo_tmp_ssa_s269.x)) : asfloat(uint4(fxo_tmp_ssa_s264.x, fxo_tmp_ssa_s264.y, fxo_tmp_ssa_s264.z, fxo_tmp_ssa_s264.x));
    uint4 fxo_tmp_ssa_s281 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s267.y, fxo_tmp_ssa_s267.y, fxo_tmp_ssa_s267.y, fxo_tmp_ssa_s267.y)) < asfloat(uint4(fxo_tmp_ssa_s265.z, fxo_tmp_ssa_s265.z, fxo_tmp_ssa_s265.z, fxo_tmp_ssa_s265.z)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s282 = (asuint(asfloat(uint4(fxo_tmp_ssa_s281.w, fxo_tmp_ssa_s281.w, fxo_tmp_ssa_s281.w, fxo_tmp_ssa_s281.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s265.y, fxo_tmp_ssa_s265.z, fxo_tmp_ssa_s265.w, fxo_tmp_ssa_s265.y)) : asfloat(uint4(fxo_tmp_ssa_s267.x, fxo_tmp_ssa_s267.y, fxo_tmp_ssa_s267.z, fxo_tmp_ssa_s267.x));
    float4 fxo_tmp_swap_second_s283 = (asuint(asfloat(uint4(fxo_tmp_ssa_s281.w, fxo_tmp_ssa_s281.w, fxo_tmp_ssa_s281.w, fxo_tmp_ssa_s281.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s267.x, fxo_tmp_ssa_s267.y, fxo_tmp_ssa_s267.z, fxo_tmp_ssa_s267.x)) : asfloat(uint4(fxo_tmp_ssa_s265.y, fxo_tmp_ssa_s265.z, fxo_tmp_ssa_s265.w, fxo_tmp_ssa_s265.y));
    uint4 fxo_tmp_ssa_s284 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s268.y, fxo_tmp_ssa_s268.y, fxo_tmp_ssa_s268.y, fxo_tmp_ssa_s268.y)) < asfloat(uint4(fxo_tmp_ssa_s266.y, fxo_tmp_ssa_s266.y, fxo_tmp_ssa_s266.y, fxo_tmp_ssa_s266.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s285 = (asuint(asfloat(uint4(fxo_tmp_ssa_s284.w, fxo_tmp_ssa_s284.w, fxo_tmp_ssa_s284.w, fxo_tmp_ssa_s284.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s266.x, fxo_tmp_ssa_s266.y, fxo_tmp_ssa_s266.z, fxo_tmp_ssa_s266.x)) : asfloat(uint4(fxo_tmp_ssa_s268.x, fxo_tmp_ssa_s268.y, fxo_tmp_ssa_s268.z, fxo_tmp_ssa_s268.x));
    float4 fxo_tmp_swap_second_s286 = (asuint(asfloat(uint4(fxo_tmp_ssa_s284.w, fxo_tmp_ssa_s284.w, fxo_tmp_ssa_s284.w, fxo_tmp_ssa_s284.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s268.x, fxo_tmp_ssa_s268.y, fxo_tmp_ssa_s268.z, fxo_tmp_ssa_s268.x)) : asfloat(uint4(fxo_tmp_ssa_s266.x, fxo_tmp_ssa_s266.y, fxo_tmp_ssa_s266.z, fxo_tmp_ssa_s266.x));
    uint4 fxo_tmp_ssa_s287 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s280)).y, asuint((fxo_tmp_swap_second_s280)).y, asuint((fxo_tmp_swap_second_s280)).y, asuint((fxo_tmp_swap_second_s280)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s274)).y, asuint((fxo_tmp_swap_second_s274)).y, asuint((fxo_tmp_swap_second_s274)).y, asuint((fxo_tmp_swap_second_s274)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s288 = (asuint(asfloat(uint4(fxo_tmp_ssa_s287.w, fxo_tmp_ssa_s287.w, fxo_tmp_ssa_s287.w, fxo_tmp_ssa_s287.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s274)).x, asuint((fxo_tmp_swap_second_s274)).y, asuint((fxo_tmp_swap_second_s274)).z, asuint((fxo_tmp_swap_second_s274)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s280)).x, asuint((fxo_tmp_swap_second_s280)).y, asuint((fxo_tmp_swap_second_s280)).z, asuint((fxo_tmp_swap_second_s280)).x));
    float4 fxo_tmp_swap_second_s289 = (asuint(asfloat(uint4(fxo_tmp_ssa_s287.w, fxo_tmp_ssa_s287.w, fxo_tmp_ssa_s287.w, fxo_tmp_ssa_s287.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s280)).x, asuint((fxo_tmp_swap_second_s280)).y, asuint((fxo_tmp_swap_second_s280)).z, asuint((fxo_tmp_swap_second_s280)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s274)).x, asuint((fxo_tmp_swap_second_s274)).y, asuint((fxo_tmp_swap_second_s274)).z, asuint((fxo_tmp_swap_second_s274)).x));
    uint4 fxo_tmp_ssa_s290 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s286)).y, asuint((fxo_tmp_swap_second_s286)).y, asuint((fxo_tmp_swap_second_s286)).y, asuint((fxo_tmp_swap_second_s286)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s277)).y, asuint((fxo_tmp_swap_second_s277)).y, asuint((fxo_tmp_swap_second_s277)).y, asuint((fxo_tmp_swap_second_s277)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s291 = (asuint(asfloat(uint4(fxo_tmp_ssa_s290.w, fxo_tmp_ssa_s290.w, fxo_tmp_ssa_s290.w, fxo_tmp_ssa_s290.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s277)).x, asuint((fxo_tmp_swap_second_s277)).y, asuint((fxo_tmp_swap_second_s277)).z, asuint((fxo_tmp_swap_second_s277)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s286)).x, asuint((fxo_tmp_swap_second_s286)).y, asuint((fxo_tmp_swap_second_s286)).z, asuint((fxo_tmp_swap_second_s286)).x));
    float4 fxo_tmp_swap_second_s292 = (asuint(asfloat(uint4(fxo_tmp_ssa_s290.w, fxo_tmp_ssa_s290.w, fxo_tmp_ssa_s290.w, fxo_tmp_ssa_s290.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s286)).x, asuint((fxo_tmp_swap_second_s286)).y, asuint((fxo_tmp_swap_second_s286)).z, asuint((fxo_tmp_swap_second_s286)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s277)).x, asuint((fxo_tmp_swap_second_s277)).y, asuint((fxo_tmp_swap_second_s277)).z, asuint((fxo_tmp_swap_second_s277)).x));
    uint4 fxo_tmp_ssa_s293 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s273)).y, asuint((fxo_tmp_swap_first_s273)).y, asuint((fxo_tmp_swap_first_s273)).y, asuint((fxo_tmp_swap_first_s273)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s282)).y, asuint((fxo_tmp_swap_first_s282)).y, asuint((fxo_tmp_swap_first_s282)).y, asuint((fxo_tmp_swap_first_s282)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s294 = (asuint(asfloat(uint4(fxo_tmp_ssa_s293.w, fxo_tmp_ssa_s293.w, fxo_tmp_ssa_s293.w, fxo_tmp_ssa_s293.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s282)).x, asuint((fxo_tmp_swap_first_s282)).y, asuint((fxo_tmp_swap_first_s282)).z, asuint((fxo_tmp_swap_first_s282)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s273)).x, asuint((fxo_tmp_swap_first_s273)).y, asuint((fxo_tmp_swap_first_s273)).z, asuint((fxo_tmp_swap_first_s273)).x));
    float4 fxo_tmp_swap_second_s295 = (asuint(asfloat(uint4(fxo_tmp_ssa_s293.w, fxo_tmp_ssa_s293.w, fxo_tmp_ssa_s293.w, fxo_tmp_ssa_s293.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s273)).x, asuint((fxo_tmp_swap_first_s273)).y, asuint((fxo_tmp_swap_first_s273)).z, asuint((fxo_tmp_swap_first_s273)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s282)).x, asuint((fxo_tmp_swap_first_s282)).y, asuint((fxo_tmp_swap_first_s282)).z, asuint((fxo_tmp_swap_first_s282)).x));
    uint4 fxo_tmp_ssa_s296 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s276)).y, asuint((fxo_tmp_swap_first_s276)).y, asuint((fxo_tmp_swap_first_s276)).y, asuint((fxo_tmp_swap_first_s276)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s279)).y, asuint((fxo_tmp_swap_first_s279)).y, asuint((fxo_tmp_swap_first_s279)).y, asuint((fxo_tmp_swap_first_s279)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s297 = (asuint(asfloat(uint4(fxo_tmp_ssa_s296.w, fxo_tmp_ssa_s296.w, fxo_tmp_ssa_s296.w, fxo_tmp_ssa_s296.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s279)).x, asuint((fxo_tmp_swap_first_s279)).y, asuint((fxo_tmp_swap_first_s279)).z, asuint((fxo_tmp_swap_first_s279)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s276)).x, asuint((fxo_tmp_swap_first_s276)).y, asuint((fxo_tmp_swap_first_s276)).z, asuint((fxo_tmp_swap_first_s276)).x));
    float4 fxo_tmp_swap_second_s298 = (asuint(asfloat(uint4(fxo_tmp_ssa_s296.w, fxo_tmp_ssa_s296.w, fxo_tmp_ssa_s296.w, fxo_tmp_ssa_s296.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s276)).x, asuint((fxo_tmp_swap_first_s276)).y, asuint((fxo_tmp_swap_first_s276)).z, asuint((fxo_tmp_swap_first_s276)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s279)).x, asuint((fxo_tmp_swap_first_s279)).y, asuint((fxo_tmp_swap_first_s279)).z, asuint((fxo_tmp_swap_first_s279)).x));
    uint4 fxo_tmp_ssa_s299 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s283)).y, asuint((fxo_tmp_swap_second_s283)).y, asuint((fxo_tmp_swap_second_s283)).y, asuint((fxo_tmp_swap_second_s283)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s289)).y, asuint((fxo_tmp_swap_second_s289)).y, asuint((fxo_tmp_swap_second_s289)).y, asuint((fxo_tmp_swap_second_s289)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s300 = (asuint(asfloat(uint4(fxo_tmp_ssa_s299.w, fxo_tmp_ssa_s299.w, fxo_tmp_ssa_s299.w, fxo_tmp_ssa_s299.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s289)).x, asuint((fxo_tmp_swap_second_s289)).y, asuint((fxo_tmp_swap_second_s289)).z, asuint((fxo_tmp_swap_second_s289)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s283)).x, asuint((fxo_tmp_swap_second_s283)).y, asuint((fxo_tmp_swap_second_s283)).z, asuint((fxo_tmp_swap_second_s283)).x));
    float4 fxo_tmp_swap_second_s301 = (asuint(asfloat(uint4(fxo_tmp_ssa_s299.w, fxo_tmp_ssa_s299.w, fxo_tmp_ssa_s299.w, fxo_tmp_ssa_s299.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s283)).x, asuint((fxo_tmp_swap_second_s283)).y, asuint((fxo_tmp_swap_second_s283)).z, asuint((fxo_tmp_swap_second_s283)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s289)).x, asuint((fxo_tmp_swap_second_s289)).y, asuint((fxo_tmp_swap_second_s289)).z, asuint((fxo_tmp_swap_second_s289)).x));
    uint4 fxo_tmp_ssa_s302 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s291)).y, asuint((fxo_tmp_swap_first_s291)).y, asuint((fxo_tmp_swap_first_s291)).y, asuint((fxo_tmp_swap_first_s291)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s288)).y, asuint((fxo_tmp_swap_first_s288)).y, asuint((fxo_tmp_swap_first_s288)).y, asuint((fxo_tmp_swap_first_s288)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s303 = (asuint(asfloat(uint4(fxo_tmp_ssa_s302.w, fxo_tmp_ssa_s302.w, fxo_tmp_ssa_s302.w, fxo_tmp_ssa_s302.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s288)).x, asuint((fxo_tmp_swap_first_s288)).y, asuint((fxo_tmp_swap_first_s288)).z, asuint((fxo_tmp_swap_first_s288)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s291)).x, asuint((fxo_tmp_swap_first_s291)).y, asuint((fxo_tmp_swap_first_s291)).z, asuint((fxo_tmp_swap_first_s291)).x));
    float4 fxo_tmp_swap_second_s304 = (asuint(asfloat(uint4(fxo_tmp_ssa_s302.w, fxo_tmp_ssa_s302.w, fxo_tmp_ssa_s302.w, fxo_tmp_ssa_s302.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s291)).x, asuint((fxo_tmp_swap_first_s291)).y, asuint((fxo_tmp_swap_first_s291)).z, asuint((fxo_tmp_swap_first_s291)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s288)).x, asuint((fxo_tmp_swap_first_s288)).y, asuint((fxo_tmp_swap_first_s288)).z, asuint((fxo_tmp_swap_first_s288)).x));
    uint4 fxo_tmp_ssa_s305 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s298)).y, asuint((fxo_tmp_swap_second_s298)).y, asuint((fxo_tmp_swap_second_s298)).y, asuint((fxo_tmp_swap_second_s298)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s295)).y, asuint((fxo_tmp_swap_second_s295)).y, asuint((fxo_tmp_swap_second_s295)).y, asuint((fxo_tmp_swap_second_s295)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s306 = (asuint(asfloat(uint4(fxo_tmp_ssa_s305.w, fxo_tmp_ssa_s305.w, fxo_tmp_ssa_s305.w, fxo_tmp_ssa_s305.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s295)).x, asuint((fxo_tmp_swap_second_s295)).y, asuint((fxo_tmp_swap_second_s295)).z, asuint((fxo_tmp_swap_second_s295)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s298)).x, asuint((fxo_tmp_swap_second_s298)).y, asuint((fxo_tmp_swap_second_s298)).z, asuint((fxo_tmp_swap_second_s298)).x));
    float4 fxo_tmp_swap_second_s307 = (asuint(asfloat(uint4(fxo_tmp_ssa_s305.w, fxo_tmp_ssa_s305.w, fxo_tmp_ssa_s305.w, fxo_tmp_ssa_s305.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s298)).x, asuint((fxo_tmp_swap_second_s298)).y, asuint((fxo_tmp_swap_second_s298)).z, asuint((fxo_tmp_swap_second_s298)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s295)).x, asuint((fxo_tmp_swap_second_s295)).y, asuint((fxo_tmp_swap_second_s295)).z, asuint((fxo_tmp_swap_second_s295)).x));
    uint4 fxo_tmp_ssa_s308 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s297)).y, asuint((fxo_tmp_swap_first_s297)).y, asuint((fxo_tmp_swap_first_s297)).y, asuint((fxo_tmp_swap_first_s297)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s285)).y, asuint((fxo_tmp_swap_first_s285)).y, asuint((fxo_tmp_swap_first_s285)).y, asuint((fxo_tmp_swap_first_s285)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s309 = (asuint(asfloat(uint4(fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s285)).x, asuint((fxo_tmp_swap_first_s285)).y, asuint((fxo_tmp_swap_first_s285)).z, asuint((fxo_tmp_swap_first_s285)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s297)).x, asuint((fxo_tmp_swap_first_s297)).y, asuint((fxo_tmp_swap_first_s297)).z, asuint((fxo_tmp_swap_first_s297)).x));
    float4 fxo_tmp_swap_second_s310 = (asuint(asfloat(uint4(fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s297)).x, asuint((fxo_tmp_swap_first_s297)).y, asuint((fxo_tmp_swap_first_s297)).z, asuint((fxo_tmp_swap_first_s297)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s285)).x, asuint((fxo_tmp_swap_first_s285)).y, asuint((fxo_tmp_swap_first_s285)).z, asuint((fxo_tmp_swap_first_s285)).x));
    uint4 fxo_tmp_ssa_s311 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s292)).y, asuint((fxo_tmp_swap_second_s292)).y, asuint((fxo_tmp_swap_second_s292)).y, asuint((fxo_tmp_swap_second_s292)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s301)).y, asuint((fxo_tmp_swap_second_s301)).y, asuint((fxo_tmp_swap_second_s301)).y, asuint((fxo_tmp_swap_second_s301)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s312 = (asuint(asfloat(uint4(fxo_tmp_ssa_s311.w, fxo_tmp_ssa_s311.w, fxo_tmp_ssa_s311.w, fxo_tmp_ssa_s311.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s301)).x, asuint((fxo_tmp_swap_second_s301)).y, asuint((fxo_tmp_swap_second_s301)).z, asuint((fxo_tmp_swap_second_s301)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s292)).x, asuint((fxo_tmp_swap_second_s292)).y, asuint((fxo_tmp_swap_second_s292)).z, asuint((fxo_tmp_swap_second_s292)).x));
    float4 fxo_tmp_swap_second_s313 = (asuint(asfloat(uint4(fxo_tmp_ssa_s311.w, fxo_tmp_ssa_s311.w, fxo_tmp_ssa_s311.w, fxo_tmp_ssa_s311.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s292)).x, asuint((fxo_tmp_swap_second_s292)).y, asuint((fxo_tmp_swap_second_s292)).z, asuint((fxo_tmp_swap_second_s292)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s301)).x, asuint((fxo_tmp_swap_second_s301)).y, asuint((fxo_tmp_swap_second_s301)).z, asuint((fxo_tmp_swap_second_s301)).x));
    uint4 fxo_tmp_ssa_s314 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s310)).y, asuint((fxo_tmp_swap_second_s310)).y, asuint((fxo_tmp_swap_second_s310)).y, asuint((fxo_tmp_swap_second_s310)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s300)).y, asuint((fxo_tmp_swap_first_s300)).y, asuint((fxo_tmp_swap_first_s300)).y, asuint((fxo_tmp_swap_first_s300)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s315 = (asuint(asfloat(uint4(fxo_tmp_ssa_s314.w, fxo_tmp_ssa_s314.w, fxo_tmp_ssa_s314.w, fxo_tmp_ssa_s314.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s300)).x, asuint((fxo_tmp_swap_first_s300)).y, asuint((fxo_tmp_swap_first_s300)).z, asuint((fxo_tmp_swap_first_s300)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s310)).x, asuint((fxo_tmp_swap_second_s310)).y, asuint((fxo_tmp_swap_second_s310)).z, asuint((fxo_tmp_swap_second_s310)).x));
    float4 fxo_tmp_swap_second_s316 = (asuint(asfloat(uint4(fxo_tmp_ssa_s314.w, fxo_tmp_ssa_s314.w, fxo_tmp_ssa_s314.w, fxo_tmp_ssa_s314.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s310)).x, asuint((fxo_tmp_swap_second_s310)).y, asuint((fxo_tmp_swap_second_s310)).z, asuint((fxo_tmp_swap_second_s310)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s300)).x, asuint((fxo_tmp_swap_first_s300)).y, asuint((fxo_tmp_swap_first_s300)).z, asuint((fxo_tmp_swap_first_s300)).x));
    uint4 fxo_tmp_ssa_s317 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s309)).y, asuint((fxo_tmp_swap_first_s309)).y, asuint((fxo_tmp_swap_first_s309)).y, asuint((fxo_tmp_swap_first_s309)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s294)).y, asuint((fxo_tmp_swap_first_s294)).y, asuint((fxo_tmp_swap_first_s294)).y, asuint((fxo_tmp_swap_first_s294)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s318 = (asuint(asfloat(uint4(fxo_tmp_ssa_s317.w, fxo_tmp_ssa_s317.w, fxo_tmp_ssa_s317.w, fxo_tmp_ssa_s317.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s294)).x, asuint((fxo_tmp_swap_first_s294)).y, asuint((fxo_tmp_swap_first_s294)).z, asuint((fxo_tmp_swap_first_s294)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s309)).x, asuint((fxo_tmp_swap_first_s309)).y, asuint((fxo_tmp_swap_first_s309)).z, asuint((fxo_tmp_swap_first_s309)).x));
    float4 fxo_tmp_swap_second_s319 = (asuint(asfloat(uint4(fxo_tmp_ssa_s317.w, fxo_tmp_ssa_s317.w, fxo_tmp_ssa_s317.w, fxo_tmp_ssa_s317.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s309)).x, asuint((fxo_tmp_swap_first_s309)).y, asuint((fxo_tmp_swap_first_s309)).z, asuint((fxo_tmp_swap_first_s309)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s294)).x, asuint((fxo_tmp_swap_first_s294)).y, asuint((fxo_tmp_swap_first_s294)).z, asuint((fxo_tmp_swap_first_s294)).x));
    uint4 fxo_tmp_ssa_s320 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s307)).y, asuint((fxo_tmp_swap_second_s307)).y, asuint((fxo_tmp_swap_second_s307)).y, asuint((fxo_tmp_swap_second_s307)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s312)).y, asuint((fxo_tmp_swap_first_s312)).y, asuint((fxo_tmp_swap_first_s312)).y, asuint((fxo_tmp_swap_first_s312)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s321 = (asuint(asfloat(uint4(fxo_tmp_ssa_s320.w, fxo_tmp_ssa_s320.w, fxo_tmp_ssa_s320.w, fxo_tmp_ssa_s320.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s312)).x, asuint((fxo_tmp_swap_first_s312)).y, asuint((fxo_tmp_swap_first_s312)).z, asuint((fxo_tmp_swap_first_s312)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s307)).x, asuint((fxo_tmp_swap_second_s307)).y, asuint((fxo_tmp_swap_second_s307)).z, asuint((fxo_tmp_swap_second_s307)).x));
    float4 fxo_tmp_swap_second_s322 = (asuint(asfloat(uint4(fxo_tmp_ssa_s320.w, fxo_tmp_ssa_s320.w, fxo_tmp_ssa_s320.w, fxo_tmp_ssa_s320.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s307)).x, asuint((fxo_tmp_swap_second_s307)).y, asuint((fxo_tmp_swap_second_s307)).z, asuint((fxo_tmp_swap_second_s307)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s312)).x, asuint((fxo_tmp_swap_first_s312)).y, asuint((fxo_tmp_swap_first_s312)).z, asuint((fxo_tmp_swap_first_s312)).x));
    uint4 fxo_tmp_ssa_s323 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s316)).y, asuint((fxo_tmp_swap_second_s316)).y, asuint((fxo_tmp_swap_second_s316)).y, asuint((fxo_tmp_swap_second_s316)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s304)).y, asuint((fxo_tmp_swap_second_s304)).y, asuint((fxo_tmp_swap_second_s304)).y, asuint((fxo_tmp_swap_second_s304)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s324 = (asuint(asfloat(uint4(fxo_tmp_ssa_s323.w, fxo_tmp_ssa_s323.w, fxo_tmp_ssa_s323.w, fxo_tmp_ssa_s323.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s304)).x, asuint((fxo_tmp_swap_second_s304)).y, asuint((fxo_tmp_swap_second_s304)).z, asuint((fxo_tmp_swap_second_s304)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s316)).x, asuint((fxo_tmp_swap_second_s316)).y, asuint((fxo_tmp_swap_second_s316)).z, asuint((fxo_tmp_swap_second_s316)).x));
    float4 fxo_tmp_swap_second_s325 = (asuint(asfloat(uint4(fxo_tmp_ssa_s323.w, fxo_tmp_ssa_s323.w, fxo_tmp_ssa_s323.w, fxo_tmp_ssa_s323.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s316)).x, asuint((fxo_tmp_swap_second_s316)).y, asuint((fxo_tmp_swap_second_s316)).z, asuint((fxo_tmp_swap_second_s316)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s304)).x, asuint((fxo_tmp_swap_second_s304)).y, asuint((fxo_tmp_swap_second_s304)).z, asuint((fxo_tmp_swap_second_s304)).x));
    uint4 fxo_tmp_ssa_s326 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s319)).y, asuint((fxo_tmp_swap_second_s319)).y, asuint((fxo_tmp_swap_second_s319)).y, asuint((fxo_tmp_swap_second_s319)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s303)).y, asuint((fxo_tmp_swap_first_s303)).y, asuint((fxo_tmp_swap_first_s303)).y, asuint((fxo_tmp_swap_first_s303)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s327 = (asuint(asfloat(uint4(fxo_tmp_ssa_s326.w, fxo_tmp_ssa_s326.w, fxo_tmp_ssa_s326.w, fxo_tmp_ssa_s326.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s303)).x, asuint((fxo_tmp_swap_first_s303)).y, asuint((fxo_tmp_swap_first_s303)).z, asuint((fxo_tmp_swap_first_s303)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s319)).x, asuint((fxo_tmp_swap_second_s319)).y, asuint((fxo_tmp_swap_second_s319)).z, asuint((fxo_tmp_swap_second_s319)).x));
    float4 fxo_tmp_swap_second_s328 = (asuint(asfloat(uint4(fxo_tmp_ssa_s326.w, fxo_tmp_ssa_s326.w, fxo_tmp_ssa_s326.w, fxo_tmp_ssa_s326.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s319)).x, asuint((fxo_tmp_swap_second_s319)).y, asuint((fxo_tmp_swap_second_s319)).z, asuint((fxo_tmp_swap_second_s319)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s303)).x, asuint((fxo_tmp_swap_first_s303)).y, asuint((fxo_tmp_swap_first_s303)).z, asuint((fxo_tmp_swap_first_s303)).x));
    uint4 fxo_tmp_ssa_s329 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s306)).y, asuint((fxo_tmp_swap_first_s306)).y, asuint((fxo_tmp_swap_first_s306)).y, asuint((fxo_tmp_swap_first_s306)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s315)).y, asuint((fxo_tmp_swap_first_s315)).y, asuint((fxo_tmp_swap_first_s315)).y, asuint((fxo_tmp_swap_first_s315)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s330 = (asuint(asfloat(uint4(fxo_tmp_ssa_s329.w, fxo_tmp_ssa_s329.w, fxo_tmp_ssa_s329.w, fxo_tmp_ssa_s329.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s315)).x, asuint((fxo_tmp_swap_first_s315)).y, asuint((fxo_tmp_swap_first_s315)).z, asuint((fxo_tmp_swap_first_s315)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s306)).x, asuint((fxo_tmp_swap_first_s306)).y, asuint((fxo_tmp_swap_first_s306)).z, asuint((fxo_tmp_swap_first_s306)).x));
    float4 fxo_tmp_swap_second_s331 = (asuint(asfloat(uint4(fxo_tmp_ssa_s329.w, fxo_tmp_ssa_s329.w, fxo_tmp_ssa_s329.w, fxo_tmp_ssa_s329.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s306)).x, asuint((fxo_tmp_swap_first_s306)).y, asuint((fxo_tmp_swap_first_s306)).z, asuint((fxo_tmp_swap_first_s306)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s315)).x, asuint((fxo_tmp_swap_first_s315)).y, asuint((fxo_tmp_swap_first_s315)).z, asuint((fxo_tmp_swap_first_s315)).x));
    uint4 fxo_tmp_ssa_s332 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s325)).y, asuint((fxo_tmp_swap_second_s325)).y, asuint((fxo_tmp_swap_second_s325)).y, asuint((fxo_tmp_swap_second_s325)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s322)).y, asuint((fxo_tmp_swap_second_s322)).y, asuint((fxo_tmp_swap_second_s322)).y, asuint((fxo_tmp_swap_second_s322)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s333 = (asuint(asfloat(uint4(fxo_tmp_ssa_s332.w, fxo_tmp_ssa_s332.w, fxo_tmp_ssa_s332.w, fxo_tmp_ssa_s332.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s322)).x, asuint((fxo_tmp_swap_second_s322)).y, asuint((fxo_tmp_swap_second_s322)).z, asuint((fxo_tmp_swap_second_s322)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s325)).x, asuint((fxo_tmp_swap_second_s325)).y, asuint((fxo_tmp_swap_second_s325)).z, asuint((fxo_tmp_swap_second_s325)).x));
    float4 fxo_tmp_swap_second_s334 = (asuint(asfloat(uint4(fxo_tmp_ssa_s332.w, fxo_tmp_ssa_s332.w, fxo_tmp_ssa_s332.w, fxo_tmp_ssa_s332.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s325)).x, asuint((fxo_tmp_swap_second_s325)).y, asuint((fxo_tmp_swap_second_s325)).z, asuint((fxo_tmp_swap_second_s325)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s322)).x, asuint((fxo_tmp_swap_second_s322)).y, asuint((fxo_tmp_swap_second_s322)).z, asuint((fxo_tmp_swap_second_s322)).x));
    uint4 fxo_tmp_ssa_s335 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s321)).y, asuint((fxo_tmp_swap_first_s321)).y, asuint((fxo_tmp_swap_first_s321)).y, asuint((fxo_tmp_swap_first_s321)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s324)).y, asuint((fxo_tmp_swap_first_s324)).y, asuint((fxo_tmp_swap_first_s324)).y, asuint((fxo_tmp_swap_first_s324)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s336 = (asuint(asfloat(uint4(fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s324)).x, asuint((fxo_tmp_swap_first_s324)).y, asuint((fxo_tmp_swap_first_s324)).z, asuint((fxo_tmp_swap_first_s324)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s321)).x, asuint((fxo_tmp_swap_first_s321)).y, asuint((fxo_tmp_swap_first_s321)).z, asuint((fxo_tmp_swap_first_s321)).x));
    float4 fxo_tmp_swap_second_s337 = (asuint(asfloat(uint4(fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s321)).x, asuint((fxo_tmp_swap_first_s321)).y, asuint((fxo_tmp_swap_first_s321)).z, asuint((fxo_tmp_swap_first_s321)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s324)).x, asuint((fxo_tmp_swap_first_s324)).y, asuint((fxo_tmp_swap_first_s324)).z, asuint((fxo_tmp_swap_first_s324)).x));
    uint4 fxo_tmp_ssa_s338 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s331)).y, asuint((fxo_tmp_swap_second_s331)).y, asuint((fxo_tmp_swap_second_s331)).y, asuint((fxo_tmp_swap_second_s331)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s328)).y, asuint((fxo_tmp_swap_second_s328)).y, asuint((fxo_tmp_swap_second_s328)).y, asuint((fxo_tmp_swap_second_s328)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s339 = (asuint(asfloat(uint4(fxo_tmp_ssa_s338.w, fxo_tmp_ssa_s338.w, fxo_tmp_ssa_s338.w, fxo_tmp_ssa_s338.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s328)).x, asuint((fxo_tmp_swap_second_s328)).y, asuint((fxo_tmp_swap_second_s328)).z, asuint((fxo_tmp_swap_second_s328)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s331)).x, asuint((fxo_tmp_swap_second_s331)).y, asuint((fxo_tmp_swap_second_s331)).z, asuint((fxo_tmp_swap_second_s331)).x));
    float4 fxo_tmp_swap_second_s340 = (asuint(asfloat(uint4(fxo_tmp_ssa_s338.w, fxo_tmp_ssa_s338.w, fxo_tmp_ssa_s338.w, fxo_tmp_ssa_s338.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s331)).x, asuint((fxo_tmp_swap_second_s331)).y, asuint((fxo_tmp_swap_second_s331)).z, asuint((fxo_tmp_swap_second_s331)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s328)).x, asuint((fxo_tmp_swap_second_s328)).y, asuint((fxo_tmp_swap_second_s328)).z, asuint((fxo_tmp_swap_second_s328)).x));
    uint4 fxo_tmp_ssa_s341 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s327)).y, asuint((fxo_tmp_swap_first_s327)).y, asuint((fxo_tmp_swap_first_s327)).y, asuint((fxo_tmp_swap_first_s327)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s330)).y, asuint((fxo_tmp_swap_first_s330)).y, asuint((fxo_tmp_swap_first_s330)).y, asuint((fxo_tmp_swap_first_s330)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s342 = (asuint(asfloat(uint4(fxo_tmp_ssa_s341.w, fxo_tmp_ssa_s341.w, fxo_tmp_ssa_s341.w, fxo_tmp_ssa_s341.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s330)).x, asuint((fxo_tmp_swap_first_s330)).y, asuint((fxo_tmp_swap_first_s330)).z, asuint((fxo_tmp_swap_first_s330)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s327)).x, asuint((fxo_tmp_swap_first_s327)).y, asuint((fxo_tmp_swap_first_s327)).z, asuint((fxo_tmp_swap_first_s327)).x));
    float4 fxo_tmp_swap_second_s343 = (asuint(asfloat(uint4(fxo_tmp_ssa_s341.w, fxo_tmp_ssa_s341.w, fxo_tmp_ssa_s341.w, fxo_tmp_ssa_s341.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s327)).x, asuint((fxo_tmp_swap_first_s327)).y, asuint((fxo_tmp_swap_first_s327)).z, asuint((fxo_tmp_swap_first_s327)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s330)).x, asuint((fxo_tmp_swap_first_s330)).y, asuint((fxo_tmp_swap_first_s330)).z, asuint((fxo_tmp_swap_first_s330)).x));
    uint4 fxo_tmp_ssa_s344 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s337)).y, asuint((fxo_tmp_swap_second_s337)).y, asuint((fxo_tmp_swap_second_s337)).y, asuint((fxo_tmp_swap_second_s337)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s333)).y, asuint((fxo_tmp_swap_first_s333)).y, asuint((fxo_tmp_swap_first_s333)).y, asuint((fxo_tmp_swap_first_s333)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s345 = (asuint(asfloat(uint4(fxo_tmp_ssa_s344.w, fxo_tmp_ssa_s344.w, fxo_tmp_ssa_s344.w, fxo_tmp_ssa_s344.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s333)).x, asuint((fxo_tmp_swap_first_s333)).y, asuint((fxo_tmp_swap_first_s333)).z, asuint((fxo_tmp_swap_first_s333)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s337)).x, asuint((fxo_tmp_swap_second_s337)).y, asuint((fxo_tmp_swap_second_s337)).z, asuint((fxo_tmp_swap_second_s337)).x));
    float4 fxo_tmp_swap_second_s346 = (asuint(asfloat(uint4(fxo_tmp_ssa_s344.w, fxo_tmp_ssa_s344.w, fxo_tmp_ssa_s344.w, fxo_tmp_ssa_s344.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s337)).x, asuint((fxo_tmp_swap_second_s337)).y, asuint((fxo_tmp_swap_second_s337)).z, asuint((fxo_tmp_swap_second_s337)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s333)).x, asuint((fxo_tmp_swap_first_s333)).y, asuint((fxo_tmp_swap_first_s333)).z, asuint((fxo_tmp_swap_first_s333)).x));
    uint4 fxo_tmp_ssa_s347 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s336)).y, asuint((fxo_tmp_swap_first_s336)).y, asuint((fxo_tmp_swap_first_s336)).y, asuint((fxo_tmp_swap_first_s336)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s340)).y, asuint((fxo_tmp_swap_second_s340)).y, asuint((fxo_tmp_swap_second_s340)).y, asuint((fxo_tmp_swap_second_s340)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s348 = (asuint(asfloat(uint4(fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s340)).x, asuint((fxo_tmp_swap_second_s340)).y, asuint((fxo_tmp_swap_second_s340)).z, asuint((fxo_tmp_swap_second_s340)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s336)).x, asuint((fxo_tmp_swap_first_s336)).y, asuint((fxo_tmp_swap_first_s336)).z, asuint((fxo_tmp_swap_first_s336)).x));
    float4 fxo_tmp_swap_second_s349 = (asuint(asfloat(uint4(fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s336)).x, asuint((fxo_tmp_swap_first_s336)).y, asuint((fxo_tmp_swap_first_s336)).z, asuint((fxo_tmp_swap_first_s336)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s340)).x, asuint((fxo_tmp_swap_second_s340)).y, asuint((fxo_tmp_swap_second_s340)).z, asuint((fxo_tmp_swap_second_s340)).x));
    uint4 fxo_tmp_ssa_s350 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s343)).y, asuint((fxo_tmp_swap_second_s343)).y, asuint((fxo_tmp_swap_second_s343)).y, asuint((fxo_tmp_swap_second_s343)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s339)).y, asuint((fxo_tmp_swap_first_s339)).y, asuint((fxo_tmp_swap_first_s339)).y, asuint((fxo_tmp_swap_first_s339)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s351 = (asuint(asfloat(uint4(fxo_tmp_ssa_s350.w, fxo_tmp_ssa_s350.w, fxo_tmp_ssa_s350.w, fxo_tmp_ssa_s350.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s339)).x, asuint((fxo_tmp_swap_first_s339)).y, asuint((fxo_tmp_swap_first_s339)).z, asuint((fxo_tmp_swap_first_s339)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s343)).x, asuint((fxo_tmp_swap_second_s343)).y, asuint((fxo_tmp_swap_second_s343)).z, asuint((fxo_tmp_swap_second_s343)).x));
    float4 fxo_tmp_swap_second_s352 = (asuint(asfloat(uint4(fxo_tmp_ssa_s350.w, fxo_tmp_ssa_s350.w, fxo_tmp_ssa_s350.w, fxo_tmp_ssa_s350.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s343)).x, asuint((fxo_tmp_swap_second_s343)).y, asuint((fxo_tmp_swap_second_s343)).z, asuint((fxo_tmp_swap_second_s343)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s339)).x, asuint((fxo_tmp_swap_first_s339)).y, asuint((fxo_tmp_swap_first_s339)).z, asuint((fxo_tmp_swap_first_s339)).x));
    uint4 fxo_tmp_ssa_s353 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s349)).y, asuint((fxo_tmp_swap_second_s349)).y, asuint((fxo_tmp_swap_second_s349)).y, asuint((fxo_tmp_swap_second_s349)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s345)).y, asuint((fxo_tmp_swap_first_s345)).y, asuint((fxo_tmp_swap_first_s345)).y, asuint((fxo_tmp_swap_first_s345)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s354 = (asuint(asfloat(uint4(fxo_tmp_ssa_s353.w, fxo_tmp_ssa_s353.w, fxo_tmp_ssa_s353.w, fxo_tmp_ssa_s353.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s345)).x, asuint((fxo_tmp_swap_first_s345)).y, asuint((fxo_tmp_swap_first_s345)).z, asuint((fxo_tmp_swap_first_s345)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s349)).x, asuint((fxo_tmp_swap_second_s349)).y, asuint((fxo_tmp_swap_second_s349)).z, asuint((fxo_tmp_swap_second_s349)).x));
    float4 fxo_tmp_swap_second_s355 = (asuint(asfloat(uint4(fxo_tmp_ssa_s353.w, fxo_tmp_ssa_s353.w, fxo_tmp_ssa_s353.w, fxo_tmp_ssa_s353.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s349)).x, asuint((fxo_tmp_swap_second_s349)).y, asuint((fxo_tmp_swap_second_s349)).z, asuint((fxo_tmp_swap_second_s349)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s345)).x, asuint((fxo_tmp_swap_first_s345)).y, asuint((fxo_tmp_swap_first_s345)).z, asuint((fxo_tmp_swap_first_s345)).x));
    uint4 fxo_tmp_ssa_s356 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s352)).y, asuint((fxo_tmp_swap_second_s352)).y, asuint((fxo_tmp_swap_second_s352)).y, asuint((fxo_tmp_swap_second_s352)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s348)).y, asuint((fxo_tmp_swap_first_s348)).y, asuint((fxo_tmp_swap_first_s348)).y, asuint((fxo_tmp_swap_first_s348)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s357 = (asuint(asfloat(uint4(fxo_tmp_ssa_s356.w, fxo_tmp_ssa_s356.w, fxo_tmp_ssa_s356.w, fxo_tmp_ssa_s356.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s348)).x, asuint((fxo_tmp_swap_first_s348)).y, asuint((fxo_tmp_swap_first_s348)).z, asuint((fxo_tmp_swap_first_s348)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s352)).x, asuint((fxo_tmp_swap_second_s352)).y, asuint((fxo_tmp_swap_second_s352)).z, asuint((fxo_tmp_swap_second_s352)).x));
    float4 fxo_tmp_swap_second_s358 = (asuint(asfloat(uint4(fxo_tmp_ssa_s356.w, fxo_tmp_ssa_s356.w, fxo_tmp_ssa_s356.w, fxo_tmp_ssa_s356.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s352)).x, asuint((fxo_tmp_swap_second_s352)).y, asuint((fxo_tmp_swap_second_s352)).z, asuint((fxo_tmp_swap_second_s352)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s348)).x, asuint((fxo_tmp_swap_first_s348)).y, asuint((fxo_tmp_swap_first_s348)).z, asuint((fxo_tmp_swap_first_s348)).x));
    r0.w = fxo_tmp_ssa_s356.w;
    r2.xyz = asuint((fxo_tmp_swap_first_s318)).xyz;
    r3.xyz = asuint((fxo_tmp_swap_first_s342)).xyz;
    r4.xyz = asuint((fxo_tmp_swap_first_s351)).xyz;
    r5.yzw = fxo_tmp_ssa_s265.yzw;
    r6.xyz = asuint((fxo_tmp_swap_first_s357)).xyz;
    r7.xyz = asuint((fxo_tmp_swap_second_s358)).xyz;
    r8.xyz = asuint((fxo_tmp_swap_first_s354)).xyz;
    r9.xyz = asuint((fxo_tmp_swap_second_s355)).xyz;
    r10.xyz = asuint((fxo_tmp_swap_second_s346)).xyz;
    r11.xyz = asuint((fxo_tmp_swap_second_s334)).xyz;
    r12.xyz = asuint((fxo_tmp_swap_second_s313)).xyz;
    x0[20].xyz = (asfloat(r12.xyzx)).xyz;
    x0[21].xyz = (asfloat(r11.xyzx)).xyz;
    x0[22].xyz = (asfloat(r10.xyzx)).xyz;
    x0[23].xyz = (asfloat(r9.xyzx)).xyz;
    x0[24].xyz = (asfloat(r8.xyzx)).xyz;
    x0[25].xyz = (asfloat(r7.xyzx)).xyz;
    x0[26].xyz = (asfloat(r6.xyzx)).xyz;
    x0[27].xyz = (asfloat(r4.xyzx)).xyz;
    x0[28].xyz = (asfloat(r3.xyzx)).xyz;
    x0[29].xyz = (asfloat(r2.xyzx)).xyz;
    bool4 fxo_expr_24 = (asint((0u).xxxx) < asint(r5.xxxx));
    float4 fxo_expr_25 = asfloat((fxo_expr_24) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_2 = (asuint(uint4(asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w)) | asuint(uint4(r0.z, r0.z, r0.z, r0.z)));
    r0.z = fxo_ssa_2.z;
    r0.w = asuint(asfloat(((asint((0u).xxxx) < asint(r5.xxxx))) ? 0xffffffffu : 0u)).w;
    x7[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    uint4 fxo_tmp_ssa_s359 = (asint(((0u - asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f).xxxx))));
    r0.w = fxo_tmp_ssa_s359.w;
    if (asuint((r0.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s714 = (asfloat(r1.yyyy) * float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]).xyzx);
        uint4 fxo_tmp_ssa_s715 = asuint((fxo_tmp_precise_s714));
        r2.xyz = fxo_tmp_ssa_s715.xyz;
        precise float4 fxo_tmp_precise_s716 = mad(asfloat(r1.xxxx), float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s717 = asuint((fxo_tmp_precise_s716));
        r2.xyz = fxo_tmp_ssa_s717.xyz;
        precise float4 fxo_tmp_precise_s718 = mad(asfloat(r1.wwww), float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]).xyxz, asfloat(r2.xyxz));
        uint4 fxo_tmp_ssa_s719 = asuint((fxo_tmp_precise_s718));
        r1.xyw = fxo_tmp_ssa_s719.xyw;
        r2.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((3u).xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r2.w = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r1.xywx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_tmp_precise_s720 = (asfloat(r1.xyxw) * asfloat(r2.wwww));
        uint4 fxo_tmp_ssa_s721 = asuint((fxo_tmp_precise_s720));
        r1.xyw = fxo_tmp_ssa_s721.xyw;
        r3.xyz = asuint(((1.0f / asfloat(r1.xywx)))).xyz;
        r2.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_tmp_precise_s722 = (asfloat(r2.wwww) * asfloat(r3.xyzx));
        uint4 fxo_tmp_ssa_s723 = asuint((fxo_tmp_precise_s722));
        r3.xyz = fxo_tmp_ssa_s723.xyz;
        r2.w = (asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.w = (asint((r0.wwww + r2.wwww))).w;
        r0.w = (asint((r0.wwww + (4294967295u).xxxx))).w;
        x8[0].x = (asfloat(r2.wwww)).x;
        r4.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r2.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_tmp_precise_s724 = ((-asfloat(r2.xyzx)) + asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s725 = asuint((fxo_tmp_precise_s724));
        r4.xyz = fxo_tmp_ssa_s725.xyz;
        precise float4 fxo_tmp_precise_s726 = (asfloat(r3.xyzx) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s727 = asuint((fxo_tmp_precise_s726));
        r4.xyz = fxo_tmp_ssa_s727.xyz;
        precise float4 fxo_tmp_precise_s728 = ((-asfloat(r2.xyzx)) + asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s729 = asuint((fxo_tmp_precise_s728));
        r5.xyz = fxo_tmp_ssa_s729.xyz;
        precise float4 fxo_tmp_precise_s730 = (asfloat(r3.xyzx) * asfloat(r5.xyzx));
        uint4 fxo_tmp_ssa_s731 = asuint((fxo_tmp_precise_s730));
        r5.xyz = fxo_tmp_ssa_s731.xyz;
        r6.xyz = asuint((min(asfloat(r4.xyzx), asfloat(r5.xyzx)))).xyz;
        r3.w = asuint((max(asfloat(r6.yyyy), asfloat(r6.xxxx)))).w;
        r3.w = asuint((max(asfloat(r6.zzzz), asfloat(r3.wwww)))).w;
        r4.xyz = asuint((max(asfloat(r4.xyzx), asfloat(r5.xyzx)))).xyz;
        r4.x = asuint((min(asfloat(r4.yyyy), asfloat(r4.xxxx)))).x;
        r4.x = asuint((min(asfloat(r4.zzzz), asfloat(r4.xxxx)))).x;
        r4.y = asuint((asfloat((((0.0f).xxxx < asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
        r3.w = asuint((asfloat(((asfloat(r4.xxxx) >= asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
        r3.w = ((r3.wwww & r4.yyyy)).w;
        if (asuint((r3.wwww).x) != 0u) {
            r3.w = asuint((asfloat(((asuint(r2.wwww) >= asuint(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((r3.wwww).x) != 0u) {
                r3.w = (asint((r4.wwww + asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx)))).w;
                r6.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                r3.w = asuint((asfloat(uint4(g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r3.wwww).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).w;
                r4.z = r6.wwww.z;
                r4.xy = r7.zwzz.xy;
                precise float4 fxo_tmp_precise_s732 = ((-asfloat(r6.yzxy)) + asfloat(r4.xyzx));
                uint4 fxo_tmp_ssa_s733 = asuint((fxo_tmp_precise_s732));
                r4.xyz = fxo_tmp_ssa_s733.xyz;
                r7.z = r8.xxxx.z;
                precise float4 fxo_tmp_precise_s734 = ((-asfloat(r6.xyzx)) + asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s735 = asuint((fxo_tmp_precise_s734));
                r5.xyz = fxo_tmp_ssa_s735.xyz;
                precise float4 fxo_tmp_precise_s736 = (asfloat(r1.wxyw) * asfloat(r5.yzxy));
                uint4 fxo_tmp_ssa_s737 = asuint((fxo_tmp_precise_s736));
                r7.xyz = fxo_tmp_ssa_s737.xyz;
                precise float4 fxo_tmp_precise_s738 = mad(asfloat(r1.ywxy), asfloat(r5.zxyz), (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s739 = asuint((fxo_tmp_precise_s738));
                r7.xyz = fxo_tmp_ssa_s739.xyz;
                r6.w = asuint((dot(asfloat(r4.zxyz).xyz, asfloat(r7.xyzx).xyz).xxxx)).w;
                r7.w = asuint((asfloat(((abs(asfloat(r6.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
                r6.w = asuint(((1.0f / asfloat(r6.wwww)))).w;
                precise float4 fxo_tmp_precise_s740 = (asfloat(r2.zxyz) + (-asfloat(r6.zxyz)));
                uint4 fxo_tmp_ssa_s741 = asuint((fxo_tmp_precise_s740));
                r6.xyz = fxo_tmp_ssa_s741.xyz;
                r7.x = asuint((dot(asfloat(r6.yzxy).xyz, asfloat(r7.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s742 = (asfloat(r6.wwww) * asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s743 = asuint((fxo_tmp_precise_s742));
                r7.y = fxo_tmp_ssa_s743.y;
                r7.z = asuint((asfloat(((asfloat(r7.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                r7.y = asuint((asfloat((((1.0f).xxxx < asfloat(r7.yyyy))) ? 0xffffffffu : 0u))).y;
                r7.y = ((uint4)((asuint(r7.yyyy) | asuint(r7.zzzz)))).y;
                precise float4 fxo_tmp_precise_s744 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s745 = asuint((fxo_tmp_precise_s744));
                r9.xyz = fxo_tmp_ssa_s745.xyz;
                precise float4 fxo_tmp_precise_s746 = mad(asfloat(r6.zxyz), asfloat(r4.yzxy), (-asfloat(r9.xyzx)));
                uint4 fxo_tmp_ssa_s747 = asuint((fxo_tmp_precise_s746));
                r4.xyz = fxo_tmp_ssa_s747.xyz;
                r6.x = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s748 = (asfloat(r6.wwww) * asfloat(r6.xxxx));
                uint4 fxo_tmp_ssa_s749 = asuint((fxo_tmp_precise_s748));
                r6.x = fxo_tmp_ssa_s749.x;
                r6.y = asuint((asfloat(((asfloat(r6.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_tmp_precise_s750 = mad(asfloat(r7.xxxx), asfloat(r6.wwww), asfloat(r6.xxxx));
                uint4 fxo_tmp_ssa_s751 = asuint((fxo_tmp_precise_s750));
                r6.x = fxo_tmp_ssa_s751.x;
                r6.x = asuint((asfloat((((1.0f).xxxx < asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).x;
                r6.x = ((uint4)((asuint(r6.xxxx) | asuint(r6.yyyy)))).x;
                r4.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
                precise float4 fxo_tmp_precise_s752 = (asfloat(r6.wwww) * asfloat(r4.xxxx));
                uint4 fxo_tmp_ssa_s753 = asuint((fxo_tmp_precise_s752));
                r4.y = fxo_tmp_ssa_s753.y;
                r4.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).z;
                r4.x = ((uint4)((asuint(r7.yyyy) | asuint(r6.xxxx)))).x;
                r4.xy = asuint((asuint(asfloat(r4.xxxx)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r4.yzyy))).xy;
                r6.yz = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r4.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r4.x = asuint((dot(asfloat(r8.yzwy).xyz, (-asfloat(r1.xywx)).xyz).xxxx)).x;
                r6.w = asuint((abs(asfloat(r4.xxxx)))).w;
                r3.w = asuint((float4(asint(r3.wwww)))).w;
                precise float4 fxo_tmp_precise_s754 = (asfloat(r3.wwww) + (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s755 = asuint((fxo_tmp_precise_s754));
                r6.x = fxo_tmp_ssa_s755.x;
                r4.xyz = asuint((asuint(asfloat(r6.zzzz)) != 0u ? asfloat(r6.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x7[0].xyz = (asfloat(r4.xyzx)).xyz;
                r3.w = ((r6.zzzz & (1u).xxxx)).w;
                r4.x = asuint(((0.0f).xxxx)).x;
            }
            else {
                r4.y = (asint((r2.wwww + r4.wwww))).y;
                x8[0].x = (asfloat(r4.yyyy)).x;
                r4.y = (asint((r2.wwww + r5.wwww))).y;
                x8[1].x = (asfloat(r4.yyyy)).x;
                r3.w = asuint(((0.0f).xxxx)).w;
                r4.x = asuint(((asfloat(2u)).xxxx)).x;
            }
        }
        else {
            r3.w = asuint(((0.0f).xxxx)).w;
            r4.x = asuint(((0.0f).xxxx)).x;
        }
        r4.y = r3.wwww.y;
        r4.z = r4.xxxx.z;
        while (true) {
            r4.w = asuint((asfloat(((asuint((0u).xxxx) >= asuint(r4.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((r4.wwww).x) != 0u) {
                break;
            }
            r4.w = (asint((r4.zzzz + (4294967295u).xxxx))).w;
            r5.x = asuint((x8[asuint((asfloat(r4.wwww)).x)].xxxx)).x;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_tmp_precise_s756 = ((-asfloat(r2.xxyz)) + asfloat(r6.xxyz));
            uint4 fxo_tmp_ssa_s757 = asuint((fxo_tmp_precise_s756));
            r5.yzw = fxo_tmp_ssa_s757.yzw;
            precise float4 fxo_tmp_precise_s758 = (asfloat(r3.xxyz) * asfloat(r5.yyzw));
            uint4 fxo_tmp_ssa_s759 = asuint((fxo_tmp_precise_s758));
            r5.yzw = fxo_tmp_ssa_s759.yzw;
            precise float4 fxo_tmp_precise_s760 = ((-asfloat(r2.xyzx)) + asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s761 = asuint((fxo_tmp_precise_s760));
            r6.xyz = fxo_tmp_ssa_s761.xyz;
            precise float4 fxo_tmp_precise_s762 = (asfloat(r3.xyzx) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s763 = asuint((fxo_tmp_precise_s762));
            r6.xyz = fxo_tmp_ssa_s763.xyz;
            r7.xyz = asuint((min(asfloat(r5.yzwy), asfloat(r6.xyzx)))).xyz;
            r7.x = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).x;
            r7.x = asuint((max(asfloat(r7.zzzz), asfloat(r7.xxxx)))).x;
            r5.yzw = asuint((max(asfloat(r5.yyzw), asfloat(r6.xxyz)))).yzw;
            r5.y = asuint((min(asfloat(r5.zzzz), asfloat(r5.yyyy)))).y;
            r5.y = asuint((min(asfloat(r5.wwww), asfloat(r5.yyyy)))).y;
            r5.z = asuint((asfloat((((0.0f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
            r5.y = asuint((asfloat(((asfloat(r5.yyyy) >= asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).y;
            r5.y = ((r5.yyyy & r5.zzzz)).y;
            if (asuint((r5.yyyy).x) != 0u) {
                r5.x = asuint((asfloat(((asuint(r5.xxxx) >= asuint(r0.wwww))) ? 0xffffffffu : 0u))).x;
                if (asuint((r5.xxxx).x) != 0u) {
                    r5.x = (asint((r6.wwww + asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx)))).x;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(r5.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = r8.wwww.z;
                    r6.xy = r9.zwzz.xy;
                    precise float4 fxo_tmp_precise_s764 = ((-asfloat(r8.yyzx)) + asfloat(r6.xxyz));
                    uint4 fxo_tmp_ssa_s765 = asuint((fxo_tmp_precise_s764));
                    r5.yzw = fxo_tmp_ssa_s765.yzw;
                    r9.z = r10.xxxx.z;
                    precise float4 fxo_tmp_precise_s766 = ((-asfloat(r8.xyzx)) + asfloat(r9.xyzx));
                    uint4 fxo_tmp_ssa_s767 = asuint((fxo_tmp_precise_s766));
                    r6.xyz = fxo_tmp_ssa_s767.xyz;
                    precise float4 fxo_tmp_precise_s768 = (asfloat(r1.wxyw) * asfloat(r6.yzxy));
                    uint4 fxo_tmp_ssa_s769 = asuint((fxo_tmp_precise_s768));
                    r7.xyz = fxo_tmp_ssa_s769.xyz;
                    precise float4 fxo_tmp_precise_s770 = mad(asfloat(r1.ywxy), asfloat(r6.zxyz), (-asfloat(r7.xyzx)));
                    uint4 fxo_tmp_ssa_s771 = asuint((fxo_tmp_precise_s770));
                    r7.xyz = fxo_tmp_ssa_s771.xyz;
                    r8.w = asuint((dot(asfloat(r5.wyzw).xyz, asfloat(r7.xyzx).xyz).xxxx)).w;
                    r9.x = asuint((asfloat(((abs(asfloat(r8.wwww)) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r8.w = asuint(((1.0f / asfloat(r8.wwww)))).w;
                    precise float4 fxo_tmp_precise_s772 = (asfloat(r2.zxyz) + (-asfloat(r8.zxyz)));
                    uint4 fxo_tmp_ssa_s773 = asuint((fxo_tmp_precise_s772));
                    r8.xyz = fxo_tmp_ssa_s773.xyz;
                    r7.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r7.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_tmp_precise_s774 = (asfloat(r8.wwww) * asfloat(r7.xxxx));
                    uint4 fxo_tmp_ssa_s775 = asuint((fxo_tmp_precise_s774));
                    r7.y = fxo_tmp_ssa_s775.y;
                    r7.z = asuint((asfloat(((asfloat(r7.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
                    r7.y = asuint((asfloat((((1.0f).xxxx < asfloat(r7.yyyy))) ? 0xffffffffu : 0u))).y;
                    r7.y = ((uint4)((asuint(r7.yyyy) | asuint(r7.zzzz)))).y;
                    precise float4 fxo_tmp_precise_s776 = (asfloat(r5.yyzw) * asfloat(r8.xxyz));
                    uint4 fxo_tmp_ssa_s777 = asuint((fxo_tmp_precise_s776));
                    r9.yzw = fxo_tmp_ssa_s777.yzw;
                    precise float4 fxo_tmp_precise_s778 = mad(asfloat(r8.zzxy), asfloat(r5.zzwy), (-asfloat(r9.yyzw)));
                    uint4 fxo_tmp_ssa_s779 = asuint((fxo_tmp_precise_s778));
                    r5.yzw = fxo_tmp_ssa_s779.yzw;
                    r7.z = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r5.yzwy).xyz).xxxx)).z;
                    precise float4 fxo_tmp_precise_s780 = (asfloat(r8.wwww) * asfloat(r7.zzzz));
                    uint4 fxo_tmp_ssa_s781 = asuint((fxo_tmp_precise_s780));
                    r7.z = fxo_tmp_ssa_s781.z;
                    r8.x = asuint((asfloat(((asfloat(r7.zzzz) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_tmp_precise_s782 = mad(asfloat(r7.xxxx), asfloat(r8.wwww), asfloat(r7.zzzz));
                    uint4 fxo_tmp_ssa_s783 = asuint((fxo_tmp_precise_s782));
                    r7.x = fxo_tmp_ssa_s783.x;
                    r7.x = asuint((asfloat((((1.0f).xxxx < asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).x;
                    r7.x = ((uint4)((asuint(r7.xxxx) | asuint(r8.xxxx)))).x;
                    r5.y = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_tmp_precise_s784 = (asfloat(r8.wwww) * asfloat(r5.yyyy));
                    uint4 fxo_tmp_ssa_s785 = asuint((fxo_tmp_precise_s784));
                    r5.y = fxo_tmp_ssa_s785.y;
                    r5.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
                    r5.w = ((uint4)((asuint(r7.yyyy) | asuint(r7.xxxx)))).w;
                    r5.yz = asuint((asuint(asfloat(r5.wwww)) != 0u ? float4(0.0f, 3.40282e+38f, 0.0f, 0.0f) : asfloat(r5.yyzy))).yz;
                    r8.yz = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r5.yyzy) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((r8.zzzz).x) != 0u) {
                        r5.x = asuint((asfloat(uint4(g_allTriangles[asuint(r5.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(r5.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).x;
                        r5.y = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r1.xywx)).xyz).xxxx)).y;
                        r8.w = asuint((abs(asfloat(r5.yyyy)))).w;
                        r5.y = (asint((r4.yyyy + (1u).xxxx))).y;
                        r5.x = asuint((float4(asint(r5.xxxx)))).x;
                        precise float4 fxo_tmp_precise_s786 = (asfloat(r5.xxxx) + (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s787 = asuint((fxo_tmp_precise_s786));
                        r8.x = fxo_tmp_ssa_s787.x;
                        x7[asuint((asfloat(r4.yyyy)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.x = asuint((asfloat(((asint(r5.yyyy) == asint((10u).xxxx))) ? 0xffffffffu : 0u))).x;
                        if (asuint((r5.xxxx).x) != 0u) {
                            r4.y = asuint(((asfloat(10u)).xxxx)).y;
                            break;
                        }
                        r4.y = r5.yyyy.y;
                    }
                    r4.z = r4.wwww.z;
                }
                else {
                    r5.x = asuint((asfloat(((asuint(r4.wwww) < asuint((31u).xxxx))) ? 0xffffffffu : 0u))).x;
                    if (asuint((r5.xxxx).x) != 0u) {
                        r5.x = (asint((r2.wwww + r6.wwww))).x;
                        x8[asuint((asfloat(r4.wwww)).x)].x = (asfloat(r5.xxxx)).x;
                        r5.x = (asint((r4.zzzz + (1u).xxxx))).x;
                        r5.y = (asint((r2.wwww + r7.wwww))).y;
                        x8[asuint((asfloat(r4.zzzz)).x)].x = (asfloat(r5.yyyy)).x;
                        r4.z = r5.xxxx.z;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r4.z = r4.wwww.z;
            }
        }
    }
    else {
        r4.y = asuint(((0.0f).xxxx)).y;
    }
    uint4 fxo_tmp_ssa_s360 = asuint((x7[0].xyxz));
    uint4 fxo_tmp_ssa_s361 = asuint((x7[1].xyzx));
    uint4 fxo_tmp_ssa_s362 = asuint((x7[2].xyzx));
    uint4 fxo_tmp_ssa_s363 = asuint((x7[3].xxyz));
    uint4 fxo_tmp_ssa_s364 = asuint((x7[4].xyzx));
    uint4 fxo_tmp_ssa_s365 = asuint((x7[5].xyzx));
    uint4 fxo_tmp_ssa_s366 = asuint((x7[6].xyzx));
    uint4 fxo_tmp_ssa_s367 = asuint((x7[7].xyzx));
    uint4 fxo_tmp_ssa_s368 = asuint((x7[8].xyzx));
    uint4 fxo_tmp_ssa_s369 = asuint((x7[9].xyzx));
    uint4 fxo_tmp_ssa_s370 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s368.y, fxo_tmp_ssa_s368.y, fxo_tmp_ssa_s368.y, fxo_tmp_ssa_s368.y)) < asfloat(uint4(fxo_tmp_ssa_s360.y, fxo_tmp_ssa_s360.y, fxo_tmp_ssa_s360.y, fxo_tmp_ssa_s360.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s371 = (asuint(asfloat(uint4(fxo_tmp_ssa_s370.w, fxo_tmp_ssa_s370.w, fxo_tmp_ssa_s370.w, fxo_tmp_ssa_s370.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s360.x, fxo_tmp_ssa_s360.y, fxo_tmp_ssa_s360.w, fxo_tmp_ssa_s360.x)) : asfloat(uint4(fxo_tmp_ssa_s368.x, fxo_tmp_ssa_s368.y, fxo_tmp_ssa_s368.z, fxo_tmp_ssa_s368.x));
    float4 fxo_tmp_swap_second_s372 = (asuint(asfloat(uint4(fxo_tmp_ssa_s370.w, fxo_tmp_ssa_s370.w, fxo_tmp_ssa_s370.w, fxo_tmp_ssa_s370.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s368.x, fxo_tmp_ssa_s368.y, fxo_tmp_ssa_s368.z, fxo_tmp_ssa_s368.x)) : asfloat(uint4(fxo_tmp_ssa_s360.x, fxo_tmp_ssa_s360.y, fxo_tmp_ssa_s360.w, fxo_tmp_ssa_s360.x));
    uint4 fxo_tmp_ssa_s373 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y)) < asfloat(uint4(fxo_tmp_ssa_s361.y, fxo_tmp_ssa_s361.y, fxo_tmp_ssa_s361.y, fxo_tmp_ssa_s361.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s374 = (asuint(asfloat(uint4(fxo_tmp_ssa_s373.w, fxo_tmp_ssa_s373.w, fxo_tmp_ssa_s373.w, fxo_tmp_ssa_s373.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s361.x, fxo_tmp_ssa_s361.y, fxo_tmp_ssa_s361.z, fxo_tmp_ssa_s361.x)) : asfloat(uint4(fxo_tmp_ssa_s369.x, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.z, fxo_tmp_ssa_s369.x));
    float4 fxo_tmp_swap_second_s375 = (asuint(asfloat(uint4(fxo_tmp_ssa_s373.w, fxo_tmp_ssa_s373.w, fxo_tmp_ssa_s373.w, fxo_tmp_ssa_s373.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s369.x, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.z, fxo_tmp_ssa_s369.x)) : asfloat(uint4(fxo_tmp_ssa_s361.x, fxo_tmp_ssa_s361.y, fxo_tmp_ssa_s361.z, fxo_tmp_ssa_s361.x));
    uint4 fxo_tmp_ssa_s376 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s367.y, fxo_tmp_ssa_s367.y, fxo_tmp_ssa_s367.y, fxo_tmp_ssa_s367.y)) < asfloat(uint4(fxo_tmp_ssa_s362.y, fxo_tmp_ssa_s362.y, fxo_tmp_ssa_s362.y, fxo_tmp_ssa_s362.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s377 = (asuint(asfloat(uint4(fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s362.x, fxo_tmp_ssa_s362.y, fxo_tmp_ssa_s362.z, fxo_tmp_ssa_s362.x)) : asfloat(uint4(fxo_tmp_ssa_s367.x, fxo_tmp_ssa_s367.y, fxo_tmp_ssa_s367.z, fxo_tmp_ssa_s367.x));
    float4 fxo_tmp_swap_second_s378 = (asuint(asfloat(uint4(fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s367.x, fxo_tmp_ssa_s367.y, fxo_tmp_ssa_s367.z, fxo_tmp_ssa_s367.x)) : asfloat(uint4(fxo_tmp_ssa_s362.x, fxo_tmp_ssa_s362.y, fxo_tmp_ssa_s362.z, fxo_tmp_ssa_s362.x));
    uint4 fxo_tmp_ssa_s379 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s365.y, fxo_tmp_ssa_s365.y, fxo_tmp_ssa_s365.y, fxo_tmp_ssa_s365.y)) < asfloat(uint4(fxo_tmp_ssa_s363.z, fxo_tmp_ssa_s363.z, fxo_tmp_ssa_s363.z, fxo_tmp_ssa_s363.z)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s380 = (asuint(asfloat(uint4(fxo_tmp_ssa_s379.w, fxo_tmp_ssa_s379.w, fxo_tmp_ssa_s379.w, fxo_tmp_ssa_s379.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s363.x, fxo_tmp_ssa_s363.z, fxo_tmp_ssa_s363.w, fxo_tmp_ssa_s363.x)) : asfloat(uint4(fxo_tmp_ssa_s365.x, fxo_tmp_ssa_s365.y, fxo_tmp_ssa_s365.z, fxo_tmp_ssa_s365.x));
    float4 fxo_tmp_swap_second_s381 = (asuint(asfloat(uint4(fxo_tmp_ssa_s379.w, fxo_tmp_ssa_s379.w, fxo_tmp_ssa_s379.w, fxo_tmp_ssa_s379.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s365.x, fxo_tmp_ssa_s365.y, fxo_tmp_ssa_s365.z, fxo_tmp_ssa_s365.x)) : asfloat(uint4(fxo_tmp_ssa_s363.x, fxo_tmp_ssa_s363.z, fxo_tmp_ssa_s363.w, fxo_tmp_ssa_s363.x));
    uint4 fxo_tmp_ssa_s382 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s366.y, fxo_tmp_ssa_s366.y, fxo_tmp_ssa_s366.y, fxo_tmp_ssa_s366.y)) < asfloat(uint4(fxo_tmp_ssa_s364.y, fxo_tmp_ssa_s364.y, fxo_tmp_ssa_s364.y, fxo_tmp_ssa_s364.y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s383 = (asuint(asfloat(uint4(fxo_tmp_ssa_s382.w, fxo_tmp_ssa_s382.w, fxo_tmp_ssa_s382.w, fxo_tmp_ssa_s382.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s364.x, fxo_tmp_ssa_s364.y, fxo_tmp_ssa_s364.z, fxo_tmp_ssa_s364.x)) : asfloat(uint4(fxo_tmp_ssa_s366.x, fxo_tmp_ssa_s366.y, fxo_tmp_ssa_s366.z, fxo_tmp_ssa_s366.x));
    float4 fxo_tmp_swap_second_s384 = (asuint(asfloat(uint4(fxo_tmp_ssa_s382.w, fxo_tmp_ssa_s382.w, fxo_tmp_ssa_s382.w, fxo_tmp_ssa_s382.w))) != 0u) ? asfloat(uint4(fxo_tmp_ssa_s366.x, fxo_tmp_ssa_s366.y, fxo_tmp_ssa_s366.z, fxo_tmp_ssa_s366.x)) : asfloat(uint4(fxo_tmp_ssa_s364.x, fxo_tmp_ssa_s364.y, fxo_tmp_ssa_s364.z, fxo_tmp_ssa_s364.x));
    uint4 fxo_tmp_ssa_s385 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s378)).y, asuint((fxo_tmp_swap_second_s378)).y, asuint((fxo_tmp_swap_second_s378)).y, asuint((fxo_tmp_swap_second_s378)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s372)).y, asuint((fxo_tmp_swap_second_s372)).y, asuint((fxo_tmp_swap_second_s372)).y, asuint((fxo_tmp_swap_second_s372)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s386 = (asuint(asfloat(uint4(fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s372)).x, asuint((fxo_tmp_swap_second_s372)).y, asuint((fxo_tmp_swap_second_s372)).z, asuint((fxo_tmp_swap_second_s372)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s378)).x, asuint((fxo_tmp_swap_second_s378)).y, asuint((fxo_tmp_swap_second_s378)).z, asuint((fxo_tmp_swap_second_s378)).x));
    float4 fxo_tmp_swap_second_s387 = (asuint(asfloat(uint4(fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s378)).x, asuint((fxo_tmp_swap_second_s378)).y, asuint((fxo_tmp_swap_second_s378)).z, asuint((fxo_tmp_swap_second_s378)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s372)).x, asuint((fxo_tmp_swap_second_s372)).y, asuint((fxo_tmp_swap_second_s372)).z, asuint((fxo_tmp_swap_second_s372)).x));
    uint4 fxo_tmp_ssa_s388 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s384)).y, asuint((fxo_tmp_swap_second_s384)).y, asuint((fxo_tmp_swap_second_s384)).y, asuint((fxo_tmp_swap_second_s384)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s375)).y, asuint((fxo_tmp_swap_second_s375)).y, asuint((fxo_tmp_swap_second_s375)).y, asuint((fxo_tmp_swap_second_s375)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s389 = (asuint(asfloat(uint4(fxo_tmp_ssa_s388.w, fxo_tmp_ssa_s388.w, fxo_tmp_ssa_s388.w, fxo_tmp_ssa_s388.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s375)).x, asuint((fxo_tmp_swap_second_s375)).y, asuint((fxo_tmp_swap_second_s375)).z, asuint((fxo_tmp_swap_second_s375)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s384)).x, asuint((fxo_tmp_swap_second_s384)).y, asuint((fxo_tmp_swap_second_s384)).z, asuint((fxo_tmp_swap_second_s384)).x));
    float4 fxo_tmp_swap_second_s390 = (asuint(asfloat(uint4(fxo_tmp_ssa_s388.w, fxo_tmp_ssa_s388.w, fxo_tmp_ssa_s388.w, fxo_tmp_ssa_s388.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s384)).x, asuint((fxo_tmp_swap_second_s384)).y, asuint((fxo_tmp_swap_second_s384)).z, asuint((fxo_tmp_swap_second_s384)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s375)).x, asuint((fxo_tmp_swap_second_s375)).y, asuint((fxo_tmp_swap_second_s375)).z, asuint((fxo_tmp_swap_second_s375)).x));
    uint4 fxo_tmp_ssa_s391 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s371)).y, asuint((fxo_tmp_swap_first_s371)).y, asuint((fxo_tmp_swap_first_s371)).y, asuint((fxo_tmp_swap_first_s371)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s380)).y, asuint((fxo_tmp_swap_first_s380)).y, asuint((fxo_tmp_swap_first_s380)).y, asuint((fxo_tmp_swap_first_s380)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s392 = (asuint(asfloat(uint4(fxo_tmp_ssa_s391.w, fxo_tmp_ssa_s391.w, fxo_tmp_ssa_s391.w, fxo_tmp_ssa_s391.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s380)).x, asuint((fxo_tmp_swap_first_s380)).y, asuint((fxo_tmp_swap_first_s380)).z, asuint((fxo_tmp_swap_first_s380)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s371)).x, asuint((fxo_tmp_swap_first_s371)).y, asuint((fxo_tmp_swap_first_s371)).z, asuint((fxo_tmp_swap_first_s371)).x));
    float4 fxo_tmp_swap_second_s393 = (asuint(asfloat(uint4(fxo_tmp_ssa_s391.w, fxo_tmp_ssa_s391.w, fxo_tmp_ssa_s391.w, fxo_tmp_ssa_s391.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s371)).x, asuint((fxo_tmp_swap_first_s371)).y, asuint((fxo_tmp_swap_first_s371)).z, asuint((fxo_tmp_swap_first_s371)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s380)).x, asuint((fxo_tmp_swap_first_s380)).y, asuint((fxo_tmp_swap_first_s380)).z, asuint((fxo_tmp_swap_first_s380)).x));
    uint4 fxo_tmp_ssa_s394 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s374)).y, asuint((fxo_tmp_swap_first_s374)).y, asuint((fxo_tmp_swap_first_s374)).y, asuint((fxo_tmp_swap_first_s374)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s377)).y, asuint((fxo_tmp_swap_first_s377)).y, asuint((fxo_tmp_swap_first_s377)).y, asuint((fxo_tmp_swap_first_s377)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s395 = (asuint(asfloat(uint4(fxo_tmp_ssa_s394.w, fxo_tmp_ssa_s394.w, fxo_tmp_ssa_s394.w, fxo_tmp_ssa_s394.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s377)).x, asuint((fxo_tmp_swap_first_s377)).y, asuint((fxo_tmp_swap_first_s377)).z, asuint((fxo_tmp_swap_first_s377)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s374)).x, asuint((fxo_tmp_swap_first_s374)).y, asuint((fxo_tmp_swap_first_s374)).z, asuint((fxo_tmp_swap_first_s374)).x));
    float4 fxo_tmp_swap_second_s396 = (asuint(asfloat(uint4(fxo_tmp_ssa_s394.w, fxo_tmp_ssa_s394.w, fxo_tmp_ssa_s394.w, fxo_tmp_ssa_s394.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s374)).x, asuint((fxo_tmp_swap_first_s374)).y, asuint((fxo_tmp_swap_first_s374)).z, asuint((fxo_tmp_swap_first_s374)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s377)).x, asuint((fxo_tmp_swap_first_s377)).y, asuint((fxo_tmp_swap_first_s377)).z, asuint((fxo_tmp_swap_first_s377)).x));
    uint4 fxo_tmp_ssa_s397 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s381)).y, asuint((fxo_tmp_swap_second_s381)).y, asuint((fxo_tmp_swap_second_s381)).y, asuint((fxo_tmp_swap_second_s381)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s387)).y, asuint((fxo_tmp_swap_second_s387)).y, asuint((fxo_tmp_swap_second_s387)).y, asuint((fxo_tmp_swap_second_s387)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s398 = (asuint(asfloat(uint4(fxo_tmp_ssa_s397.w, fxo_tmp_ssa_s397.w, fxo_tmp_ssa_s397.w, fxo_tmp_ssa_s397.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s387)).x, asuint((fxo_tmp_swap_second_s387)).y, asuint((fxo_tmp_swap_second_s387)).z, asuint((fxo_tmp_swap_second_s387)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s381)).x, asuint((fxo_tmp_swap_second_s381)).y, asuint((fxo_tmp_swap_second_s381)).z, asuint((fxo_tmp_swap_second_s381)).x));
    float4 fxo_tmp_swap_second_s399 = (asuint(asfloat(uint4(fxo_tmp_ssa_s397.w, fxo_tmp_ssa_s397.w, fxo_tmp_ssa_s397.w, fxo_tmp_ssa_s397.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s381)).x, asuint((fxo_tmp_swap_second_s381)).y, asuint((fxo_tmp_swap_second_s381)).z, asuint((fxo_tmp_swap_second_s381)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s387)).x, asuint((fxo_tmp_swap_second_s387)).y, asuint((fxo_tmp_swap_second_s387)).z, asuint((fxo_tmp_swap_second_s387)).x));
    uint4 fxo_tmp_ssa_s400 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s389)).y, asuint((fxo_tmp_swap_first_s389)).y, asuint((fxo_tmp_swap_first_s389)).y, asuint((fxo_tmp_swap_first_s389)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s386)).y, asuint((fxo_tmp_swap_first_s386)).y, asuint((fxo_tmp_swap_first_s386)).y, asuint((fxo_tmp_swap_first_s386)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s401 = (asuint(asfloat(uint4(fxo_tmp_ssa_s400.w, fxo_tmp_ssa_s400.w, fxo_tmp_ssa_s400.w, fxo_tmp_ssa_s400.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s386)).x, asuint((fxo_tmp_swap_first_s386)).y, asuint((fxo_tmp_swap_first_s386)).z, asuint((fxo_tmp_swap_first_s386)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s389)).x, asuint((fxo_tmp_swap_first_s389)).y, asuint((fxo_tmp_swap_first_s389)).z, asuint((fxo_tmp_swap_first_s389)).x));
    float4 fxo_tmp_swap_second_s402 = (asuint(asfloat(uint4(fxo_tmp_ssa_s400.w, fxo_tmp_ssa_s400.w, fxo_tmp_ssa_s400.w, fxo_tmp_ssa_s400.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s389)).x, asuint((fxo_tmp_swap_first_s389)).y, asuint((fxo_tmp_swap_first_s389)).z, asuint((fxo_tmp_swap_first_s389)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s386)).x, asuint((fxo_tmp_swap_first_s386)).y, asuint((fxo_tmp_swap_first_s386)).z, asuint((fxo_tmp_swap_first_s386)).x));
    uint4 fxo_tmp_ssa_s403 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s396)).y, asuint((fxo_tmp_swap_second_s396)).y, asuint((fxo_tmp_swap_second_s396)).y, asuint((fxo_tmp_swap_second_s396)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s393)).y, asuint((fxo_tmp_swap_second_s393)).y, asuint((fxo_tmp_swap_second_s393)).y, asuint((fxo_tmp_swap_second_s393)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s404 = (asuint(asfloat(uint4(fxo_tmp_ssa_s403.w, fxo_tmp_ssa_s403.w, fxo_tmp_ssa_s403.w, fxo_tmp_ssa_s403.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s393)).x, asuint((fxo_tmp_swap_second_s393)).y, asuint((fxo_tmp_swap_second_s393)).z, asuint((fxo_tmp_swap_second_s393)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s396)).x, asuint((fxo_tmp_swap_second_s396)).y, asuint((fxo_tmp_swap_second_s396)).z, asuint((fxo_tmp_swap_second_s396)).x));
    float4 fxo_tmp_swap_second_s405 = (asuint(asfloat(uint4(fxo_tmp_ssa_s403.w, fxo_tmp_ssa_s403.w, fxo_tmp_ssa_s403.w, fxo_tmp_ssa_s403.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s396)).x, asuint((fxo_tmp_swap_second_s396)).y, asuint((fxo_tmp_swap_second_s396)).z, asuint((fxo_tmp_swap_second_s396)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s393)).x, asuint((fxo_tmp_swap_second_s393)).y, asuint((fxo_tmp_swap_second_s393)).z, asuint((fxo_tmp_swap_second_s393)).x));
    uint4 fxo_tmp_ssa_s406 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s395)).y, asuint((fxo_tmp_swap_first_s395)).y, asuint((fxo_tmp_swap_first_s395)).y, asuint((fxo_tmp_swap_first_s395)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s383)).y, asuint((fxo_tmp_swap_first_s383)).y, asuint((fxo_tmp_swap_first_s383)).y, asuint((fxo_tmp_swap_first_s383)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s407 = (asuint(asfloat(uint4(fxo_tmp_ssa_s406.w, fxo_tmp_ssa_s406.w, fxo_tmp_ssa_s406.w, fxo_tmp_ssa_s406.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s383)).x, asuint((fxo_tmp_swap_first_s383)).y, asuint((fxo_tmp_swap_first_s383)).z, asuint((fxo_tmp_swap_first_s383)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s395)).x, asuint((fxo_tmp_swap_first_s395)).y, asuint((fxo_tmp_swap_first_s395)).z, asuint((fxo_tmp_swap_first_s395)).x));
    float4 fxo_tmp_swap_second_s408 = (asuint(asfloat(uint4(fxo_tmp_ssa_s406.w, fxo_tmp_ssa_s406.w, fxo_tmp_ssa_s406.w, fxo_tmp_ssa_s406.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s395)).x, asuint((fxo_tmp_swap_first_s395)).y, asuint((fxo_tmp_swap_first_s395)).z, asuint((fxo_tmp_swap_first_s395)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s383)).x, asuint((fxo_tmp_swap_first_s383)).y, asuint((fxo_tmp_swap_first_s383)).z, asuint((fxo_tmp_swap_first_s383)).x));
    uint4 fxo_tmp_ssa_s409 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s390)).y, asuint((fxo_tmp_swap_second_s390)).y, asuint((fxo_tmp_swap_second_s390)).y, asuint((fxo_tmp_swap_second_s390)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s399)).y, asuint((fxo_tmp_swap_second_s399)).y, asuint((fxo_tmp_swap_second_s399)).y, asuint((fxo_tmp_swap_second_s399)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s410 = (asuint(asfloat(uint4(fxo_tmp_ssa_s409.w, fxo_tmp_ssa_s409.w, fxo_tmp_ssa_s409.w, fxo_tmp_ssa_s409.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s399)).x, asuint((fxo_tmp_swap_second_s399)).y, asuint((fxo_tmp_swap_second_s399)).z, asuint((fxo_tmp_swap_second_s399)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s390)).x, asuint((fxo_tmp_swap_second_s390)).y, asuint((fxo_tmp_swap_second_s390)).z, asuint((fxo_tmp_swap_second_s390)).x));
    float4 fxo_tmp_swap_second_s411 = (asuint(asfloat(uint4(fxo_tmp_ssa_s409.w, fxo_tmp_ssa_s409.w, fxo_tmp_ssa_s409.w, fxo_tmp_ssa_s409.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s390)).x, asuint((fxo_tmp_swap_second_s390)).y, asuint((fxo_tmp_swap_second_s390)).z, asuint((fxo_tmp_swap_second_s390)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s399)).x, asuint((fxo_tmp_swap_second_s399)).y, asuint((fxo_tmp_swap_second_s399)).z, asuint((fxo_tmp_swap_second_s399)).x));
    uint4 fxo_tmp_ssa_s412 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s408)).y, asuint((fxo_tmp_swap_second_s408)).y, asuint((fxo_tmp_swap_second_s408)).y, asuint((fxo_tmp_swap_second_s408)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s398)).y, asuint((fxo_tmp_swap_first_s398)).y, asuint((fxo_tmp_swap_first_s398)).y, asuint((fxo_tmp_swap_first_s398)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s413 = (asuint(asfloat(uint4(fxo_tmp_ssa_s412.w, fxo_tmp_ssa_s412.w, fxo_tmp_ssa_s412.w, fxo_tmp_ssa_s412.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s398)).x, asuint((fxo_tmp_swap_first_s398)).y, asuint((fxo_tmp_swap_first_s398)).z, asuint((fxo_tmp_swap_first_s398)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s408)).x, asuint((fxo_tmp_swap_second_s408)).y, asuint((fxo_tmp_swap_second_s408)).z, asuint((fxo_tmp_swap_second_s408)).x));
    float4 fxo_tmp_swap_second_s414 = (asuint(asfloat(uint4(fxo_tmp_ssa_s412.w, fxo_tmp_ssa_s412.w, fxo_tmp_ssa_s412.w, fxo_tmp_ssa_s412.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s408)).x, asuint((fxo_tmp_swap_second_s408)).y, asuint((fxo_tmp_swap_second_s408)).z, asuint((fxo_tmp_swap_second_s408)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s398)).x, asuint((fxo_tmp_swap_first_s398)).y, asuint((fxo_tmp_swap_first_s398)).z, asuint((fxo_tmp_swap_first_s398)).x));
    uint4 fxo_tmp_ssa_s415 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s407)).y, asuint((fxo_tmp_swap_first_s407)).y, asuint((fxo_tmp_swap_first_s407)).y, asuint((fxo_tmp_swap_first_s407)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s392)).y, asuint((fxo_tmp_swap_first_s392)).y, asuint((fxo_tmp_swap_first_s392)).y, asuint((fxo_tmp_swap_first_s392)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s416 = (asuint(asfloat(uint4(fxo_tmp_ssa_s415.w, fxo_tmp_ssa_s415.w, fxo_tmp_ssa_s415.w, fxo_tmp_ssa_s415.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s392)).x, asuint((fxo_tmp_swap_first_s392)).y, asuint((fxo_tmp_swap_first_s392)).z, asuint((fxo_tmp_swap_first_s392)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s407)).x, asuint((fxo_tmp_swap_first_s407)).y, asuint((fxo_tmp_swap_first_s407)).z, asuint((fxo_tmp_swap_first_s407)).x));
    float4 fxo_tmp_swap_second_s417 = (asuint(asfloat(uint4(fxo_tmp_ssa_s415.w, fxo_tmp_ssa_s415.w, fxo_tmp_ssa_s415.w, fxo_tmp_ssa_s415.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s407)).x, asuint((fxo_tmp_swap_first_s407)).y, asuint((fxo_tmp_swap_first_s407)).z, asuint((fxo_tmp_swap_first_s407)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s392)).x, asuint((fxo_tmp_swap_first_s392)).y, asuint((fxo_tmp_swap_first_s392)).z, asuint((fxo_tmp_swap_first_s392)).x));
    uint4 fxo_tmp_ssa_s418 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s405)).y, asuint((fxo_tmp_swap_second_s405)).y, asuint((fxo_tmp_swap_second_s405)).y, asuint((fxo_tmp_swap_second_s405)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s410)).y, asuint((fxo_tmp_swap_first_s410)).y, asuint((fxo_tmp_swap_first_s410)).y, asuint((fxo_tmp_swap_first_s410)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s419 = (asuint(asfloat(uint4(fxo_tmp_ssa_s418.w, fxo_tmp_ssa_s418.w, fxo_tmp_ssa_s418.w, fxo_tmp_ssa_s418.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s410)).x, asuint((fxo_tmp_swap_first_s410)).y, asuint((fxo_tmp_swap_first_s410)).z, asuint((fxo_tmp_swap_first_s410)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s405)).x, asuint((fxo_tmp_swap_second_s405)).y, asuint((fxo_tmp_swap_second_s405)).z, asuint((fxo_tmp_swap_second_s405)).x));
    float4 fxo_tmp_swap_second_s420 = (asuint(asfloat(uint4(fxo_tmp_ssa_s418.w, fxo_tmp_ssa_s418.w, fxo_tmp_ssa_s418.w, fxo_tmp_ssa_s418.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s405)).x, asuint((fxo_tmp_swap_second_s405)).y, asuint((fxo_tmp_swap_second_s405)).z, asuint((fxo_tmp_swap_second_s405)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s410)).x, asuint((fxo_tmp_swap_first_s410)).y, asuint((fxo_tmp_swap_first_s410)).z, asuint((fxo_tmp_swap_first_s410)).x));
    uint4 fxo_tmp_ssa_s421 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s414)).y, asuint((fxo_tmp_swap_second_s414)).y, asuint((fxo_tmp_swap_second_s414)).y, asuint((fxo_tmp_swap_second_s414)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s402)).y, asuint((fxo_tmp_swap_second_s402)).y, asuint((fxo_tmp_swap_second_s402)).y, asuint((fxo_tmp_swap_second_s402)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s422 = (asuint(asfloat(uint4(fxo_tmp_ssa_s421.w, fxo_tmp_ssa_s421.w, fxo_tmp_ssa_s421.w, fxo_tmp_ssa_s421.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s402)).x, asuint((fxo_tmp_swap_second_s402)).y, asuint((fxo_tmp_swap_second_s402)).z, asuint((fxo_tmp_swap_second_s402)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s414)).x, asuint((fxo_tmp_swap_second_s414)).y, asuint((fxo_tmp_swap_second_s414)).z, asuint((fxo_tmp_swap_second_s414)).x));
    float4 fxo_tmp_swap_second_s423 = (asuint(asfloat(uint4(fxo_tmp_ssa_s421.w, fxo_tmp_ssa_s421.w, fxo_tmp_ssa_s421.w, fxo_tmp_ssa_s421.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s414)).x, asuint((fxo_tmp_swap_second_s414)).y, asuint((fxo_tmp_swap_second_s414)).z, asuint((fxo_tmp_swap_second_s414)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s402)).x, asuint((fxo_tmp_swap_second_s402)).y, asuint((fxo_tmp_swap_second_s402)).z, asuint((fxo_tmp_swap_second_s402)).x));
    uint4 fxo_tmp_ssa_s424 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s417)).y, asuint((fxo_tmp_swap_second_s417)).y, asuint((fxo_tmp_swap_second_s417)).y, asuint((fxo_tmp_swap_second_s417)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s401)).y, asuint((fxo_tmp_swap_first_s401)).y, asuint((fxo_tmp_swap_first_s401)).y, asuint((fxo_tmp_swap_first_s401)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s425 = (asuint(asfloat(uint4(fxo_tmp_ssa_s424.w, fxo_tmp_ssa_s424.w, fxo_tmp_ssa_s424.w, fxo_tmp_ssa_s424.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s401)).x, asuint((fxo_tmp_swap_first_s401)).y, asuint((fxo_tmp_swap_first_s401)).z, asuint((fxo_tmp_swap_first_s401)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s417)).x, asuint((fxo_tmp_swap_second_s417)).y, asuint((fxo_tmp_swap_second_s417)).z, asuint((fxo_tmp_swap_second_s417)).x));
    float4 fxo_tmp_swap_second_s426 = (asuint(asfloat(uint4(fxo_tmp_ssa_s424.w, fxo_tmp_ssa_s424.w, fxo_tmp_ssa_s424.w, fxo_tmp_ssa_s424.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s417)).x, asuint((fxo_tmp_swap_second_s417)).y, asuint((fxo_tmp_swap_second_s417)).z, asuint((fxo_tmp_swap_second_s417)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s401)).x, asuint((fxo_tmp_swap_first_s401)).y, asuint((fxo_tmp_swap_first_s401)).z, asuint((fxo_tmp_swap_first_s401)).x));
    uint4 fxo_tmp_ssa_s427 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s404)).y, asuint((fxo_tmp_swap_first_s404)).y, asuint((fxo_tmp_swap_first_s404)).y, asuint((fxo_tmp_swap_first_s404)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s413)).y, asuint((fxo_tmp_swap_first_s413)).y, asuint((fxo_tmp_swap_first_s413)).y, asuint((fxo_tmp_swap_first_s413)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s428 = (asuint(asfloat(uint4(fxo_tmp_ssa_s427.w, fxo_tmp_ssa_s427.w, fxo_tmp_ssa_s427.w, fxo_tmp_ssa_s427.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s413)).x, asuint((fxo_tmp_swap_first_s413)).y, asuint((fxo_tmp_swap_first_s413)).z, asuint((fxo_tmp_swap_first_s413)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s404)).x, asuint((fxo_tmp_swap_first_s404)).y, asuint((fxo_tmp_swap_first_s404)).z, asuint((fxo_tmp_swap_first_s404)).x));
    float4 fxo_tmp_swap_second_s429 = (asuint(asfloat(uint4(fxo_tmp_ssa_s427.w, fxo_tmp_ssa_s427.w, fxo_tmp_ssa_s427.w, fxo_tmp_ssa_s427.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s404)).x, asuint((fxo_tmp_swap_first_s404)).y, asuint((fxo_tmp_swap_first_s404)).z, asuint((fxo_tmp_swap_first_s404)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s413)).x, asuint((fxo_tmp_swap_first_s413)).y, asuint((fxo_tmp_swap_first_s413)).z, asuint((fxo_tmp_swap_first_s413)).x));
    uint4 fxo_tmp_ssa_s430 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s423)).y, asuint((fxo_tmp_swap_second_s423)).y, asuint((fxo_tmp_swap_second_s423)).y, asuint((fxo_tmp_swap_second_s423)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s420)).y, asuint((fxo_tmp_swap_second_s420)).y, asuint((fxo_tmp_swap_second_s420)).y, asuint((fxo_tmp_swap_second_s420)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s431 = (asuint(asfloat(uint4(fxo_tmp_ssa_s430.w, fxo_tmp_ssa_s430.w, fxo_tmp_ssa_s430.w, fxo_tmp_ssa_s430.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s420)).x, asuint((fxo_tmp_swap_second_s420)).y, asuint((fxo_tmp_swap_second_s420)).z, asuint((fxo_tmp_swap_second_s420)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s423)).x, asuint((fxo_tmp_swap_second_s423)).y, asuint((fxo_tmp_swap_second_s423)).z, asuint((fxo_tmp_swap_second_s423)).x));
    float4 fxo_tmp_swap_second_s432 = (asuint(asfloat(uint4(fxo_tmp_ssa_s430.w, fxo_tmp_ssa_s430.w, fxo_tmp_ssa_s430.w, fxo_tmp_ssa_s430.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s423)).x, asuint((fxo_tmp_swap_second_s423)).y, asuint((fxo_tmp_swap_second_s423)).z, asuint((fxo_tmp_swap_second_s423)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s420)).x, asuint((fxo_tmp_swap_second_s420)).y, asuint((fxo_tmp_swap_second_s420)).z, asuint((fxo_tmp_swap_second_s420)).x));
    uint4 fxo_tmp_ssa_s433 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s419)).y, asuint((fxo_tmp_swap_first_s419)).y, asuint((fxo_tmp_swap_first_s419)).y, asuint((fxo_tmp_swap_first_s419)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s422)).y, asuint((fxo_tmp_swap_first_s422)).y, asuint((fxo_tmp_swap_first_s422)).y, asuint((fxo_tmp_swap_first_s422)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s434 = (asuint(asfloat(uint4(fxo_tmp_ssa_s433.w, fxo_tmp_ssa_s433.w, fxo_tmp_ssa_s433.w, fxo_tmp_ssa_s433.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s422)).x, asuint((fxo_tmp_swap_first_s422)).y, asuint((fxo_tmp_swap_first_s422)).z, asuint((fxo_tmp_swap_first_s422)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s419)).x, asuint((fxo_tmp_swap_first_s419)).y, asuint((fxo_tmp_swap_first_s419)).z, asuint((fxo_tmp_swap_first_s419)).x));
    float4 fxo_tmp_swap_second_s435 = (asuint(asfloat(uint4(fxo_tmp_ssa_s433.w, fxo_tmp_ssa_s433.w, fxo_tmp_ssa_s433.w, fxo_tmp_ssa_s433.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s419)).x, asuint((fxo_tmp_swap_first_s419)).y, asuint((fxo_tmp_swap_first_s419)).z, asuint((fxo_tmp_swap_first_s419)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s422)).x, asuint((fxo_tmp_swap_first_s422)).y, asuint((fxo_tmp_swap_first_s422)).z, asuint((fxo_tmp_swap_first_s422)).x));
    uint4 fxo_tmp_ssa_s436 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s429)).y, asuint((fxo_tmp_swap_second_s429)).y, asuint((fxo_tmp_swap_second_s429)).y, asuint((fxo_tmp_swap_second_s429)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s426)).y, asuint((fxo_tmp_swap_second_s426)).y, asuint((fxo_tmp_swap_second_s426)).y, asuint((fxo_tmp_swap_second_s426)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s437 = (asuint(asfloat(uint4(fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s426)).x, asuint((fxo_tmp_swap_second_s426)).y, asuint((fxo_tmp_swap_second_s426)).z, asuint((fxo_tmp_swap_second_s426)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s429)).x, asuint((fxo_tmp_swap_second_s429)).y, asuint((fxo_tmp_swap_second_s429)).z, asuint((fxo_tmp_swap_second_s429)).x));
    float4 fxo_tmp_swap_second_s438 = (asuint(asfloat(uint4(fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s429)).x, asuint((fxo_tmp_swap_second_s429)).y, asuint((fxo_tmp_swap_second_s429)).z, asuint((fxo_tmp_swap_second_s429)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s426)).x, asuint((fxo_tmp_swap_second_s426)).y, asuint((fxo_tmp_swap_second_s426)).z, asuint((fxo_tmp_swap_second_s426)).x));
    uint4 fxo_tmp_ssa_s439 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s425)).y, asuint((fxo_tmp_swap_first_s425)).y, asuint((fxo_tmp_swap_first_s425)).y, asuint((fxo_tmp_swap_first_s425)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s428)).y, asuint((fxo_tmp_swap_first_s428)).y, asuint((fxo_tmp_swap_first_s428)).y, asuint((fxo_tmp_swap_first_s428)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s440 = (asuint(asfloat(uint4(fxo_tmp_ssa_s439.w, fxo_tmp_ssa_s439.w, fxo_tmp_ssa_s439.w, fxo_tmp_ssa_s439.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s428)).x, asuint((fxo_tmp_swap_first_s428)).y, asuint((fxo_tmp_swap_first_s428)).z, asuint((fxo_tmp_swap_first_s428)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s425)).x, asuint((fxo_tmp_swap_first_s425)).y, asuint((fxo_tmp_swap_first_s425)).z, asuint((fxo_tmp_swap_first_s425)).x));
    float4 fxo_tmp_swap_second_s441 = (asuint(asfloat(uint4(fxo_tmp_ssa_s439.w, fxo_tmp_ssa_s439.w, fxo_tmp_ssa_s439.w, fxo_tmp_ssa_s439.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s425)).x, asuint((fxo_tmp_swap_first_s425)).y, asuint((fxo_tmp_swap_first_s425)).z, asuint((fxo_tmp_swap_first_s425)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s428)).x, asuint((fxo_tmp_swap_first_s428)).y, asuint((fxo_tmp_swap_first_s428)).z, asuint((fxo_tmp_swap_first_s428)).x));
    uint4 fxo_tmp_ssa_s442 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s435)).y, asuint((fxo_tmp_swap_second_s435)).y, asuint((fxo_tmp_swap_second_s435)).y, asuint((fxo_tmp_swap_second_s435)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s431)).y, asuint((fxo_tmp_swap_first_s431)).y, asuint((fxo_tmp_swap_first_s431)).y, asuint((fxo_tmp_swap_first_s431)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s443 = (asuint(asfloat(uint4(fxo_tmp_ssa_s442.w, fxo_tmp_ssa_s442.w, fxo_tmp_ssa_s442.w, fxo_tmp_ssa_s442.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s431)).x, asuint((fxo_tmp_swap_first_s431)).y, asuint((fxo_tmp_swap_first_s431)).z, asuint((fxo_tmp_swap_first_s431)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s435)).x, asuint((fxo_tmp_swap_second_s435)).y, asuint((fxo_tmp_swap_second_s435)).z, asuint((fxo_tmp_swap_second_s435)).x));
    float4 fxo_tmp_swap_second_s444 = (asuint(asfloat(uint4(fxo_tmp_ssa_s442.w, fxo_tmp_ssa_s442.w, fxo_tmp_ssa_s442.w, fxo_tmp_ssa_s442.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s435)).x, asuint((fxo_tmp_swap_second_s435)).y, asuint((fxo_tmp_swap_second_s435)).z, asuint((fxo_tmp_swap_second_s435)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s431)).x, asuint((fxo_tmp_swap_first_s431)).y, asuint((fxo_tmp_swap_first_s431)).z, asuint((fxo_tmp_swap_first_s431)).x));
    uint4 fxo_tmp_ssa_s445 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_first_s434)).y, asuint((fxo_tmp_swap_first_s434)).y, asuint((fxo_tmp_swap_first_s434)).y, asuint((fxo_tmp_swap_first_s434)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_second_s438)).y, asuint((fxo_tmp_swap_second_s438)).y, asuint((fxo_tmp_swap_second_s438)).y, asuint((fxo_tmp_swap_second_s438)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s446 = (asuint(asfloat(uint4(fxo_tmp_ssa_s445.w, fxo_tmp_ssa_s445.w, fxo_tmp_ssa_s445.w, fxo_tmp_ssa_s445.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s438)).x, asuint((fxo_tmp_swap_second_s438)).y, asuint((fxo_tmp_swap_second_s438)).z, asuint((fxo_tmp_swap_second_s438)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s434)).x, asuint((fxo_tmp_swap_first_s434)).y, asuint((fxo_tmp_swap_first_s434)).z, asuint((fxo_tmp_swap_first_s434)).x));
    float4 fxo_tmp_swap_second_s447 = (asuint(asfloat(uint4(fxo_tmp_ssa_s445.w, fxo_tmp_ssa_s445.w, fxo_tmp_ssa_s445.w, fxo_tmp_ssa_s445.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s434)).x, asuint((fxo_tmp_swap_first_s434)).y, asuint((fxo_tmp_swap_first_s434)).z, asuint((fxo_tmp_swap_first_s434)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s438)).x, asuint((fxo_tmp_swap_second_s438)).y, asuint((fxo_tmp_swap_second_s438)).z, asuint((fxo_tmp_swap_second_s438)).x));
    uint4 fxo_tmp_ssa_s448 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s441)).y, asuint((fxo_tmp_swap_second_s441)).y, asuint((fxo_tmp_swap_second_s441)).y, asuint((fxo_tmp_swap_second_s441)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s437)).y, asuint((fxo_tmp_swap_first_s437)).y, asuint((fxo_tmp_swap_first_s437)).y, asuint((fxo_tmp_swap_first_s437)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s449 = (asuint(asfloat(uint4(fxo_tmp_ssa_s448.w, fxo_tmp_ssa_s448.w, fxo_tmp_ssa_s448.w, fxo_tmp_ssa_s448.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s437)).x, asuint((fxo_tmp_swap_first_s437)).y, asuint((fxo_tmp_swap_first_s437)).z, asuint((fxo_tmp_swap_first_s437)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s441)).x, asuint((fxo_tmp_swap_second_s441)).y, asuint((fxo_tmp_swap_second_s441)).z, asuint((fxo_tmp_swap_second_s441)).x));
    float4 fxo_tmp_swap_second_s450 = (asuint(asfloat(uint4(fxo_tmp_ssa_s448.w, fxo_tmp_ssa_s448.w, fxo_tmp_ssa_s448.w, fxo_tmp_ssa_s448.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s441)).x, asuint((fxo_tmp_swap_second_s441)).y, asuint((fxo_tmp_swap_second_s441)).z, asuint((fxo_tmp_swap_second_s441)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s437)).x, asuint((fxo_tmp_swap_first_s437)).y, asuint((fxo_tmp_swap_first_s437)).z, asuint((fxo_tmp_swap_first_s437)).x));
    uint4 fxo_tmp_ssa_s451 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s447)).y, asuint((fxo_tmp_swap_second_s447)).y, asuint((fxo_tmp_swap_second_s447)).y, asuint((fxo_tmp_swap_second_s447)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s443)).y, asuint((fxo_tmp_swap_first_s443)).y, asuint((fxo_tmp_swap_first_s443)).y, asuint((fxo_tmp_swap_first_s443)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s452 = (asuint(asfloat(uint4(fxo_tmp_ssa_s451.w, fxo_tmp_ssa_s451.w, fxo_tmp_ssa_s451.w, fxo_tmp_ssa_s451.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s443)).x, asuint((fxo_tmp_swap_first_s443)).y, asuint((fxo_tmp_swap_first_s443)).z, asuint((fxo_tmp_swap_first_s443)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s447)).x, asuint((fxo_tmp_swap_second_s447)).y, asuint((fxo_tmp_swap_second_s447)).z, asuint((fxo_tmp_swap_second_s447)).x));
    float4 fxo_tmp_swap_second_s453 = (asuint(asfloat(uint4(fxo_tmp_ssa_s451.w, fxo_tmp_ssa_s451.w, fxo_tmp_ssa_s451.w, fxo_tmp_ssa_s451.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s447)).x, asuint((fxo_tmp_swap_second_s447)).y, asuint((fxo_tmp_swap_second_s447)).z, asuint((fxo_tmp_swap_second_s447)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s443)).x, asuint((fxo_tmp_swap_first_s443)).y, asuint((fxo_tmp_swap_first_s443)).z, asuint((fxo_tmp_swap_first_s443)).x));
    uint4 fxo_tmp_ssa_s454 = asuint((asfloat(((asfloat(uint4(asuint((fxo_tmp_swap_second_s450)).y, asuint((fxo_tmp_swap_second_s450)).y, asuint((fxo_tmp_swap_second_s450)).y, asuint((fxo_tmp_swap_second_s450)).y)) < asfloat(uint4(asuint((fxo_tmp_swap_first_s446)).y, asuint((fxo_tmp_swap_first_s446)).y, asuint((fxo_tmp_swap_first_s446)).y, asuint((fxo_tmp_swap_first_s446)).y)))) ? 0xffffffffu : 0u)));
    float4 fxo_tmp_swap_first_s455 = (asuint(asfloat(uint4(fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_first_s446)).x, asuint((fxo_tmp_swap_first_s446)).y, asuint((fxo_tmp_swap_first_s446)).z, asuint((fxo_tmp_swap_first_s446)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_second_s450)).x, asuint((fxo_tmp_swap_second_s450)).y, asuint((fxo_tmp_swap_second_s450)).z, asuint((fxo_tmp_swap_second_s450)).x));
    float4 fxo_tmp_swap_second_s456 = (asuint(asfloat(uint4(fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w))) != 0u) ? asfloat(uint4(asuint((fxo_tmp_swap_second_s450)).x, asuint((fxo_tmp_swap_second_s450)).y, asuint((fxo_tmp_swap_second_s450)).z, asuint((fxo_tmp_swap_second_s450)).x)) : asfloat(uint4(asuint((fxo_tmp_swap_first_s446)).x, asuint((fxo_tmp_swap_first_s446)).y, asuint((fxo_tmp_swap_first_s446)).z, asuint((fxo_tmp_swap_first_s446)).x));
    r0.w = fxo_tmp_ssa_s454.w;
    r1.xy = fxo_tmp_ssa_s360.xy;
    r1.w = fxo_tmp_ssa_s360.w;
    r2.xyz = asuint((fxo_tmp_swap_first_s416)).xyz;
    r3.xyz = asuint((fxo_tmp_swap_first_s440)).xyz;
    r4.xzw = fxo_tmp_ssa_s363.xzw;
    r5.xyz = asuint((fxo_tmp_swap_first_s449)).xyz;
    r6.xyz = asuint((fxo_tmp_swap_first_s455)).xyz;
    r7.xyz = asuint((fxo_tmp_swap_second_s456)).xyz;
    r8.xyz = asuint((fxo_tmp_swap_first_s452)).xyz;
    r9.xyz = asuint((fxo_tmp_swap_second_s453)).xyz;
    r10.xyz = asuint((fxo_tmp_swap_second_s444)).xyz;
    r11.xyz = asuint((fxo_tmp_swap_second_s432)).xyz;
    r12.xyz = asuint((fxo_tmp_swap_second_s411)).xyz;
    x0[30].xyz = (asfloat(r12.xyzx)).xyz;
    x0[31].xyz = (asfloat(r11.xyzx)).xyz;
    x0[32].xyz = (asfloat(r10.xyzx)).xyz;
    x0[33].xyz = (asfloat(r9.xyzx)).xyz;
    x0[34].xyz = (asfloat(r8.xyzx)).xyz;
    x0[35].xyz = (asfloat(r7.xyzx)).xyz;
    x0[36].xyz = (asfloat(r6.xyzx)).xyz;
    x0[37].xyz = (asfloat(r5.xyzx)).xyz;
    x0[38].xyz = (asfloat(r3.xyzx)).xyz;
    x0[39].xyz = (asfloat(r2.xyzx)).xyz;
    bool4 fxo_tmp_expr_s457 = (asint((0u).xxxx) < asint(r4.yyyy));
    float4 fxo_tmp_expr_s458 = asfloat((fxo_tmp_expr_s457) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s459 = (asuint(uint4(asuint(fxo_tmp_expr_s458).w, asuint(fxo_tmp_expr_s458).w, asuint(fxo_tmp_expr_s458).w, asuint(fxo_tmp_expr_s458).w)) | asuint(uint4(r0.z, r0.z, r0.z, r0.z)));
    r0.z = fxo_tmp_ssa_s459.z;
    r0.w = asuint(asfloat(((asint((0u).xxxx) < asint(r4.yyyy))) ? 0xffffffffu : 0u)).w;
    if (asuint((r0.zzzz).x) == 0u) {
        g_armorMaskUAV[asuint(r0.xyyy).xy] = (uint4(0u, 0u, 0u, 0u)).x;
        return;
    }
    precise float4 fxo_tmp_precise_s460 = (asfloat(r1.zzzz) * (0.003921569f).xxxx);
    uint4 fxo_tmp_ssa_s461 = asuint((fxo_tmp_precise_s460));
    r0.z = asuint(fxo_tmp_ssa_s461).z;
    x9[0].x = ((0.0f).xxxx).x;
    x9[1].x = ((0.0f).xxxx).x;
    x9[2].x = ((0.0f).xxxx).x;
    x9[3].x = ((0.0f).xxxx).x;
    uint4 fxo_ssa_8345_0 = asuint(((0.0f).xxxx));
    r0.w = fxo_ssa_8345_0.w;
    while (true) {
        r1.x = asuint((asfloat(((asint(r0.wwww) >= asint((10u).xxxx))) ? 0xffffffffu : 0u))).x;
        if (asuint((r1.xxxx).x) != 0u) {
            break;
        }
        r1.xyzw = asuint((float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, asfloat(4294967295u)))).xyzw;
        r2.x = asuint(((0.0f).xxxx)).x;
        while (true) {
            r2.y = asuint((asfloat(((asint(r2.xxxx) >= asint((4u).xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((r2.yyyy).x) != 0u) {
                break;
            }
            r2.y = asuint((x9[asuint((asfloat(r2.xxxx)).x)].xxxx)).y;
            r2.y = (((r2.xxxx * (10u).xxxx) + r2.yyyy)).y;
            r2.yzw = asuint((x0[asuint((asfloat(r2.yyyy)).x)].xxyz)).yzw;
            r3.x = asuint((asfloat(((asfloat(r2.zzzz) < asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
            r1.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r1.xyzx))).xyz;
            r1.w = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.wwww))).w;
            r2.x = (asint((r2.xxxx + (1u).xxxx))).x;
        }
        r2.x = asuint((asfloat(((asint((4294967295u).xxxx) < asint(r1.wwww))) ? 0xffffffffu : 0u))).x;
        if (asuint((r2.xxxx).x) != 0u) {
            x0[(40 + asuint((asfloat(r0.wwww)).x))].xyz = (asfloat(r1.xyzx)).xyz;
            r2.x = asuint((x9[asuint((asfloat(r1.wwww)).x)].xxxx)).x;
            r2.x = (asint((r2.xxxx + (1u).xxxx))).x;
            x9[asuint((asfloat(r1.wwww)).x)].x = (asfloat(r2.xxxx)).x;
        }
        else {
            break;
        }
        r0.w = (asint((r0.wwww + (1u).xxxx))).w;
    }
    if (UseModernHE == true) {
    }
    else {
        uint4 fxo_tmp_ssa_s800 = asuint((x0[40].yyyy));
        r1.x = fxo_tmp_ssa_s800.x;
        r1.y = asuint((asfloat(((asint(asuint(float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy)) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
        precise float4 fxo_tmp_precise_s801 = (float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx * (1.4f).xxxx);
        uint4 fxo_tmp_ssa_s802 = asuint((fxo_tmp_precise_s801));
        precise float4 fxo_tmp_precise_s463 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx);
        uint4 fxo_tmp_ssa_s464 = asuint((fxo_tmp_precise_s463));
        uint4 fxo_tmp_ssa_s803 = asuint((float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx));
        uint4 fxo_ssa_8541_0 = asuint(((0.0f).xxxx));
        uint4 fxo_tmp_ssa_s465 = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx));
        uint4 fxo_tmp_ssa_s804 = asuint((float4(0.0f, 0.0f, 0.0f, asfloat(4294967295u))));
        uint4 fxo_ssa_8560_0 = asuint(((0.0f).xxxx));
        r1.z = asuint(fxo_tmp_ssa_s802).z;
        r1.w = asuint(fxo_tmp_ssa_s464).w;
        r2.xy = asuint(asfloat(((float4(1e-05f, 0.0f, 0.0f, 0.0f) < float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).ywyy)) ? 0xffffffffu : 0u)).xy;
        r2.z = fxo_tmp_ssa_s803.z;
        r2.w = fxo_ssa_8541_0.w;
        r3.xy = fxo_tmp_ssa_s804.xy;
        r3.z = fxo_tmp_ssa_s465.z;
        r3.w = fxo_tmp_ssa_s804.w;
        r4.x = fxo_ssa_8560_0.x;
    }
    if (UseModernHE == true) {
        precise float4 fxo_tmp_precise_s463 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx);
        uint4 fxo_tmp_ssa_s464 = asuint((fxo_tmp_precise_s463));
        uint4 fxo_ssa_8519_0 = asuint(((0.0f).xxxx));
        uint4 fxo_tmp_ssa_s465 = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx));
        uint4 fxo_tmp_ssa_s466 = asuint((float4(0.0f, asfloat(4294967295u), 0.0f, 0.0f)));
        float4 fxo_tmp_ssa_s467 = float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w);
        r1.x = asuint(fxo_tmp_ssa_s464).x;
        r1.y = asuint(asfloat(((abs(fxo_tmp_ssa_s467.xxxx) < (1e-05f).xxxx)) ? 0xffffffffu : 0u)).y;
        r1.z = asuint(asfloat((((0.0f).xxxx >= fxo_tmp_ssa_s467.yyyy)) ? 0xffffffffu : 0u)).z;
        r1.w = fxo_ssa_8519_0.w;
        r2.x = fxo_tmp_ssa_s465.x;
        r2.yz = fxo_tmp_ssa_s466.yz;
    }
    else {
    }
    while (true) {
        if (UseModernHE == true) {
            r2.w = asuint((asfloat(((asint(r2.zzzz) >= asint(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((r2.wwww).x) != 0u) {
                break;
            }
            r2.w = asuint((x0[(40 + asuint((asfloat(r2.zzzz)).x))].xxxx)).w;
            r2.w = asuint((asfloat(uint4(asfloat(r2.wwww))))).w;
            r3.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.w = asuint((asfloat(((asint(r2.yyyy) == asint(r3.xxxx))) ? 0xffffffffu : 0u))).w;
            if (asuint((r2.wwww).x) != 0u) {
                r2.w = (asint((r2.zzzz + (1u).xxxx))).w;
                r2.z = r2.wwww.z;
                continue;
            }
            r2.w = ((r3.wwww & (1u).xxxx)).w;
            r4.x = asuint((x0[(40 + asuint((asfloat(r2.zzzz)).x))].zzzz)).x;
            r4.x = asuint((max(asfloat(r4.xxxx), (1e-05f).xxxx))).x;
            r4.x = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r4.xxxx) : (1.0f).xxxx)).x;
            precise float4 fxo_tmp_precise_s788 = (asfloat(r3.yyyy) / asfloat(r4.xxxx));
            uint4 fxo_tmp_ssa_s789 = asuint((fxo_tmp_precise_s788));
            r4.x = fxo_tmp_ssa_s789.x;
            r2.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r4.xxxx) : asfloat(r3.yyyy))).w;
            precise float4 fxo_tmp_precise_s790 = ((-asfloat(r2.xxxx)) + asfloat(r2.wwww));
            uint4 fxo_tmp_ssa_s791 = asuint((fxo_tmp_precise_s790));
            r3.y = fxo_tmp_ssa_s791.y;
            precise float4 fxo_tmp_precise_s792 = mad(asfloat(r3.yyyy), asfloat(r1.xxxx), (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s793 = asuint((fxo_tmp_precise_s792));
            r3.y = fxo_tmp_ssa_s793.y;
            precise float4 fxo_tmp_precise_s794 = (asfloat(r3.yyyy) * (100.0f).xxxx);
            uint4 fxo_tmp_ssa_s795 = asuint((fxo_tmp_precise_s794));
            r3.y = fxo_tmp_ssa_s795.y;
            r3.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).z;
            if (asuint((r3.zzzz).x) != 0u) {
                r3.z = asuint((asfloat(((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy >= asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r1.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? (asfloat(2u)).xxxx : (asfloat(1u)).xxxx)).w;
                break;
            }
            precise float4 fxo_tmp_precise_s796 = (asfloat(r2.wwww) * float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w).xxxx);
            uint4 fxo_tmp_ssa_s797 = asuint((fxo_tmp_precise_s796));
            r2.w = fxo_tmp_ssa_s797.w;
            precise float4 fxo_tmp_precise_s798 = mad((-asfloat(r2.wwww)), (3.0f).xxxx, asfloat(r2.xxxx));
            uint4 fxo_tmp_ssa_s799 = asuint((fxo_tmp_precise_s798));
            r2.x = fxo_tmp_ssa_s799.x;
            r2.w = asuint((asfloat(((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).zzzz < asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
            r2.w = ((uint4)((asuint(r1.yyyy) | asuint(r2.wwww)))).w;
            r2.w = ((uint4)((asuint(r1.zzzz) | asuint(r2.wwww)))).w;
            if (asuint((r2.wwww).x) != 0u) {
                r1.w = asuint(((0.0f).xxxx)).w;
                break;
            }
            r2.w = ((r3.wwww & (4u).xxxx)).w;
            r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r2.yyyy))).y;
            r2.z = (asint((r2.zzzz + (1u).xxxx))).z;
            r1.w = asuint(((0.0f).xxxx)).w;
        }
        else {
            r4.y = asuint((asfloat(((asint(r4.xxxx) < asint(r0.wwww))) ? 0xffffffffu : 0u))).y;
            r4.z = asuint((asfloat(((asfloat(r3.zzzz) >= (1e-05f).xxxx)) ? 0xffffffffu : 0u))).z;
            r4.y = ((r4.zzzz & r4.yyyy)).y;
            if (asuint((r4.yyyy).x) == 0u) {
                break;
            }
            r4.y = asuint((x0[(40 + asuint((asfloat(r4.xxxx)).x))].xxxx)).y;
            r4.y = asuint((asfloat(uint4(asfloat(r4.yyyy))))).y;
            r5.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r4.y = asuint((asfloat(((asint(r3.wwww) == asint(r5.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((r4.yyyy).x) != 0u) {
                r4.y = (asint((r4.xxxx + (1u).xxxx))).y;
                r4.x = r4.yyyy.x;
                continue;
            }
            r4.yzw = ((r5.wwww & uint4(0u, 1u, 2u, 8u))).yzw;
            r6.x = asuint((x0[(40 + asuint((asfloat(r4.xxxx)).x))].zzzz)).x;
            r6.x = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r6.xxxx) : (1.0f).xxxx)).x;
            r4.z = asuint((asfloat(((asint(r4.zzzz) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).z;
            r6.y = asuint((asfloat(((asint(r2.zzzz) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
            r4.z = ((r4.zzzz & r6.yyyy)).z;
            r6.y = asuint((asfloat((((1e-05f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).y;
            r4.z = ((r4.zzzz & r6.yyyy)).z;
            r6.z = asuint((asfloat(((float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).zzzz >= asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).z;
            r4.w = asuint((asfloat(((asint(r4.wwww) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).w;
            r4.w = ((uint4)((asuint(r1.yyyy) | asuint(r4.wwww)))).w;
            precise float4 fxo_tmp_precise_s829 = (asfloat(r5.yyyy) * (3.0f).xxxx);
            uint4 fxo_tmp_ssa_s830 = asuint((fxo_tmp_precise_s829));
            r6.w = fxo_tmp_ssa_s830.w;
            r6.w = asuint((asfloat(((asfloat(r6.wwww) >= float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx)) ? 0xffffffffu : 0u))).w;
            r4.w = ((uint4)((asuint(r4.wwww) | asuint(r6.wwww)))).w;
            r4.w = ((r4.wwww & r6.zzzz)).w;
            r4.z = ((r4.wwww & r4.zzzz)).z;
            r4.w = ((uint4)(~asuint(r3.xxxx))).w;
            r4.z = ((r4.wwww & r4.zzzz)).z;
            if (asuint((r4.zzzz).x) != 0u) {
                break;
            }
            r4.z = asuint((x0[(40 + asuint((asfloat(r4.xxxx)).x))].yyyy)).z;
            precise float4 fxo_tmp_precise_s831 = ((-asfloat(r1.xxxx)) + asfloat(r4.zzzz));
            uint4 fxo_tmp_ssa_s832 = asuint((fxo_tmp_precise_s831));
            r4.z = fxo_tmp_ssa_s832.z;
            precise float4 fxo_tmp_precise_s833 = (asfloat(r4.zzzz) + (0.1f).xxxx);
            uint4 fxo_tmp_ssa_s834 = asuint((fxo_tmp_precise_s833));
            r4.z = fxo_tmp_ssa_s834.z;
            precise float4 fxo_tmp_precise_s835 = ((-asfloat(r3.yyyy)) + asfloat(r4.zzzz));
            uint4 fxo_tmp_ssa_s836 = asuint((fxo_tmp_precise_s835));
            r4.w = fxo_tmp_ssa_s836.w;
            r6.z = asuint((asfloat((((0.0f).xxxx < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).z;
            r6.z = ((r3.xxxx & r6.zzzz)).z;
            precise float4 fxo_tmp_precise_s837 = mad((-asfloat(r4.wwww)), float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).wwww, (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s838 = asuint((fxo_tmp_precise_s837));
            r4.w = fxo_tmp_ssa_s838.w;
            r4.w = asuint((asuint(asfloat(r6.zzzz)) != 0u ? asfloat(r4.wwww) : (1.0f).xxxx)).w;
            r6.z = asuint((asfloat(((asfloat(r6.xxxx) < (1.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            r6.z = ((r2.xxxx & r6.zzzz)).z;
            r6.w = ((r5.wwww & (16u).xxxx)).w;
            r6.w = asuint((asfloat(((asint(r6.wwww) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).w;
            r6.y = ((r6.yyyy & r6.wwww)).y;
            precise float4 fxo_tmp_precise_s839 = (asfloat(r5.yyyy) + asfloat(r5.yyyy));
            uint4 fxo_tmp_ssa_s840 = asuint((fxo_tmp_precise_s839));
            r6.w = fxo_tmp_ssa_s840.w;
            r7.x = asuint((asfloat(((asfloat(r6.wwww) < float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx)) ? 0xffffffffu : 0u))).x;
            r6.y = ((r6.yyyy & r7.xxxx)).y;
            precise float4 fxo_tmp_precise_s841 = (asfloat(r1.zzzz) / asfloat(r6.wwww));
            uint4 fxo_tmp_ssa_s842 = asuint((fxo_tmp_precise_s841));
            r6.w = fxo_tmp_ssa_s842.w;
            r6.y = asuint((asuint(asfloat(r6.yyyy)) != 0u ? asfloat(r6.wwww) : (1.0f).xxxx)).y;
            precise float4 fxo_tmp_precise_s843 = (asfloat(r6.yyyy) * float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).yyyy);
            uint4 fxo_tmp_ssa_s844 = asuint((fxo_tmp_precise_s843));
            r6.y = fxo_tmp_ssa_s844.y;
            precise float4 fxo_tmp_precise_s845 = ((-asfloat(r6.xxxx)) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s846 = asuint((fxo_tmp_precise_s845));
            r6.w = fxo_tmp_ssa_s846.w;
            r6.w = asuint((sqrt(asfloat(r6.wwww)))).w;
            precise float4 fxo_tmp_precise_s847 = mad(asfloat(r6.xxxx), (-0.0187293f).xxxx, (0.074261f).xxxx);
            uint4 fxo_tmp_ssa_s848 = asuint((fxo_tmp_precise_s847));
            r7.x = fxo_tmp_ssa_s848.x;
            precise float4 fxo_tmp_precise_s849 = mad(asfloat(r7.xxxx), asfloat(r6.xxxx), (-0.2121144f).xxxx);
            uint4 fxo_tmp_ssa_s850 = asuint((fxo_tmp_precise_s849));
            r7.x = fxo_tmp_ssa_s850.x;
            precise float4 fxo_tmp_precise_s851 = mad(asfloat(r7.xxxx), asfloat(r6.xxxx), (1.5707288f).xxxx);
            uint4 fxo_tmp_ssa_s852 = asuint((fxo_tmp_precise_s851));
            r7.x = fxo_tmp_ssa_s852.x;
            precise float4 fxo_tmp_precise_s853 = mad(asfloat(r7.xxxx), asfloat(r6.wwww), (-asfloat(r6.yyyy)));
            uint4 fxo_tmp_ssa_s854 = asuint((fxo_tmp_precise_s853));
            r6.y = fxo_tmp_ssa_s854.y;
            r6.y = asuint((min(asfloat(r6.yyyy), (1.5707963f).xxxx))).y;
            r6.w = asuint((asfloat(((asfloat(r6.yyyy) < (1e-05f).xxxx)) ? 0xffffffffu : 0u))).w;
            r6.y = asuint((cos(asfloat(r6.yyyy)))).y;
            r6.y = asuint((asuint(asfloat(r6.wwww)) != 0u ? (1.0f).xxxx : asfloat(r6.yyyy))).y;
            r6.x = asuint((asuint(asfloat(r6.zzzz)) != 0u ? asfloat(r6.yyyy) : asfloat(r6.xxxx))).x;
            r6.x = asuint((max(asfloat(r6.xxxx), (1e-05f).xxxx))).x;
            precise float4 fxo_tmp_precise_s855 = (asfloat(r5.yyyy) / asfloat(r6.xxxx));
            uint4 fxo_tmp_ssa_s856 = asuint((fxo_tmp_precise_s855));
            r6.x = fxo_tmp_ssa_s856.x;
            r4.y = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r6.xxxx) : asfloat(r5.yyyy))).y;
            precise float4 fxo_tmp_precise_s857 = mad(asfloat(r3.zzzz), asfloat(r4.wwww), (-asfloat(r4.yyyy)));
            uint4 fxo_tmp_ssa_s858 = asuint((fxo_tmp_precise_s857));
            r6.x = fxo_tmp_ssa_s858.x;
            r5.z = asuint((asfloat((((1e-05f).xxxx < asfloat(r5.zzzz))) ? 0xffffffffu : 0u))).z;
            if (asuint((r5.zzzz).x) != 0u) {
                precise float4 fxo_tmp_precise_s861 = mad((-asfloat(r3.zzzz)), asfloat(r4.wwww), asfloat(r4.yyyy));
                uint4 fxo_tmp_ssa_s862 = asuint((fxo_tmp_precise_s861));
                r4.y = fxo_tmp_ssa_s862.y;
                precise float4 fxo_tmp_precise_s863 = mad(asfloat(r4.yyyy), asfloat(r1.wwww), (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s864 = asuint((fxo_tmp_precise_s863));
                r4.y = fxo_tmp_ssa_s864.y;
                precise float4 fxo_tmp_precise_s865 = (asfloat(r4.yyyy) * (100.0f).xxxx);
                uint4 fxo_tmp_ssa_s866 = asuint((fxo_tmp_precise_s865));
                r4.y = fxo_tmp_ssa_s866.y;
                r4.w = asuint((asfloat(((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy < asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).w;
                r5.z = asuint((asfloat(((asfloat(r4.yyyy) < float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).zzzz)) ? 0xffffffffu : 0u))).z;
                r4.w = ((r4.wwww & r5.zzzz)).w;
                r4.y = asuint((asfloat(((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy >= asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).y;
                r4.y = ((r4.yyyy & (2u).xxxx)).y;
                r2.w = asuint((asuint(asfloat(r4.wwww)) != 0u ? (asfloat(1u)).xxxx : asfloat(r4.yyyy))).w;
                break;
            }
            r4.y = ((r5.wwww & (4u).xxxx)).y;
            r3.w = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r5.xxxx) : asfloat(r3.wwww))).w;
            precise float4 fxo_tmp_precise_s859 = mad(asfloat(r5.yyyy), (0.001f).xxxx, asfloat(r4.zzzz));
            uint4 fxo_tmp_ssa_s860 = asuint((fxo_tmp_precise_s859));
            r4.y = fxo_tmp_ssa_s860.y;
            r3.y = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r4.yyyy) : asfloat(r3.yyyy))).y;
            r3.x = r2.yyyy.x;
            r3.z = r6.xxxx.z;
            r4.x = (asint((r4.xxxx + (1u).xxxx))).x;
            r2.w = asuint(((0.0f).xxxx)).w;
        }
    }
    if (UseModernHE == true) {
        precise float4 fxo_tmp_precise_s468 = saturate((asfloat(r0.zzzz) * fxo_cb_0[(17 + asuint((asfloat(r1.wwww)).x))].wwww));
        uint4 fxo_tmp_ssa_s469 = asuint((fxo_tmp_precise_s468));
        uint4 fxo_tmp_ssa_s470 = asuint((saturate(fxo_cb_0[(17 + asuint((asfloat(r1.wwww)).x))].xyzx)));
        precise float4 fxo_tmp_precise_s471 = mad(asfloat(uint4(fxo_tmp_ssa_s470.x, fxo_tmp_ssa_s470.y, fxo_tmp_ssa_s470.z, fxo_tmp_ssa_s470.x)), float4(255.0f, 255.0f, 255.0f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s472 = asuint((fxo_tmp_precise_s471));
        uint4 fxo_tmp_ssa_s473 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s472).x, asuint(fxo_tmp_ssa_s472).y, asuint(fxo_tmp_ssa_s472).z, asuint(fxo_tmp_ssa_s472).x)))));
        uint4 fxo_tmp_ssa_s474 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s473.x, fxo_tmp_ssa_s473.y, fxo_tmp_ssa_s473.z, fxo_tmp_ssa_s473.x))))));
        uint fxo_tmp_expr_s475 = fxo_tmp_ssa_s474.y;
        uint4 fxo_tmp_expr_s476 = uint4(fxo_tmp_expr_s475, fxo_tmp_expr_s475, fxo_tmp_expr_s475, fxo_tmp_expr_s475);
        int4 fxo_tmp_expr_s477 = (fxo_tmp_expr_s476 * (256u).xxxx);
        uint fxo_tmp_expr_s478 = fxo_tmp_ssa_s474.x;
        uint4 fxo_tmp_expr_s479 = uint4(fxo_tmp_expr_s478, fxo_tmp_expr_s478, fxo_tmp_expr_s478, fxo_tmp_expr_s478);
        int4 fxo_tmp_expr_s480 = (fxo_tmp_expr_s477 + fxo_tmp_expr_s479);
        uint fxo_tmp_expr_s481 = asuint(fxo_tmp_ssa_s469).z;
        precise float4 fxo_tmp_precise_s482 = mad(asfloat(uint4(fxo_tmp_expr_s481, fxo_tmp_expr_s481, fxo_tmp_expr_s481, fxo_tmp_expr_s481)), (255.0f).xxxx, (0.5f).xxxx);
        uint4 fxo_tmp_ssa_s483 = asuint((fxo_tmp_precise_s482));
        uint fxo_tmp_expr_s484 = asuint(fxo_tmp_ssa_s483).z;
        uint4 fxo_tmp_ssa_s485 = asuint((floor(asfloat(uint4(fxo_tmp_expr_s484, fxo_tmp_expr_s484, fxo_tmp_expr_s484, fxo_tmp_expr_s484)))));
        uint4 fxo_tmp_ssa_s486 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s485.z, fxo_tmp_ssa_s485.z, fxo_tmp_ssa_s485.z, fxo_tmp_ssa_s485.z))))));
        uint fxo_tmp_expr_s487 = fxo_tmp_ssa_s474.z;
        uint4 fxo_tmp_expr_s488 = uint4(fxo_tmp_expr_s487, fxo_tmp_expr_s487, fxo_tmp_expr_s487, fxo_tmp_expr_s487);
        int4 fxo_tmp_expr_s489 = (fxo_tmp_expr_s488 * (65536u).xxxx);
        uint4 fxo_tmp_expr_s490 = uint4(fxo_tmp_expr_s480.w, fxo_tmp_expr_s480.w, fxo_tmp_expr_s480.w, fxo_tmp_expr_s480.w);
        int4 fxo_tmp_expr_s491 = (fxo_tmp_expr_s489 + fxo_tmp_expr_s490);
        g_armorMaskUAV[asuint(uint4(r0.x, r0.y, r0.y, r0.y)).xy] = (uint4(((uint4(fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w)).z, ((uint4(fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w)).z, ((uint4(fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w)).z, ((uint4(fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w)).z)).x;
        r0.z = asuint(((uint4(fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z, fxo_tmp_ssa_s486.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w, fxo_tmp_expr_s491.w))).z;
        r0.w = asuint(((uint4(fxo_tmp_ssa_s474.z, fxo_tmp_ssa_s474.z, fxo_tmp_ssa_s474.z, fxo_tmp_ssa_s474.z) * (65536u).xxxx) + uint4(fxo_tmp_expr_s480.w, fxo_tmp_expr_s480.w, fxo_tmp_expr_s480.w, fxo_tmp_expr_s480.w))).w;
        r1.xyz = fxo_tmp_ssa_s474.xyz;
    }
    else {
        precise float4 fxo_tmp_precise_s805 = saturate((asfloat(r0.zzzz) * fxo_cb_0[(17 + asuint((asfloat(r2.wwww)).x))].wwww));
        uint4 fxo_tmp_ssa_s806 = asuint((fxo_tmp_precise_s805));
        uint4 fxo_tmp_ssa_s807 = asuint((saturate(fxo_cb_0[(17 + asuint((asfloat(r2.wwww)).x))].xyzx)));
        precise float4 fxo_tmp_precise_s808 = mad(asfloat(uint4(fxo_tmp_ssa_s807.x, fxo_tmp_ssa_s807.y, fxo_tmp_ssa_s807.z, fxo_tmp_ssa_s807.x)), float4(255.0f, 255.0f, 255.0f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s809 = asuint((fxo_tmp_precise_s808));
        uint4 fxo_tmp_ssa_s810 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s809).x, asuint(fxo_tmp_ssa_s809).y, asuint(fxo_tmp_ssa_s809).z, asuint(fxo_tmp_ssa_s809).x)))));
        uint4 fxo_tmp_ssa_s811 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s810.x, fxo_tmp_ssa_s810.y, fxo_tmp_ssa_s810.z, fxo_tmp_ssa_s810.x))))));
        uint fxo_tmp_expr_s812 = fxo_tmp_ssa_s811.y;
        uint4 fxo_tmp_expr_s813 = uint4(fxo_tmp_expr_s812, fxo_tmp_expr_s812, fxo_tmp_expr_s812, fxo_tmp_expr_s812);
        int4 fxo_tmp_expr_s814 = (fxo_tmp_expr_s813 * (256u).xxxx);
        uint fxo_tmp_expr_s815 = fxo_tmp_ssa_s811.x;
        uint4 fxo_tmp_expr_s816 = uint4(fxo_tmp_expr_s815, fxo_tmp_expr_s815, fxo_tmp_expr_s815, fxo_tmp_expr_s815);
        int4 fxo_tmp_expr_s817 = (fxo_tmp_expr_s814 + fxo_tmp_expr_s816);
        uint fxo_tmp_expr_s818 = asuint(fxo_tmp_ssa_s806).z;
        precise float4 fxo_tmp_precise_s819 = mad(asfloat(uint4(fxo_tmp_expr_s818, fxo_tmp_expr_s818, fxo_tmp_expr_s818, fxo_tmp_expr_s818)), (255.0f).xxxx, (0.5f).xxxx);
        uint4 fxo_tmp_ssa_s820 = asuint((fxo_tmp_precise_s819));
        uint fxo_tmp_expr_s821 = asuint(fxo_tmp_ssa_s820).z;
        uint4 fxo_tmp_ssa_s822 = asuint((floor(asfloat(uint4(fxo_tmp_expr_s821, fxo_tmp_expr_s821, fxo_tmp_expr_s821, fxo_tmp_expr_s821)))));
        uint4 fxo_tmp_ssa_s823 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s822.z, fxo_tmp_ssa_s822.z, fxo_tmp_ssa_s822.z, fxo_tmp_ssa_s822.z))))));
        uint fxo_tmp_expr_s824 = fxo_tmp_ssa_s811.z;
        uint4 fxo_tmp_expr_s825 = uint4(fxo_tmp_expr_s824, fxo_tmp_expr_s824, fxo_tmp_expr_s824, fxo_tmp_expr_s824);
        int4 fxo_tmp_expr_s826 = (fxo_tmp_expr_s825 * (65536u).xxxx);
        uint4 fxo_tmp_expr_s827 = uint4(fxo_tmp_expr_s817.w, fxo_tmp_expr_s817.w, fxo_tmp_expr_s817.w, fxo_tmp_expr_s817.w);
        int4 fxo_tmp_expr_s828 = (fxo_tmp_expr_s826 + fxo_tmp_expr_s827);
        g_armorMaskUAV[asuint(uint4(r0.x, r0.y, r0.y, r0.y)).xy] = (uint4(((uint4(fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w)).z, ((uint4(fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w)).z, ((uint4(fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w)).z, ((uint4(fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w)).z)).x;
        r0.z = asuint(((uint4(fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z, fxo_tmp_ssa_s823.z) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w, fxo_tmp_expr_s828.w))).z;
        r0.w = asuint(((uint4(fxo_tmp_ssa_s811.z, fxo_tmp_ssa_s811.z, fxo_tmp_ssa_s811.z, fxo_tmp_ssa_s811.z) * (65536u).xxxx) + uint4(fxo_tmp_expr_s817.w, fxo_tmp_expr_s817.w, fxo_tmp_expr_s817.w, fxo_tmp_expr_s817.w))).w;
        r1.xyz = fxo_tmp_ssa_s811.xyz;
    }
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((float4(uint4(dispatchThreadID, 0u).xyxx)));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y)) >= float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxxy)) ? 0xffffffffu : 0u)));
    r0.xy = fxo_tmp_ssa_s1.xy;
    r0.z = (asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) | asuint(uint4(fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z))).z;
    r0.w = fxo_tmp_ssa_s2.w;
    if (asuint((r0.zzzz).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(asuint(uint4(dispatchThreadID, 0u).xyyy)).xy]))).yzxw));
    precise float4 fxo_tmp_precise_s4 = (asfloat(uint4(r0.x, r0.y, r0.x, r0.x)) * float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).zwzz);
    uint4 fxo_tmp_ssa_s5 = asuint((fxo_tmp_precise_s4));
    r0.z = fxo_tmp_ssa_s3.z;
    r1.xy = asuint(fxo_tmp_ssa_s5).xy;
    r1.xy = asuint((saturate(asfloat(r1.xyxx)))).xy;
    precise float4 fxo_tmp_precise_s6 = (asfloat(r1.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx);
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint4 fxo_tmp_ssa_s8 = uint4(dispatchThreadID, 0u).xyxx;
    uint4 fxo_tmp_ssa_s9 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s10 = asuint((g_armorDepthSRV.Load(asint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.w)).xyz).yzwx));
    precise float4 fxo_tmp_expr_s11 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    precise float4 fxo_tmp_precise_s12 = ((-fxo_tmp_expr_s11.xxxx) + fxo_tmp_expr_s11.zzzz);
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    uint fxo_tmp_expr_s14 = asuint(fxo_tmp_ssa_s13).z;
    precise float4 fxo_tmp_precise_s15 = mad(asfloat(uint4(fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.w)), asfloat(uint4(fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
    uint fxo_tmp_expr_s17 = asuint(fxo_tmp_ssa_s16).w;
    precise float4 fxo_tmp_precise_s18 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(uint4(fxo_tmp_expr_s17, fxo_tmp_expr_s17, fxo_tmp_expr_s17, fxo_tmp_expr_s17)));
    uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
    uint4 fxo_tmp_ssa_s20 = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s7).x, asuint(fxo_tmp_ssa_s7).y, asuint(fxo_tmp_ssa_s7).x, asuint(fxo_tmp_ssa_s7).x)).xy, (0.0f).xxxx.x).yzxw));
    uint fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s19).w;
    precise float4 fxo_tmp_precise_s22 = (asfloat(uint4(fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21)) + (-abs(asfloat(uint4(fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s20.z)))));
    uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
    uint fxo_tmp_expr_s24 = asuint(fxo_tmp_ssa_s23).w;
    precise float4 fxo_tmp_precise_s25 = ((-abs(asfloat(uint4(fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s20.z)))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s26 = asuint((fxo_tmp_precise_s25));
    uint fxo_tmp_expr_s27 = asuint(fxo_tmp_ssa_s26).z;
    uint4 fxo_tmp_expr_s28 = uint4(fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24);
    float4 fxo_tmp_expr_s29 = abs(asfloat(fxo_tmp_expr_s28));
    bool4 fxo_tmp_expr_s30 = (fxo_tmp_expr_s29 >= (0.001f).xxxx);
    float4 fxo_tmp_expr_s31 = asfloat((fxo_tmp_expr_s30) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s32 = uint4(fxo_tmp_expr_s27, fxo_tmp_expr_s27, fxo_tmp_expr_s27, fxo_tmp_expr_s27);
    float4 fxo_tmp_expr_s33 = abs(asfloat(fxo_tmp_expr_s32));
    bool4 fxo_tmp_expr_s34 = (fxo_tmp_expr_s33 < (1e-05f).xxxx);
    float4 fxo_tmp_expr_s35 = asfloat((fxo_tmp_expr_s34) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s36 = ((uint4)((asuint(uint4(asuint(fxo_tmp_expr_s31).w, asuint(fxo_tmp_expr_s31).w, asuint(fxo_tmp_expr_s31).w, asuint(fxo_tmp_expr_s31).w)) | asuint(uint4(asuint(fxo_tmp_expr_s35).z, asuint(fxo_tmp_expr_s35).z, asuint(fxo_tmp_expr_s35).z, asuint(fxo_tmp_expr_s35).z)))));
    uint4 fxo_tmp_ssa_s37 = asuint((g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s7).x, asuint(fxo_tmp_ssa_s7).y, asuint(fxo_tmp_ssa_s7).x, asuint(fxo_tmp_ssa_s7).x)).xy, (0.0f).xxxx.x).wxyz));
    precise float4 fxo_tmp_precise_s38 = (asfloat(uint4(fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x)) * (255.0f).xxxx);
    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
    uint4 fxo_tmp_ssa_s40 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).x)))));
    precise float4 fxo_tmp_precise_s41 = (asfloat(uint4(fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x)) + (-128.0f).xxxx);
    uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
    uint fxo_tmp_expr_s43 = fxo_tmp_ssa_s40.x;
    uint4 fxo_tmp_expr_s44 = uint4(fxo_tmp_expr_s43, fxo_tmp_expr_s43, fxo_tmp_expr_s43, fxo_tmp_expr_s43);
    bool4 fxo_tmp_expr_s45 = (asfloat(fxo_tmp_expr_s44) >= (128.0f).xxxx);
    float4 fxo_tmp_expr_s46 = asfloat((fxo_tmp_expr_s45) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s47 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s46).y, asuint(fxo_tmp_expr_s46).y, asuint(fxo_tmp_expr_s46).y, asuint(fxo_tmp_expr_s46).y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).z)) : asfloat(uint4(fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x))));
    precise float4 fxo_tmp_precise_s48 = (asfloat(uint4(fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x)) + (-64.0f).xxxx);
    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
    uint fxo_tmp_expr_s50 = fxo_tmp_ssa_s47.x;
    uint4 fxo_tmp_expr_s51 = uint4(fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50);
    bool4 fxo_tmp_expr_s52 = (asfloat(fxo_tmp_expr_s51) >= (64.0f).xxxx);
    float4 fxo_tmp_expr_s53 = asfloat((fxo_tmp_expr_s52) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s54 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s53).y, asuint(fxo_tmp_expr_s53).y, asuint(fxo_tmp_expr_s53).y, asuint(fxo_tmp_expr_s53).y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).z)) : asfloat(uint4(fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x))));
    precise float4 fxo_tmp_precise_s55 = (asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)) + (-32.0f).xxxx);
    uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
    uint fxo_tmp_expr_s57 = fxo_tmp_ssa_s54.x;
    uint4 fxo_tmp_expr_s58 = uint4(fxo_tmp_expr_s57, fxo_tmp_expr_s57, fxo_tmp_expr_s57, fxo_tmp_expr_s57);
    bool4 fxo_tmp_expr_s59 = (asfloat(fxo_tmp_expr_s58) >= (32.0f).xxxx);
    float4 fxo_tmp_expr_s60 = asfloat((fxo_tmp_expr_s59) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s61 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s60).y, asuint(fxo_tmp_expr_s60).y, asuint(fxo_tmp_expr_s60).y, asuint(fxo_tmp_expr_s60).y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).z)) : asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x))));
    uint4 fxo_tmp_ssa_s62 = asuint((asfloat(int4(asfloat(uint4(fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x))))));
    uint4 fxo_tmp_ssa_s63 = ((uint4)(asuint(max(asint(uint4(fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y)), asint((0u - uint4(fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y)))))));
    r0.w = fxo_tmp_ssa_s36.w;
    r1.x = fxo_tmp_ssa_s61.x;
    r1.y = fxo_tmp_ssa_s63.y;
    r1.z = (asuint(uint4(fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y)) ^ asuint((8u).xxxx)).z;
    r2.xy = fxo_tmp_ssa_s8.xy;
    r2.zw = fxo_tmp_ssa_s9.zw;
    r1.y = (r1.yyyy >> ((3u).xxxx & 31u)).y;
    uint4 fxo_tmp_ssa_s64 = ((uint4)(0u - asuint(r1.yyyy)));
    r1.w = fxo_tmp_ssa_s64.w;
    r1.z = ((r1.zzzz & (2147483648u).xxxx)).z;
    float4 fxo_tmp_expr_s65 = (asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.yyyy));
    uint4 fxo_tmp_ssa_s66 = asuint((float4(asint(uint4(asuint(fxo_tmp_expr_s65).y, asuint(fxo_tmp_expr_s65).y, asuint(fxo_tmp_expr_s65).y, asuint(fxo_tmp_expr_s65).y)))));
    precise float4 fxo_tmp_precise_s67 = mad((-asfloat(uint4(fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y))), (8.0f).xxxx, asfloat(uint4(r1.x, r1.x, r1.x, r1.x)));
    uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
    uint4 fxo_tmp_ssa_s69 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).x, asuint(fxo_tmp_ssa_s68).x))))));
    uint fxo_tmp_expr_s70 = fxo_tmp_ssa_s69.x;
    uint4 fxo_tmp_expr_s71 = uint4(fxo_tmp_expr_s70, fxo_tmp_expr_s70, fxo_tmp_expr_s70, fxo_tmp_expr_s70);
    bool4 fxo_tmp_expr_s72 = (asint(fxo_tmp_expr_s71) != asint((5u).xxxx));
    float4 fxo_tmp_expr_s73 = asfloat((fxo_tmp_expr_s72) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s74 = (asuint(r0.wwww) | asuint(uint4(asuint(fxo_tmp_expr_s73).x, asuint(fxo_tmp_expr_s73).x, asuint(fxo_tmp_expr_s73).x, asuint(fxo_tmp_expr_s73).x)));
    r0.w = fxo_tmp_ssa_s74.w;
    r1.x = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)) != asint((5u).xxxx))) ? 0xffffffffu : 0u)).x;
    r1.y = fxo_tmp_ssa_s66.y;
    if (asuint((r0.wwww).x) != 0u) {
        g_armorMaskUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = (uint4(0u, 0u, 0u, 0u)).x;
        return;
    }
    precise float4 fxo_tmp_precise_s75 = mad(float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).zwzz, asfloat(r0.xyxx), (-float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w).xyxx));
    uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
    precise float4 fxo_tmp_precise_s77 = (asfloat(uint4(asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).x, asuint(fxo_tmp_ssa_s76).x)) * float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww);
    uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
    uint4 fxo_tmp_expr_s79 = asuint(fxo_tmp_ssa_s78);
    uint4 fxo_tmp_expr_s80 = uint4(fxo_tmp_expr_s79.x, asuint(fxo_tmp_ssa_s76).y, fxo_tmp_expr_s79.x, fxo_tmp_expr_s79.x);
    float4 fxo_tmp_expr_s81 = asfloat(fxo_tmp_expr_s80);
    float4 fxo_tmp_expr_s82 = dot(fxo_tmp_expr_s81.xy, fxo_tmp_expr_s81.xy).xxxx;
    uint4 fxo_tmp_ssa_s83 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s82).x, asuint(fxo_tmp_expr_s82).x, asuint(fxo_tmp_expr_s82).x, asuint(fxo_tmp_expr_s82).x)))));
    r0.x = asuint(asfloat(((float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx < asfloat(uint4(fxo_tmp_ssa_s83.x, fxo_tmp_ssa_s83.x, fxo_tmp_ssa_s83.x, fxo_tmp_ssa_s83.x)))) ? 0xffffffffu : 0u)).x;
    r0.y = asuint(fxo_tmp_ssa_s76).y;
    if (asuint((r0.xxxx).x) != 0u) {
        g_armorMaskUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = (uint4(0u, 0u, 0u, 0u)).x;
        return;
    }
    r0.x = ((r0.zzzz & (255u).xxxx)).x;
    uint4 fxo_tmp_ssa_s84 = asuint((float4(r0.xxxx)));
    uint4 fxo_tmp_ssa_s85 = ((uint4)((asuint(uint4(r0.z, r0.z, r0.z, r0.z)) >> (asuint(uint4(0u, 8u, 0u, 16u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 0u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 0u, 8u)), 32u) != 0u)))));
    uint4 fxo_tmp_ssa_s86 = asuint((float4(uint4(fxo_tmp_ssa_s85.y, fxo_tmp_ssa_s85.y, fxo_tmp_ssa_s85.y, fxo_tmp_ssa_s85.w))));
    precise float4 fxo_tmp_precise_s87 = (asfloat(uint4(fxo_tmp_ssa_s84.x, fxo_tmp_ssa_s86.y, fxo_tmp_ssa_s86.w, fxo_tmp_ssa_s84.x)) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f));
    uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
    r0.x = fxo_tmp_ssa_s84.x;
    r0.y = fxo_tmp_ssa_s86.y;
    r0.w = fxo_tmp_ssa_s86.w;
    r1.xyz = asuint(fxo_tmp_ssa_s88).xyz;
    r0.z = (r0.zzzz >> ((24u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s89 = asuint((float4(r0.zzzz)));
    precise float4 fxo_tmp_precise_s90 = (asfloat(uint4(fxo_tmp_ssa_s89.z, fxo_tmp_ssa_s89.z, fxo_tmp_ssa_s89.z, fxo_tmp_ssa_s89.z)) * (0.003921569f).xxxx);
    uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
    bool4 fxo_expr_35 = (float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < asfloat(r1.xyzx));
    float4 fxo_expr_36 = asfloat((fxo_expr_35) ? 0xffffffffu : 0u);
    uint4 fxo_expr_37 = asuint(fxo_expr_36);
    bool4 fxo_expr_38 = (float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < asfloat(r1.xyzx));
    float4 fxo_expr_39 = asfloat((fxo_expr_38) ? 0xffffffffu : 0u);
    uint4 fxo_expr_40 = uint4(fxo_expr_37.y, fxo_expr_37.y, fxo_expr_37.y, fxo_expr_37.y);
    uint4 fxo_expr_41 = uint4(fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x);
    uint4 fxo_expr_42 = (asuint(fxo_expr_40) | asuint(fxo_expr_41));
    uint4 fxo_ssa_518_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z)) | asuint(uint4(fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x)))));
    precise float4 fxo_tmp_precise_s99 = (asfloat(uint4(asuint(fxo_tmp_ssa_s91).z, asuint(fxo_tmp_ssa_s91).z, asuint(fxo_tmp_ssa_s91).z, asuint(fxo_tmp_ssa_s91).z)) * float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).yyyy);
    uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
    uint4 fxo_ssa_533_0 = asuint((asuint(asfloat(uint4(fxo_ssa_518_0.x, fxo_ssa_518_0.x, fxo_ssa_518_0.x, fxo_ssa_518_0.x))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s100).z, asuint(fxo_tmp_ssa_s100).z, asuint(fxo_tmp_ssa_s100).z, asuint(fxo_tmp_ssa_s100).z)) : float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).yyyy));
    precise float4 fxo_tmp_precise_s102 = (asfloat(uint4(r0.x, r0.y, r0.x, r0.w)) + float4(0.5f, 0.5f, 0.0f, 0.5f));
    uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
    uint4 fxo_tmp_ssa_s104 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).w)))));
    uint4 fxo_tmp_ssa_s105 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.y, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.w))))));
    uint fxo_tmp_expr_s106 = fxo_tmp_ssa_s105.y;
    uint4 fxo_tmp_expr_s107 = uint4(fxo_tmp_expr_s106, fxo_tmp_expr_s106, fxo_tmp_expr_s106, fxo_tmp_expr_s106);
    int4 fxo_tmp_expr_s108 = (fxo_tmp_expr_s107 * (256u).xxxx);
    uint fxo_tmp_expr_s109 = fxo_tmp_ssa_s105.x;
    uint4 fxo_tmp_expr_s110 = uint4(fxo_tmp_expr_s109, fxo_tmp_expr_s109, fxo_tmp_expr_s109, fxo_tmp_expr_s109);
    int4 fxo_tmp_expr_s111 = (fxo_tmp_expr_s108 + fxo_tmp_expr_s110);
    uint4 fxo_tmp_ssa_s112 = asuint(asfloat(((float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < asfloat(r1.xyzx))) ? 0xffffffffu : 0u));
    r0.x = asuint(((uint4(fxo_tmp_ssa_s105.w, fxo_tmp_ssa_s105.w, fxo_tmp_ssa_s105.w, fxo_tmp_ssa_s105.w) * (65536u).xxxx) + uint4(fxo_tmp_expr_s111.x, fxo_tmp_expr_s111.x, fxo_tmp_expr_s111.x, fxo_tmp_expr_s111.x))).x;
    r0.y = fxo_tmp_ssa_s105.y;
    r0.z = fxo_ssa_533_0.z;
    r0.w = fxo_tmp_ssa_s105.w;
    r1.x = asuint(asfloat(((asfloat(uint4(fxo_ssa_533_0.z, fxo_ssa_533_0.z, fxo_ssa_533_0.z, fxo_ssa_533_0.z)) < (1e-04f).xxxx)) ? 0xffffffffu : 0u)).x;
    r1.yz = fxo_tmp_ssa_s112.yz;
    r0.z = asuint((saturate(asfloat(r0.zzzz)))).z;
    precise float4 fxo_tmp_precise_s113 = mad(asfloat(r0.zzzz), (255.0f).xxxx, (0.5f).xxxx);
    uint4 fxo_tmp_ssa_s114 = asuint((fxo_tmp_precise_s113));
    uint4 fxo_tmp_ssa_s115 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s114).y, asuint(fxo_tmp_ssa_s114).y, asuint(fxo_tmp_ssa_s114).y, asuint(fxo_tmp_ssa_s114).y)))));
    uint4 fxo_tmp_ssa_s116 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s115.y, fxo_tmp_ssa_s115.y, fxo_tmp_ssa_s115.y, fxo_tmp_ssa_s115.y))))));
    uint fxo_tmp_expr_s117 = fxo_tmp_ssa_s116.y;
    uint4 fxo_tmp_expr_s118 = uint4(fxo_tmp_expr_s117, fxo_tmp_expr_s117, fxo_tmp_expr_s117, fxo_tmp_expr_s117);
    int4 fxo_tmp_expr_s119 = (fxo_tmp_expr_s118 * (16777216u).xxxx);
    uint4 fxo_tmp_expr_s120 = uint4(r0.x, r0.x, r0.x, r0.x);
    int4 fxo_tmp_expr_s121 = (fxo_tmp_expr_s119 + fxo_tmp_expr_s120);
    g_armorMaskUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = (uint4(asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x)))).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x)))).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x)))).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x)))).x)).x;
    r0.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x, fxo_tmp_expr_s121.x)))).x;
    r0.y = fxo_tmp_ssa_s116.y;
    return;
}

VS_OUTPUT_1 fxo_entry5(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 transformed = mul(float4(input.position0, 1.0), g_worldMatrix);
    output.sv_position0 = transformed.w * g_viewProjMatrix[3] + mul(transformed.xyz, (float3x4)g_viewProjMatrix);
    return output;
}

void fxo_entry6()
{
}

[numthreads(8, 8, 1)]
void fxo_entry7(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = asuint(((uint4(dispatchThreadID, 0u).xxxx * (2u).xxxx) + (1u).xxxx)).x;
    r0.y = ((uint4(dispatchThreadID, 0u).yyyy & (1u).xxxx)).y;
    uint4 fxo_tmp_expr_s1 = ((0u - r0.yyyy) + r0.xxxx);
    uint4 fxo_tmp_ssa_s2 = asuint((float4(uint4(asint(fxo_tmp_expr_s1).x, asint(fxo_tmp_expr_s1).x, asint(fxo_tmp_expr_s1).x, asint(fxo_tmp_expr_s1).x))));
    uint4 fxo_tmp_ssa_s3 = asuint((float4(uint4(dispatchThreadID, 0u).yyyy)));
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)) >= float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xyxx)) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s5 = asint(((0u - r0.yyyy) + r0.xxxx));
    r0.x = asuint(fxo_tmp_ssa_s5).x;
    r1.x = (asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)) | asuint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x))).x;
    r1.y = fxo_tmp_ssa_s4.y;
    if (asuint((r1.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s6 = uint4(dispatchThreadID, 0u).yyyy;
    r0.yzw = fxo_tmp_ssa_s6.yzw;
    r1.xyzw = (asint((r0.xwww + uint4(0u, 1u, 1u, 1u)))).xyzw;
    precise float4 fxo_tmp_precise_s7 = (float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xyyy + float4(-1.0f, -1.0f, -1.0f, -1.0f));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(int4(fxo_tmp_precise_s7))));
    uint4 fxo_tmp_ssa_s9 = ((uint4)(asuint(min(asint(r1), asint(fxo_tmp_ssa_s8)))));
    uint4 fxo_tmp_ssa_s10 = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(fxo_tmp_ssa_s9.xyzw.xyzw).xy]))).xyzw));
    r1.x = fxo_tmp_ssa_s10.x;
    r1.yzw = fxo_tmp_ssa_s9.yzw;
    r2.xyzw = fxo_tmp_ssa_s8.xyzw;
    r1.y = ((r1.xxxx & (255u).xxxx)).y;
    uint4 fxo_ssa_123_0 = asuint((float4(r1.yyyy)));
    precise float4 fxo_precise_128 = (asfloat(uint4(fxo_ssa_123_0.y, fxo_ssa_123_0.y, fxo_ssa_123_0.y, fxo_ssa_123_0.y)) * (0.003921569f).xxxx);
    uint4 fxo_ssa_128_0 = asuint((fxo_precise_128));
    uint4 fxo_ssa_135_0 = ((uint4)((asuint(uint4(r1.x, r1.x, r1.x, r1.x)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
    uint4 fxo_ssa_150_0 = asuint((float4(uint4(fxo_ssa_135_0.y, fxo_ssa_135_0.y, fxo_ssa_135_0.z, fxo_ssa_135_0.y))));
    r1.yz = fxo_ssa_150_0.yz;
    r3.x = asuint(fxo_ssa_128_0).x;
    r1.x = (r1.xxxx >> ((24u).xxxx & 31u)).x;
    uint4 fxo_ssa_162_0 = asuint((float4(r1.xxxx)));
    precise float4 fxo_precise_167 = (asfloat(uint4(r1.y, r1.y, r1.z, fxo_ssa_162_0.x)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
    uint4 fxo_ssa_167_0 = asuint((fxo_precise_167));
    r1.x = fxo_ssa_162_0.x;
    r3.yzw = asuint(fxo_ssa_167_0).yzw;
    r1.xy = (asint((r0.xwxx + uint4(0u, 4294967295u, 0u, 0u)))).xy;
    uint4 fxo_tmp_ssa_s19 = ((uint4)(asuint(max(asint(r1.yyyy), asint((0u).xxxx)))));
    uint4 fxo_tmp_ssa_s20 = ((uint4)(asuint(min(asint(r2.xwww), asint(uint4(r1.x, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s19.z))))));
    uint4 fxo_tmp_ssa_s21 = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(fxo_tmp_ssa_s20.xyzw.xyzw).xy]))).xyzw));
    r1.x = fxo_tmp_ssa_s21.x;
    r1.yzw = fxo_tmp_ssa_s20.yzw;
    r1.y = ((r1.xxxx & (255u).xxxx)).y;
    uint4 fxo_ssa_217_0 = asuint((float4(r1.yyyy)));
    precise float4 fxo_precise_222 = (asfloat(uint4(fxo_ssa_217_0.y, fxo_ssa_217_0.y, fxo_ssa_217_0.y, fxo_ssa_217_0.y)) * (0.003921569f).xxxx);
    uint4 fxo_ssa_222_0 = asuint((fxo_precise_222));
    uint4 fxo_ssa_229_0 = ((uint4)((asuint(uint4(r1.x, r1.x, r1.x, r1.x)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
    uint4 fxo_ssa_244_0 = asuint((float4(uint4(fxo_ssa_229_0.y, fxo_ssa_229_0.y, fxo_ssa_229_0.z, fxo_ssa_229_0.y))));
    r1.yz = fxo_ssa_244_0.yz;
    r4.x = asuint(fxo_ssa_222_0).x;
    r1.x = (r1.xxxx >> ((24u).xxxx & 31u)).x;
    uint4 fxo_ssa_256_0 = asuint((float4(r1.xxxx)));
    precise float4 fxo_precise_261 = (asfloat(uint4(r1.y, r1.y, r1.z, fxo_ssa_256_0.x)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
    uint4 fxo_ssa_261_0 = asuint((fxo_precise_261));
    precise float4 fxo_precise_271 = (asfloat(r3) + asfloat(uint4(r4.x, asuint(fxo_ssa_261_0).y, asuint(fxo_ssa_261_0).z, asuint(fxo_ssa_261_0).w)));
    r1.xyzw = asuint(fxo_precise_271).xyzw;
    r4.yzw = asuint(fxo_ssa_261_0).yzw;
    r3.xyzw = (asint((r0.xwww + uint4(1u, 0u, 0u, 0u)))).xyzw;
    uint4 fxo_tmp_ssa_s23 = ((uint4)(asuint(min(asint(r2), asint(r3)))));
    uint4 fxo_tmp_ssa_s24 = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(fxo_tmp_ssa_s23.xyzw.xyzw).xy]))).xyzw));
    r3.x = fxo_tmp_ssa_s24.x;
    r3.yzw = fxo_tmp_ssa_s23.yzw;
    r3.y = ((r3.xxxx & (255u).xxxx)).y;
    uint4 fxo_tmp_ssa_s25 = asuint((float4(r3.yyyy)));
    precise float4 fxo_tmp_precise_s26 = (asfloat(uint4(fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.y)) * (0.003921569f).xxxx);
    uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
    uint4 fxo_tmp_ssa_s28 = ((uint4)((asuint(uint4(r3.x, r3.x, r3.x, r3.x)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
    uint4 fxo_tmp_ssa_s29 = asuint((float4(uint4(fxo_tmp_ssa_s28.y, fxo_tmp_ssa_s28.y, fxo_tmp_ssa_s28.z, fxo_tmp_ssa_s28.y))));
    r3.yz = fxo_tmp_ssa_s29.yz;
    r4.x = asuint(fxo_tmp_ssa_s27).x;
    r3.x = (r3.xxxx >> ((24u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s30 = asuint((float4(r3.xxxx)));
    precise float4 fxo_tmp_precise_s31 = (asfloat(uint4(r3.y, r3.y, r3.z, fxo_tmp_ssa_s30.x)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
    uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));
    precise float4 fxo_tmp_precise_s33 = (asfloat(r1) + asfloat(uint4(r4.x, asuint(fxo_tmp_ssa_s32).y, asuint(fxo_tmp_ssa_s32).z, asuint(fxo_tmp_ssa_s32).w)));
    r1.xyzw = asuint(fxo_tmp_precise_s33).xyzw;
    r3.x = fxo_tmp_ssa_s30.x;
    r4.yzw = asuint(fxo_tmp_ssa_s32).yzw;
    r3.yz = (asint((r0.xxwx + uint4(0u, 4294967295u, 0u, 0u)))).yz;
    uint4 fxo_tmp_ssa_s34 = ((uint4)(asuint(max(asint(r3.yyyy), asint((0u).xxxx)))));
    uint4 fxo_tmp_ssa_s35 = ((uint4)(asuint(min(asint(r2), asint(uint4(fxo_tmp_ssa_s34.x, r3.z, r3.z, r3.z))))));
    uint4 fxo_tmp_ssa_s36 = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(fxo_tmp_ssa_s35.xyzw.xyzw).xy]))).xyzw));
    r2.x = fxo_tmp_ssa_s36.x;
    r2.yzw = fxo_tmp_ssa_s35.yzw;
    r3.x = fxo_tmp_ssa_s34.x;
    r2.y = ((r2.xxxx & (255u).xxxx)).y;
    uint4 fxo_tmp_ssa_s37 = asuint((float4(r2.yyyy)));
    precise float4 fxo_tmp_precise_s38 = (asfloat(uint4(fxo_tmp_ssa_s37.y, fxo_tmp_ssa_s37.y, fxo_tmp_ssa_s37.y, fxo_tmp_ssa_s37.y)) * (0.003921569f).xxxx);
    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
    uint4 fxo_tmp_ssa_s40 = ((uint4)((asuint(uint4(r2.x, r2.x, r2.x, r2.x)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
    uint4 fxo_tmp_ssa_s41 = asuint((float4(uint4(fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s40.z, fxo_tmp_ssa_s40.y))));
    r2.yz = fxo_tmp_ssa_s41.yz;
    r3.x = asuint(fxo_tmp_ssa_s39).x;
    r2.x = (r2.xxxx >> ((24u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s42 = asuint((float4(r2.xxxx)));
    precise float4 fxo_tmp_precise_s43 = (asfloat(uint4(r2.y, r2.y, r2.z, fxo_tmp_ssa_s42.x)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
    uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
    precise float4 fxo_tmp_precise_s45 = (asfloat(r1) + asfloat(uint4(r3.x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).z, asuint(fxo_tmp_ssa_s44).w)));
    precise float4 fxo_tmp_precise_s46 = mad(fxo_tmp_precise_s45, float4(63.75f, 63.75f, 63.75f, 63.75f), float4(0.5f, 0.5f, 0.5f, 0.5f));
    uint4 fxo_tmp_ssa_s47 = asuint((floor(fxo_tmp_precise_s46)));
    uint4 fxo_tmp_ssa_s48 = asuint((asfloat(uint4(asfloat(fxo_tmp_ssa_s47)))));
    int4 fxo_tmp_expr_s49 = (fxo_tmp_ssa_s48.yyyy * (256u).xxxx);
    int4 fxo_tmp_expr_s50 = (fxo_tmp_expr_s49 + fxo_tmp_ssa_s48.xxxx);
    uint fxo_tmp_expr_s51 = fxo_tmp_ssa_s48.z;
    uint4 fxo_tmp_expr_s52 = uint4(fxo_tmp_expr_s51, fxo_tmp_expr_s51, fxo_tmp_expr_s51, fxo_tmp_expr_s51);
    int4 fxo_tmp_expr_s53 = (fxo_tmp_expr_s52 * (65536u).xxxx);
    uint4 fxo_tmp_expr_s54 = uint4(fxo_tmp_expr_s50.x, fxo_tmp_expr_s50.x, fxo_tmp_expr_s50.x, fxo_tmp_expr_s50.x);
    int4 fxo_tmp_expr_s55 = (fxo_tmp_expr_s53 + fxo_tmp_expr_s54);
    g_armorMaskUAV[asuint(r0.xyzw).xy] = (uint4(((uint4(fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x)).x, ((uint4(fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x)).x, ((uint4(fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x)).x, ((uint4(fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x)).x)).x;
    r1.x = asuint(((uint4(fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w, fxo_tmp_ssa_s48.w) * (16777216u).xxxx) + uint4(fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x, fxo_tmp_expr_s55.x))).x;
    r1.yzw = fxo_tmp_ssa_s48.yzw;
    r2.x = fxo_tmp_ssa_s42.x;
    r3.yzw = asuint(fxo_tmp_ssa_s44).yzw;
    return;
}

VS_OUTPUT_2 fxo_entry8(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    uint value = input.sv_vertexid0 % 3u;
    float2 value1 = value == uint2(1u, 2u) ? 1.0 : 0.0;
    uint value2 = input.sv_vertexid0 / 3u + g_triangleOffsets[g_currentPartID];
    float value3 = value != 0u ? 0.0 : 1.0;
    float product = value1.x * asfloat(g_allTriangles[value2].words[3]);
    float product1 = value1.x * asfloat(g_allTriangles[value2].words[4]);
    float product2 = value1.x * asfloat(g_allTriangles[value2].words[5]);
    uint words = g_allTriangles[value2].words[12];
    float4 transformed = mul(float4(float3(value1.y * asfloat(g_allTriangles[value2].words[6])
        + (value3 * asfloat(g_allTriangles[value2].words[0]) + product), value1.y
        * asfloat(g_allTriangles[value2].words[7]) + (value3 * asfloat(g_allTriangles[value2].words[1]) + product1),
        value1.y * asfloat(g_allTriangles[value2].words[8])
        + (value3 * asfloat(g_allTriangles[value2].words[2]) + product2)), 1.0), g_worldMatrix);
    output.sv_position0 = transformed.w * g_viewProjMatrix[3] + mul(transformed.xyz, (float3x4)g_viewProjMatrix);
    output.texcoord0 = transformed;
    output.texcoord1 = float4(mul(float3(asfloat(g_allTriangles[value2].words[9]),
        asfloat(g_allTriangles[value2].words[10]), asfloat(g_allTriangles[value2].words[11])),
        (float3x3)g_worldMatrix), 0.0001 < asfloat(g_tankMatInfos[words].words[2]) ? float(int(words)) : -1.0);
    return output;
}

PS_OUTPUT_1 fxo_entry9(VS_OUTPUT_2 input, uniform bool UseModernHE)
{
    PS_OUTPUT_1 output;
    float dotProduct = dot(input.texcoord1.xyz, normalize(g_shotOrigin.xyz - input.texcoord0.xyz));
    int value = int(input.texcoord1.w);
    uint words = g_tankMatInfos[value].words[1];
    uint words1 = g_tankMatInfos[value].words[3];
    bool condition3 = (words1 & 1u) != 0u;
    bool condition5 = abs(-input.texcoord1.w - 1.0) < 0.00001;
    float4 value8;
    uint value6;
    if (!UseModernHE)
    {
        bool condition = 0.00001 < asfloat(words);
        bool condition1 = asfloat(words) * 3.0 >= g_shellCaliber;
        uint2 value1 = words1 & uint2(2u, 8u);
        bool condition2 = g_shellMayRicochet && value1.x != 0u;
        float value2 = condition3 ? abs(dotProduct) : 1.0;
        if (!(condition && condition2 && (value1.y == 0u || !g_shellCheckCaliberForRicochet || condition1)
            && g_ricochetAngleCos >= value2))
        {
            bool condition4 = (words1 & 16u) != 0u;
            float sum = asfloat(words) * 2.0;
            float value3 = condition && condition4 && sum < g_shellCaliber ? g_shellCaliber * 1.4 / sum
                * g_normalizationAngle : g_normalizationAngle;
            float value4 = min((((0.074261 - value2 * 0.0187293) * value2 - 0.2121144) * value2 + 1.5707288)
                * sqrt(1.0 - value2) - value3, 1.5707963);
            float value5 = 0.00001 < g_normalizationAngle && value2 < 1.0 ? (value4 < 0.00001 ? 1.0 : cos(value4))
                : value2;
            float product = (((condition3 ? asfloat(words) / max(value5, 0.00001) : asfloat(words))
                - g_shellPiercingInfo.x) * (1.0 / g_shellPiercingInfo.x) + 1.0) * 100.0;
            value6 = g_shellPiercingInfo.y >= product ? 2u : product < g_shellPiercingInfo.z
                && g_shellPiercingInfo.y < product ? 1u : 0u;
        }
        else
        {
            value6 = 0u;
        }
    }
    else
    {
        float value7 = condition3 ? asfloat(words) / max(abs(dotProduct), 0.00001) : asfloat(words);
        value8 = saturate(g_colors[g_shellPiercingInfo.y >= ((value7 - g_shellPiercingInfo.x)
            * (1.0 / g_shellPiercingInfo.x) + 1.0) * 100.0 ? 2u : 1u]);
    }
    if (!UseModernHE)
    {
        value8 = saturate(g_colors[value6]);
    }
    uint4 value9 = uint4(floor(value8 * 255.0 + 0.5));
    output.sv_target0 = int(condition5 ? 0u : (value9.w << 24u) + ((value9.z << 16u) + ((value9.y << 8u) + value9.x)));
    return output;
}

technique ApplyPenetrationMask
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_toneMappingFilter, g_useCustomPattern);
    }
}

technique CalculateHitPoint
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique CastRays
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry3(g_useModernHE);
    }
}

technique DiscardPixels
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry4();
    }
}

technique DrawVisual
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? LEQUAL : GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry5();
        PixelShader = compile ps_5 fxo_entry6();
    }
}

technique InterpolatePixels
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry7();
    }
}

technique SimplePenMask
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? LEQUAL : GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry8();
        PixelShader = compile ps_4_0 fxo_entry9(g_useModernHE);
    }
}

