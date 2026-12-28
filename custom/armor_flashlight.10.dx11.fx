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
RWTexture2D<uint> g_armorMaskUAV;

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
    g_hitPointUAV[dispatchThreadID.x].words[0] = 0x7f7fffeeu;
    g_hitPointUAV[dispatchThreadID.x].words[1] = 0x7f7fffeeu;
    g_hitPointUAV[dispatchThreadID.x].words[2] = 0x7f7fffeeu;
    g_hitPointUAV[dispatchThreadID.x].words[3] = 0x7f7fffeeu;

    float3 partModelInv = g_partModelInv[dispatchThreadID.x][1].xyz;
    float3 partModelInv1 = g_partModelInv[dispatchThreadID.x][0].xyz;
    float3 partModelInv2 = g_partModelInv[dispatchThreadID.x][2].xyz;
    float3 sum = g_shotOrigin.w * g_partModelInv[dispatchThreadID.x][3].xyz
        + (g_shotOrigin.z * partModelInv2 + (g_shotOrigin.x * partModelInv1 + g_shotOrigin.y * partModelInv));
    float3 direction = normalize(g_shotDirection.z * partModelInv2
        + (g_shotDirection.x * partModelInv1 + g_shotDirection.y * partModelInv));

    g_localizedShotPosUAV[dispatchThreadID.x].words[0] = asuint(sum.x);
    g_localizedShotPosUAV[dispatchThreadID.x].words[1] = asuint(sum.y);
    g_localizedShotPosUAV[dispatchThreadID.x].words[2] = asuint(sum.z);
    g_localizedShotPosUAV[dispatchThreadID.x].words[3] = 0x3f800000u;

    uint triangleOffsets = g_triangleOffsets[dispatchThreadID.x];
    int value = int(g_triangleOffsets[dispatchThreadID.x + 1u]) - int(triangleOffsets);
    float value6, value7, value8, value9, value10, value11, value12, value13, value14, value15;
    int index;

    if (value != 0)
    {
        float3 direction1 = normalize(rcp(direction));
        uint value1 = triangleOffsets << 1u;
        int value2 = value + int(value1) - 1;
        uint words = g_allBvhs[value1].words[3];
        uint words1 = g_allBvhs[value1].words[7];
        float product = direction1.x * (asfloat(g_allBvhs[value1].words[0]) - sum.x);
        float product1 = direction1.y * (asfloat(g_allBvhs[value1].words[1]) - sum.y);
        float product2 = direction1.z * (asfloat(g_allBvhs[value1].words[2]) - sum.z);
        float product3 = direction1.x * (asfloat(g_allBvhs[value1].words[4]) - sum.x);
        float product4 = direction1.y * (asfloat(g_allBvhs[value1].words[5]) - sum.y);
        float product5 = direction1.z * (asfloat(g_allBvhs[value1].words[6]) - sum.z);
        float value3 = min(product, product3);
        float value4 = min(max(product2, product5), min(max(product1, product4), max(product, product3)));
        uint index1, index2, index3;

        if (value4 >= max(min(product2, product5), max(min(product1, product4), value3)) && 0.0 < value4)
        {
            if (value1 >= uint(value2))
            {
                uint value5 = words + triangleOffsets;
                uint words2 = g_allTriangles[value5].words[0];
                uint words3 = g_allTriangles[value5].words[1];
                uint words4 = g_allTriangles[value5].words[2];
                float sum1 = asfloat(g_allTriangles[value5].words[4]) - asfloat(words3);
                float sum2 = asfloat(g_allTriangles[value5].words[5]) - asfloat(words4);
                float sum3 = asfloat(g_allTriangles[value5].words[3]) - asfloat(words2);
                float sum4 = asfloat(g_allTriangles[value5].words[6]) - asfloat(words2);
                float sum5 = asfloat(g_allTriangles[value5].words[7]) - asfloat(words3);
                float sum6 = asfloat(g_allTriangles[value5].words[8]) - asfloat(words4);
                float sum7 = direction.y * sum6 - direction.z * sum5;
                float sum8 = direction.z * sum4 - direction.x * sum6;
                float sum9 = direction.x * sum5 - direction.y * sum4;
                float dotProduct = dot(float3(sum3, sum1, sum2), float3(sum7, sum8, sum9));
                bool condition = abs(dotProduct) >= 0.00001;
                float ratio = rcp(dotProduct);
                float sum10 = sum.z - asfloat(words4);
                float sum11 = sum.x - asfloat(words2);
                float sum12 = sum.y - asfloat(words3);
                float dotProduct1 = dot(float3(sum11, sum12, sum10), float3(sum7, sum8, sum9));
                float product6 = ratio * dotProduct1;
                bool condition1 = product6 < 0.00001;
                float sum13 = sum12 * sum2 - sum1 * sum10;
                float sum14 = sum10 * sum3 - sum2 * sum11;
                float sum15 = sum11 * sum1 - sum3 * sum12;
                float product7 = ratio * dot(direction, float3(sum13, sum14, sum15));
                float product8 = ratio * dot(float3(sum4, sum5, sum6), float3(sum13, sum14, sum15));
                bool condition2 = 1.0 < product6 || condition1 || 1.0 < dotProduct1 * ratio + product7
                    || product7 < 0.00001;
                bool condition3 = condition ? (condition2 ? false : 0.00001 < product8) : false;

                index = condition3 ? 1 : 0;
                index1 = 0u;
                value6 = condition3 ? (condition ? (condition2 ? 3.40282e+38 : product8) : 3.40282e+38) : 3.40282e+38;
                index2 = value1;
                index3 = 0u;
            }
            else
            {
                index = 0;
                index1 = 2u;
                value6 = 3.40282e+38;
                index2 = value1 + words;
                index3 = value1 + words1;
            }
        }
        else
        {
            index = 0;
            index1 = 0u;
            value6 = 3.40282e+38;
            index2 = value1;
            index3 = 0u;
        }

        value7 = 3.40282e+38;
        value8 = 3.40282e+38;
        value9 = 3.40282e+38;
        value10 = 3.40282e+38;
        value11 = 3.40282e+38;
        value12 = 3.40282e+38;
        value13 = 3.40282e+38;
        value14 = 3.40282e+38;
        value15 = 3.40282e+38;

        uint index4 = 0u;
        uint index5 = 0u;
        uint index6 = 0u;
        uint index7 = 0u;
        uint index8 = 0u;
        uint index9 = 0u;
        uint index10 = 0u;
        uint index11 = 0u;
        uint index12 = 0u;
        uint index13 = 0u;
        uint index14 = 0u;
        uint index15 = 0u;
        uint index16 = 0u;
        uint index17 = 0u;
        uint index18 = 0u;
        uint index19 = 0u;
        uint index20 = 0u;
        uint index21 = 0u;
        uint index22 = 0u;
        uint index23 = 0u;
        uint index24 = 0u;
        uint index25 = 0u;
        uint index26 = 0u;
        uint index27 = 0u;
        uint index28 = 0u;
        uint index29 = 0u;
        uint index30 = 0u;
        uint index31 = 0u;
        uint index32 = 0u;
        uint index33 = 0u;

        [loop]
        while (0u < index1)
        {
            uint value16 = index1 + 0xffffffffu;
            bool condition4 = value16 == 30u;
            bool condition5 = value16 == 29u;
            bool condition6 = value16 == 28u;
            uint value17 = condition6 ? index30 : condition5 ? index31 : condition4 ? index32 : index33;
            bool condition7 = value16 == 27u;
            bool condition8 = value16 == 26u;
            bool condition9 = value16 == 25u;
            bool condition10 = value16 == 24u;
            bool condition11 = value16 == 23u;
            bool condition12 = value16 == 22u;
            bool condition13 = value16 == 21u;
            uint value18 = condition13 ? index23 : condition12 ? index24 : condition11 ? index25 : condition10
                ? index26 : condition9 ? index27 : condition8 ? index28 : condition7 ? index29 : value17;
            bool condition14 = value16 == 20u;
            bool condition15 = value16 == 19u;
            bool condition16 = value16 == 18u;
            bool condition17 = value16 == 17u;
            bool condition18 = value16 == 16u;
            bool condition19 = value16 == 15u;
            bool condition20 = value16 == 14u;
            uint value19 = condition20 ? index16 : condition19 ? index17 : condition18 ? index18 : condition17
                ? index19 : condition16 ? index20 : condition15 ? index21 : condition14 ? index22 : value18;
            bool condition21 = value16 == 13u;
            bool condition22 = value16 == 12u;
            bool condition23 = value16 == 11u;
            bool condition24 = value16 == 10u;
            bool condition25 = value16 == 9u;
            bool condition26 = value16 == 8u;
            bool condition27 = value16 == 7u;
            uint value20 = condition27 ? index9 : condition26 ? index10 : condition25 ? index11 : condition24 ? index12
                : condition23 ? index13 : condition22 ? index14 : condition21 ? index15 : value19;
            bool condition28 = value16 == 6u;
            bool condition29 = value16 == 5u;
            bool condition30 = value16 == 4u;
            bool condition31 = value16 == 3u;
            bool condition32 = value16 == 2u;
            bool condition33 = value16 == 1u;
            bool condition34 = value16 == 0u;
            uint value21 = condition34 ? index2 : condition33 ? index3 : condition32 ? index4 : condition31 ? index5
                : condition30 ? index6 : condition29 ? index7 : condition28 ? index8 : value20;
            uint words5 = g_allBvhs[value21].words[3];
            uint words6 = g_allBvhs[value21].words[7];
            float product9 = direction1.x * (asfloat(g_allBvhs[value21].words[0]) - sum.x);
            float product10 = direction1.y * (asfloat(g_allBvhs[value21].words[1]) - sum.y);
            float product11 = direction1.z * (asfloat(g_allBvhs[value21].words[2]) - sum.z);
            float product12 = direction1.x * (asfloat(g_allBvhs[value21].words[4]) - sum.x);
            float product13 = direction1.y * (asfloat(g_allBvhs[value21].words[5]) - sum.y);
            float product14 = direction1.z * (asfloat(g_allBvhs[value21].words[6]) - sum.z);
            float value22 = min(product9, product12);
            float value23 = min(max(product11, product14), min(max(product10, product13), max(product9, product12)));

            if (value23 >= max(min(product11, product14), max(min(product10, product13), value22)) && 0.0 < value23)
            {
                if (value21 >= uint(value2))
                {
                    uint value24 = words5 + triangleOffsets;
                    uint words7 = g_allTriangles[value24].words[0];
                    uint words8 = g_allTriangles[value24].words[1];
                    uint words9 = g_allTriangles[value24].words[2];
                    float sum16 = asfloat(g_allTriangles[value24].words[4]) - asfloat(words8);
                    float sum17 = asfloat(g_allTriangles[value24].words[5]) - asfloat(words9);
                    float sum18 = asfloat(g_allTriangles[value24].words[3]) - asfloat(words7);
                    float sum19 = asfloat(g_allTriangles[value24].words[6]) - asfloat(words7);
                    float sum20 = asfloat(g_allTriangles[value24].words[7]) - asfloat(words8);
                    float sum21 = asfloat(g_allTriangles[value24].words[8]) - asfloat(words9);
                    float sum22 = direction.y * sum21 - direction.z * sum20;
                    float sum23 = direction.z * sum19 - direction.x * sum21;
                    float sum24 = direction.x * sum20 - direction.y * sum19;
                    float dotProduct2 = dot(float3(sum18, sum16, sum17), float3(sum22, sum23, sum24));
                    bool condition35 = abs(dotProduct2) >= 0.00001;
                    float ratio1 = rcp(dotProduct2);
                    float sum25 = sum.z - asfloat(words9);
                    float sum26 = sum.x - asfloat(words7);
                    float sum27 = sum.y - asfloat(words8);
                    float dotProduct3 = dot(float3(sum26, sum27, sum25), float3(sum22, sum23, sum24));
                    float product15 = ratio1 * dotProduct3;
                    bool condition36 = product15 < 0.00001;
                    float sum28 = sum27 * sum17 - sum16 * sum25;
                    float sum29 = sum25 * sum18 - sum17 * sum26;
                    float sum30 = sum26 * sum16 - sum18 * sum27;
                    float product16 = ratio1 * dot(direction, float3(sum28, sum29, sum30));
                    float product17 = ratio1 * dot(float3(sum19, sum20, sum21), float3(sum28, sum29, sum30));
                    bool condition37 = 1.0 < product15 || condition36 || 1.0 < dotProduct3 * ratio1 + product16
                        || product16 < 0.00001;
                    float value25 = condition35 ? (condition37 ? 3.40282e+38 : product17) : 3.40282e+38;

                    if (condition35 ? (condition37 ? false : 0.00001 < product17) : false)
                    {
                        int value26 = index + 1;

                        value6 = index == 0 ? value25 : value6;
                        value7 = index == 1 ? value25 : value7;
                        value8 = index == 2 ? value25 : value8;
                        value9 = index == 3 ? value25 : value9;
                        value10 = index == 4 ? value25 : value10;
                        value11 = index == 5 ? value25 : value11;
                        value12 = index == 6 ? value25 : value12;
                        value13 = index == 7 ? value25 : value13;
                        value14 = index == 8 ? value25 : value14;
                        value15 = index == 9 ? value25 : value15;

                        if (value26 == 10)
                        {
                            index = 10;
                            break;
                        }

                        index = value26;
                    }

                    index1 = value16;
                }
                else if (value16 < 31u)
                {
                    uint value27 = value1 + words5;
                    uint value28 = value1 + words6;

                    index2 = index1 == 0u ? value28 : condition34 ? value27 : index2;
                    index3 = index1 == 1u ? value28 : condition33 ? value27 : index3;
                    index4 = index1 == 2u ? value28 : condition32 ? value27 : index4;
                    index5 = index1 == 3u ? value28 : condition31 ? value27 : index5;
                    index6 = index1 == 4u ? value28 : condition30 ? value27 : index6;
                    index7 = index1 == 5u ? value28 : condition29 ? value27 : index7;
                    index8 = index1 == 6u ? value28 : condition28 ? value27 : index8;
                    index9 = index1 == 7u ? value28 : condition27 ? value27 : index9;
                    index10 = index1 == 8u ? value28 : condition26 ? value27 : index10;
                    index11 = index1 == 9u ? value28 : condition25 ? value27 : index11;
                    index12 = index1 == 10u ? value28 : condition24 ? value27 : index12;
                    index13 = index1 == 11u ? value28 : condition23 ? value27 : index13;
                    index14 = index1 == 12u ? value28 : condition22 ? value27 : index14;
                    index15 = index1 == 13u ? value28 : condition21 ? value27 : index15;
                    index16 = index1 == 14u ? value28 : condition20 ? value27 : index16;
                    index17 = index1 == 15u ? value28 : condition19 ? value27 : index17;
                    index18 = index1 == 16u ? value28 : condition18 ? value27 : index18;
                    index19 = index1 == 17u ? value28 : condition17 ? value27 : index19;
                    index20 = index1 == 18u ? value28 : condition16 ? value27 : index20;
                    index21 = index1 == 19u ? value28 : condition15 ? value27 : index21;
                    index22 = index1 == 20u ? value28 : condition14 ? value27 : index22;
                    index23 = index1 == 21u ? value28 : condition13 ? value27 : index23;
                    index24 = index1 == 22u ? value28 : condition12 ? value27 : index24;
                    index25 = index1 == 23u ? value28 : condition11 ? value27 : index25;
                    index26 = index1 == 24u ? value28 : condition10 ? value27 : index26;
                    index27 = index1 == 25u ? value28 : condition9 ? value27 : index27;
                    index28 = index1 == 26u ? value28 : condition8 ? value27 : index28;
                    index29 = index1 == 27u ? value28 : condition7 ? value27 : index29;
                    index30 = index1 == 28u ? value28 : condition6 ? value27 : index30;
                    index31 = index1 == 29u ? value28 : condition5 ? value27 : index31;
                    index32 = index1 == 30u ? value28 : condition4 ? value27 : index32;
                    index33 = index1 == 31u ? value28 : value16 == 31u ? value27 : index33;
                    index1 += 1u;
                }
                else
                {
                    break;
                    index1 = 0u;
                    index2 = 0u;
                    index3 = 0u;
                    index4 = 0u;
                    index5 = 0u;
                    index6 = 0u;
                    index7 = 0u;
                    index8 = 0u;
                    index9 = 0u;
                    index10 = 0u;
                    index11 = 0u;
                    index12 = 0u;
                    index13 = 0u;
                    index14 = 0u;
                    index15 = 0u;
                    index16 = 0u;
                    index17 = 0u;
                    index18 = 0u;
                    index19 = 0u;
                    index20 = 0u;
                    index21 = 0u;
                    index22 = 0u;
                    index23 = 0u;
                    index24 = 0u;
                    index25 = 0u;
                    index26 = 0u;
                    index27 = 0u;
                    index28 = 0u;
                    index29 = 0u;
                    index30 = 0u;
                    index31 = 0u;
                    index32 = 0u;
                    index33 = 0u;
                }
            }
            else
            {
                index1 = value16;
            }
        }
    }
    else
    {
        index = 0;
        value6 = 3.40282e+38;
        value7 = 3.40282e+38;
        value8 = 3.40282e+38;
        value9 = 3.40282e+38;
        value10 = 3.40282e+38;
        value11 = 3.40282e+38;
        value12 = 3.40282e+38;
        value13 = 3.40282e+38;
        value14 = 3.40282e+38;
        value15 = 3.40282e+38;
    }

    if (index != 0)
    {
        float value29 = value14 < value6 ? value14 : value6;
        float value30 = value15 < value7 ? value15 : value7;
        float value31 = value13 < value8 ? value13 : value8;
        float value32 = value11 < value9 ? value11 : value9;
        float value33 = value12 < value10 ? value12 : value10;
        float value34 = value31 < value29 ? value31 : value29;
        float value35 = value33 < value30 ? value33 : value30;
        float value36 = value32 < value34 ? value32 : value34;
        float value37 = value35 < value36 ? value35 : value36;
        float3 sum31 = direction * value37 + sum;
        float3 sum32 = sum31.z * g_partModel[dispatchThreadID.x][2].xyz
            + (sum31.x * g_partModel[dispatchThreadID.x][0].xyz + sum31.y * g_partModel[dispatchThreadID.x][1].xyz)
            + g_partModel[dispatchThreadID.x][3].xyz;

        g_hitPointUAV[dispatchThreadID.x].words[0] = asuint(sum32.x);
        g_hitPointUAV[dispatchThreadID.x].words[1] = asuint(sum32.y);
        g_hitPointUAV[dispatchThreadID.x].words[2] = asuint(sum32.z);
        g_hitPointUAV[dispatchThreadID.x].words[3] = asuint(value37);
    }

    if (dispatchThreadID.x == 0u)
    {
        uint hitPointUAVValue = g_hitPointUAV[0u].words[0];
        uint hitPointUAVValue1 = g_hitPointUAV[0u].words[1];
        uint hitPointUAVValue2 = g_hitPointUAV[0u].words[2];
        uint hitPointUAVValue3 = g_hitPointUAV[0u].words[3];
        uint hitPointUAVValue4 = g_hitPointUAV[1u].words[0];
        uint hitPointUAVValue5 = g_hitPointUAV[1u].words[1];
        uint hitPointUAVValue6 = g_hitPointUAV[1u].words[2];
        uint hitPointUAVValue7 = g_hitPointUAV[1u].words[3];
        bool condition38 = asfloat(hitPointUAVValue7) < asfloat(hitPointUAVValue3);
        uint hitPointUAVValue8 = g_hitPointUAV[1u].words[3];
        uint value38 = condition38 ? hitPointUAVValue8 : hitPointUAVValue3;
        uint hitPointUAVValue9 = g_hitPointUAV[2u].words[0];
        uint hitPointUAVValue10 = g_hitPointUAV[2u].words[1];
        uint hitPointUAVValue11 = g_hitPointUAV[2u].words[2];
        uint hitPointUAVValue12 = g_hitPointUAV[2u].words[3];
        bool condition39 = asfloat(hitPointUAVValue12) < asfloat(value38);
        uint hitPointUAVValue13 = g_hitPointUAV[2u].words[3];
        uint value39 = condition39 ? hitPointUAVValue13 : value38;
        uint hitPointUAVValue14 = g_hitPointUAV[3u].words[0];
        uint hitPointUAVValue15 = g_hitPointUAV[3u].words[1];
        uint hitPointUAVValue16 = g_hitPointUAV[3u].words[2];
        uint hitPointUAVValue17 = g_hitPointUAV[3u].words[3];
        bool condition40 = asfloat(hitPointUAVValue17) < asfloat(value39);
        uint hitPointUAVValue18 = g_hitPointUAV[3u].words[3];
        uint value40 = condition40 ? hitPointUAVValue14 : condition39 ? hitPointUAVValue9 : condition38
            ? hitPointUAVValue4 : hitPointUAVValue;
        uint value41 = condition40 ? hitPointUAVValue15 : condition39 ? hitPointUAVValue10 : condition38
            ? hitPointUAVValue5 : hitPointUAVValue1;
        uint value42 = condition40 ? hitPointUAVValue16 : condition39 ? hitPointUAVValue11 : condition38
            ? hitPointUAVValue6 : hitPointUAVValue2;

        g_hitPointUAV[0u].words[0] = value40;
        g_hitPointUAV[0u].words[1] = value41;
        g_hitPointUAV[0u].words[2] = value42;
        g_hitPointUAV[0u].words[3] = condition40 ? hitPointUAVValue18 : value39;
        g_hitPointUAV[1u].words[0] = asuint(asfloat(value40) - g_shotOrigin.x);
        g_hitPointUAV[1u].words[1] = asuint(asfloat(value41) - g_shotOrigin.y);
        g_hitPointUAV[1u].words[2] = asuint(asfloat(value42) - g_shotOrigin.z);
        g_hitPointUAV[1u].words[3] = 0u;
    }
}

[numthreads(8, 8, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool UseModernHE)
{
    uint value = (dispatchThreadID.x << 1) | (dispatchThreadID.y & 1u);
    float value1 = float(value);
    float value2 = float(dispatchThreadID.y);

    if (!(value2 >= g_maskDimensions.y || value1 >= g_maskDimensions.x))
    {
        uint armorMaskUAVValue = g_armorMaskUAV[uint2(value, dispatchThreadID.y)].x;
        uint value3 = armorMaskUAVValue & 255u;
        float value4 = float(armorMaskUAVValue >> 24u);
        bool2 condition = 0.0001 < float2(armorMaskUAVValue >> uint2(8u, 16u) & 255u) * 0.003921569;

        if (!(value4 < 0.0025499999 || condition.y || condition.x || 0.0001 < float(value3) * 0.003921569))
        {
            float4 armorDepthSRVSample = g_armorDepthSRV.Load(int3(int(value), int(dispatchThreadID.y), 0));
            float4 transformed = mul(float4(float3(value1 * g_maskDimensions.z - g_TAAParams.x, value2
                * g_maskDimensions.w - g_TAAParams.y, 1.0
                / (g_farNearPlane.z / lerp(g_farNearPlane.x, g_farNearPlane.z, armorDepthSRVSample.x))), 1.0),
                g_worldReconstructionMat);
            float3 direction = normalize(transformed.xyz / transformed.w - g_shotOrigin.xyz);
            int value5 = int(g_triangleOffsets[1]) - int(g_triangleOffsets[0]);
            float value11, value14, value17, value20, value23, value26, value29, value32, value35, value38, value13,
                value12, value16, value15, value19, value18, value22, value21, value25, value24, value28, value27,
                value31, value30, value34, value33, value37, value36, value40, value39;
            int index;

            if (value5 != 0)
            {
                uint words = g_localizedShotPosSRV[0].words[0];
                uint words1 = g_localizedShotPosSRV[0].words[1];
                uint words2 = g_localizedShotPosSRV[0].words[2];
                float3 direction1 = normalize(mul(direction, (float3x3)g_partModelInv[0]));
                float3 direction2 = normalize(rcp(direction1));
                uint value6 = g_triangleOffsets[0] << 1u;
                int value7 = value5 + int(value6) - 1;
                uint words3 = g_allBvhs[value6].words[3];
                uint words4 = g_allBvhs[value6].words[7];
                float product = direction2.x * (asfloat(g_allBvhs[value6].words[0]) - asfloat(words));
                float product1 = direction2.y * (asfloat(g_allBvhs[value6].words[1]) - asfloat(words1));
                float product2 = direction2.z * (asfloat(g_allBvhs[value6].words[2]) - asfloat(words2));
                float product3 = direction2.x * (asfloat(g_allBvhs[value6].words[4]) - asfloat(words));
                float product4 = direction2.y * (asfloat(g_allBvhs[value6].words[5]) - asfloat(words1));
                float product5 = direction2.z * (asfloat(g_allBvhs[value6].words[6]) - asfloat(words2));
                float value8 = min(product, product3);
                float value9 = min(max(product2, product5), min(max(product1, product4), max(product, product3)));
                uint index1, index2, index3;

                if (value9 >= max(min(product2, product5), max(min(product1, product4), value8)) && 0.0 < value9)
                {
                    if (value6 >= uint(value7))
                    {
                        uint value10 = words3 + g_triangleOffsets[0];
                        uint words5 = g_allTriangles[value10].words[0];
                        uint words6 = g_allTriangles[value10].words[1];
                        uint words7 = g_allTriangles[value10].words[2];
                        float sum = asfloat(g_allTriangles[value10].words[4]) - asfloat(words6);
                        float sum1 = asfloat(g_allTriangles[value10].words[5]) - asfloat(words7);
                        float sum2 = asfloat(g_allTriangles[value10].words[3]) - asfloat(words5);
                        float sum3 = asfloat(g_allTriangles[value10].words[6]) - asfloat(words5);
                        float sum4 = asfloat(g_allTriangles[value10].words[7]) - asfloat(words6);
                        float sum5 = asfloat(g_allTriangles[value10].words[8]) - asfloat(words7);
                        float sum6 = direction1.y * sum5 - direction1.z * sum4;
                        float sum7 = direction1.z * sum3 - direction1.x * sum5;
                        float sum8 = direction1.x * sum4 - direction1.y * sum3;
                        float dotProduct = dot(float3(sum2, sum, sum1), float3(sum6, sum7, sum8));
                        bool condition1 = abs(dotProduct) >= 0.00001;
                        float ratio = rcp(dotProduct);
                        float sum9 = asfloat(words2) - asfloat(words7);
                        float sum10 = asfloat(words) - asfloat(words5);
                        float sum11 = asfloat(words1) - asfloat(words6);
                        float dotProduct1 = dot(float3(sum10, sum11, sum9), float3(sum6, sum7, sum8));
                        float product6 = ratio * dotProduct1;
                        bool condition2 = product6 < 0.00001;
                        float sum12 = sum11 * sum1 - sum * sum9;
                        float sum13 = sum9 * sum2 - sum1 * sum10;
                        float sum14 = sum10 * sum - sum2 * sum11;
                        float product7 = ratio * dot(direction1, float3(sum12, sum13, sum14));
                        float product8 = ratio * dot(float3(sum3, sum4, sum5), float3(sum12, sum13, sum14));
                        bool condition3 = 1.0 < product6 || condition2 || 1.0 < dotProduct1 * ratio + product7
                            || product7 < 0.00001;
                        bool condition4 = condition1 ? (condition3 ? false : 0.00001 < product8) : false;

                        index = condition4 ? 1 : 0;
                        index1 = 0u;
                        value12 = condition4 ? (condition1 ? (condition3 ? 3.40282e+38 : product8) : 3.40282e+38)
                            : 3.40282e+38;
                        index2 = value6;
                        index3 = 0u;
                        value11 = condition4 ? float(int(g_allTriangles[value10].words[12])) + 0.5 : 3.40282e+38;
                        value13 = condition4 ? abs(dot(float3(asfloat(g_allTriangles[value10].words[9]),
                            asfloat(g_allTriangles[value10].words[10]), asfloat(g_allTriangles[value10].words[11])),
                            -direction1)) : 3.40282e+38;
                    }
                    else
                    {
                        index = 0;
                        index1 = 2u;
                        value12 = 3.40282e+38;
                        index2 = value6 + words3;
                        index3 = value6 + words4;
                        value11 = 3.40282e+38;
                        value13 = 3.40282e+38;
                    }
                }
                else
                {
                    index = 0;
                    index1 = 0u;
                    value12 = 3.40282e+38;
                    index2 = value6;
                    index3 = 0u;
                    value11 = 3.40282e+38;
                    value13 = 3.40282e+38;
                }

                value16 = 3.40282e+38;
                value19 = 3.40282e+38;
                value22 = 3.40282e+38;
                value25 = 3.40282e+38;
                value28 = 3.40282e+38;
                value31 = 3.40282e+38;
                value34 = 3.40282e+38;
                value37 = 3.40282e+38;
                value40 = 3.40282e+38;

                uint index4 = 0u;
                uint index5 = 0u;
                uint index6 = 0u;
                uint index7 = 0u;
                uint index8 = 0u;
                uint index9 = 0u;
                uint index10 = 0u;
                uint index11 = 0u;
                uint index12 = 0u;
                uint index13 = 0u;
                uint index14 = 0u;
                uint index15 = 0u;
                uint index16 = 0u;
                uint index17 = 0u;
                uint index18 = 0u;
                uint index19 = 0u;
                uint index20 = 0u;
                uint index21 = 0u;
                uint index22 = 0u;
                uint index23 = 0u;
                uint index24 = 0u;
                uint index25 = 0u;
                uint index26 = 0u;
                uint index27 = 0u;
                uint index28 = 0u;
                uint index29 = 0u;
                uint index30 = 0u;
                uint index31 = 0u;
                uint index32 = 0u;
                uint index33 = 0u;

                value15 = 3.40282e+38;
                value14 = 3.40282e+38;
                value18 = 3.40282e+38;
                value17 = 3.40282e+38;
                value21 = 3.40282e+38;
                value20 = 3.40282e+38;
                value24 = 3.40282e+38;
                value23 = 3.40282e+38;
                value27 = 3.40282e+38;
                value26 = 3.40282e+38;
                value30 = 3.40282e+38;
                value29 = 3.40282e+38;
                value33 = 3.40282e+38;
                value32 = 3.40282e+38;
                value36 = 3.40282e+38;
                value35 = 3.40282e+38;
                value39 = 3.40282e+38;
                value38 = 3.40282e+38;

                [loop]
                while (0u < index1)
                {
                    uint value41 = index1 + 0xffffffffu;
                    bool condition5 = value41 == 30u;
                    bool condition6 = value41 == 29u;
                    bool condition7 = value41 == 28u;
                    uint value42 = condition7 ? index30 : condition6 ? index31 : condition5 ? index32 : index33;
                    bool condition8 = value41 == 27u;
                    bool condition9 = value41 == 26u;
                    bool condition10 = value41 == 25u;
                    bool condition11 = value41 == 24u;
                    bool condition12 = value41 == 23u;
                    bool condition13 = value41 == 22u;
                    bool condition14 = value41 == 21u;
                    uint value43 = condition14 ? index23 : condition13 ? index24 : condition12 ? index25 : condition11
                        ? index26 : condition10 ? index27 : condition9 ? index28 : condition8 ? index29 : value42;
                    bool condition15 = value41 == 20u;
                    bool condition16 = value41 == 19u;
                    bool condition17 = value41 == 18u;
                    bool condition18 = value41 == 17u;
                    bool condition19 = value41 == 16u;
                    bool condition20 = value41 == 15u;
                    bool condition21 = value41 == 14u;
                    uint value44 = condition21 ? index16 : condition20 ? index17 : condition19 ? index18 : condition18
                        ? index19 : condition17 ? index20 : condition16 ? index21 : condition15 ? index22 : value43;
                    bool condition22 = value41 == 13u;
                    bool condition23 = value41 == 12u;
                    bool condition24 = value41 == 11u;
                    bool condition25 = value41 == 10u;
                    bool condition26 = value41 == 9u;
                    bool condition27 = value41 == 8u;
                    bool condition28 = value41 == 7u;
                    uint value45 = condition28 ? index9 : condition27 ? index10 : condition26 ? index11 : condition25
                        ? index12 : condition24 ? index13 : condition23 ? index14 : condition22 ? index15 : value44;
                    bool condition29 = value41 == 6u;
                    bool condition30 = value41 == 5u;
                    bool condition31 = value41 == 4u;
                    bool condition32 = value41 == 3u;
                    bool condition33 = value41 == 2u;
                    bool condition34 = value41 == 1u;
                    bool condition35 = value41 == 0u;
                    uint value46 = condition35 ? index2 : condition34 ? index3 : condition33 ? index4 : condition32
                        ? index5 : condition31 ? index6 : condition30 ? index7 : condition29 ? index8 : value45;
                    uint words8 = g_allBvhs[value46].words[3];
                    uint words9 = g_allBvhs[value46].words[7];
                    float product9 = direction2.x * (asfloat(g_allBvhs[value46].words[0]) - asfloat(words));
                    float product10 = direction2.y * (asfloat(g_allBvhs[value46].words[1]) - asfloat(words1));
                    float product11 = direction2.z * (asfloat(g_allBvhs[value46].words[2]) - asfloat(words2));
                    float product12 = direction2.x * (asfloat(g_allBvhs[value46].words[4]) - asfloat(words));
                    float product13 = direction2.y * (asfloat(g_allBvhs[value46].words[5]) - asfloat(words1));
                    float product14 = direction2.z * (asfloat(g_allBvhs[value46].words[6]) - asfloat(words2));
                    float value47 = min(product9, product12);
                    float value48 = min(max(product11, product14),
                        min(max(product10, product13), max(product9, product12)));

                    if (value48 >= max(min(product11, product14), max(min(product10, product13), value47))
                        && 0.0 < value48)
                    {
                        if (value46 >= uint(value7))
                        {
                            uint value49 = words8 + g_triangleOffsets[0];
                            uint words10 = g_allTriangles[value49].words[0];
                            uint words11 = g_allTriangles[value49].words[1];
                            uint words12 = g_allTriangles[value49].words[2];
                            uint words13 = g_allTriangles[value49].words[9];
                            uint words14 = g_allTriangles[value49].words[10];
                            uint words15 = g_allTriangles[value49].words[11];
                            float sum15 = asfloat(g_allTriangles[value49].words[4]) - asfloat(words11);
                            float sum16 = asfloat(g_allTriangles[value49].words[5]) - asfloat(words12);
                            float sum17 = asfloat(g_allTriangles[value49].words[3]) - asfloat(words10);
                            float sum18 = asfloat(g_allTriangles[value49].words[6]) - asfloat(words10);
                            float sum19 = asfloat(g_allTriangles[value49].words[7]) - asfloat(words11);
                            float sum20 = asfloat(g_allTriangles[value49].words[8]) - asfloat(words12);
                            float sum21 = direction1.y * sum20 - direction1.z * sum19;
                            float sum22 = direction1.z * sum18 - direction1.x * sum20;
                            float sum23 = direction1.x * sum19 - direction1.y * sum18;
                            float dotProduct2 = dot(float3(sum17, sum15, sum16), float3(sum21, sum22, sum23));
                            bool condition36 = abs(dotProduct2) >= 0.00001;
                            float ratio1 = rcp(dotProduct2);
                            float sum24 = asfloat(words2) - asfloat(words12);
                            float sum25 = asfloat(words) - asfloat(words10);
                            float sum26 = asfloat(words1) - asfloat(words11);
                            float dotProduct3 = dot(float3(sum25, sum26, sum24), float3(sum21, sum22, sum23));
                            float product15 = ratio1 * dotProduct3;
                            bool condition37 = product15 < 0.00001;
                            float sum27 = sum26 * sum16 - sum15 * sum24;
                            float sum28 = sum24 * sum17 - sum16 * sum25;
                            float sum29 = sum25 * sum15 - sum17 * sum26;
                            float product16 = ratio1 * dot(direction1, float3(sum27, sum28, sum29));
                            float product17 = ratio1 * dot(float3(sum18, sum19, sum20), float3(sum27, sum28, sum29));
                            bool condition38 = 1.0 < product15 || condition37 || 1.0 < dotProduct3 * ratio1 + product16
                                || product16 < 0.00001;
                            float value50 = condition36 ? (condition38 ? 3.40282e+38 : product17) : 3.40282e+38;

                            if (condition36 ? (condition38 ? false : 0.00001 < product17) : false)
                            {
                                float dotProduct4 = dot(float3(asfloat(words13), asfloat(words14), asfloat(words15)),
                                    -direction1);
                                int value51 = index + 1;
                                float sum30 = float(int(g_allTriangles[value49].words[12])) + 0.5;
                                bool condition39 = index == 0;

                                value11 = condition39 ? sum30 : value11;

                                bool condition40 = index == 1;

                                value14 = condition40 ? sum30 : value14;

                                bool condition41 = index == 2;

                                value17 = condition41 ? sum30 : value17;

                                bool condition42 = index == 3;

                                value20 = condition42 ? sum30 : value20;

                                bool condition43 = index == 4;

                                value23 = condition43 ? sum30 : value23;

                                bool condition44 = index == 5;

                                value26 = condition44 ? sum30 : value26;

                                bool condition45 = index == 6;

                                value29 = condition45 ? sum30 : value29;

                                bool condition46 = index == 7;

                                value32 = condition46 ? sum30 : value32;

                                bool condition47 = index == 8;

                                value35 = condition47 ? sum30 : value35;

                                bool condition48 = index == 9;

                                value38 = condition48 ? sum30 : value38;
                                value12 = condition39 ? value50 : value12;
                                value15 = condition40 ? value50 : value15;
                                value18 = condition41 ? value50 : value18;
                                value21 = condition42 ? value50 : value21;
                                value24 = condition43 ? value50 : value24;
                                value27 = condition44 ? value50 : value27;
                                value30 = condition45 ? value50 : value30;
                                value33 = condition46 ? value50 : value33;
                                value36 = condition47 ? value50 : value36;
                                value39 = condition48 ? value50 : value39;
                                value13 = condition39 ? abs(dotProduct4) : value13;
                                value16 = condition40 ? abs(dotProduct4) : value16;
                                value19 = condition41 ? abs(dotProduct4) : value19;
                                value22 = condition42 ? abs(dotProduct4) : value22;
                                value25 = condition43 ? abs(dotProduct4) : value25;
                                value28 = condition44 ? abs(dotProduct4) : value28;
                                value31 = condition45 ? abs(dotProduct4) : value31;
                                value34 = condition46 ? abs(dotProduct4) : value34;
                                value37 = condition47 ? abs(dotProduct4) : value37;
                                value40 = condition48 ? abs(dotProduct4) : value40;

                                if (value51 == 10)
                                {
                                    index = 10;
                                    break;
                                }

                                index = value51;
                            }

                            index1 = value41;
                        }
                        else if (value41 < 31u)
                        {
                            uint value52 = value6 + words8;
                            uint value53 = value6 + words9;

                            index2 = index1 == 0u ? value53 : condition35 ? value52 : index2;
                            index3 = index1 == 1u ? value53 : condition34 ? value52 : index3;
                            index4 = index1 == 2u ? value53 : condition33 ? value52 : index4;
                            index5 = index1 == 3u ? value53 : condition32 ? value52 : index5;
                            index6 = index1 == 4u ? value53 : condition31 ? value52 : index6;
                            index7 = index1 == 5u ? value53 : condition30 ? value52 : index7;
                            index8 = index1 == 6u ? value53 : condition29 ? value52 : index8;
                            index9 = index1 == 7u ? value53 : condition28 ? value52 : index9;
                            index10 = index1 == 8u ? value53 : condition27 ? value52 : index10;
                            index11 = index1 == 9u ? value53 : condition26 ? value52 : index11;
                            index12 = index1 == 10u ? value53 : condition25 ? value52 : index12;
                            index13 = index1 == 11u ? value53 : condition24 ? value52 : index13;
                            index14 = index1 == 12u ? value53 : condition23 ? value52 : index14;
                            index15 = index1 == 13u ? value53 : condition22 ? value52 : index15;
                            index16 = index1 == 14u ? value53 : condition21 ? value52 : index16;
                            index17 = index1 == 15u ? value53 : condition20 ? value52 : index17;
                            index18 = index1 == 16u ? value53 : condition19 ? value52 : index18;
                            index19 = index1 == 17u ? value53 : condition18 ? value52 : index19;
                            index20 = index1 == 18u ? value53 : condition17 ? value52 : index20;
                            index21 = index1 == 19u ? value53 : condition16 ? value52 : index21;
                            index22 = index1 == 20u ? value53 : condition15 ? value52 : index22;
                            index23 = index1 == 21u ? value53 : condition14 ? value52 : index23;
                            index24 = index1 == 22u ? value53 : condition13 ? value52 : index24;
                            index25 = index1 == 23u ? value53 : condition12 ? value52 : index25;
                            index26 = index1 == 24u ? value53 : condition11 ? value52 : index26;
                            index27 = index1 == 25u ? value53 : condition10 ? value52 : index27;
                            index28 = index1 == 26u ? value53 : condition9 ? value52 : index28;
                            index29 = index1 == 27u ? value53 : condition8 ? value52 : index29;
                            index30 = index1 == 28u ? value53 : condition7 ? value52 : index30;
                            index31 = index1 == 29u ? value53 : condition6 ? value52 : index31;
                            index32 = index1 == 30u ? value53 : condition5 ? value52 : index32;
                            index33 = index1 == 31u ? value53 : value41 == 31u ? value52 : index33;
                            index1 += 1u;
                        }
                        else
                        {
                            break;
                            index1 = 0u;
                            index2 = 0u;
                            index3 = 0u;
                            index4 = 0u;
                            index5 = 0u;
                            index6 = 0u;
                            index7 = 0u;
                            index8 = 0u;
                            index9 = 0u;
                            index10 = 0u;
                            index11 = 0u;
                            index12 = 0u;
                            index13 = 0u;
                            index14 = 0u;
                            index15 = 0u;
                            index16 = 0u;
                            index17 = 0u;
                            index18 = 0u;
                            index19 = 0u;
                            index20 = 0u;
                            index21 = 0u;
                            index22 = 0u;
                            index23 = 0u;
                            index24 = 0u;
                            index25 = 0u;
                            index26 = 0u;
                            index27 = 0u;
                            index28 = 0u;
                            index29 = 0u;
                            index30 = 0u;
                            index31 = 0u;
                            index32 = 0u;
                            index33 = 0u;
                        }
                    }
                    else
                    {
                        index1 = value41;
                    }
                }
            }
            else
            {
                index = 0;
                value11 = 3.40282e+38;
                value14 = 3.40282e+38;
                value17 = 3.40282e+38;
                value20 = 3.40282e+38;
                value23 = 3.40282e+38;
                value26 = 3.40282e+38;
                value29 = 3.40282e+38;
                value32 = 3.40282e+38;
                value35 = 3.40282e+38;
                value38 = 3.40282e+38;
                value13 = 3.40282e+38;
                value12 = 3.40282e+38;
                value16 = 3.40282e+38;
                value15 = 3.40282e+38;
                value19 = 3.40282e+38;
                value18 = 3.40282e+38;
                value22 = 3.40282e+38;
                value21 = 3.40282e+38;
                value25 = 3.40282e+38;
                value24 = 3.40282e+38;
                value28 = 3.40282e+38;
                value27 = 3.40282e+38;
                value31 = 3.40282e+38;
                value30 = 3.40282e+38;
                value34 = 3.40282e+38;
                value33 = 3.40282e+38;
                value37 = 3.40282e+38;
                value36 = 3.40282e+38;
                value40 = 3.40282e+38;
                value39 = 3.40282e+38;
            }

            bool condition49 = value36 < value12;
            float value54 = condition49 ? value11 : value35;
            float value55 = condition49 ? value35 : value11;
            float value56 = condition49 ? value12 : value36;
            float value57 = condition49 ? value36 : value12;
            float value58 = condition49 ? value13 : value37;
            float value59 = condition49 ? value37 : value13;
            bool condition50 = value39 < value15;
            float value60 = condition50 ? value14 : value38;
            float value61 = condition50 ? value38 : value14;
            float value62 = condition50 ? value15 : value39;
            float value63 = condition50 ? value39 : value15;
            float value64 = condition50 ? value16 : value40;
            float value65 = condition50 ? value40 : value16;
            bool condition51 = value33 < value18;
            float value66 = condition51 ? value17 : value32;
            float value67 = condition51 ? value32 : value17;
            float value68 = condition51 ? value18 : value33;
            float value69 = condition51 ? value33 : value18;
            float value70 = condition51 ? value19 : value34;
            float value71 = condition51 ? value34 : value19;
            bool condition52 = value27 < value21;
            float value72 = condition52 ? value20 : value26;
            float value73 = condition52 ? value26 : value20;
            float value74 = condition52 ? value21 : value27;
            float value75 = condition52 ? value27 : value21;
            float value76 = condition52 ? value22 : value28;
            float value77 = condition52 ? value28 : value22;
            bool condition53 = value30 < value24;
            float value78 = condition53 ? value23 : value29;
            float value79 = condition53 ? value29 : value23;
            float value80 = condition53 ? value24 : value30;
            float value81 = condition53 ? value30 : value24;
            float value82 = condition53 ? value25 : value31;
            float value83 = condition53 ? value31 : value25;
            bool condition54 = value69 < value57;
            float value84 = condition54 ? value55 : value67;
            float value85 = condition54 ? value67 : value55;
            float value86 = condition54 ? value57 : value69;
            float value87 = condition54 ? value69 : value57;
            float value88 = condition54 ? value59 : value71;
            float value89 = condition54 ? value71 : value59;
            bool condition55 = value81 < value63;
            float value90 = condition55 ? value61 : value79;
            float value91 = condition55 ? value79 : value61;
            float value92 = condition55 ? value63 : value81;
            float value93 = condition55 ? value81 : value63;
            float value94 = condition55 ? value65 : value83;
            float value95 = condition55 ? value83 : value65;
            bool condition56 = value56 < value74;
            float value96 = condition56 ? value72 : value54;
            float value97 = condition56 ? value54 : value72;
            float value98 = condition56 ? value74 : value56;
            float value99 = condition56 ? value56 : value74;
            float value100 = condition56 ? value76 : value58;
            float value101 = condition56 ? value58 : value76;
            bool condition57 = value62 < value68;
            float value102 = condition57 ? value66 : value60;
            float value103 = condition57 ? value60 : value66;
            float value104 = condition57 ? value68 : value62;
            float value105 = condition57 ? value62 : value68;
            float value106 = condition57 ? value70 : value64;
            float value107 = condition57 ? value64 : value70;
            bool condition58 = value75 < value87;
            float value108 = condition58 ? value85 : value73;
            float value109 = condition58 ? value73 : value85;
            float value110 = condition58 ? value87 : value75;
            float value111 = condition58 ? value75 : value87;
            float value112 = condition58 ? value89 : value77;
            float value113 = condition58 ? value77 : value89;
            bool condition59 = value92 < value86;
            float value114 = condition59 ? value84 : value90;
            float value115 = condition59 ? value90 : value84;
            float value116 = condition59 ? value86 : value92;
            float value117 = condition59 ? value92 : value86;
            float value118 = condition59 ? value88 : value94;
            float value119 = condition59 ? value94 : value88;
            bool condition60 = value105 < value99;
            float value120 = condition60 ? value97 : value103;
            float value121 = condition60 ? value103 : value97;
            float value122 = condition60 ? value99 : value105;
            float value123 = condition60 ? value105 : value99;
            float value124 = condition60 ? value101 : value107;
            float value125 = condition60 ? value107 : value101;
            bool condition61 = value104 < value80;
            float value126 = condition61 ? value78 : value102;
            float value127 = condition61 ? value102 : value78;
            float value128 = condition61 ? value80 : value104;
            float value129 = condition61 ? value104 : value80;
            float value130 = condition61 ? value82 : value106;
            float value131 = condition61 ? value106 : value82;
            bool condition62 = value93 < value111;
            float value132 = condition62 ? value109 : value91;
            float value133 = condition62 ? value91 : value109;
            float value134 = condition62 ? value111 : value93;
            float value135 = condition62 ? value93 : value111;
            float value136 = condition62 ? value113 : value95;
            float value137 = condition62 ? value95 : value113;
            bool condition63 = value129 < value110;
            float value138 = condition63 ? value108 : value127;
            float value139 = condition63 ? value127 : value108;
            float value140 = condition63 ? value110 : value129;
            float value141 = condition63 ? value129 : value110;
            float value142 = condition63 ? value112 : value131;
            float value143 = condition63 ? value131 : value112;
            bool condition64 = value128 < value98;
            float value144 = condition64 ? value96 : value126;
            float value145 = condition64 ? value126 : value96;
            float value146 = condition64 ? value98 : value128;
            float value147 = condition64 ? value128 : value98;
            float value148 = condition64 ? value100 : value130;
            float value149 = condition64 ? value130 : value100;
            bool condition65 = value123 < value134;
            float value150 = condition65 ? value132 : value121;
            float value151 = condition65 ? value121 : value132;
            float value152 = condition65 ? value134 : value123;
            float value153 = condition65 ? value123 : value134;
            float value154 = condition65 ? value136 : value125;
            float value155 = condition65 ? value125 : value136;
            bool condition66 = value141 < value117;
            float value156 = condition66 ? value115 : value139;
            float value157 = condition66 ? value139 : value115;
            float value158 = condition66 ? value117 : value141;
            float value159 = condition66 ? value141 : value117;
            float value160 = condition66 ? value119 : value143;
            float value161 = condition66 ? value143 : value119;
            bool condition67 = value147 < value116;
            float value162 = condition67 ? value114 : value145;
            float value163 = condition67 ? value145 : value114;
            float value164 = condition67 ? value116 : value147;
            float value165 = condition67 ? value147 : value116;
            float value166 = condition67 ? value118 : value149;
            float value167 = condition67 ? value149 : value118;
            bool condition68 = value122 < value140;
            float value168 = condition68 ? value138 : value120;
            float value169 = condition68 ? value120 : value138;
            float value170 = condition68 ? value140 : value122;
            float value171 = condition68 ? value122 : value140;
            float value172 = condition68 ? value142 : value124;
            float value173 = condition68 ? value124 : value142;
            bool condition69 = value159 < value153;
            float value174 = condition69 ? value151 : value157;
            float value175 = condition69 ? value157 : value151;
            float value176 = condition69 ? value153 : value159;
            float value177 = condition69 ? value159 : value153;
            float value178 = condition69 ? value155 : value161;
            float value179 = condition69 ? value161 : value155;
            bool condition70 = value152 < value158;
            float value180 = condition70 ? value156 : value150;
            float value181 = condition70 ? value150 : value156;
            float value182 = condition70 ? value158 : value152;
            float value183 = condition70 ? value152 : value158;
            float value184 = condition70 ? value160 : value154;
            float value185 = condition70 ? value154 : value160;
            bool condition71 = value171 < value165;
            float value186 = condition71 ? value163 : value169;
            float value187 = condition71 ? value169 : value163;
            float value188 = condition71 ? value165 : value171;
            float value189 = condition71 ? value171 : value165;
            float value190 = condition71 ? value167 : value173;
            float value191 = condition71 ? value173 : value167;
            bool condition72 = value164 < value170;
            float value192 = condition72 ? value168 : value162;
            float value193 = condition72 ? value162 : value168;
            float value194 = condition72 ? value170 : value164;
            float value195 = condition72 ? value164 : value170;
            float value196 = condition72 ? value172 : value166;
            float value197 = condition72 ? value166 : value172;
            bool condition73 = value183 < value176;
            float value198 = condition73 ? value174 : value181;
            float value199 = condition73 ? value181 : value174;
            float value200 = condition73 ? value176 : value183;
            float value201 = condition73 ? value183 : value176;
            float value202 = condition73 ? value178 : value185;
            float value203 = condition73 ? value185 : value178;
            bool condition74 = value182 < value189;
            float value204 = condition74 ? value187 : value180;
            float value205 = condition74 ? value180 : value187;
            float value206 = condition74 ? value189 : value182;
            float value207 = condition74 ? value182 : value189;
            float value208 = condition74 ? value191 : value184;
            float value209 = condition74 ? value184 : value191;
            bool condition75 = value195 < value188;
            float value210 = condition75 ? value186 : value193;
            float value211 = condition75 ? value193 : value186;
            float value212 = condition75 ? value188 : value195;
            float value213 = condition75 ? value195 : value188;
            float value214 = condition75 ? value190 : value197;
            float value215 = condition75 ? value197 : value190;
            bool condition76 = value207 < value200;
            float value216 = condition76 ? value198 : value205;
            float value217 = condition76 ? value205 : value198;
            float value218 = condition76 ? value200 : value207;
            float value219 = condition76 ? value207 : value200;
            float value220 = condition76 ? value202 : value209;
            float value221 = condition76 ? value209 : value202;
            bool condition77 = value213 < value206;
            float value222 = condition77 ? value204 : value211;
            float value223 = condition77 ? value211 : value204;
            float value224 = condition77 ? value206 : value213;
            float value225 = condition77 ? value213 : value206;
            float value226 = condition77 ? value208 : value215;
            float value227 = condition77 ? value215 : value208;
            int value228 = int(g_triangleOffsets[2]) - int(g_triangleOffsets[1]);
            float value234, value237, value240, value243, value246, value249, value252, value255, value258, value261,
                value236, value235, value239, value238, value242, value241, value245, value244, value248, value247,
                value251, value250, value254, value253, value257, value256, value260, value259, value263, value262;
            int index34;

            if (value228 != 0)
            {
                uint words16 = g_localizedShotPosSRV[1].words[0];
                uint words17 = g_localizedShotPosSRV[1].words[1];
                uint words18 = g_localizedShotPosSRV[1].words[2];
                float3 direction3 = normalize(mul(direction, (float3x3)g_partModelInv[1]));
                float3 direction4 = normalize(rcp(direction3));
                uint value229 = g_triangleOffsets[1] << 1u;
                int value230 = value228 + int(value229) - 1;
                uint words19 = g_allBvhs[value229].words[3];
                uint words20 = g_allBvhs[value229].words[7];
                float product18 = direction4.x * (asfloat(g_allBvhs[value229].words[0]) - asfloat(words16));
                float product19 = direction4.y * (asfloat(g_allBvhs[value229].words[1]) - asfloat(words17));
                float product20 = direction4.z * (asfloat(g_allBvhs[value229].words[2]) - asfloat(words18));
                float product21 = direction4.x * (asfloat(g_allBvhs[value229].words[4]) - asfloat(words16));
                float product22 = direction4.y * (asfloat(g_allBvhs[value229].words[5]) - asfloat(words17));
                float product23 = direction4.z * (asfloat(g_allBvhs[value229].words[6]) - asfloat(words18));
                float value231 = min(product18, product21);
                float value232 = min(max(product20, product23),
                    min(max(product19, product22), max(product18, product21)));
                uint index35, index36, index37;

                if (value232 >= max(min(product20, product23), max(min(product19, product22), value231))
                    && 0.0 < value232)
                {
                    if (value229 >= uint(value230))
                    {
                        uint value233 = words19 + g_triangleOffsets[1];
                        uint words21 = g_allTriangles[value233].words[0];
                        uint words22 = g_allTriangles[value233].words[1];
                        uint words23 = g_allTriangles[value233].words[2];
                        float sum31 = asfloat(g_allTriangles[value233].words[4]) - asfloat(words22);
                        float sum32 = asfloat(g_allTriangles[value233].words[5]) - asfloat(words23);
                        float sum33 = asfloat(g_allTriangles[value233].words[3]) - asfloat(words21);
                        float sum34 = asfloat(g_allTriangles[value233].words[6]) - asfloat(words21);
                        float sum35 = asfloat(g_allTriangles[value233].words[7]) - asfloat(words22);
                        float sum36 = asfloat(g_allTriangles[value233].words[8]) - asfloat(words23);
                        float sum37 = direction3.y * sum36 - direction3.z * sum35;
                        float sum38 = direction3.z * sum34 - direction3.x * sum36;
                        float sum39 = direction3.x * sum35 - direction3.y * sum34;
                        float dotProduct5 = dot(float3(sum33, sum31, sum32), float3(sum37, sum38, sum39));
                        bool condition78 = abs(dotProduct5) >= 0.00001;
                        float ratio2 = rcp(dotProduct5);
                        float sum40 = asfloat(words18) - asfloat(words23);
                        float sum41 = asfloat(words16) - asfloat(words21);
                        float sum42 = asfloat(words17) - asfloat(words22);
                        float dotProduct6 = dot(float3(sum41, sum42, sum40), float3(sum37, sum38, sum39));
                        float product24 = ratio2 * dotProduct6;
                        bool condition79 = product24 < 0.00001;
                        float sum43 = sum42 * sum32 - sum31 * sum40;
                        float sum44 = sum40 * sum33 - sum32 * sum41;
                        float sum45 = sum41 * sum31 - sum33 * sum42;
                        float product25 = ratio2 * dot(direction3, float3(sum43, sum44, sum45));
                        float product26 = ratio2 * dot(float3(sum34, sum35, sum36), float3(sum43, sum44, sum45));
                        bool condition80 = 1.0 < product24 || condition79 || 1.0 < dotProduct6 * ratio2 + product25
                            || product25 < 0.00001;
                        bool condition81 = condition78 ? (condition80 ? false : 0.00001 < product26) : false;

                        index34 = condition81 ? 1 : 0;
                        index35 = 0u;
                        value234 = condition81 ? float(int(g_allTriangles[value233].words[12])) + 0.5 : 3.40282e+38;
                        index36 = value229;
                        index37 = 0u;
                        value236 = condition81 ? abs(dot(float3(asfloat(g_allTriangles[value233].words[9]),
                            asfloat(g_allTriangles[value233].words[10]), asfloat(g_allTriangles[value233].words[11])),
                            -direction3)) : 3.40282e+38;
                        value235 = condition81 ? (condition78 ? (condition80 ? 3.40282e+38 : product26) : 3.40282e+38)
                            : 3.40282e+38;
                    }
                    else
                    {
                        index34 = 0;
                        index35 = 2u;
                        value234 = 3.40282e+38;
                        index36 = value229 + words19;
                        index37 = value229 + words20;
                        value236 = 3.40282e+38;
                        value235 = 3.40282e+38;
                    }
                }
                else
                {
                    index34 = 0;
                    index35 = 0u;
                    value236 = 3.40282e+38;
                    index36 = value229;
                    index37 = 0u;
                    value235 = 3.40282e+38;
                    value234 = 3.40282e+38;
                }

                value239 = 3.40282e+38;
                value242 = 3.40282e+38;
                value245 = 3.40282e+38;
                value248 = 3.40282e+38;
                value251 = 3.40282e+38;
                value254 = 3.40282e+38;
                value257 = 3.40282e+38;
                value260 = 3.40282e+38;
                value263 = 3.40282e+38;

                uint index38 = 0u;
                uint index39 = 0u;
                uint index40 = 0u;
                uint index41 = 0u;
                uint index42 = 0u;
                uint index43 = 0u;
                uint index44 = 0u;
                uint index45 = 0u;
                uint index46 = 0u;
                uint index47 = 0u;
                uint index48 = 0u;
                uint index49 = 0u;
                uint index50 = 0u;
                uint index51 = 0u;
                uint index52 = 0u;
                uint index53 = 0u;
                uint index54 = 0u;
                uint index55 = 0u;
                uint index56 = 0u;
                uint index57 = 0u;
                uint index58 = 0u;
                uint index59 = 0u;
                uint index60 = 0u;
                uint index61 = 0u;
                uint index62 = 0u;
                uint index63 = 0u;
                uint index64 = 0u;
                uint index65 = 0u;
                uint index66 = 0u;
                uint index67 = 0u;

                value238 = 3.40282e+38;
                value237 = 3.40282e+38;
                value241 = 3.40282e+38;
                value240 = 3.40282e+38;
                value244 = 3.40282e+38;
                value243 = 3.40282e+38;
                value247 = 3.40282e+38;
                value246 = 3.40282e+38;
                value250 = 3.40282e+38;
                value249 = 3.40282e+38;
                value253 = 3.40282e+38;
                value252 = 3.40282e+38;
                value256 = 3.40282e+38;
                value255 = 3.40282e+38;
                value259 = 3.40282e+38;
                value258 = 3.40282e+38;
                value262 = 3.40282e+38;
                value261 = 3.40282e+38;

                [loop]
                while (0u < index35)
                {
                    uint value264 = index35 + 0xffffffffu;
                    bool condition82 = value264 == 30u;
                    bool condition83 = value264 == 29u;
                    bool condition84 = value264 == 28u;
                    uint value265 = condition84 ? index64 : condition83 ? index65 : condition82 ? index66 : index67;
                    bool condition85 = value264 == 27u;
                    bool condition86 = value264 == 26u;
                    bool condition87 = value264 == 25u;
                    bool condition88 = value264 == 24u;
                    bool condition89 = value264 == 23u;
                    bool condition90 = value264 == 22u;
                    bool condition91 = value264 == 21u;
                    uint value266 = condition91 ? index57 : condition90 ? index58 : condition89 ? index59 : condition88
                        ? index60 : condition87 ? index61 : condition86 ? index62 : condition85 ? index63 : value265;
                    bool condition92 = value264 == 20u;
                    bool condition93 = value264 == 19u;
                    bool condition94 = value264 == 18u;
                    bool condition95 = value264 == 17u;
                    bool condition96 = value264 == 16u;
                    bool condition97 = value264 == 15u;
                    bool condition98 = value264 == 14u;
                    uint value267 = condition98 ? index50 : condition97 ? index51 : condition96 ? index52 : condition95
                        ? index53 : condition94 ? index54 : condition93 ? index55 : condition92 ? index56 : value266;
                    bool condition99 = value264 == 13u;
                    bool condition100 = value264 == 12u;
                    bool condition101 = value264 == 11u;
                    bool condition102 = value264 == 10u;
                    bool condition103 = value264 == 9u;
                    bool condition104 = value264 == 8u;
                    bool condition105 = value264 == 7u;
                    uint value268 = condition105 ? index43 : condition104 ? index44 : condition103 ? index45
                        : condition102 ? index46 : condition101 ? index47 : condition100 ? index48 : condition99
                        ? index49 : value267;
                    bool condition106 = value264 == 6u;
                    bool condition107 = value264 == 5u;
                    bool condition108 = value264 == 4u;
                    bool condition109 = value264 == 3u;
                    bool condition110 = value264 == 2u;
                    bool condition111 = value264 == 1u;
                    bool condition112 = value264 == 0u;
                    uint value269 = condition112 ? index36 : condition111 ? index37 : condition110 ? index38
                        : condition109 ? index39 : condition108 ? index40 : condition107 ? index41 : condition106
                        ? index42 : value268;
                    uint words24 = g_allBvhs[value269].words[3];
                    uint words25 = g_allBvhs[value269].words[7];
                    float product27 = direction4.x * (asfloat(g_allBvhs[value269].words[0]) - asfloat(words16));
                    float product28 = direction4.y * (asfloat(g_allBvhs[value269].words[1]) - asfloat(words17));
                    float product29 = direction4.z * (asfloat(g_allBvhs[value269].words[2]) - asfloat(words18));
                    float product30 = direction4.x * (asfloat(g_allBvhs[value269].words[4]) - asfloat(words16));
                    float product31 = direction4.y * (asfloat(g_allBvhs[value269].words[5]) - asfloat(words17));
                    float product32 = direction4.z * (asfloat(g_allBvhs[value269].words[6]) - asfloat(words18));
                    float value270 = min(product27, product30);
                    float value271 = min(max(product29, product32),
                        min(max(product28, product31), max(product27, product30)));

                    if (value271 >= max(min(product29, product32), max(min(product28, product31), value270))
                        && 0.0 < value271)
                    {
                        if (value269 >= uint(value230))
                        {
                            uint value272 = words24 + g_triangleOffsets[1];
                            uint words26 = g_allTriangles[value272].words[0];
                            uint words27 = g_allTriangles[value272].words[1];
                            uint words28 = g_allTriangles[value272].words[2];
                            uint words29 = g_allTriangles[value272].words[9];
                            uint words30 = g_allTriangles[value272].words[10];
                            uint words31 = g_allTriangles[value272].words[11];
                            float sum46 = asfloat(g_allTriangles[value272].words[4]) - asfloat(words27);
                            float sum47 = asfloat(g_allTriangles[value272].words[5]) - asfloat(words28);
                            float sum48 = asfloat(g_allTriangles[value272].words[3]) - asfloat(words26);
                            float sum49 = asfloat(g_allTriangles[value272].words[6]) - asfloat(words26);
                            float sum50 = asfloat(g_allTriangles[value272].words[7]) - asfloat(words27);
                            float sum51 = asfloat(g_allTriangles[value272].words[8]) - asfloat(words28);
                            float sum52 = direction3.y * sum51 - direction3.z * sum50;
                            float sum53 = direction3.z * sum49 - direction3.x * sum51;
                            float sum54 = direction3.x * sum50 - direction3.y * sum49;
                            float dotProduct7 = dot(float3(sum48, sum46, sum47), float3(sum52, sum53, sum54));
                            bool condition113 = abs(dotProduct7) >= 0.00001;
                            float ratio3 = rcp(dotProduct7);
                            float sum55 = asfloat(words18) - asfloat(words28);
                            float sum56 = asfloat(words16) - asfloat(words26);
                            float sum57 = asfloat(words17) - asfloat(words27);
                            float dotProduct8 = dot(float3(sum56, sum57, sum55), float3(sum52, sum53, sum54));
                            float product33 = ratio3 * dotProduct8;
                            bool condition114 = product33 < 0.00001;
                            float sum58 = sum57 * sum47 - sum46 * sum55;
                            float sum59 = sum55 * sum48 - sum47 * sum56;
                            float sum60 = sum56 * sum46 - sum48 * sum57;
                            float product34 = ratio3 * dot(direction3, float3(sum58, sum59, sum60));
                            float product35 = ratio3 * dot(float3(sum49, sum50, sum51), float3(sum58, sum59, sum60));
                            bool condition115 = 1.0 < product33 || condition114 || 1.0 < dotProduct8 * ratio3
                                + product34 || product34 < 0.00001;
                            float value273 = condition113 ? (condition115 ? 3.40282e+38 : product35) : 3.40282e+38;

                            if (condition113 ? (condition115 ? false : 0.00001 < product35) : false)
                            {
                                float dotProduct9 = dot(float3(asfloat(words29), asfloat(words30), asfloat(words31)),
                                    -direction3);
                                int value274 = index34 + 1;
                                float sum61 = float(int(g_allTriangles[value272].words[12])) + 0.5;
                                bool condition116 = index34 == 0;

                                value234 = condition116 ? sum61 : value234;

                                bool condition117 = index34 == 1;

                                value237 = condition117 ? sum61 : value237;

                                bool condition118 = index34 == 2;

                                value240 = condition118 ? sum61 : value240;

                                bool condition119 = index34 == 3;

                                value243 = condition119 ? sum61 : value243;

                                bool condition120 = index34 == 4;

                                value246 = condition120 ? sum61 : value246;

                                bool condition121 = index34 == 5;

                                value249 = condition121 ? sum61 : value249;

                                bool condition122 = index34 == 6;

                                value252 = condition122 ? sum61 : value252;

                                bool condition123 = index34 == 7;

                                value255 = condition123 ? sum61 : value255;

                                bool condition124 = index34 == 8;

                                value258 = condition124 ? sum61 : value258;

                                bool condition125 = index34 == 9;

                                value261 = condition125 ? sum61 : value261;
                                value235 = condition116 ? value273 : value235;
                                value238 = condition117 ? value273 : value238;
                                value241 = condition118 ? value273 : value241;
                                value244 = condition119 ? value273 : value244;
                                value247 = condition120 ? value273 : value247;
                                value250 = condition121 ? value273 : value250;
                                value253 = condition122 ? value273 : value253;
                                value256 = condition123 ? value273 : value256;
                                value259 = condition124 ? value273 : value259;
                                value262 = condition125 ? value273 : value262;
                                value236 = condition116 ? abs(dotProduct9) : value236;
                                value239 = condition117 ? abs(dotProduct9) : value239;
                                value242 = condition118 ? abs(dotProduct9) : value242;
                                value245 = condition119 ? abs(dotProduct9) : value245;
                                value248 = condition120 ? abs(dotProduct9) : value248;
                                value251 = condition121 ? abs(dotProduct9) : value251;
                                value254 = condition122 ? abs(dotProduct9) : value254;
                                value257 = condition123 ? abs(dotProduct9) : value257;
                                value260 = condition124 ? abs(dotProduct9) : value260;
                                value263 = condition125 ? abs(dotProduct9) : value263;

                                if (value274 == 10)
                                {
                                    index34 = 10;
                                    break;
                                }

                                index34 = value274;
                            }

                            index35 = value264;
                        }
                        else if (value264 < 31u)
                        {
                            uint value275 = value229 + words24;
                            uint value276 = value229 + words25;

                            index36 = index35 == 0u ? value276 : condition112 ? value275 : index36;
                            index37 = index35 == 1u ? value276 : condition111 ? value275 : index37;
                            index38 = index35 == 2u ? value276 : condition110 ? value275 : index38;
                            index39 = index35 == 3u ? value276 : condition109 ? value275 : index39;
                            index40 = index35 == 4u ? value276 : condition108 ? value275 : index40;
                            index41 = index35 == 5u ? value276 : condition107 ? value275 : index41;
                            index42 = index35 == 6u ? value276 : condition106 ? value275 : index42;
                            index43 = index35 == 7u ? value276 : condition105 ? value275 : index43;
                            index44 = index35 == 8u ? value276 : condition104 ? value275 : index44;
                            index45 = index35 == 9u ? value276 : condition103 ? value275 : index45;
                            index46 = index35 == 10u ? value276 : condition102 ? value275 : index46;
                            index47 = index35 == 11u ? value276 : condition101 ? value275 : index47;
                            index48 = index35 == 12u ? value276 : condition100 ? value275 : index48;
                            index49 = index35 == 13u ? value276 : condition99 ? value275 : index49;
                            index50 = index35 == 14u ? value276 : condition98 ? value275 : index50;
                            index51 = index35 == 15u ? value276 : condition97 ? value275 : index51;
                            index52 = index35 == 16u ? value276 : condition96 ? value275 : index52;
                            index53 = index35 == 17u ? value276 : condition95 ? value275 : index53;
                            index54 = index35 == 18u ? value276 : condition94 ? value275 : index54;
                            index55 = index35 == 19u ? value276 : condition93 ? value275 : index55;
                            index56 = index35 == 20u ? value276 : condition92 ? value275 : index56;
                            index57 = index35 == 21u ? value276 : condition91 ? value275 : index57;
                            index58 = index35 == 22u ? value276 : condition90 ? value275 : index58;
                            index59 = index35 == 23u ? value276 : condition89 ? value275 : index59;
                            index60 = index35 == 24u ? value276 : condition88 ? value275 : index60;
                            index61 = index35 == 25u ? value276 : condition87 ? value275 : index61;
                            index62 = index35 == 26u ? value276 : condition86 ? value275 : index62;
                            index63 = index35 == 27u ? value276 : condition85 ? value275 : index63;
                            index64 = index35 == 28u ? value276 : condition84 ? value275 : index64;
                            index65 = index35 == 29u ? value276 : condition83 ? value275 : index65;
                            index66 = index35 == 30u ? value276 : condition82 ? value275 : index66;
                            index67 = index35 == 31u ? value276 : value264 == 31u ? value275 : index67;
                            index35 += 1u;
                        }
                        else
                        {
                            break;
                            index35 = 0u;
                            index36 = 0u;
                            index37 = 0u;
                            index38 = 0u;
                            index39 = 0u;
                            index40 = 0u;
                            index41 = 0u;
                            index42 = 0u;
                            index43 = 0u;
                            index44 = 0u;
                            index45 = 0u;
                            index46 = 0u;
                            index47 = 0u;
                            index48 = 0u;
                            index49 = 0u;
                            index50 = 0u;
                            index51 = 0u;
                            index52 = 0u;
                            index53 = 0u;
                            index54 = 0u;
                            index55 = 0u;
                            index56 = 0u;
                            index57 = 0u;
                            index58 = 0u;
                            index59 = 0u;
                            index60 = 0u;
                            index61 = 0u;
                            index62 = 0u;
                            index63 = 0u;
                            index64 = 0u;
                            index65 = 0u;
                            index66 = 0u;
                            index67 = 0u;
                        }
                    }
                    else
                    {
                        index35 = value264;
                    }
                }
            }
            else
            {
                index34 = 0;
                value234 = 3.40282e+38;
                value237 = 3.40282e+38;
                value240 = 3.40282e+38;
                value243 = 3.40282e+38;
                value246 = 3.40282e+38;
                value249 = 3.40282e+38;
                value252 = 3.40282e+38;
                value255 = 3.40282e+38;
                value258 = 3.40282e+38;
                value261 = 3.40282e+38;
                value236 = 3.40282e+38;
                value235 = 3.40282e+38;
                value239 = 3.40282e+38;
                value238 = 3.40282e+38;
                value242 = 3.40282e+38;
                value241 = 3.40282e+38;
                value245 = 3.40282e+38;
                value244 = 3.40282e+38;
                value248 = 3.40282e+38;
                value247 = 3.40282e+38;
                value251 = 3.40282e+38;
                value250 = 3.40282e+38;
                value254 = 3.40282e+38;
                value253 = 3.40282e+38;
                value257 = 3.40282e+38;
                value256 = 3.40282e+38;
                value260 = 3.40282e+38;
                value259 = 3.40282e+38;
                value263 = 3.40282e+38;
                value262 = 3.40282e+38;
            }

            bool condition126 = value259 < value235;
            float value277 = condition126 ? value234 : value258;
            float value278 = condition126 ? value258 : value234;
            float value279 = condition126 ? value235 : value259;
            float value280 = condition126 ? value259 : value235;
            float value281 = condition126 ? value236 : value260;
            float value282 = condition126 ? value260 : value236;
            bool condition127 = value262 < value238;
            float value283 = condition127 ? value237 : value261;
            float value284 = condition127 ? value261 : value237;
            float value285 = condition127 ? value238 : value262;
            float value286 = condition127 ? value262 : value238;
            float value287 = condition127 ? value239 : value263;
            float value288 = condition127 ? value263 : value239;
            bool condition128 = value256 < value241;
            float value289 = condition128 ? value240 : value255;
            float value290 = condition128 ? value255 : value240;
            float value291 = condition128 ? value241 : value256;
            float value292 = condition128 ? value256 : value241;
            float value293 = condition128 ? value242 : value257;
            float value294 = condition128 ? value257 : value242;
            bool condition129 = value250 < value244;
            float value295 = condition129 ? value243 : value249;
            float value296 = condition129 ? value249 : value243;
            float value297 = condition129 ? value244 : value250;
            float value298 = condition129 ? value250 : value244;
            float value299 = condition129 ? value245 : value251;
            float value300 = condition129 ? value251 : value245;
            bool condition130 = value253 < value247;
            float value301 = condition130 ? value246 : value252;
            float value302 = condition130 ? value252 : value246;
            float value303 = condition130 ? value247 : value253;
            float value304 = condition130 ? value253 : value247;
            float value305 = condition130 ? value248 : value254;
            float value306 = condition130 ? value254 : value248;
            bool condition131 = value292 < value280;
            float value307 = condition131 ? value278 : value290;
            float value308 = condition131 ? value290 : value278;
            float value309 = condition131 ? value280 : value292;
            float value310 = condition131 ? value292 : value280;
            float value311 = condition131 ? value282 : value294;
            float value312 = condition131 ? value294 : value282;
            bool condition132 = value304 < value286;
            float value313 = condition132 ? value284 : value302;
            float value314 = condition132 ? value302 : value284;
            float value315 = condition132 ? value286 : value304;
            float value316 = condition132 ? value304 : value286;
            float value317 = condition132 ? value288 : value306;
            float value318 = condition132 ? value306 : value288;
            bool condition133 = value279 < value297;
            float value319 = condition133 ? value295 : value277;
            float value320 = condition133 ? value277 : value295;
            float value321 = condition133 ? value297 : value279;
            float value322 = condition133 ? value279 : value297;
            float value323 = condition133 ? value299 : value281;
            float value324 = condition133 ? value281 : value299;
            bool condition134 = value285 < value291;
            float value325 = condition134 ? value289 : value283;
            float value326 = condition134 ? value283 : value289;
            float value327 = condition134 ? value291 : value285;
            float value328 = condition134 ? value285 : value291;
            float value329 = condition134 ? value293 : value287;
            float value330 = condition134 ? value287 : value293;
            bool condition135 = value298 < value310;
            float value331 = condition135 ? value308 : value296;
            float value332 = condition135 ? value296 : value308;
            float value333 = condition135 ? value310 : value298;
            float value334 = condition135 ? value298 : value310;
            float value335 = condition135 ? value312 : value300;
            float value336 = condition135 ? value300 : value312;
            bool condition136 = value315 < value309;
            float value337 = condition136 ? value307 : value313;
            float value338 = condition136 ? value313 : value307;
            float value339 = condition136 ? value309 : value315;
            float value340 = condition136 ? value315 : value309;
            float value341 = condition136 ? value311 : value317;
            float value342 = condition136 ? value317 : value311;
            bool condition137 = value328 < value322;
            float value343 = condition137 ? value320 : value326;
            float value344 = condition137 ? value326 : value320;
            float value345 = condition137 ? value322 : value328;
            float value346 = condition137 ? value328 : value322;
            float value347 = condition137 ? value324 : value330;
            float value348 = condition137 ? value330 : value324;
            bool condition138 = value327 < value303;
            float value349 = condition138 ? value301 : value325;
            float value350 = condition138 ? value325 : value301;
            float value351 = condition138 ? value303 : value327;
            float value352 = condition138 ? value327 : value303;
            float value353 = condition138 ? value305 : value329;
            float value354 = condition138 ? value329 : value305;
            bool condition139 = value316 < value334;
            float value355 = condition139 ? value332 : value314;
            float value356 = condition139 ? value314 : value332;
            float value357 = condition139 ? value334 : value316;
            float value358 = condition139 ? value316 : value334;
            float value359 = condition139 ? value336 : value318;
            float value360 = condition139 ? value318 : value336;
            bool condition140 = value352 < value333;
            float value361 = condition140 ? value331 : value350;
            float value362 = condition140 ? value350 : value331;
            float value363 = condition140 ? value333 : value352;
            float value364 = condition140 ? value352 : value333;
            float value365 = condition140 ? value335 : value354;
            float value366 = condition140 ? value354 : value335;
            bool condition141 = value351 < value321;
            float value367 = condition141 ? value319 : value349;
            float value368 = condition141 ? value349 : value319;
            float value369 = condition141 ? value321 : value351;
            float value370 = condition141 ? value351 : value321;
            float value371 = condition141 ? value323 : value353;
            float value372 = condition141 ? value353 : value323;
            bool condition142 = value346 < value357;
            float value373 = condition142 ? value355 : value344;
            float value374 = condition142 ? value344 : value355;
            float value375 = condition142 ? value357 : value346;
            float value376 = condition142 ? value346 : value357;
            float value377 = condition142 ? value359 : value348;
            float value378 = condition142 ? value348 : value359;
            bool condition143 = value364 < value340;
            float value379 = condition143 ? value338 : value362;
            float value380 = condition143 ? value362 : value338;
            float value381 = condition143 ? value340 : value364;
            float value382 = condition143 ? value364 : value340;
            float value383 = condition143 ? value342 : value366;
            float value384 = condition143 ? value366 : value342;
            bool condition144 = value370 < value339;
            float value385 = condition144 ? value337 : value368;
            float value386 = condition144 ? value368 : value337;
            float value387 = condition144 ? value339 : value370;
            float value388 = condition144 ? value370 : value339;
            float value389 = condition144 ? value341 : value372;
            float value390 = condition144 ? value372 : value341;
            bool condition145 = value345 < value363;
            float value391 = condition145 ? value361 : value343;
            float value392 = condition145 ? value343 : value361;
            float value393 = condition145 ? value363 : value345;
            float value394 = condition145 ? value345 : value363;
            float value395 = condition145 ? value365 : value347;
            float value396 = condition145 ? value347 : value365;
            bool condition146 = value382 < value376;
            float value397 = condition146 ? value374 : value380;
            float value398 = condition146 ? value380 : value374;
            float value399 = condition146 ? value376 : value382;
            float value400 = condition146 ? value382 : value376;
            float value401 = condition146 ? value378 : value384;
            float value402 = condition146 ? value384 : value378;
            bool condition147 = value375 < value381;
            float value403 = condition147 ? value379 : value373;
            float value404 = condition147 ? value373 : value379;
            float value405 = condition147 ? value381 : value375;
            float value406 = condition147 ? value375 : value381;
            float value407 = condition147 ? value383 : value377;
            float value408 = condition147 ? value377 : value383;
            bool condition148 = value394 < value388;
            float value409 = condition148 ? value386 : value392;
            float value410 = condition148 ? value392 : value386;
            float value411 = condition148 ? value388 : value394;
            float value412 = condition148 ? value394 : value388;
            float value413 = condition148 ? value390 : value396;
            float value414 = condition148 ? value396 : value390;
            bool condition149 = value387 < value393;
            float value415 = condition149 ? value391 : value385;
            float value416 = condition149 ? value385 : value391;
            float value417 = condition149 ? value393 : value387;
            float value418 = condition149 ? value387 : value393;
            float value419 = condition149 ? value395 : value389;
            float value420 = condition149 ? value389 : value395;
            bool condition150 = value406 < value399;
            float value421 = condition150 ? value397 : value404;
            float value422 = condition150 ? value404 : value397;
            float value423 = condition150 ? value399 : value406;
            float value424 = condition150 ? value406 : value399;
            float value425 = condition150 ? value401 : value408;
            float value426 = condition150 ? value408 : value401;
            bool condition151 = value405 < value412;
            float value427 = condition151 ? value410 : value403;
            float value428 = condition151 ? value403 : value410;
            float value429 = condition151 ? value412 : value405;
            float value430 = condition151 ? value405 : value412;
            float value431 = condition151 ? value414 : value407;
            float value432 = condition151 ? value407 : value414;
            bool condition152 = value418 < value411;
            float value433 = condition152 ? value409 : value416;
            float value434 = condition152 ? value416 : value409;
            float value435 = condition152 ? value411 : value418;
            float value436 = condition152 ? value418 : value411;
            float value437 = condition152 ? value413 : value420;
            float value438 = condition152 ? value420 : value413;
            bool condition153 = value430 < value423;
            float value439 = condition153 ? value421 : value428;
            float value440 = condition153 ? value428 : value421;
            float value441 = condition153 ? value423 : value430;
            float value442 = condition153 ? value430 : value423;
            float value443 = condition153 ? value425 : value432;
            float value444 = condition153 ? value432 : value425;
            bool condition154 = value436 < value429;
            float value445 = condition154 ? value427 : value434;
            float value446 = condition154 ? value434 : value427;
            float value447 = condition154 ? value429 : value436;
            float value448 = condition154 ? value436 : value429;
            float value449 = condition154 ? value431 : value438;
            float value450 = condition154 ? value438 : value431;
            int value451 = int(g_triangleOffsets[3]) - int(g_triangleOffsets[2]);
            float value458, value461, value464, value467, value470, value473, value476, value479, value482, value485,
                value457, value459, value460, value462, value463, value465, value466, value468, value469, value471,
                value472, value474, value475, value477, value478, value480, value481, value483, value484, value486;
            int index68;

            if (value451 != 0)
            {
                uint words32 = g_localizedShotPosSRV[2].words[0];
                uint words33 = g_localizedShotPosSRV[2].words[1];
                uint words34 = g_localizedShotPosSRV[2].words[2];
                float3 direction5 = normalize(mul(direction, (float3x3)g_partModelInv[2]));
                float3 direction6 = normalize(rcp(direction5));
                uint value452 = g_triangleOffsets[2] << 1u;
                int value453 = value451 + int(value452) - 1;
                uint words35 = g_allBvhs[value452].words[3];
                uint words36 = g_allBvhs[value452].words[7];
                float product36 = direction6.x * (asfloat(g_allBvhs[value452].words[0]) - asfloat(words32));
                float product37 = direction6.y * (asfloat(g_allBvhs[value452].words[1]) - asfloat(words33));
                float product38 = direction6.z * (asfloat(g_allBvhs[value452].words[2]) - asfloat(words34));
                float product39 = direction6.x * (asfloat(g_allBvhs[value452].words[4]) - asfloat(words32));
                float product40 = direction6.y * (asfloat(g_allBvhs[value452].words[5]) - asfloat(words33));
                float product41 = direction6.z * (asfloat(g_allBvhs[value452].words[6]) - asfloat(words34));
                float value454 = min(product36, product39);
                float value455 = min(max(product38, product41),
                    min(max(product37, product40), max(product36, product39)));
                uint index69, index70, index71;

                if (value455 >= max(min(product38, product41), max(min(product37, product40), value454))
                    && 0.0 < value455)
                {
                    if (value452 >= uint(value453))
                    {
                        uint value456 = words35 + g_triangleOffsets[2];
                        uint words37 = g_allTriangles[value456].words[0];
                        uint words38 = g_allTriangles[value456].words[1];
                        uint words39 = g_allTriangles[value456].words[2];
                        float sum62 = asfloat(g_allTriangles[value456].words[4]) - asfloat(words38);
                        float sum63 = asfloat(g_allTriangles[value456].words[5]) - asfloat(words39);
                        float sum64 = asfloat(g_allTriangles[value456].words[3]) - asfloat(words37);
                        float sum65 = asfloat(g_allTriangles[value456].words[6]) - asfloat(words37);
                        float sum66 = asfloat(g_allTriangles[value456].words[7]) - asfloat(words38);
                        float sum67 = asfloat(g_allTriangles[value456].words[8]) - asfloat(words39);
                        float sum68 = direction5.y * sum67 - direction5.z * sum66;
                        float sum69 = direction5.z * sum65 - direction5.x * sum67;
                        float sum70 = direction5.x * sum66 - direction5.y * sum65;
                        float dotProduct10 = dot(float3(sum64, sum62, sum63), float3(sum68, sum69, sum70));
                        bool condition155 = abs(dotProduct10) >= 0.00001;
                        float ratio4 = rcp(dotProduct10);
                        float sum71 = asfloat(words34) - asfloat(words39);
                        float sum72 = asfloat(words32) - asfloat(words37);
                        float sum73 = asfloat(words33) - asfloat(words38);
                        float dotProduct11 = dot(float3(sum72, sum73, sum71), float3(sum68, sum69, sum70));
                        float product42 = ratio4 * dotProduct11;
                        bool condition156 = product42 < 0.00001;
                        float sum74 = sum73 * sum63 - sum62 * sum71;
                        float sum75 = sum71 * sum64 - sum63 * sum72;
                        float sum76 = sum72 * sum62 - sum64 * sum73;
                        float product43 = ratio4 * dot(direction5, float3(sum74, sum75, sum76));
                        float product44 = ratio4 * dot(float3(sum65, sum66, sum67), float3(sum74, sum75, sum76));
                        bool condition157 = 1.0 < product42 || condition156 || 1.0 < dotProduct11 * ratio4 + product43
                            || product43 < 0.00001;
                        bool condition158 = condition155 ? (condition157 ? false : 0.00001 < product44) : false;

                        index68 = condition158 ? 1 : 0;
                        index69 = 0u;
                        value458 = condition158 ? (condition155 ? (condition157 ? 3.40282e+38 : product44)
                            : 3.40282e+38) : 3.40282e+38;
                        index70 = value452;
                        index71 = 0u;
                        value457 = condition158 ? float(int(g_allTriangles[value456].words[12])) + 0.5 : 3.40282e+38;
                        value459 = condition158 ? abs(dot(float3(asfloat(g_allTriangles[value456].words[9]),
                            asfloat(g_allTriangles[value456].words[10]), asfloat(g_allTriangles[value456].words[11])),
                            -direction5)) : 3.40282e+38;
                    }
                    else
                    {
                        index68 = 0;
                        index69 = 2u;
                        value458 = 3.40282e+38;
                        index70 = value452 + words35;
                        index71 = value452 + words36;
                        value457 = 3.40282e+38;
                        value459 = 3.40282e+38;
                    }
                }
                else
                {
                    index68 = 0;
                    index69 = 0u;
                    value458 = 3.40282e+38;
                    index70 = value452;
                    index71 = 0u;
                    value457 = 3.40282e+38;
                    value459 = 3.40282e+38;
                }

                value461 = 3.40282e+38;
                value464 = 3.40282e+38;
                value467 = 3.40282e+38;
                value470 = 3.40282e+38;
                value473 = 3.40282e+38;
                value476 = 3.40282e+38;
                value479 = 3.40282e+38;
                value482 = 3.40282e+38;
                value485 = 3.40282e+38;

                uint index72 = 0u;
                uint index73 = 0u;
                uint index74 = 0u;
                uint index75 = 0u;
                uint index76 = 0u;
                uint index77 = 0u;
                uint index78 = 0u;
                uint index79 = 0u;
                uint index80 = 0u;
                uint index81 = 0u;
                uint index82 = 0u;
                uint index83 = 0u;
                uint index84 = 0u;
                uint index85 = 0u;
                uint index86 = 0u;
                uint index87 = 0u;
                uint index88 = 0u;
                uint index89 = 0u;
                uint index90 = 0u;
                uint index91 = 0u;
                uint index92 = 0u;
                uint index93 = 0u;
                uint index94 = 0u;
                uint index95 = 0u;
                uint index96 = 0u;
                uint index97 = 0u;
                uint index98 = 0u;
                uint index99 = 0u;
                uint index100 = 0u;
                uint index101 = 0u;

                value460 = 3.40282e+38;
                value462 = 3.40282e+38;
                value463 = 3.40282e+38;
                value465 = 3.40282e+38;
                value466 = 3.40282e+38;
                value468 = 3.40282e+38;
                value469 = 3.40282e+38;
                value471 = 3.40282e+38;
                value472 = 3.40282e+38;
                value474 = 3.40282e+38;
                value475 = 3.40282e+38;
                value477 = 3.40282e+38;
                value478 = 3.40282e+38;
                value480 = 3.40282e+38;
                value481 = 3.40282e+38;
                value483 = 3.40282e+38;
                value484 = 3.40282e+38;
                value486 = 3.40282e+38;

                [loop]
                while (0u < index69)
                {
                    uint value487 = index69 + 0xffffffffu;
                    bool condition159 = value487 == 30u;
                    bool condition160 = value487 == 29u;
                    bool condition161 = value487 == 28u;
                    uint value488 = condition161 ? index98 : condition160 ? index99 : condition159 ? index100
                        : index101;
                    bool condition162 = value487 == 27u;
                    bool condition163 = value487 == 26u;
                    bool condition164 = value487 == 25u;
                    bool condition165 = value487 == 24u;
                    bool condition166 = value487 == 23u;
                    bool condition167 = value487 == 22u;
                    bool condition168 = value487 == 21u;
                    uint value489 = condition168 ? index91 : condition167 ? index92 : condition166 ? index93
                        : condition165 ? index94 : condition164 ? index95 : condition163 ? index96 : condition162
                        ? index97 : value488;
                    bool condition169 = value487 == 20u;
                    bool condition170 = value487 == 19u;
                    bool condition171 = value487 == 18u;
                    bool condition172 = value487 == 17u;
                    bool condition173 = value487 == 16u;
                    bool condition174 = value487 == 15u;
                    bool condition175 = value487 == 14u;
                    uint value490 = condition175 ? index84 : condition174 ? index85 : condition173 ? index86
                        : condition172 ? index87 : condition171 ? index88 : condition170 ? index89 : condition169
                        ? index90 : value489;
                    bool condition176 = value487 == 13u;
                    bool condition177 = value487 == 12u;
                    bool condition178 = value487 == 11u;
                    bool condition179 = value487 == 10u;
                    bool condition180 = value487 == 9u;
                    bool condition181 = value487 == 8u;
                    bool condition182 = value487 == 7u;
                    uint value491 = condition182 ? index77 : condition181 ? index78 : condition180 ? index79
                        : condition179 ? index80 : condition178 ? index81 : condition177 ? index82 : condition176
                        ? index83 : value490;
                    bool condition183 = value487 == 6u;
                    bool condition184 = value487 == 5u;
                    bool condition185 = value487 == 4u;
                    bool condition186 = value487 == 3u;
                    bool condition187 = value487 == 2u;
                    bool condition188 = value487 == 1u;
                    bool condition189 = value487 == 0u;
                    uint value492 = condition189 ? index70 : condition188 ? index71 : condition187 ? index72
                        : condition186 ? index73 : condition185 ? index74 : condition184 ? index75 : condition183
                        ? index76 : value491;
                    uint words40 = g_allBvhs[value492].words[3];
                    uint words41 = g_allBvhs[value492].words[7];
                    float product45 = direction6.x * (asfloat(g_allBvhs[value492].words[0]) - asfloat(words32));
                    float product46 = direction6.y * (asfloat(g_allBvhs[value492].words[1]) - asfloat(words33));
                    float product47 = direction6.z * (asfloat(g_allBvhs[value492].words[2]) - asfloat(words34));
                    float product48 = direction6.x * (asfloat(g_allBvhs[value492].words[4]) - asfloat(words32));
                    float product49 = direction6.y * (asfloat(g_allBvhs[value492].words[5]) - asfloat(words33));
                    float product50 = direction6.z * (asfloat(g_allBvhs[value492].words[6]) - asfloat(words34));
                    float value493 = min(product45, product48);
                    float value494 = min(max(product47, product50),
                        min(max(product46, product49), max(product45, product48)));

                    if (value494 >= max(min(product47, product50), max(min(product46, product49), value493))
                        && 0.0 < value494)
                    {
                        if (value492 >= uint(value453))
                        {
                            uint value495 = words40 + g_triangleOffsets[2];
                            uint words42 = g_allTriangles[value495].words[0];
                            uint words43 = g_allTriangles[value495].words[1];
                            uint words44 = g_allTriangles[value495].words[2];
                            uint words45 = g_allTriangles[value495].words[9];
                            uint words46 = g_allTriangles[value495].words[10];
                            uint words47 = g_allTriangles[value495].words[11];
                            float sum77 = asfloat(g_allTriangles[value495].words[4]) - asfloat(words43);
                            float sum78 = asfloat(g_allTriangles[value495].words[5]) - asfloat(words44);
                            float sum79 = asfloat(g_allTriangles[value495].words[3]) - asfloat(words42);
                            float sum80 = asfloat(g_allTriangles[value495].words[6]) - asfloat(words42);
                            float sum81 = asfloat(g_allTriangles[value495].words[7]) - asfloat(words43);
                            float sum82 = asfloat(g_allTriangles[value495].words[8]) - asfloat(words44);
                            float sum83 = direction5.y * sum82 - direction5.z * sum81;
                            float sum84 = direction5.z * sum80 - direction5.x * sum82;
                            float sum85 = direction5.x * sum81 - direction5.y * sum80;
                            float dotProduct12 = dot(float3(sum79, sum77, sum78), float3(sum83, sum84, sum85));
                            bool condition190 = abs(dotProduct12) >= 0.00001;
                            float ratio5 = rcp(dotProduct12);
                            float sum86 = asfloat(words34) - asfloat(words44);
                            float sum87 = asfloat(words32) - asfloat(words42);
                            float sum88 = asfloat(words33) - asfloat(words43);
                            float dotProduct13 = dot(float3(sum87, sum88, sum86), float3(sum83, sum84, sum85));
                            float product51 = ratio5 * dotProduct13;
                            bool condition191 = product51 < 0.00001;
                            float sum89 = sum88 * sum78 - sum77 * sum86;
                            float sum90 = sum86 * sum79 - sum78 * sum87;
                            float sum91 = sum87 * sum77 - sum79 * sum88;
                            float product52 = ratio5 * dot(direction5, float3(sum89, sum90, sum91));
                            float product53 = ratio5 * dot(float3(sum80, sum81, sum82), float3(sum89, sum90, sum91));
                            bool condition192 = 1.0 < product51 || condition191 || 1.0 < dotProduct13 * ratio5
                                + product52 || product52 < 0.00001;
                            float value496 = condition190 ? (condition192 ? 3.40282e+38 : product53) : 3.40282e+38;

                            if (condition190 ? (condition192 ? false : 0.00001 < product53) : false)
                            {
                                float dotProduct14 = dot(float3(asfloat(words45), asfloat(words46), asfloat(words47)),
                                    -direction5);
                                int value497 = index68 + 1;
                                float sum92 = float(int(g_allTriangles[value495].words[12])) + 0.5;
                                bool condition193 = index68 == 0;

                                value457 = condition193 ? sum92 : value457;

                                bool condition194 = index68 == 1;

                                value460 = condition194 ? sum92 : value460;

                                bool condition195 = index68 == 2;

                                value463 = condition195 ? sum92 : value463;

                                bool condition196 = index68 == 3;

                                value466 = condition196 ? sum92 : value466;

                                bool condition197 = index68 == 4;

                                value469 = condition197 ? sum92 : value469;

                                bool condition198 = index68 == 5;

                                value472 = condition198 ? sum92 : value472;

                                bool condition199 = index68 == 6;

                                value475 = condition199 ? sum92 : value475;

                                bool condition200 = index68 == 7;

                                value478 = condition200 ? sum92 : value478;

                                bool condition201 = index68 == 8;

                                value481 = condition201 ? sum92 : value481;

                                bool condition202 = index68 == 9;

                                value484 = condition202 ? sum92 : value484;
                                value458 = condition193 ? value496 : value458;
                                value461 = condition194 ? value496 : value461;
                                value464 = condition195 ? value496 : value464;
                                value467 = condition196 ? value496 : value467;
                                value470 = condition197 ? value496 : value470;
                                value473 = condition198 ? value496 : value473;
                                value476 = condition199 ? value496 : value476;
                                value479 = condition200 ? value496 : value479;
                                value482 = condition201 ? value496 : value482;
                                value485 = condition202 ? value496 : value485;
                                value459 = condition193 ? abs(dotProduct14) : value459;
                                value462 = condition194 ? abs(dotProduct14) : value462;
                                value465 = condition195 ? abs(dotProduct14) : value465;
                                value468 = condition196 ? abs(dotProduct14) : value468;
                                value471 = condition197 ? abs(dotProduct14) : value471;
                                value474 = condition198 ? abs(dotProduct14) : value474;
                                value477 = condition199 ? abs(dotProduct14) : value477;
                                value480 = condition200 ? abs(dotProduct14) : value480;
                                value483 = condition201 ? abs(dotProduct14) : value483;
                                value486 = condition202 ? abs(dotProduct14) : value486;

                                if (value497 == 10)
                                {
                                    index68 = 10;
                                    break;
                                }

                                index68 = value497;
                            }

                            index69 = value487;
                        }
                        else if (value487 < 31u)
                        {
                            uint value498 = value452 + words40;
                            uint value499 = value452 + words41;

                            index70 = index69 == 0u ? value499 : condition189 ? value498 : index70;
                            index71 = index69 == 1u ? value499 : condition188 ? value498 : index71;
                            index72 = index69 == 2u ? value499 : condition187 ? value498 : index72;
                            index73 = index69 == 3u ? value499 : condition186 ? value498 : index73;
                            index74 = index69 == 4u ? value499 : condition185 ? value498 : index74;
                            index75 = index69 == 5u ? value499 : condition184 ? value498 : index75;
                            index76 = index69 == 6u ? value499 : condition183 ? value498 : index76;
                            index77 = index69 == 7u ? value499 : condition182 ? value498 : index77;
                            index78 = index69 == 8u ? value499 : condition181 ? value498 : index78;
                            index79 = index69 == 9u ? value499 : condition180 ? value498 : index79;
                            index80 = index69 == 10u ? value499 : condition179 ? value498 : index80;
                            index81 = index69 == 11u ? value499 : condition178 ? value498 : index81;
                            index82 = index69 == 12u ? value499 : condition177 ? value498 : index82;
                            index83 = index69 == 13u ? value499 : condition176 ? value498 : index83;
                            index84 = index69 == 14u ? value499 : condition175 ? value498 : index84;
                            index85 = index69 == 15u ? value499 : condition174 ? value498 : index85;
                            index86 = index69 == 16u ? value499 : condition173 ? value498 : index86;
                            index87 = index69 == 17u ? value499 : condition172 ? value498 : index87;
                            index88 = index69 == 18u ? value499 : condition171 ? value498 : index88;
                            index89 = index69 == 19u ? value499 : condition170 ? value498 : index89;
                            index90 = index69 == 20u ? value499 : condition169 ? value498 : index90;
                            index91 = index69 == 21u ? value499 : condition168 ? value498 : index91;
                            index92 = index69 == 22u ? value499 : condition167 ? value498 : index92;
                            index93 = index69 == 23u ? value499 : condition166 ? value498 : index93;
                            index94 = index69 == 24u ? value499 : condition165 ? value498 : index94;
                            index95 = index69 == 25u ? value499 : condition164 ? value498 : index95;
                            index96 = index69 == 26u ? value499 : condition163 ? value498 : index96;
                            index97 = index69 == 27u ? value499 : condition162 ? value498 : index97;
                            index98 = index69 == 28u ? value499 : condition161 ? value498 : index98;
                            index99 = index69 == 29u ? value499 : condition160 ? value498 : index99;
                            index100 = index69 == 30u ? value499 : condition159 ? value498 : index100;
                            index101 = index69 == 31u ? value499 : value487 == 31u ? value498 : index101;
                            index69 += 1u;
                        }
                        else
                        {
                            break;
                            index69 = 0u;
                            index70 = 0u;
                            index71 = 0u;
                            index72 = 0u;
                            index73 = 0u;
                            index74 = 0u;
                            index75 = 0u;
                            index76 = 0u;
                            index77 = 0u;
                            index78 = 0u;
                            index79 = 0u;
                            index80 = 0u;
                            index81 = 0u;
                            index82 = 0u;
                            index83 = 0u;
                            index84 = 0u;
                            index85 = 0u;
                            index86 = 0u;
                            index87 = 0u;
                            index88 = 0u;
                            index89 = 0u;
                            index90 = 0u;
                            index91 = 0u;
                            index92 = 0u;
                            index93 = 0u;
                            index94 = 0u;
                            index95 = 0u;
                            index96 = 0u;
                            index97 = 0u;
                            index98 = 0u;
                            index99 = 0u;
                            index100 = 0u;
                            index101 = 0u;
                        }
                    }
                    else
                    {
                        index69 = value487;
                    }
                }
            }
            else
            {
                index68 = 0;
                value458 = 3.40282e+38;
                value461 = 3.40282e+38;
                value464 = 3.40282e+38;
                value467 = 3.40282e+38;
                value470 = 3.40282e+38;
                value473 = 3.40282e+38;
                value476 = 3.40282e+38;
                value479 = 3.40282e+38;
                value482 = 3.40282e+38;
                value485 = 3.40282e+38;
                value457 = 3.40282e+38;
                value459 = 3.40282e+38;
                value460 = 3.40282e+38;
                value462 = 3.40282e+38;
                value463 = 3.40282e+38;
                value465 = 3.40282e+38;
                value466 = 3.40282e+38;
                value468 = 3.40282e+38;
                value469 = 3.40282e+38;
                value471 = 3.40282e+38;
                value472 = 3.40282e+38;
                value474 = 3.40282e+38;
                value475 = 3.40282e+38;
                value477 = 3.40282e+38;
                value478 = 3.40282e+38;
                value480 = 3.40282e+38;
                value481 = 3.40282e+38;
                value483 = 3.40282e+38;
                value484 = 3.40282e+38;
                value486 = 3.40282e+38;
            }

            bool condition203 = value482 < value458;
            float value500 = condition203 ? value457 : value481;
            float value501 = condition203 ? value481 : value457;
            float value502 = condition203 ? value458 : value482;
            float value503 = condition203 ? value482 : value458;
            float value504 = condition203 ? value459 : value483;
            float value505 = condition203 ? value483 : value459;
            bool condition204 = value485 < value461;
            float value506 = condition204 ? value460 : value484;
            float value507 = condition204 ? value484 : value460;
            float value508 = condition204 ? value461 : value485;
            float value509 = condition204 ? value485 : value461;
            float value510 = condition204 ? value462 : value486;
            float value511 = condition204 ? value486 : value462;
            bool condition205 = value479 < value464;
            float value512 = condition205 ? value463 : value478;
            float value513 = condition205 ? value478 : value463;
            float value514 = condition205 ? value464 : value479;
            float value515 = condition205 ? value479 : value464;
            float value516 = condition205 ? value465 : value480;
            float value517 = condition205 ? value480 : value465;
            bool condition206 = value473 < value467;
            float value518 = condition206 ? value466 : value472;
            float value519 = condition206 ? value472 : value466;
            float value520 = condition206 ? value467 : value473;
            float value521 = condition206 ? value473 : value467;
            float value522 = condition206 ? value468 : value474;
            float value523 = condition206 ? value474 : value468;
            bool condition207 = value476 < value470;
            float value524 = condition207 ? value469 : value475;
            float value525 = condition207 ? value475 : value469;
            float value526 = condition207 ? value470 : value476;
            float value527 = condition207 ? value476 : value470;
            float value528 = condition207 ? value471 : value477;
            float value529 = condition207 ? value477 : value471;
            bool condition208 = value515 < value503;
            float value530 = condition208 ? value501 : value513;
            float value531 = condition208 ? value513 : value501;
            float value532 = condition208 ? value503 : value515;
            float value533 = condition208 ? value515 : value503;
            float value534 = condition208 ? value505 : value517;
            float value535 = condition208 ? value517 : value505;
            bool condition209 = value527 < value509;
            float value536 = condition209 ? value507 : value525;
            float value537 = condition209 ? value525 : value507;
            float value538 = condition209 ? value509 : value527;
            float value539 = condition209 ? value527 : value509;
            float value540 = condition209 ? value511 : value529;
            float value541 = condition209 ? value529 : value511;
            bool condition210 = value502 < value520;
            float value542 = condition210 ? value518 : value500;
            float value543 = condition210 ? value500 : value518;
            float value544 = condition210 ? value520 : value502;
            float value545 = condition210 ? value502 : value520;
            float value546 = condition210 ? value522 : value504;
            float value547 = condition210 ? value504 : value522;
            bool condition211 = value508 < value514;
            float value548 = condition211 ? value512 : value506;
            float value549 = condition211 ? value506 : value512;
            float value550 = condition211 ? value514 : value508;
            float value551 = condition211 ? value508 : value514;
            float value552 = condition211 ? value516 : value510;
            float value553 = condition211 ? value510 : value516;
            bool condition212 = value521 < value533;
            float value554 = condition212 ? value531 : value519;
            float value555 = condition212 ? value519 : value531;
            float value556 = condition212 ? value533 : value521;
            float value557 = condition212 ? value521 : value533;
            float value558 = condition212 ? value535 : value523;
            float value559 = condition212 ? value523 : value535;
            bool condition213 = value538 < value532;
            float value560 = condition213 ? value530 : value536;
            float value561 = condition213 ? value536 : value530;
            float value562 = condition213 ? value532 : value538;
            float value563 = condition213 ? value538 : value532;
            float value564 = condition213 ? value534 : value540;
            float value565 = condition213 ? value540 : value534;
            bool condition214 = value551 < value545;
            float value566 = condition214 ? value543 : value549;
            float value567 = condition214 ? value549 : value543;
            float value568 = condition214 ? value545 : value551;
            float value569 = condition214 ? value551 : value545;
            float value570 = condition214 ? value547 : value553;
            float value571 = condition214 ? value553 : value547;
            bool condition215 = value550 < value526;
            float value572 = condition215 ? value524 : value548;
            float value573 = condition215 ? value548 : value524;
            float value574 = condition215 ? value526 : value550;
            float value575 = condition215 ? value550 : value526;
            float value576 = condition215 ? value528 : value552;
            float value577 = condition215 ? value552 : value528;
            bool condition216 = value539 < value557;
            float value578 = condition216 ? value555 : value537;
            float value579 = condition216 ? value537 : value555;
            float value580 = condition216 ? value557 : value539;
            float value581 = condition216 ? value539 : value557;
            float value582 = condition216 ? value559 : value541;
            float value583 = condition216 ? value541 : value559;
            bool condition217 = value575 < value556;
            float value584 = condition217 ? value554 : value573;
            float value585 = condition217 ? value573 : value554;
            float value586 = condition217 ? value556 : value575;
            float value587 = condition217 ? value575 : value556;
            float value588 = condition217 ? value558 : value577;
            float value589 = condition217 ? value577 : value558;
            bool condition218 = value574 < value544;
            float value590 = condition218 ? value542 : value572;
            float value591 = condition218 ? value572 : value542;
            float value592 = condition218 ? value544 : value574;
            float value593 = condition218 ? value574 : value544;
            float value594 = condition218 ? value546 : value576;
            float value595 = condition218 ? value576 : value546;
            bool condition219 = value569 < value580;
            float value596 = condition219 ? value578 : value567;
            float value597 = condition219 ? value567 : value578;
            float value598 = condition219 ? value580 : value569;
            float value599 = condition219 ? value569 : value580;
            float value600 = condition219 ? value582 : value571;
            float value601 = condition219 ? value571 : value582;
            bool condition220 = value587 < value563;
            float value602 = condition220 ? value561 : value585;
            float value603 = condition220 ? value585 : value561;
            float value604 = condition220 ? value563 : value587;
            float value605 = condition220 ? value587 : value563;
            float value606 = condition220 ? value565 : value589;
            float value607 = condition220 ? value589 : value565;
            bool condition221 = value593 < value562;
            float value608 = condition221 ? value560 : value591;
            float value609 = condition221 ? value591 : value560;
            float value610 = condition221 ? value562 : value593;
            float value611 = condition221 ? value593 : value562;
            float value612 = condition221 ? value564 : value595;
            float value613 = condition221 ? value595 : value564;
            bool condition222 = value568 < value586;
            float value614 = condition222 ? value584 : value566;
            float value615 = condition222 ? value566 : value584;
            float value616 = condition222 ? value586 : value568;
            float value617 = condition222 ? value568 : value586;
            float value618 = condition222 ? value588 : value570;
            float value619 = condition222 ? value570 : value588;
            bool condition223 = value605 < value599;
            float value620 = condition223 ? value597 : value603;
            float value621 = condition223 ? value603 : value597;
            float value622 = condition223 ? value599 : value605;
            float value623 = condition223 ? value605 : value599;
            float value624 = condition223 ? value601 : value607;
            float value625 = condition223 ? value607 : value601;
            bool condition224 = value598 < value604;
            float value626 = condition224 ? value602 : value596;
            float value627 = condition224 ? value596 : value602;
            float value628 = condition224 ? value604 : value598;
            float value629 = condition224 ? value598 : value604;
            float value630 = condition224 ? value606 : value600;
            float value631 = condition224 ? value600 : value606;
            bool condition225 = value617 < value611;
            float value632 = condition225 ? value609 : value615;
            float value633 = condition225 ? value615 : value609;
            float value634 = condition225 ? value611 : value617;
            float value635 = condition225 ? value617 : value611;
            float value636 = condition225 ? value613 : value619;
            float value637 = condition225 ? value619 : value613;
            bool condition226 = value610 < value616;
            float value638 = condition226 ? value614 : value608;
            float value639 = condition226 ? value608 : value614;
            float value640 = condition226 ? value616 : value610;
            float value641 = condition226 ? value610 : value616;
            float value642 = condition226 ? value618 : value612;
            float value643 = condition226 ? value612 : value618;
            bool condition227 = value629 < value622;
            float value644 = condition227 ? value620 : value627;
            float value645 = condition227 ? value627 : value620;
            float value646 = condition227 ? value622 : value629;
            float value647 = condition227 ? value629 : value622;
            float value648 = condition227 ? value624 : value631;
            float value649 = condition227 ? value631 : value624;
            bool condition228 = value628 < value635;
            float value650 = condition228 ? value633 : value626;
            float value651 = condition228 ? value626 : value633;
            float value652 = condition228 ? value635 : value628;
            float value653 = condition228 ? value628 : value635;
            float value654 = condition228 ? value637 : value630;
            float value655 = condition228 ? value630 : value637;
            bool condition229 = value641 < value634;
            float value656 = condition229 ? value632 : value639;
            float value657 = condition229 ? value639 : value632;
            float value658 = condition229 ? value634 : value641;
            float value659 = condition229 ? value641 : value634;
            float value660 = condition229 ? value636 : value643;
            float value661 = condition229 ? value643 : value636;
            bool condition230 = value653 < value646;
            float value662 = condition230 ? value644 : value651;
            float value663 = condition230 ? value651 : value644;
            float value664 = condition230 ? value646 : value653;
            float value665 = condition230 ? value653 : value646;
            float value666 = condition230 ? value648 : value655;
            float value667 = condition230 ? value655 : value648;
            bool condition231 = value659 < value652;
            float value668 = condition231 ? value650 : value657;
            float value669 = condition231 ? value657 : value650;
            float value670 = condition231 ? value652 : value659;
            float value671 = condition231 ? value659 : value652;
            float value672 = condition231 ? value654 : value661;
            float value673 = condition231 ? value661 : value654;
            int value674 = int(g_triangleOffsets[4]) - int(g_triangleOffsets[3]);
            float value681, value684, value687, value690, value693, value696, value699, value702, value705, value708,
                value680, value682, value683, value685, value686, value688, value689, value691, value692, value694,
                value695, value697, value698, value700, value701, value703, value704, value706, value707, value709;
            int index102;

            if (value674 != 0)
            {
                uint words48 = g_localizedShotPosSRV[3].words[0];
                uint words49 = g_localizedShotPosSRV[3].words[1];
                uint words50 = g_localizedShotPosSRV[3].words[2];
                float3 direction7 = normalize(mul(direction, (float3x3)g_partModelInv[3]));
                float3 direction8 = normalize(rcp(direction7));
                uint value675 = g_triangleOffsets[3] << 1u;
                int value676 = value674 + int(value675) - 1;
                uint words51 = g_allBvhs[value675].words[3];
                uint words52 = g_allBvhs[value675].words[7];
                float product54 = direction8.x * (asfloat(g_allBvhs[value675].words[0]) - asfloat(words48));
                float product55 = direction8.y * (asfloat(g_allBvhs[value675].words[1]) - asfloat(words49));
                float product56 = direction8.z * (asfloat(g_allBvhs[value675].words[2]) - asfloat(words50));
                float product57 = direction8.x * (asfloat(g_allBvhs[value675].words[4]) - asfloat(words48));
                float product58 = direction8.y * (asfloat(g_allBvhs[value675].words[5]) - asfloat(words49));
                float product59 = direction8.z * (asfloat(g_allBvhs[value675].words[6]) - asfloat(words50));
                float value677 = min(product54, product57);
                float value678 = min(max(product56, product59),
                    min(max(product55, product58), max(product54, product57)));
                uint index103, index104, index105;

                if (value678 >= max(min(product56, product59), max(min(product55, product58), value677))
                    && 0.0 < value678)
                {
                    if (value675 >= uint(value676))
                    {
                        uint value679 = words51 + g_triangleOffsets[3];
                        uint words53 = g_allTriangles[value679].words[0];
                        uint words54 = g_allTriangles[value679].words[1];
                        uint words55 = g_allTriangles[value679].words[2];
                        float sum93 = asfloat(g_allTriangles[value679].words[4]) - asfloat(words54);
                        float sum94 = asfloat(g_allTriangles[value679].words[5]) - asfloat(words55);
                        float sum95 = asfloat(g_allTriangles[value679].words[3]) - asfloat(words53);
                        float sum96 = asfloat(g_allTriangles[value679].words[6]) - asfloat(words53);
                        float sum97 = asfloat(g_allTriangles[value679].words[7]) - asfloat(words54);
                        float sum98 = asfloat(g_allTriangles[value679].words[8]) - asfloat(words55);
                        float sum99 = direction7.y * sum98 - direction7.z * sum97;
                        float sum100 = direction7.z * sum96 - direction7.x * sum98;
                        float sum101 = direction7.x * sum97 - direction7.y * sum96;
                        float dotProduct15 = dot(float3(sum95, sum93, sum94), float3(sum99, sum100, sum101));
                        bool condition232 = abs(dotProduct15) >= 0.00001;
                        float ratio6 = rcp(dotProduct15);
                        float sum102 = asfloat(words50) - asfloat(words55);
                        float sum103 = asfloat(words48) - asfloat(words53);
                        float sum104 = asfloat(words49) - asfloat(words54);
                        float dotProduct16 = dot(float3(sum103, sum104, sum102), float3(sum99, sum100, sum101));
                        float product60 = ratio6 * dotProduct16;
                        bool condition233 = product60 < 0.00001;
                        float sum105 = sum104 * sum94 - sum93 * sum102;
                        float sum106 = sum102 * sum95 - sum94 * sum103;
                        float sum107 = sum103 * sum93 - sum95 * sum104;
                        float product61 = ratio6 * dot(direction7, float3(sum105, sum106, sum107));
                        float product62 = ratio6 * dot(float3(sum96, sum97, sum98), float3(sum105, sum106, sum107));
                        bool condition234 = 1.0 < product60 || condition233 || 1.0 < dotProduct16 * ratio6 + product61
                            || product61 < 0.00001;
                        bool condition235 = condition232 ? (condition234 ? false : 0.00001 < product62) : false;

                        index102 = condition235 ? 1 : 0;
                        index103 = 0u;
                        value681 = condition235 ? (condition232 ? (condition234 ? 3.40282e+38 : product62)
                            : 3.40282e+38) : 3.40282e+38;
                        index104 = value675;
                        index105 = 0u;
                        value680 = condition235 ? float(int(g_allTriangles[value679].words[12])) + 0.5 : 3.40282e+38;
                        value682 = condition235 ? abs(dot(float3(asfloat(g_allTriangles[value679].words[9]),
                            asfloat(g_allTriangles[value679].words[10]), asfloat(g_allTriangles[value679].words[11])),
                            -direction7)) : 3.40282e+38;
                    }
                    else
                    {
                        index102 = 0;
                        index103 = 2u;
                        value681 = 3.40282e+38;
                        index104 = value675 + words51;
                        index105 = value675 + words52;
                        value680 = 3.40282e+38;
                        value682 = 3.40282e+38;
                    }
                }
                else
                {
                    index102 = 0;
                    index103 = 0u;
                    value681 = 3.40282e+38;
                    index104 = value675;
                    index105 = 0u;
                    value680 = 3.40282e+38;
                    value682 = 3.40282e+38;
                }

                value684 = 3.40282e+38;
                value687 = 3.40282e+38;
                value690 = 3.40282e+38;
                value693 = 3.40282e+38;
                value696 = 3.40282e+38;
                value699 = 3.40282e+38;
                value702 = 3.40282e+38;
                value705 = 3.40282e+38;
                value708 = 3.40282e+38;

                uint index106 = 0u;
                uint index107 = 0u;
                uint index108 = 0u;
                uint index109 = 0u;
                uint index110 = 0u;
                uint index111 = 0u;
                uint index112 = 0u;
                uint index113 = 0u;
                uint index114 = 0u;
                uint index115 = 0u;
                uint index116 = 0u;
                uint index117 = 0u;
                uint index118 = 0u;
                uint index119 = 0u;
                uint index120 = 0u;
                uint index121 = 0u;
                uint index122 = 0u;
                uint index123 = 0u;
                uint index124 = 0u;
                uint index125 = 0u;
                uint index126 = 0u;
                uint index127 = 0u;
                uint index128 = 0u;
                uint index129 = 0u;
                uint index130 = 0u;
                uint index131 = 0u;
                uint index132 = 0u;
                uint index133 = 0u;
                uint index134 = 0u;
                uint index135 = 0u;

                value683 = 3.40282e+38;
                value685 = 3.40282e+38;
                value686 = 3.40282e+38;
                value688 = 3.40282e+38;
                value689 = 3.40282e+38;
                value691 = 3.40282e+38;
                value692 = 3.40282e+38;
                value694 = 3.40282e+38;
                value695 = 3.40282e+38;
                value697 = 3.40282e+38;
                value698 = 3.40282e+38;
                value700 = 3.40282e+38;
                value701 = 3.40282e+38;
                value703 = 3.40282e+38;
                value704 = 3.40282e+38;
                value706 = 3.40282e+38;
                value707 = 3.40282e+38;
                value709 = 3.40282e+38;

                [loop]
                while (0u < index103)
                {
                    uint value710 = index103 + 0xffffffffu;
                    bool condition236 = value710 == 30u;
                    bool condition237 = value710 == 29u;
                    bool condition238 = value710 == 28u;
                    uint value711 = condition238 ? index132 : condition237 ? index133 : condition236 ? index134
                        : index135;
                    bool condition239 = value710 == 27u;
                    bool condition240 = value710 == 26u;
                    bool condition241 = value710 == 25u;
                    bool condition242 = value710 == 24u;
                    bool condition243 = value710 == 23u;
                    bool condition244 = value710 == 22u;
                    bool condition245 = value710 == 21u;
                    uint value712 = condition245 ? index125 : condition244 ? index126 : condition243 ? index127
                        : condition242 ? index128 : condition241 ? index129 : condition240 ? index130 : condition239
                        ? index131 : value711;
                    bool condition246 = value710 == 20u;
                    bool condition247 = value710 == 19u;
                    bool condition248 = value710 == 18u;
                    bool condition249 = value710 == 17u;
                    bool condition250 = value710 == 16u;
                    bool condition251 = value710 == 15u;
                    bool condition252 = value710 == 14u;
                    uint value713 = condition252 ? index118 : condition251 ? index119 : condition250 ? index120
                        : condition249 ? index121 : condition248 ? index122 : condition247 ? index123 : condition246
                        ? index124 : value712;
                    bool condition253 = value710 == 13u;
                    bool condition254 = value710 == 12u;
                    bool condition255 = value710 == 11u;
                    bool condition256 = value710 == 10u;
                    bool condition257 = value710 == 9u;
                    bool condition258 = value710 == 8u;
                    bool condition259 = value710 == 7u;
                    uint value714 = condition259 ? index111 : condition258 ? index112 : condition257 ? index113
                        : condition256 ? index114 : condition255 ? index115 : condition254 ? index116 : condition253
                        ? index117 : value713;
                    bool condition260 = value710 == 6u;
                    bool condition261 = value710 == 5u;
                    bool condition262 = value710 == 4u;
                    bool condition263 = value710 == 3u;
                    bool condition264 = value710 == 2u;
                    bool condition265 = value710 == 1u;
                    bool condition266 = value710 == 0u;
                    uint value715 = condition266 ? index104 : condition265 ? index105 : condition264 ? index106
                        : condition263 ? index107 : condition262 ? index108 : condition261 ? index109 : condition260
                        ? index110 : value714;
                    uint words56 = g_allBvhs[value715].words[3];
                    uint words57 = g_allBvhs[value715].words[7];
                    float product63 = direction8.x * (asfloat(g_allBvhs[value715].words[0]) - asfloat(words48));
                    float product64 = direction8.y * (asfloat(g_allBvhs[value715].words[1]) - asfloat(words49));
                    float product65 = direction8.z * (asfloat(g_allBvhs[value715].words[2]) - asfloat(words50));
                    float product66 = direction8.x * (asfloat(g_allBvhs[value715].words[4]) - asfloat(words48));
                    float product67 = direction8.y * (asfloat(g_allBvhs[value715].words[5]) - asfloat(words49));
                    float product68 = direction8.z * (asfloat(g_allBvhs[value715].words[6]) - asfloat(words50));
                    float value716 = min(product63, product66);
                    float value717 = min(max(product65, product68),
                        min(max(product64, product67), max(product63, product66)));

                    if (value717 >= max(min(product65, product68), max(min(product64, product67), value716))
                        && 0.0 < value717)
                    {
                        if (value715 >= uint(value676))
                        {
                            uint value718 = words56 + g_triangleOffsets[3];
                            uint words58 = g_allTriangles[value718].words[0];
                            uint words59 = g_allTriangles[value718].words[1];
                            uint words60 = g_allTriangles[value718].words[2];
                            uint words61 = g_allTriangles[value718].words[9];
                            uint words62 = g_allTriangles[value718].words[10];
                            uint words63 = g_allTriangles[value718].words[11];
                            float sum108 = asfloat(g_allTriangles[value718].words[4]) - asfloat(words59);
                            float sum109 = asfloat(g_allTriangles[value718].words[5]) - asfloat(words60);
                            float sum110 = asfloat(g_allTriangles[value718].words[3]) - asfloat(words58);
                            float sum111 = asfloat(g_allTriangles[value718].words[6]) - asfloat(words58);
                            float sum112 = asfloat(g_allTriangles[value718].words[7]) - asfloat(words59);
                            float sum113 = asfloat(g_allTriangles[value718].words[8]) - asfloat(words60);
                            float sum114 = direction7.y * sum113 - direction7.z * sum112;
                            float sum115 = direction7.z * sum111 - direction7.x * sum113;
                            float sum116 = direction7.x * sum112 - direction7.y * sum111;
                            float dotProduct17 = dot(float3(sum110, sum108, sum109), float3(sum114, sum115, sum116));
                            bool condition267 = abs(dotProduct17) >= 0.00001;
                            float ratio7 = rcp(dotProduct17);
                            float sum117 = asfloat(words50) - asfloat(words60);
                            float sum118 = asfloat(words48) - asfloat(words58);
                            float sum119 = asfloat(words49) - asfloat(words59);
                            float dotProduct18 = dot(float3(sum118, sum119, sum117), float3(sum114, sum115, sum116));
                            float product69 = ratio7 * dotProduct18;
                            bool condition268 = product69 < 0.00001;
                            float sum120 = sum119 * sum109 - sum108 * sum117;
                            float sum121 = sum117 * sum110 - sum109 * sum118;
                            float sum122 = sum118 * sum108 - sum110 * sum119;
                            float product70 = ratio7 * dot(direction7, float3(sum120, sum121, sum122));
                            float product71 = ratio7
                                * dot(float3(sum111, sum112, sum113), float3(sum120, sum121, sum122));
                            bool condition269 = 1.0 < product69 || condition268 || 1.0 < dotProduct18 * ratio7
                                + product70 || product70 < 0.00001;
                            float value719 = condition267 ? (condition269 ? 3.40282e+38 : product71) : 3.40282e+38;

                            if (condition267 ? (condition269 ? false : 0.00001 < product71) : false)
                            {
                                float dotProduct19 = dot(float3(asfloat(words61), asfloat(words62), asfloat(words63)),
                                    -direction7);
                                int value720 = index102 + 1;
                                float sum123 = float(int(g_allTriangles[value718].words[12])) + 0.5;
                                bool condition270 = index102 == 0;

                                value680 = condition270 ? sum123 : value680;

                                bool condition271 = index102 == 1;

                                value683 = condition271 ? sum123 : value683;

                                bool condition272 = index102 == 2;

                                value686 = condition272 ? sum123 : value686;

                                bool condition273 = index102 == 3;

                                value689 = condition273 ? sum123 : value689;

                                bool condition274 = index102 == 4;

                                value692 = condition274 ? sum123 : value692;

                                bool condition275 = index102 == 5;

                                value695 = condition275 ? sum123 : value695;

                                bool condition276 = index102 == 6;

                                value698 = condition276 ? sum123 : value698;

                                bool condition277 = index102 == 7;

                                value701 = condition277 ? sum123 : value701;

                                bool condition278 = index102 == 8;

                                value704 = condition278 ? sum123 : value704;

                                bool condition279 = index102 == 9;

                                value707 = condition279 ? sum123 : value707;
                                value681 = condition270 ? value719 : value681;
                                value684 = condition271 ? value719 : value684;
                                value687 = condition272 ? value719 : value687;
                                value690 = condition273 ? value719 : value690;
                                value693 = condition274 ? value719 : value693;
                                value696 = condition275 ? value719 : value696;
                                value699 = condition276 ? value719 : value699;
                                value702 = condition277 ? value719 : value702;
                                value705 = condition278 ? value719 : value705;
                                value708 = condition279 ? value719 : value708;
                                value682 = condition270 ? abs(dotProduct19) : value682;
                                value685 = condition271 ? abs(dotProduct19) : value685;
                                value688 = condition272 ? abs(dotProduct19) : value688;
                                value691 = condition273 ? abs(dotProduct19) : value691;
                                value694 = condition274 ? abs(dotProduct19) : value694;
                                value697 = condition275 ? abs(dotProduct19) : value697;
                                value700 = condition276 ? abs(dotProduct19) : value700;
                                value703 = condition277 ? abs(dotProduct19) : value703;
                                value706 = condition278 ? abs(dotProduct19) : value706;
                                value709 = condition279 ? abs(dotProduct19) : value709;

                                if (value720 == 10)
                                {
                                    index102 = 10;
                                    break;
                                }

                                index102 = value720;
                            }

                            index103 = value710;
                        }
                        else if (value710 < 31u)
                        {
                            uint value721 = value675 + words56;
                            uint value722 = value675 + words57;

                            index104 = index103 == 0u ? value722 : condition266 ? value721 : index104;
                            index105 = index103 == 1u ? value722 : condition265 ? value721 : index105;
                            index106 = index103 == 2u ? value722 : condition264 ? value721 : index106;
                            index107 = index103 == 3u ? value722 : condition263 ? value721 : index107;
                            index108 = index103 == 4u ? value722 : condition262 ? value721 : index108;
                            index109 = index103 == 5u ? value722 : condition261 ? value721 : index109;
                            index110 = index103 == 6u ? value722 : condition260 ? value721 : index110;
                            index111 = index103 == 7u ? value722 : condition259 ? value721 : index111;
                            index112 = index103 == 8u ? value722 : condition258 ? value721 : index112;
                            index113 = index103 == 9u ? value722 : condition257 ? value721 : index113;
                            index114 = index103 == 10u ? value722 : condition256 ? value721 : index114;
                            index115 = index103 == 11u ? value722 : condition255 ? value721 : index115;
                            index116 = index103 == 12u ? value722 : condition254 ? value721 : index116;
                            index117 = index103 == 13u ? value722 : condition253 ? value721 : index117;
                            index118 = index103 == 14u ? value722 : condition252 ? value721 : index118;
                            index119 = index103 == 15u ? value722 : condition251 ? value721 : index119;
                            index120 = index103 == 16u ? value722 : condition250 ? value721 : index120;
                            index121 = index103 == 17u ? value722 : condition249 ? value721 : index121;
                            index122 = index103 == 18u ? value722 : condition248 ? value721 : index122;
                            index123 = index103 == 19u ? value722 : condition247 ? value721 : index123;
                            index124 = index103 == 20u ? value722 : condition246 ? value721 : index124;
                            index125 = index103 == 21u ? value722 : condition245 ? value721 : index125;
                            index126 = index103 == 22u ? value722 : condition244 ? value721 : index126;
                            index127 = index103 == 23u ? value722 : condition243 ? value721 : index127;
                            index128 = index103 == 24u ? value722 : condition242 ? value721 : index128;
                            index129 = index103 == 25u ? value722 : condition241 ? value721 : index129;
                            index130 = index103 == 26u ? value722 : condition240 ? value721 : index130;
                            index131 = index103 == 27u ? value722 : condition239 ? value721 : index131;
                            index132 = index103 == 28u ? value722 : condition238 ? value721 : index132;
                            index133 = index103 == 29u ? value722 : condition237 ? value721 : index133;
                            index134 = index103 == 30u ? value722 : condition236 ? value721 : index134;
                            index135 = index103 == 31u ? value722 : value710 == 31u ? value721 : index135;
                            index103 += 1u;
                        }
                        else
                        {
                            break;
                            index103 = 0u;
                            index104 = 0u;
                            index105 = 0u;
                            index106 = 0u;
                            index107 = 0u;
                            index108 = 0u;
                            index109 = 0u;
                            index110 = 0u;
                            index111 = 0u;
                            index112 = 0u;
                            index113 = 0u;
                            index114 = 0u;
                            index115 = 0u;
                            index116 = 0u;
                            index117 = 0u;
                            index118 = 0u;
                            index119 = 0u;
                            index120 = 0u;
                            index121 = 0u;
                            index122 = 0u;
                            index123 = 0u;
                            index124 = 0u;
                            index125 = 0u;
                            index126 = 0u;
                            index127 = 0u;
                            index128 = 0u;
                            index129 = 0u;
                            index130 = 0u;
                            index131 = 0u;
                            index132 = 0u;
                            index133 = 0u;
                            index134 = 0u;
                            index135 = 0u;
                        }
                    }
                    else
                    {
                        index103 = value710;
                    }
                }
            }
            else
            {
                index102 = 0;
                value681 = 3.40282e+38;
                value684 = 3.40282e+38;
                value687 = 3.40282e+38;
                value690 = 3.40282e+38;
                value693 = 3.40282e+38;
                value696 = 3.40282e+38;
                value699 = 3.40282e+38;
                value702 = 3.40282e+38;
                value705 = 3.40282e+38;
                value708 = 3.40282e+38;
                value680 = 3.40282e+38;
                value682 = 3.40282e+38;
                value683 = 3.40282e+38;
                value685 = 3.40282e+38;
                value686 = 3.40282e+38;
                value688 = 3.40282e+38;
                value689 = 3.40282e+38;
                value691 = 3.40282e+38;
                value692 = 3.40282e+38;
                value694 = 3.40282e+38;
                value695 = 3.40282e+38;
                value697 = 3.40282e+38;
                value698 = 3.40282e+38;
                value700 = 3.40282e+38;
                value701 = 3.40282e+38;
                value703 = 3.40282e+38;
                value704 = 3.40282e+38;
                value706 = 3.40282e+38;
                value707 = 3.40282e+38;
                value709 = 3.40282e+38;
            }

            bool condition280 = value705 < value681;
            float value723 = condition280 ? value680 : value704;
            float value724 = condition280 ? value704 : value680;
            float value725 = condition280 ? value681 : value705;
            float value726 = condition280 ? value705 : value681;
            float value727 = condition280 ? value682 : value706;
            float value728 = condition280 ? value706 : value682;
            bool condition281 = value708 < value684;
            float value729 = condition281 ? value683 : value707;
            float value730 = condition281 ? value707 : value683;
            float value731 = condition281 ? value684 : value708;
            float value732 = condition281 ? value708 : value684;
            float value733 = condition281 ? value685 : value709;
            float value734 = condition281 ? value709 : value685;
            bool condition282 = value702 < value687;
            float value735 = condition282 ? value686 : value701;
            float value736 = condition282 ? value701 : value686;
            float value737 = condition282 ? value687 : value702;
            float value738 = condition282 ? value702 : value687;
            float value739 = condition282 ? value688 : value703;
            float value740 = condition282 ? value703 : value688;
            bool condition283 = value696 < value690;
            float value741 = condition283 ? value689 : value695;
            float value742 = condition283 ? value695 : value689;
            float value743 = condition283 ? value690 : value696;
            float value744 = condition283 ? value696 : value690;
            float value745 = condition283 ? value691 : value697;
            float value746 = condition283 ? value697 : value691;
            bool condition284 = value699 < value693;
            float value747 = condition284 ? value692 : value698;
            float value748 = condition284 ? value698 : value692;
            float value749 = condition284 ? value693 : value699;
            float value750 = condition284 ? value699 : value693;
            float value751 = condition284 ? value694 : value700;
            float value752 = condition284 ? value700 : value694;
            bool condition285 = value738 < value726;
            float value753 = condition285 ? value724 : value736;
            float value754 = condition285 ? value736 : value724;
            float value755 = condition285 ? value726 : value738;
            float value756 = condition285 ? value738 : value726;
            float value757 = condition285 ? value728 : value740;
            float value758 = condition285 ? value740 : value728;
            bool condition286 = value750 < value732;
            float value759 = condition286 ? value730 : value748;
            float value760 = condition286 ? value748 : value730;
            float value761 = condition286 ? value732 : value750;
            float value762 = condition286 ? value750 : value732;
            float value763 = condition286 ? value734 : value752;
            float value764 = condition286 ? value752 : value734;
            bool condition287 = value725 < value743;
            float value765 = condition287 ? value741 : value723;
            float value766 = condition287 ? value723 : value741;
            float value767 = condition287 ? value743 : value725;
            float value768 = condition287 ? value725 : value743;
            float value769 = condition287 ? value745 : value727;
            float value770 = condition287 ? value727 : value745;
            bool condition288 = value731 < value737;
            float value771 = condition288 ? value735 : value729;
            float value772 = condition288 ? value729 : value735;
            float value773 = condition288 ? value737 : value731;
            float value774 = condition288 ? value731 : value737;
            float value775 = condition288 ? value739 : value733;
            float value776 = condition288 ? value733 : value739;
            bool condition289 = value744 < value756;
            float value777 = condition289 ? value754 : value742;
            float value778 = condition289 ? value742 : value754;
            float value779 = condition289 ? value756 : value744;
            float value780 = condition289 ? value744 : value756;
            float value781 = condition289 ? value758 : value746;
            float value782 = condition289 ? value746 : value758;
            bool condition290 = value761 < value755;
            float value783 = condition290 ? value753 : value759;
            float value784 = condition290 ? value759 : value753;
            float value785 = condition290 ? value755 : value761;
            float value786 = condition290 ? value761 : value755;
            float value787 = condition290 ? value757 : value763;
            float value788 = condition290 ? value763 : value757;
            bool condition291 = value774 < value768;
            float value789 = condition291 ? value766 : value772;
            float value790 = condition291 ? value772 : value766;
            float value791 = condition291 ? value768 : value774;
            float value792 = condition291 ? value774 : value768;
            float value793 = condition291 ? value770 : value776;
            float value794 = condition291 ? value776 : value770;
            bool condition292 = value773 < value749;
            float value795 = condition292 ? value747 : value771;
            float value796 = condition292 ? value771 : value747;
            float value797 = condition292 ? value749 : value773;
            float value798 = condition292 ? value773 : value749;
            float value799 = condition292 ? value751 : value775;
            float value800 = condition292 ? value775 : value751;
            bool condition293 = value762 < value780;
            float value801 = condition293 ? value778 : value760;
            float value802 = condition293 ? value760 : value778;
            float value803 = condition293 ? value780 : value762;
            float value804 = condition293 ? value762 : value780;
            float value805 = condition293 ? value782 : value764;
            float value806 = condition293 ? value764 : value782;
            bool condition294 = value798 < value779;
            float value807 = condition294 ? value777 : value796;
            float value808 = condition294 ? value796 : value777;
            float value809 = condition294 ? value779 : value798;
            float value810 = condition294 ? value798 : value779;
            float value811 = condition294 ? value781 : value800;
            float value812 = condition294 ? value800 : value781;
            bool condition295 = value797 < value767;
            float value813 = condition295 ? value765 : value795;
            float value814 = condition295 ? value795 : value765;
            float value815 = condition295 ? value767 : value797;
            float value816 = condition295 ? value797 : value767;
            float value817 = condition295 ? value769 : value799;
            float value818 = condition295 ? value799 : value769;
            bool condition296 = value792 < value803;
            float value819 = condition296 ? value801 : value790;
            float value820 = condition296 ? value790 : value801;
            float value821 = condition296 ? value803 : value792;
            float value822 = condition296 ? value792 : value803;
            float value823 = condition296 ? value805 : value794;
            float value824 = condition296 ? value794 : value805;
            bool condition297 = value810 < value786;
            float value825 = condition297 ? value784 : value808;
            float value826 = condition297 ? value808 : value784;
            float value827 = condition297 ? value786 : value810;
            float value828 = condition297 ? value810 : value786;
            float value829 = condition297 ? value788 : value812;
            float value830 = condition297 ? value812 : value788;
            bool condition298 = value816 < value785;
            float value831 = condition298 ? value783 : value814;
            float value832 = condition298 ? value814 : value783;
            float value833 = condition298 ? value785 : value816;
            float value834 = condition298 ? value816 : value785;
            float value835 = condition298 ? value787 : value818;
            float value836 = condition298 ? value818 : value787;
            bool condition299 = value791 < value809;
            float value837 = condition299 ? value807 : value789;
            float value838 = condition299 ? value789 : value807;
            float value839 = condition299 ? value809 : value791;
            float value840 = condition299 ? value791 : value809;
            float value841 = condition299 ? value811 : value793;
            float value842 = condition299 ? value793 : value811;
            bool condition300 = value828 < value822;
            float value843 = condition300 ? value820 : value826;
            float value844 = condition300 ? value826 : value820;
            float value845 = condition300 ? value822 : value828;
            float value846 = condition300 ? value828 : value822;
            float value847 = condition300 ? value824 : value830;
            float value848 = condition300 ? value830 : value824;
            bool condition301 = value821 < value827;
            float value849 = condition301 ? value825 : value819;
            float value850 = condition301 ? value819 : value825;
            float value851 = condition301 ? value827 : value821;
            float value852 = condition301 ? value821 : value827;
            float value853 = condition301 ? value829 : value823;
            float value854 = condition301 ? value823 : value829;
            bool condition302 = value840 < value834;
            float value855 = condition302 ? value832 : value838;
            float value856 = condition302 ? value838 : value832;
            float value857 = condition302 ? value834 : value840;
            float value858 = condition302 ? value840 : value834;
            float value859 = condition302 ? value836 : value842;
            float value860 = condition302 ? value842 : value836;
            bool condition303 = value833 < value839;
            float value861 = condition303 ? value837 : value831;
            float value862 = condition303 ? value831 : value837;
            float value863 = condition303 ? value839 : value833;
            float value864 = condition303 ? value833 : value839;
            float value865 = condition303 ? value841 : value835;
            float value866 = condition303 ? value835 : value841;
            bool condition304 = value852 < value845;
            float value867 = condition304 ? value843 : value850;
            float value868 = condition304 ? value850 : value843;
            float value869 = condition304 ? value845 : value852;
            float value870 = condition304 ? value852 : value845;
            float value871 = condition304 ? value847 : value854;
            float value872 = condition304 ? value854 : value847;
            bool condition305 = value851 < value858;
            float value873 = condition305 ? value856 : value849;
            float value874 = condition305 ? value849 : value856;
            float value875 = condition305 ? value858 : value851;
            float value876 = condition305 ? value851 : value858;
            float value877 = condition305 ? value860 : value853;
            float value878 = condition305 ? value853 : value860;
            bool condition306 = value864 < value857;
            float value879 = condition306 ? value855 : value862;
            float value880 = condition306 ? value862 : value855;
            float value881 = condition306 ? value857 : value864;
            float value882 = condition306 ? value864 : value857;
            float value883 = condition306 ? value859 : value866;
            float value884 = condition306 ? value866 : value859;
            bool condition307 = value876 < value869;
            float value885 = condition307 ? value867 : value874;
            float value886 = condition307 ? value874 : value867;
            float value887 = condition307 ? value869 : value876;
            float value888 = condition307 ? value876 : value869;
            float value889 = condition307 ? value871 : value878;
            float value890 = condition307 ? value878 : value871;
            bool condition308 = value882 < value875;
            float value891 = condition308 ? value873 : value880;
            float value892 = condition308 ? value880 : value873;
            float value893 = condition308 ? value875 : value882;
            float value894 = condition308 ? value882 : value875;
            float value895 = condition308 ? value877 : value884;
            float value896 = condition308 ? value884 : value877;

            if (!(0 < index102 || 0 < index68 || 0 < index34 || 0 < index))
            {
                g_armorMaskUAV[uint2(value, dispatchThreadID.y)] = 0u;
            }
            else
            {
                float value899 = 3.40282e+38;
                float value902 = 3.40282e+38;
                float value905 = 3.40282e+38;
                float value908 = 3.40282e+38;
                float value911 = 3.40282e+38;
                float value914 = 3.40282e+38;
                float value917 = 3.40282e+38;
                float value920 = 3.40282e+38;
                float value923 = 3.40282e+38;
                float value926 = 3.40282e+38;
                int index137 = 0;
                int index138 = 0;
                int index139 = 0;
                int index140 = 0;
                float value898 = 3.40282e+38;
                float value897 = 3.40282e+38;
                float value901 = 3.40282e+38;
                float value900 = 3.40282e+38;
                float value904 = 3.40282e+38;
                float value903 = 3.40282e+38;
                float value907 = 3.40282e+38;
                float value906 = 3.40282e+38;
                float value910 = 3.40282e+38;
                float value909 = 3.40282e+38;
                float value913 = 3.40282e+38;
                float value912 = 3.40282e+38;
                float value916 = 3.40282e+38;
                float value915 = 3.40282e+38;
                float value919 = 3.40282e+38;
                float value918 = 3.40282e+38;
                float value922 = 3.40282e+38;
                float value921 = 3.40282e+38;
                float value925 = 3.40282e+38;
                float value924 = 3.40282e+38;
                int index136;

                [loop]
                for (index136 = 0; index136 < 10; index136++)
                {
                    float value929 = 3.40282e+38;
                    int index141 = -1;
                    int index142 = 0;
                    float value928 = 3.40282e+38;
                    float value927 = 3.40282e+38;

                    [loop]
                    while (index142 < 4)
                    {
                        bool condition309 = index142 == 2;
                        int value930 = index142 * 10
                            + (index142 == 0 ? index137 : index142 == 1 ? index138 : condition309 ? index139
                            : index140);
                        bool condition310 = value930 == 48;
                        float value931 = condition310 ? value921 : value924;
                        bool condition311 = value930 == 47;
                        bool condition312 = value930 == 46;
                        bool condition313 = value930 == 45;
                        bool condition314 = value930 == 44;
                        bool condition315 = value930 == 43;
                        bool condition316 = value930 == 42;
                        bool condition317 = value930 == 41;
                        float value932 = condition317 ? value900 : condition316 ? value903 : condition315 ? value906
                            : condition314 ? value909 : condition313 ? value912 : condition312 ? value915
                            : condition311 ? value918 : value931;
                        bool condition318 = value930 == 40;
                        bool condition319 = value930 == 39;
                        bool condition320 = value930 == 38;
                        bool condition321 = value930 == 37;
                        bool condition322 = value930 == 36;
                        bool condition323 = value930 == 35;
                        bool condition324 = value930 == 34;
                        float value933 = condition324 ? value885 : condition323 ? value892 : condition322 ? value891
                            : condition321 ? value879 : condition320 ? value861 : condition319 ? value813
                            : condition318 ? value897 : value932;
                        bool condition325 = value930 == 33;
                        bool condition326 = value930 == 32;
                        bool condition327 = value930 == 31;
                        bool condition328 = value930 == 30;
                        bool condition329 = value930 == 29;
                        bool condition330 = value930 == 28;
                        bool condition331 = value930 == 27;
                        float value934 = condition331 ? value656 : condition330 ? value638 : condition329 ? value590
                            : condition328 ? value802 : condition327 ? value844 : condition326 ? value868
                            : condition325 ? value886 : value933;
                        bool condition332 = value930 == 26;
                        bool condition333 = value930 == 25;
                        bool condition334 = value930 == 24;
                        bool condition335 = value930 == 23;
                        bool condition336 = value930 == 22;
                        bool condition337 = value930 == 21;
                        bool condition338 = value930 == 20;
                        float value935 = condition338 ? value579 : condition337 ? value621 : condition336 ? value645
                            : condition335 ? value663 : condition334 ? value662 : condition333 ? value669
                            : condition332 ? value668 : value934;
                        bool condition339 = value930 == 19;
                        bool condition340 = value930 == 18;
                        bool condition341 = value930 == 17;
                        bool condition342 = value930 == 16;
                        bool condition343 = value930 == 15;
                        bool condition344 = value930 == 14;
                        bool condition345 = value930 == 13;
                        float value936 = condition345 ? value440 : condition344 ? value439 : condition343 ? value446
                            : condition342 ? value445 : condition341 ? value433 : condition340 ? value415
                            : condition339 ? value367 : value935;
                        bool condition346 = value930 == 12;
                        bool condition347 = value930 == 11;
                        bool condition348 = value930 == 10;
                        bool condition349 = value930 == 9;
                        bool condition350 = value930 == 8;
                        bool condition351 = value930 == 7;
                        bool condition352 = value930 == 6;
                        float value937 = condition352 ? value222 : condition351 ? value210 : condition350 ? value192
                            : condition349 ? value144 : condition348 ? value356 : condition347 ? value398
                            : condition346 ? value422 : value936;
                        bool condition353 = value930 == 5;
                        bool condition354 = value930 == 4;
                        bool condition355 = value930 == 3;
                        bool condition356 = value930 == 2;
                        bool condition357 = value930 == 1;
                        bool condition358 = value930 == 0;
                        float value938 = condition316 ? value904 : condition315 ? value907 : condition314 ? value910
                            : condition313 ? value913 : condition312 ? value916 : condition311 ? value919
                            : condition310 ? value922 : value925;
                        float value939 = condition323 ? value894 : condition322 ? value893 : condition321 ? value881
                            : condition320 ? value863 : condition319 ? value815 : condition318 ? value898
                            : condition317 ? value901 : value938;
                        float value940 = condition330 ? value640 : condition329 ? value592 : condition328 ? value804
                            : condition327 ? value846 : condition326 ? value870 : condition325 ? value888
                            : condition324 ? value887 : value939;
                        float value941 = condition337 ? value623 : condition336 ? value647 : condition335 ? value665
                            : condition334 ? value664 : condition333 ? value671 : condition332 ? value670
                            : condition331 ? value658 : value940;
                        float value942 = condition344 ? value441 : condition343 ? value448 : condition342 ? value447
                            : condition341 ? value435 : condition340 ? value417 : condition339 ? value369
                            : condition338 ? value581 : value941;
                        float value943 = condition351 ? value212 : condition350 ? value194 : condition349 ? value146
                            : condition348 ? value358 : condition347 ? value400 : condition346 ? value424
                            : condition345 ? value442 : value942;
                        float value944 = condition358 ? value135 : condition357 ? value177 : condition356 ? value201
                            : condition355 ? value219 : condition354 ? value218 : condition353 ? value225
                            : condition352 ? value224 : value943;
                        float value945 = condition310 ? value923 : value926;
                        float value946 = condition317 ? value902 : condition316 ? value905 : condition315 ? value908
                            : condition314 ? value911 : condition313 ? value914 : condition312 ? value917
                            : condition311 ? value920 : value945;
                        float value947 = condition324 ? value889 : condition323 ? value896 : condition322 ? value895
                            : condition321 ? value883 : condition320 ? value865 : condition319 ? value817
                            : condition318 ? value899 : value946;
                        float value948 = condition331 ? value660 : condition330 ? value642 : condition329 ? value594
                            : condition328 ? value806 : condition327 ? value848 : condition326 ? value872
                            : condition325 ? value890 : value947;
                        float value949 = condition338 ? value583 : condition337 ? value625 : condition336 ? value649
                            : condition335 ? value667 : condition334 ? value666 : condition333 ? value673
                            : condition332 ? value672 : value948;
                        float value950 = condition345 ? value444 : condition344 ? value443 : condition343 ? value450
                            : condition342 ? value449 : condition341 ? value437 : condition340 ? value419
                            : condition339 ? value371 : value949;
                        float value951 = condition352 ? value226 : condition351 ? value214 : condition350 ? value196
                            : condition349 ? value148 : condition348 ? value360 : condition347 ? value402
                            : condition346 ? value426 : value950;
                        bool condition359 = value944 < value928;

                        value929 = condition359 ? (condition358 ? value137 : condition357 ? value179 : condition356
                            ? value203 : condition355 ? value221 : condition354 ? value220 : condition353 ? value227
                            : value951) : value929;
                        index141 = condition359 ? index142 : index141;
                        index142 += 1;
                        value928 = condition359 ? value944 : value928;
                        value927 = condition359 ? (condition358 ? value133 : condition357 ? value175 : condition356
                            ? value199 : condition355 ? value217 : condition354 ? value216 : condition353 ? value223
                            : value937) : value927;
                    }

                    if (-1 < index141)
                    {
                        bool condition360 = index136 == -40;
                        bool condition361 = index136 == -39;
                        bool condition362 = index136 == -38;
                        bool condition363 = index136 == -37;
                        bool condition364 = index136 == -36;
                        bool condition365 = index136 == -35;
                        bool condition366 = index136 == -34;
                        bool condition367 = index136 == -33;
                        bool condition368 = index136 == -32;
                        bool condition369 = index136 == -31;
                        bool condition370 = index136 == -30;
                        bool condition371 = index136 == -29;
                        bool condition372 = index136 == -28;
                        bool condition373 = index136 == -27;
                        bool condition374 = index136 == -26;
                        bool condition375 = index136 == -25;
                        bool condition376 = index136 == -24;
                        bool condition377 = index136 == -23;
                        bool condition378 = index136 == -22;
                        bool condition379 = index136 == -21;
                        bool condition380 = index136 == -20;
                        bool condition381 = index136 == -19;
                        bool condition382 = index136 == -18;
                        bool condition383 = index136 == -17;
                        bool condition384 = index136 == -16;
                        bool condition385 = index136 == -15;
                        bool condition386 = index136 == -14;
                        bool condition387 = index136 == -13;
                        bool condition388 = index136 == -12;
                        bool condition389 = index136 == -11;
                        bool condition390 = index136 == -10;
                        bool condition391 = index136 == -9;
                        bool condition392 = index136 == -8;
                        bool condition393 = index136 == -7;
                        bool condition394 = index136 == -6;
                        bool condition395 = index136 == -5;
                        bool condition396 = index136 == -4;
                        bool condition397 = index136 == -3;
                        bool condition398 = index136 == -2;
                        bool condition399 = index136 == -1;
                        bool condition400 = index136 == 0;
                        bool condition401 = index136 == 1;
                        bool condition402 = index136 == 2;
                        bool condition403 = index136 == 3;
                        bool condition404 = index136 == 4;
                        bool condition405 = index136 == 5;
                        bool condition406 = index136 == 6;
                        bool condition407 = index136 == 7;
                        bool condition408 = index136 == 8;
                        bool condition409 = index136 == 9;
                        bool condition410 = index141 == 2;
                        bool condition411 = index141 == 1;
                        bool condition412 = index141 == 0;
                        int value952 = (condition412 ? index137 : condition411 ? index138 : condition410 ? index139
                            : index140) + 1;

                        value137 = condition360 ? value929 : value137;
                        value175 = condition361 ? value927 : value175;
                        value203 = condition362 ? value929 : value203;
                        value221 = condition363 ? value929 : value221;
                        value220 = condition364 ? value929 : value220;
                        value227 = condition365 ? value929 : value227;
                        value226 = condition366 ? value929 : value226;
                        value214 = condition367 ? value929 : value214;
                        value192 = condition368 ? value927 : value192;
                        value148 = condition369 ? value929 : value148;
                        value356 = condition370 ? value927 : value356;
                        value398 = condition371 ? value927 : value398;
                        value422 = condition372 ? value927 : value422;
                        value444 = condition373 ? value929 : value444;
                        value443 = condition374 ? value929 : value443;
                        value450 = condition375 ? value929 : value450;
                        value449 = condition376 ? value929 : value449;
                        value433 = condition377 ? value927 : value433;
                        value415 = condition378 ? value927 : value415;
                        value367 = condition379 ? value927 : value367;
                        value581 = condition380 ? value928 : value581;
                        value623 = condition381 ? value928 : value623;
                        value647 = condition382 ? value928 : value647;
                        value667 = condition383 ? value929 : value667;
                        value666 = condition384 ? value929 : value666;
                        value673 = condition385 ? value929 : value673;
                        value672 = condition386 ? value929 : value672;
                        value658 = condition387 ? value928 : value658;
                        value640 = condition388 ? value928 : value640;
                        value592 = condition389 ? value928 : value592;
                        value804 = condition390 ? value928 : value804;
                        value846 = condition391 ? value928 : value846;
                        value870 = condition392 ? value928 : value870;
                        value890 = condition393 ? value929 : value890;
                        value889 = condition394 ? value929 : value889;
                        value896 = condition395 ? value929 : value896;
                        value895 = condition396 ? value929 : value895;
                        value881 = condition397 ? value928 : value881;
                        value863 = condition398 ? value928 : value863;
                        value815 = condition399 ? value928 : value815;
                        value899 = condition400 ? value929 : value899;
                        value902 = condition401 ? value929 : value902;
                        value905 = condition402 ? value929 : value905;
                        value908 = condition403 ? value929 : value908;
                        value911 = condition404 ? value929 : value911;
                        value914 = condition405 ? value929 : value914;
                        value917 = condition406 ? value929 : value917;
                        value920 = condition407 ? value929 : value920;
                        value923 = condition408 ? value929 : value923;
                        value926 = condition409 ? value929 : value926;
                        index137 = condition412 ? value952 : index137;
                        index138 = condition411 ? value952 : index138;
                        index139 = condition410 ? value952 : index139;
                        index140 = index141 == 3 ? value952 : index140;
                        value135 = condition360 ? value928 : value135;
                        value133 = condition360 ? value927 : value133;
                        value146 = condition369 ? value928 : value146;
                        value144 = condition369 ? value927 : value144;
                        value360 = condition370 ? value929 : value360;
                        value358 = condition370 ? value928 : value358;
                        value371 = condition379 ? value929 : value371;
                        value369 = condition379 ? value928 : value369;
                        value579 = condition380 ? value927 : value579;
                        value583 = condition380 ? value929 : value583;
                        value590 = condition389 ? value927 : value590;
                        value594 = condition389 ? value929 : value594;
                        value802 = condition390 ? value927 : value802;
                        value806 = condition390 ? value929 : value806;
                        value813 = condition399 ? value927 : value813;
                        value817 = condition399 ? value929 : value817;
                        value179 = condition361 ? value929 : value179;
                        value177 = condition361 ? value928 : value177;
                        value196 = condition368 ? value929 : value196;
                        value194 = condition368 ? value928 : value194;
                        value402 = condition371 ? value929 : value402;
                        value400 = condition371 ? value928 : value400;
                        value419 = condition378 ? value929 : value419;
                        value417 = condition378 ? value928 : value417;
                        value621 = condition381 ? value927 : value621;
                        value625 = condition381 ? value929 : value625;
                        value638 = condition388 ? value927 : value638;
                        value642 = condition388 ? value929 : value642;
                        value844 = condition391 ? value927 : value844;
                        value848 = condition391 ? value929 : value848;
                        value861 = condition398 ? value927 : value861;
                        value865 = condition398 ? value929 : value865;
                        value201 = condition362 ? value928 : value201;
                        value199 = condition362 ? value927 : value199;
                        value212 = condition367 ? value928 : value212;
                        value210 = condition367 ? value927 : value210;
                        value426 = condition372 ? value929 : value426;
                        value424 = condition372 ? value928 : value424;
                        value437 = condition377 ? value929 : value437;
                        value435 = condition377 ? value928 : value435;
                        value645 = condition382 ? value927 : value645;
                        value649 = condition382 ? value929 : value649;
                        value656 = condition387 ? value927 : value656;
                        value660 = condition387 ? value929 : value660;
                        value868 = condition392 ? value927 : value868;
                        value872 = condition392 ? value929 : value872;
                        value879 = condition397 ? value927 : value879;
                        value883 = condition397 ? value929 : value883;
                        value219 = condition363 ? value928 : value219;
                        value217 = condition363 ? value927 : value217;
                        value218 = condition364 ? value928 : value218;
                        value216 = condition364 ? value927 : value216;
                        value225 = condition365 ? value928 : value225;
                        value223 = condition365 ? value927 : value223;
                        value224 = condition366 ? value928 : value224;
                        value222 = condition366 ? value927 : value222;
                        value442 = condition373 ? value928 : value442;
                        value440 = condition373 ? value927 : value440;
                        value441 = condition374 ? value928 : value441;
                        value439 = condition374 ? value927 : value439;
                        value448 = condition375 ? value928 : value448;
                        value446 = condition375 ? value927 : value446;
                        value447 = condition376 ? value928 : value447;
                        value445 = condition376 ? value927 : value445;
                        value665 = condition383 ? value928 : value665;
                        value663 = condition383 ? value927 : value663;
                        value664 = condition384 ? value928 : value664;
                        value662 = condition384 ? value927 : value662;
                        value671 = condition385 ? value928 : value671;
                        value669 = condition385 ? value927 : value669;
                        value670 = condition386 ? value928 : value670;
                        value668 = condition386 ? value927 : value668;
                        value888 = condition393 ? value928 : value888;
                        value886 = condition393 ? value927 : value886;
                        value887 = condition394 ? value928 : value887;
                        value885 = condition394 ? value927 : value885;
                        value894 = condition395 ? value928 : value894;
                        value892 = condition395 ? value927 : value892;
                        value893 = condition396 ? value928 : value893;
                        value891 = condition396 ? value927 : value891;
                        value898 = condition400 ? value928 : value898;
                        value897 = condition400 ? value927 : value897;
                        value901 = condition401 ? value928 : value901;
                        value900 = condition401 ? value927 : value900;
                        value904 = condition402 ? value928 : value904;
                        value903 = condition402 ? value927 : value903;
                        value907 = condition403 ? value928 : value907;
                        value906 = condition403 ? value927 : value906;
                        value910 = condition404 ? value928 : value910;
                        value909 = condition404 ? value927 : value909;
                        value913 = condition405 ? value928 : value913;
                        value912 = condition405 ? value927 : value912;
                        value916 = condition406 ? value928 : value916;
                        value915 = condition406 ? value927 : value915;
                        value919 = condition407 ? value928 : value919;
                        value918 = condition407 ? value927 : value918;
                        value922 = condition408 ? value928 : value922;
                        value921 = condition408 ? value927 : value921;
                        value925 = condition409 ? value928 : value925;
                        value924 = condition409 ? value927 : value924;
                    }
                    else
                    {
                        break;
                        value137 = 0.0;
                        value175 = 0.0;
                        value203 = 0.0;
                        value221 = 0.0;
                        value220 = 0.0;
                        value227 = 0.0;
                        value226 = 0.0;
                        value214 = 0.0;
                        value192 = 0.0;
                        value148 = 0.0;
                        value356 = 0.0;
                        value398 = 0.0;
                        value422 = 0.0;
                        value444 = 0.0;
                        value443 = 0.0;
                        value450 = 0.0;
                        value449 = 0.0;
                        value433 = 0.0;
                        value415 = 0.0;
                        value367 = 0.0;
                        value581 = 0.0;
                        value623 = 0.0;
                        value647 = 0.0;
                        value667 = 0.0;
                        value666 = 0.0;
                        value673 = 0.0;
                        value672 = 0.0;
                        value658 = 0.0;
                        value640 = 0.0;
                        value592 = 0.0;
                        value804 = 0.0;
                        value846 = 0.0;
                        value870 = 0.0;
                        value890 = 0.0;
                        value889 = 0.0;
                        value896 = 0.0;
                        value895 = 0.0;
                        value881 = 0.0;
                        value863 = 0.0;
                        value815 = 0.0;
                        value899 = 0.0;
                        value902 = 0.0;
                        value905 = 0.0;
                        value908 = 0.0;
                        value911 = 0.0;
                        value914 = 0.0;
                        value917 = 0.0;
                        value920 = 0.0;
                        value923 = 0.0;
                        value926 = 0.0;
                        index137 = 0;
                        index138 = 0;
                        index139 = 0;
                        index140 = 0;
                        value135 = 0.0;
                        value133 = 0.0;
                        value146 = 0.0;
                        value144 = 0.0;
                        value360 = 0.0;
                        value358 = 0.0;
                        value371 = 0.0;
                        value369 = 0.0;
                        value579 = 0.0;
                        value583 = 0.0;
                        value590 = 0.0;
                        value594 = 0.0;
                        value802 = 0.0;
                        value806 = 0.0;
                        value813 = 0.0;
                        value817 = 0.0;
                        value179 = 0.0;
                        value177 = 0.0;
                        value196 = 0.0;
                        value194 = 0.0;
                        value402 = 0.0;
                        value400 = 0.0;
                        value419 = 0.0;
                        value417 = 0.0;
                        value621 = 0.0;
                        value625 = 0.0;
                        value638 = 0.0;
                        value642 = 0.0;
                        value844 = 0.0;
                        value848 = 0.0;
                        value861 = 0.0;
                        value865 = 0.0;
                        value201 = 0.0;
                        value199 = 0.0;
                        value212 = 0.0;
                        value210 = 0.0;
                        value426 = 0.0;
                        value424 = 0.0;
                        value437 = 0.0;
                        value435 = 0.0;
                        value645 = 0.0;
                        value649 = 0.0;
                        value656 = 0.0;
                        value660 = 0.0;
                        value868 = 0.0;
                        value872 = 0.0;
                        value879 = 0.0;
                        value883 = 0.0;
                        value219 = 0.0;
                        value217 = 0.0;
                        value218 = 0.0;
                        value216 = 0.0;
                        value225 = 0.0;
                        value223 = 0.0;
                        value224 = 0.0;
                        value222 = 0.0;
                        value442 = 0.0;
                        value440 = 0.0;
                        value441 = 0.0;
                        value439 = 0.0;
                        value448 = 0.0;
                        value446 = 0.0;
                        value447 = 0.0;
                        value445 = 0.0;
                        value665 = 0.0;
                        value663 = 0.0;
                        value664 = 0.0;
                        value662 = 0.0;
                        value671 = 0.0;
                        value669 = 0.0;
                        value670 = 0.0;
                        value668 = 0.0;
                        value888 = 0.0;
                        value886 = 0.0;
                        value887 = 0.0;
                        value885 = 0.0;
                        value894 = 0.0;
                        value892 = 0.0;
                        value893 = 0.0;
                        value891 = 0.0;
                        value898 = 0.0;
                        value897 = 0.0;
                        value901 = 0.0;
                        value900 = 0.0;
                        value904 = 0.0;
                        value903 = 0.0;
                        value907 = 0.0;
                        value906 = 0.0;
                        value910 = 0.0;
                        value909 = 0.0;
                        value913 = 0.0;
                        value912 = 0.0;
                        value916 = 0.0;
                        value915 = 0.0;
                        value919 = 0.0;
                        value918 = 0.0;
                        value922 = 0.0;
                        value921 = 0.0;
                        value925 = 0.0;
                        value924 = 0.0;
                    }
                }

                float ratio8 = 1.0 / g_shellPiercingInfo.x;
                bool condition413, condition415, condition416, condition414;
                float product72;

                if (!UseModernHE)
                {
                    product72 = g_shellCaliber * 1.4;
                    condition413 = 0.00001 < g_normalizationAngle;
                    condition414 = 0.0 < g_shellJetLossPPByDist;
                }
                else
                {
                    condition415 = abs(g_HEShellInfo.x) < 0.00001;
                    condition416 = 0.0 >= g_HEShellInfo.y;
                }

                bool value953;
                float value954;

                if (!UseModernHE)
                {
                    value953 = false;
                    value954 = 0.0;
                }

                float value955 = g_shellPiercingInfo.x;
                uint index143 = 0xffffffffu;
                int index144 = 0;
                uint value985;

                [loop]
                while (true)
                {
                    bool condition417 = index144 == 8;
                    float value956 = condition417 ? value921 : value924;
                    bool condition418 = index144 == 7;
                    bool condition419 = index144 == 6;
                    bool condition420 = index144 == 5;
                    bool condition421 = index144 == 4;
                    bool condition422 = index144 == 3;
                    bool condition423 = index144 == 2;
                    bool condition424 = index144 == 1;
                    float value957 = condition424 ? value900 : condition423 ? value903 : condition422 ? value906
                        : condition421 ? value909 : condition420 ? value912 : condition419 ? value915 : condition418
                        ? value918 : value956;
                    bool condition425 = index144 == 0;
                    bool condition426 = index144 == -1;
                    bool condition427 = index144 == -2;
                    bool condition428 = index144 == -3;
                    bool condition429 = index144 == -4;
                    bool condition430 = index144 == -5;
                    bool condition431 = index144 == -6;
                    float value958 = condition431 ? value885 : condition430 ? value892 : condition429 ? value891
                        : condition428 ? value879 : condition427 ? value861 : condition426 ? value813 : condition425
                        ? value897 : value957;
                    bool condition432 = index144 == -7;
                    bool condition433 = index144 == -8;
                    bool condition434 = index144 == -9;
                    bool condition435 = index144 == -10;
                    bool condition436 = index144 == -11;
                    bool condition437 = index144 == -12;
                    bool condition438 = index144 == -13;
                    float value959 = condition438 ? value656 : condition437 ? value638 : condition436 ? value590
                        : condition435 ? value802 : condition434 ? value844 : condition433 ? value868 : condition432
                        ? value886 : value958;
                    bool condition439 = index144 == -14;
                    bool condition440 = index144 == -15;
                    bool condition441 = index144 == -16;
                    bool condition442 = index144 == -17;
                    bool condition443 = index144 == -18;
                    bool condition444 = index144 == -19;
                    bool condition445 = index144 == -20;
                    float value960 = condition445 ? value579 : condition444 ? value621 : condition443 ? value645
                        : condition442 ? value663 : condition441 ? value662 : condition440 ? value669 : condition439
                        ? value668 : value959;
                    bool condition446 = index144 == -21;
                    bool condition447 = index144 == -22;
                    bool condition448 = index144 == -23;
                    bool condition449 = index144 == -24;
                    bool condition450 = index144 == -25;
                    bool condition451 = index144 == -26;
                    bool condition452 = index144 == -27;
                    float value961 = condition452 ? value440 : condition451 ? value439 : condition450 ? value446
                        : condition449 ? value445 : condition448 ? value433 : condition447 ? value415 : condition446
                        ? value367 : value960;
                    bool condition453 = index144 == -28;
                    bool condition454 = index144 == -29;
                    bool condition455 = index144 == -30;
                    bool condition456 = index144 == -31;
                    bool condition457 = index144 == -32;
                    bool condition458 = index144 == -33;
                    bool condition459 = index144 == -34;
                    float value962 = condition459 ? value222 : condition458 ? value210 : condition457 ? value192
                        : condition456 ? value144 : condition455 ? value356 : condition454 ? value398 : condition453
                        ? value422 : value961;
                    bool condition460 = index144 == -35;
                    bool condition461 = index144 == -36;
                    bool condition462 = index144 == -37;
                    bool condition463 = index144 == -38;
                    bool condition464 = index144 == -39;
                    bool condition465 = index144 == -40;
                    uint value963 = uint(condition465 ? value133 : condition464 ? value175 : condition463 ? value199
                        : condition462 ? value217 : condition461 ? value216 : condition460 ? value223 : value962);
                    uint words64 = g_tankMatInfos[value963].words[0];
                    uint words65 = g_tankMatInfos[value963].words[1];
                    uint words66 = g_tankMatInfos[value963].words[3];
                    float value965 = condition423 ? value905 : condition422 ? value908 : condition421 ? value911
                        : condition420 ? value914 : condition419 ? value917 : condition418 ? value920 : condition417
                        ? value923 : value926;
                    float value966 = condition430 ? value896 : condition429 ? value895 : condition428 ? value883
                        : condition427 ? value865 : condition426 ? value817 : condition425 ? value899 : condition424
                        ? value902 : value965;
                    float value967 = condition437 ? value642 : condition436 ? value594 : condition435 ? value806
                        : condition434 ? value848 : condition433 ? value872 : condition432 ? value890 : condition431
                        ? value889 : value966;
                    float value968 = condition444 ? value625 : condition443 ? value649 : condition442 ? value667
                        : condition441 ? value666 : condition440 ? value673 : condition439 ? value672 : condition438
                        ? value660 : value967;
                    float value969 = condition451 ? value443 : condition450 ? value450 : condition449 ? value449
                        : condition448 ? value437 : condition447 ? value419 : condition446 ? value371 : condition445
                        ? value583 : value968;
                    float value970 = condition458 ? value214 : condition457 ? value196 : condition456 ? value148
                        : condition455 ? value360 : condition454 ? value402 : condition453 ? value426 : condition452
                        ? value444 : value969;
                    float value971 = condition465 ? value137 : condition464 ? value179 : condition463 ? value203
                        : condition462 ? value221 : condition461 ? value220 : condition460 ? value227 : condition459
                        ? value226 : value970;
                    bool condition466 = (words66 & 1u) != 0u;
                    bool condition468, condition469, condition470;
                    float value972, sum124, value980, value982;

                    if (UseModernHE)
                    {
                        if (index144 >= index136)
                        {
                            value985 = 0u;
                            break;
                        }
                    }
                    else
                    {
                        if (!(value955 >= 0.00001 && index144 < index136))
                        {
                            value985 = 0u;
                            break;
                        }

                        uint2 value964 = words66 & uint2(2u, 8u);

                        value972 = condition466 ? value971 : 1.0;

                        bool condition467 = 0.00001 < asfloat(words65);

                        condition468 = value964.x != 0u && g_shellMayRicochet && condition467;
                        condition469 = g_ricochetAngleCos >= value972;
                        condition470 = value964.y == 0u;

                        float value973 = condition418 ? value919 : condition417 ? value922 : value925;
                        float value974 = condition425 ? value898 : condition424 ? value901 : condition423 ? value904
                            : condition422 ? value907 : condition421 ? value910 : condition420 ? value913
                            : condition419 ? value916 : value973;
                        float value975 = condition432 ? value888 : condition431 ? value887 : condition430 ? value894
                            : condition429 ? value893 : condition428 ? value881 : condition427 ? value863
                            : condition426 ? value815 : value974;
                        float value976 = condition439 ? value670 : condition438 ? value658 : condition437 ? value640
                            : condition436 ? value592 : condition435 ? value804 : condition434 ? value846
                            : condition433 ? value870 : value975;
                        float value977 = condition446 ? value369 : condition445 ? value581 : condition444 ? value623
                            : condition443 ? value647 : condition442 ? value665 : condition441 ? value664
                            : condition440 ? value671 : value976;
                        float value978 = condition453 ? value424 : condition452 ? value442 : condition451 ? value441
                            : condition450 ? value448 : condition449 ? value447 : condition448 ? value435
                            : condition447 ? value417 : value977;
                        float value979 = condition460 ? value225 : condition459 ? value224 : condition458 ? value212
                            : condition457 ? value194 : condition456 ? value146 : condition455 ? value358
                            : condition454 ? value400 : value978;

                        sum124 = (condition465 ? value135 : condition464 ? value177 : condition463 ? value201
                            : condition462 ? value219 : condition461 ? value218 : value979) - value898 + 0.1;

                        float sum125 = sum124 - value954;

                        value980 = value953 && 0.0 < sum125 ? 1.0 - sum125 * g_shellJetLossPPByDist : 1.0;

                        uint value981 = words66 & 16u;
                        float sum126 = asfloat(words65) * 2.0;
                        float product73 = (condition467 && value981 != 0u && sum126 < g_shellCaliber ? product72
                            / sum126 : 1.0) * g_normalizationAngle;

                        value982 = min((((0.074261 - value972 * 0.0187293) * value972 - 0.2121144) * value972
                            + 1.5707288) * sqrt(1.0 - value972) - product73, 1.5707963);
                    }

                    if (index143 == words64)
                    {
                        index144 += 1;
                        continue;
                    }

                    float value983;

                    if (UseModernHE)
                    {
                        value983 = condition466 ? max(value971, 0.00001) : 1.0;
                    }
                    else
                    {
                        value983 = max(condition413 && value972 < 1.0 ? (value982 < 0.00001 ? 1.0 : cos(value982))
                            : value972, 0.00001);
                    }

                    float value984 = condition466 ? asfloat(words65) / value983 : asfloat(words65);
                    float product74;

                    if (!UseModernHE)
                    {
                        if (!value953 && (!g_shellCheckCaliberForRicochet || condition470 || asfloat(words65)
                            * 3.0 >= g_shellCaliber) && condition469 && condition468)
                        {
                            value985 = 0u;
                            break;
                        }
                    }
                    else
                    {
                        product74 = ((value984 - value955) * ratio8 + 1.0) * 100.0;
                    }

                    if (0.00001 < asfloat(g_tankMatInfos[value963].words[2]))
                    {
                        float product75;

                        if (!UseModernHE)
                        {
                            product75 = ((value984 - value955 * value980) * ratio8 + 1.0) * 100.0;
                        }
                        else
                        {
                            value985 = g_shellPiercingInfo.y >= product74 ? 2u : 1u;
                        }

                        if (!UseModernHE)
                        {
                            value985 = g_shellPiercingInfo.y < product75 && product75 < g_shellPiercingInfo.z ? 1u
                                : g_shellPiercingInfo.y >= product75 ? 2u : 0u;
                        }

                        break;
                    }

                    if (UseModernHE)
                    {
                        if (condition416 || condition415 || g_shellPiercingInfo.z < product74)
                        {
                            value985 = 0u;
                            break;
                        }
                    }
                    else
                    {
                        value953 = condition414;
                        value954 = condition414 ? asfloat(words65) * 0.001 + sum124 : value954;
                    }

                    if (UseModernHE)
                    {
                        value955 -= value984 * g_HEShellInfo.x * 3.0;
                    }
                    else
                    {
                        value955 = value955 * value980 - value984;
                    }

                    index143 = (words66 & 4u) != 0u ? words64 : index143;
                    index144 += 1;
                }

                float factor = saturate(value4 * 0.003921569 * g_colors[value985].w);
                uint3 value986 = uint3(floor(saturate(g_colors[value985].xyz) * 255.0 + 0.5));
                uint value987 = value986.y * 256u + value986.x;

                g_armorMaskUAV[uint2(value, dispatchThreadID.y)] = uint(floor(factor * 255.0 + 0.5)) * 0x1000000u
                    + (value986.z * 0x10000u + value987);
            }
        }
    }
}

[numthreads(8, 8, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    float2 value = float2(dispatchThreadID.xy);
    bool2 condition = value >= g_maskDimensions.xy;

    if (!(condition.y || condition.x))
    {
        uint armorMaskUAVValue = g_armorMaskUAV[dispatchThreadID.xy].x;
        float2 product = saturate(value * g_maskDimensions.zw) * g_DRRParams.xy;
        float4 armorDepthSRVSample = g_armorDepthSRV.Load(int3(int2(dispatchThreadID.xy), 0));
        float4 hierarchicalZMapSample = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
            0.0);
        bool condition1 = abs(g_farNearPlane.z / lerp(g_farNearPlane.x, g_farNearPlane.z, armorDepthSRVSample.x)
            - abs(hierarchicalZMapSample.x)) >= 0.001 || abs(1.0 - abs(hierarchicalZMapSample.x)) < 0.00001;
        float value1 = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w
            * 255.0);
        float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
        float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;

        if (condition1 || int(value4 - float(int(value4) / 8) * 8.0) != 5)
        {
            g_armorMaskUAV[dispatchThreadID.xy] = 0u;
        }
        else
        {
            float2 sum = g_maskDimensions.zw * value - g_clientMarkerUVs.xy;

            if (g_maskRadius < length(float2(sum.x * g_maskSettings.w, sum.y)))
            {
                g_armorMaskUAV[dispatchThreadID.xy] = 0u;
            }
            else
            {
                float value5 = float(armorMaskUAVValue & 255u);
                float2 value6 = float2(armorMaskUAVValue >> uint2(8u, 16u) & 255u);
                float product1 = value5 * 0.003921569;
                uint value7 = armorMaskUAVValue >> 24u;
                bool2 condition2 = 0.0001 < value6 * 0.003921569;
                float value8 = condition2.y || condition2.x || 0.0001 < product1 ? float(value7) * 0.003921569
                    * g_maskSettings.y : g_maskSettings.y;
                bool condition3 = value8 < 0.0001;
                uint2 value9 = uint2(floor(value6 + 0.5));
                uint value10 = value9.y * 0x10000u + (value9.x * 256u + uint(floor(value5 + 0.5)));

                g_armorMaskUAV[dispatchThreadID.xy] = condition3 ? 0u : uint(floor(saturate(value8) * 255.0 + 0.5))
                    * 0x1000000u + value10;
            }
        }
    }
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
    int value = int(dispatchThreadID.x * 2u + 1u) - int(dispatchThreadID.y & 1u);

    if (!(float(dispatchThreadID.y) >= g_maskDimensions.y || float(uint(value)) >= g_maskDimensions.x))
    {
        int value1 = value + 0;
        int2 value2 = int2(g_maskDimensions.xy - 1.0);
        uint armorMaskUAVValue = g_armorMaskUAV[uint2(uint(min(value1, value2.x)),
            uint(min(int(dispatchThreadID.y + 1u), value2.y)))].x;
        float product = float(armorMaskUAVValue & 255u) * 0.003921569;
        float2 product1 = float2(armorMaskUAVValue >> uint2(8u, 16u) & 255u) * 0.003921569;
        uint armorMaskUAVValue1 = g_armorMaskUAV[uint2(uint(min(value2.x, value1)),
            uint(min(value2.y, max(int(dispatchThreadID.y + 0xffffffffu), 0))))].x;
        uint value3 = armorMaskUAVValue1 & 255u;
        uint2 value4 = armorMaskUAVValue1 >> uint2(8u, 16u) & 255u;
        float sum = float(armorMaskUAVValue >> 24u) * 0.003921569 + float(armorMaskUAVValue1 >> 24u) * 0.003921569;
        int value5 = min(value2.y, int(dispatchThreadID.y + 0u));
        uint armorMaskUAVValue2 = g_armorMaskUAV[uint2(uint(min(value2.x, value + 1)), uint(value5))].x;
        float product2 = float(armorMaskUAVValue2 >> 24u) * 0.003921569;
        float sum1 = product + float(value3) * 0.003921569 + float(armorMaskUAVValue2 & 255u) * 0.003921569;
        float2 sum2 = product1 + float2(value4) * 0.003921569 + float2(armorMaskUAVValue2 >> uint2(8u, 16u) & 255u)
            * 0.003921569;
        uint armorMaskUAVValue3 = g_armorMaskUAV[uint2(uint(min(value2.x, max(value - 1, 0))), uint(value5))].x;
        float value6 = floor((sum + product2 + float(armorMaskUAVValue3 >> 24u) * 0.003921569) * 63.75 + 0.5);
        uint value7 = uint(floor((sum1 + float(armorMaskUAVValue3 & 255u) * 0.003921569) * 63.75 + 0.5));
        uint2 value8 = uint2(floor((sum2 + float2(armorMaskUAVValue3 >> uint2(8u, 16u) & 255u) * 0.003921569) * 63.75
            + 0.5));

        g_armorMaskUAV[uint2(uint(value), dispatchThreadID.y)] = uint(value6) * 0x1000000u
            + (value8.y * 0x10000u + (value8.x * 256u + value7));
    }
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

