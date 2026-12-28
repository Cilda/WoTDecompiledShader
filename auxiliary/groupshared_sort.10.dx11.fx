// Decompiled by fxopack.

struct fxo_shared_0_0_element { uint words[2]; };
groupshared fxo_shared_0_0_element fxo_shared_0_0[128];
struct fxo_shared_1_0_element { uint words[2]; };
groupshared fxo_shared_1_0_element fxo_shared_1_0[256];
struct fxo_shared_2_0_element { uint words[2]; };
groupshared fxo_shared_2_0_element fxo_shared_2_0[512];
struct fxo_shared_3_0_element { uint words[2]; };
groupshared fxo_shared_3_0_element fxo_shared_3_0[1024];
struct fxo_shared_4_0_element { uint words[2]; };
groupshared fxo_shared_4_0_element fxo_shared_4_0[2048];
struct fxo_shared_5_0_element { uint words[2]; };
groupshared fxo_shared_5_0_element fxo_shared_5_0[4096];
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
uint g_keysCount;
uint2 g_lds128[128];
uint2 g_lds256[256];
uint2 g_lds512[512];
uint2 g_lds1024[1024];
uint2 g_lds2048[2048];
uint2 g_lds4096[4096];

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
RWStructuredBuffer<uint> g_keys;
RWStructuredBuffer<uint> g_values;

struct fxo_shared_0_2x1024_element { uint words[2]; };
groupshared fxo_shared_0_2x1024_element fxo_shared_0_2x1024[1024];

struct fxo_shared_0_2x128_element { uint words[2]; };
groupshared fxo_shared_0_2x128_element fxo_shared_0_2x128[128];

struct fxo_shared_0_2x2048_element { uint words[2]; };
groupshared fxo_shared_0_2x2048_element fxo_shared_0_2x2048[2048];

struct fxo_shared_0_2x256_element { uint words[2]; };
groupshared fxo_shared_0_2x256_element fxo_shared_0_2x256[256];

struct fxo_shared_0_2x4096_element { uint words[2]; };
groupshared fxo_shared_0_2x4096_element fxo_shared_0_2x4096[4096];

struct fxo_shared_0_2x512_element { uint words[2]; };
groupshared fxo_shared_0_2x512_element fxo_shared_0_2x512[512];

[numthreads(1024, 1, 1)]
void fxo_entry0(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint value = groupID.x * 1024u + groupIndex;
    bool condition = value < g_keysCount;
    uint keysValue = g_keys[value];
    uint valuesValue = g_values[value];

    fxo_shared_0_2x1024[value].words[0] = condition ? keysValue : 0xffffffffu;
    fxo_shared_0_2x1024[value].words[1] = condition ? valuesValue : 0xffffffffu;
    GroupMemoryBarrierWithGroupSync();

    uint value1 = groupIndex << 1u;
    uint value2 = groupIndex * 2u + 1u;
    uint value3 = value2 ^ 1u;
    uint fxo_shared_0_2x1024Value = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value1 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value2 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value3 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value < fxo_shared_0_2x1024Value2)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value2;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value3;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value1;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value4 = value1 & uint4(2044u, 2040u, 2032u, 2016u);
    uint value5 = ((groupIndex & 1u) | (value4.x & 0xfffffffeu)) + 2u;
    uint value6 = ((groupIndex & 3u) | (value4.y & 0xfffffffcu)) + 4u;
    uint value7 = ((groupIndex & 7u) | (value4.z & 0xfffffff8u)) + 8u;
    uint value8 = ((groupIndex & 15u) | (value4.w & 0xfffffff0u)) + 16u;
    uint value10 = value6 ^ 7u;
    uint2 value9 = value5 ^ uint2(3u, 2u);
    uint value11 = value7 ^ 15u;
    uint fxo_shared_0_2x1024Value4 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value5 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value6 = fxo_shared_0_2x1024[value9.x].words[0];
    uint fxo_shared_0_2x1024Value7 = fxo_shared_0_2x1024[value9.x].words[1];

    if (fxo_shared_0_2x1024Value4 < fxo_shared_0_2x1024Value6)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value6;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value7;
        fxo_shared_0_2x1024[value9.x].words[0] = fxo_shared_0_2x1024Value4;
        fxo_shared_0_2x1024[value9.x].words[1] = fxo_shared_0_2x1024Value5;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value8 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value9 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value10 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value11 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value8 < fxo_shared_0_2x1024Value10)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value10;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value11;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value8;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value9;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value12 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value13 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value14 = fxo_shared_0_2x1024[value10].words[0];
    uint fxo_shared_0_2x1024Value15 = fxo_shared_0_2x1024[value10].words[1];

    if (fxo_shared_0_2x1024Value12 < fxo_shared_0_2x1024Value14)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value14;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value15;
        fxo_shared_0_2x1024[value10].words[0] = fxo_shared_0_2x1024Value12;
        fxo_shared_0_2x1024[value10].words[1] = fxo_shared_0_2x1024Value13;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value16 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value17 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value18 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value19 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value16 < fxo_shared_0_2x1024Value18)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value18;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value19;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value16;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value17;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value20 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value21 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value22 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value23 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value20 < fxo_shared_0_2x1024Value22)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value22;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value23;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value20;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value21;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value24 = fxo_shared_0_2x1024[value7].words[0];
    uint fxo_shared_0_2x1024Value25 = fxo_shared_0_2x1024[value7].words[1];
    uint fxo_shared_0_2x1024Value26 = fxo_shared_0_2x1024[value11].words[0];
    uint fxo_shared_0_2x1024Value27 = fxo_shared_0_2x1024[value11].words[1];

    if (fxo_shared_0_2x1024Value24 < fxo_shared_0_2x1024Value26)
    {
        fxo_shared_0_2x1024[value7].words[0] = fxo_shared_0_2x1024Value26;
        fxo_shared_0_2x1024[value7].words[1] = fxo_shared_0_2x1024Value27;
        fxo_shared_0_2x1024[value11].words[0] = fxo_shared_0_2x1024Value24;
        fxo_shared_0_2x1024[value11].words[1] = fxo_shared_0_2x1024Value25;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value12 = value6 ^ 4u;
    uint value14 = value7 ^ 8u;
    uint2 value13 = value8 ^ uint2(31u, 16u);
    uint fxo_shared_0_2x1024Value28 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value29 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value30 = fxo_shared_0_2x1024[value12].words[0];
    uint fxo_shared_0_2x1024Value31 = fxo_shared_0_2x1024[value12].words[1];

    if (fxo_shared_0_2x1024Value28 < fxo_shared_0_2x1024Value30)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value30;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value31;
        fxo_shared_0_2x1024[value12].words[0] = fxo_shared_0_2x1024Value28;
        fxo_shared_0_2x1024[value12].words[1] = fxo_shared_0_2x1024Value29;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value32 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value33 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value34 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value35 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value32 < fxo_shared_0_2x1024Value34)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value34;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value35;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value32;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value33;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value36 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value37 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value38 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value39 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value36 < fxo_shared_0_2x1024Value38)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value38;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value39;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value36;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value37;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value40 = fxo_shared_0_2x1024[value8].words[0];
    uint fxo_shared_0_2x1024Value41 = fxo_shared_0_2x1024[value8].words[1];
    uint fxo_shared_0_2x1024Value42 = fxo_shared_0_2x1024[value13.x].words[0];
    uint fxo_shared_0_2x1024Value43 = fxo_shared_0_2x1024[value13.x].words[1];

    if (fxo_shared_0_2x1024Value40 < fxo_shared_0_2x1024Value42)
    {
        fxo_shared_0_2x1024[value8].words[0] = fxo_shared_0_2x1024Value42;
        fxo_shared_0_2x1024[value8].words[1] = fxo_shared_0_2x1024Value43;
        fxo_shared_0_2x1024[value13.x].words[0] = fxo_shared_0_2x1024Value40;
        fxo_shared_0_2x1024[value13.x].words[1] = fxo_shared_0_2x1024Value41;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value44 = fxo_shared_0_2x1024[value7].words[0];
    uint fxo_shared_0_2x1024Value45 = fxo_shared_0_2x1024[value7].words[1];
    uint fxo_shared_0_2x1024Value46 = fxo_shared_0_2x1024[value14].words[0];
    uint fxo_shared_0_2x1024Value47 = fxo_shared_0_2x1024[value14].words[1];

    if (fxo_shared_0_2x1024Value44 < fxo_shared_0_2x1024Value46)
    {
        fxo_shared_0_2x1024[value7].words[0] = fxo_shared_0_2x1024Value46;
        fxo_shared_0_2x1024[value7].words[1] = fxo_shared_0_2x1024Value47;
        fxo_shared_0_2x1024[value14].words[0] = fxo_shared_0_2x1024Value44;
        fxo_shared_0_2x1024[value14].words[1] = fxo_shared_0_2x1024Value45;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value48 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value49 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value50 = fxo_shared_0_2x1024[value12].words[0];
    uint fxo_shared_0_2x1024Value51 = fxo_shared_0_2x1024[value12].words[1];

    if (fxo_shared_0_2x1024Value48 < fxo_shared_0_2x1024Value50)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value50;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value51;
        fxo_shared_0_2x1024[value12].words[0] = fxo_shared_0_2x1024Value48;
        fxo_shared_0_2x1024[value12].words[1] = fxo_shared_0_2x1024Value49;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value52 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value53 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value54 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value55 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value52 < fxo_shared_0_2x1024Value54)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value54;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value55;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value52;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value53;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value56 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value57 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value58 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value59 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value56 < fxo_shared_0_2x1024Value58)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value58;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value59;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value56;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value57;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value15 = value1 & uint4(1984u, 1920u, 1792u, 1536u);
    uint value16 = ((groupIndex & 31u) | (value15.x & 0xffffffe0u)) + 32u;
    uint value17 = ((groupIndex & 63u) | (value15.y & 0xffffffc0u)) + 64u;
    uint value18 = ((groupIndex & 127u) | (value15.z & 0xffffff80u)) + 128u;
    uint value19 = ((groupIndex & 255u) | (value15.w & 0xffffff00u)) + 256u;
    uint value21 = value17 ^ 127u;
    uint2 value20 = value16 ^ uint2(63u, 32u);
    uint value22 = value18 ^ 255u;
    uint fxo_shared_0_2x1024Value60 = fxo_shared_0_2x1024[value16].words[0];
    uint fxo_shared_0_2x1024Value61 = fxo_shared_0_2x1024[value16].words[1];
    uint fxo_shared_0_2x1024Value62 = fxo_shared_0_2x1024[value20.x].words[0];
    uint fxo_shared_0_2x1024Value63 = fxo_shared_0_2x1024[value20.x].words[1];

    if (fxo_shared_0_2x1024Value60 < fxo_shared_0_2x1024Value62)
    {
        fxo_shared_0_2x1024[value16].words[0] = fxo_shared_0_2x1024Value62;
        fxo_shared_0_2x1024[value16].words[1] = fxo_shared_0_2x1024Value63;
        fxo_shared_0_2x1024[value20.x].words[0] = fxo_shared_0_2x1024Value60;
        fxo_shared_0_2x1024[value20.x].words[1] = fxo_shared_0_2x1024Value61;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value64 = fxo_shared_0_2x1024[value8].words[0];
    uint fxo_shared_0_2x1024Value65 = fxo_shared_0_2x1024[value8].words[1];
    uint fxo_shared_0_2x1024Value66 = fxo_shared_0_2x1024[value13.y].words[0];
    uint fxo_shared_0_2x1024Value67 = fxo_shared_0_2x1024[value13.y].words[1];

    if (fxo_shared_0_2x1024Value64 < fxo_shared_0_2x1024Value66)
    {
        fxo_shared_0_2x1024[value8].words[0] = fxo_shared_0_2x1024Value66;
        fxo_shared_0_2x1024[value8].words[1] = fxo_shared_0_2x1024Value67;
        fxo_shared_0_2x1024[value13.y].words[0] = fxo_shared_0_2x1024Value64;
        fxo_shared_0_2x1024[value13.y].words[1] = fxo_shared_0_2x1024Value65;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value68 = fxo_shared_0_2x1024[value7].words[0];
    uint fxo_shared_0_2x1024Value69 = fxo_shared_0_2x1024[value7].words[1];
    uint fxo_shared_0_2x1024Value70 = fxo_shared_0_2x1024[value14].words[0];
    uint fxo_shared_0_2x1024Value71 = fxo_shared_0_2x1024[value14].words[1];

    if (fxo_shared_0_2x1024Value68 < fxo_shared_0_2x1024Value70)
    {
        fxo_shared_0_2x1024[value7].words[0] = fxo_shared_0_2x1024Value70;
        fxo_shared_0_2x1024[value7].words[1] = fxo_shared_0_2x1024Value71;
        fxo_shared_0_2x1024[value14].words[0] = fxo_shared_0_2x1024Value68;
        fxo_shared_0_2x1024[value14].words[1] = fxo_shared_0_2x1024Value69;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value72 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value73 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value74 = fxo_shared_0_2x1024[value12].words[0];
    uint fxo_shared_0_2x1024Value75 = fxo_shared_0_2x1024[value12].words[1];

    if (fxo_shared_0_2x1024Value72 < fxo_shared_0_2x1024Value74)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value74;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value75;
        fxo_shared_0_2x1024[value12].words[0] = fxo_shared_0_2x1024Value72;
        fxo_shared_0_2x1024[value12].words[1] = fxo_shared_0_2x1024Value73;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value76 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value77 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value78 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value79 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value76 < fxo_shared_0_2x1024Value78)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value78;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value79;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value76;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value77;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value80 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value81 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value82 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value83 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value80 < fxo_shared_0_2x1024Value82)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value82;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value83;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value80;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value81;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value84 = fxo_shared_0_2x1024[value17].words[0];
    uint fxo_shared_0_2x1024Value85 = fxo_shared_0_2x1024[value17].words[1];
    uint fxo_shared_0_2x1024Value86 = fxo_shared_0_2x1024[value21].words[0];
    uint fxo_shared_0_2x1024Value87 = fxo_shared_0_2x1024[value21].words[1];

    if (fxo_shared_0_2x1024Value84 < fxo_shared_0_2x1024Value86)
    {
        fxo_shared_0_2x1024[value17].words[0] = fxo_shared_0_2x1024Value86;
        fxo_shared_0_2x1024[value17].words[1] = fxo_shared_0_2x1024Value87;
        fxo_shared_0_2x1024[value21].words[0] = fxo_shared_0_2x1024Value84;
        fxo_shared_0_2x1024[value21].words[1] = fxo_shared_0_2x1024Value85;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value88 = fxo_shared_0_2x1024[value16].words[0];
    uint fxo_shared_0_2x1024Value89 = fxo_shared_0_2x1024[value16].words[1];
    uint fxo_shared_0_2x1024Value90 = fxo_shared_0_2x1024[value20.y].words[0];
    uint fxo_shared_0_2x1024Value91 = fxo_shared_0_2x1024[value20.y].words[1];

    if (fxo_shared_0_2x1024Value88 < fxo_shared_0_2x1024Value90)
    {
        fxo_shared_0_2x1024[value16].words[0] = fxo_shared_0_2x1024Value90;
        fxo_shared_0_2x1024[value16].words[1] = fxo_shared_0_2x1024Value91;
        fxo_shared_0_2x1024[value20.y].words[0] = fxo_shared_0_2x1024Value88;
        fxo_shared_0_2x1024[value20.y].words[1] = fxo_shared_0_2x1024Value89;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value92 = fxo_shared_0_2x1024[value8].words[0];
    uint fxo_shared_0_2x1024Value93 = fxo_shared_0_2x1024[value8].words[1];
    uint fxo_shared_0_2x1024Value94 = fxo_shared_0_2x1024[value13.y].words[0];
    uint fxo_shared_0_2x1024Value95 = fxo_shared_0_2x1024[value13.y].words[1];

    if (fxo_shared_0_2x1024Value92 < fxo_shared_0_2x1024Value94)
    {
        fxo_shared_0_2x1024[value8].words[0] = fxo_shared_0_2x1024Value94;
        fxo_shared_0_2x1024[value8].words[1] = fxo_shared_0_2x1024Value95;
        fxo_shared_0_2x1024[value13.y].words[0] = fxo_shared_0_2x1024Value92;
        fxo_shared_0_2x1024[value13.y].words[1] = fxo_shared_0_2x1024Value93;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value96 = fxo_shared_0_2x1024[value7].words[0];
    uint fxo_shared_0_2x1024Value97 = fxo_shared_0_2x1024[value7].words[1];
    uint fxo_shared_0_2x1024Value98 = fxo_shared_0_2x1024[value14].words[0];
    uint fxo_shared_0_2x1024Value99 = fxo_shared_0_2x1024[value14].words[1];

    if (fxo_shared_0_2x1024Value96 < fxo_shared_0_2x1024Value98)
    {
        fxo_shared_0_2x1024[value7].words[0] = fxo_shared_0_2x1024Value98;
        fxo_shared_0_2x1024[value7].words[1] = fxo_shared_0_2x1024Value99;
        fxo_shared_0_2x1024[value14].words[0] = fxo_shared_0_2x1024Value96;
        fxo_shared_0_2x1024[value14].words[1] = fxo_shared_0_2x1024Value97;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value100 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value101 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value102 = fxo_shared_0_2x1024[value12].words[0];
    uint fxo_shared_0_2x1024Value103 = fxo_shared_0_2x1024[value12].words[1];

    if (fxo_shared_0_2x1024Value100 < fxo_shared_0_2x1024Value102)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value102;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value103;
        fxo_shared_0_2x1024[value12].words[0] = fxo_shared_0_2x1024Value100;
        fxo_shared_0_2x1024[value12].words[1] = fxo_shared_0_2x1024Value101;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value104 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value105 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value106 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value107 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value104 < fxo_shared_0_2x1024Value106)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value106;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value107;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value104;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value105;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value108 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value109 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value110 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value111 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value108 < fxo_shared_0_2x1024Value110)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value110;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value111;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value108;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value109;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value112 = fxo_shared_0_2x1024[value18].words[0];
    uint fxo_shared_0_2x1024Value113 = fxo_shared_0_2x1024[value18].words[1];
    uint fxo_shared_0_2x1024Value114 = fxo_shared_0_2x1024[value22].words[0];
    uint fxo_shared_0_2x1024Value115 = fxo_shared_0_2x1024[value22].words[1];

    if (fxo_shared_0_2x1024Value112 < fxo_shared_0_2x1024Value114)
    {
        fxo_shared_0_2x1024[value18].words[0] = fxo_shared_0_2x1024Value114;
        fxo_shared_0_2x1024[value18].words[1] = fxo_shared_0_2x1024Value115;
        fxo_shared_0_2x1024[value22].words[0] = fxo_shared_0_2x1024Value112;
        fxo_shared_0_2x1024[value22].words[1] = fxo_shared_0_2x1024Value113;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value23 = value17 ^ 64u;
    uint value25 = value18 ^ 128u;
    uint2 value24 = value19 ^ uint2(511u, 256u);
    uint fxo_shared_0_2x1024Value116 = fxo_shared_0_2x1024[value17].words[0];
    uint fxo_shared_0_2x1024Value117 = fxo_shared_0_2x1024[value17].words[1];
    uint fxo_shared_0_2x1024Value118 = fxo_shared_0_2x1024[value23].words[0];
    uint fxo_shared_0_2x1024Value119 = fxo_shared_0_2x1024[value23].words[1];

    if (fxo_shared_0_2x1024Value116 < fxo_shared_0_2x1024Value118)
    {
        fxo_shared_0_2x1024[value17].words[0] = fxo_shared_0_2x1024Value118;
        fxo_shared_0_2x1024[value17].words[1] = fxo_shared_0_2x1024Value119;
        fxo_shared_0_2x1024[value23].words[0] = fxo_shared_0_2x1024Value116;
        fxo_shared_0_2x1024[value23].words[1] = fxo_shared_0_2x1024Value117;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value120 = fxo_shared_0_2x1024[value16].words[0];
    uint fxo_shared_0_2x1024Value121 = fxo_shared_0_2x1024[value16].words[1];
    uint fxo_shared_0_2x1024Value122 = fxo_shared_0_2x1024[value20.y].words[0];
    uint fxo_shared_0_2x1024Value123 = fxo_shared_0_2x1024[value20.y].words[1];

    if (fxo_shared_0_2x1024Value120 < fxo_shared_0_2x1024Value122)
    {
        fxo_shared_0_2x1024[value16].words[0] = fxo_shared_0_2x1024Value122;
        fxo_shared_0_2x1024[value16].words[1] = fxo_shared_0_2x1024Value123;
        fxo_shared_0_2x1024[value20.y].words[0] = fxo_shared_0_2x1024Value120;
        fxo_shared_0_2x1024[value20.y].words[1] = fxo_shared_0_2x1024Value121;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value124 = fxo_shared_0_2x1024[value8].words[0];
    uint fxo_shared_0_2x1024Value125 = fxo_shared_0_2x1024[value8].words[1];
    uint fxo_shared_0_2x1024Value126 = fxo_shared_0_2x1024[value13.y].words[0];
    uint fxo_shared_0_2x1024Value127 = fxo_shared_0_2x1024[value13.y].words[1];

    if (fxo_shared_0_2x1024Value124 < fxo_shared_0_2x1024Value126)
    {
        fxo_shared_0_2x1024[value8].words[0] = fxo_shared_0_2x1024Value126;
        fxo_shared_0_2x1024[value8].words[1] = fxo_shared_0_2x1024Value127;
        fxo_shared_0_2x1024[value13.y].words[0] = fxo_shared_0_2x1024Value124;
        fxo_shared_0_2x1024[value13.y].words[1] = fxo_shared_0_2x1024Value125;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value128 = fxo_shared_0_2x1024[value7].words[0];
    uint fxo_shared_0_2x1024Value129 = fxo_shared_0_2x1024[value7].words[1];
    uint fxo_shared_0_2x1024Value130 = fxo_shared_0_2x1024[value14].words[0];
    uint fxo_shared_0_2x1024Value131 = fxo_shared_0_2x1024[value14].words[1];

    if (fxo_shared_0_2x1024Value128 < fxo_shared_0_2x1024Value130)
    {
        fxo_shared_0_2x1024[value7].words[0] = fxo_shared_0_2x1024Value130;
        fxo_shared_0_2x1024[value7].words[1] = fxo_shared_0_2x1024Value131;
        fxo_shared_0_2x1024[value14].words[0] = fxo_shared_0_2x1024Value128;
        fxo_shared_0_2x1024[value14].words[1] = fxo_shared_0_2x1024Value129;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value132 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value133 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value134 = fxo_shared_0_2x1024[value12].words[0];
    uint fxo_shared_0_2x1024Value135 = fxo_shared_0_2x1024[value12].words[1];

    if (fxo_shared_0_2x1024Value132 < fxo_shared_0_2x1024Value134)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value134;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value135;
        fxo_shared_0_2x1024[value12].words[0] = fxo_shared_0_2x1024Value132;
        fxo_shared_0_2x1024[value12].words[1] = fxo_shared_0_2x1024Value133;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value136 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value137 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value138 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value139 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value136 < fxo_shared_0_2x1024Value138)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value138;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value139;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value136;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value137;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value140 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value141 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value142 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value143 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value140 < fxo_shared_0_2x1024Value142)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value142;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value143;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value140;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value141;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value144 = fxo_shared_0_2x1024[value19].words[0];
    uint fxo_shared_0_2x1024Value145 = fxo_shared_0_2x1024[value19].words[1];
    uint fxo_shared_0_2x1024Value146 = fxo_shared_0_2x1024[value24.x].words[0];
    uint fxo_shared_0_2x1024Value147 = fxo_shared_0_2x1024[value24.x].words[1];

    if (fxo_shared_0_2x1024Value144 < fxo_shared_0_2x1024Value146)
    {
        fxo_shared_0_2x1024[value19].words[0] = fxo_shared_0_2x1024Value146;
        fxo_shared_0_2x1024[value19].words[1] = fxo_shared_0_2x1024Value147;
        fxo_shared_0_2x1024[value24.x].words[0] = fxo_shared_0_2x1024Value144;
        fxo_shared_0_2x1024[value24.x].words[1] = fxo_shared_0_2x1024Value145;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value148 = fxo_shared_0_2x1024[value18].words[0];
    uint fxo_shared_0_2x1024Value149 = fxo_shared_0_2x1024[value18].words[1];
    uint fxo_shared_0_2x1024Value150 = fxo_shared_0_2x1024[value25].words[0];
    uint fxo_shared_0_2x1024Value151 = fxo_shared_0_2x1024[value25].words[1];

    if (fxo_shared_0_2x1024Value148 < fxo_shared_0_2x1024Value150)
    {
        fxo_shared_0_2x1024[value18].words[0] = fxo_shared_0_2x1024Value150;
        fxo_shared_0_2x1024[value18].words[1] = fxo_shared_0_2x1024Value151;
        fxo_shared_0_2x1024[value25].words[0] = fxo_shared_0_2x1024Value148;
        fxo_shared_0_2x1024[value25].words[1] = fxo_shared_0_2x1024Value149;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value152 = fxo_shared_0_2x1024[value17].words[0];
    uint fxo_shared_0_2x1024Value153 = fxo_shared_0_2x1024[value17].words[1];
    uint fxo_shared_0_2x1024Value154 = fxo_shared_0_2x1024[value23].words[0];
    uint fxo_shared_0_2x1024Value155 = fxo_shared_0_2x1024[value23].words[1];

    if (fxo_shared_0_2x1024Value152 < fxo_shared_0_2x1024Value154)
    {
        fxo_shared_0_2x1024[value17].words[0] = fxo_shared_0_2x1024Value154;
        fxo_shared_0_2x1024[value17].words[1] = fxo_shared_0_2x1024Value155;
        fxo_shared_0_2x1024[value23].words[0] = fxo_shared_0_2x1024Value152;
        fxo_shared_0_2x1024[value23].words[1] = fxo_shared_0_2x1024Value153;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value156 = fxo_shared_0_2x1024[value16].words[0];
    uint fxo_shared_0_2x1024Value157 = fxo_shared_0_2x1024[value16].words[1];
    uint fxo_shared_0_2x1024Value158 = fxo_shared_0_2x1024[value20.y].words[0];
    uint fxo_shared_0_2x1024Value159 = fxo_shared_0_2x1024[value20.y].words[1];

    if (fxo_shared_0_2x1024Value156 < fxo_shared_0_2x1024Value158)
    {
        fxo_shared_0_2x1024[value16].words[0] = fxo_shared_0_2x1024Value158;
        fxo_shared_0_2x1024[value16].words[1] = fxo_shared_0_2x1024Value159;
        fxo_shared_0_2x1024[value20.y].words[0] = fxo_shared_0_2x1024Value156;
        fxo_shared_0_2x1024[value20.y].words[1] = fxo_shared_0_2x1024Value157;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value160 = fxo_shared_0_2x1024[value8].words[0];
    uint fxo_shared_0_2x1024Value161 = fxo_shared_0_2x1024[value8].words[1];
    uint fxo_shared_0_2x1024Value162 = fxo_shared_0_2x1024[value13.y].words[0];
    uint fxo_shared_0_2x1024Value163 = fxo_shared_0_2x1024[value13.y].words[1];

    if (fxo_shared_0_2x1024Value160 < fxo_shared_0_2x1024Value162)
    {
        fxo_shared_0_2x1024[value8].words[0] = fxo_shared_0_2x1024Value162;
        fxo_shared_0_2x1024[value8].words[1] = fxo_shared_0_2x1024Value163;
        fxo_shared_0_2x1024[value13.y].words[0] = fxo_shared_0_2x1024Value160;
        fxo_shared_0_2x1024[value13.y].words[1] = fxo_shared_0_2x1024Value161;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value164 = fxo_shared_0_2x1024[value7].words[0];
    uint fxo_shared_0_2x1024Value165 = fxo_shared_0_2x1024[value7].words[1];
    uint fxo_shared_0_2x1024Value166 = fxo_shared_0_2x1024[value14].words[0];
    uint fxo_shared_0_2x1024Value167 = fxo_shared_0_2x1024[value14].words[1];

    if (fxo_shared_0_2x1024Value164 < fxo_shared_0_2x1024Value166)
    {
        fxo_shared_0_2x1024[value7].words[0] = fxo_shared_0_2x1024Value166;
        fxo_shared_0_2x1024[value7].words[1] = fxo_shared_0_2x1024Value167;
        fxo_shared_0_2x1024[value14].words[0] = fxo_shared_0_2x1024Value164;
        fxo_shared_0_2x1024[value14].words[1] = fxo_shared_0_2x1024Value165;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value168 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value169 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value170 = fxo_shared_0_2x1024[value12].words[0];
    uint fxo_shared_0_2x1024Value171 = fxo_shared_0_2x1024[value12].words[1];

    if (fxo_shared_0_2x1024Value168 < fxo_shared_0_2x1024Value170)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value170;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value171;
        fxo_shared_0_2x1024[value12].words[0] = fxo_shared_0_2x1024Value168;
        fxo_shared_0_2x1024[value12].words[1] = fxo_shared_0_2x1024Value169;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value172 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value173 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value174 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value175 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value172 < fxo_shared_0_2x1024Value174)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value174;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value175;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value172;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value173;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value176 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value177 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value178 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value179 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value176 < fxo_shared_0_2x1024Value178)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value178;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value179;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value176;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value177;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value26 = ((groupIndex & 511u) | (value1 & 1024u & 0xfffffe00u)) + 512u;
    uint value27 = value26 ^ 1023u;
    uint fxo_shared_0_2x1024Value180 = fxo_shared_0_2x1024[value26].words[0];
    uint fxo_shared_0_2x1024Value181 = fxo_shared_0_2x1024[value26].words[1];
    uint fxo_shared_0_2x1024Value182 = fxo_shared_0_2x1024[value27].words[0];
    uint fxo_shared_0_2x1024Value183 = fxo_shared_0_2x1024[value27].words[1];

    if (fxo_shared_0_2x1024Value180 < fxo_shared_0_2x1024Value182)
    {
        fxo_shared_0_2x1024[value26].words[0] = fxo_shared_0_2x1024Value182;
        fxo_shared_0_2x1024[value26].words[1] = fxo_shared_0_2x1024Value183;
        fxo_shared_0_2x1024[value27].words[0] = fxo_shared_0_2x1024Value180;
        fxo_shared_0_2x1024[value27].words[1] = fxo_shared_0_2x1024Value181;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value184 = fxo_shared_0_2x1024[value19].words[0];
    uint fxo_shared_0_2x1024Value185 = fxo_shared_0_2x1024[value19].words[1];
    uint fxo_shared_0_2x1024Value186 = fxo_shared_0_2x1024[value24.y].words[0];
    uint fxo_shared_0_2x1024Value187 = fxo_shared_0_2x1024[value24.y].words[1];

    if (fxo_shared_0_2x1024Value184 < fxo_shared_0_2x1024Value186)
    {
        fxo_shared_0_2x1024[value19].words[0] = fxo_shared_0_2x1024Value186;
        fxo_shared_0_2x1024[value19].words[1] = fxo_shared_0_2x1024Value187;
        fxo_shared_0_2x1024[value24.y].words[0] = fxo_shared_0_2x1024Value184;
        fxo_shared_0_2x1024[value24.y].words[1] = fxo_shared_0_2x1024Value185;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value188 = fxo_shared_0_2x1024[value18].words[0];
    uint fxo_shared_0_2x1024Value189 = fxo_shared_0_2x1024[value18].words[1];
    uint fxo_shared_0_2x1024Value190 = fxo_shared_0_2x1024[value25].words[0];
    uint fxo_shared_0_2x1024Value191 = fxo_shared_0_2x1024[value25].words[1];

    if (fxo_shared_0_2x1024Value188 < fxo_shared_0_2x1024Value190)
    {
        fxo_shared_0_2x1024[value18].words[0] = fxo_shared_0_2x1024Value190;
        fxo_shared_0_2x1024[value18].words[1] = fxo_shared_0_2x1024Value191;
        fxo_shared_0_2x1024[value25].words[0] = fxo_shared_0_2x1024Value188;
        fxo_shared_0_2x1024[value25].words[1] = fxo_shared_0_2x1024Value189;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value192 = fxo_shared_0_2x1024[value17].words[0];
    uint fxo_shared_0_2x1024Value193 = fxo_shared_0_2x1024[value17].words[1];
    uint fxo_shared_0_2x1024Value194 = fxo_shared_0_2x1024[value23].words[0];
    uint fxo_shared_0_2x1024Value195 = fxo_shared_0_2x1024[value23].words[1];

    if (fxo_shared_0_2x1024Value192 < fxo_shared_0_2x1024Value194)
    {
        fxo_shared_0_2x1024[value17].words[0] = fxo_shared_0_2x1024Value194;
        fxo_shared_0_2x1024[value17].words[1] = fxo_shared_0_2x1024Value195;
        fxo_shared_0_2x1024[value23].words[0] = fxo_shared_0_2x1024Value192;
        fxo_shared_0_2x1024[value23].words[1] = fxo_shared_0_2x1024Value193;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value196 = fxo_shared_0_2x1024[value16].words[0];
    uint fxo_shared_0_2x1024Value197 = fxo_shared_0_2x1024[value16].words[1];
    uint fxo_shared_0_2x1024Value198 = fxo_shared_0_2x1024[value20.y].words[0];
    uint fxo_shared_0_2x1024Value199 = fxo_shared_0_2x1024[value20.y].words[1];

    if (fxo_shared_0_2x1024Value196 < fxo_shared_0_2x1024Value198)
    {
        fxo_shared_0_2x1024[value16].words[0] = fxo_shared_0_2x1024Value198;
        fxo_shared_0_2x1024[value16].words[1] = fxo_shared_0_2x1024Value199;
        fxo_shared_0_2x1024[value20.y].words[0] = fxo_shared_0_2x1024Value196;
        fxo_shared_0_2x1024[value20.y].words[1] = fxo_shared_0_2x1024Value197;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value200 = fxo_shared_0_2x1024[value8].words[0];
    uint fxo_shared_0_2x1024Value201 = fxo_shared_0_2x1024[value8].words[1];
    uint fxo_shared_0_2x1024Value202 = fxo_shared_0_2x1024[value13.y].words[0];
    uint fxo_shared_0_2x1024Value203 = fxo_shared_0_2x1024[value13.y].words[1];

    if (fxo_shared_0_2x1024Value200 < fxo_shared_0_2x1024Value202)
    {
        fxo_shared_0_2x1024[value8].words[0] = fxo_shared_0_2x1024Value202;
        fxo_shared_0_2x1024[value8].words[1] = fxo_shared_0_2x1024Value203;
        fxo_shared_0_2x1024[value13.y].words[0] = fxo_shared_0_2x1024Value200;
        fxo_shared_0_2x1024[value13.y].words[1] = fxo_shared_0_2x1024Value201;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value204 = fxo_shared_0_2x1024[value7].words[0];
    uint fxo_shared_0_2x1024Value205 = fxo_shared_0_2x1024[value7].words[1];
    uint fxo_shared_0_2x1024Value206 = fxo_shared_0_2x1024[value14].words[0];
    uint fxo_shared_0_2x1024Value207 = fxo_shared_0_2x1024[value14].words[1];

    if (fxo_shared_0_2x1024Value204 < fxo_shared_0_2x1024Value206)
    {
        fxo_shared_0_2x1024[value7].words[0] = fxo_shared_0_2x1024Value206;
        fxo_shared_0_2x1024[value7].words[1] = fxo_shared_0_2x1024Value207;
        fxo_shared_0_2x1024[value14].words[0] = fxo_shared_0_2x1024Value204;
        fxo_shared_0_2x1024[value14].words[1] = fxo_shared_0_2x1024Value205;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value208 = fxo_shared_0_2x1024[value6].words[0];
    uint fxo_shared_0_2x1024Value209 = fxo_shared_0_2x1024[value6].words[1];
    uint fxo_shared_0_2x1024Value210 = fxo_shared_0_2x1024[value12].words[0];
    uint fxo_shared_0_2x1024Value211 = fxo_shared_0_2x1024[value12].words[1];

    if (fxo_shared_0_2x1024Value208 < fxo_shared_0_2x1024Value210)
    {
        fxo_shared_0_2x1024[value6].words[0] = fxo_shared_0_2x1024Value210;
        fxo_shared_0_2x1024[value6].words[1] = fxo_shared_0_2x1024Value211;
        fxo_shared_0_2x1024[value12].words[0] = fxo_shared_0_2x1024Value208;
        fxo_shared_0_2x1024[value12].words[1] = fxo_shared_0_2x1024Value209;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value212 = fxo_shared_0_2x1024[value5].words[0];
    uint fxo_shared_0_2x1024Value213 = fxo_shared_0_2x1024[value5].words[1];
    uint fxo_shared_0_2x1024Value214 = fxo_shared_0_2x1024[value9.y].words[0];
    uint fxo_shared_0_2x1024Value215 = fxo_shared_0_2x1024[value9.y].words[1];

    if (fxo_shared_0_2x1024Value212 < fxo_shared_0_2x1024Value214)
    {
        fxo_shared_0_2x1024[value5].words[0] = fxo_shared_0_2x1024Value214;
        fxo_shared_0_2x1024[value5].words[1] = fxo_shared_0_2x1024Value215;
        fxo_shared_0_2x1024[value9.y].words[0] = fxo_shared_0_2x1024Value212;
        fxo_shared_0_2x1024[value9.y].words[1] = fxo_shared_0_2x1024Value213;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value216 = fxo_shared_0_2x1024[value2].words[0];
    uint fxo_shared_0_2x1024Value217 = fxo_shared_0_2x1024[value2].words[1];
    uint fxo_shared_0_2x1024Value218 = fxo_shared_0_2x1024[value3].words[0];
    uint fxo_shared_0_2x1024Value219 = fxo_shared_0_2x1024[value3].words[1];

    if (fxo_shared_0_2x1024Value216 < fxo_shared_0_2x1024Value218)
    {
        fxo_shared_0_2x1024[value2].words[0] = fxo_shared_0_2x1024Value218;
        fxo_shared_0_2x1024[value2].words[1] = fxo_shared_0_2x1024Value219;
        fxo_shared_0_2x1024[value3].words[0] = fxo_shared_0_2x1024Value216;
        fxo_shared_0_2x1024[value3].words[1] = fxo_shared_0_2x1024Value217;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x1024Value220 = fxo_shared_0_2x1024[value].words[0];
    uint fxo_shared_0_2x1024Value221 = fxo_shared_0_2x1024[value].words[1];

    g_keys[value] = fxo_shared_0_2x1024Value220;
    g_values[value] = fxo_shared_0_2x1024Value221;
}

[numthreads(128, 1, 1)]
void fxo_entry1(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint value = groupID.x * 128u + groupIndex;
    bool condition = value < g_keysCount;
    uint keysValue = g_keys[value];
    uint valuesValue = g_values[value];

    fxo_shared_0_2x128[value].words[0] = condition ? keysValue : 0xffffffffu;
    fxo_shared_0_2x128[value].words[1] = condition ? valuesValue : 0xffffffffu;
    GroupMemoryBarrierWithGroupSync();

    uint value1 = groupIndex << 1u;
    uint value2 = groupIndex * 2u + 1u;
    uint value3 = value2 ^ 1u;
    uint fxo_shared_0_2x128Value = fxo_shared_0_2x128[value2].words[0];
    uint fxo_shared_0_2x128Value1 = fxo_shared_0_2x128[value2].words[1];
    uint fxo_shared_0_2x128Value2 = fxo_shared_0_2x128[value3].words[0];
    uint fxo_shared_0_2x128Value3 = fxo_shared_0_2x128[value3].words[1];

    if (fxo_shared_0_2x128Value < fxo_shared_0_2x128Value2)
    {
        fxo_shared_0_2x128[value2].words[0] = fxo_shared_0_2x128Value2;
        fxo_shared_0_2x128[value2].words[1] = fxo_shared_0_2x128Value3;
        fxo_shared_0_2x128[value3].words[0] = fxo_shared_0_2x128Value;
        fxo_shared_0_2x128[value3].words[1] = fxo_shared_0_2x128Value1;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value4 = value1 & uint4(252u, 248u, 240u, 224u);
    uint value5 = ((groupIndex & 1u) | (value4.x & 0xfffffffeu)) + 2u;
    uint value6 = ((groupIndex & 3u) | (value4.y & 0xfffffffcu)) + 4u;
    uint value7 = ((groupIndex & 7u) | (value4.z & 0xfffffff8u)) + 8u;
    uint value8 = ((groupIndex & 15u) | (value4.w & 0xfffffff0u)) + 16u;
    uint value10 = value6 ^ 7u;
    uint2 value9 = value5 ^ uint2(3u, 2u);
    uint value11 = value7 ^ 15u;
    uint fxo_shared_0_2x128Value4 = fxo_shared_0_2x128[value5].words[0];
    uint fxo_shared_0_2x128Value5 = fxo_shared_0_2x128[value5].words[1];
    uint fxo_shared_0_2x128Value6 = fxo_shared_0_2x128[value9.x].words[0];
    uint fxo_shared_0_2x128Value7 = fxo_shared_0_2x128[value9.x].words[1];

    if (fxo_shared_0_2x128Value4 < fxo_shared_0_2x128Value6)
    {
        fxo_shared_0_2x128[value5].words[0] = fxo_shared_0_2x128Value6;
        fxo_shared_0_2x128[value5].words[1] = fxo_shared_0_2x128Value7;
        fxo_shared_0_2x128[value9.x].words[0] = fxo_shared_0_2x128Value4;
        fxo_shared_0_2x128[value9.x].words[1] = fxo_shared_0_2x128Value5;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value8 = fxo_shared_0_2x128[value2].words[0];
    uint fxo_shared_0_2x128Value9 = fxo_shared_0_2x128[value2].words[1];
    uint fxo_shared_0_2x128Value10 = fxo_shared_0_2x128[value3].words[0];
    uint fxo_shared_0_2x128Value11 = fxo_shared_0_2x128[value3].words[1];

    if (fxo_shared_0_2x128Value8 < fxo_shared_0_2x128Value10)
    {
        fxo_shared_0_2x128[value2].words[0] = fxo_shared_0_2x128Value10;
        fxo_shared_0_2x128[value2].words[1] = fxo_shared_0_2x128Value11;
        fxo_shared_0_2x128[value3].words[0] = fxo_shared_0_2x128Value8;
        fxo_shared_0_2x128[value3].words[1] = fxo_shared_0_2x128Value9;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value12 = fxo_shared_0_2x128[value6].words[0];
    uint fxo_shared_0_2x128Value13 = fxo_shared_0_2x128[value6].words[1];
    uint fxo_shared_0_2x128Value14 = fxo_shared_0_2x128[value10].words[0];
    uint fxo_shared_0_2x128Value15 = fxo_shared_0_2x128[value10].words[1];

    if (fxo_shared_0_2x128Value12 < fxo_shared_0_2x128Value14)
    {
        fxo_shared_0_2x128[value6].words[0] = fxo_shared_0_2x128Value14;
        fxo_shared_0_2x128[value6].words[1] = fxo_shared_0_2x128Value15;
        fxo_shared_0_2x128[value10].words[0] = fxo_shared_0_2x128Value12;
        fxo_shared_0_2x128[value10].words[1] = fxo_shared_0_2x128Value13;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value16 = fxo_shared_0_2x128[value5].words[0];
    uint fxo_shared_0_2x128Value17 = fxo_shared_0_2x128[value5].words[1];
    uint fxo_shared_0_2x128Value18 = fxo_shared_0_2x128[value9.y].words[0];
    uint fxo_shared_0_2x128Value19 = fxo_shared_0_2x128[value9.y].words[1];

    if (fxo_shared_0_2x128Value16 < fxo_shared_0_2x128Value18)
    {
        fxo_shared_0_2x128[value5].words[0] = fxo_shared_0_2x128Value18;
        fxo_shared_0_2x128[value5].words[1] = fxo_shared_0_2x128Value19;
        fxo_shared_0_2x128[value9.y].words[0] = fxo_shared_0_2x128Value16;
        fxo_shared_0_2x128[value9.y].words[1] = fxo_shared_0_2x128Value17;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value20 = fxo_shared_0_2x128[value2].words[0];
    uint fxo_shared_0_2x128Value21 = fxo_shared_0_2x128[value2].words[1];
    uint fxo_shared_0_2x128Value22 = fxo_shared_0_2x128[value3].words[0];
    uint fxo_shared_0_2x128Value23 = fxo_shared_0_2x128[value3].words[1];

    if (fxo_shared_0_2x128Value20 < fxo_shared_0_2x128Value22)
    {
        fxo_shared_0_2x128[value2].words[0] = fxo_shared_0_2x128Value22;
        fxo_shared_0_2x128[value2].words[1] = fxo_shared_0_2x128Value23;
        fxo_shared_0_2x128[value3].words[0] = fxo_shared_0_2x128Value20;
        fxo_shared_0_2x128[value3].words[1] = fxo_shared_0_2x128Value21;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value24 = fxo_shared_0_2x128[value7].words[0];
    uint fxo_shared_0_2x128Value25 = fxo_shared_0_2x128[value7].words[1];
    uint fxo_shared_0_2x128Value26 = fxo_shared_0_2x128[value11].words[0];
    uint fxo_shared_0_2x128Value27 = fxo_shared_0_2x128[value11].words[1];

    if (fxo_shared_0_2x128Value24 < fxo_shared_0_2x128Value26)
    {
        fxo_shared_0_2x128[value7].words[0] = fxo_shared_0_2x128Value26;
        fxo_shared_0_2x128[value7].words[1] = fxo_shared_0_2x128Value27;
        fxo_shared_0_2x128[value11].words[0] = fxo_shared_0_2x128Value24;
        fxo_shared_0_2x128[value11].words[1] = fxo_shared_0_2x128Value25;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value12 = value6 ^ 4u;
    uint value14 = value7 ^ 8u;
    uint2 value13 = value8 ^ uint2(31u, 16u);
    uint fxo_shared_0_2x128Value28 = fxo_shared_0_2x128[value6].words[0];
    uint fxo_shared_0_2x128Value29 = fxo_shared_0_2x128[value6].words[1];
    uint fxo_shared_0_2x128Value30 = fxo_shared_0_2x128[value12].words[0];
    uint fxo_shared_0_2x128Value31 = fxo_shared_0_2x128[value12].words[1];

    if (fxo_shared_0_2x128Value28 < fxo_shared_0_2x128Value30)
    {
        fxo_shared_0_2x128[value6].words[0] = fxo_shared_0_2x128Value30;
        fxo_shared_0_2x128[value6].words[1] = fxo_shared_0_2x128Value31;
        fxo_shared_0_2x128[value12].words[0] = fxo_shared_0_2x128Value28;
        fxo_shared_0_2x128[value12].words[1] = fxo_shared_0_2x128Value29;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value32 = fxo_shared_0_2x128[value5].words[0];
    uint fxo_shared_0_2x128Value33 = fxo_shared_0_2x128[value5].words[1];
    uint fxo_shared_0_2x128Value34 = fxo_shared_0_2x128[value9.y].words[0];
    uint fxo_shared_0_2x128Value35 = fxo_shared_0_2x128[value9.y].words[1];

    if (fxo_shared_0_2x128Value32 < fxo_shared_0_2x128Value34)
    {
        fxo_shared_0_2x128[value5].words[0] = fxo_shared_0_2x128Value34;
        fxo_shared_0_2x128[value5].words[1] = fxo_shared_0_2x128Value35;
        fxo_shared_0_2x128[value9.y].words[0] = fxo_shared_0_2x128Value32;
        fxo_shared_0_2x128[value9.y].words[1] = fxo_shared_0_2x128Value33;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value36 = fxo_shared_0_2x128[value2].words[0];
    uint fxo_shared_0_2x128Value37 = fxo_shared_0_2x128[value2].words[1];
    uint fxo_shared_0_2x128Value38 = fxo_shared_0_2x128[value3].words[0];
    uint fxo_shared_0_2x128Value39 = fxo_shared_0_2x128[value3].words[1];

    if (fxo_shared_0_2x128Value36 < fxo_shared_0_2x128Value38)
    {
        fxo_shared_0_2x128[value2].words[0] = fxo_shared_0_2x128Value38;
        fxo_shared_0_2x128[value2].words[1] = fxo_shared_0_2x128Value39;
        fxo_shared_0_2x128[value3].words[0] = fxo_shared_0_2x128Value36;
        fxo_shared_0_2x128[value3].words[1] = fxo_shared_0_2x128Value37;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value40 = fxo_shared_0_2x128[value8].words[0];
    uint fxo_shared_0_2x128Value41 = fxo_shared_0_2x128[value8].words[1];
    uint fxo_shared_0_2x128Value42 = fxo_shared_0_2x128[value13.x].words[0];
    uint fxo_shared_0_2x128Value43 = fxo_shared_0_2x128[value13.x].words[1];

    if (fxo_shared_0_2x128Value40 < fxo_shared_0_2x128Value42)
    {
        fxo_shared_0_2x128[value8].words[0] = fxo_shared_0_2x128Value42;
        fxo_shared_0_2x128[value8].words[1] = fxo_shared_0_2x128Value43;
        fxo_shared_0_2x128[value13.x].words[0] = fxo_shared_0_2x128Value40;
        fxo_shared_0_2x128[value13.x].words[1] = fxo_shared_0_2x128Value41;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value44 = fxo_shared_0_2x128[value7].words[0];
    uint fxo_shared_0_2x128Value45 = fxo_shared_0_2x128[value7].words[1];
    uint fxo_shared_0_2x128Value46 = fxo_shared_0_2x128[value14].words[0];
    uint fxo_shared_0_2x128Value47 = fxo_shared_0_2x128[value14].words[1];

    if (fxo_shared_0_2x128Value44 < fxo_shared_0_2x128Value46)
    {
        fxo_shared_0_2x128[value7].words[0] = fxo_shared_0_2x128Value46;
        fxo_shared_0_2x128[value7].words[1] = fxo_shared_0_2x128Value47;
        fxo_shared_0_2x128[value14].words[0] = fxo_shared_0_2x128Value44;
        fxo_shared_0_2x128[value14].words[1] = fxo_shared_0_2x128Value45;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value48 = fxo_shared_0_2x128[value6].words[0];
    uint fxo_shared_0_2x128Value49 = fxo_shared_0_2x128[value6].words[1];
    uint fxo_shared_0_2x128Value50 = fxo_shared_0_2x128[value12].words[0];
    uint fxo_shared_0_2x128Value51 = fxo_shared_0_2x128[value12].words[1];

    if (fxo_shared_0_2x128Value48 < fxo_shared_0_2x128Value50)
    {
        fxo_shared_0_2x128[value6].words[0] = fxo_shared_0_2x128Value50;
        fxo_shared_0_2x128[value6].words[1] = fxo_shared_0_2x128Value51;
        fxo_shared_0_2x128[value12].words[0] = fxo_shared_0_2x128Value48;
        fxo_shared_0_2x128[value12].words[1] = fxo_shared_0_2x128Value49;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value52 = fxo_shared_0_2x128[value5].words[0];
    uint fxo_shared_0_2x128Value53 = fxo_shared_0_2x128[value5].words[1];
    uint fxo_shared_0_2x128Value54 = fxo_shared_0_2x128[value9.y].words[0];
    uint fxo_shared_0_2x128Value55 = fxo_shared_0_2x128[value9.y].words[1];

    if (fxo_shared_0_2x128Value52 < fxo_shared_0_2x128Value54)
    {
        fxo_shared_0_2x128[value5].words[0] = fxo_shared_0_2x128Value54;
        fxo_shared_0_2x128[value5].words[1] = fxo_shared_0_2x128Value55;
        fxo_shared_0_2x128[value9.y].words[0] = fxo_shared_0_2x128Value52;
        fxo_shared_0_2x128[value9.y].words[1] = fxo_shared_0_2x128Value53;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value56 = fxo_shared_0_2x128[value2].words[0];
    uint fxo_shared_0_2x128Value57 = fxo_shared_0_2x128[value2].words[1];
    uint fxo_shared_0_2x128Value58 = fxo_shared_0_2x128[value3].words[0];
    uint fxo_shared_0_2x128Value59 = fxo_shared_0_2x128[value3].words[1];

    if (fxo_shared_0_2x128Value56 < fxo_shared_0_2x128Value58)
    {
        fxo_shared_0_2x128[value2].words[0] = fxo_shared_0_2x128Value58;
        fxo_shared_0_2x128[value2].words[1] = fxo_shared_0_2x128Value59;
        fxo_shared_0_2x128[value3].words[0] = fxo_shared_0_2x128Value56;
        fxo_shared_0_2x128[value3].words[1] = fxo_shared_0_2x128Value57;
    }

    GroupMemoryBarrierWithGroupSync();

    uint2 value15 = value1 & uint2(192u, 128u);
    uint value16 = ((groupIndex & 31u) | (value15.x & 0xffffffe0u)) + 32u;
    uint value17 = ((groupIndex & 63u) | (value15.y & 0xffffffc0u)) + 64u;
    uint value19 = value17 ^ 127u;
    uint2 value18 = value16 ^ uint2(63u, 32u);
    uint fxo_shared_0_2x128Value60 = fxo_shared_0_2x128[value16].words[0];
    uint fxo_shared_0_2x128Value61 = fxo_shared_0_2x128[value16].words[1];
    uint fxo_shared_0_2x128Value62 = fxo_shared_0_2x128[value18.x].words[0];
    uint fxo_shared_0_2x128Value63 = fxo_shared_0_2x128[value18.x].words[1];

    if (fxo_shared_0_2x128Value60 < fxo_shared_0_2x128Value62)
    {
        fxo_shared_0_2x128[value16].words[0] = fxo_shared_0_2x128Value62;
        fxo_shared_0_2x128[value16].words[1] = fxo_shared_0_2x128Value63;
        fxo_shared_0_2x128[value18.x].words[0] = fxo_shared_0_2x128Value60;
        fxo_shared_0_2x128[value18.x].words[1] = fxo_shared_0_2x128Value61;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value64 = fxo_shared_0_2x128[value8].words[0];
    uint fxo_shared_0_2x128Value65 = fxo_shared_0_2x128[value8].words[1];
    uint fxo_shared_0_2x128Value66 = fxo_shared_0_2x128[value13.y].words[0];
    uint fxo_shared_0_2x128Value67 = fxo_shared_0_2x128[value13.y].words[1];

    if (fxo_shared_0_2x128Value64 < fxo_shared_0_2x128Value66)
    {
        fxo_shared_0_2x128[value8].words[0] = fxo_shared_0_2x128Value66;
        fxo_shared_0_2x128[value8].words[1] = fxo_shared_0_2x128Value67;
        fxo_shared_0_2x128[value13.y].words[0] = fxo_shared_0_2x128Value64;
        fxo_shared_0_2x128[value13.y].words[1] = fxo_shared_0_2x128Value65;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value68 = fxo_shared_0_2x128[value7].words[0];
    uint fxo_shared_0_2x128Value69 = fxo_shared_0_2x128[value7].words[1];
    uint fxo_shared_0_2x128Value70 = fxo_shared_0_2x128[value14].words[0];
    uint fxo_shared_0_2x128Value71 = fxo_shared_0_2x128[value14].words[1];

    if (fxo_shared_0_2x128Value68 < fxo_shared_0_2x128Value70)
    {
        fxo_shared_0_2x128[value7].words[0] = fxo_shared_0_2x128Value70;
        fxo_shared_0_2x128[value7].words[1] = fxo_shared_0_2x128Value71;
        fxo_shared_0_2x128[value14].words[0] = fxo_shared_0_2x128Value68;
        fxo_shared_0_2x128[value14].words[1] = fxo_shared_0_2x128Value69;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value72 = fxo_shared_0_2x128[value6].words[0];
    uint fxo_shared_0_2x128Value73 = fxo_shared_0_2x128[value6].words[1];
    uint fxo_shared_0_2x128Value74 = fxo_shared_0_2x128[value12].words[0];
    uint fxo_shared_0_2x128Value75 = fxo_shared_0_2x128[value12].words[1];

    if (fxo_shared_0_2x128Value72 < fxo_shared_0_2x128Value74)
    {
        fxo_shared_0_2x128[value6].words[0] = fxo_shared_0_2x128Value74;
        fxo_shared_0_2x128[value6].words[1] = fxo_shared_0_2x128Value75;
        fxo_shared_0_2x128[value12].words[0] = fxo_shared_0_2x128Value72;
        fxo_shared_0_2x128[value12].words[1] = fxo_shared_0_2x128Value73;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value76 = fxo_shared_0_2x128[value5].words[0];
    uint fxo_shared_0_2x128Value77 = fxo_shared_0_2x128[value5].words[1];
    uint fxo_shared_0_2x128Value78 = fxo_shared_0_2x128[value9.y].words[0];
    uint fxo_shared_0_2x128Value79 = fxo_shared_0_2x128[value9.y].words[1];

    if (fxo_shared_0_2x128Value76 < fxo_shared_0_2x128Value78)
    {
        fxo_shared_0_2x128[value5].words[0] = fxo_shared_0_2x128Value78;
        fxo_shared_0_2x128[value5].words[1] = fxo_shared_0_2x128Value79;
        fxo_shared_0_2x128[value9.y].words[0] = fxo_shared_0_2x128Value76;
        fxo_shared_0_2x128[value9.y].words[1] = fxo_shared_0_2x128Value77;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value80 = fxo_shared_0_2x128[value2].words[0];
    uint fxo_shared_0_2x128Value81 = fxo_shared_0_2x128[value2].words[1];
    uint fxo_shared_0_2x128Value82 = fxo_shared_0_2x128[value3].words[0];
    uint fxo_shared_0_2x128Value83 = fxo_shared_0_2x128[value3].words[1];

    if (fxo_shared_0_2x128Value80 < fxo_shared_0_2x128Value82)
    {
        fxo_shared_0_2x128[value2].words[0] = fxo_shared_0_2x128Value82;
        fxo_shared_0_2x128[value2].words[1] = fxo_shared_0_2x128Value83;
        fxo_shared_0_2x128[value3].words[0] = fxo_shared_0_2x128Value80;
        fxo_shared_0_2x128[value3].words[1] = fxo_shared_0_2x128Value81;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value84 = fxo_shared_0_2x128[value17].words[0];
    uint fxo_shared_0_2x128Value85 = fxo_shared_0_2x128[value17].words[1];
    uint fxo_shared_0_2x128Value86 = fxo_shared_0_2x128[value19].words[0];
    uint fxo_shared_0_2x128Value87 = fxo_shared_0_2x128[value19].words[1];

    if (fxo_shared_0_2x128Value84 < fxo_shared_0_2x128Value86)
    {
        fxo_shared_0_2x128[value17].words[0] = fxo_shared_0_2x128Value86;
        fxo_shared_0_2x128[value17].words[1] = fxo_shared_0_2x128Value87;
        fxo_shared_0_2x128[value19].words[0] = fxo_shared_0_2x128Value84;
        fxo_shared_0_2x128[value19].words[1] = fxo_shared_0_2x128Value85;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value88 = fxo_shared_0_2x128[value16].words[0];
    uint fxo_shared_0_2x128Value89 = fxo_shared_0_2x128[value16].words[1];
    uint fxo_shared_0_2x128Value90 = fxo_shared_0_2x128[value18.y].words[0];
    uint fxo_shared_0_2x128Value91 = fxo_shared_0_2x128[value18.y].words[1];

    if (fxo_shared_0_2x128Value88 < fxo_shared_0_2x128Value90)
    {
        fxo_shared_0_2x128[value16].words[0] = fxo_shared_0_2x128Value90;
        fxo_shared_0_2x128[value16].words[1] = fxo_shared_0_2x128Value91;
        fxo_shared_0_2x128[value18.y].words[0] = fxo_shared_0_2x128Value88;
        fxo_shared_0_2x128[value18.y].words[1] = fxo_shared_0_2x128Value89;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value92 = fxo_shared_0_2x128[value8].words[0];
    uint fxo_shared_0_2x128Value93 = fxo_shared_0_2x128[value8].words[1];
    uint fxo_shared_0_2x128Value94 = fxo_shared_0_2x128[value13.y].words[0];
    uint fxo_shared_0_2x128Value95 = fxo_shared_0_2x128[value13.y].words[1];

    if (fxo_shared_0_2x128Value92 < fxo_shared_0_2x128Value94)
    {
        fxo_shared_0_2x128[value8].words[0] = fxo_shared_0_2x128Value94;
        fxo_shared_0_2x128[value8].words[1] = fxo_shared_0_2x128Value95;
        fxo_shared_0_2x128[value13.y].words[0] = fxo_shared_0_2x128Value92;
        fxo_shared_0_2x128[value13.y].words[1] = fxo_shared_0_2x128Value93;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value96 = fxo_shared_0_2x128[value7].words[0];
    uint fxo_shared_0_2x128Value97 = fxo_shared_0_2x128[value7].words[1];
    uint fxo_shared_0_2x128Value98 = fxo_shared_0_2x128[value14].words[0];
    uint fxo_shared_0_2x128Value99 = fxo_shared_0_2x128[value14].words[1];

    if (fxo_shared_0_2x128Value96 < fxo_shared_0_2x128Value98)
    {
        fxo_shared_0_2x128[value7].words[0] = fxo_shared_0_2x128Value98;
        fxo_shared_0_2x128[value7].words[1] = fxo_shared_0_2x128Value99;
        fxo_shared_0_2x128[value14].words[0] = fxo_shared_0_2x128Value96;
        fxo_shared_0_2x128[value14].words[1] = fxo_shared_0_2x128Value97;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value100 = fxo_shared_0_2x128[value6].words[0];
    uint fxo_shared_0_2x128Value101 = fxo_shared_0_2x128[value6].words[1];
    uint fxo_shared_0_2x128Value102 = fxo_shared_0_2x128[value12].words[0];
    uint fxo_shared_0_2x128Value103 = fxo_shared_0_2x128[value12].words[1];

    if (fxo_shared_0_2x128Value100 < fxo_shared_0_2x128Value102)
    {
        fxo_shared_0_2x128[value6].words[0] = fxo_shared_0_2x128Value102;
        fxo_shared_0_2x128[value6].words[1] = fxo_shared_0_2x128Value103;
        fxo_shared_0_2x128[value12].words[0] = fxo_shared_0_2x128Value100;
        fxo_shared_0_2x128[value12].words[1] = fxo_shared_0_2x128Value101;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value104 = fxo_shared_0_2x128[value5].words[0];
    uint fxo_shared_0_2x128Value105 = fxo_shared_0_2x128[value5].words[1];
    uint fxo_shared_0_2x128Value106 = fxo_shared_0_2x128[value9.y].words[0];
    uint fxo_shared_0_2x128Value107 = fxo_shared_0_2x128[value9.y].words[1];

    if (fxo_shared_0_2x128Value104 < fxo_shared_0_2x128Value106)
    {
        fxo_shared_0_2x128[value5].words[0] = fxo_shared_0_2x128Value106;
        fxo_shared_0_2x128[value5].words[1] = fxo_shared_0_2x128Value107;
        fxo_shared_0_2x128[value9.y].words[0] = fxo_shared_0_2x128Value104;
        fxo_shared_0_2x128[value9.y].words[1] = fxo_shared_0_2x128Value105;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value108 = fxo_shared_0_2x128[value2].words[0];
    uint fxo_shared_0_2x128Value109 = fxo_shared_0_2x128[value2].words[1];
    uint fxo_shared_0_2x128Value110 = fxo_shared_0_2x128[value3].words[0];
    uint fxo_shared_0_2x128Value111 = fxo_shared_0_2x128[value3].words[1];

    if (fxo_shared_0_2x128Value108 < fxo_shared_0_2x128Value110)
    {
        fxo_shared_0_2x128[value2].words[0] = fxo_shared_0_2x128Value110;
        fxo_shared_0_2x128[value2].words[1] = fxo_shared_0_2x128Value111;
        fxo_shared_0_2x128[value3].words[0] = fxo_shared_0_2x128Value108;
        fxo_shared_0_2x128[value3].words[1] = fxo_shared_0_2x128Value109;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x128Value112 = fxo_shared_0_2x128[value].words[0];
    uint fxo_shared_0_2x128Value113 = fxo_shared_0_2x128[value].words[1];

    g_keys[value] = fxo_shared_0_2x128Value112;
    g_values[value] = fxo_shared_0_2x128Value113;
}

[numthreads(1024, 1, 1)]
void fxo_entry2(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint value = groupID.x * 2048u + groupIndex;
    bool condition = value < g_keysCount;
    uint keysValue = g_keys[value];
    uint valuesValue = g_values[value];

    fxo_shared_0_2x2048[value].words[0] = condition ? keysValue : 0xffffffffu;
    fxo_shared_0_2x2048[value].words[1] = condition ? valuesValue : 0xffffffffu;

    uint value1 = value + 1024u;
    bool condition1 = value1 < g_keysCount;
    uint keysValue1 = g_keys[value1];
    uint valuesValue1 = g_values[value1];

    fxo_shared_0_2x2048[value1].words[0] = condition1 ? keysValue1 : 0xffffffffu;
    fxo_shared_0_2x2048[value1].words[1] = condition1 ? valuesValue1 : 0xffffffffu;
    GroupMemoryBarrierWithGroupSync();

    uint value2 = groupIndex << 1u;
    uint value3 = (groupIndex << 1) | 1u;
    uint value4 = (groupIndex & 1023u) | 1024u;
    uint value5 = value3 ^ 1u;
    uint value6 = value4 ^ 2047u;
    uint fxo_shared_0_2x2048Value = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value1 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value2 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value3 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value < fxo_shared_0_2x2048Value2)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value2;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value3;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value1;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value7 = value2 & uint4(2044u, 2040u, 2032u, 2016u);
    uint value8 = ((groupIndex & 1u) | (value7.x & 0xfffffffeu)) + 2u;
    uint value9 = ((groupIndex & 3u) | (value7.y & 0xfffffffcu)) + 4u;
    uint value10 = ((groupIndex & 7u) | (value7.z & 0xfffffff8u)) + 8u;
    uint value11 = ((groupIndex & 15u) | (value7.w & 0xfffffff0u)) + 16u;
    uint value13 = value9 ^ 7u;
    uint2 value12 = value8 ^ uint2(3u, 2u);
    uint value14 = value10 ^ 15u;
    uint fxo_shared_0_2x2048Value4 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value5 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value6 = fxo_shared_0_2x2048[value12.x].words[0];
    uint fxo_shared_0_2x2048Value7 = fxo_shared_0_2x2048[value12.x].words[1];

    if (fxo_shared_0_2x2048Value4 < fxo_shared_0_2x2048Value6)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value6;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value7;
        fxo_shared_0_2x2048[value12.x].words[0] = fxo_shared_0_2x2048Value4;
        fxo_shared_0_2x2048[value12.x].words[1] = fxo_shared_0_2x2048Value5;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value8 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value9 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value10 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value11 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value8 < fxo_shared_0_2x2048Value10)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value10;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value11;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value8;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value9;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value12 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value13 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value14 = fxo_shared_0_2x2048[value13].words[0];
    uint fxo_shared_0_2x2048Value15 = fxo_shared_0_2x2048[value13].words[1];

    if (fxo_shared_0_2x2048Value12 < fxo_shared_0_2x2048Value14)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value14;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value15;
        fxo_shared_0_2x2048[value13].words[0] = fxo_shared_0_2x2048Value12;
        fxo_shared_0_2x2048[value13].words[1] = fxo_shared_0_2x2048Value13;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value16 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value17 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value18 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value19 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value16 < fxo_shared_0_2x2048Value18)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value18;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value19;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value16;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value17;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value20 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value21 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value22 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value23 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value20 < fxo_shared_0_2x2048Value22)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value22;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value23;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value20;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value21;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value24 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value25 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value26 = fxo_shared_0_2x2048[value14].words[0];
    uint fxo_shared_0_2x2048Value27 = fxo_shared_0_2x2048[value14].words[1];

    if (fxo_shared_0_2x2048Value24 < fxo_shared_0_2x2048Value26)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value26;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value27;
        fxo_shared_0_2x2048[value14].words[0] = fxo_shared_0_2x2048Value24;
        fxo_shared_0_2x2048[value14].words[1] = fxo_shared_0_2x2048Value25;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value15 = value9 ^ 4u;
    uint value17 = value10 ^ 8u;
    uint2 value16 = value11 ^ uint2(31u, 16u);
    uint fxo_shared_0_2x2048Value28 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value29 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value30 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value31 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value28 < fxo_shared_0_2x2048Value30)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value30;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value31;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value28;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value29;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value32 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value33 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value34 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value35 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value32 < fxo_shared_0_2x2048Value34)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value34;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value35;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value32;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value33;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value36 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value37 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value38 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value39 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value36 < fxo_shared_0_2x2048Value38)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value38;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value39;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value36;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value37;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value40 = fxo_shared_0_2x2048[value11].words[0];
    uint fxo_shared_0_2x2048Value41 = fxo_shared_0_2x2048[value11].words[1];
    uint fxo_shared_0_2x2048Value42 = fxo_shared_0_2x2048[value16.x].words[0];
    uint fxo_shared_0_2x2048Value43 = fxo_shared_0_2x2048[value16.x].words[1];

    if (fxo_shared_0_2x2048Value40 < fxo_shared_0_2x2048Value42)
    {
        fxo_shared_0_2x2048[value11].words[0] = fxo_shared_0_2x2048Value42;
        fxo_shared_0_2x2048[value11].words[1] = fxo_shared_0_2x2048Value43;
        fxo_shared_0_2x2048[value16.x].words[0] = fxo_shared_0_2x2048Value40;
        fxo_shared_0_2x2048[value16.x].words[1] = fxo_shared_0_2x2048Value41;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value44 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value45 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value46 = fxo_shared_0_2x2048[value17].words[0];
    uint fxo_shared_0_2x2048Value47 = fxo_shared_0_2x2048[value17].words[1];

    if (fxo_shared_0_2x2048Value44 < fxo_shared_0_2x2048Value46)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value46;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value47;
        fxo_shared_0_2x2048[value17].words[0] = fxo_shared_0_2x2048Value44;
        fxo_shared_0_2x2048[value17].words[1] = fxo_shared_0_2x2048Value45;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value48 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value49 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value50 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value51 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value48 < fxo_shared_0_2x2048Value50)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value50;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value51;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value48;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value49;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value52 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value53 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value54 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value55 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value52 < fxo_shared_0_2x2048Value54)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value54;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value55;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value52;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value53;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value56 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value57 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value58 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value59 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value56 < fxo_shared_0_2x2048Value58)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value58;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value59;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value56;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value57;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value18 = value2 & uint4(1984u, 1920u, 1792u, 1536u);
    uint value19 = ((groupIndex & 31u) | (value18.x & 0xffffffe0u)) + 32u;
    uint value20 = ((groupIndex & 63u) | (value18.y & 0xffffffc0u)) + 64u;
    uint value21 = ((groupIndex & 127u) | (value18.z & 0xffffff80u)) + 128u;
    uint value22 = ((groupIndex & 255u) | (value18.w & 0xffffff00u)) + 256u;
    uint value24 = value20 ^ 127u;
    uint2 value23 = value19 ^ uint2(63u, 32u);
    uint value25 = value21 ^ 255u;
    uint fxo_shared_0_2x2048Value60 = fxo_shared_0_2x2048[value19].words[0];
    uint fxo_shared_0_2x2048Value61 = fxo_shared_0_2x2048[value19].words[1];
    uint fxo_shared_0_2x2048Value62 = fxo_shared_0_2x2048[value23.x].words[0];
    uint fxo_shared_0_2x2048Value63 = fxo_shared_0_2x2048[value23.x].words[1];

    if (fxo_shared_0_2x2048Value60 < fxo_shared_0_2x2048Value62)
    {
        fxo_shared_0_2x2048[value19].words[0] = fxo_shared_0_2x2048Value62;
        fxo_shared_0_2x2048[value19].words[1] = fxo_shared_0_2x2048Value63;
        fxo_shared_0_2x2048[value23.x].words[0] = fxo_shared_0_2x2048Value60;
        fxo_shared_0_2x2048[value23.x].words[1] = fxo_shared_0_2x2048Value61;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value64 = fxo_shared_0_2x2048[value11].words[0];
    uint fxo_shared_0_2x2048Value65 = fxo_shared_0_2x2048[value11].words[1];
    uint fxo_shared_0_2x2048Value66 = fxo_shared_0_2x2048[value16.y].words[0];
    uint fxo_shared_0_2x2048Value67 = fxo_shared_0_2x2048[value16.y].words[1];

    if (fxo_shared_0_2x2048Value64 < fxo_shared_0_2x2048Value66)
    {
        fxo_shared_0_2x2048[value11].words[0] = fxo_shared_0_2x2048Value66;
        fxo_shared_0_2x2048[value11].words[1] = fxo_shared_0_2x2048Value67;
        fxo_shared_0_2x2048[value16.y].words[0] = fxo_shared_0_2x2048Value64;
        fxo_shared_0_2x2048[value16.y].words[1] = fxo_shared_0_2x2048Value65;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value68 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value69 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value70 = fxo_shared_0_2x2048[value17].words[0];
    uint fxo_shared_0_2x2048Value71 = fxo_shared_0_2x2048[value17].words[1];

    if (fxo_shared_0_2x2048Value68 < fxo_shared_0_2x2048Value70)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value70;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value71;
        fxo_shared_0_2x2048[value17].words[0] = fxo_shared_0_2x2048Value68;
        fxo_shared_0_2x2048[value17].words[1] = fxo_shared_0_2x2048Value69;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value72 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value73 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value74 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value75 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value72 < fxo_shared_0_2x2048Value74)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value74;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value75;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value72;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value73;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value76 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value77 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value78 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value79 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value76 < fxo_shared_0_2x2048Value78)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value78;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value79;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value76;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value77;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value80 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value81 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value82 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value83 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value80 < fxo_shared_0_2x2048Value82)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value82;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value83;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value80;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value81;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value84 = fxo_shared_0_2x2048[value20].words[0];
    uint fxo_shared_0_2x2048Value85 = fxo_shared_0_2x2048[value20].words[1];
    uint fxo_shared_0_2x2048Value86 = fxo_shared_0_2x2048[value24].words[0];
    uint fxo_shared_0_2x2048Value87 = fxo_shared_0_2x2048[value24].words[1];

    if (fxo_shared_0_2x2048Value84 < fxo_shared_0_2x2048Value86)
    {
        fxo_shared_0_2x2048[value20].words[0] = fxo_shared_0_2x2048Value86;
        fxo_shared_0_2x2048[value20].words[1] = fxo_shared_0_2x2048Value87;
        fxo_shared_0_2x2048[value24].words[0] = fxo_shared_0_2x2048Value84;
        fxo_shared_0_2x2048[value24].words[1] = fxo_shared_0_2x2048Value85;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value88 = fxo_shared_0_2x2048[value19].words[0];
    uint fxo_shared_0_2x2048Value89 = fxo_shared_0_2x2048[value19].words[1];
    uint fxo_shared_0_2x2048Value90 = fxo_shared_0_2x2048[value23.y].words[0];
    uint fxo_shared_0_2x2048Value91 = fxo_shared_0_2x2048[value23.y].words[1];

    if (fxo_shared_0_2x2048Value88 < fxo_shared_0_2x2048Value90)
    {
        fxo_shared_0_2x2048[value19].words[0] = fxo_shared_0_2x2048Value90;
        fxo_shared_0_2x2048[value19].words[1] = fxo_shared_0_2x2048Value91;
        fxo_shared_0_2x2048[value23.y].words[0] = fxo_shared_0_2x2048Value88;
        fxo_shared_0_2x2048[value23.y].words[1] = fxo_shared_0_2x2048Value89;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value92 = fxo_shared_0_2x2048[value11].words[0];
    uint fxo_shared_0_2x2048Value93 = fxo_shared_0_2x2048[value11].words[1];
    uint fxo_shared_0_2x2048Value94 = fxo_shared_0_2x2048[value16.y].words[0];
    uint fxo_shared_0_2x2048Value95 = fxo_shared_0_2x2048[value16.y].words[1];

    if (fxo_shared_0_2x2048Value92 < fxo_shared_0_2x2048Value94)
    {
        fxo_shared_0_2x2048[value11].words[0] = fxo_shared_0_2x2048Value94;
        fxo_shared_0_2x2048[value11].words[1] = fxo_shared_0_2x2048Value95;
        fxo_shared_0_2x2048[value16.y].words[0] = fxo_shared_0_2x2048Value92;
        fxo_shared_0_2x2048[value16.y].words[1] = fxo_shared_0_2x2048Value93;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value96 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value97 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value98 = fxo_shared_0_2x2048[value17].words[0];
    uint fxo_shared_0_2x2048Value99 = fxo_shared_0_2x2048[value17].words[1];

    if (fxo_shared_0_2x2048Value96 < fxo_shared_0_2x2048Value98)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value98;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value99;
        fxo_shared_0_2x2048[value17].words[0] = fxo_shared_0_2x2048Value96;
        fxo_shared_0_2x2048[value17].words[1] = fxo_shared_0_2x2048Value97;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value100 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value101 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value102 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value103 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value100 < fxo_shared_0_2x2048Value102)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value102;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value103;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value100;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value101;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value104 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value105 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value106 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value107 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value104 < fxo_shared_0_2x2048Value106)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value106;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value107;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value104;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value105;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value108 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value109 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value110 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value111 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value108 < fxo_shared_0_2x2048Value110)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value110;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value111;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value108;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value109;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value112 = fxo_shared_0_2x2048[value21].words[0];
    uint fxo_shared_0_2x2048Value113 = fxo_shared_0_2x2048[value21].words[1];
    uint fxo_shared_0_2x2048Value114 = fxo_shared_0_2x2048[value25].words[0];
    uint fxo_shared_0_2x2048Value115 = fxo_shared_0_2x2048[value25].words[1];

    if (fxo_shared_0_2x2048Value112 < fxo_shared_0_2x2048Value114)
    {
        fxo_shared_0_2x2048[value21].words[0] = fxo_shared_0_2x2048Value114;
        fxo_shared_0_2x2048[value21].words[1] = fxo_shared_0_2x2048Value115;
        fxo_shared_0_2x2048[value25].words[0] = fxo_shared_0_2x2048Value112;
        fxo_shared_0_2x2048[value25].words[1] = fxo_shared_0_2x2048Value113;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value26 = value20 ^ 64u;
    uint value28 = value21 ^ 128u;
    uint2 value27 = value22 ^ uint2(511u, 256u);
    uint fxo_shared_0_2x2048Value116 = fxo_shared_0_2x2048[value20].words[0];
    uint fxo_shared_0_2x2048Value117 = fxo_shared_0_2x2048[value20].words[1];
    uint fxo_shared_0_2x2048Value118 = fxo_shared_0_2x2048[value26].words[0];
    uint fxo_shared_0_2x2048Value119 = fxo_shared_0_2x2048[value26].words[1];

    if (fxo_shared_0_2x2048Value116 < fxo_shared_0_2x2048Value118)
    {
        fxo_shared_0_2x2048[value20].words[0] = fxo_shared_0_2x2048Value118;
        fxo_shared_0_2x2048[value20].words[1] = fxo_shared_0_2x2048Value119;
        fxo_shared_0_2x2048[value26].words[0] = fxo_shared_0_2x2048Value116;
        fxo_shared_0_2x2048[value26].words[1] = fxo_shared_0_2x2048Value117;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value120 = fxo_shared_0_2x2048[value19].words[0];
    uint fxo_shared_0_2x2048Value121 = fxo_shared_0_2x2048[value19].words[1];
    uint fxo_shared_0_2x2048Value122 = fxo_shared_0_2x2048[value23.y].words[0];
    uint fxo_shared_0_2x2048Value123 = fxo_shared_0_2x2048[value23.y].words[1];

    if (fxo_shared_0_2x2048Value120 < fxo_shared_0_2x2048Value122)
    {
        fxo_shared_0_2x2048[value19].words[0] = fxo_shared_0_2x2048Value122;
        fxo_shared_0_2x2048[value19].words[1] = fxo_shared_0_2x2048Value123;
        fxo_shared_0_2x2048[value23.y].words[0] = fxo_shared_0_2x2048Value120;
        fxo_shared_0_2x2048[value23.y].words[1] = fxo_shared_0_2x2048Value121;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value124 = fxo_shared_0_2x2048[value11].words[0];
    uint fxo_shared_0_2x2048Value125 = fxo_shared_0_2x2048[value11].words[1];
    uint fxo_shared_0_2x2048Value126 = fxo_shared_0_2x2048[value16.y].words[0];
    uint fxo_shared_0_2x2048Value127 = fxo_shared_0_2x2048[value16.y].words[1];

    if (fxo_shared_0_2x2048Value124 < fxo_shared_0_2x2048Value126)
    {
        fxo_shared_0_2x2048[value11].words[0] = fxo_shared_0_2x2048Value126;
        fxo_shared_0_2x2048[value11].words[1] = fxo_shared_0_2x2048Value127;
        fxo_shared_0_2x2048[value16.y].words[0] = fxo_shared_0_2x2048Value124;
        fxo_shared_0_2x2048[value16.y].words[1] = fxo_shared_0_2x2048Value125;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value128 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value129 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value130 = fxo_shared_0_2x2048[value17].words[0];
    uint fxo_shared_0_2x2048Value131 = fxo_shared_0_2x2048[value17].words[1];

    if (fxo_shared_0_2x2048Value128 < fxo_shared_0_2x2048Value130)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value130;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value131;
        fxo_shared_0_2x2048[value17].words[0] = fxo_shared_0_2x2048Value128;
        fxo_shared_0_2x2048[value17].words[1] = fxo_shared_0_2x2048Value129;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value132 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value133 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value134 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value135 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value132 < fxo_shared_0_2x2048Value134)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value134;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value135;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value132;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value133;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value136 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value137 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value138 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value139 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value136 < fxo_shared_0_2x2048Value138)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value138;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value139;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value136;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value137;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value140 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value141 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value142 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value143 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value140 < fxo_shared_0_2x2048Value142)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value142;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value143;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value140;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value141;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value144 = fxo_shared_0_2x2048[value22].words[0];
    uint fxo_shared_0_2x2048Value145 = fxo_shared_0_2x2048[value22].words[1];
    uint fxo_shared_0_2x2048Value146 = fxo_shared_0_2x2048[value27.x].words[0];
    uint fxo_shared_0_2x2048Value147 = fxo_shared_0_2x2048[value27.x].words[1];

    if (fxo_shared_0_2x2048Value144 < fxo_shared_0_2x2048Value146)
    {
        fxo_shared_0_2x2048[value22].words[0] = fxo_shared_0_2x2048Value146;
        fxo_shared_0_2x2048[value22].words[1] = fxo_shared_0_2x2048Value147;
        fxo_shared_0_2x2048[value27.x].words[0] = fxo_shared_0_2x2048Value144;
        fxo_shared_0_2x2048[value27.x].words[1] = fxo_shared_0_2x2048Value145;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value148 = fxo_shared_0_2x2048[value21].words[0];
    uint fxo_shared_0_2x2048Value149 = fxo_shared_0_2x2048[value21].words[1];
    uint fxo_shared_0_2x2048Value150 = fxo_shared_0_2x2048[value28].words[0];
    uint fxo_shared_0_2x2048Value151 = fxo_shared_0_2x2048[value28].words[1];

    if (fxo_shared_0_2x2048Value148 < fxo_shared_0_2x2048Value150)
    {
        fxo_shared_0_2x2048[value21].words[0] = fxo_shared_0_2x2048Value150;
        fxo_shared_0_2x2048[value21].words[1] = fxo_shared_0_2x2048Value151;
        fxo_shared_0_2x2048[value28].words[0] = fxo_shared_0_2x2048Value148;
        fxo_shared_0_2x2048[value28].words[1] = fxo_shared_0_2x2048Value149;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value152 = fxo_shared_0_2x2048[value20].words[0];
    uint fxo_shared_0_2x2048Value153 = fxo_shared_0_2x2048[value20].words[1];
    uint fxo_shared_0_2x2048Value154 = fxo_shared_0_2x2048[value26].words[0];
    uint fxo_shared_0_2x2048Value155 = fxo_shared_0_2x2048[value26].words[1];

    if (fxo_shared_0_2x2048Value152 < fxo_shared_0_2x2048Value154)
    {
        fxo_shared_0_2x2048[value20].words[0] = fxo_shared_0_2x2048Value154;
        fxo_shared_0_2x2048[value20].words[1] = fxo_shared_0_2x2048Value155;
        fxo_shared_0_2x2048[value26].words[0] = fxo_shared_0_2x2048Value152;
        fxo_shared_0_2x2048[value26].words[1] = fxo_shared_0_2x2048Value153;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value156 = fxo_shared_0_2x2048[value19].words[0];
    uint fxo_shared_0_2x2048Value157 = fxo_shared_0_2x2048[value19].words[1];
    uint fxo_shared_0_2x2048Value158 = fxo_shared_0_2x2048[value23.y].words[0];
    uint fxo_shared_0_2x2048Value159 = fxo_shared_0_2x2048[value23.y].words[1];

    if (fxo_shared_0_2x2048Value156 < fxo_shared_0_2x2048Value158)
    {
        fxo_shared_0_2x2048[value19].words[0] = fxo_shared_0_2x2048Value158;
        fxo_shared_0_2x2048[value19].words[1] = fxo_shared_0_2x2048Value159;
        fxo_shared_0_2x2048[value23.y].words[0] = fxo_shared_0_2x2048Value156;
        fxo_shared_0_2x2048[value23.y].words[1] = fxo_shared_0_2x2048Value157;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value160 = fxo_shared_0_2x2048[value11].words[0];
    uint fxo_shared_0_2x2048Value161 = fxo_shared_0_2x2048[value11].words[1];
    uint fxo_shared_0_2x2048Value162 = fxo_shared_0_2x2048[value16.y].words[0];
    uint fxo_shared_0_2x2048Value163 = fxo_shared_0_2x2048[value16.y].words[1];

    if (fxo_shared_0_2x2048Value160 < fxo_shared_0_2x2048Value162)
    {
        fxo_shared_0_2x2048[value11].words[0] = fxo_shared_0_2x2048Value162;
        fxo_shared_0_2x2048[value11].words[1] = fxo_shared_0_2x2048Value163;
        fxo_shared_0_2x2048[value16.y].words[0] = fxo_shared_0_2x2048Value160;
        fxo_shared_0_2x2048[value16.y].words[1] = fxo_shared_0_2x2048Value161;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value164 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value165 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value166 = fxo_shared_0_2x2048[value17].words[0];
    uint fxo_shared_0_2x2048Value167 = fxo_shared_0_2x2048[value17].words[1];

    if (fxo_shared_0_2x2048Value164 < fxo_shared_0_2x2048Value166)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value166;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value167;
        fxo_shared_0_2x2048[value17].words[0] = fxo_shared_0_2x2048Value164;
        fxo_shared_0_2x2048[value17].words[1] = fxo_shared_0_2x2048Value165;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value168 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value169 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value170 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value171 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value168 < fxo_shared_0_2x2048Value170)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value170;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value171;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value168;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value169;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value172 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value173 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value174 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value175 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value172 < fxo_shared_0_2x2048Value174)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value174;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value175;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value172;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value173;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value176 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value177 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value178 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value179 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value176 < fxo_shared_0_2x2048Value178)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value178;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value179;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value176;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value177;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value29 = ((groupIndex & 511u) | (value2 & 1024u & 0xfffffe00u)) + 512u;
    uint2 value30 = value29 ^ uint2(1023u, 512u);
    uint fxo_shared_0_2x2048Value180 = fxo_shared_0_2x2048[value29].words[0];
    uint fxo_shared_0_2x2048Value181 = fxo_shared_0_2x2048[value29].words[1];
    uint fxo_shared_0_2x2048Value182 = fxo_shared_0_2x2048[value30.x].words[0];
    uint fxo_shared_0_2x2048Value183 = fxo_shared_0_2x2048[value30.x].words[1];

    if (fxo_shared_0_2x2048Value180 < fxo_shared_0_2x2048Value182)
    {
        fxo_shared_0_2x2048[value29].words[0] = fxo_shared_0_2x2048Value182;
        fxo_shared_0_2x2048[value29].words[1] = fxo_shared_0_2x2048Value183;
        fxo_shared_0_2x2048[value30.x].words[0] = fxo_shared_0_2x2048Value180;
        fxo_shared_0_2x2048[value30.x].words[1] = fxo_shared_0_2x2048Value181;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value184 = fxo_shared_0_2x2048[value22].words[0];
    uint fxo_shared_0_2x2048Value185 = fxo_shared_0_2x2048[value22].words[1];
    uint fxo_shared_0_2x2048Value186 = fxo_shared_0_2x2048[value27.y].words[0];
    uint fxo_shared_0_2x2048Value187 = fxo_shared_0_2x2048[value27.y].words[1];

    if (fxo_shared_0_2x2048Value184 < fxo_shared_0_2x2048Value186)
    {
        fxo_shared_0_2x2048[value22].words[0] = fxo_shared_0_2x2048Value186;
        fxo_shared_0_2x2048[value22].words[1] = fxo_shared_0_2x2048Value187;
        fxo_shared_0_2x2048[value27.y].words[0] = fxo_shared_0_2x2048Value184;
        fxo_shared_0_2x2048[value27.y].words[1] = fxo_shared_0_2x2048Value185;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value188 = fxo_shared_0_2x2048[value21].words[0];
    uint fxo_shared_0_2x2048Value189 = fxo_shared_0_2x2048[value21].words[1];
    uint fxo_shared_0_2x2048Value190 = fxo_shared_0_2x2048[value28].words[0];
    uint fxo_shared_0_2x2048Value191 = fxo_shared_0_2x2048[value28].words[1];

    if (fxo_shared_0_2x2048Value188 < fxo_shared_0_2x2048Value190)
    {
        fxo_shared_0_2x2048[value21].words[0] = fxo_shared_0_2x2048Value190;
        fxo_shared_0_2x2048[value21].words[1] = fxo_shared_0_2x2048Value191;
        fxo_shared_0_2x2048[value28].words[0] = fxo_shared_0_2x2048Value188;
        fxo_shared_0_2x2048[value28].words[1] = fxo_shared_0_2x2048Value189;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value192 = fxo_shared_0_2x2048[value20].words[0];
    uint fxo_shared_0_2x2048Value193 = fxo_shared_0_2x2048[value20].words[1];
    uint fxo_shared_0_2x2048Value194 = fxo_shared_0_2x2048[value26].words[0];
    uint fxo_shared_0_2x2048Value195 = fxo_shared_0_2x2048[value26].words[1];

    if (fxo_shared_0_2x2048Value192 < fxo_shared_0_2x2048Value194)
    {
        fxo_shared_0_2x2048[value20].words[0] = fxo_shared_0_2x2048Value194;
        fxo_shared_0_2x2048[value20].words[1] = fxo_shared_0_2x2048Value195;
        fxo_shared_0_2x2048[value26].words[0] = fxo_shared_0_2x2048Value192;
        fxo_shared_0_2x2048[value26].words[1] = fxo_shared_0_2x2048Value193;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value196 = fxo_shared_0_2x2048[value19].words[0];
    uint fxo_shared_0_2x2048Value197 = fxo_shared_0_2x2048[value19].words[1];
    uint fxo_shared_0_2x2048Value198 = fxo_shared_0_2x2048[value23.y].words[0];
    uint fxo_shared_0_2x2048Value199 = fxo_shared_0_2x2048[value23.y].words[1];

    if (fxo_shared_0_2x2048Value196 < fxo_shared_0_2x2048Value198)
    {
        fxo_shared_0_2x2048[value19].words[0] = fxo_shared_0_2x2048Value198;
        fxo_shared_0_2x2048[value19].words[1] = fxo_shared_0_2x2048Value199;
        fxo_shared_0_2x2048[value23.y].words[0] = fxo_shared_0_2x2048Value196;
        fxo_shared_0_2x2048[value23.y].words[1] = fxo_shared_0_2x2048Value197;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value200 = fxo_shared_0_2x2048[value11].words[0];
    uint fxo_shared_0_2x2048Value201 = fxo_shared_0_2x2048[value11].words[1];
    uint fxo_shared_0_2x2048Value202 = fxo_shared_0_2x2048[value16.y].words[0];
    uint fxo_shared_0_2x2048Value203 = fxo_shared_0_2x2048[value16.y].words[1];

    if (fxo_shared_0_2x2048Value200 < fxo_shared_0_2x2048Value202)
    {
        fxo_shared_0_2x2048[value11].words[0] = fxo_shared_0_2x2048Value202;
        fxo_shared_0_2x2048[value11].words[1] = fxo_shared_0_2x2048Value203;
        fxo_shared_0_2x2048[value16.y].words[0] = fxo_shared_0_2x2048Value200;
        fxo_shared_0_2x2048[value16.y].words[1] = fxo_shared_0_2x2048Value201;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value204 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value205 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value206 = fxo_shared_0_2x2048[value17].words[0];
    uint fxo_shared_0_2x2048Value207 = fxo_shared_0_2x2048[value17].words[1];

    if (fxo_shared_0_2x2048Value204 < fxo_shared_0_2x2048Value206)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value206;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value207;
        fxo_shared_0_2x2048[value17].words[0] = fxo_shared_0_2x2048Value204;
        fxo_shared_0_2x2048[value17].words[1] = fxo_shared_0_2x2048Value205;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value208 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value209 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value210 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value211 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value208 < fxo_shared_0_2x2048Value210)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value210;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value211;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value208;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value209;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value212 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value213 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value214 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value215 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value212 < fxo_shared_0_2x2048Value214)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value214;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value215;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value212;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value213;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value216 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value217 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value218 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value219 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value216 < fxo_shared_0_2x2048Value218)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value218;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value219;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value216;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value217;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value220 = fxo_shared_0_2x2048[value4].words[0];
    uint fxo_shared_0_2x2048Value221 = fxo_shared_0_2x2048[value4].words[1];
    uint fxo_shared_0_2x2048Value222 = fxo_shared_0_2x2048[value6].words[0];
    uint fxo_shared_0_2x2048Value223 = fxo_shared_0_2x2048[value6].words[1];

    if (fxo_shared_0_2x2048Value220 < fxo_shared_0_2x2048Value222)
    {
        fxo_shared_0_2x2048[value4].words[0] = fxo_shared_0_2x2048Value222;
        fxo_shared_0_2x2048[value4].words[1] = fxo_shared_0_2x2048Value223;
        fxo_shared_0_2x2048[value6].words[0] = fxo_shared_0_2x2048Value220;
        fxo_shared_0_2x2048[value6].words[1] = fxo_shared_0_2x2048Value221;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value224 = fxo_shared_0_2x2048[value29].words[0];
    uint fxo_shared_0_2x2048Value225 = fxo_shared_0_2x2048[value29].words[1];
    uint fxo_shared_0_2x2048Value226 = fxo_shared_0_2x2048[value30.y].words[0];
    uint fxo_shared_0_2x2048Value227 = fxo_shared_0_2x2048[value30.y].words[1];

    if (fxo_shared_0_2x2048Value224 < fxo_shared_0_2x2048Value226)
    {
        fxo_shared_0_2x2048[value29].words[0] = fxo_shared_0_2x2048Value226;
        fxo_shared_0_2x2048[value29].words[1] = fxo_shared_0_2x2048Value227;
        fxo_shared_0_2x2048[value30.y].words[0] = fxo_shared_0_2x2048Value224;
        fxo_shared_0_2x2048[value30.y].words[1] = fxo_shared_0_2x2048Value225;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value228 = fxo_shared_0_2x2048[value22].words[0];
    uint fxo_shared_0_2x2048Value229 = fxo_shared_0_2x2048[value22].words[1];
    uint fxo_shared_0_2x2048Value230 = fxo_shared_0_2x2048[value27.y].words[0];
    uint fxo_shared_0_2x2048Value231 = fxo_shared_0_2x2048[value27.y].words[1];

    if (fxo_shared_0_2x2048Value228 < fxo_shared_0_2x2048Value230)
    {
        fxo_shared_0_2x2048[value22].words[0] = fxo_shared_0_2x2048Value230;
        fxo_shared_0_2x2048[value22].words[1] = fxo_shared_0_2x2048Value231;
        fxo_shared_0_2x2048[value27.y].words[0] = fxo_shared_0_2x2048Value228;
        fxo_shared_0_2x2048[value27.y].words[1] = fxo_shared_0_2x2048Value229;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value232 = fxo_shared_0_2x2048[value21].words[0];
    uint fxo_shared_0_2x2048Value233 = fxo_shared_0_2x2048[value21].words[1];
    uint fxo_shared_0_2x2048Value234 = fxo_shared_0_2x2048[value28].words[0];
    uint fxo_shared_0_2x2048Value235 = fxo_shared_0_2x2048[value28].words[1];

    if (fxo_shared_0_2x2048Value232 < fxo_shared_0_2x2048Value234)
    {
        fxo_shared_0_2x2048[value21].words[0] = fxo_shared_0_2x2048Value234;
        fxo_shared_0_2x2048[value21].words[1] = fxo_shared_0_2x2048Value235;
        fxo_shared_0_2x2048[value28].words[0] = fxo_shared_0_2x2048Value232;
        fxo_shared_0_2x2048[value28].words[1] = fxo_shared_0_2x2048Value233;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value236 = fxo_shared_0_2x2048[value20].words[0];
    uint fxo_shared_0_2x2048Value237 = fxo_shared_0_2x2048[value20].words[1];
    uint fxo_shared_0_2x2048Value238 = fxo_shared_0_2x2048[value26].words[0];
    uint fxo_shared_0_2x2048Value239 = fxo_shared_0_2x2048[value26].words[1];

    if (fxo_shared_0_2x2048Value236 < fxo_shared_0_2x2048Value238)
    {
        fxo_shared_0_2x2048[value20].words[0] = fxo_shared_0_2x2048Value238;
        fxo_shared_0_2x2048[value20].words[1] = fxo_shared_0_2x2048Value239;
        fxo_shared_0_2x2048[value26].words[0] = fxo_shared_0_2x2048Value236;
        fxo_shared_0_2x2048[value26].words[1] = fxo_shared_0_2x2048Value237;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value240 = fxo_shared_0_2x2048[value19].words[0];
    uint fxo_shared_0_2x2048Value241 = fxo_shared_0_2x2048[value19].words[1];
    uint fxo_shared_0_2x2048Value242 = fxo_shared_0_2x2048[value23.y].words[0];
    uint fxo_shared_0_2x2048Value243 = fxo_shared_0_2x2048[value23.y].words[1];

    if (fxo_shared_0_2x2048Value240 < fxo_shared_0_2x2048Value242)
    {
        fxo_shared_0_2x2048[value19].words[0] = fxo_shared_0_2x2048Value242;
        fxo_shared_0_2x2048[value19].words[1] = fxo_shared_0_2x2048Value243;
        fxo_shared_0_2x2048[value23.y].words[0] = fxo_shared_0_2x2048Value240;
        fxo_shared_0_2x2048[value23.y].words[1] = fxo_shared_0_2x2048Value241;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value244 = fxo_shared_0_2x2048[value11].words[0];
    uint fxo_shared_0_2x2048Value245 = fxo_shared_0_2x2048[value11].words[1];
    uint fxo_shared_0_2x2048Value246 = fxo_shared_0_2x2048[value16.y].words[0];
    uint fxo_shared_0_2x2048Value247 = fxo_shared_0_2x2048[value16.y].words[1];

    if (fxo_shared_0_2x2048Value244 < fxo_shared_0_2x2048Value246)
    {
        fxo_shared_0_2x2048[value11].words[0] = fxo_shared_0_2x2048Value246;
        fxo_shared_0_2x2048[value11].words[1] = fxo_shared_0_2x2048Value247;
        fxo_shared_0_2x2048[value16.y].words[0] = fxo_shared_0_2x2048Value244;
        fxo_shared_0_2x2048[value16.y].words[1] = fxo_shared_0_2x2048Value245;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value248 = fxo_shared_0_2x2048[value10].words[0];
    uint fxo_shared_0_2x2048Value249 = fxo_shared_0_2x2048[value10].words[1];
    uint fxo_shared_0_2x2048Value250 = fxo_shared_0_2x2048[value17].words[0];
    uint fxo_shared_0_2x2048Value251 = fxo_shared_0_2x2048[value17].words[1];

    if (fxo_shared_0_2x2048Value248 < fxo_shared_0_2x2048Value250)
    {
        fxo_shared_0_2x2048[value10].words[0] = fxo_shared_0_2x2048Value250;
        fxo_shared_0_2x2048[value10].words[1] = fxo_shared_0_2x2048Value251;
        fxo_shared_0_2x2048[value17].words[0] = fxo_shared_0_2x2048Value248;
        fxo_shared_0_2x2048[value17].words[1] = fxo_shared_0_2x2048Value249;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value252 = fxo_shared_0_2x2048[value9].words[0];
    uint fxo_shared_0_2x2048Value253 = fxo_shared_0_2x2048[value9].words[1];
    uint fxo_shared_0_2x2048Value254 = fxo_shared_0_2x2048[value15].words[0];
    uint fxo_shared_0_2x2048Value255 = fxo_shared_0_2x2048[value15].words[1];

    if (fxo_shared_0_2x2048Value252 < fxo_shared_0_2x2048Value254)
    {
        fxo_shared_0_2x2048[value9].words[0] = fxo_shared_0_2x2048Value254;
        fxo_shared_0_2x2048[value9].words[1] = fxo_shared_0_2x2048Value255;
        fxo_shared_0_2x2048[value15].words[0] = fxo_shared_0_2x2048Value252;
        fxo_shared_0_2x2048[value15].words[1] = fxo_shared_0_2x2048Value253;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value256 = fxo_shared_0_2x2048[value8].words[0];
    uint fxo_shared_0_2x2048Value257 = fxo_shared_0_2x2048[value8].words[1];
    uint fxo_shared_0_2x2048Value258 = fxo_shared_0_2x2048[value12.y].words[0];
    uint fxo_shared_0_2x2048Value259 = fxo_shared_0_2x2048[value12.y].words[1];

    if (fxo_shared_0_2x2048Value256 < fxo_shared_0_2x2048Value258)
    {
        fxo_shared_0_2x2048[value8].words[0] = fxo_shared_0_2x2048Value258;
        fxo_shared_0_2x2048[value8].words[1] = fxo_shared_0_2x2048Value259;
        fxo_shared_0_2x2048[value12.y].words[0] = fxo_shared_0_2x2048Value256;
        fxo_shared_0_2x2048[value12.y].words[1] = fxo_shared_0_2x2048Value257;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value260 = fxo_shared_0_2x2048[value3].words[0];
    uint fxo_shared_0_2x2048Value261 = fxo_shared_0_2x2048[value3].words[1];
    uint fxo_shared_0_2x2048Value262 = fxo_shared_0_2x2048[value5].words[0];
    uint fxo_shared_0_2x2048Value263 = fxo_shared_0_2x2048[value5].words[1];

    if (fxo_shared_0_2x2048Value260 < fxo_shared_0_2x2048Value262)
    {
        fxo_shared_0_2x2048[value3].words[0] = fxo_shared_0_2x2048Value262;
        fxo_shared_0_2x2048[value3].words[1] = fxo_shared_0_2x2048Value263;
        fxo_shared_0_2x2048[value5].words[0] = fxo_shared_0_2x2048Value260;
        fxo_shared_0_2x2048[value5].words[1] = fxo_shared_0_2x2048Value261;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x2048Value264 = fxo_shared_0_2x2048[value].words[0];
    uint fxo_shared_0_2x2048Value265 = fxo_shared_0_2x2048[value].words[1];

    g_keys[value] = fxo_shared_0_2x2048Value264;
    g_values[value] = fxo_shared_0_2x2048Value265;

    uint fxo_shared_0_2x2048Value266 = fxo_shared_0_2x2048[value1].words[0];
    uint fxo_shared_0_2x2048Value267 = fxo_shared_0_2x2048[value1].words[1];

    g_keys[value1] = fxo_shared_0_2x2048Value266;
    g_values[value1] = fxo_shared_0_2x2048Value267;
}

[numthreads(256, 1, 1)]
void fxo_entry3(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint value = groupID.x * 256u + groupIndex;
    bool condition = value < g_keysCount;
    uint keysValue = g_keys[value];
    uint valuesValue = g_values[value];

    fxo_shared_0_2x256[value].words[0] = condition ? keysValue : 0xffffffffu;
    fxo_shared_0_2x256[value].words[1] = condition ? valuesValue : 0xffffffffu;
    GroupMemoryBarrierWithGroupSync();

    uint value1 = groupIndex << 1u;
    uint value2 = groupIndex * 2u + 1u;
    uint value3 = value2 ^ 1u;
    uint fxo_shared_0_2x256Value = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value1 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value2 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value3 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value < fxo_shared_0_2x256Value2)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value2;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value3;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value1;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value4 = value1 & uint4(508u, 504u, 496u, 480u);
    uint value5 = ((groupIndex & 1u) | (value4.x & 0xfffffffeu)) + 2u;
    uint value6 = ((groupIndex & 3u) | (value4.y & 0xfffffffcu)) + 4u;
    uint value7 = ((groupIndex & 7u) | (value4.z & 0xfffffff8u)) + 8u;
    uint value8 = ((groupIndex & 15u) | (value4.w & 0xfffffff0u)) + 16u;
    uint value10 = value6 ^ 7u;
    uint2 value9 = value5 ^ uint2(3u, 2u);
    uint value11 = value7 ^ 15u;
    uint fxo_shared_0_2x256Value4 = fxo_shared_0_2x256[value5].words[0];
    uint fxo_shared_0_2x256Value5 = fxo_shared_0_2x256[value5].words[1];
    uint fxo_shared_0_2x256Value6 = fxo_shared_0_2x256[value9.x].words[0];
    uint fxo_shared_0_2x256Value7 = fxo_shared_0_2x256[value9.x].words[1];

    if (fxo_shared_0_2x256Value4 < fxo_shared_0_2x256Value6)
    {
        fxo_shared_0_2x256[value5].words[0] = fxo_shared_0_2x256Value6;
        fxo_shared_0_2x256[value5].words[1] = fxo_shared_0_2x256Value7;
        fxo_shared_0_2x256[value9.x].words[0] = fxo_shared_0_2x256Value4;
        fxo_shared_0_2x256[value9.x].words[1] = fxo_shared_0_2x256Value5;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value8 = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value9 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value10 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value11 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value8 < fxo_shared_0_2x256Value10)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value10;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value11;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value8;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value9;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value12 = fxo_shared_0_2x256[value6].words[0];
    uint fxo_shared_0_2x256Value13 = fxo_shared_0_2x256[value6].words[1];
    uint fxo_shared_0_2x256Value14 = fxo_shared_0_2x256[value10].words[0];
    uint fxo_shared_0_2x256Value15 = fxo_shared_0_2x256[value10].words[1];

    if (fxo_shared_0_2x256Value12 < fxo_shared_0_2x256Value14)
    {
        fxo_shared_0_2x256[value6].words[0] = fxo_shared_0_2x256Value14;
        fxo_shared_0_2x256[value6].words[1] = fxo_shared_0_2x256Value15;
        fxo_shared_0_2x256[value10].words[0] = fxo_shared_0_2x256Value12;
        fxo_shared_0_2x256[value10].words[1] = fxo_shared_0_2x256Value13;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value16 = fxo_shared_0_2x256[value5].words[0];
    uint fxo_shared_0_2x256Value17 = fxo_shared_0_2x256[value5].words[1];
    uint fxo_shared_0_2x256Value18 = fxo_shared_0_2x256[value9.y].words[0];
    uint fxo_shared_0_2x256Value19 = fxo_shared_0_2x256[value9.y].words[1];

    if (fxo_shared_0_2x256Value16 < fxo_shared_0_2x256Value18)
    {
        fxo_shared_0_2x256[value5].words[0] = fxo_shared_0_2x256Value18;
        fxo_shared_0_2x256[value5].words[1] = fxo_shared_0_2x256Value19;
        fxo_shared_0_2x256[value9.y].words[0] = fxo_shared_0_2x256Value16;
        fxo_shared_0_2x256[value9.y].words[1] = fxo_shared_0_2x256Value17;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value20 = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value21 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value22 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value23 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value20 < fxo_shared_0_2x256Value22)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value22;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value23;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value20;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value21;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value24 = fxo_shared_0_2x256[value7].words[0];
    uint fxo_shared_0_2x256Value25 = fxo_shared_0_2x256[value7].words[1];
    uint fxo_shared_0_2x256Value26 = fxo_shared_0_2x256[value11].words[0];
    uint fxo_shared_0_2x256Value27 = fxo_shared_0_2x256[value11].words[1];

    if (fxo_shared_0_2x256Value24 < fxo_shared_0_2x256Value26)
    {
        fxo_shared_0_2x256[value7].words[0] = fxo_shared_0_2x256Value26;
        fxo_shared_0_2x256[value7].words[1] = fxo_shared_0_2x256Value27;
        fxo_shared_0_2x256[value11].words[0] = fxo_shared_0_2x256Value24;
        fxo_shared_0_2x256[value11].words[1] = fxo_shared_0_2x256Value25;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value12 = value6 ^ 4u;
    uint value14 = value7 ^ 8u;
    uint2 value13 = value8 ^ uint2(31u, 16u);
    uint fxo_shared_0_2x256Value28 = fxo_shared_0_2x256[value6].words[0];
    uint fxo_shared_0_2x256Value29 = fxo_shared_0_2x256[value6].words[1];
    uint fxo_shared_0_2x256Value30 = fxo_shared_0_2x256[value12].words[0];
    uint fxo_shared_0_2x256Value31 = fxo_shared_0_2x256[value12].words[1];

    if (fxo_shared_0_2x256Value28 < fxo_shared_0_2x256Value30)
    {
        fxo_shared_0_2x256[value6].words[0] = fxo_shared_0_2x256Value30;
        fxo_shared_0_2x256[value6].words[1] = fxo_shared_0_2x256Value31;
        fxo_shared_0_2x256[value12].words[0] = fxo_shared_0_2x256Value28;
        fxo_shared_0_2x256[value12].words[1] = fxo_shared_0_2x256Value29;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value32 = fxo_shared_0_2x256[value5].words[0];
    uint fxo_shared_0_2x256Value33 = fxo_shared_0_2x256[value5].words[1];
    uint fxo_shared_0_2x256Value34 = fxo_shared_0_2x256[value9.y].words[0];
    uint fxo_shared_0_2x256Value35 = fxo_shared_0_2x256[value9.y].words[1];

    if (fxo_shared_0_2x256Value32 < fxo_shared_0_2x256Value34)
    {
        fxo_shared_0_2x256[value5].words[0] = fxo_shared_0_2x256Value34;
        fxo_shared_0_2x256[value5].words[1] = fxo_shared_0_2x256Value35;
        fxo_shared_0_2x256[value9.y].words[0] = fxo_shared_0_2x256Value32;
        fxo_shared_0_2x256[value9.y].words[1] = fxo_shared_0_2x256Value33;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value36 = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value37 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value38 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value39 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value36 < fxo_shared_0_2x256Value38)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value38;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value39;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value36;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value37;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value40 = fxo_shared_0_2x256[value8].words[0];
    uint fxo_shared_0_2x256Value41 = fxo_shared_0_2x256[value8].words[1];
    uint fxo_shared_0_2x256Value42 = fxo_shared_0_2x256[value13.x].words[0];
    uint fxo_shared_0_2x256Value43 = fxo_shared_0_2x256[value13.x].words[1];

    if (fxo_shared_0_2x256Value40 < fxo_shared_0_2x256Value42)
    {
        fxo_shared_0_2x256[value8].words[0] = fxo_shared_0_2x256Value42;
        fxo_shared_0_2x256[value8].words[1] = fxo_shared_0_2x256Value43;
        fxo_shared_0_2x256[value13.x].words[0] = fxo_shared_0_2x256Value40;
        fxo_shared_0_2x256[value13.x].words[1] = fxo_shared_0_2x256Value41;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value44 = fxo_shared_0_2x256[value7].words[0];
    uint fxo_shared_0_2x256Value45 = fxo_shared_0_2x256[value7].words[1];
    uint fxo_shared_0_2x256Value46 = fxo_shared_0_2x256[value14].words[0];
    uint fxo_shared_0_2x256Value47 = fxo_shared_0_2x256[value14].words[1];

    if (fxo_shared_0_2x256Value44 < fxo_shared_0_2x256Value46)
    {
        fxo_shared_0_2x256[value7].words[0] = fxo_shared_0_2x256Value46;
        fxo_shared_0_2x256[value7].words[1] = fxo_shared_0_2x256Value47;
        fxo_shared_0_2x256[value14].words[0] = fxo_shared_0_2x256Value44;
        fxo_shared_0_2x256[value14].words[1] = fxo_shared_0_2x256Value45;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value48 = fxo_shared_0_2x256[value6].words[0];
    uint fxo_shared_0_2x256Value49 = fxo_shared_0_2x256[value6].words[1];
    uint fxo_shared_0_2x256Value50 = fxo_shared_0_2x256[value12].words[0];
    uint fxo_shared_0_2x256Value51 = fxo_shared_0_2x256[value12].words[1];

    if (fxo_shared_0_2x256Value48 < fxo_shared_0_2x256Value50)
    {
        fxo_shared_0_2x256[value6].words[0] = fxo_shared_0_2x256Value50;
        fxo_shared_0_2x256[value6].words[1] = fxo_shared_0_2x256Value51;
        fxo_shared_0_2x256[value12].words[0] = fxo_shared_0_2x256Value48;
        fxo_shared_0_2x256[value12].words[1] = fxo_shared_0_2x256Value49;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value52 = fxo_shared_0_2x256[value5].words[0];
    uint fxo_shared_0_2x256Value53 = fxo_shared_0_2x256[value5].words[1];
    uint fxo_shared_0_2x256Value54 = fxo_shared_0_2x256[value9.y].words[0];
    uint fxo_shared_0_2x256Value55 = fxo_shared_0_2x256[value9.y].words[1];

    if (fxo_shared_0_2x256Value52 < fxo_shared_0_2x256Value54)
    {
        fxo_shared_0_2x256[value5].words[0] = fxo_shared_0_2x256Value54;
        fxo_shared_0_2x256[value5].words[1] = fxo_shared_0_2x256Value55;
        fxo_shared_0_2x256[value9.y].words[0] = fxo_shared_0_2x256Value52;
        fxo_shared_0_2x256[value9.y].words[1] = fxo_shared_0_2x256Value53;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value56 = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value57 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value58 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value59 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value56 < fxo_shared_0_2x256Value58)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value58;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value59;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value56;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value57;
    }

    GroupMemoryBarrierWithGroupSync();

    uint3 value15 = value1 & uint3(448u, 384u, 256u);
    uint value16 = ((groupIndex & 31u) | (value15.x & 0xffffffe0u)) + 32u;
    uint value17 = ((groupIndex & 63u) | (value15.y & 0xffffffc0u)) + 64u;
    uint value18 = ((groupIndex & 127u) | (value15.z & 0xffffff80u)) + 128u;
    uint value20 = value17 ^ 127u;
    uint2 value19 = value16 ^ uint2(63u, 32u);
    uint value21 = value18 ^ 255u;
    uint fxo_shared_0_2x256Value60 = fxo_shared_0_2x256[value16].words[0];
    uint fxo_shared_0_2x256Value61 = fxo_shared_0_2x256[value16].words[1];
    uint fxo_shared_0_2x256Value62 = fxo_shared_0_2x256[value19.x].words[0];
    uint fxo_shared_0_2x256Value63 = fxo_shared_0_2x256[value19.x].words[1];

    if (fxo_shared_0_2x256Value60 < fxo_shared_0_2x256Value62)
    {
        fxo_shared_0_2x256[value16].words[0] = fxo_shared_0_2x256Value62;
        fxo_shared_0_2x256[value16].words[1] = fxo_shared_0_2x256Value63;
        fxo_shared_0_2x256[value19.x].words[0] = fxo_shared_0_2x256Value60;
        fxo_shared_0_2x256[value19.x].words[1] = fxo_shared_0_2x256Value61;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value64 = fxo_shared_0_2x256[value8].words[0];
    uint fxo_shared_0_2x256Value65 = fxo_shared_0_2x256[value8].words[1];
    uint fxo_shared_0_2x256Value66 = fxo_shared_0_2x256[value13.y].words[0];
    uint fxo_shared_0_2x256Value67 = fxo_shared_0_2x256[value13.y].words[1];

    if (fxo_shared_0_2x256Value64 < fxo_shared_0_2x256Value66)
    {
        fxo_shared_0_2x256[value8].words[0] = fxo_shared_0_2x256Value66;
        fxo_shared_0_2x256[value8].words[1] = fxo_shared_0_2x256Value67;
        fxo_shared_0_2x256[value13.y].words[0] = fxo_shared_0_2x256Value64;
        fxo_shared_0_2x256[value13.y].words[1] = fxo_shared_0_2x256Value65;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value68 = fxo_shared_0_2x256[value7].words[0];
    uint fxo_shared_0_2x256Value69 = fxo_shared_0_2x256[value7].words[1];
    uint fxo_shared_0_2x256Value70 = fxo_shared_0_2x256[value14].words[0];
    uint fxo_shared_0_2x256Value71 = fxo_shared_0_2x256[value14].words[1];

    if (fxo_shared_0_2x256Value68 < fxo_shared_0_2x256Value70)
    {
        fxo_shared_0_2x256[value7].words[0] = fxo_shared_0_2x256Value70;
        fxo_shared_0_2x256[value7].words[1] = fxo_shared_0_2x256Value71;
        fxo_shared_0_2x256[value14].words[0] = fxo_shared_0_2x256Value68;
        fxo_shared_0_2x256[value14].words[1] = fxo_shared_0_2x256Value69;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value72 = fxo_shared_0_2x256[value6].words[0];
    uint fxo_shared_0_2x256Value73 = fxo_shared_0_2x256[value6].words[1];
    uint fxo_shared_0_2x256Value74 = fxo_shared_0_2x256[value12].words[0];
    uint fxo_shared_0_2x256Value75 = fxo_shared_0_2x256[value12].words[1];

    if (fxo_shared_0_2x256Value72 < fxo_shared_0_2x256Value74)
    {
        fxo_shared_0_2x256[value6].words[0] = fxo_shared_0_2x256Value74;
        fxo_shared_0_2x256[value6].words[1] = fxo_shared_0_2x256Value75;
        fxo_shared_0_2x256[value12].words[0] = fxo_shared_0_2x256Value72;
        fxo_shared_0_2x256[value12].words[1] = fxo_shared_0_2x256Value73;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value76 = fxo_shared_0_2x256[value5].words[0];
    uint fxo_shared_0_2x256Value77 = fxo_shared_0_2x256[value5].words[1];
    uint fxo_shared_0_2x256Value78 = fxo_shared_0_2x256[value9.y].words[0];
    uint fxo_shared_0_2x256Value79 = fxo_shared_0_2x256[value9.y].words[1];

    if (fxo_shared_0_2x256Value76 < fxo_shared_0_2x256Value78)
    {
        fxo_shared_0_2x256[value5].words[0] = fxo_shared_0_2x256Value78;
        fxo_shared_0_2x256[value5].words[1] = fxo_shared_0_2x256Value79;
        fxo_shared_0_2x256[value9.y].words[0] = fxo_shared_0_2x256Value76;
        fxo_shared_0_2x256[value9.y].words[1] = fxo_shared_0_2x256Value77;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value80 = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value81 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value82 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value83 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value80 < fxo_shared_0_2x256Value82)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value82;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value83;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value80;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value81;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value84 = fxo_shared_0_2x256[value17].words[0];
    uint fxo_shared_0_2x256Value85 = fxo_shared_0_2x256[value17].words[1];
    uint fxo_shared_0_2x256Value86 = fxo_shared_0_2x256[value20].words[0];
    uint fxo_shared_0_2x256Value87 = fxo_shared_0_2x256[value20].words[1];

    if (fxo_shared_0_2x256Value84 < fxo_shared_0_2x256Value86)
    {
        fxo_shared_0_2x256[value17].words[0] = fxo_shared_0_2x256Value86;
        fxo_shared_0_2x256[value17].words[1] = fxo_shared_0_2x256Value87;
        fxo_shared_0_2x256[value20].words[0] = fxo_shared_0_2x256Value84;
        fxo_shared_0_2x256[value20].words[1] = fxo_shared_0_2x256Value85;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value88 = fxo_shared_0_2x256[value16].words[0];
    uint fxo_shared_0_2x256Value89 = fxo_shared_0_2x256[value16].words[1];
    uint fxo_shared_0_2x256Value90 = fxo_shared_0_2x256[value19.y].words[0];
    uint fxo_shared_0_2x256Value91 = fxo_shared_0_2x256[value19.y].words[1];

    if (fxo_shared_0_2x256Value88 < fxo_shared_0_2x256Value90)
    {
        fxo_shared_0_2x256[value16].words[0] = fxo_shared_0_2x256Value90;
        fxo_shared_0_2x256[value16].words[1] = fxo_shared_0_2x256Value91;
        fxo_shared_0_2x256[value19.y].words[0] = fxo_shared_0_2x256Value88;
        fxo_shared_0_2x256[value19.y].words[1] = fxo_shared_0_2x256Value89;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value92 = fxo_shared_0_2x256[value8].words[0];
    uint fxo_shared_0_2x256Value93 = fxo_shared_0_2x256[value8].words[1];
    uint fxo_shared_0_2x256Value94 = fxo_shared_0_2x256[value13.y].words[0];
    uint fxo_shared_0_2x256Value95 = fxo_shared_0_2x256[value13.y].words[1];

    if (fxo_shared_0_2x256Value92 < fxo_shared_0_2x256Value94)
    {
        fxo_shared_0_2x256[value8].words[0] = fxo_shared_0_2x256Value94;
        fxo_shared_0_2x256[value8].words[1] = fxo_shared_0_2x256Value95;
        fxo_shared_0_2x256[value13.y].words[0] = fxo_shared_0_2x256Value92;
        fxo_shared_0_2x256[value13.y].words[1] = fxo_shared_0_2x256Value93;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value96 = fxo_shared_0_2x256[value7].words[0];
    uint fxo_shared_0_2x256Value97 = fxo_shared_0_2x256[value7].words[1];
    uint fxo_shared_0_2x256Value98 = fxo_shared_0_2x256[value14].words[0];
    uint fxo_shared_0_2x256Value99 = fxo_shared_0_2x256[value14].words[1];

    if (fxo_shared_0_2x256Value96 < fxo_shared_0_2x256Value98)
    {
        fxo_shared_0_2x256[value7].words[0] = fxo_shared_0_2x256Value98;
        fxo_shared_0_2x256[value7].words[1] = fxo_shared_0_2x256Value99;
        fxo_shared_0_2x256[value14].words[0] = fxo_shared_0_2x256Value96;
        fxo_shared_0_2x256[value14].words[1] = fxo_shared_0_2x256Value97;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value100 = fxo_shared_0_2x256[value6].words[0];
    uint fxo_shared_0_2x256Value101 = fxo_shared_0_2x256[value6].words[1];
    uint fxo_shared_0_2x256Value102 = fxo_shared_0_2x256[value12].words[0];
    uint fxo_shared_0_2x256Value103 = fxo_shared_0_2x256[value12].words[1];

    if (fxo_shared_0_2x256Value100 < fxo_shared_0_2x256Value102)
    {
        fxo_shared_0_2x256[value6].words[0] = fxo_shared_0_2x256Value102;
        fxo_shared_0_2x256[value6].words[1] = fxo_shared_0_2x256Value103;
        fxo_shared_0_2x256[value12].words[0] = fxo_shared_0_2x256Value100;
        fxo_shared_0_2x256[value12].words[1] = fxo_shared_0_2x256Value101;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value104 = fxo_shared_0_2x256[value5].words[0];
    uint fxo_shared_0_2x256Value105 = fxo_shared_0_2x256[value5].words[1];
    uint fxo_shared_0_2x256Value106 = fxo_shared_0_2x256[value9.y].words[0];
    uint fxo_shared_0_2x256Value107 = fxo_shared_0_2x256[value9.y].words[1];

    if (fxo_shared_0_2x256Value104 < fxo_shared_0_2x256Value106)
    {
        fxo_shared_0_2x256[value5].words[0] = fxo_shared_0_2x256Value106;
        fxo_shared_0_2x256[value5].words[1] = fxo_shared_0_2x256Value107;
        fxo_shared_0_2x256[value9.y].words[0] = fxo_shared_0_2x256Value104;
        fxo_shared_0_2x256[value9.y].words[1] = fxo_shared_0_2x256Value105;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value108 = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value109 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value110 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value111 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value108 < fxo_shared_0_2x256Value110)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value110;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value111;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value108;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value109;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value112 = fxo_shared_0_2x256[value18].words[0];
    uint fxo_shared_0_2x256Value113 = fxo_shared_0_2x256[value18].words[1];
    uint fxo_shared_0_2x256Value114 = fxo_shared_0_2x256[value21].words[0];
    uint fxo_shared_0_2x256Value115 = fxo_shared_0_2x256[value21].words[1];

    if (fxo_shared_0_2x256Value112 < fxo_shared_0_2x256Value114)
    {
        fxo_shared_0_2x256[value18].words[0] = fxo_shared_0_2x256Value114;
        fxo_shared_0_2x256[value18].words[1] = fxo_shared_0_2x256Value115;
        fxo_shared_0_2x256[value21].words[0] = fxo_shared_0_2x256Value112;
        fxo_shared_0_2x256[value21].words[1] = fxo_shared_0_2x256Value113;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value22 = value17 ^ 64u;
    uint fxo_shared_0_2x256Value116 = fxo_shared_0_2x256[value17].words[0];
    uint fxo_shared_0_2x256Value117 = fxo_shared_0_2x256[value17].words[1];
    uint fxo_shared_0_2x256Value118 = fxo_shared_0_2x256[value22].words[0];
    uint fxo_shared_0_2x256Value119 = fxo_shared_0_2x256[value22].words[1];

    if (fxo_shared_0_2x256Value116 < fxo_shared_0_2x256Value118)
    {
        fxo_shared_0_2x256[value17].words[0] = fxo_shared_0_2x256Value118;
        fxo_shared_0_2x256[value17].words[1] = fxo_shared_0_2x256Value119;
        fxo_shared_0_2x256[value22].words[0] = fxo_shared_0_2x256Value116;
        fxo_shared_0_2x256[value22].words[1] = fxo_shared_0_2x256Value117;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value120 = fxo_shared_0_2x256[value16].words[0];
    uint fxo_shared_0_2x256Value121 = fxo_shared_0_2x256[value16].words[1];
    uint fxo_shared_0_2x256Value122 = fxo_shared_0_2x256[value19.y].words[0];
    uint fxo_shared_0_2x256Value123 = fxo_shared_0_2x256[value19.y].words[1];

    if (fxo_shared_0_2x256Value120 < fxo_shared_0_2x256Value122)
    {
        fxo_shared_0_2x256[value16].words[0] = fxo_shared_0_2x256Value122;
        fxo_shared_0_2x256[value16].words[1] = fxo_shared_0_2x256Value123;
        fxo_shared_0_2x256[value19.y].words[0] = fxo_shared_0_2x256Value120;
        fxo_shared_0_2x256[value19.y].words[1] = fxo_shared_0_2x256Value121;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value124 = fxo_shared_0_2x256[value8].words[0];
    uint fxo_shared_0_2x256Value125 = fxo_shared_0_2x256[value8].words[1];
    uint fxo_shared_0_2x256Value126 = fxo_shared_0_2x256[value13.y].words[0];
    uint fxo_shared_0_2x256Value127 = fxo_shared_0_2x256[value13.y].words[1];

    if (fxo_shared_0_2x256Value124 < fxo_shared_0_2x256Value126)
    {
        fxo_shared_0_2x256[value8].words[0] = fxo_shared_0_2x256Value126;
        fxo_shared_0_2x256[value8].words[1] = fxo_shared_0_2x256Value127;
        fxo_shared_0_2x256[value13.y].words[0] = fxo_shared_0_2x256Value124;
        fxo_shared_0_2x256[value13.y].words[1] = fxo_shared_0_2x256Value125;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value128 = fxo_shared_0_2x256[value7].words[0];
    uint fxo_shared_0_2x256Value129 = fxo_shared_0_2x256[value7].words[1];
    uint fxo_shared_0_2x256Value130 = fxo_shared_0_2x256[value14].words[0];
    uint fxo_shared_0_2x256Value131 = fxo_shared_0_2x256[value14].words[1];

    if (fxo_shared_0_2x256Value128 < fxo_shared_0_2x256Value130)
    {
        fxo_shared_0_2x256[value7].words[0] = fxo_shared_0_2x256Value130;
        fxo_shared_0_2x256[value7].words[1] = fxo_shared_0_2x256Value131;
        fxo_shared_0_2x256[value14].words[0] = fxo_shared_0_2x256Value128;
        fxo_shared_0_2x256[value14].words[1] = fxo_shared_0_2x256Value129;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value132 = fxo_shared_0_2x256[value6].words[0];
    uint fxo_shared_0_2x256Value133 = fxo_shared_0_2x256[value6].words[1];
    uint fxo_shared_0_2x256Value134 = fxo_shared_0_2x256[value12].words[0];
    uint fxo_shared_0_2x256Value135 = fxo_shared_0_2x256[value12].words[1];

    if (fxo_shared_0_2x256Value132 < fxo_shared_0_2x256Value134)
    {
        fxo_shared_0_2x256[value6].words[0] = fxo_shared_0_2x256Value134;
        fxo_shared_0_2x256[value6].words[1] = fxo_shared_0_2x256Value135;
        fxo_shared_0_2x256[value12].words[0] = fxo_shared_0_2x256Value132;
        fxo_shared_0_2x256[value12].words[1] = fxo_shared_0_2x256Value133;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value136 = fxo_shared_0_2x256[value5].words[0];
    uint fxo_shared_0_2x256Value137 = fxo_shared_0_2x256[value5].words[1];
    uint fxo_shared_0_2x256Value138 = fxo_shared_0_2x256[value9.y].words[0];
    uint fxo_shared_0_2x256Value139 = fxo_shared_0_2x256[value9.y].words[1];

    if (fxo_shared_0_2x256Value136 < fxo_shared_0_2x256Value138)
    {
        fxo_shared_0_2x256[value5].words[0] = fxo_shared_0_2x256Value138;
        fxo_shared_0_2x256[value5].words[1] = fxo_shared_0_2x256Value139;
        fxo_shared_0_2x256[value9.y].words[0] = fxo_shared_0_2x256Value136;
        fxo_shared_0_2x256[value9.y].words[1] = fxo_shared_0_2x256Value137;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value140 = fxo_shared_0_2x256[value2].words[0];
    uint fxo_shared_0_2x256Value141 = fxo_shared_0_2x256[value2].words[1];
    uint fxo_shared_0_2x256Value142 = fxo_shared_0_2x256[value3].words[0];
    uint fxo_shared_0_2x256Value143 = fxo_shared_0_2x256[value3].words[1];

    if (fxo_shared_0_2x256Value140 < fxo_shared_0_2x256Value142)
    {
        fxo_shared_0_2x256[value2].words[0] = fxo_shared_0_2x256Value142;
        fxo_shared_0_2x256[value2].words[1] = fxo_shared_0_2x256Value143;
        fxo_shared_0_2x256[value3].words[0] = fxo_shared_0_2x256Value140;
        fxo_shared_0_2x256[value3].words[1] = fxo_shared_0_2x256Value141;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x256Value144 = fxo_shared_0_2x256[value].words[0];
    uint fxo_shared_0_2x256Value145 = fxo_shared_0_2x256[value].words[1];

    g_keys[value] = fxo_shared_0_2x256Value144;
    g_values[value] = fxo_shared_0_2x256Value145;
}

[numthreads(1024, 1, 1)]
void fxo_entry4(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint value = groupID.x * 4096u + groupIndex;
    bool condition = value < g_keysCount;
    uint keysValue = g_keys[value];
    uint valuesValue = g_values[value];

    fxo_shared_0_2x4096[value].words[0] = condition ? keysValue : 0xffffffffu;
    fxo_shared_0_2x4096[value].words[1] = condition ? valuesValue : 0xffffffffu;

    uint3 value1 = value + uint3(1024u, 2048u, 3072u);
    bool3 condition1 = value1 < g_keysCount;
    uint keysValue1 = g_keys[value1.x];
    uint valuesValue1 = g_values[value1.x];

    fxo_shared_0_2x4096[value1.x].words[0] = condition1.x ? keysValue1 : 0xffffffffu;
    fxo_shared_0_2x4096[value1.x].words[1] = condition1.x ? valuesValue1 : 0xffffffffu;

    uint keysValue2 = g_keys[value1.y];
    uint valuesValue2 = g_values[value1.y];

    fxo_shared_0_2x4096[value1.y].words[0] = condition1.y ? keysValue2 : 0xffffffffu;
    fxo_shared_0_2x4096[value1.y].words[1] = condition1.y ? valuesValue2 : 0xffffffffu;

    uint keysValue3 = g_keys[value1.z];
    uint valuesValue3 = g_values[value1.z];
    uint value2 = condition1.z ? keysValue3 : 0xffffffffu;
    uint value3 = condition1.z ? valuesValue3 : 0xffffffffu;

    fxo_shared_0_2x4096[value1.z].words[0] = value2;
    fxo_shared_0_2x4096[value1.z].words[1] = value3;
    GroupMemoryBarrierWithGroupSync();

    uint value4 = groupIndex << 1u;
    uint value5 = (groupIndex << 1) | 1u;
    uint value6 = (groupIndex & 1023u) | 1024u;
    uint value7 = (groupIndex & 2047u) | 2048u;
    uint value8 = value5 ^ 1u;
    uint value10 = value7 ^ 4095u;
    uint2 value9 = value6 ^ uint2(2047u, 1024u);
    uint fxo_shared_0_2x4096Value = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value1 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value2 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value3 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value < fxo_shared_0_2x4096Value2)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value2;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value3;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value1;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value11 = value4 & uint4(2044u, 2040u, 2032u, 2016u);
    uint value12 = ((groupIndex & 1u) | (value11.x & 0xfffffffeu)) + 2u;
    uint value13 = ((groupIndex & 3u) | (value11.y & 0xfffffffcu)) + 4u;
    uint value14 = ((groupIndex & 7u) | (value11.z & 0xfffffff8u)) + 8u;
    uint value15 = ((groupIndex & 15u) | (value11.w & 0xfffffff0u)) + 16u;
    uint value17 = value13 ^ 7u;
    uint2 value16 = value12 ^ uint2(3u, 2u);
    uint value18 = value14 ^ 15u;
    uint fxo_shared_0_2x4096Value4 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value5 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value6 = fxo_shared_0_2x4096[value16.x].words[0];
    uint fxo_shared_0_2x4096Value7 = fxo_shared_0_2x4096[value16.x].words[1];

    if (fxo_shared_0_2x4096Value4 < fxo_shared_0_2x4096Value6)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value6;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value7;
        fxo_shared_0_2x4096[value16.x].words[0] = fxo_shared_0_2x4096Value4;
        fxo_shared_0_2x4096[value16.x].words[1] = fxo_shared_0_2x4096Value5;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value8 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value9 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value10 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value11 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value8 < fxo_shared_0_2x4096Value10)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value10;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value11;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value8;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value9;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value12 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value13 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value14 = fxo_shared_0_2x4096[value17].words[0];
    uint fxo_shared_0_2x4096Value15 = fxo_shared_0_2x4096[value17].words[1];

    if (fxo_shared_0_2x4096Value12 < fxo_shared_0_2x4096Value14)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value14;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value15;
        fxo_shared_0_2x4096[value17].words[0] = fxo_shared_0_2x4096Value12;
        fxo_shared_0_2x4096[value17].words[1] = fxo_shared_0_2x4096Value13;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value16 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value17 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value18 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value19 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value16 < fxo_shared_0_2x4096Value18)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value18;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value19;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value16;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value17;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value20 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value21 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value22 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value23 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value20 < fxo_shared_0_2x4096Value22)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value22;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value23;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value20;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value21;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value24 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value25 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value26 = fxo_shared_0_2x4096[value18].words[0];
    uint fxo_shared_0_2x4096Value27 = fxo_shared_0_2x4096[value18].words[1];

    if (fxo_shared_0_2x4096Value24 < fxo_shared_0_2x4096Value26)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value26;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value27;
        fxo_shared_0_2x4096[value18].words[0] = fxo_shared_0_2x4096Value24;
        fxo_shared_0_2x4096[value18].words[1] = fxo_shared_0_2x4096Value25;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value19 = value13 ^ 4u;
    uint value21 = value14 ^ 8u;
    uint2 value20 = value15 ^ uint2(31u, 16u);
    uint fxo_shared_0_2x4096Value28 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value29 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value30 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value31 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value28 < fxo_shared_0_2x4096Value30)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value30;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value31;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value28;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value29;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value32 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value33 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value34 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value35 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value32 < fxo_shared_0_2x4096Value34)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value34;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value35;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value32;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value33;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value36 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value37 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value38 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value39 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value36 < fxo_shared_0_2x4096Value38)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value38;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value39;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value36;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value37;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value40 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value41 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value42 = fxo_shared_0_2x4096[value20.x].words[0];
    uint fxo_shared_0_2x4096Value43 = fxo_shared_0_2x4096[value20.x].words[1];

    if (fxo_shared_0_2x4096Value40 < fxo_shared_0_2x4096Value42)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value42;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value43;
        fxo_shared_0_2x4096[value20.x].words[0] = fxo_shared_0_2x4096Value40;
        fxo_shared_0_2x4096[value20.x].words[1] = fxo_shared_0_2x4096Value41;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value44 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value45 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value46 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value47 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value44 < fxo_shared_0_2x4096Value46)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value46;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value47;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value44;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value45;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value48 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value49 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value50 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value51 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value48 < fxo_shared_0_2x4096Value50)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value50;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value51;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value48;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value49;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value52 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value53 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value54 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value55 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value52 < fxo_shared_0_2x4096Value54)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value54;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value55;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value52;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value53;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value56 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value57 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value58 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value59 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value56 < fxo_shared_0_2x4096Value58)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value58;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value59;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value56;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value57;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value22 = value4 & uint4(1984u, 1920u, 1792u, 1536u);
    uint value23 = ((groupIndex & 31u) | (value22.x & 0xffffffe0u)) + 32u;
    uint value24 = ((groupIndex & 63u) | (value22.y & 0xffffffc0u)) + 64u;
    uint value25 = ((groupIndex & 127u) | (value22.z & 0xffffff80u)) + 128u;
    uint value26 = ((groupIndex & 255u) | (value22.w & 0xffffff00u)) + 256u;
    uint value28 = value24 ^ 127u;
    uint2 value27 = value23 ^ uint2(63u, 32u);
    uint value29 = value25 ^ 255u;
    uint fxo_shared_0_2x4096Value60 = fxo_shared_0_2x4096[value23].words[0];
    uint fxo_shared_0_2x4096Value61 = fxo_shared_0_2x4096[value23].words[1];
    uint fxo_shared_0_2x4096Value62 = fxo_shared_0_2x4096[value27.x].words[0];
    uint fxo_shared_0_2x4096Value63 = fxo_shared_0_2x4096[value27.x].words[1];

    if (fxo_shared_0_2x4096Value60 < fxo_shared_0_2x4096Value62)
    {
        fxo_shared_0_2x4096[value23].words[0] = fxo_shared_0_2x4096Value62;
        fxo_shared_0_2x4096[value23].words[1] = fxo_shared_0_2x4096Value63;
        fxo_shared_0_2x4096[value27.x].words[0] = fxo_shared_0_2x4096Value60;
        fxo_shared_0_2x4096[value27.x].words[1] = fxo_shared_0_2x4096Value61;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value64 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value65 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value66 = fxo_shared_0_2x4096[value20.y].words[0];
    uint fxo_shared_0_2x4096Value67 = fxo_shared_0_2x4096[value20.y].words[1];

    if (fxo_shared_0_2x4096Value64 < fxo_shared_0_2x4096Value66)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value66;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value67;
        fxo_shared_0_2x4096[value20.y].words[0] = fxo_shared_0_2x4096Value64;
        fxo_shared_0_2x4096[value20.y].words[1] = fxo_shared_0_2x4096Value65;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value68 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value69 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value70 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value71 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value68 < fxo_shared_0_2x4096Value70)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value70;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value71;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value68;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value69;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value72 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value73 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value74 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value75 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value72 < fxo_shared_0_2x4096Value74)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value74;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value75;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value72;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value73;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value76 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value77 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value78 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value79 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value76 < fxo_shared_0_2x4096Value78)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value78;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value79;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value76;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value77;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value80 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value81 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value82 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value83 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value80 < fxo_shared_0_2x4096Value82)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value82;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value83;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value80;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value81;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value84 = fxo_shared_0_2x4096[value24].words[0];
    uint fxo_shared_0_2x4096Value85 = fxo_shared_0_2x4096[value24].words[1];
    uint fxo_shared_0_2x4096Value86 = fxo_shared_0_2x4096[value28].words[0];
    uint fxo_shared_0_2x4096Value87 = fxo_shared_0_2x4096[value28].words[1];

    if (fxo_shared_0_2x4096Value84 < fxo_shared_0_2x4096Value86)
    {
        fxo_shared_0_2x4096[value24].words[0] = fxo_shared_0_2x4096Value86;
        fxo_shared_0_2x4096[value24].words[1] = fxo_shared_0_2x4096Value87;
        fxo_shared_0_2x4096[value28].words[0] = fxo_shared_0_2x4096Value84;
        fxo_shared_0_2x4096[value28].words[1] = fxo_shared_0_2x4096Value85;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value88 = fxo_shared_0_2x4096[value23].words[0];
    uint fxo_shared_0_2x4096Value89 = fxo_shared_0_2x4096[value23].words[1];
    uint fxo_shared_0_2x4096Value90 = fxo_shared_0_2x4096[value27.y].words[0];
    uint fxo_shared_0_2x4096Value91 = fxo_shared_0_2x4096[value27.y].words[1];

    if (fxo_shared_0_2x4096Value88 < fxo_shared_0_2x4096Value90)
    {
        fxo_shared_0_2x4096[value23].words[0] = fxo_shared_0_2x4096Value90;
        fxo_shared_0_2x4096[value23].words[1] = fxo_shared_0_2x4096Value91;
        fxo_shared_0_2x4096[value27.y].words[0] = fxo_shared_0_2x4096Value88;
        fxo_shared_0_2x4096[value27.y].words[1] = fxo_shared_0_2x4096Value89;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value92 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value93 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value94 = fxo_shared_0_2x4096[value20.y].words[0];
    uint fxo_shared_0_2x4096Value95 = fxo_shared_0_2x4096[value20.y].words[1];

    if (fxo_shared_0_2x4096Value92 < fxo_shared_0_2x4096Value94)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value94;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value95;
        fxo_shared_0_2x4096[value20.y].words[0] = fxo_shared_0_2x4096Value92;
        fxo_shared_0_2x4096[value20.y].words[1] = fxo_shared_0_2x4096Value93;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value96 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value97 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value98 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value99 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value96 < fxo_shared_0_2x4096Value98)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value98;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value99;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value96;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value97;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value100 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value101 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value102 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value103 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value100 < fxo_shared_0_2x4096Value102)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value102;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value103;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value100;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value101;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value104 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value105 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value106 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value107 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value104 < fxo_shared_0_2x4096Value106)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value106;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value107;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value104;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value105;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value108 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value109 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value110 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value111 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value108 < fxo_shared_0_2x4096Value110)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value110;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value111;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value108;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value109;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value112 = fxo_shared_0_2x4096[value25].words[0];
    uint fxo_shared_0_2x4096Value113 = fxo_shared_0_2x4096[value25].words[1];
    uint fxo_shared_0_2x4096Value114 = fxo_shared_0_2x4096[value29].words[0];
    uint fxo_shared_0_2x4096Value115 = fxo_shared_0_2x4096[value29].words[1];

    if (fxo_shared_0_2x4096Value112 < fxo_shared_0_2x4096Value114)
    {
        fxo_shared_0_2x4096[value25].words[0] = fxo_shared_0_2x4096Value114;
        fxo_shared_0_2x4096[value25].words[1] = fxo_shared_0_2x4096Value115;
        fxo_shared_0_2x4096[value29].words[0] = fxo_shared_0_2x4096Value112;
        fxo_shared_0_2x4096[value29].words[1] = fxo_shared_0_2x4096Value113;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value30 = value24 ^ 64u;
    uint value32 = value25 ^ 128u;
    uint2 value31 = value26 ^ uint2(511u, 256u);
    uint fxo_shared_0_2x4096Value116 = fxo_shared_0_2x4096[value24].words[0];
    uint fxo_shared_0_2x4096Value117 = fxo_shared_0_2x4096[value24].words[1];
    uint fxo_shared_0_2x4096Value118 = fxo_shared_0_2x4096[value30].words[0];
    uint fxo_shared_0_2x4096Value119 = fxo_shared_0_2x4096[value30].words[1];

    if (fxo_shared_0_2x4096Value116 < fxo_shared_0_2x4096Value118)
    {
        fxo_shared_0_2x4096[value24].words[0] = fxo_shared_0_2x4096Value118;
        fxo_shared_0_2x4096[value24].words[1] = fxo_shared_0_2x4096Value119;
        fxo_shared_0_2x4096[value30].words[0] = fxo_shared_0_2x4096Value116;
        fxo_shared_0_2x4096[value30].words[1] = fxo_shared_0_2x4096Value117;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value120 = fxo_shared_0_2x4096[value23].words[0];
    uint fxo_shared_0_2x4096Value121 = fxo_shared_0_2x4096[value23].words[1];
    uint fxo_shared_0_2x4096Value122 = fxo_shared_0_2x4096[value27.y].words[0];
    uint fxo_shared_0_2x4096Value123 = fxo_shared_0_2x4096[value27.y].words[1];

    if (fxo_shared_0_2x4096Value120 < fxo_shared_0_2x4096Value122)
    {
        fxo_shared_0_2x4096[value23].words[0] = fxo_shared_0_2x4096Value122;
        fxo_shared_0_2x4096[value23].words[1] = fxo_shared_0_2x4096Value123;
        fxo_shared_0_2x4096[value27.y].words[0] = fxo_shared_0_2x4096Value120;
        fxo_shared_0_2x4096[value27.y].words[1] = fxo_shared_0_2x4096Value121;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value124 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value125 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value126 = fxo_shared_0_2x4096[value20.y].words[0];
    uint fxo_shared_0_2x4096Value127 = fxo_shared_0_2x4096[value20.y].words[1];

    if (fxo_shared_0_2x4096Value124 < fxo_shared_0_2x4096Value126)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value126;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value127;
        fxo_shared_0_2x4096[value20.y].words[0] = fxo_shared_0_2x4096Value124;
        fxo_shared_0_2x4096[value20.y].words[1] = fxo_shared_0_2x4096Value125;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value128 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value129 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value130 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value131 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value128 < fxo_shared_0_2x4096Value130)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value130;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value131;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value128;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value129;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value132 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value133 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value134 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value135 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value132 < fxo_shared_0_2x4096Value134)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value134;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value135;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value132;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value133;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value136 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value137 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value138 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value139 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value136 < fxo_shared_0_2x4096Value138)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value138;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value139;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value136;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value137;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value140 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value141 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value142 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value143 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value140 < fxo_shared_0_2x4096Value142)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value142;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value143;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value140;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value141;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value144 = fxo_shared_0_2x4096[value26].words[0];
    uint fxo_shared_0_2x4096Value145 = fxo_shared_0_2x4096[value26].words[1];
    uint fxo_shared_0_2x4096Value146 = fxo_shared_0_2x4096[value31.x].words[0];
    uint fxo_shared_0_2x4096Value147 = fxo_shared_0_2x4096[value31.x].words[1];

    if (fxo_shared_0_2x4096Value144 < fxo_shared_0_2x4096Value146)
    {
        fxo_shared_0_2x4096[value26].words[0] = fxo_shared_0_2x4096Value146;
        fxo_shared_0_2x4096[value26].words[1] = fxo_shared_0_2x4096Value147;
        fxo_shared_0_2x4096[value31.x].words[0] = fxo_shared_0_2x4096Value144;
        fxo_shared_0_2x4096[value31.x].words[1] = fxo_shared_0_2x4096Value145;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value148 = fxo_shared_0_2x4096[value25].words[0];
    uint fxo_shared_0_2x4096Value149 = fxo_shared_0_2x4096[value25].words[1];
    uint fxo_shared_0_2x4096Value150 = fxo_shared_0_2x4096[value32].words[0];
    uint fxo_shared_0_2x4096Value151 = fxo_shared_0_2x4096[value32].words[1];

    if (fxo_shared_0_2x4096Value148 < fxo_shared_0_2x4096Value150)
    {
        fxo_shared_0_2x4096[value25].words[0] = fxo_shared_0_2x4096Value150;
        fxo_shared_0_2x4096[value25].words[1] = fxo_shared_0_2x4096Value151;
        fxo_shared_0_2x4096[value32].words[0] = fxo_shared_0_2x4096Value148;
        fxo_shared_0_2x4096[value32].words[1] = fxo_shared_0_2x4096Value149;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value152 = fxo_shared_0_2x4096[value24].words[0];
    uint fxo_shared_0_2x4096Value153 = fxo_shared_0_2x4096[value24].words[1];
    uint fxo_shared_0_2x4096Value154 = fxo_shared_0_2x4096[value30].words[0];
    uint fxo_shared_0_2x4096Value155 = fxo_shared_0_2x4096[value30].words[1];

    if (fxo_shared_0_2x4096Value152 < fxo_shared_0_2x4096Value154)
    {
        fxo_shared_0_2x4096[value24].words[0] = fxo_shared_0_2x4096Value154;
        fxo_shared_0_2x4096[value24].words[1] = fxo_shared_0_2x4096Value155;
        fxo_shared_0_2x4096[value30].words[0] = fxo_shared_0_2x4096Value152;
        fxo_shared_0_2x4096[value30].words[1] = fxo_shared_0_2x4096Value153;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value156 = fxo_shared_0_2x4096[value23].words[0];
    uint fxo_shared_0_2x4096Value157 = fxo_shared_0_2x4096[value23].words[1];
    uint fxo_shared_0_2x4096Value158 = fxo_shared_0_2x4096[value27.y].words[0];
    uint fxo_shared_0_2x4096Value159 = fxo_shared_0_2x4096[value27.y].words[1];

    if (fxo_shared_0_2x4096Value156 < fxo_shared_0_2x4096Value158)
    {
        fxo_shared_0_2x4096[value23].words[0] = fxo_shared_0_2x4096Value158;
        fxo_shared_0_2x4096[value23].words[1] = fxo_shared_0_2x4096Value159;
        fxo_shared_0_2x4096[value27.y].words[0] = fxo_shared_0_2x4096Value156;
        fxo_shared_0_2x4096[value27.y].words[1] = fxo_shared_0_2x4096Value157;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value160 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value161 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value162 = fxo_shared_0_2x4096[value20.y].words[0];
    uint fxo_shared_0_2x4096Value163 = fxo_shared_0_2x4096[value20.y].words[1];

    if (fxo_shared_0_2x4096Value160 < fxo_shared_0_2x4096Value162)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value162;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value163;
        fxo_shared_0_2x4096[value20.y].words[0] = fxo_shared_0_2x4096Value160;
        fxo_shared_0_2x4096[value20.y].words[1] = fxo_shared_0_2x4096Value161;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value164 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value165 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value166 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value167 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value164 < fxo_shared_0_2x4096Value166)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value166;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value167;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value164;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value165;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value168 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value169 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value170 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value171 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value168 < fxo_shared_0_2x4096Value170)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value170;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value171;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value168;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value169;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value172 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value173 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value174 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value175 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value172 < fxo_shared_0_2x4096Value174)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value174;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value175;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value172;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value173;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value176 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value177 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value178 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value179 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value176 < fxo_shared_0_2x4096Value178)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value178;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value179;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value176;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value177;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value33 = ((groupIndex & 511u) | (value4 & 1024u & 0xfffffe00u)) + 512u;
    uint2 value34 = value33 ^ uint2(1023u, 512u);
    uint fxo_shared_0_2x4096Value180 = fxo_shared_0_2x4096[value33].words[0];
    uint fxo_shared_0_2x4096Value181 = fxo_shared_0_2x4096[value33].words[1];
    uint fxo_shared_0_2x4096Value182 = fxo_shared_0_2x4096[value34.x].words[0];
    uint fxo_shared_0_2x4096Value183 = fxo_shared_0_2x4096[value34.x].words[1];

    if (fxo_shared_0_2x4096Value180 < fxo_shared_0_2x4096Value182)
    {
        fxo_shared_0_2x4096[value33].words[0] = fxo_shared_0_2x4096Value182;
        fxo_shared_0_2x4096[value33].words[1] = fxo_shared_0_2x4096Value183;
        fxo_shared_0_2x4096[value34.x].words[0] = fxo_shared_0_2x4096Value180;
        fxo_shared_0_2x4096[value34.x].words[1] = fxo_shared_0_2x4096Value181;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value184 = fxo_shared_0_2x4096[value26].words[0];
    uint fxo_shared_0_2x4096Value185 = fxo_shared_0_2x4096[value26].words[1];
    uint fxo_shared_0_2x4096Value186 = fxo_shared_0_2x4096[value31.y].words[0];
    uint fxo_shared_0_2x4096Value187 = fxo_shared_0_2x4096[value31.y].words[1];

    if (fxo_shared_0_2x4096Value184 < fxo_shared_0_2x4096Value186)
    {
        fxo_shared_0_2x4096[value26].words[0] = fxo_shared_0_2x4096Value186;
        fxo_shared_0_2x4096[value26].words[1] = fxo_shared_0_2x4096Value187;
        fxo_shared_0_2x4096[value31.y].words[0] = fxo_shared_0_2x4096Value184;
        fxo_shared_0_2x4096[value31.y].words[1] = fxo_shared_0_2x4096Value185;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value188 = fxo_shared_0_2x4096[value25].words[0];
    uint fxo_shared_0_2x4096Value189 = fxo_shared_0_2x4096[value25].words[1];
    uint fxo_shared_0_2x4096Value190 = fxo_shared_0_2x4096[value32].words[0];
    uint fxo_shared_0_2x4096Value191 = fxo_shared_0_2x4096[value32].words[1];

    if (fxo_shared_0_2x4096Value188 < fxo_shared_0_2x4096Value190)
    {
        fxo_shared_0_2x4096[value25].words[0] = fxo_shared_0_2x4096Value190;
        fxo_shared_0_2x4096[value25].words[1] = fxo_shared_0_2x4096Value191;
        fxo_shared_0_2x4096[value32].words[0] = fxo_shared_0_2x4096Value188;
        fxo_shared_0_2x4096[value32].words[1] = fxo_shared_0_2x4096Value189;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value192 = fxo_shared_0_2x4096[value24].words[0];
    uint fxo_shared_0_2x4096Value193 = fxo_shared_0_2x4096[value24].words[1];
    uint fxo_shared_0_2x4096Value194 = fxo_shared_0_2x4096[value30].words[0];
    uint fxo_shared_0_2x4096Value195 = fxo_shared_0_2x4096[value30].words[1];

    if (fxo_shared_0_2x4096Value192 < fxo_shared_0_2x4096Value194)
    {
        fxo_shared_0_2x4096[value24].words[0] = fxo_shared_0_2x4096Value194;
        fxo_shared_0_2x4096[value24].words[1] = fxo_shared_0_2x4096Value195;
        fxo_shared_0_2x4096[value30].words[0] = fxo_shared_0_2x4096Value192;
        fxo_shared_0_2x4096[value30].words[1] = fxo_shared_0_2x4096Value193;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value196 = fxo_shared_0_2x4096[value23].words[0];
    uint fxo_shared_0_2x4096Value197 = fxo_shared_0_2x4096[value23].words[1];
    uint fxo_shared_0_2x4096Value198 = fxo_shared_0_2x4096[value27.y].words[0];
    uint fxo_shared_0_2x4096Value199 = fxo_shared_0_2x4096[value27.y].words[1];

    if (fxo_shared_0_2x4096Value196 < fxo_shared_0_2x4096Value198)
    {
        fxo_shared_0_2x4096[value23].words[0] = fxo_shared_0_2x4096Value198;
        fxo_shared_0_2x4096[value23].words[1] = fxo_shared_0_2x4096Value199;
        fxo_shared_0_2x4096[value27.y].words[0] = fxo_shared_0_2x4096Value196;
        fxo_shared_0_2x4096[value27.y].words[1] = fxo_shared_0_2x4096Value197;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value200 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value201 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value202 = fxo_shared_0_2x4096[value20.y].words[0];
    uint fxo_shared_0_2x4096Value203 = fxo_shared_0_2x4096[value20.y].words[1];

    if (fxo_shared_0_2x4096Value200 < fxo_shared_0_2x4096Value202)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value202;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value203;
        fxo_shared_0_2x4096[value20.y].words[0] = fxo_shared_0_2x4096Value200;
        fxo_shared_0_2x4096[value20.y].words[1] = fxo_shared_0_2x4096Value201;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value204 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value205 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value206 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value207 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value204 < fxo_shared_0_2x4096Value206)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value206;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value207;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value204;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value205;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value208 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value209 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value210 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value211 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value208 < fxo_shared_0_2x4096Value210)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value210;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value211;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value208;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value209;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value212 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value213 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value214 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value215 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value212 < fxo_shared_0_2x4096Value214)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value214;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value215;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value212;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value213;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value216 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value217 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value218 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value219 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value216 < fxo_shared_0_2x4096Value218)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value218;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value219;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value216;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value217;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value220 = fxo_shared_0_2x4096[value6].words[0];
    uint fxo_shared_0_2x4096Value221 = fxo_shared_0_2x4096[value6].words[1];
    uint fxo_shared_0_2x4096Value222 = fxo_shared_0_2x4096[value9.x].words[0];
    uint fxo_shared_0_2x4096Value223 = fxo_shared_0_2x4096[value9.x].words[1];

    if (fxo_shared_0_2x4096Value220 < fxo_shared_0_2x4096Value222)
    {
        fxo_shared_0_2x4096[value6].words[0] = fxo_shared_0_2x4096Value222;
        fxo_shared_0_2x4096[value6].words[1] = fxo_shared_0_2x4096Value223;
        fxo_shared_0_2x4096[value9.x].words[0] = fxo_shared_0_2x4096Value220;
        fxo_shared_0_2x4096[value9.x].words[1] = fxo_shared_0_2x4096Value221;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value224 = fxo_shared_0_2x4096[value33].words[0];
    uint fxo_shared_0_2x4096Value225 = fxo_shared_0_2x4096[value33].words[1];
    uint fxo_shared_0_2x4096Value226 = fxo_shared_0_2x4096[value34.y].words[0];
    uint fxo_shared_0_2x4096Value227 = fxo_shared_0_2x4096[value34.y].words[1];

    if (fxo_shared_0_2x4096Value224 < fxo_shared_0_2x4096Value226)
    {
        fxo_shared_0_2x4096[value33].words[0] = fxo_shared_0_2x4096Value226;
        fxo_shared_0_2x4096[value33].words[1] = fxo_shared_0_2x4096Value227;
        fxo_shared_0_2x4096[value34.y].words[0] = fxo_shared_0_2x4096Value224;
        fxo_shared_0_2x4096[value34.y].words[1] = fxo_shared_0_2x4096Value225;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value228 = fxo_shared_0_2x4096[value26].words[0];
    uint fxo_shared_0_2x4096Value229 = fxo_shared_0_2x4096[value26].words[1];
    uint fxo_shared_0_2x4096Value230 = fxo_shared_0_2x4096[value31.y].words[0];
    uint fxo_shared_0_2x4096Value231 = fxo_shared_0_2x4096[value31.y].words[1];

    if (fxo_shared_0_2x4096Value228 < fxo_shared_0_2x4096Value230)
    {
        fxo_shared_0_2x4096[value26].words[0] = fxo_shared_0_2x4096Value230;
        fxo_shared_0_2x4096[value26].words[1] = fxo_shared_0_2x4096Value231;
        fxo_shared_0_2x4096[value31.y].words[0] = fxo_shared_0_2x4096Value228;
        fxo_shared_0_2x4096[value31.y].words[1] = fxo_shared_0_2x4096Value229;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value232 = fxo_shared_0_2x4096[value25].words[0];
    uint fxo_shared_0_2x4096Value233 = fxo_shared_0_2x4096[value25].words[1];
    uint fxo_shared_0_2x4096Value234 = fxo_shared_0_2x4096[value32].words[0];
    uint fxo_shared_0_2x4096Value235 = fxo_shared_0_2x4096[value32].words[1];

    if (fxo_shared_0_2x4096Value232 < fxo_shared_0_2x4096Value234)
    {
        fxo_shared_0_2x4096[value25].words[0] = fxo_shared_0_2x4096Value234;
        fxo_shared_0_2x4096[value25].words[1] = fxo_shared_0_2x4096Value235;
        fxo_shared_0_2x4096[value32].words[0] = fxo_shared_0_2x4096Value232;
        fxo_shared_0_2x4096[value32].words[1] = fxo_shared_0_2x4096Value233;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value236 = fxo_shared_0_2x4096[value24].words[0];
    uint fxo_shared_0_2x4096Value237 = fxo_shared_0_2x4096[value24].words[1];
    uint fxo_shared_0_2x4096Value238 = fxo_shared_0_2x4096[value30].words[0];
    uint fxo_shared_0_2x4096Value239 = fxo_shared_0_2x4096[value30].words[1];

    if (fxo_shared_0_2x4096Value236 < fxo_shared_0_2x4096Value238)
    {
        fxo_shared_0_2x4096[value24].words[0] = fxo_shared_0_2x4096Value238;
        fxo_shared_0_2x4096[value24].words[1] = fxo_shared_0_2x4096Value239;
        fxo_shared_0_2x4096[value30].words[0] = fxo_shared_0_2x4096Value236;
        fxo_shared_0_2x4096[value30].words[1] = fxo_shared_0_2x4096Value237;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value240 = fxo_shared_0_2x4096[value23].words[0];
    uint fxo_shared_0_2x4096Value241 = fxo_shared_0_2x4096[value23].words[1];
    uint fxo_shared_0_2x4096Value242 = fxo_shared_0_2x4096[value27.y].words[0];
    uint fxo_shared_0_2x4096Value243 = fxo_shared_0_2x4096[value27.y].words[1];

    if (fxo_shared_0_2x4096Value240 < fxo_shared_0_2x4096Value242)
    {
        fxo_shared_0_2x4096[value23].words[0] = fxo_shared_0_2x4096Value242;
        fxo_shared_0_2x4096[value23].words[1] = fxo_shared_0_2x4096Value243;
        fxo_shared_0_2x4096[value27.y].words[0] = fxo_shared_0_2x4096Value240;
        fxo_shared_0_2x4096[value27.y].words[1] = fxo_shared_0_2x4096Value241;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value244 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value245 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value246 = fxo_shared_0_2x4096[value20.y].words[0];
    uint fxo_shared_0_2x4096Value247 = fxo_shared_0_2x4096[value20.y].words[1];

    if (fxo_shared_0_2x4096Value244 < fxo_shared_0_2x4096Value246)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value246;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value247;
        fxo_shared_0_2x4096[value20.y].words[0] = fxo_shared_0_2x4096Value244;
        fxo_shared_0_2x4096[value20.y].words[1] = fxo_shared_0_2x4096Value245;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value248 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value249 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value250 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value251 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value248 < fxo_shared_0_2x4096Value250)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value250;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value251;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value248;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value249;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value252 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value253 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value254 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value255 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value252 < fxo_shared_0_2x4096Value254)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value254;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value255;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value252;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value253;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value256 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value257 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value258 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value259 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value256 < fxo_shared_0_2x4096Value258)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value258;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value259;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value256;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value257;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value260 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value261 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value262 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value263 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value260 < fxo_shared_0_2x4096Value262)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value262;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value263;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value260;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value261;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value264 = fxo_shared_0_2x4096[value7].words[0];
    uint fxo_shared_0_2x4096Value265 = fxo_shared_0_2x4096[value7].words[1];
    uint fxo_shared_0_2x4096Value266 = fxo_shared_0_2x4096[value10].words[0];
    uint fxo_shared_0_2x4096Value267 = fxo_shared_0_2x4096[value10].words[1];

    if (fxo_shared_0_2x4096Value264 < fxo_shared_0_2x4096Value266)
    {
        fxo_shared_0_2x4096[value7].words[0] = fxo_shared_0_2x4096Value266;
        fxo_shared_0_2x4096[value7].words[1] = fxo_shared_0_2x4096Value267;
        fxo_shared_0_2x4096[value10].words[0] = fxo_shared_0_2x4096Value264;
        fxo_shared_0_2x4096[value10].words[1] = fxo_shared_0_2x4096Value265;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value268 = fxo_shared_0_2x4096[value6].words[0];
    uint fxo_shared_0_2x4096Value269 = fxo_shared_0_2x4096[value6].words[1];
    uint fxo_shared_0_2x4096Value270 = fxo_shared_0_2x4096[value9.y].words[0];
    uint fxo_shared_0_2x4096Value271 = fxo_shared_0_2x4096[value9.y].words[1];

    if (fxo_shared_0_2x4096Value268 < fxo_shared_0_2x4096Value270)
    {
        fxo_shared_0_2x4096[value6].words[0] = fxo_shared_0_2x4096Value270;
        fxo_shared_0_2x4096[value6].words[1] = fxo_shared_0_2x4096Value271;
        fxo_shared_0_2x4096[value9.y].words[0] = fxo_shared_0_2x4096Value268;
        fxo_shared_0_2x4096[value9.y].words[1] = fxo_shared_0_2x4096Value269;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value272 = fxo_shared_0_2x4096[value33].words[0];
    uint fxo_shared_0_2x4096Value273 = fxo_shared_0_2x4096[value33].words[1];
    uint fxo_shared_0_2x4096Value274 = fxo_shared_0_2x4096[value34.y].words[0];
    uint fxo_shared_0_2x4096Value275 = fxo_shared_0_2x4096[value34.y].words[1];

    if (fxo_shared_0_2x4096Value272 < fxo_shared_0_2x4096Value274)
    {
        fxo_shared_0_2x4096[value33].words[0] = fxo_shared_0_2x4096Value274;
        fxo_shared_0_2x4096[value33].words[1] = fxo_shared_0_2x4096Value275;
        fxo_shared_0_2x4096[value34.y].words[0] = fxo_shared_0_2x4096Value272;
        fxo_shared_0_2x4096[value34.y].words[1] = fxo_shared_0_2x4096Value273;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value276 = fxo_shared_0_2x4096[value26].words[0];
    uint fxo_shared_0_2x4096Value277 = fxo_shared_0_2x4096[value26].words[1];
    uint fxo_shared_0_2x4096Value278 = fxo_shared_0_2x4096[value31.y].words[0];
    uint fxo_shared_0_2x4096Value279 = fxo_shared_0_2x4096[value31.y].words[1];

    if (fxo_shared_0_2x4096Value276 < fxo_shared_0_2x4096Value278)
    {
        fxo_shared_0_2x4096[value26].words[0] = fxo_shared_0_2x4096Value278;
        fxo_shared_0_2x4096[value26].words[1] = fxo_shared_0_2x4096Value279;
        fxo_shared_0_2x4096[value31.y].words[0] = fxo_shared_0_2x4096Value276;
        fxo_shared_0_2x4096[value31.y].words[1] = fxo_shared_0_2x4096Value277;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value280 = fxo_shared_0_2x4096[value25].words[0];
    uint fxo_shared_0_2x4096Value281 = fxo_shared_0_2x4096[value25].words[1];
    uint fxo_shared_0_2x4096Value282 = fxo_shared_0_2x4096[value32].words[0];
    uint fxo_shared_0_2x4096Value283 = fxo_shared_0_2x4096[value32].words[1];

    if (fxo_shared_0_2x4096Value280 < fxo_shared_0_2x4096Value282)
    {
        fxo_shared_0_2x4096[value25].words[0] = fxo_shared_0_2x4096Value282;
        fxo_shared_0_2x4096[value25].words[1] = fxo_shared_0_2x4096Value283;
        fxo_shared_0_2x4096[value32].words[0] = fxo_shared_0_2x4096Value280;
        fxo_shared_0_2x4096[value32].words[1] = fxo_shared_0_2x4096Value281;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value284 = fxo_shared_0_2x4096[value24].words[0];
    uint fxo_shared_0_2x4096Value285 = fxo_shared_0_2x4096[value24].words[1];
    uint fxo_shared_0_2x4096Value286 = fxo_shared_0_2x4096[value30].words[0];
    uint fxo_shared_0_2x4096Value287 = fxo_shared_0_2x4096[value30].words[1];

    if (fxo_shared_0_2x4096Value284 < fxo_shared_0_2x4096Value286)
    {
        fxo_shared_0_2x4096[value24].words[0] = fxo_shared_0_2x4096Value286;
        fxo_shared_0_2x4096[value24].words[1] = fxo_shared_0_2x4096Value287;
        fxo_shared_0_2x4096[value30].words[0] = fxo_shared_0_2x4096Value284;
        fxo_shared_0_2x4096[value30].words[1] = fxo_shared_0_2x4096Value285;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value288 = fxo_shared_0_2x4096[value23].words[0];
    uint fxo_shared_0_2x4096Value289 = fxo_shared_0_2x4096[value23].words[1];
    uint fxo_shared_0_2x4096Value290 = fxo_shared_0_2x4096[value27.y].words[0];
    uint fxo_shared_0_2x4096Value291 = fxo_shared_0_2x4096[value27.y].words[1];

    if (fxo_shared_0_2x4096Value288 < fxo_shared_0_2x4096Value290)
    {
        fxo_shared_0_2x4096[value23].words[0] = fxo_shared_0_2x4096Value290;
        fxo_shared_0_2x4096[value23].words[1] = fxo_shared_0_2x4096Value291;
        fxo_shared_0_2x4096[value27.y].words[0] = fxo_shared_0_2x4096Value288;
        fxo_shared_0_2x4096[value27.y].words[1] = fxo_shared_0_2x4096Value289;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value292 = fxo_shared_0_2x4096[value15].words[0];
    uint fxo_shared_0_2x4096Value293 = fxo_shared_0_2x4096[value15].words[1];
    uint fxo_shared_0_2x4096Value294 = fxo_shared_0_2x4096[value20.y].words[0];
    uint fxo_shared_0_2x4096Value295 = fxo_shared_0_2x4096[value20.y].words[1];

    if (fxo_shared_0_2x4096Value292 < fxo_shared_0_2x4096Value294)
    {
        fxo_shared_0_2x4096[value15].words[0] = fxo_shared_0_2x4096Value294;
        fxo_shared_0_2x4096[value15].words[1] = fxo_shared_0_2x4096Value295;
        fxo_shared_0_2x4096[value20.y].words[0] = fxo_shared_0_2x4096Value292;
        fxo_shared_0_2x4096[value20.y].words[1] = fxo_shared_0_2x4096Value293;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value296 = fxo_shared_0_2x4096[value14].words[0];
    uint fxo_shared_0_2x4096Value297 = fxo_shared_0_2x4096[value14].words[1];
    uint fxo_shared_0_2x4096Value298 = fxo_shared_0_2x4096[value21].words[0];
    uint fxo_shared_0_2x4096Value299 = fxo_shared_0_2x4096[value21].words[1];

    if (fxo_shared_0_2x4096Value296 < fxo_shared_0_2x4096Value298)
    {
        fxo_shared_0_2x4096[value14].words[0] = fxo_shared_0_2x4096Value298;
        fxo_shared_0_2x4096[value14].words[1] = fxo_shared_0_2x4096Value299;
        fxo_shared_0_2x4096[value21].words[0] = fxo_shared_0_2x4096Value296;
        fxo_shared_0_2x4096[value21].words[1] = fxo_shared_0_2x4096Value297;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value300 = fxo_shared_0_2x4096[value13].words[0];
    uint fxo_shared_0_2x4096Value301 = fxo_shared_0_2x4096[value13].words[1];
    uint fxo_shared_0_2x4096Value302 = fxo_shared_0_2x4096[value19].words[0];
    uint fxo_shared_0_2x4096Value303 = fxo_shared_0_2x4096[value19].words[1];

    if (fxo_shared_0_2x4096Value300 < fxo_shared_0_2x4096Value302)
    {
        fxo_shared_0_2x4096[value13].words[0] = fxo_shared_0_2x4096Value302;
        fxo_shared_0_2x4096[value13].words[1] = fxo_shared_0_2x4096Value303;
        fxo_shared_0_2x4096[value19].words[0] = fxo_shared_0_2x4096Value300;
        fxo_shared_0_2x4096[value19].words[1] = fxo_shared_0_2x4096Value301;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value304 = fxo_shared_0_2x4096[value12].words[0];
    uint fxo_shared_0_2x4096Value305 = fxo_shared_0_2x4096[value12].words[1];
    uint fxo_shared_0_2x4096Value306 = fxo_shared_0_2x4096[value16.y].words[0];
    uint fxo_shared_0_2x4096Value307 = fxo_shared_0_2x4096[value16.y].words[1];

    if (fxo_shared_0_2x4096Value304 < fxo_shared_0_2x4096Value306)
    {
        fxo_shared_0_2x4096[value12].words[0] = fxo_shared_0_2x4096Value306;
        fxo_shared_0_2x4096[value12].words[1] = fxo_shared_0_2x4096Value307;
        fxo_shared_0_2x4096[value16.y].words[0] = fxo_shared_0_2x4096Value304;
        fxo_shared_0_2x4096[value16.y].words[1] = fxo_shared_0_2x4096Value305;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value308 = fxo_shared_0_2x4096[value5].words[0];
    uint fxo_shared_0_2x4096Value309 = fxo_shared_0_2x4096[value5].words[1];
    uint fxo_shared_0_2x4096Value310 = fxo_shared_0_2x4096[value8].words[0];
    uint fxo_shared_0_2x4096Value311 = fxo_shared_0_2x4096[value8].words[1];

    if (fxo_shared_0_2x4096Value308 < fxo_shared_0_2x4096Value310)
    {
        fxo_shared_0_2x4096[value5].words[0] = fxo_shared_0_2x4096Value310;
        fxo_shared_0_2x4096[value5].words[1] = fxo_shared_0_2x4096Value311;
        fxo_shared_0_2x4096[value8].words[0] = fxo_shared_0_2x4096Value308;
        fxo_shared_0_2x4096[value8].words[1] = fxo_shared_0_2x4096Value309;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x4096Value312 = fxo_shared_0_2x4096[value].words[0];
    uint fxo_shared_0_2x4096Value313 = fxo_shared_0_2x4096[value].words[1];

    g_keys[value] = fxo_shared_0_2x4096Value312;
    g_values[value] = fxo_shared_0_2x4096Value313;

    uint fxo_shared_0_2x4096Value314 = fxo_shared_0_2x4096[value1.x].words[0];
    uint fxo_shared_0_2x4096Value315 = fxo_shared_0_2x4096[value1.x].words[1];

    g_keys[value1.x] = fxo_shared_0_2x4096Value314;
    g_values[value1.x] = fxo_shared_0_2x4096Value315;

    uint fxo_shared_0_2x4096Value316 = fxo_shared_0_2x4096[value1.y].words[0];
    uint fxo_shared_0_2x4096Value317 = fxo_shared_0_2x4096[value1.y].words[1];

    g_keys[value1.y] = fxo_shared_0_2x4096Value316;
    g_values[value1.y] = fxo_shared_0_2x4096Value317;
    g_keys[value1.z] = value2;
    g_values[value1.z] = value3;
}

[numthreads(512, 1, 1)]
void fxo_entry5(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint value = groupID.x * 512u + groupIndex;
    bool condition = value < g_keysCount;
    uint keysValue = g_keys[value];
    uint valuesValue = g_values[value];

    fxo_shared_0_2x512[value].words[0] = condition ? keysValue : 0xffffffffu;
    fxo_shared_0_2x512[value].words[1] = condition ? valuesValue : 0xffffffffu;
    GroupMemoryBarrierWithGroupSync();

    uint value1 = groupIndex << 1u;
    uint value2 = groupIndex * 2u + 1u;
    uint value3 = value2 ^ 1u;
    uint fxo_shared_0_2x512Value = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value1 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value2 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value3 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value < fxo_shared_0_2x512Value2)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value2;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value3;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value1;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value4 = value1 & uint4(1020u, 1016u, 1008u, 992u);
    uint value5 = ((groupIndex & 1u) | (value4.x & 0xfffffffeu)) + 2u;
    uint value6 = ((groupIndex & 3u) | (value4.y & 0xfffffffcu)) + 4u;
    uint value7 = ((groupIndex & 7u) | (value4.z & 0xfffffff8u)) + 8u;
    uint value8 = ((groupIndex & 15u) | (value4.w & 0xfffffff0u)) + 16u;
    uint value10 = value6 ^ 7u;
    uint2 value9 = value5 ^ uint2(3u, 2u);
    uint value11 = value7 ^ 15u;
    uint fxo_shared_0_2x512Value4 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value5 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value6 = fxo_shared_0_2x512[value9.x].words[0];
    uint fxo_shared_0_2x512Value7 = fxo_shared_0_2x512[value9.x].words[1];

    if (fxo_shared_0_2x512Value4 < fxo_shared_0_2x512Value6)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value6;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value7;
        fxo_shared_0_2x512[value9.x].words[0] = fxo_shared_0_2x512Value4;
        fxo_shared_0_2x512[value9.x].words[1] = fxo_shared_0_2x512Value5;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value8 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value9 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value10 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value11 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value8 < fxo_shared_0_2x512Value10)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value10;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value11;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value8;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value9;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value12 = fxo_shared_0_2x512[value6].words[0];
    uint fxo_shared_0_2x512Value13 = fxo_shared_0_2x512[value6].words[1];
    uint fxo_shared_0_2x512Value14 = fxo_shared_0_2x512[value10].words[0];
    uint fxo_shared_0_2x512Value15 = fxo_shared_0_2x512[value10].words[1];

    if (fxo_shared_0_2x512Value12 < fxo_shared_0_2x512Value14)
    {
        fxo_shared_0_2x512[value6].words[0] = fxo_shared_0_2x512Value14;
        fxo_shared_0_2x512[value6].words[1] = fxo_shared_0_2x512Value15;
        fxo_shared_0_2x512[value10].words[0] = fxo_shared_0_2x512Value12;
        fxo_shared_0_2x512[value10].words[1] = fxo_shared_0_2x512Value13;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value16 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value17 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value18 = fxo_shared_0_2x512[value9.y].words[0];
    uint fxo_shared_0_2x512Value19 = fxo_shared_0_2x512[value9.y].words[1];

    if (fxo_shared_0_2x512Value16 < fxo_shared_0_2x512Value18)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value18;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value19;
        fxo_shared_0_2x512[value9.y].words[0] = fxo_shared_0_2x512Value16;
        fxo_shared_0_2x512[value9.y].words[1] = fxo_shared_0_2x512Value17;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value20 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value21 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value22 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value23 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value20 < fxo_shared_0_2x512Value22)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value22;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value23;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value20;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value21;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value24 = fxo_shared_0_2x512[value7].words[0];
    uint fxo_shared_0_2x512Value25 = fxo_shared_0_2x512[value7].words[1];
    uint fxo_shared_0_2x512Value26 = fxo_shared_0_2x512[value11].words[0];
    uint fxo_shared_0_2x512Value27 = fxo_shared_0_2x512[value11].words[1];

    if (fxo_shared_0_2x512Value24 < fxo_shared_0_2x512Value26)
    {
        fxo_shared_0_2x512[value7].words[0] = fxo_shared_0_2x512Value26;
        fxo_shared_0_2x512[value7].words[1] = fxo_shared_0_2x512Value27;
        fxo_shared_0_2x512[value11].words[0] = fxo_shared_0_2x512Value24;
        fxo_shared_0_2x512[value11].words[1] = fxo_shared_0_2x512Value25;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value12 = value6 ^ 4u;
    uint value14 = value7 ^ 8u;
    uint2 value13 = value8 ^ uint2(31u, 16u);
    uint fxo_shared_0_2x512Value28 = fxo_shared_0_2x512[value6].words[0];
    uint fxo_shared_0_2x512Value29 = fxo_shared_0_2x512[value6].words[1];
    uint fxo_shared_0_2x512Value30 = fxo_shared_0_2x512[value12].words[0];
    uint fxo_shared_0_2x512Value31 = fxo_shared_0_2x512[value12].words[1];

    if (fxo_shared_0_2x512Value28 < fxo_shared_0_2x512Value30)
    {
        fxo_shared_0_2x512[value6].words[0] = fxo_shared_0_2x512Value30;
        fxo_shared_0_2x512[value6].words[1] = fxo_shared_0_2x512Value31;
        fxo_shared_0_2x512[value12].words[0] = fxo_shared_0_2x512Value28;
        fxo_shared_0_2x512[value12].words[1] = fxo_shared_0_2x512Value29;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value32 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value33 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value34 = fxo_shared_0_2x512[value9.y].words[0];
    uint fxo_shared_0_2x512Value35 = fxo_shared_0_2x512[value9.y].words[1];

    if (fxo_shared_0_2x512Value32 < fxo_shared_0_2x512Value34)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value34;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value35;
        fxo_shared_0_2x512[value9.y].words[0] = fxo_shared_0_2x512Value32;
        fxo_shared_0_2x512[value9.y].words[1] = fxo_shared_0_2x512Value33;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value36 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value37 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value38 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value39 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value36 < fxo_shared_0_2x512Value38)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value38;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value39;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value36;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value37;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value40 = fxo_shared_0_2x512[value8].words[0];
    uint fxo_shared_0_2x512Value41 = fxo_shared_0_2x512[value8].words[1];
    uint fxo_shared_0_2x512Value42 = fxo_shared_0_2x512[value13.x].words[0];
    uint fxo_shared_0_2x512Value43 = fxo_shared_0_2x512[value13.x].words[1];

    if (fxo_shared_0_2x512Value40 < fxo_shared_0_2x512Value42)
    {
        fxo_shared_0_2x512[value8].words[0] = fxo_shared_0_2x512Value42;
        fxo_shared_0_2x512[value8].words[1] = fxo_shared_0_2x512Value43;
        fxo_shared_0_2x512[value13.x].words[0] = fxo_shared_0_2x512Value40;
        fxo_shared_0_2x512[value13.x].words[1] = fxo_shared_0_2x512Value41;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value44 = fxo_shared_0_2x512[value7].words[0];
    uint fxo_shared_0_2x512Value45 = fxo_shared_0_2x512[value7].words[1];
    uint fxo_shared_0_2x512Value46 = fxo_shared_0_2x512[value14].words[0];
    uint fxo_shared_0_2x512Value47 = fxo_shared_0_2x512[value14].words[1];

    if (fxo_shared_0_2x512Value44 < fxo_shared_0_2x512Value46)
    {
        fxo_shared_0_2x512[value7].words[0] = fxo_shared_0_2x512Value46;
        fxo_shared_0_2x512[value7].words[1] = fxo_shared_0_2x512Value47;
        fxo_shared_0_2x512[value14].words[0] = fxo_shared_0_2x512Value44;
        fxo_shared_0_2x512[value14].words[1] = fxo_shared_0_2x512Value45;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value48 = fxo_shared_0_2x512[value6].words[0];
    uint fxo_shared_0_2x512Value49 = fxo_shared_0_2x512[value6].words[1];
    uint fxo_shared_0_2x512Value50 = fxo_shared_0_2x512[value12].words[0];
    uint fxo_shared_0_2x512Value51 = fxo_shared_0_2x512[value12].words[1];

    if (fxo_shared_0_2x512Value48 < fxo_shared_0_2x512Value50)
    {
        fxo_shared_0_2x512[value6].words[0] = fxo_shared_0_2x512Value50;
        fxo_shared_0_2x512[value6].words[1] = fxo_shared_0_2x512Value51;
        fxo_shared_0_2x512[value12].words[0] = fxo_shared_0_2x512Value48;
        fxo_shared_0_2x512[value12].words[1] = fxo_shared_0_2x512Value49;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value52 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value53 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value54 = fxo_shared_0_2x512[value9.y].words[0];
    uint fxo_shared_0_2x512Value55 = fxo_shared_0_2x512[value9.y].words[1];

    if (fxo_shared_0_2x512Value52 < fxo_shared_0_2x512Value54)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value54;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value55;
        fxo_shared_0_2x512[value9.y].words[0] = fxo_shared_0_2x512Value52;
        fxo_shared_0_2x512[value9.y].words[1] = fxo_shared_0_2x512Value53;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value56 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value57 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value58 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value59 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value56 < fxo_shared_0_2x512Value58)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value58;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value59;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value56;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value57;
    }

    GroupMemoryBarrierWithGroupSync();

    uint4 value15 = value1 & uint4(960u, 896u, 768u, 512u);
    uint value16 = ((groupIndex & 31u) | (value15.x & 0xffffffe0u)) + 32u;
    uint value17 = ((groupIndex & 63u) | (value15.y & 0xffffffc0u)) + 64u;
    uint value18 = ((groupIndex & 127u) | (value15.z & 0xffffff80u)) + 128u;
    uint value19 = ((groupIndex & 255u) | (value15.w & 0xffffff00u)) + 256u;
    uint value21 = value17 ^ 127u;
    uint2 value20 = value16 ^ uint2(63u, 32u);
    uint value22 = value18 ^ 255u;
    uint fxo_shared_0_2x512Value60 = fxo_shared_0_2x512[value16].words[0];
    uint fxo_shared_0_2x512Value61 = fxo_shared_0_2x512[value16].words[1];
    uint fxo_shared_0_2x512Value62 = fxo_shared_0_2x512[value20.x].words[0];
    uint fxo_shared_0_2x512Value63 = fxo_shared_0_2x512[value20.x].words[1];

    if (fxo_shared_0_2x512Value60 < fxo_shared_0_2x512Value62)
    {
        fxo_shared_0_2x512[value16].words[0] = fxo_shared_0_2x512Value62;
        fxo_shared_0_2x512[value16].words[1] = fxo_shared_0_2x512Value63;
        fxo_shared_0_2x512[value20.x].words[0] = fxo_shared_0_2x512Value60;
        fxo_shared_0_2x512[value20.x].words[1] = fxo_shared_0_2x512Value61;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value64 = fxo_shared_0_2x512[value8].words[0];
    uint fxo_shared_0_2x512Value65 = fxo_shared_0_2x512[value8].words[1];
    uint fxo_shared_0_2x512Value66 = fxo_shared_0_2x512[value13.y].words[0];
    uint fxo_shared_0_2x512Value67 = fxo_shared_0_2x512[value13.y].words[1];

    if (fxo_shared_0_2x512Value64 < fxo_shared_0_2x512Value66)
    {
        fxo_shared_0_2x512[value8].words[0] = fxo_shared_0_2x512Value66;
        fxo_shared_0_2x512[value8].words[1] = fxo_shared_0_2x512Value67;
        fxo_shared_0_2x512[value13.y].words[0] = fxo_shared_0_2x512Value64;
        fxo_shared_0_2x512[value13.y].words[1] = fxo_shared_0_2x512Value65;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value68 = fxo_shared_0_2x512[value7].words[0];
    uint fxo_shared_0_2x512Value69 = fxo_shared_0_2x512[value7].words[1];
    uint fxo_shared_0_2x512Value70 = fxo_shared_0_2x512[value14].words[0];
    uint fxo_shared_0_2x512Value71 = fxo_shared_0_2x512[value14].words[1];

    if (fxo_shared_0_2x512Value68 < fxo_shared_0_2x512Value70)
    {
        fxo_shared_0_2x512[value7].words[0] = fxo_shared_0_2x512Value70;
        fxo_shared_0_2x512[value7].words[1] = fxo_shared_0_2x512Value71;
        fxo_shared_0_2x512[value14].words[0] = fxo_shared_0_2x512Value68;
        fxo_shared_0_2x512[value14].words[1] = fxo_shared_0_2x512Value69;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value72 = fxo_shared_0_2x512[value6].words[0];
    uint fxo_shared_0_2x512Value73 = fxo_shared_0_2x512[value6].words[1];
    uint fxo_shared_0_2x512Value74 = fxo_shared_0_2x512[value12].words[0];
    uint fxo_shared_0_2x512Value75 = fxo_shared_0_2x512[value12].words[1];

    if (fxo_shared_0_2x512Value72 < fxo_shared_0_2x512Value74)
    {
        fxo_shared_0_2x512[value6].words[0] = fxo_shared_0_2x512Value74;
        fxo_shared_0_2x512[value6].words[1] = fxo_shared_0_2x512Value75;
        fxo_shared_0_2x512[value12].words[0] = fxo_shared_0_2x512Value72;
        fxo_shared_0_2x512[value12].words[1] = fxo_shared_0_2x512Value73;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value76 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value77 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value78 = fxo_shared_0_2x512[value9.y].words[0];
    uint fxo_shared_0_2x512Value79 = fxo_shared_0_2x512[value9.y].words[1];

    if (fxo_shared_0_2x512Value76 < fxo_shared_0_2x512Value78)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value78;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value79;
        fxo_shared_0_2x512[value9.y].words[0] = fxo_shared_0_2x512Value76;
        fxo_shared_0_2x512[value9.y].words[1] = fxo_shared_0_2x512Value77;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value80 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value81 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value82 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value83 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value80 < fxo_shared_0_2x512Value82)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value82;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value83;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value80;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value81;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value84 = fxo_shared_0_2x512[value17].words[0];
    uint fxo_shared_0_2x512Value85 = fxo_shared_0_2x512[value17].words[1];
    uint fxo_shared_0_2x512Value86 = fxo_shared_0_2x512[value21].words[0];
    uint fxo_shared_0_2x512Value87 = fxo_shared_0_2x512[value21].words[1];

    if (fxo_shared_0_2x512Value84 < fxo_shared_0_2x512Value86)
    {
        fxo_shared_0_2x512[value17].words[0] = fxo_shared_0_2x512Value86;
        fxo_shared_0_2x512[value17].words[1] = fxo_shared_0_2x512Value87;
        fxo_shared_0_2x512[value21].words[0] = fxo_shared_0_2x512Value84;
        fxo_shared_0_2x512[value21].words[1] = fxo_shared_0_2x512Value85;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value88 = fxo_shared_0_2x512[value16].words[0];
    uint fxo_shared_0_2x512Value89 = fxo_shared_0_2x512[value16].words[1];
    uint fxo_shared_0_2x512Value90 = fxo_shared_0_2x512[value20.y].words[0];
    uint fxo_shared_0_2x512Value91 = fxo_shared_0_2x512[value20.y].words[1];

    if (fxo_shared_0_2x512Value88 < fxo_shared_0_2x512Value90)
    {
        fxo_shared_0_2x512[value16].words[0] = fxo_shared_0_2x512Value90;
        fxo_shared_0_2x512[value16].words[1] = fxo_shared_0_2x512Value91;
        fxo_shared_0_2x512[value20.y].words[0] = fxo_shared_0_2x512Value88;
        fxo_shared_0_2x512[value20.y].words[1] = fxo_shared_0_2x512Value89;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value92 = fxo_shared_0_2x512[value8].words[0];
    uint fxo_shared_0_2x512Value93 = fxo_shared_0_2x512[value8].words[1];
    uint fxo_shared_0_2x512Value94 = fxo_shared_0_2x512[value13.y].words[0];
    uint fxo_shared_0_2x512Value95 = fxo_shared_0_2x512[value13.y].words[1];

    if (fxo_shared_0_2x512Value92 < fxo_shared_0_2x512Value94)
    {
        fxo_shared_0_2x512[value8].words[0] = fxo_shared_0_2x512Value94;
        fxo_shared_0_2x512[value8].words[1] = fxo_shared_0_2x512Value95;
        fxo_shared_0_2x512[value13.y].words[0] = fxo_shared_0_2x512Value92;
        fxo_shared_0_2x512[value13.y].words[1] = fxo_shared_0_2x512Value93;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value96 = fxo_shared_0_2x512[value7].words[0];
    uint fxo_shared_0_2x512Value97 = fxo_shared_0_2x512[value7].words[1];
    uint fxo_shared_0_2x512Value98 = fxo_shared_0_2x512[value14].words[0];
    uint fxo_shared_0_2x512Value99 = fxo_shared_0_2x512[value14].words[1];

    if (fxo_shared_0_2x512Value96 < fxo_shared_0_2x512Value98)
    {
        fxo_shared_0_2x512[value7].words[0] = fxo_shared_0_2x512Value98;
        fxo_shared_0_2x512[value7].words[1] = fxo_shared_0_2x512Value99;
        fxo_shared_0_2x512[value14].words[0] = fxo_shared_0_2x512Value96;
        fxo_shared_0_2x512[value14].words[1] = fxo_shared_0_2x512Value97;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value100 = fxo_shared_0_2x512[value6].words[0];
    uint fxo_shared_0_2x512Value101 = fxo_shared_0_2x512[value6].words[1];
    uint fxo_shared_0_2x512Value102 = fxo_shared_0_2x512[value12].words[0];
    uint fxo_shared_0_2x512Value103 = fxo_shared_0_2x512[value12].words[1];

    if (fxo_shared_0_2x512Value100 < fxo_shared_0_2x512Value102)
    {
        fxo_shared_0_2x512[value6].words[0] = fxo_shared_0_2x512Value102;
        fxo_shared_0_2x512[value6].words[1] = fxo_shared_0_2x512Value103;
        fxo_shared_0_2x512[value12].words[0] = fxo_shared_0_2x512Value100;
        fxo_shared_0_2x512[value12].words[1] = fxo_shared_0_2x512Value101;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value104 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value105 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value106 = fxo_shared_0_2x512[value9.y].words[0];
    uint fxo_shared_0_2x512Value107 = fxo_shared_0_2x512[value9.y].words[1];

    if (fxo_shared_0_2x512Value104 < fxo_shared_0_2x512Value106)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value106;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value107;
        fxo_shared_0_2x512[value9.y].words[0] = fxo_shared_0_2x512Value104;
        fxo_shared_0_2x512[value9.y].words[1] = fxo_shared_0_2x512Value105;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value108 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value109 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value110 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value111 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value108 < fxo_shared_0_2x512Value110)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value110;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value111;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value108;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value109;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value112 = fxo_shared_0_2x512[value18].words[0];
    uint fxo_shared_0_2x512Value113 = fxo_shared_0_2x512[value18].words[1];
    uint fxo_shared_0_2x512Value114 = fxo_shared_0_2x512[value22].words[0];
    uint fxo_shared_0_2x512Value115 = fxo_shared_0_2x512[value22].words[1];

    if (fxo_shared_0_2x512Value112 < fxo_shared_0_2x512Value114)
    {
        fxo_shared_0_2x512[value18].words[0] = fxo_shared_0_2x512Value114;
        fxo_shared_0_2x512[value18].words[1] = fxo_shared_0_2x512Value115;
        fxo_shared_0_2x512[value22].words[0] = fxo_shared_0_2x512Value112;
        fxo_shared_0_2x512[value22].words[1] = fxo_shared_0_2x512Value113;
    }

    GroupMemoryBarrierWithGroupSync();

    uint value23 = value17 ^ 64u;
    uint value24 = value19 ^ 511u;
    uint value25 = value18 ^ 128u;
    uint fxo_shared_0_2x512Value116 = fxo_shared_0_2x512[value17].words[0];
    uint fxo_shared_0_2x512Value117 = fxo_shared_0_2x512[value17].words[1];
    uint fxo_shared_0_2x512Value118 = fxo_shared_0_2x512[value23].words[0];
    uint fxo_shared_0_2x512Value119 = fxo_shared_0_2x512[value23].words[1];

    if (fxo_shared_0_2x512Value116 < fxo_shared_0_2x512Value118)
    {
        fxo_shared_0_2x512[value17].words[0] = fxo_shared_0_2x512Value118;
        fxo_shared_0_2x512[value17].words[1] = fxo_shared_0_2x512Value119;
        fxo_shared_0_2x512[value23].words[0] = fxo_shared_0_2x512Value116;
        fxo_shared_0_2x512[value23].words[1] = fxo_shared_0_2x512Value117;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value120 = fxo_shared_0_2x512[value16].words[0];
    uint fxo_shared_0_2x512Value121 = fxo_shared_0_2x512[value16].words[1];
    uint fxo_shared_0_2x512Value122 = fxo_shared_0_2x512[value20.y].words[0];
    uint fxo_shared_0_2x512Value123 = fxo_shared_0_2x512[value20.y].words[1];

    if (fxo_shared_0_2x512Value120 < fxo_shared_0_2x512Value122)
    {
        fxo_shared_0_2x512[value16].words[0] = fxo_shared_0_2x512Value122;
        fxo_shared_0_2x512[value16].words[1] = fxo_shared_0_2x512Value123;
        fxo_shared_0_2x512[value20.y].words[0] = fxo_shared_0_2x512Value120;
        fxo_shared_0_2x512[value20.y].words[1] = fxo_shared_0_2x512Value121;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value124 = fxo_shared_0_2x512[value8].words[0];
    uint fxo_shared_0_2x512Value125 = fxo_shared_0_2x512[value8].words[1];
    uint fxo_shared_0_2x512Value126 = fxo_shared_0_2x512[value13.y].words[0];
    uint fxo_shared_0_2x512Value127 = fxo_shared_0_2x512[value13.y].words[1];

    if (fxo_shared_0_2x512Value124 < fxo_shared_0_2x512Value126)
    {
        fxo_shared_0_2x512[value8].words[0] = fxo_shared_0_2x512Value126;
        fxo_shared_0_2x512[value8].words[1] = fxo_shared_0_2x512Value127;
        fxo_shared_0_2x512[value13.y].words[0] = fxo_shared_0_2x512Value124;
        fxo_shared_0_2x512[value13.y].words[1] = fxo_shared_0_2x512Value125;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value128 = fxo_shared_0_2x512[value7].words[0];
    uint fxo_shared_0_2x512Value129 = fxo_shared_0_2x512[value7].words[1];
    uint fxo_shared_0_2x512Value130 = fxo_shared_0_2x512[value14].words[0];
    uint fxo_shared_0_2x512Value131 = fxo_shared_0_2x512[value14].words[1];

    if (fxo_shared_0_2x512Value128 < fxo_shared_0_2x512Value130)
    {
        fxo_shared_0_2x512[value7].words[0] = fxo_shared_0_2x512Value130;
        fxo_shared_0_2x512[value7].words[1] = fxo_shared_0_2x512Value131;
        fxo_shared_0_2x512[value14].words[0] = fxo_shared_0_2x512Value128;
        fxo_shared_0_2x512[value14].words[1] = fxo_shared_0_2x512Value129;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value132 = fxo_shared_0_2x512[value6].words[0];
    uint fxo_shared_0_2x512Value133 = fxo_shared_0_2x512[value6].words[1];
    uint fxo_shared_0_2x512Value134 = fxo_shared_0_2x512[value12].words[0];
    uint fxo_shared_0_2x512Value135 = fxo_shared_0_2x512[value12].words[1];

    if (fxo_shared_0_2x512Value132 < fxo_shared_0_2x512Value134)
    {
        fxo_shared_0_2x512[value6].words[0] = fxo_shared_0_2x512Value134;
        fxo_shared_0_2x512[value6].words[1] = fxo_shared_0_2x512Value135;
        fxo_shared_0_2x512[value12].words[0] = fxo_shared_0_2x512Value132;
        fxo_shared_0_2x512[value12].words[1] = fxo_shared_0_2x512Value133;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value136 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value137 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value138 = fxo_shared_0_2x512[value9.y].words[0];
    uint fxo_shared_0_2x512Value139 = fxo_shared_0_2x512[value9.y].words[1];

    if (fxo_shared_0_2x512Value136 < fxo_shared_0_2x512Value138)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value138;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value139;
        fxo_shared_0_2x512[value9.y].words[0] = fxo_shared_0_2x512Value136;
        fxo_shared_0_2x512[value9.y].words[1] = fxo_shared_0_2x512Value137;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value140 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value141 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value142 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value143 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value140 < fxo_shared_0_2x512Value142)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value142;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value143;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value140;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value141;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value144 = fxo_shared_0_2x512[value19].words[0];
    uint fxo_shared_0_2x512Value145 = fxo_shared_0_2x512[value19].words[1];
    uint fxo_shared_0_2x512Value146 = fxo_shared_0_2x512[value24].words[0];
    uint fxo_shared_0_2x512Value147 = fxo_shared_0_2x512[value24].words[1];

    if (fxo_shared_0_2x512Value144 < fxo_shared_0_2x512Value146)
    {
        fxo_shared_0_2x512[value19].words[0] = fxo_shared_0_2x512Value146;
        fxo_shared_0_2x512[value19].words[1] = fxo_shared_0_2x512Value147;
        fxo_shared_0_2x512[value24].words[0] = fxo_shared_0_2x512Value144;
        fxo_shared_0_2x512[value24].words[1] = fxo_shared_0_2x512Value145;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value148 = fxo_shared_0_2x512[value18].words[0];
    uint fxo_shared_0_2x512Value149 = fxo_shared_0_2x512[value18].words[1];
    uint fxo_shared_0_2x512Value150 = fxo_shared_0_2x512[value25].words[0];
    uint fxo_shared_0_2x512Value151 = fxo_shared_0_2x512[value25].words[1];

    if (fxo_shared_0_2x512Value148 < fxo_shared_0_2x512Value150)
    {
        fxo_shared_0_2x512[value18].words[0] = fxo_shared_0_2x512Value150;
        fxo_shared_0_2x512[value18].words[1] = fxo_shared_0_2x512Value151;
        fxo_shared_0_2x512[value25].words[0] = fxo_shared_0_2x512Value148;
        fxo_shared_0_2x512[value25].words[1] = fxo_shared_0_2x512Value149;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value152 = fxo_shared_0_2x512[value17].words[0];
    uint fxo_shared_0_2x512Value153 = fxo_shared_0_2x512[value17].words[1];
    uint fxo_shared_0_2x512Value154 = fxo_shared_0_2x512[value23].words[0];
    uint fxo_shared_0_2x512Value155 = fxo_shared_0_2x512[value23].words[1];

    if (fxo_shared_0_2x512Value152 < fxo_shared_0_2x512Value154)
    {
        fxo_shared_0_2x512[value17].words[0] = fxo_shared_0_2x512Value154;
        fxo_shared_0_2x512[value17].words[1] = fxo_shared_0_2x512Value155;
        fxo_shared_0_2x512[value23].words[0] = fxo_shared_0_2x512Value152;
        fxo_shared_0_2x512[value23].words[1] = fxo_shared_0_2x512Value153;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value156 = fxo_shared_0_2x512[value16].words[0];
    uint fxo_shared_0_2x512Value157 = fxo_shared_0_2x512[value16].words[1];
    uint fxo_shared_0_2x512Value158 = fxo_shared_0_2x512[value20.y].words[0];
    uint fxo_shared_0_2x512Value159 = fxo_shared_0_2x512[value20.y].words[1];

    if (fxo_shared_0_2x512Value156 < fxo_shared_0_2x512Value158)
    {
        fxo_shared_0_2x512[value16].words[0] = fxo_shared_0_2x512Value158;
        fxo_shared_0_2x512[value16].words[1] = fxo_shared_0_2x512Value159;
        fxo_shared_0_2x512[value20.y].words[0] = fxo_shared_0_2x512Value156;
        fxo_shared_0_2x512[value20.y].words[1] = fxo_shared_0_2x512Value157;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value160 = fxo_shared_0_2x512[value8].words[0];
    uint fxo_shared_0_2x512Value161 = fxo_shared_0_2x512[value8].words[1];
    uint fxo_shared_0_2x512Value162 = fxo_shared_0_2x512[value13.y].words[0];
    uint fxo_shared_0_2x512Value163 = fxo_shared_0_2x512[value13.y].words[1];

    if (fxo_shared_0_2x512Value160 < fxo_shared_0_2x512Value162)
    {
        fxo_shared_0_2x512[value8].words[0] = fxo_shared_0_2x512Value162;
        fxo_shared_0_2x512[value8].words[1] = fxo_shared_0_2x512Value163;
        fxo_shared_0_2x512[value13.y].words[0] = fxo_shared_0_2x512Value160;
        fxo_shared_0_2x512[value13.y].words[1] = fxo_shared_0_2x512Value161;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value164 = fxo_shared_0_2x512[value7].words[0];
    uint fxo_shared_0_2x512Value165 = fxo_shared_0_2x512[value7].words[1];
    uint fxo_shared_0_2x512Value166 = fxo_shared_0_2x512[value14].words[0];
    uint fxo_shared_0_2x512Value167 = fxo_shared_0_2x512[value14].words[1];

    if (fxo_shared_0_2x512Value164 < fxo_shared_0_2x512Value166)
    {
        fxo_shared_0_2x512[value7].words[0] = fxo_shared_0_2x512Value166;
        fxo_shared_0_2x512[value7].words[1] = fxo_shared_0_2x512Value167;
        fxo_shared_0_2x512[value14].words[0] = fxo_shared_0_2x512Value164;
        fxo_shared_0_2x512[value14].words[1] = fxo_shared_0_2x512Value165;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value168 = fxo_shared_0_2x512[value6].words[0];
    uint fxo_shared_0_2x512Value169 = fxo_shared_0_2x512[value6].words[1];
    uint fxo_shared_0_2x512Value170 = fxo_shared_0_2x512[value12].words[0];
    uint fxo_shared_0_2x512Value171 = fxo_shared_0_2x512[value12].words[1];

    if (fxo_shared_0_2x512Value168 < fxo_shared_0_2x512Value170)
    {
        fxo_shared_0_2x512[value6].words[0] = fxo_shared_0_2x512Value170;
        fxo_shared_0_2x512[value6].words[1] = fxo_shared_0_2x512Value171;
        fxo_shared_0_2x512[value12].words[0] = fxo_shared_0_2x512Value168;
        fxo_shared_0_2x512[value12].words[1] = fxo_shared_0_2x512Value169;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value172 = fxo_shared_0_2x512[value5].words[0];
    uint fxo_shared_0_2x512Value173 = fxo_shared_0_2x512[value5].words[1];
    uint fxo_shared_0_2x512Value174 = fxo_shared_0_2x512[value9.y].words[0];
    uint fxo_shared_0_2x512Value175 = fxo_shared_0_2x512[value9.y].words[1];

    if (fxo_shared_0_2x512Value172 < fxo_shared_0_2x512Value174)
    {
        fxo_shared_0_2x512[value5].words[0] = fxo_shared_0_2x512Value174;
        fxo_shared_0_2x512[value5].words[1] = fxo_shared_0_2x512Value175;
        fxo_shared_0_2x512[value9.y].words[0] = fxo_shared_0_2x512Value172;
        fxo_shared_0_2x512[value9.y].words[1] = fxo_shared_0_2x512Value173;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value176 = fxo_shared_0_2x512[value2].words[0];
    uint fxo_shared_0_2x512Value177 = fxo_shared_0_2x512[value2].words[1];
    uint fxo_shared_0_2x512Value178 = fxo_shared_0_2x512[value3].words[0];
    uint fxo_shared_0_2x512Value179 = fxo_shared_0_2x512[value3].words[1];

    if (fxo_shared_0_2x512Value176 < fxo_shared_0_2x512Value178)
    {
        fxo_shared_0_2x512[value2].words[0] = fxo_shared_0_2x512Value178;
        fxo_shared_0_2x512[value2].words[1] = fxo_shared_0_2x512Value179;
        fxo_shared_0_2x512[value3].words[0] = fxo_shared_0_2x512Value176;
        fxo_shared_0_2x512[value3].words[1] = fxo_shared_0_2x512Value177;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_2x512Value180 = fxo_shared_0_2x512[value].words[0];
    uint fxo_shared_0_2x512Value181 = fxo_shared_0_2x512[value].words[1];

    g_keys[value] = fxo_shared_0_2x512Value180;
    g_values[value] = fxo_shared_0_2x512Value181;
}

technique Sort1024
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

technique Sort128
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
        ComputeShader = compile cs_5_0 fxo_entry1();
    }
}

technique Sort2048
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

technique Sort256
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
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

technique Sort4096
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

technique Sort512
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
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

