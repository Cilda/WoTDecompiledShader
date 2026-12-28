// Decompiled by fxopack.

struct fxo_shared_0_0_element { uint words[2]; };
groupshared fxo_shared_0_0_element fxo_shared_0_0[64];
groupshared uint fxo_shared_0_1[1];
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
uint2 g_lds[64];
uint g_overlayDecalsCount;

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

struct GpuDecalsGeneralParams
{
    uint mask;
    uint sortOrder;
    float cutoff;
    uint tintColor;
    float lifetime;
};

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
StructuredBuffer<GpuDecalsGeneralParams> g_gpuDecalsGeneralBuffer;
StructuredBuffer<uint> g_gpuDecalsClustersSortingBuffer;
RWStructuredBuffer<uint> g_gpuDecalsClusters;
RWStructuredBuffer<uint> g_gpuDecalsClustersCounters;

struct fxo_shared_0_2x64_element { uint words[2]; };
groupshared fxo_shared_0_2x64_element fxo_shared_0_2x64[64];

groupshared uint fxo_shared_1_1[1];

[numthreads(32, 1, 1)]
void fxo_entry0(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    bool condition = groupIndex != 0u;

    if (!condition)
    {
        fxo_shared_1_1[0u] = 0u;
    }

    GroupMemoryBarrierWithGroupSync();

    uint gpuDecalsClustersSortingBuffer = g_gpuDecalsClustersSortingBuffer[groupID.x];
    uint gpuDecalsClustersCountersValue = g_gpuDecalsClustersCounters[gpuDecalsClustersSortingBuffer];
    uint value = min(gpuDecalsClustersCountersValue, 64u);
    uint value1 = (gpuDecalsClustersSortingBuffer << 6u >> 1u) + groupIndex;
    uint value2 = groupIndex << 1u;
    uint value3, sortOrder;

    if (value2 < value)
    {
        uint gpuDecalsClustersValue = g_gpuDecalsClusters[value1];

        value3 = gpuDecalsClustersValue & 65535u;
        sortOrder = g_gpuDecalsGeneralBuffer[value3].sortOrder;

        if ((g_gpuDecalsGeneralBuffer[value3].mask & 0x10000u) != 0u)
        {
            InterlockedAdd(fxo_shared_1_1[0u], 1u);
            sortOrder = sortOrder | 0x80000000u;
        }
    }
    else
    {
        value3 = 0xffffffffu;
        sortOrder = 0xffffffffu;
    }

    fxo_shared_0_2x64[value2].words[0] = sortOrder;
    fxo_shared_0_2x64[value2].words[1] = value3;

    uint value4 = (groupIndex << 1) | 1u;
    uint value5 = (groupIndex & 31u) | 32u;
    uint value6, sortOrder1;

    if (value4 < value)
    {
        uint gpuDecalsClustersValue1 = g_gpuDecalsClusters[value1];

        value6 = gpuDecalsClustersValue1 >> 16u;
        sortOrder1 = g_gpuDecalsGeneralBuffer[value6].sortOrder;

        if ((g_gpuDecalsGeneralBuffer[value6].mask & 0x10000u) != 0u)
        {
            InterlockedAdd(fxo_shared_1_1[0u], 1u);
            sortOrder1 = sortOrder1 | 0x80000000u;
        }
    }
    else
    {
        value6 = 0xffffffffu;
        sortOrder1 = 0xffffffffu;
    }

    fxo_shared_0_2x64[value4].words[0] = sortOrder1;
    fxo_shared_0_2x64[value4].words[1] = value6;
    GroupMemoryBarrierWithGroupSync();

    uint value7 = value4 ^ 1u;
    uint value8 = value5 ^ 63u;
    uint fxo_shared_0_2x64Value = fxo_shared_0_2x64[value4].words[0];
    uint fxo_shared_0_2x64Value1 = fxo_shared_0_2x64[value4].words[1];
    uint fxo_shared_0_2x64Value2 = fxo_shared_0_2x64[value7].words[0];
    uint fxo_shared_0_2x64Value3 = fxo_shared_0_2x64[value7].words[1];

    if (fxo_shared_0_2x64Value < fxo_shared_0_2x64Value2)
    {
        fxo_shared_0_2x64[value4].words[0] = fxo_shared_0_2x64Value2;
        fxo_shared_0_2x64[value4].words[1] = fxo_shared_0_2x64Value3;
        fxo_shared_0_2x64[value7].words[0] = fxo_shared_0_2x64Value;
        fxo_shared_0_2x64[value7].words[1] = fxo_shared_0_2x64Value1;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value9 = value2 & uint4(60u, 56u, 48u, 32u);
    uint value10 = ((groupIndex & 1u) | (value9.x & 0xfffffffeu)) + 2u;
    uint value11 = ((groupIndex & 3u) | (value9.y & 0xfffffffcu)) + 4u;
    uint value12 = ((groupIndex & 7u) | (value9.z & 0xfffffff8u)) + 8u;
    uint value13 = ((groupIndex & 15u) | (value9.w & 0xfffffff0u)) + 16u;
    uint value15 = value11 ^ 7u;
    uint2 value14 = value10 ^ uint2(3u, 2u);
    uint value16 = value12 ^ 15u;
    uint fxo_shared_0_2x64Value4 = fxo_shared_0_2x64[value10].words[0];
    uint fxo_shared_0_2x64Value5 = fxo_shared_0_2x64[value10].words[1];
    uint fxo_shared_0_2x64Value6 = fxo_shared_0_2x64[value14.x].words[0];
    uint fxo_shared_0_2x64Value7 = fxo_shared_0_2x64[value14.x].words[1];

    if (fxo_shared_0_2x64Value4 < fxo_shared_0_2x64Value6)
    {
        fxo_shared_0_2x64[value10].words[0] = fxo_shared_0_2x64Value6;
        fxo_shared_0_2x64[value10].words[1] = fxo_shared_0_2x64Value7;
        fxo_shared_0_2x64[value14.x].words[0] = fxo_shared_0_2x64Value4;
        fxo_shared_0_2x64[value14.x].words[1] = fxo_shared_0_2x64Value5;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value8 = fxo_shared_0_2x64[value4].words[0];
    uint fxo_shared_0_2x64Value9 = fxo_shared_0_2x64[value4].words[1];
    uint fxo_shared_0_2x64Value10 = fxo_shared_0_2x64[value7].words[0];
    uint fxo_shared_0_2x64Value11 = fxo_shared_0_2x64[value7].words[1];

    if (fxo_shared_0_2x64Value8 < fxo_shared_0_2x64Value10)
    {
        fxo_shared_0_2x64[value4].words[0] = fxo_shared_0_2x64Value10;
        fxo_shared_0_2x64[value4].words[1] = fxo_shared_0_2x64Value11;
        fxo_shared_0_2x64[value7].words[0] = fxo_shared_0_2x64Value8;
        fxo_shared_0_2x64[value7].words[1] = fxo_shared_0_2x64Value9;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value12 = fxo_shared_0_2x64[value11].words[0];
    uint fxo_shared_0_2x64Value13 = fxo_shared_0_2x64[value11].words[1];
    uint fxo_shared_0_2x64Value14 = fxo_shared_0_2x64[value15].words[0];
    uint fxo_shared_0_2x64Value15 = fxo_shared_0_2x64[value15].words[1];

    if (fxo_shared_0_2x64Value12 < fxo_shared_0_2x64Value14)
    {
        fxo_shared_0_2x64[value11].words[0] = fxo_shared_0_2x64Value14;
        fxo_shared_0_2x64[value11].words[1] = fxo_shared_0_2x64Value15;
        fxo_shared_0_2x64[value15].words[0] = fxo_shared_0_2x64Value12;
        fxo_shared_0_2x64[value15].words[1] = fxo_shared_0_2x64Value13;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value16 = fxo_shared_0_2x64[value10].words[0];
    uint fxo_shared_0_2x64Value17 = fxo_shared_0_2x64[value10].words[1];
    uint fxo_shared_0_2x64Value18 = fxo_shared_0_2x64[value14.y].words[0];
    uint fxo_shared_0_2x64Value19 = fxo_shared_0_2x64[value14.y].words[1];

    if (fxo_shared_0_2x64Value16 < fxo_shared_0_2x64Value18)
    {
        fxo_shared_0_2x64[value10].words[0] = fxo_shared_0_2x64Value18;
        fxo_shared_0_2x64[value10].words[1] = fxo_shared_0_2x64Value19;
        fxo_shared_0_2x64[value14.y].words[0] = fxo_shared_0_2x64Value16;
        fxo_shared_0_2x64[value14.y].words[1] = fxo_shared_0_2x64Value17;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value20 = fxo_shared_0_2x64[value4].words[0];
    uint fxo_shared_0_2x64Value21 = fxo_shared_0_2x64[value4].words[1];
    uint fxo_shared_0_2x64Value22 = fxo_shared_0_2x64[value7].words[0];
    uint fxo_shared_0_2x64Value23 = fxo_shared_0_2x64[value7].words[1];

    if (fxo_shared_0_2x64Value20 < fxo_shared_0_2x64Value22)
    {
        fxo_shared_0_2x64[value4].words[0] = fxo_shared_0_2x64Value22;
        fxo_shared_0_2x64[value4].words[1] = fxo_shared_0_2x64Value23;
        fxo_shared_0_2x64[value7].words[0] = fxo_shared_0_2x64Value20;
        fxo_shared_0_2x64[value7].words[1] = fxo_shared_0_2x64Value21;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value24 = fxo_shared_0_2x64[value12].words[0];
    uint fxo_shared_0_2x64Value25 = fxo_shared_0_2x64[value12].words[1];
    uint fxo_shared_0_2x64Value26 = fxo_shared_0_2x64[value16].words[0];
    uint fxo_shared_0_2x64Value27 = fxo_shared_0_2x64[value16].words[1];

    if (fxo_shared_0_2x64Value24 < fxo_shared_0_2x64Value26)
    {
        fxo_shared_0_2x64[value12].words[0] = fxo_shared_0_2x64Value26;
        fxo_shared_0_2x64[value12].words[1] = fxo_shared_0_2x64Value27;
        fxo_shared_0_2x64[value16].words[0] = fxo_shared_0_2x64Value24;
        fxo_shared_0_2x64[value16].words[1] = fxo_shared_0_2x64Value25;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value17 = value11 ^ 4u;
    uint value19 = value12 ^ 8u;
    uint2 value18 = value13 ^ uint2(31u, 16u);
    uint fxo_shared_0_2x64Value28 = fxo_shared_0_2x64[value11].words[0];
    uint fxo_shared_0_2x64Value29 = fxo_shared_0_2x64[value11].words[1];
    uint fxo_shared_0_2x64Value30 = fxo_shared_0_2x64[value17].words[0];
    uint fxo_shared_0_2x64Value31 = fxo_shared_0_2x64[value17].words[1];

    if (fxo_shared_0_2x64Value28 < fxo_shared_0_2x64Value30)
    {
        fxo_shared_0_2x64[value11].words[0] = fxo_shared_0_2x64Value30;
        fxo_shared_0_2x64[value11].words[1] = fxo_shared_0_2x64Value31;
        fxo_shared_0_2x64[value17].words[0] = fxo_shared_0_2x64Value28;
        fxo_shared_0_2x64[value17].words[1] = fxo_shared_0_2x64Value29;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value32 = fxo_shared_0_2x64[value10].words[0];
    uint fxo_shared_0_2x64Value33 = fxo_shared_0_2x64[value10].words[1];
    uint fxo_shared_0_2x64Value34 = fxo_shared_0_2x64[value14.y].words[0];
    uint fxo_shared_0_2x64Value35 = fxo_shared_0_2x64[value14.y].words[1];

    if (fxo_shared_0_2x64Value32 < fxo_shared_0_2x64Value34)
    {
        fxo_shared_0_2x64[value10].words[0] = fxo_shared_0_2x64Value34;
        fxo_shared_0_2x64[value10].words[1] = fxo_shared_0_2x64Value35;
        fxo_shared_0_2x64[value14.y].words[0] = fxo_shared_0_2x64Value32;
        fxo_shared_0_2x64[value14.y].words[1] = fxo_shared_0_2x64Value33;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value36 = fxo_shared_0_2x64[value4].words[0];
    uint fxo_shared_0_2x64Value37 = fxo_shared_0_2x64[value4].words[1];
    uint fxo_shared_0_2x64Value38 = fxo_shared_0_2x64[value7].words[0];
    uint fxo_shared_0_2x64Value39 = fxo_shared_0_2x64[value7].words[1];

    if (fxo_shared_0_2x64Value36 < fxo_shared_0_2x64Value38)
    {
        fxo_shared_0_2x64[value4].words[0] = fxo_shared_0_2x64Value38;
        fxo_shared_0_2x64[value4].words[1] = fxo_shared_0_2x64Value39;
        fxo_shared_0_2x64[value7].words[0] = fxo_shared_0_2x64Value36;
        fxo_shared_0_2x64[value7].words[1] = fxo_shared_0_2x64Value37;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value40 = fxo_shared_0_2x64[value13].words[0];
    uint fxo_shared_0_2x64Value41 = fxo_shared_0_2x64[value13].words[1];
    uint fxo_shared_0_2x64Value42 = fxo_shared_0_2x64[value18.x].words[0];
    uint fxo_shared_0_2x64Value43 = fxo_shared_0_2x64[value18.x].words[1];

    if (fxo_shared_0_2x64Value40 < fxo_shared_0_2x64Value42)
    {
        fxo_shared_0_2x64[value13].words[0] = fxo_shared_0_2x64Value42;
        fxo_shared_0_2x64[value13].words[1] = fxo_shared_0_2x64Value43;
        fxo_shared_0_2x64[value18.x].words[0] = fxo_shared_0_2x64Value40;
        fxo_shared_0_2x64[value18.x].words[1] = fxo_shared_0_2x64Value41;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value44 = fxo_shared_0_2x64[value12].words[0];
    uint fxo_shared_0_2x64Value45 = fxo_shared_0_2x64[value12].words[1];
    uint fxo_shared_0_2x64Value46 = fxo_shared_0_2x64[value19].words[0];
    uint fxo_shared_0_2x64Value47 = fxo_shared_0_2x64[value19].words[1];

    if (fxo_shared_0_2x64Value44 < fxo_shared_0_2x64Value46)
    {
        fxo_shared_0_2x64[value12].words[0] = fxo_shared_0_2x64Value46;
        fxo_shared_0_2x64[value12].words[1] = fxo_shared_0_2x64Value47;
        fxo_shared_0_2x64[value19].words[0] = fxo_shared_0_2x64Value44;
        fxo_shared_0_2x64[value19].words[1] = fxo_shared_0_2x64Value45;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value48 = fxo_shared_0_2x64[value11].words[0];
    uint fxo_shared_0_2x64Value49 = fxo_shared_0_2x64[value11].words[1];
    uint fxo_shared_0_2x64Value50 = fxo_shared_0_2x64[value17].words[0];
    uint fxo_shared_0_2x64Value51 = fxo_shared_0_2x64[value17].words[1];

    if (fxo_shared_0_2x64Value48 < fxo_shared_0_2x64Value50)
    {
        fxo_shared_0_2x64[value11].words[0] = fxo_shared_0_2x64Value50;
        fxo_shared_0_2x64[value11].words[1] = fxo_shared_0_2x64Value51;
        fxo_shared_0_2x64[value17].words[0] = fxo_shared_0_2x64Value48;
        fxo_shared_0_2x64[value17].words[1] = fxo_shared_0_2x64Value49;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value52 = fxo_shared_0_2x64[value10].words[0];
    uint fxo_shared_0_2x64Value53 = fxo_shared_0_2x64[value10].words[1];
    uint fxo_shared_0_2x64Value54 = fxo_shared_0_2x64[value14.y].words[0];
    uint fxo_shared_0_2x64Value55 = fxo_shared_0_2x64[value14.y].words[1];

    if (fxo_shared_0_2x64Value52 < fxo_shared_0_2x64Value54)
    {
        fxo_shared_0_2x64[value10].words[0] = fxo_shared_0_2x64Value54;
        fxo_shared_0_2x64[value10].words[1] = fxo_shared_0_2x64Value55;
        fxo_shared_0_2x64[value14.y].words[0] = fxo_shared_0_2x64Value52;
        fxo_shared_0_2x64[value14.y].words[1] = fxo_shared_0_2x64Value53;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value56 = fxo_shared_0_2x64[value4].words[0];
    uint fxo_shared_0_2x64Value57 = fxo_shared_0_2x64[value4].words[1];
    uint fxo_shared_0_2x64Value58 = fxo_shared_0_2x64[value7].words[0];
    uint fxo_shared_0_2x64Value59 = fxo_shared_0_2x64[value7].words[1];

    if (fxo_shared_0_2x64Value56 < fxo_shared_0_2x64Value58)
    {
        fxo_shared_0_2x64[value4].words[0] = fxo_shared_0_2x64Value58;
        fxo_shared_0_2x64[value4].words[1] = fxo_shared_0_2x64Value59;
        fxo_shared_0_2x64[value7].words[0] = fxo_shared_0_2x64Value56;
        fxo_shared_0_2x64[value7].words[1] = fxo_shared_0_2x64Value57;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value60 = fxo_shared_0_2x64[value5].words[0];
    uint fxo_shared_0_2x64Value61 = fxo_shared_0_2x64[value5].words[1];
    uint fxo_shared_0_2x64Value62 = fxo_shared_0_2x64[value8].words[0];
    uint fxo_shared_0_2x64Value63 = fxo_shared_0_2x64[value8].words[1];

    if (fxo_shared_0_2x64Value60 < fxo_shared_0_2x64Value62)
    {
        fxo_shared_0_2x64[value5].words[0] = fxo_shared_0_2x64Value62;
        fxo_shared_0_2x64[value5].words[1] = fxo_shared_0_2x64Value63;
        fxo_shared_0_2x64[value8].words[0] = fxo_shared_0_2x64Value60;
        fxo_shared_0_2x64[value8].words[1] = fxo_shared_0_2x64Value61;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value64 = fxo_shared_0_2x64[value13].words[0];
    uint fxo_shared_0_2x64Value65 = fxo_shared_0_2x64[value13].words[1];
    uint fxo_shared_0_2x64Value66 = fxo_shared_0_2x64[value18.y].words[0];
    uint fxo_shared_0_2x64Value67 = fxo_shared_0_2x64[value18.y].words[1];

    if (fxo_shared_0_2x64Value64 < fxo_shared_0_2x64Value66)
    {
        fxo_shared_0_2x64[value13].words[0] = fxo_shared_0_2x64Value66;
        fxo_shared_0_2x64[value13].words[1] = fxo_shared_0_2x64Value67;
        fxo_shared_0_2x64[value18.y].words[0] = fxo_shared_0_2x64Value64;
        fxo_shared_0_2x64[value18.y].words[1] = fxo_shared_0_2x64Value65;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value68 = fxo_shared_0_2x64[value12].words[0];
    uint fxo_shared_0_2x64Value69 = fxo_shared_0_2x64[value12].words[1];
    uint fxo_shared_0_2x64Value70 = fxo_shared_0_2x64[value19].words[0];
    uint fxo_shared_0_2x64Value71 = fxo_shared_0_2x64[value19].words[1];

    if (fxo_shared_0_2x64Value68 < fxo_shared_0_2x64Value70)
    {
        fxo_shared_0_2x64[value12].words[0] = fxo_shared_0_2x64Value70;
        fxo_shared_0_2x64[value12].words[1] = fxo_shared_0_2x64Value71;
        fxo_shared_0_2x64[value19].words[0] = fxo_shared_0_2x64Value68;
        fxo_shared_0_2x64[value19].words[1] = fxo_shared_0_2x64Value69;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value72 = fxo_shared_0_2x64[value11].words[0];
    uint fxo_shared_0_2x64Value73 = fxo_shared_0_2x64[value11].words[1];
    uint fxo_shared_0_2x64Value74 = fxo_shared_0_2x64[value17].words[0];
    uint fxo_shared_0_2x64Value75 = fxo_shared_0_2x64[value17].words[1];

    if (fxo_shared_0_2x64Value72 < fxo_shared_0_2x64Value74)
    {
        fxo_shared_0_2x64[value11].words[0] = fxo_shared_0_2x64Value74;
        fxo_shared_0_2x64[value11].words[1] = fxo_shared_0_2x64Value75;
        fxo_shared_0_2x64[value17].words[0] = fxo_shared_0_2x64Value72;
        fxo_shared_0_2x64[value17].words[1] = fxo_shared_0_2x64Value73;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value76 = fxo_shared_0_2x64[value10].words[0];
    uint fxo_shared_0_2x64Value77 = fxo_shared_0_2x64[value10].words[1];
    uint fxo_shared_0_2x64Value78 = fxo_shared_0_2x64[value14.y].words[0];
    uint fxo_shared_0_2x64Value79 = fxo_shared_0_2x64[value14.y].words[1];

    if (fxo_shared_0_2x64Value76 < fxo_shared_0_2x64Value78)
    {
        fxo_shared_0_2x64[value10].words[0] = fxo_shared_0_2x64Value78;
        fxo_shared_0_2x64[value10].words[1] = fxo_shared_0_2x64Value79;
        fxo_shared_0_2x64[value14.y].words[0] = fxo_shared_0_2x64Value76;
        fxo_shared_0_2x64[value14.y].words[1] = fxo_shared_0_2x64Value77;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value80 = fxo_shared_0_2x64[value4].words[0];
    uint fxo_shared_0_2x64Value81 = fxo_shared_0_2x64[value4].words[1];
    uint fxo_shared_0_2x64Value82 = fxo_shared_0_2x64[value7].words[0];
    uint fxo_shared_0_2x64Value83 = fxo_shared_0_2x64[value7].words[1];

    if (fxo_shared_0_2x64Value80 < fxo_shared_0_2x64Value82)
    {
        fxo_shared_0_2x64[value4].words[1] = fxo_shared_0_2x64Value83;
        fxo_shared_0_2x64[value7].words[1] = fxo_shared_0_2x64Value81;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x64Value84 = fxo_shared_0_2x64[value2].words[1];
    uint fxo_shared_0_2x64Value85 = fxo_shared_0_2x64[value4].words[1];

    g_gpuDecalsClusters[value1] = fxo_shared_0_2x64Value85 << 16u | fxo_shared_0_2x64Value84;

    if (!condition)
    {
        uint fxo_shared_1_1Value = fxo_shared_1_1[0u];
        uint gpuDecalsClustersCountersValue1 = g_gpuDecalsClustersCounters[gpuDecalsClustersSortingBuffer];

        g_gpuDecalsClustersCounters[gpuDecalsClustersSortingBuffer] = gpuDecalsClustersCountersValue1
            | fxo_shared_1_1Value << 16u;
    }
}

technique Sort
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
        ComputeShader = compile cs_5_0 fxo_entry0();
    }
}

