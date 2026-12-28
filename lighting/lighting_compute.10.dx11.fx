// Decompiled by fxopack.

groupshared uint fxo_shared_0_0[1];
groupshared uint fxo_shared_0_1[1];
struct fxo_shared_0_2_element { uint words[1]; };
groupshared fxo_shared_0_2_element fxo_shared_0_2[16];
struct fxo_shared_0_3_element { uint words[16]; };
groupshared fxo_shared_0_3_element fxo_shared_0_3[64];
struct fxo_shared_0_4_element { uint words[1]; };
groupshared fxo_shared_0_4_element fxo_shared_0_4[16];
struct fxo_shared_0_5_element { uint words[16]; };
groupshared fxo_shared_0_5_element fxo_shared_0_5[64];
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
bool g_visualizeSplits;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
int g_globalOmniLightStaticShadowMasks[4];
int g_globalOmniLightDynamicShadowMasks[4];
int g_globalSpotLightStaticShadowMasks[4];
int g_globalSpotLightDynamicShadowMasks[4];
float4 g_kernelSize;
float4 g_dynamicShadowAtlasUVRanges;
float4 g_staticShadowAtlasUVRanges;
float4x4 g_shadowMatrix;
float g_shadowBias;
uint g_pointLightCount;
uint g_spotLightCount;
float g_clusterScreenSizeW = 64.0;
float g_clusterScreenSizeH = 64.0;
int g_numBlocksInRow;
uint g_slicesValidLights;
uint g_globalSlot;
uint clusterPointLightsCount[16];
uint clusterPointLightIndices[1024];
uint clusterSpotLightsCount[16];
uint clusterSpotLightIndices[1024];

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
Texture2D g_dynamicShadowAtlas;
Texture2D g_staticShadowAtlas;
StructuredBuffer g_globalLightShadowParams;
RWTexture3D<uint> g_frustumLights;
RWStructuredBuffer<uint> g_lightIndexListRW;
RWTexture2D<uint> g_lightCountList;


[numthreads(4, 4, 16)]
void fxo_entry0(uint3 groupThreadID : SV_GroupThreadID, uint groupIndex : SV_GroupIndex, uint3 groupID : SV_GroupID)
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
    uint4 r13 = 0u;
    uint4 r14 = 0u;
    uint4 r15 = 0u;
    uint4 r16 = 0u;
    uint4 r17 = 0u;
    float4 fxo_cb_4[1024];

    fxo_cb_4[0] = float4(g_globalOmniLights[0].position.x, g_globalOmniLights[0].position.y, g_globalOmniLights[0].position.z, g_globalOmniLights[0].position.w);
    fxo_cb_4[1] = float4(g_globalOmniLights[0].colour.x, g_globalOmniLights[0].colour.y, g_globalOmniLights[0].colour.z, g_globalOmniLights[0].colour.w);
    fxo_cb_4[2] = float4(g_globalOmniLights[0].lightmaskParams.x, g_globalOmniLights[0].lightmaskParams.y, g_globalOmniLights[0].lightmaskParams.z, g_globalOmniLights[0].lightmaskParams.w);
    fxo_cb_4[3] = float4(g_globalOmniLights[1].position.x, g_globalOmniLights[1].position.y, g_globalOmniLights[1].position.z, g_globalOmniLights[1].position.w);
    fxo_cb_4[4] = float4(g_globalOmniLights[1].colour.x, g_globalOmniLights[1].colour.y, g_globalOmniLights[1].colour.z, g_globalOmniLights[1].colour.w);
    fxo_cb_4[5] = float4(g_globalOmniLights[1].lightmaskParams.x, g_globalOmniLights[1].lightmaskParams.y, g_globalOmniLights[1].lightmaskParams.z, g_globalOmniLights[1].lightmaskParams.w);
    fxo_cb_4[6] = float4(g_globalOmniLights[2].position.x, g_globalOmniLights[2].position.y, g_globalOmniLights[2].position.z, g_globalOmniLights[2].position.w);
    fxo_cb_4[7] = float4(g_globalOmniLights[2].colour.x, g_globalOmniLights[2].colour.y, g_globalOmniLights[2].colour.z, g_globalOmniLights[2].colour.w);
    fxo_cb_4[8] = float4(g_globalOmniLights[2].lightmaskParams.x, g_globalOmniLights[2].lightmaskParams.y, g_globalOmniLights[2].lightmaskParams.z, g_globalOmniLights[2].lightmaskParams.w);
    fxo_cb_4[9] = float4(g_globalOmniLights[3].position.x, g_globalOmniLights[3].position.y, g_globalOmniLights[3].position.z, g_globalOmniLights[3].position.w);
    fxo_cb_4[10] = float4(g_globalOmniLights[3].colour.x, g_globalOmniLights[3].colour.y, g_globalOmniLights[3].colour.z, g_globalOmniLights[3].colour.w);
    fxo_cb_4[11] = float4(g_globalOmniLights[3].lightmaskParams.x, g_globalOmniLights[3].lightmaskParams.y, g_globalOmniLights[3].lightmaskParams.z, g_globalOmniLights[3].lightmaskParams.w);
    fxo_cb_4[12] = float4(g_globalOmniLights[4].position.x, g_globalOmniLights[4].position.y, g_globalOmniLights[4].position.z, g_globalOmniLights[4].position.w);
    fxo_cb_4[13] = float4(g_globalOmniLights[4].colour.x, g_globalOmniLights[4].colour.y, g_globalOmniLights[4].colour.z, g_globalOmniLights[4].colour.w);
    fxo_cb_4[14] = float4(g_globalOmniLights[4].lightmaskParams.x, g_globalOmniLights[4].lightmaskParams.y, g_globalOmniLights[4].lightmaskParams.z, g_globalOmniLights[4].lightmaskParams.w);
    fxo_cb_4[15] = float4(g_globalOmniLights[5].position.x, g_globalOmniLights[5].position.y, g_globalOmniLights[5].position.z, g_globalOmniLights[5].position.w);
    fxo_cb_4[16] = float4(g_globalOmniLights[5].colour.x, g_globalOmniLights[5].colour.y, g_globalOmniLights[5].colour.z, g_globalOmniLights[5].colour.w);
    fxo_cb_4[17] = float4(g_globalOmniLights[5].lightmaskParams.x, g_globalOmniLights[5].lightmaskParams.y, g_globalOmniLights[5].lightmaskParams.z, g_globalOmniLights[5].lightmaskParams.w);
    fxo_cb_4[18] = float4(g_globalOmniLights[6].position.x, g_globalOmniLights[6].position.y, g_globalOmniLights[6].position.z, g_globalOmniLights[6].position.w);
    fxo_cb_4[19] = float4(g_globalOmniLights[6].colour.x, g_globalOmniLights[6].colour.y, g_globalOmniLights[6].colour.z, g_globalOmniLights[6].colour.w);
    fxo_cb_4[20] = float4(g_globalOmniLights[6].lightmaskParams.x, g_globalOmniLights[6].lightmaskParams.y, g_globalOmniLights[6].lightmaskParams.z, g_globalOmniLights[6].lightmaskParams.w);
    fxo_cb_4[21] = float4(g_globalOmniLights[7].position.x, g_globalOmniLights[7].position.y, g_globalOmniLights[7].position.z, g_globalOmniLights[7].position.w);
    fxo_cb_4[22] = float4(g_globalOmniLights[7].colour.x, g_globalOmniLights[7].colour.y, g_globalOmniLights[7].colour.z, g_globalOmniLights[7].colour.w);
    fxo_cb_4[23] = float4(g_globalOmniLights[7].lightmaskParams.x, g_globalOmniLights[7].lightmaskParams.y, g_globalOmniLights[7].lightmaskParams.z, g_globalOmniLights[7].lightmaskParams.w);
    fxo_cb_4[24] = float4(g_globalOmniLights[8].position.x, g_globalOmniLights[8].position.y, g_globalOmniLights[8].position.z, g_globalOmniLights[8].position.w);
    fxo_cb_4[25] = float4(g_globalOmniLights[8].colour.x, g_globalOmniLights[8].colour.y, g_globalOmniLights[8].colour.z, g_globalOmniLights[8].colour.w);
    fxo_cb_4[26] = float4(g_globalOmniLights[8].lightmaskParams.x, g_globalOmniLights[8].lightmaskParams.y, g_globalOmniLights[8].lightmaskParams.z, g_globalOmniLights[8].lightmaskParams.w);
    fxo_cb_4[27] = float4(g_globalOmniLights[9].position.x, g_globalOmniLights[9].position.y, g_globalOmniLights[9].position.z, g_globalOmniLights[9].position.w);
    fxo_cb_4[28] = float4(g_globalOmniLights[9].colour.x, g_globalOmniLights[9].colour.y, g_globalOmniLights[9].colour.z, g_globalOmniLights[9].colour.w);
    fxo_cb_4[29] = float4(g_globalOmniLights[9].lightmaskParams.x, g_globalOmniLights[9].lightmaskParams.y, g_globalOmniLights[9].lightmaskParams.z, g_globalOmniLights[9].lightmaskParams.w);
    fxo_cb_4[30] = float4(g_globalOmniLights[10].position.x, g_globalOmniLights[10].position.y, g_globalOmniLights[10].position.z, g_globalOmniLights[10].position.w);
    fxo_cb_4[31] = float4(g_globalOmniLights[10].colour.x, g_globalOmniLights[10].colour.y, g_globalOmniLights[10].colour.z, g_globalOmniLights[10].colour.w);
    fxo_cb_4[32] = float4(g_globalOmniLights[10].lightmaskParams.x, g_globalOmniLights[10].lightmaskParams.y, g_globalOmniLights[10].lightmaskParams.z, g_globalOmniLights[10].lightmaskParams.w);
    fxo_cb_4[33] = float4(g_globalOmniLights[11].position.x, g_globalOmniLights[11].position.y, g_globalOmniLights[11].position.z, g_globalOmniLights[11].position.w);
    fxo_cb_4[34] = float4(g_globalOmniLights[11].colour.x, g_globalOmniLights[11].colour.y, g_globalOmniLights[11].colour.z, g_globalOmniLights[11].colour.w);
    fxo_cb_4[35] = float4(g_globalOmniLights[11].lightmaskParams.x, g_globalOmniLights[11].lightmaskParams.y, g_globalOmniLights[11].lightmaskParams.z, g_globalOmniLights[11].lightmaskParams.w);
    fxo_cb_4[36] = float4(g_globalOmniLights[12].position.x, g_globalOmniLights[12].position.y, g_globalOmniLights[12].position.z, g_globalOmniLights[12].position.w);
    fxo_cb_4[37] = float4(g_globalOmniLights[12].colour.x, g_globalOmniLights[12].colour.y, g_globalOmniLights[12].colour.z, g_globalOmniLights[12].colour.w);
    fxo_cb_4[38] = float4(g_globalOmniLights[12].lightmaskParams.x, g_globalOmniLights[12].lightmaskParams.y, g_globalOmniLights[12].lightmaskParams.z, g_globalOmniLights[12].lightmaskParams.w);
    fxo_cb_4[39] = float4(g_globalOmniLights[13].position.x, g_globalOmniLights[13].position.y, g_globalOmniLights[13].position.z, g_globalOmniLights[13].position.w);
    fxo_cb_4[40] = float4(g_globalOmniLights[13].colour.x, g_globalOmniLights[13].colour.y, g_globalOmniLights[13].colour.z, g_globalOmniLights[13].colour.w);
    fxo_cb_4[41] = float4(g_globalOmniLights[13].lightmaskParams.x, g_globalOmniLights[13].lightmaskParams.y, g_globalOmniLights[13].lightmaskParams.z, g_globalOmniLights[13].lightmaskParams.w);
    fxo_cb_4[42] = float4(g_globalOmniLights[14].position.x, g_globalOmniLights[14].position.y, g_globalOmniLights[14].position.z, g_globalOmniLights[14].position.w);
    fxo_cb_4[43] = float4(g_globalOmniLights[14].colour.x, g_globalOmniLights[14].colour.y, g_globalOmniLights[14].colour.z, g_globalOmniLights[14].colour.w);
    fxo_cb_4[44] = float4(g_globalOmniLights[14].lightmaskParams.x, g_globalOmniLights[14].lightmaskParams.y, g_globalOmniLights[14].lightmaskParams.z, g_globalOmniLights[14].lightmaskParams.w);
    fxo_cb_4[45] = float4(g_globalOmniLights[15].position.x, g_globalOmniLights[15].position.y, g_globalOmniLights[15].position.z, g_globalOmniLights[15].position.w);
    fxo_cb_4[46] = float4(g_globalOmniLights[15].colour.x, g_globalOmniLights[15].colour.y, g_globalOmniLights[15].colour.z, g_globalOmniLights[15].colour.w);
    fxo_cb_4[47] = float4(g_globalOmniLights[15].lightmaskParams.x, g_globalOmniLights[15].lightmaskParams.y, g_globalOmniLights[15].lightmaskParams.z, g_globalOmniLights[15].lightmaskParams.w);
    fxo_cb_4[48] = float4(g_globalOmniLights[16].position.x, g_globalOmniLights[16].position.y, g_globalOmniLights[16].position.z, g_globalOmniLights[16].position.w);
    fxo_cb_4[49] = float4(g_globalOmniLights[16].colour.x, g_globalOmniLights[16].colour.y, g_globalOmniLights[16].colour.z, g_globalOmniLights[16].colour.w);
    fxo_cb_4[50] = float4(g_globalOmniLights[16].lightmaskParams.x, g_globalOmniLights[16].lightmaskParams.y, g_globalOmniLights[16].lightmaskParams.z, g_globalOmniLights[16].lightmaskParams.w);
    fxo_cb_4[51] = float4(g_globalOmniLights[17].position.x, g_globalOmniLights[17].position.y, g_globalOmniLights[17].position.z, g_globalOmniLights[17].position.w);
    fxo_cb_4[52] = float4(g_globalOmniLights[17].colour.x, g_globalOmniLights[17].colour.y, g_globalOmniLights[17].colour.z, g_globalOmniLights[17].colour.w);
    fxo_cb_4[53] = float4(g_globalOmniLights[17].lightmaskParams.x, g_globalOmniLights[17].lightmaskParams.y, g_globalOmniLights[17].lightmaskParams.z, g_globalOmniLights[17].lightmaskParams.w);
    fxo_cb_4[54] = float4(g_globalOmniLights[18].position.x, g_globalOmniLights[18].position.y, g_globalOmniLights[18].position.z, g_globalOmniLights[18].position.w);
    fxo_cb_4[55] = float4(g_globalOmniLights[18].colour.x, g_globalOmniLights[18].colour.y, g_globalOmniLights[18].colour.z, g_globalOmniLights[18].colour.w);
    fxo_cb_4[56] = float4(g_globalOmniLights[18].lightmaskParams.x, g_globalOmniLights[18].lightmaskParams.y, g_globalOmniLights[18].lightmaskParams.z, g_globalOmniLights[18].lightmaskParams.w);
    fxo_cb_4[57] = float4(g_globalOmniLights[19].position.x, g_globalOmniLights[19].position.y, g_globalOmniLights[19].position.z, g_globalOmniLights[19].position.w);
    fxo_cb_4[58] = float4(g_globalOmniLights[19].colour.x, g_globalOmniLights[19].colour.y, g_globalOmniLights[19].colour.z, g_globalOmniLights[19].colour.w);
    fxo_cb_4[59] = float4(g_globalOmniLights[19].lightmaskParams.x, g_globalOmniLights[19].lightmaskParams.y, g_globalOmniLights[19].lightmaskParams.z, g_globalOmniLights[19].lightmaskParams.w);
    fxo_cb_4[60] = float4(g_globalOmniLights[20].position.x, g_globalOmniLights[20].position.y, g_globalOmniLights[20].position.z, g_globalOmniLights[20].position.w);
    fxo_cb_4[61] = float4(g_globalOmniLights[20].colour.x, g_globalOmniLights[20].colour.y, g_globalOmniLights[20].colour.z, g_globalOmniLights[20].colour.w);
    fxo_cb_4[62] = float4(g_globalOmniLights[20].lightmaskParams.x, g_globalOmniLights[20].lightmaskParams.y, g_globalOmniLights[20].lightmaskParams.z, g_globalOmniLights[20].lightmaskParams.w);
    fxo_cb_4[63] = float4(g_globalOmniLights[21].position.x, g_globalOmniLights[21].position.y, g_globalOmniLights[21].position.z, g_globalOmniLights[21].position.w);
    fxo_cb_4[64] = float4(g_globalOmniLights[21].colour.x, g_globalOmniLights[21].colour.y, g_globalOmniLights[21].colour.z, g_globalOmniLights[21].colour.w);
    fxo_cb_4[65] = float4(g_globalOmniLights[21].lightmaskParams.x, g_globalOmniLights[21].lightmaskParams.y, g_globalOmniLights[21].lightmaskParams.z, g_globalOmniLights[21].lightmaskParams.w);
    fxo_cb_4[66] = float4(g_globalOmniLights[22].position.x, g_globalOmniLights[22].position.y, g_globalOmniLights[22].position.z, g_globalOmniLights[22].position.w);
    fxo_cb_4[67] = float4(g_globalOmniLights[22].colour.x, g_globalOmniLights[22].colour.y, g_globalOmniLights[22].colour.z, g_globalOmniLights[22].colour.w);
    fxo_cb_4[68] = float4(g_globalOmniLights[22].lightmaskParams.x, g_globalOmniLights[22].lightmaskParams.y, g_globalOmniLights[22].lightmaskParams.z, g_globalOmniLights[22].lightmaskParams.w);
    fxo_cb_4[69] = float4(g_globalOmniLights[23].position.x, g_globalOmniLights[23].position.y, g_globalOmniLights[23].position.z, g_globalOmniLights[23].position.w);
    fxo_cb_4[70] = float4(g_globalOmniLights[23].colour.x, g_globalOmniLights[23].colour.y, g_globalOmniLights[23].colour.z, g_globalOmniLights[23].colour.w);
    fxo_cb_4[71] = float4(g_globalOmniLights[23].lightmaskParams.x, g_globalOmniLights[23].lightmaskParams.y, g_globalOmniLights[23].lightmaskParams.z, g_globalOmniLights[23].lightmaskParams.w);
    fxo_cb_4[72] = float4(g_globalOmniLights[24].position.x, g_globalOmniLights[24].position.y, g_globalOmniLights[24].position.z, g_globalOmniLights[24].position.w);
    fxo_cb_4[73] = float4(g_globalOmniLights[24].colour.x, g_globalOmniLights[24].colour.y, g_globalOmniLights[24].colour.z, g_globalOmniLights[24].colour.w);
    fxo_cb_4[74] = float4(g_globalOmniLights[24].lightmaskParams.x, g_globalOmniLights[24].lightmaskParams.y, g_globalOmniLights[24].lightmaskParams.z, g_globalOmniLights[24].lightmaskParams.w);
    fxo_cb_4[75] = float4(g_globalOmniLights[25].position.x, g_globalOmniLights[25].position.y, g_globalOmniLights[25].position.z, g_globalOmniLights[25].position.w);
    fxo_cb_4[76] = float4(g_globalOmniLights[25].colour.x, g_globalOmniLights[25].colour.y, g_globalOmniLights[25].colour.z, g_globalOmniLights[25].colour.w);
    fxo_cb_4[77] = float4(g_globalOmniLights[25].lightmaskParams.x, g_globalOmniLights[25].lightmaskParams.y, g_globalOmniLights[25].lightmaskParams.z, g_globalOmniLights[25].lightmaskParams.w);
    fxo_cb_4[78] = float4(g_globalOmniLights[26].position.x, g_globalOmniLights[26].position.y, g_globalOmniLights[26].position.z, g_globalOmniLights[26].position.w);
    fxo_cb_4[79] = float4(g_globalOmniLights[26].colour.x, g_globalOmniLights[26].colour.y, g_globalOmniLights[26].colour.z, g_globalOmniLights[26].colour.w);
    fxo_cb_4[80] = float4(g_globalOmniLights[26].lightmaskParams.x, g_globalOmniLights[26].lightmaskParams.y, g_globalOmniLights[26].lightmaskParams.z, g_globalOmniLights[26].lightmaskParams.w);
    fxo_cb_4[81] = float4(g_globalOmniLights[27].position.x, g_globalOmniLights[27].position.y, g_globalOmniLights[27].position.z, g_globalOmniLights[27].position.w);
    fxo_cb_4[82] = float4(g_globalOmniLights[27].colour.x, g_globalOmniLights[27].colour.y, g_globalOmniLights[27].colour.z, g_globalOmniLights[27].colour.w);
    fxo_cb_4[83] = float4(g_globalOmniLights[27].lightmaskParams.x, g_globalOmniLights[27].lightmaskParams.y, g_globalOmniLights[27].lightmaskParams.z, g_globalOmniLights[27].lightmaskParams.w);
    fxo_cb_4[84] = float4(g_globalOmniLights[28].position.x, g_globalOmniLights[28].position.y, g_globalOmniLights[28].position.z, g_globalOmniLights[28].position.w);
    fxo_cb_4[85] = float4(g_globalOmniLights[28].colour.x, g_globalOmniLights[28].colour.y, g_globalOmniLights[28].colour.z, g_globalOmniLights[28].colour.w);
    fxo_cb_4[86] = float4(g_globalOmniLights[28].lightmaskParams.x, g_globalOmniLights[28].lightmaskParams.y, g_globalOmniLights[28].lightmaskParams.z, g_globalOmniLights[28].lightmaskParams.w);
    fxo_cb_4[87] = float4(g_globalOmniLights[29].position.x, g_globalOmniLights[29].position.y, g_globalOmniLights[29].position.z, g_globalOmniLights[29].position.w);
    fxo_cb_4[88] = float4(g_globalOmniLights[29].colour.x, g_globalOmniLights[29].colour.y, g_globalOmniLights[29].colour.z, g_globalOmniLights[29].colour.w);
    fxo_cb_4[89] = float4(g_globalOmniLights[29].lightmaskParams.x, g_globalOmniLights[29].lightmaskParams.y, g_globalOmniLights[29].lightmaskParams.z, g_globalOmniLights[29].lightmaskParams.w);
    fxo_cb_4[90] = float4(g_globalOmniLights[30].position.x, g_globalOmniLights[30].position.y, g_globalOmniLights[30].position.z, g_globalOmniLights[30].position.w);
    fxo_cb_4[91] = float4(g_globalOmniLights[30].colour.x, g_globalOmniLights[30].colour.y, g_globalOmniLights[30].colour.z, g_globalOmniLights[30].colour.w);
    fxo_cb_4[92] = float4(g_globalOmniLights[30].lightmaskParams.x, g_globalOmniLights[30].lightmaskParams.y, g_globalOmniLights[30].lightmaskParams.z, g_globalOmniLights[30].lightmaskParams.w);
    fxo_cb_4[93] = float4(g_globalOmniLights[31].position.x, g_globalOmniLights[31].position.y, g_globalOmniLights[31].position.z, g_globalOmniLights[31].position.w);
    fxo_cb_4[94] = float4(g_globalOmniLights[31].colour.x, g_globalOmniLights[31].colour.y, g_globalOmniLights[31].colour.z, g_globalOmniLights[31].colour.w);
    fxo_cb_4[95] = float4(g_globalOmniLights[31].lightmaskParams.x, g_globalOmniLights[31].lightmaskParams.y, g_globalOmniLights[31].lightmaskParams.z, g_globalOmniLights[31].lightmaskParams.w);
    fxo_cb_4[96] = float4(g_globalOmniLights[32].position.x, g_globalOmniLights[32].position.y, g_globalOmniLights[32].position.z, g_globalOmniLights[32].position.w);
    fxo_cb_4[97] = float4(g_globalOmniLights[32].colour.x, g_globalOmniLights[32].colour.y, g_globalOmniLights[32].colour.z, g_globalOmniLights[32].colour.w);
    fxo_cb_4[98] = float4(g_globalOmniLights[32].lightmaskParams.x, g_globalOmniLights[32].lightmaskParams.y, g_globalOmniLights[32].lightmaskParams.z, g_globalOmniLights[32].lightmaskParams.w);
    fxo_cb_4[99] = float4(g_globalOmniLights[33].position.x, g_globalOmniLights[33].position.y, g_globalOmniLights[33].position.z, g_globalOmniLights[33].position.w);
    fxo_cb_4[100] = float4(g_globalOmniLights[33].colour.x, g_globalOmniLights[33].colour.y, g_globalOmniLights[33].colour.z, g_globalOmniLights[33].colour.w);
    fxo_cb_4[101] = float4(g_globalOmniLights[33].lightmaskParams.x, g_globalOmniLights[33].lightmaskParams.y, g_globalOmniLights[33].lightmaskParams.z, g_globalOmniLights[33].lightmaskParams.w);
    fxo_cb_4[102] = float4(g_globalOmniLights[34].position.x, g_globalOmniLights[34].position.y, g_globalOmniLights[34].position.z, g_globalOmniLights[34].position.w);
    fxo_cb_4[103] = float4(g_globalOmniLights[34].colour.x, g_globalOmniLights[34].colour.y, g_globalOmniLights[34].colour.z, g_globalOmniLights[34].colour.w);
    fxo_cb_4[104] = float4(g_globalOmniLights[34].lightmaskParams.x, g_globalOmniLights[34].lightmaskParams.y, g_globalOmniLights[34].lightmaskParams.z, g_globalOmniLights[34].lightmaskParams.w);
    fxo_cb_4[105] = float4(g_globalOmniLights[35].position.x, g_globalOmniLights[35].position.y, g_globalOmniLights[35].position.z, g_globalOmniLights[35].position.w);
    fxo_cb_4[106] = float4(g_globalOmniLights[35].colour.x, g_globalOmniLights[35].colour.y, g_globalOmniLights[35].colour.z, g_globalOmniLights[35].colour.w);
    fxo_cb_4[107] = float4(g_globalOmniLights[35].lightmaskParams.x, g_globalOmniLights[35].lightmaskParams.y, g_globalOmniLights[35].lightmaskParams.z, g_globalOmniLights[35].lightmaskParams.w);
    fxo_cb_4[108] = float4(g_globalOmniLights[36].position.x, g_globalOmniLights[36].position.y, g_globalOmniLights[36].position.z, g_globalOmniLights[36].position.w);
    fxo_cb_4[109] = float4(g_globalOmniLights[36].colour.x, g_globalOmniLights[36].colour.y, g_globalOmniLights[36].colour.z, g_globalOmniLights[36].colour.w);
    fxo_cb_4[110] = float4(g_globalOmniLights[36].lightmaskParams.x, g_globalOmniLights[36].lightmaskParams.y, g_globalOmniLights[36].lightmaskParams.z, g_globalOmniLights[36].lightmaskParams.w);
    fxo_cb_4[111] = float4(g_globalOmniLights[37].position.x, g_globalOmniLights[37].position.y, g_globalOmniLights[37].position.z, g_globalOmniLights[37].position.w);
    fxo_cb_4[112] = float4(g_globalOmniLights[37].colour.x, g_globalOmniLights[37].colour.y, g_globalOmniLights[37].colour.z, g_globalOmniLights[37].colour.w);
    fxo_cb_4[113] = float4(g_globalOmniLights[37].lightmaskParams.x, g_globalOmniLights[37].lightmaskParams.y, g_globalOmniLights[37].lightmaskParams.z, g_globalOmniLights[37].lightmaskParams.w);
    fxo_cb_4[114] = float4(g_globalOmniLights[38].position.x, g_globalOmniLights[38].position.y, g_globalOmniLights[38].position.z, g_globalOmniLights[38].position.w);
    fxo_cb_4[115] = float4(g_globalOmniLights[38].colour.x, g_globalOmniLights[38].colour.y, g_globalOmniLights[38].colour.z, g_globalOmniLights[38].colour.w);
    fxo_cb_4[116] = float4(g_globalOmniLights[38].lightmaskParams.x, g_globalOmniLights[38].lightmaskParams.y, g_globalOmniLights[38].lightmaskParams.z, g_globalOmniLights[38].lightmaskParams.w);
    fxo_cb_4[117] = float4(g_globalOmniLights[39].position.x, g_globalOmniLights[39].position.y, g_globalOmniLights[39].position.z, g_globalOmniLights[39].position.w);
    fxo_cb_4[118] = float4(g_globalOmniLights[39].colour.x, g_globalOmniLights[39].colour.y, g_globalOmniLights[39].colour.z, g_globalOmniLights[39].colour.w);
    fxo_cb_4[119] = float4(g_globalOmniLights[39].lightmaskParams.x, g_globalOmniLights[39].lightmaskParams.y, g_globalOmniLights[39].lightmaskParams.z, g_globalOmniLights[39].lightmaskParams.w);
    fxo_cb_4[120] = float4(g_globalOmniLights[40].position.x, g_globalOmniLights[40].position.y, g_globalOmniLights[40].position.z, g_globalOmniLights[40].position.w);
    fxo_cb_4[121] = float4(g_globalOmniLights[40].colour.x, g_globalOmniLights[40].colour.y, g_globalOmniLights[40].colour.z, g_globalOmniLights[40].colour.w);
    fxo_cb_4[122] = float4(g_globalOmniLights[40].lightmaskParams.x, g_globalOmniLights[40].lightmaskParams.y, g_globalOmniLights[40].lightmaskParams.z, g_globalOmniLights[40].lightmaskParams.w);
    fxo_cb_4[123] = float4(g_globalOmniLights[41].position.x, g_globalOmniLights[41].position.y, g_globalOmniLights[41].position.z, g_globalOmniLights[41].position.w);
    fxo_cb_4[124] = float4(g_globalOmniLights[41].colour.x, g_globalOmniLights[41].colour.y, g_globalOmniLights[41].colour.z, g_globalOmniLights[41].colour.w);
    fxo_cb_4[125] = float4(g_globalOmniLights[41].lightmaskParams.x, g_globalOmniLights[41].lightmaskParams.y, g_globalOmniLights[41].lightmaskParams.z, g_globalOmniLights[41].lightmaskParams.w);
    fxo_cb_4[126] = float4(g_globalOmniLights[42].position.x, g_globalOmniLights[42].position.y, g_globalOmniLights[42].position.z, g_globalOmniLights[42].position.w);
    fxo_cb_4[127] = float4(g_globalOmniLights[42].colour.x, g_globalOmniLights[42].colour.y, g_globalOmniLights[42].colour.z, g_globalOmniLights[42].colour.w);
    fxo_cb_4[128] = float4(g_globalOmniLights[42].lightmaskParams.x, g_globalOmniLights[42].lightmaskParams.y, g_globalOmniLights[42].lightmaskParams.z, g_globalOmniLights[42].lightmaskParams.w);
    fxo_cb_4[129] = float4(g_globalOmniLights[43].position.x, g_globalOmniLights[43].position.y, g_globalOmniLights[43].position.z, g_globalOmniLights[43].position.w);
    fxo_cb_4[130] = float4(g_globalOmniLights[43].colour.x, g_globalOmniLights[43].colour.y, g_globalOmniLights[43].colour.z, g_globalOmniLights[43].colour.w);
    fxo_cb_4[131] = float4(g_globalOmniLights[43].lightmaskParams.x, g_globalOmniLights[43].lightmaskParams.y, g_globalOmniLights[43].lightmaskParams.z, g_globalOmniLights[43].lightmaskParams.w);
    fxo_cb_4[132] = float4(g_globalOmniLights[44].position.x, g_globalOmniLights[44].position.y, g_globalOmniLights[44].position.z, g_globalOmniLights[44].position.w);
    fxo_cb_4[133] = float4(g_globalOmniLights[44].colour.x, g_globalOmniLights[44].colour.y, g_globalOmniLights[44].colour.z, g_globalOmniLights[44].colour.w);
    fxo_cb_4[134] = float4(g_globalOmniLights[44].lightmaskParams.x, g_globalOmniLights[44].lightmaskParams.y, g_globalOmniLights[44].lightmaskParams.z, g_globalOmniLights[44].lightmaskParams.w);
    fxo_cb_4[135] = float4(g_globalOmniLights[45].position.x, g_globalOmniLights[45].position.y, g_globalOmniLights[45].position.z, g_globalOmniLights[45].position.w);
    fxo_cb_4[136] = float4(g_globalOmniLights[45].colour.x, g_globalOmniLights[45].colour.y, g_globalOmniLights[45].colour.z, g_globalOmniLights[45].colour.w);
    fxo_cb_4[137] = float4(g_globalOmniLights[45].lightmaskParams.x, g_globalOmniLights[45].lightmaskParams.y, g_globalOmniLights[45].lightmaskParams.z, g_globalOmniLights[45].lightmaskParams.w);
    fxo_cb_4[138] = float4(g_globalOmniLights[46].position.x, g_globalOmniLights[46].position.y, g_globalOmniLights[46].position.z, g_globalOmniLights[46].position.w);
    fxo_cb_4[139] = float4(g_globalOmniLights[46].colour.x, g_globalOmniLights[46].colour.y, g_globalOmniLights[46].colour.z, g_globalOmniLights[46].colour.w);
    fxo_cb_4[140] = float4(g_globalOmniLights[46].lightmaskParams.x, g_globalOmniLights[46].lightmaskParams.y, g_globalOmniLights[46].lightmaskParams.z, g_globalOmniLights[46].lightmaskParams.w);
    fxo_cb_4[141] = float4(g_globalOmniLights[47].position.x, g_globalOmniLights[47].position.y, g_globalOmniLights[47].position.z, g_globalOmniLights[47].position.w);
    fxo_cb_4[142] = float4(g_globalOmniLights[47].colour.x, g_globalOmniLights[47].colour.y, g_globalOmniLights[47].colour.z, g_globalOmniLights[47].colour.w);
    fxo_cb_4[143] = float4(g_globalOmniLights[47].lightmaskParams.x, g_globalOmniLights[47].lightmaskParams.y, g_globalOmniLights[47].lightmaskParams.z, g_globalOmniLights[47].lightmaskParams.w);
    fxo_cb_4[144] = float4(g_globalOmniLights[48].position.x, g_globalOmniLights[48].position.y, g_globalOmniLights[48].position.z, g_globalOmniLights[48].position.w);
    fxo_cb_4[145] = float4(g_globalOmniLights[48].colour.x, g_globalOmniLights[48].colour.y, g_globalOmniLights[48].colour.z, g_globalOmniLights[48].colour.w);
    fxo_cb_4[146] = float4(g_globalOmniLights[48].lightmaskParams.x, g_globalOmniLights[48].lightmaskParams.y, g_globalOmniLights[48].lightmaskParams.z, g_globalOmniLights[48].lightmaskParams.w);
    fxo_cb_4[147] = float4(g_globalOmniLights[49].position.x, g_globalOmniLights[49].position.y, g_globalOmniLights[49].position.z, g_globalOmniLights[49].position.w);
    fxo_cb_4[148] = float4(g_globalOmniLights[49].colour.x, g_globalOmniLights[49].colour.y, g_globalOmniLights[49].colour.z, g_globalOmniLights[49].colour.w);
    fxo_cb_4[149] = float4(g_globalOmniLights[49].lightmaskParams.x, g_globalOmniLights[49].lightmaskParams.y, g_globalOmniLights[49].lightmaskParams.z, g_globalOmniLights[49].lightmaskParams.w);
    fxo_cb_4[150] = float4(g_globalOmniLights[50].position.x, g_globalOmniLights[50].position.y, g_globalOmniLights[50].position.z, g_globalOmniLights[50].position.w);
    fxo_cb_4[151] = float4(g_globalOmniLights[50].colour.x, g_globalOmniLights[50].colour.y, g_globalOmniLights[50].colour.z, g_globalOmniLights[50].colour.w);
    fxo_cb_4[152] = float4(g_globalOmniLights[50].lightmaskParams.x, g_globalOmniLights[50].lightmaskParams.y, g_globalOmniLights[50].lightmaskParams.z, g_globalOmniLights[50].lightmaskParams.w);
    fxo_cb_4[153] = float4(g_globalOmniLights[51].position.x, g_globalOmniLights[51].position.y, g_globalOmniLights[51].position.z, g_globalOmniLights[51].position.w);
    fxo_cb_4[154] = float4(g_globalOmniLights[51].colour.x, g_globalOmniLights[51].colour.y, g_globalOmniLights[51].colour.z, g_globalOmniLights[51].colour.w);
    fxo_cb_4[155] = float4(g_globalOmniLights[51].lightmaskParams.x, g_globalOmniLights[51].lightmaskParams.y, g_globalOmniLights[51].lightmaskParams.z, g_globalOmniLights[51].lightmaskParams.w);
    fxo_cb_4[156] = float4(g_globalOmniLights[52].position.x, g_globalOmniLights[52].position.y, g_globalOmniLights[52].position.z, g_globalOmniLights[52].position.w);
    fxo_cb_4[157] = float4(g_globalOmniLights[52].colour.x, g_globalOmniLights[52].colour.y, g_globalOmniLights[52].colour.z, g_globalOmniLights[52].colour.w);
    fxo_cb_4[158] = float4(g_globalOmniLights[52].lightmaskParams.x, g_globalOmniLights[52].lightmaskParams.y, g_globalOmniLights[52].lightmaskParams.z, g_globalOmniLights[52].lightmaskParams.w);
    fxo_cb_4[159] = float4(g_globalOmniLights[53].position.x, g_globalOmniLights[53].position.y, g_globalOmniLights[53].position.z, g_globalOmniLights[53].position.w);
    fxo_cb_4[160] = float4(g_globalOmniLights[53].colour.x, g_globalOmniLights[53].colour.y, g_globalOmniLights[53].colour.z, g_globalOmniLights[53].colour.w);
    fxo_cb_4[161] = float4(g_globalOmniLights[53].lightmaskParams.x, g_globalOmniLights[53].lightmaskParams.y, g_globalOmniLights[53].lightmaskParams.z, g_globalOmniLights[53].lightmaskParams.w);
    fxo_cb_4[162] = float4(g_globalOmniLights[54].position.x, g_globalOmniLights[54].position.y, g_globalOmniLights[54].position.z, g_globalOmniLights[54].position.w);
    fxo_cb_4[163] = float4(g_globalOmniLights[54].colour.x, g_globalOmniLights[54].colour.y, g_globalOmniLights[54].colour.z, g_globalOmniLights[54].colour.w);
    fxo_cb_4[164] = float4(g_globalOmniLights[54].lightmaskParams.x, g_globalOmniLights[54].lightmaskParams.y, g_globalOmniLights[54].lightmaskParams.z, g_globalOmniLights[54].lightmaskParams.w);
    fxo_cb_4[165] = float4(g_globalOmniLights[55].position.x, g_globalOmniLights[55].position.y, g_globalOmniLights[55].position.z, g_globalOmniLights[55].position.w);
    fxo_cb_4[166] = float4(g_globalOmniLights[55].colour.x, g_globalOmniLights[55].colour.y, g_globalOmniLights[55].colour.z, g_globalOmniLights[55].colour.w);
    fxo_cb_4[167] = float4(g_globalOmniLights[55].lightmaskParams.x, g_globalOmniLights[55].lightmaskParams.y, g_globalOmniLights[55].lightmaskParams.z, g_globalOmniLights[55].lightmaskParams.w);
    fxo_cb_4[168] = float4(g_globalOmniLights[56].position.x, g_globalOmniLights[56].position.y, g_globalOmniLights[56].position.z, g_globalOmniLights[56].position.w);
    fxo_cb_4[169] = float4(g_globalOmniLights[56].colour.x, g_globalOmniLights[56].colour.y, g_globalOmniLights[56].colour.z, g_globalOmniLights[56].colour.w);
    fxo_cb_4[170] = float4(g_globalOmniLights[56].lightmaskParams.x, g_globalOmniLights[56].lightmaskParams.y, g_globalOmniLights[56].lightmaskParams.z, g_globalOmniLights[56].lightmaskParams.w);
    fxo_cb_4[171] = float4(g_globalOmniLights[57].position.x, g_globalOmniLights[57].position.y, g_globalOmniLights[57].position.z, g_globalOmniLights[57].position.w);
    fxo_cb_4[172] = float4(g_globalOmniLights[57].colour.x, g_globalOmniLights[57].colour.y, g_globalOmniLights[57].colour.z, g_globalOmniLights[57].colour.w);
    fxo_cb_4[173] = float4(g_globalOmniLights[57].lightmaskParams.x, g_globalOmniLights[57].lightmaskParams.y, g_globalOmniLights[57].lightmaskParams.z, g_globalOmniLights[57].lightmaskParams.w);
    fxo_cb_4[174] = float4(g_globalOmniLights[58].position.x, g_globalOmniLights[58].position.y, g_globalOmniLights[58].position.z, g_globalOmniLights[58].position.w);
    fxo_cb_4[175] = float4(g_globalOmniLights[58].colour.x, g_globalOmniLights[58].colour.y, g_globalOmniLights[58].colour.z, g_globalOmniLights[58].colour.w);
    fxo_cb_4[176] = float4(g_globalOmniLights[58].lightmaskParams.x, g_globalOmniLights[58].lightmaskParams.y, g_globalOmniLights[58].lightmaskParams.z, g_globalOmniLights[58].lightmaskParams.w);
    fxo_cb_4[177] = float4(g_globalOmniLights[59].position.x, g_globalOmniLights[59].position.y, g_globalOmniLights[59].position.z, g_globalOmniLights[59].position.w);
    fxo_cb_4[178] = float4(g_globalOmniLights[59].colour.x, g_globalOmniLights[59].colour.y, g_globalOmniLights[59].colour.z, g_globalOmniLights[59].colour.w);
    fxo_cb_4[179] = float4(g_globalOmniLights[59].lightmaskParams.x, g_globalOmniLights[59].lightmaskParams.y, g_globalOmniLights[59].lightmaskParams.z, g_globalOmniLights[59].lightmaskParams.w);
    fxo_cb_4[180] = float4(g_globalOmniLights[60].position.x, g_globalOmniLights[60].position.y, g_globalOmniLights[60].position.z, g_globalOmniLights[60].position.w);
    fxo_cb_4[181] = float4(g_globalOmniLights[60].colour.x, g_globalOmniLights[60].colour.y, g_globalOmniLights[60].colour.z, g_globalOmniLights[60].colour.w);
    fxo_cb_4[182] = float4(g_globalOmniLights[60].lightmaskParams.x, g_globalOmniLights[60].lightmaskParams.y, g_globalOmniLights[60].lightmaskParams.z, g_globalOmniLights[60].lightmaskParams.w);
    fxo_cb_4[183] = float4(g_globalOmniLights[61].position.x, g_globalOmniLights[61].position.y, g_globalOmniLights[61].position.z, g_globalOmniLights[61].position.w);
    fxo_cb_4[184] = float4(g_globalOmniLights[61].colour.x, g_globalOmniLights[61].colour.y, g_globalOmniLights[61].colour.z, g_globalOmniLights[61].colour.w);
    fxo_cb_4[185] = float4(g_globalOmniLights[61].lightmaskParams.x, g_globalOmniLights[61].lightmaskParams.y, g_globalOmniLights[61].lightmaskParams.z, g_globalOmniLights[61].lightmaskParams.w);
    fxo_cb_4[186] = float4(g_globalOmniLights[62].position.x, g_globalOmniLights[62].position.y, g_globalOmniLights[62].position.z, g_globalOmniLights[62].position.w);
    fxo_cb_4[187] = float4(g_globalOmniLights[62].colour.x, g_globalOmniLights[62].colour.y, g_globalOmniLights[62].colour.z, g_globalOmniLights[62].colour.w);
    fxo_cb_4[188] = float4(g_globalOmniLights[62].lightmaskParams.x, g_globalOmniLights[62].lightmaskParams.y, g_globalOmniLights[62].lightmaskParams.z, g_globalOmniLights[62].lightmaskParams.w);
    fxo_cb_4[189] = float4(g_globalOmniLights[63].position.x, g_globalOmniLights[63].position.y, g_globalOmniLights[63].position.z, g_globalOmniLights[63].position.w);
    fxo_cb_4[190] = float4(g_globalOmniLights[63].colour.x, g_globalOmniLights[63].colour.y, g_globalOmniLights[63].colour.z, g_globalOmniLights[63].colour.w);
    fxo_cb_4[191] = float4(g_globalOmniLights[63].lightmaskParams.x, g_globalOmniLights[63].lightmaskParams.y, g_globalOmniLights[63].lightmaskParams.z, g_globalOmniLights[63].lightmaskParams.w);
    fxo_cb_4[192] = float4(g_globalOmniLights[64].position.x, g_globalOmniLights[64].position.y, g_globalOmniLights[64].position.z, g_globalOmniLights[64].position.w);
    fxo_cb_4[193] = float4(g_globalOmniLights[64].colour.x, g_globalOmniLights[64].colour.y, g_globalOmniLights[64].colour.z, g_globalOmniLights[64].colour.w);
    fxo_cb_4[194] = float4(g_globalOmniLights[64].lightmaskParams.x, g_globalOmniLights[64].lightmaskParams.y, g_globalOmniLights[64].lightmaskParams.z, g_globalOmniLights[64].lightmaskParams.w);
    fxo_cb_4[195] = float4(g_globalOmniLights[65].position.x, g_globalOmniLights[65].position.y, g_globalOmniLights[65].position.z, g_globalOmniLights[65].position.w);
    fxo_cb_4[196] = float4(g_globalOmniLights[65].colour.x, g_globalOmniLights[65].colour.y, g_globalOmniLights[65].colour.z, g_globalOmniLights[65].colour.w);
    fxo_cb_4[197] = float4(g_globalOmniLights[65].lightmaskParams.x, g_globalOmniLights[65].lightmaskParams.y, g_globalOmniLights[65].lightmaskParams.z, g_globalOmniLights[65].lightmaskParams.w);
    fxo_cb_4[198] = float4(g_globalOmniLights[66].position.x, g_globalOmniLights[66].position.y, g_globalOmniLights[66].position.z, g_globalOmniLights[66].position.w);
    fxo_cb_4[199] = float4(g_globalOmniLights[66].colour.x, g_globalOmniLights[66].colour.y, g_globalOmniLights[66].colour.z, g_globalOmniLights[66].colour.w);
    fxo_cb_4[200] = float4(g_globalOmniLights[66].lightmaskParams.x, g_globalOmniLights[66].lightmaskParams.y, g_globalOmniLights[66].lightmaskParams.z, g_globalOmniLights[66].lightmaskParams.w);
    fxo_cb_4[201] = float4(g_globalOmniLights[67].position.x, g_globalOmniLights[67].position.y, g_globalOmniLights[67].position.z, g_globalOmniLights[67].position.w);
    fxo_cb_4[202] = float4(g_globalOmniLights[67].colour.x, g_globalOmniLights[67].colour.y, g_globalOmniLights[67].colour.z, g_globalOmniLights[67].colour.w);
    fxo_cb_4[203] = float4(g_globalOmniLights[67].lightmaskParams.x, g_globalOmniLights[67].lightmaskParams.y, g_globalOmniLights[67].lightmaskParams.z, g_globalOmniLights[67].lightmaskParams.w);
    fxo_cb_4[204] = float4(g_globalOmniLights[68].position.x, g_globalOmniLights[68].position.y, g_globalOmniLights[68].position.z, g_globalOmniLights[68].position.w);
    fxo_cb_4[205] = float4(g_globalOmniLights[68].colour.x, g_globalOmniLights[68].colour.y, g_globalOmniLights[68].colour.z, g_globalOmniLights[68].colour.w);
    fxo_cb_4[206] = float4(g_globalOmniLights[68].lightmaskParams.x, g_globalOmniLights[68].lightmaskParams.y, g_globalOmniLights[68].lightmaskParams.z, g_globalOmniLights[68].lightmaskParams.w);
    fxo_cb_4[207] = float4(g_globalOmniLights[69].position.x, g_globalOmniLights[69].position.y, g_globalOmniLights[69].position.z, g_globalOmniLights[69].position.w);
    fxo_cb_4[208] = float4(g_globalOmniLights[69].colour.x, g_globalOmniLights[69].colour.y, g_globalOmniLights[69].colour.z, g_globalOmniLights[69].colour.w);
    fxo_cb_4[209] = float4(g_globalOmniLights[69].lightmaskParams.x, g_globalOmniLights[69].lightmaskParams.y, g_globalOmniLights[69].lightmaskParams.z, g_globalOmniLights[69].lightmaskParams.w);
    fxo_cb_4[210] = float4(g_globalOmniLights[70].position.x, g_globalOmniLights[70].position.y, g_globalOmniLights[70].position.z, g_globalOmniLights[70].position.w);
    fxo_cb_4[211] = float4(g_globalOmniLights[70].colour.x, g_globalOmniLights[70].colour.y, g_globalOmniLights[70].colour.z, g_globalOmniLights[70].colour.w);
    fxo_cb_4[212] = float4(g_globalOmniLights[70].lightmaskParams.x, g_globalOmniLights[70].lightmaskParams.y, g_globalOmniLights[70].lightmaskParams.z, g_globalOmniLights[70].lightmaskParams.w);
    fxo_cb_4[213] = float4(g_globalOmniLights[71].position.x, g_globalOmniLights[71].position.y, g_globalOmniLights[71].position.z, g_globalOmniLights[71].position.w);
    fxo_cb_4[214] = float4(g_globalOmniLights[71].colour.x, g_globalOmniLights[71].colour.y, g_globalOmniLights[71].colour.z, g_globalOmniLights[71].colour.w);
    fxo_cb_4[215] = float4(g_globalOmniLights[71].lightmaskParams.x, g_globalOmniLights[71].lightmaskParams.y, g_globalOmniLights[71].lightmaskParams.z, g_globalOmniLights[71].lightmaskParams.w);
    fxo_cb_4[216] = float4(g_globalOmniLights[72].position.x, g_globalOmniLights[72].position.y, g_globalOmniLights[72].position.z, g_globalOmniLights[72].position.w);
    fxo_cb_4[217] = float4(g_globalOmniLights[72].colour.x, g_globalOmniLights[72].colour.y, g_globalOmniLights[72].colour.z, g_globalOmniLights[72].colour.w);
    fxo_cb_4[218] = float4(g_globalOmniLights[72].lightmaskParams.x, g_globalOmniLights[72].lightmaskParams.y, g_globalOmniLights[72].lightmaskParams.z, g_globalOmniLights[72].lightmaskParams.w);
    fxo_cb_4[219] = float4(g_globalOmniLights[73].position.x, g_globalOmniLights[73].position.y, g_globalOmniLights[73].position.z, g_globalOmniLights[73].position.w);
    fxo_cb_4[220] = float4(g_globalOmniLights[73].colour.x, g_globalOmniLights[73].colour.y, g_globalOmniLights[73].colour.z, g_globalOmniLights[73].colour.w);
    fxo_cb_4[221] = float4(g_globalOmniLights[73].lightmaskParams.x, g_globalOmniLights[73].lightmaskParams.y, g_globalOmniLights[73].lightmaskParams.z, g_globalOmniLights[73].lightmaskParams.w);
    fxo_cb_4[222] = float4(g_globalOmniLights[74].position.x, g_globalOmniLights[74].position.y, g_globalOmniLights[74].position.z, g_globalOmniLights[74].position.w);
    fxo_cb_4[223] = float4(g_globalOmniLights[74].colour.x, g_globalOmniLights[74].colour.y, g_globalOmniLights[74].colour.z, g_globalOmniLights[74].colour.w);
    fxo_cb_4[224] = float4(g_globalOmniLights[74].lightmaskParams.x, g_globalOmniLights[74].lightmaskParams.y, g_globalOmniLights[74].lightmaskParams.z, g_globalOmniLights[74].lightmaskParams.w);
    fxo_cb_4[225] = float4(g_globalOmniLights[75].position.x, g_globalOmniLights[75].position.y, g_globalOmniLights[75].position.z, g_globalOmniLights[75].position.w);
    fxo_cb_4[226] = float4(g_globalOmniLights[75].colour.x, g_globalOmniLights[75].colour.y, g_globalOmniLights[75].colour.z, g_globalOmniLights[75].colour.w);
    fxo_cb_4[227] = float4(g_globalOmniLights[75].lightmaskParams.x, g_globalOmniLights[75].lightmaskParams.y, g_globalOmniLights[75].lightmaskParams.z, g_globalOmniLights[75].lightmaskParams.w);
    fxo_cb_4[228] = float4(g_globalOmniLights[76].position.x, g_globalOmniLights[76].position.y, g_globalOmniLights[76].position.z, g_globalOmniLights[76].position.w);
    fxo_cb_4[229] = float4(g_globalOmniLights[76].colour.x, g_globalOmniLights[76].colour.y, g_globalOmniLights[76].colour.z, g_globalOmniLights[76].colour.w);
    fxo_cb_4[230] = float4(g_globalOmniLights[76].lightmaskParams.x, g_globalOmniLights[76].lightmaskParams.y, g_globalOmniLights[76].lightmaskParams.z, g_globalOmniLights[76].lightmaskParams.w);
    fxo_cb_4[231] = float4(g_globalOmniLights[77].position.x, g_globalOmniLights[77].position.y, g_globalOmniLights[77].position.z, g_globalOmniLights[77].position.w);
    fxo_cb_4[232] = float4(g_globalOmniLights[77].colour.x, g_globalOmniLights[77].colour.y, g_globalOmniLights[77].colour.z, g_globalOmniLights[77].colour.w);
    fxo_cb_4[233] = float4(g_globalOmniLights[77].lightmaskParams.x, g_globalOmniLights[77].lightmaskParams.y, g_globalOmniLights[77].lightmaskParams.z, g_globalOmniLights[77].lightmaskParams.w);
    fxo_cb_4[234] = float4(g_globalOmniLights[78].position.x, g_globalOmniLights[78].position.y, g_globalOmniLights[78].position.z, g_globalOmniLights[78].position.w);
    fxo_cb_4[235] = float4(g_globalOmniLights[78].colour.x, g_globalOmniLights[78].colour.y, g_globalOmniLights[78].colour.z, g_globalOmniLights[78].colour.w);
    fxo_cb_4[236] = float4(g_globalOmniLights[78].lightmaskParams.x, g_globalOmniLights[78].lightmaskParams.y, g_globalOmniLights[78].lightmaskParams.z, g_globalOmniLights[78].lightmaskParams.w);
    fxo_cb_4[237] = float4(g_globalOmniLights[79].position.x, g_globalOmniLights[79].position.y, g_globalOmniLights[79].position.z, g_globalOmniLights[79].position.w);
    fxo_cb_4[238] = float4(g_globalOmniLights[79].colour.x, g_globalOmniLights[79].colour.y, g_globalOmniLights[79].colour.z, g_globalOmniLights[79].colour.w);
    fxo_cb_4[239] = float4(g_globalOmniLights[79].lightmaskParams.x, g_globalOmniLights[79].lightmaskParams.y, g_globalOmniLights[79].lightmaskParams.z, g_globalOmniLights[79].lightmaskParams.w);
    fxo_cb_4[240] = float4(g_globalOmniLights[80].position.x, g_globalOmniLights[80].position.y, g_globalOmniLights[80].position.z, g_globalOmniLights[80].position.w);
    fxo_cb_4[241] = float4(g_globalOmniLights[80].colour.x, g_globalOmniLights[80].colour.y, g_globalOmniLights[80].colour.z, g_globalOmniLights[80].colour.w);
    fxo_cb_4[242] = float4(g_globalOmniLights[80].lightmaskParams.x, g_globalOmniLights[80].lightmaskParams.y, g_globalOmniLights[80].lightmaskParams.z, g_globalOmniLights[80].lightmaskParams.w);
    fxo_cb_4[243] = float4(g_globalOmniLights[81].position.x, g_globalOmniLights[81].position.y, g_globalOmniLights[81].position.z, g_globalOmniLights[81].position.w);
    fxo_cb_4[244] = float4(g_globalOmniLights[81].colour.x, g_globalOmniLights[81].colour.y, g_globalOmniLights[81].colour.z, g_globalOmniLights[81].colour.w);
    fxo_cb_4[245] = float4(g_globalOmniLights[81].lightmaskParams.x, g_globalOmniLights[81].lightmaskParams.y, g_globalOmniLights[81].lightmaskParams.z, g_globalOmniLights[81].lightmaskParams.w);
    fxo_cb_4[246] = float4(g_globalOmniLights[82].position.x, g_globalOmniLights[82].position.y, g_globalOmniLights[82].position.z, g_globalOmniLights[82].position.w);
    fxo_cb_4[247] = float4(g_globalOmniLights[82].colour.x, g_globalOmniLights[82].colour.y, g_globalOmniLights[82].colour.z, g_globalOmniLights[82].colour.w);
    fxo_cb_4[248] = float4(g_globalOmniLights[82].lightmaskParams.x, g_globalOmniLights[82].lightmaskParams.y, g_globalOmniLights[82].lightmaskParams.z, g_globalOmniLights[82].lightmaskParams.w);
    fxo_cb_4[249] = float4(g_globalOmniLights[83].position.x, g_globalOmniLights[83].position.y, g_globalOmniLights[83].position.z, g_globalOmniLights[83].position.w);
    fxo_cb_4[250] = float4(g_globalOmniLights[83].colour.x, g_globalOmniLights[83].colour.y, g_globalOmniLights[83].colour.z, g_globalOmniLights[83].colour.w);
    fxo_cb_4[251] = float4(g_globalOmniLights[83].lightmaskParams.x, g_globalOmniLights[83].lightmaskParams.y, g_globalOmniLights[83].lightmaskParams.z, g_globalOmniLights[83].lightmaskParams.w);
    fxo_cb_4[252] = float4(g_globalOmniLights[84].position.x, g_globalOmniLights[84].position.y, g_globalOmniLights[84].position.z, g_globalOmniLights[84].position.w);
    fxo_cb_4[253] = float4(g_globalOmniLights[84].colour.x, g_globalOmniLights[84].colour.y, g_globalOmniLights[84].colour.z, g_globalOmniLights[84].colour.w);
    fxo_cb_4[254] = float4(g_globalOmniLights[84].lightmaskParams.x, g_globalOmniLights[84].lightmaskParams.y, g_globalOmniLights[84].lightmaskParams.z, g_globalOmniLights[84].lightmaskParams.w);
    fxo_cb_4[255] = float4(g_globalOmniLights[85].position.x, g_globalOmniLights[85].position.y, g_globalOmniLights[85].position.z, g_globalOmniLights[85].position.w);
    fxo_cb_4[256] = float4(g_globalOmniLights[85].colour.x, g_globalOmniLights[85].colour.y, g_globalOmniLights[85].colour.z, g_globalOmniLights[85].colour.w);
    fxo_cb_4[257] = float4(g_globalOmniLights[85].lightmaskParams.x, g_globalOmniLights[85].lightmaskParams.y, g_globalOmniLights[85].lightmaskParams.z, g_globalOmniLights[85].lightmaskParams.w);
    fxo_cb_4[258] = float4(g_globalOmniLights[86].position.x, g_globalOmniLights[86].position.y, g_globalOmniLights[86].position.z, g_globalOmniLights[86].position.w);
    fxo_cb_4[259] = float4(g_globalOmniLights[86].colour.x, g_globalOmniLights[86].colour.y, g_globalOmniLights[86].colour.z, g_globalOmniLights[86].colour.w);
    fxo_cb_4[260] = float4(g_globalOmniLights[86].lightmaskParams.x, g_globalOmniLights[86].lightmaskParams.y, g_globalOmniLights[86].lightmaskParams.z, g_globalOmniLights[86].lightmaskParams.w);
    fxo_cb_4[261] = float4(g_globalOmniLights[87].position.x, g_globalOmniLights[87].position.y, g_globalOmniLights[87].position.z, g_globalOmniLights[87].position.w);
    fxo_cb_4[262] = float4(g_globalOmniLights[87].colour.x, g_globalOmniLights[87].colour.y, g_globalOmniLights[87].colour.z, g_globalOmniLights[87].colour.w);
    fxo_cb_4[263] = float4(g_globalOmniLights[87].lightmaskParams.x, g_globalOmniLights[87].lightmaskParams.y, g_globalOmniLights[87].lightmaskParams.z, g_globalOmniLights[87].lightmaskParams.w);
    fxo_cb_4[264] = float4(g_globalOmniLights[88].position.x, g_globalOmniLights[88].position.y, g_globalOmniLights[88].position.z, g_globalOmniLights[88].position.w);
    fxo_cb_4[265] = float4(g_globalOmniLights[88].colour.x, g_globalOmniLights[88].colour.y, g_globalOmniLights[88].colour.z, g_globalOmniLights[88].colour.w);
    fxo_cb_4[266] = float4(g_globalOmniLights[88].lightmaskParams.x, g_globalOmniLights[88].lightmaskParams.y, g_globalOmniLights[88].lightmaskParams.z, g_globalOmniLights[88].lightmaskParams.w);
    fxo_cb_4[267] = float4(g_globalOmniLights[89].position.x, g_globalOmniLights[89].position.y, g_globalOmniLights[89].position.z, g_globalOmniLights[89].position.w);
    fxo_cb_4[268] = float4(g_globalOmniLights[89].colour.x, g_globalOmniLights[89].colour.y, g_globalOmniLights[89].colour.z, g_globalOmniLights[89].colour.w);
    fxo_cb_4[269] = float4(g_globalOmniLights[89].lightmaskParams.x, g_globalOmniLights[89].lightmaskParams.y, g_globalOmniLights[89].lightmaskParams.z, g_globalOmniLights[89].lightmaskParams.w);
    fxo_cb_4[270] = float4(g_globalOmniLights[90].position.x, g_globalOmniLights[90].position.y, g_globalOmniLights[90].position.z, g_globalOmniLights[90].position.w);
    fxo_cb_4[271] = float4(g_globalOmniLights[90].colour.x, g_globalOmniLights[90].colour.y, g_globalOmniLights[90].colour.z, g_globalOmniLights[90].colour.w);
    fxo_cb_4[272] = float4(g_globalOmniLights[90].lightmaskParams.x, g_globalOmniLights[90].lightmaskParams.y, g_globalOmniLights[90].lightmaskParams.z, g_globalOmniLights[90].lightmaskParams.w);
    fxo_cb_4[273] = float4(g_globalOmniLights[91].position.x, g_globalOmniLights[91].position.y, g_globalOmniLights[91].position.z, g_globalOmniLights[91].position.w);
    fxo_cb_4[274] = float4(g_globalOmniLights[91].colour.x, g_globalOmniLights[91].colour.y, g_globalOmniLights[91].colour.z, g_globalOmniLights[91].colour.w);
    fxo_cb_4[275] = float4(g_globalOmniLights[91].lightmaskParams.x, g_globalOmniLights[91].lightmaskParams.y, g_globalOmniLights[91].lightmaskParams.z, g_globalOmniLights[91].lightmaskParams.w);
    fxo_cb_4[276] = float4(g_globalOmniLights[92].position.x, g_globalOmniLights[92].position.y, g_globalOmniLights[92].position.z, g_globalOmniLights[92].position.w);
    fxo_cb_4[277] = float4(g_globalOmniLights[92].colour.x, g_globalOmniLights[92].colour.y, g_globalOmniLights[92].colour.z, g_globalOmniLights[92].colour.w);
    fxo_cb_4[278] = float4(g_globalOmniLights[92].lightmaskParams.x, g_globalOmniLights[92].lightmaskParams.y, g_globalOmniLights[92].lightmaskParams.z, g_globalOmniLights[92].lightmaskParams.w);
    fxo_cb_4[279] = float4(g_globalOmniLights[93].position.x, g_globalOmniLights[93].position.y, g_globalOmniLights[93].position.z, g_globalOmniLights[93].position.w);
    fxo_cb_4[280] = float4(g_globalOmniLights[93].colour.x, g_globalOmniLights[93].colour.y, g_globalOmniLights[93].colour.z, g_globalOmniLights[93].colour.w);
    fxo_cb_4[281] = float4(g_globalOmniLights[93].lightmaskParams.x, g_globalOmniLights[93].lightmaskParams.y, g_globalOmniLights[93].lightmaskParams.z, g_globalOmniLights[93].lightmaskParams.w);
    fxo_cb_4[282] = float4(g_globalOmniLights[94].position.x, g_globalOmniLights[94].position.y, g_globalOmniLights[94].position.z, g_globalOmniLights[94].position.w);
    fxo_cb_4[283] = float4(g_globalOmniLights[94].colour.x, g_globalOmniLights[94].colour.y, g_globalOmniLights[94].colour.z, g_globalOmniLights[94].colour.w);
    fxo_cb_4[284] = float4(g_globalOmniLights[94].lightmaskParams.x, g_globalOmniLights[94].lightmaskParams.y, g_globalOmniLights[94].lightmaskParams.z, g_globalOmniLights[94].lightmaskParams.w);
    fxo_cb_4[285] = float4(g_globalOmniLights[95].position.x, g_globalOmniLights[95].position.y, g_globalOmniLights[95].position.z, g_globalOmniLights[95].position.w);
    fxo_cb_4[286] = float4(g_globalOmniLights[95].colour.x, g_globalOmniLights[95].colour.y, g_globalOmniLights[95].colour.z, g_globalOmniLights[95].colour.w);
    fxo_cb_4[287] = float4(g_globalOmniLights[95].lightmaskParams.x, g_globalOmniLights[95].lightmaskParams.y, g_globalOmniLights[95].lightmaskParams.z, g_globalOmniLights[95].lightmaskParams.w);
    fxo_cb_4[288] = float4(g_globalOmniLights[96].position.x, g_globalOmniLights[96].position.y, g_globalOmniLights[96].position.z, g_globalOmniLights[96].position.w);
    fxo_cb_4[289] = float4(g_globalOmniLights[96].colour.x, g_globalOmniLights[96].colour.y, g_globalOmniLights[96].colour.z, g_globalOmniLights[96].colour.w);
    fxo_cb_4[290] = float4(g_globalOmniLights[96].lightmaskParams.x, g_globalOmniLights[96].lightmaskParams.y, g_globalOmniLights[96].lightmaskParams.z, g_globalOmniLights[96].lightmaskParams.w);
    fxo_cb_4[291] = float4(g_globalOmniLights[97].position.x, g_globalOmniLights[97].position.y, g_globalOmniLights[97].position.z, g_globalOmniLights[97].position.w);
    fxo_cb_4[292] = float4(g_globalOmniLights[97].colour.x, g_globalOmniLights[97].colour.y, g_globalOmniLights[97].colour.z, g_globalOmniLights[97].colour.w);
    fxo_cb_4[293] = float4(g_globalOmniLights[97].lightmaskParams.x, g_globalOmniLights[97].lightmaskParams.y, g_globalOmniLights[97].lightmaskParams.z, g_globalOmniLights[97].lightmaskParams.w);
    fxo_cb_4[294] = float4(g_globalOmniLights[98].position.x, g_globalOmniLights[98].position.y, g_globalOmniLights[98].position.z, g_globalOmniLights[98].position.w);
    fxo_cb_4[295] = float4(g_globalOmniLights[98].colour.x, g_globalOmniLights[98].colour.y, g_globalOmniLights[98].colour.z, g_globalOmniLights[98].colour.w);
    fxo_cb_4[296] = float4(g_globalOmniLights[98].lightmaskParams.x, g_globalOmniLights[98].lightmaskParams.y, g_globalOmniLights[98].lightmaskParams.z, g_globalOmniLights[98].lightmaskParams.w);
    fxo_cb_4[297] = float4(g_globalOmniLights[99].position.x, g_globalOmniLights[99].position.y, g_globalOmniLights[99].position.z, g_globalOmniLights[99].position.w);
    fxo_cb_4[298] = float4(g_globalOmniLights[99].colour.x, g_globalOmniLights[99].colour.y, g_globalOmniLights[99].colour.z, g_globalOmniLights[99].colour.w);
    fxo_cb_4[299] = float4(g_globalOmniLights[99].lightmaskParams.x, g_globalOmniLights[99].lightmaskParams.y, g_globalOmniLights[99].lightmaskParams.z, g_globalOmniLights[99].lightmaskParams.w);
    fxo_cb_4[300] = float4(g_globalOmniLights[100].position.x, g_globalOmniLights[100].position.y, g_globalOmniLights[100].position.z, g_globalOmniLights[100].position.w);
    fxo_cb_4[301] = float4(g_globalOmniLights[100].colour.x, g_globalOmniLights[100].colour.y, g_globalOmniLights[100].colour.z, g_globalOmniLights[100].colour.w);
    fxo_cb_4[302] = float4(g_globalOmniLights[100].lightmaskParams.x, g_globalOmniLights[100].lightmaskParams.y, g_globalOmniLights[100].lightmaskParams.z, g_globalOmniLights[100].lightmaskParams.w);
    fxo_cb_4[303] = float4(g_globalOmniLights[101].position.x, g_globalOmniLights[101].position.y, g_globalOmniLights[101].position.z, g_globalOmniLights[101].position.w);
    fxo_cb_4[304] = float4(g_globalOmniLights[101].colour.x, g_globalOmniLights[101].colour.y, g_globalOmniLights[101].colour.z, g_globalOmniLights[101].colour.w);
    fxo_cb_4[305] = float4(g_globalOmniLights[101].lightmaskParams.x, g_globalOmniLights[101].lightmaskParams.y, g_globalOmniLights[101].lightmaskParams.z, g_globalOmniLights[101].lightmaskParams.w);
    fxo_cb_4[306] = float4(g_globalOmniLights[102].position.x, g_globalOmniLights[102].position.y, g_globalOmniLights[102].position.z, g_globalOmniLights[102].position.w);
    fxo_cb_4[307] = float4(g_globalOmniLights[102].colour.x, g_globalOmniLights[102].colour.y, g_globalOmniLights[102].colour.z, g_globalOmniLights[102].colour.w);
    fxo_cb_4[308] = float4(g_globalOmniLights[102].lightmaskParams.x, g_globalOmniLights[102].lightmaskParams.y, g_globalOmniLights[102].lightmaskParams.z, g_globalOmniLights[102].lightmaskParams.w);
    fxo_cb_4[309] = float4(g_globalOmniLights[103].position.x, g_globalOmniLights[103].position.y, g_globalOmniLights[103].position.z, g_globalOmniLights[103].position.w);
    fxo_cb_4[310] = float4(g_globalOmniLights[103].colour.x, g_globalOmniLights[103].colour.y, g_globalOmniLights[103].colour.z, g_globalOmniLights[103].colour.w);
    fxo_cb_4[311] = float4(g_globalOmniLights[103].lightmaskParams.x, g_globalOmniLights[103].lightmaskParams.y, g_globalOmniLights[103].lightmaskParams.z, g_globalOmniLights[103].lightmaskParams.w);
    fxo_cb_4[312] = float4(g_globalOmniLights[104].position.x, g_globalOmniLights[104].position.y, g_globalOmniLights[104].position.z, g_globalOmniLights[104].position.w);
    fxo_cb_4[313] = float4(g_globalOmniLights[104].colour.x, g_globalOmniLights[104].colour.y, g_globalOmniLights[104].colour.z, g_globalOmniLights[104].colour.w);
    fxo_cb_4[314] = float4(g_globalOmniLights[104].lightmaskParams.x, g_globalOmniLights[104].lightmaskParams.y, g_globalOmniLights[104].lightmaskParams.z, g_globalOmniLights[104].lightmaskParams.w);
    fxo_cb_4[315] = float4(g_globalOmniLights[105].position.x, g_globalOmniLights[105].position.y, g_globalOmniLights[105].position.z, g_globalOmniLights[105].position.w);
    fxo_cb_4[316] = float4(g_globalOmniLights[105].colour.x, g_globalOmniLights[105].colour.y, g_globalOmniLights[105].colour.z, g_globalOmniLights[105].colour.w);
    fxo_cb_4[317] = float4(g_globalOmniLights[105].lightmaskParams.x, g_globalOmniLights[105].lightmaskParams.y, g_globalOmniLights[105].lightmaskParams.z, g_globalOmniLights[105].lightmaskParams.w);
    fxo_cb_4[318] = float4(g_globalOmniLights[106].position.x, g_globalOmniLights[106].position.y, g_globalOmniLights[106].position.z, g_globalOmniLights[106].position.w);
    fxo_cb_4[319] = float4(g_globalOmniLights[106].colour.x, g_globalOmniLights[106].colour.y, g_globalOmniLights[106].colour.z, g_globalOmniLights[106].colour.w);
    fxo_cb_4[320] = float4(g_globalOmniLights[106].lightmaskParams.x, g_globalOmniLights[106].lightmaskParams.y, g_globalOmniLights[106].lightmaskParams.z, g_globalOmniLights[106].lightmaskParams.w);
    fxo_cb_4[321] = float4(g_globalOmniLights[107].position.x, g_globalOmniLights[107].position.y, g_globalOmniLights[107].position.z, g_globalOmniLights[107].position.w);
    fxo_cb_4[322] = float4(g_globalOmniLights[107].colour.x, g_globalOmniLights[107].colour.y, g_globalOmniLights[107].colour.z, g_globalOmniLights[107].colour.w);
    fxo_cb_4[323] = float4(g_globalOmniLights[107].lightmaskParams.x, g_globalOmniLights[107].lightmaskParams.y, g_globalOmniLights[107].lightmaskParams.z, g_globalOmniLights[107].lightmaskParams.w);
    fxo_cb_4[324] = float4(g_globalOmniLights[108].position.x, g_globalOmniLights[108].position.y, g_globalOmniLights[108].position.z, g_globalOmniLights[108].position.w);
    fxo_cb_4[325] = float4(g_globalOmniLights[108].colour.x, g_globalOmniLights[108].colour.y, g_globalOmniLights[108].colour.z, g_globalOmniLights[108].colour.w);
    fxo_cb_4[326] = float4(g_globalOmniLights[108].lightmaskParams.x, g_globalOmniLights[108].lightmaskParams.y, g_globalOmniLights[108].lightmaskParams.z, g_globalOmniLights[108].lightmaskParams.w);
    fxo_cb_4[327] = float4(g_globalOmniLights[109].position.x, g_globalOmniLights[109].position.y, g_globalOmniLights[109].position.z, g_globalOmniLights[109].position.w);
    fxo_cb_4[328] = float4(g_globalOmniLights[109].colour.x, g_globalOmniLights[109].colour.y, g_globalOmniLights[109].colour.z, g_globalOmniLights[109].colour.w);
    fxo_cb_4[329] = float4(g_globalOmniLights[109].lightmaskParams.x, g_globalOmniLights[109].lightmaskParams.y, g_globalOmniLights[109].lightmaskParams.z, g_globalOmniLights[109].lightmaskParams.w);
    fxo_cb_4[330] = float4(g_globalOmniLights[110].position.x, g_globalOmniLights[110].position.y, g_globalOmniLights[110].position.z, g_globalOmniLights[110].position.w);
    fxo_cb_4[331] = float4(g_globalOmniLights[110].colour.x, g_globalOmniLights[110].colour.y, g_globalOmniLights[110].colour.z, g_globalOmniLights[110].colour.w);
    fxo_cb_4[332] = float4(g_globalOmniLights[110].lightmaskParams.x, g_globalOmniLights[110].lightmaskParams.y, g_globalOmniLights[110].lightmaskParams.z, g_globalOmniLights[110].lightmaskParams.w);
    fxo_cb_4[333] = float4(g_globalOmniLights[111].position.x, g_globalOmniLights[111].position.y, g_globalOmniLights[111].position.z, g_globalOmniLights[111].position.w);
    fxo_cb_4[334] = float4(g_globalOmniLights[111].colour.x, g_globalOmniLights[111].colour.y, g_globalOmniLights[111].colour.z, g_globalOmniLights[111].colour.w);
    fxo_cb_4[335] = float4(g_globalOmniLights[111].lightmaskParams.x, g_globalOmniLights[111].lightmaskParams.y, g_globalOmniLights[111].lightmaskParams.z, g_globalOmniLights[111].lightmaskParams.w);
    fxo_cb_4[336] = float4(g_globalOmniLights[112].position.x, g_globalOmniLights[112].position.y, g_globalOmniLights[112].position.z, g_globalOmniLights[112].position.w);
    fxo_cb_4[337] = float4(g_globalOmniLights[112].colour.x, g_globalOmniLights[112].colour.y, g_globalOmniLights[112].colour.z, g_globalOmniLights[112].colour.w);
    fxo_cb_4[338] = float4(g_globalOmniLights[112].lightmaskParams.x, g_globalOmniLights[112].lightmaskParams.y, g_globalOmniLights[112].lightmaskParams.z, g_globalOmniLights[112].lightmaskParams.w);
    fxo_cb_4[339] = float4(g_globalOmniLights[113].position.x, g_globalOmniLights[113].position.y, g_globalOmniLights[113].position.z, g_globalOmniLights[113].position.w);
    fxo_cb_4[340] = float4(g_globalOmniLights[113].colour.x, g_globalOmniLights[113].colour.y, g_globalOmniLights[113].colour.z, g_globalOmniLights[113].colour.w);
    fxo_cb_4[341] = float4(g_globalOmniLights[113].lightmaskParams.x, g_globalOmniLights[113].lightmaskParams.y, g_globalOmniLights[113].lightmaskParams.z, g_globalOmniLights[113].lightmaskParams.w);
    fxo_cb_4[342] = float4(g_globalOmniLights[114].position.x, g_globalOmniLights[114].position.y, g_globalOmniLights[114].position.z, g_globalOmniLights[114].position.w);
    fxo_cb_4[343] = float4(g_globalOmniLights[114].colour.x, g_globalOmniLights[114].colour.y, g_globalOmniLights[114].colour.z, g_globalOmniLights[114].colour.w);
    fxo_cb_4[344] = float4(g_globalOmniLights[114].lightmaskParams.x, g_globalOmniLights[114].lightmaskParams.y, g_globalOmniLights[114].lightmaskParams.z, g_globalOmniLights[114].lightmaskParams.w);
    fxo_cb_4[345] = float4(g_globalOmniLights[115].position.x, g_globalOmniLights[115].position.y, g_globalOmniLights[115].position.z, g_globalOmniLights[115].position.w);
    fxo_cb_4[346] = float4(g_globalOmniLights[115].colour.x, g_globalOmniLights[115].colour.y, g_globalOmniLights[115].colour.z, g_globalOmniLights[115].colour.w);
    fxo_cb_4[347] = float4(g_globalOmniLights[115].lightmaskParams.x, g_globalOmniLights[115].lightmaskParams.y, g_globalOmniLights[115].lightmaskParams.z, g_globalOmniLights[115].lightmaskParams.w);
    fxo_cb_4[348] = float4(g_globalOmniLights[116].position.x, g_globalOmniLights[116].position.y, g_globalOmniLights[116].position.z, g_globalOmniLights[116].position.w);
    fxo_cb_4[349] = float4(g_globalOmniLights[116].colour.x, g_globalOmniLights[116].colour.y, g_globalOmniLights[116].colour.z, g_globalOmniLights[116].colour.w);
    fxo_cb_4[350] = float4(g_globalOmniLights[116].lightmaskParams.x, g_globalOmniLights[116].lightmaskParams.y, g_globalOmniLights[116].lightmaskParams.z, g_globalOmniLights[116].lightmaskParams.w);
    fxo_cb_4[351] = float4(g_globalOmniLights[117].position.x, g_globalOmniLights[117].position.y, g_globalOmniLights[117].position.z, g_globalOmniLights[117].position.w);
    fxo_cb_4[352] = float4(g_globalOmniLights[117].colour.x, g_globalOmniLights[117].colour.y, g_globalOmniLights[117].colour.z, g_globalOmniLights[117].colour.w);
    fxo_cb_4[353] = float4(g_globalOmniLights[117].lightmaskParams.x, g_globalOmniLights[117].lightmaskParams.y, g_globalOmniLights[117].lightmaskParams.z, g_globalOmniLights[117].lightmaskParams.w);
    fxo_cb_4[354] = float4(g_globalOmniLights[118].position.x, g_globalOmniLights[118].position.y, g_globalOmniLights[118].position.z, g_globalOmniLights[118].position.w);
    fxo_cb_4[355] = float4(g_globalOmniLights[118].colour.x, g_globalOmniLights[118].colour.y, g_globalOmniLights[118].colour.z, g_globalOmniLights[118].colour.w);
    fxo_cb_4[356] = float4(g_globalOmniLights[118].lightmaskParams.x, g_globalOmniLights[118].lightmaskParams.y, g_globalOmniLights[118].lightmaskParams.z, g_globalOmniLights[118].lightmaskParams.w);
    fxo_cb_4[357] = float4(g_globalOmniLights[119].position.x, g_globalOmniLights[119].position.y, g_globalOmniLights[119].position.z, g_globalOmniLights[119].position.w);
    fxo_cb_4[358] = float4(g_globalOmniLights[119].colour.x, g_globalOmniLights[119].colour.y, g_globalOmniLights[119].colour.z, g_globalOmniLights[119].colour.w);
    fxo_cb_4[359] = float4(g_globalOmniLights[119].lightmaskParams.x, g_globalOmniLights[119].lightmaskParams.y, g_globalOmniLights[119].lightmaskParams.z, g_globalOmniLights[119].lightmaskParams.w);
    fxo_cb_4[360] = float4(g_globalOmniLights[120].position.x, g_globalOmniLights[120].position.y, g_globalOmniLights[120].position.z, g_globalOmniLights[120].position.w);
    fxo_cb_4[361] = float4(g_globalOmniLights[120].colour.x, g_globalOmniLights[120].colour.y, g_globalOmniLights[120].colour.z, g_globalOmniLights[120].colour.w);
    fxo_cb_4[362] = float4(g_globalOmniLights[120].lightmaskParams.x, g_globalOmniLights[120].lightmaskParams.y, g_globalOmniLights[120].lightmaskParams.z, g_globalOmniLights[120].lightmaskParams.w);
    fxo_cb_4[363] = float4(g_globalOmniLights[121].position.x, g_globalOmniLights[121].position.y, g_globalOmniLights[121].position.z, g_globalOmniLights[121].position.w);
    fxo_cb_4[364] = float4(g_globalOmniLights[121].colour.x, g_globalOmniLights[121].colour.y, g_globalOmniLights[121].colour.z, g_globalOmniLights[121].colour.w);
    fxo_cb_4[365] = float4(g_globalOmniLights[121].lightmaskParams.x, g_globalOmniLights[121].lightmaskParams.y, g_globalOmniLights[121].lightmaskParams.z, g_globalOmniLights[121].lightmaskParams.w);
    fxo_cb_4[366] = float4(g_globalOmniLights[122].position.x, g_globalOmniLights[122].position.y, g_globalOmniLights[122].position.z, g_globalOmniLights[122].position.w);
    fxo_cb_4[367] = float4(g_globalOmniLights[122].colour.x, g_globalOmniLights[122].colour.y, g_globalOmniLights[122].colour.z, g_globalOmniLights[122].colour.w);
    fxo_cb_4[368] = float4(g_globalOmniLights[122].lightmaskParams.x, g_globalOmniLights[122].lightmaskParams.y, g_globalOmniLights[122].lightmaskParams.z, g_globalOmniLights[122].lightmaskParams.w);
    fxo_cb_4[369] = float4(g_globalOmniLights[123].position.x, g_globalOmniLights[123].position.y, g_globalOmniLights[123].position.z, g_globalOmniLights[123].position.w);
    fxo_cb_4[370] = float4(g_globalOmniLights[123].colour.x, g_globalOmniLights[123].colour.y, g_globalOmniLights[123].colour.z, g_globalOmniLights[123].colour.w);
    fxo_cb_4[371] = float4(g_globalOmniLights[123].lightmaskParams.x, g_globalOmniLights[123].lightmaskParams.y, g_globalOmniLights[123].lightmaskParams.z, g_globalOmniLights[123].lightmaskParams.w);
    fxo_cb_4[372] = float4(g_globalOmniLights[124].position.x, g_globalOmniLights[124].position.y, g_globalOmniLights[124].position.z, g_globalOmniLights[124].position.w);
    fxo_cb_4[373] = float4(g_globalOmniLights[124].colour.x, g_globalOmniLights[124].colour.y, g_globalOmniLights[124].colour.z, g_globalOmniLights[124].colour.w);
    fxo_cb_4[374] = float4(g_globalOmniLights[124].lightmaskParams.x, g_globalOmniLights[124].lightmaskParams.y, g_globalOmniLights[124].lightmaskParams.z, g_globalOmniLights[124].lightmaskParams.w);
    fxo_cb_4[375] = float4(g_globalOmniLights[125].position.x, g_globalOmniLights[125].position.y, g_globalOmniLights[125].position.z, g_globalOmniLights[125].position.w);
    fxo_cb_4[376] = float4(g_globalOmniLights[125].colour.x, g_globalOmniLights[125].colour.y, g_globalOmniLights[125].colour.z, g_globalOmniLights[125].colour.w);
    fxo_cb_4[377] = float4(g_globalOmniLights[125].lightmaskParams.x, g_globalOmniLights[125].lightmaskParams.y, g_globalOmniLights[125].lightmaskParams.z, g_globalOmniLights[125].lightmaskParams.w);
    fxo_cb_4[378] = float4(g_globalOmniLights[126].position.x, g_globalOmniLights[126].position.y, g_globalOmniLights[126].position.z, g_globalOmniLights[126].position.w);
    fxo_cb_4[379] = float4(g_globalOmniLights[126].colour.x, g_globalOmniLights[126].colour.y, g_globalOmniLights[126].colour.z, g_globalOmniLights[126].colour.w);
    fxo_cb_4[380] = float4(g_globalOmniLights[126].lightmaskParams.x, g_globalOmniLights[126].lightmaskParams.y, g_globalOmniLights[126].lightmaskParams.z, g_globalOmniLights[126].lightmaskParams.w);
    fxo_cb_4[381] = float4(g_globalOmniLights[127].position.x, g_globalOmniLights[127].position.y, g_globalOmniLights[127].position.z, g_globalOmniLights[127].position.w);
    fxo_cb_4[382] = float4(g_globalOmniLights[127].colour.x, g_globalOmniLights[127].colour.y, g_globalOmniLights[127].colour.z, g_globalOmniLights[127].colour.w);
    fxo_cb_4[383] = float4(g_globalOmniLights[127].lightmaskParams.x, g_globalOmniLights[127].lightmaskParams.y, g_globalOmniLights[127].lightmaskParams.z, g_globalOmniLights[127].lightmaskParams.w);
    fxo_cb_4[384] = float4(g_globalSpotLights[0].position.x, g_globalSpotLights[0].position.y, g_globalSpotLights[0].position.z, g_globalSpotLights[0].position.w);
    fxo_cb_4[385] = float4(g_globalSpotLights[0].colour.x, g_globalSpotLights[0].colour.y, g_globalSpotLights[0].colour.z, g_globalSpotLights[0].colour.w);
    fxo_cb_4[386] = float4(g_globalSpotLights[0].attenuation.x, g_globalSpotLights[0].attenuation.y, g_globalSpotLights[0].attenuation.z, g_globalSpotLights[0].attenuation.w);
    fxo_cb_4[387] = float4(g_globalSpotLights[0].orientation.x, g_globalSpotLights[0].orientation.y, g_globalSpotLights[0].orientation.z, g_globalSpotLights[0].orientation.w);
    fxo_cb_4[388] = float4(g_globalSpotLights[0].lightmaskParams.x, g_globalSpotLights[0].lightmaskParams.y, g_globalSpotLights[0].lightmaskParams.z, g_globalSpotLights[0].lightmaskParams.w);
    fxo_cb_4[389] = float4(g_globalSpotLights[1].position.x, g_globalSpotLights[1].position.y, g_globalSpotLights[1].position.z, g_globalSpotLights[1].position.w);
    fxo_cb_4[390] = float4(g_globalSpotLights[1].colour.x, g_globalSpotLights[1].colour.y, g_globalSpotLights[1].colour.z, g_globalSpotLights[1].colour.w);
    fxo_cb_4[391] = float4(g_globalSpotLights[1].attenuation.x, g_globalSpotLights[1].attenuation.y, g_globalSpotLights[1].attenuation.z, g_globalSpotLights[1].attenuation.w);
    fxo_cb_4[392] = float4(g_globalSpotLights[1].orientation.x, g_globalSpotLights[1].orientation.y, g_globalSpotLights[1].orientation.z, g_globalSpotLights[1].orientation.w);
    fxo_cb_4[393] = float4(g_globalSpotLights[1].lightmaskParams.x, g_globalSpotLights[1].lightmaskParams.y, g_globalSpotLights[1].lightmaskParams.z, g_globalSpotLights[1].lightmaskParams.w);
    fxo_cb_4[394] = float4(g_globalSpotLights[2].position.x, g_globalSpotLights[2].position.y, g_globalSpotLights[2].position.z, g_globalSpotLights[2].position.w);
    fxo_cb_4[395] = float4(g_globalSpotLights[2].colour.x, g_globalSpotLights[2].colour.y, g_globalSpotLights[2].colour.z, g_globalSpotLights[2].colour.w);
    fxo_cb_4[396] = float4(g_globalSpotLights[2].attenuation.x, g_globalSpotLights[2].attenuation.y, g_globalSpotLights[2].attenuation.z, g_globalSpotLights[2].attenuation.w);
    fxo_cb_4[397] = float4(g_globalSpotLights[2].orientation.x, g_globalSpotLights[2].orientation.y, g_globalSpotLights[2].orientation.z, g_globalSpotLights[2].orientation.w);
    fxo_cb_4[398] = float4(g_globalSpotLights[2].lightmaskParams.x, g_globalSpotLights[2].lightmaskParams.y, g_globalSpotLights[2].lightmaskParams.z, g_globalSpotLights[2].lightmaskParams.w);
    fxo_cb_4[399] = float4(g_globalSpotLights[3].position.x, g_globalSpotLights[3].position.y, g_globalSpotLights[3].position.z, g_globalSpotLights[3].position.w);
    fxo_cb_4[400] = float4(g_globalSpotLights[3].colour.x, g_globalSpotLights[3].colour.y, g_globalSpotLights[3].colour.z, g_globalSpotLights[3].colour.w);
    fxo_cb_4[401] = float4(g_globalSpotLights[3].attenuation.x, g_globalSpotLights[3].attenuation.y, g_globalSpotLights[3].attenuation.z, g_globalSpotLights[3].attenuation.w);
    fxo_cb_4[402] = float4(g_globalSpotLights[3].orientation.x, g_globalSpotLights[3].orientation.y, g_globalSpotLights[3].orientation.z, g_globalSpotLights[3].orientation.w);
    fxo_cb_4[403] = float4(g_globalSpotLights[3].lightmaskParams.x, g_globalSpotLights[3].lightmaskParams.y, g_globalSpotLights[3].lightmaskParams.z, g_globalSpotLights[3].lightmaskParams.w);
    fxo_cb_4[404] = float4(g_globalSpotLights[4].position.x, g_globalSpotLights[4].position.y, g_globalSpotLights[4].position.z, g_globalSpotLights[4].position.w);
    fxo_cb_4[405] = float4(g_globalSpotLights[4].colour.x, g_globalSpotLights[4].colour.y, g_globalSpotLights[4].colour.z, g_globalSpotLights[4].colour.w);
    fxo_cb_4[406] = float4(g_globalSpotLights[4].attenuation.x, g_globalSpotLights[4].attenuation.y, g_globalSpotLights[4].attenuation.z, g_globalSpotLights[4].attenuation.w);
    fxo_cb_4[407] = float4(g_globalSpotLights[4].orientation.x, g_globalSpotLights[4].orientation.y, g_globalSpotLights[4].orientation.z, g_globalSpotLights[4].orientation.w);
    fxo_cb_4[408] = float4(g_globalSpotLights[4].lightmaskParams.x, g_globalSpotLights[4].lightmaskParams.y, g_globalSpotLights[4].lightmaskParams.z, g_globalSpotLights[4].lightmaskParams.w);
    fxo_cb_4[409] = float4(g_globalSpotLights[5].position.x, g_globalSpotLights[5].position.y, g_globalSpotLights[5].position.z, g_globalSpotLights[5].position.w);
    fxo_cb_4[410] = float4(g_globalSpotLights[5].colour.x, g_globalSpotLights[5].colour.y, g_globalSpotLights[5].colour.z, g_globalSpotLights[5].colour.w);
    fxo_cb_4[411] = float4(g_globalSpotLights[5].attenuation.x, g_globalSpotLights[5].attenuation.y, g_globalSpotLights[5].attenuation.z, g_globalSpotLights[5].attenuation.w);
    fxo_cb_4[412] = float4(g_globalSpotLights[5].orientation.x, g_globalSpotLights[5].orientation.y, g_globalSpotLights[5].orientation.z, g_globalSpotLights[5].orientation.w);
    fxo_cb_4[413] = float4(g_globalSpotLights[5].lightmaskParams.x, g_globalSpotLights[5].lightmaskParams.y, g_globalSpotLights[5].lightmaskParams.z, g_globalSpotLights[5].lightmaskParams.w);
    fxo_cb_4[414] = float4(g_globalSpotLights[6].position.x, g_globalSpotLights[6].position.y, g_globalSpotLights[6].position.z, g_globalSpotLights[6].position.w);
    fxo_cb_4[415] = float4(g_globalSpotLights[6].colour.x, g_globalSpotLights[6].colour.y, g_globalSpotLights[6].colour.z, g_globalSpotLights[6].colour.w);
    fxo_cb_4[416] = float4(g_globalSpotLights[6].attenuation.x, g_globalSpotLights[6].attenuation.y, g_globalSpotLights[6].attenuation.z, g_globalSpotLights[6].attenuation.w);
    fxo_cb_4[417] = float4(g_globalSpotLights[6].orientation.x, g_globalSpotLights[6].orientation.y, g_globalSpotLights[6].orientation.z, g_globalSpotLights[6].orientation.w);
    fxo_cb_4[418] = float4(g_globalSpotLights[6].lightmaskParams.x, g_globalSpotLights[6].lightmaskParams.y, g_globalSpotLights[6].lightmaskParams.z, g_globalSpotLights[6].lightmaskParams.w);
    fxo_cb_4[419] = float4(g_globalSpotLights[7].position.x, g_globalSpotLights[7].position.y, g_globalSpotLights[7].position.z, g_globalSpotLights[7].position.w);
    fxo_cb_4[420] = float4(g_globalSpotLights[7].colour.x, g_globalSpotLights[7].colour.y, g_globalSpotLights[7].colour.z, g_globalSpotLights[7].colour.w);
    fxo_cb_4[421] = float4(g_globalSpotLights[7].attenuation.x, g_globalSpotLights[7].attenuation.y, g_globalSpotLights[7].attenuation.z, g_globalSpotLights[7].attenuation.w);
    fxo_cb_4[422] = float4(g_globalSpotLights[7].orientation.x, g_globalSpotLights[7].orientation.y, g_globalSpotLights[7].orientation.z, g_globalSpotLights[7].orientation.w);
    fxo_cb_4[423] = float4(g_globalSpotLights[7].lightmaskParams.x, g_globalSpotLights[7].lightmaskParams.y, g_globalSpotLights[7].lightmaskParams.z, g_globalSpotLights[7].lightmaskParams.w);
    fxo_cb_4[424] = float4(g_globalSpotLights[8].position.x, g_globalSpotLights[8].position.y, g_globalSpotLights[8].position.z, g_globalSpotLights[8].position.w);
    fxo_cb_4[425] = float4(g_globalSpotLights[8].colour.x, g_globalSpotLights[8].colour.y, g_globalSpotLights[8].colour.z, g_globalSpotLights[8].colour.w);
    fxo_cb_4[426] = float4(g_globalSpotLights[8].attenuation.x, g_globalSpotLights[8].attenuation.y, g_globalSpotLights[8].attenuation.z, g_globalSpotLights[8].attenuation.w);
    fxo_cb_4[427] = float4(g_globalSpotLights[8].orientation.x, g_globalSpotLights[8].orientation.y, g_globalSpotLights[8].orientation.z, g_globalSpotLights[8].orientation.w);
    fxo_cb_4[428] = float4(g_globalSpotLights[8].lightmaskParams.x, g_globalSpotLights[8].lightmaskParams.y, g_globalSpotLights[8].lightmaskParams.z, g_globalSpotLights[8].lightmaskParams.w);
    fxo_cb_4[429] = float4(g_globalSpotLights[9].position.x, g_globalSpotLights[9].position.y, g_globalSpotLights[9].position.z, g_globalSpotLights[9].position.w);
    fxo_cb_4[430] = float4(g_globalSpotLights[9].colour.x, g_globalSpotLights[9].colour.y, g_globalSpotLights[9].colour.z, g_globalSpotLights[9].colour.w);
    fxo_cb_4[431] = float4(g_globalSpotLights[9].attenuation.x, g_globalSpotLights[9].attenuation.y, g_globalSpotLights[9].attenuation.z, g_globalSpotLights[9].attenuation.w);
    fxo_cb_4[432] = float4(g_globalSpotLights[9].orientation.x, g_globalSpotLights[9].orientation.y, g_globalSpotLights[9].orientation.z, g_globalSpotLights[9].orientation.w);
    fxo_cb_4[433] = float4(g_globalSpotLights[9].lightmaskParams.x, g_globalSpotLights[9].lightmaskParams.y, g_globalSpotLights[9].lightmaskParams.z, g_globalSpotLights[9].lightmaskParams.w);
    fxo_cb_4[434] = float4(g_globalSpotLights[10].position.x, g_globalSpotLights[10].position.y, g_globalSpotLights[10].position.z, g_globalSpotLights[10].position.w);
    fxo_cb_4[435] = float4(g_globalSpotLights[10].colour.x, g_globalSpotLights[10].colour.y, g_globalSpotLights[10].colour.z, g_globalSpotLights[10].colour.w);
    fxo_cb_4[436] = float4(g_globalSpotLights[10].attenuation.x, g_globalSpotLights[10].attenuation.y, g_globalSpotLights[10].attenuation.z, g_globalSpotLights[10].attenuation.w);
    fxo_cb_4[437] = float4(g_globalSpotLights[10].orientation.x, g_globalSpotLights[10].orientation.y, g_globalSpotLights[10].orientation.z, g_globalSpotLights[10].orientation.w);
    fxo_cb_4[438] = float4(g_globalSpotLights[10].lightmaskParams.x, g_globalSpotLights[10].lightmaskParams.y, g_globalSpotLights[10].lightmaskParams.z, g_globalSpotLights[10].lightmaskParams.w);
    fxo_cb_4[439] = float4(g_globalSpotLights[11].position.x, g_globalSpotLights[11].position.y, g_globalSpotLights[11].position.z, g_globalSpotLights[11].position.w);
    fxo_cb_4[440] = float4(g_globalSpotLights[11].colour.x, g_globalSpotLights[11].colour.y, g_globalSpotLights[11].colour.z, g_globalSpotLights[11].colour.w);
    fxo_cb_4[441] = float4(g_globalSpotLights[11].attenuation.x, g_globalSpotLights[11].attenuation.y, g_globalSpotLights[11].attenuation.z, g_globalSpotLights[11].attenuation.w);
    fxo_cb_4[442] = float4(g_globalSpotLights[11].orientation.x, g_globalSpotLights[11].orientation.y, g_globalSpotLights[11].orientation.z, g_globalSpotLights[11].orientation.w);
    fxo_cb_4[443] = float4(g_globalSpotLights[11].lightmaskParams.x, g_globalSpotLights[11].lightmaskParams.y, g_globalSpotLights[11].lightmaskParams.z, g_globalSpotLights[11].lightmaskParams.w);
    fxo_cb_4[444] = float4(g_globalSpotLights[12].position.x, g_globalSpotLights[12].position.y, g_globalSpotLights[12].position.z, g_globalSpotLights[12].position.w);
    fxo_cb_4[445] = float4(g_globalSpotLights[12].colour.x, g_globalSpotLights[12].colour.y, g_globalSpotLights[12].colour.z, g_globalSpotLights[12].colour.w);
    fxo_cb_4[446] = float4(g_globalSpotLights[12].attenuation.x, g_globalSpotLights[12].attenuation.y, g_globalSpotLights[12].attenuation.z, g_globalSpotLights[12].attenuation.w);
    fxo_cb_4[447] = float4(g_globalSpotLights[12].orientation.x, g_globalSpotLights[12].orientation.y, g_globalSpotLights[12].orientation.z, g_globalSpotLights[12].orientation.w);
    fxo_cb_4[448] = float4(g_globalSpotLights[12].lightmaskParams.x, g_globalSpotLights[12].lightmaskParams.y, g_globalSpotLights[12].lightmaskParams.z, g_globalSpotLights[12].lightmaskParams.w);
    fxo_cb_4[449] = float4(g_globalSpotLights[13].position.x, g_globalSpotLights[13].position.y, g_globalSpotLights[13].position.z, g_globalSpotLights[13].position.w);
    fxo_cb_4[450] = float4(g_globalSpotLights[13].colour.x, g_globalSpotLights[13].colour.y, g_globalSpotLights[13].colour.z, g_globalSpotLights[13].colour.w);
    fxo_cb_4[451] = float4(g_globalSpotLights[13].attenuation.x, g_globalSpotLights[13].attenuation.y, g_globalSpotLights[13].attenuation.z, g_globalSpotLights[13].attenuation.w);
    fxo_cb_4[452] = float4(g_globalSpotLights[13].orientation.x, g_globalSpotLights[13].orientation.y, g_globalSpotLights[13].orientation.z, g_globalSpotLights[13].orientation.w);
    fxo_cb_4[453] = float4(g_globalSpotLights[13].lightmaskParams.x, g_globalSpotLights[13].lightmaskParams.y, g_globalSpotLights[13].lightmaskParams.z, g_globalSpotLights[13].lightmaskParams.w);
    fxo_cb_4[454] = float4(g_globalSpotLights[14].position.x, g_globalSpotLights[14].position.y, g_globalSpotLights[14].position.z, g_globalSpotLights[14].position.w);
    fxo_cb_4[455] = float4(g_globalSpotLights[14].colour.x, g_globalSpotLights[14].colour.y, g_globalSpotLights[14].colour.z, g_globalSpotLights[14].colour.w);
    fxo_cb_4[456] = float4(g_globalSpotLights[14].attenuation.x, g_globalSpotLights[14].attenuation.y, g_globalSpotLights[14].attenuation.z, g_globalSpotLights[14].attenuation.w);
    fxo_cb_4[457] = float4(g_globalSpotLights[14].orientation.x, g_globalSpotLights[14].orientation.y, g_globalSpotLights[14].orientation.z, g_globalSpotLights[14].orientation.w);
    fxo_cb_4[458] = float4(g_globalSpotLights[14].lightmaskParams.x, g_globalSpotLights[14].lightmaskParams.y, g_globalSpotLights[14].lightmaskParams.z, g_globalSpotLights[14].lightmaskParams.w);
    fxo_cb_4[459] = float4(g_globalSpotLights[15].position.x, g_globalSpotLights[15].position.y, g_globalSpotLights[15].position.z, g_globalSpotLights[15].position.w);
    fxo_cb_4[460] = float4(g_globalSpotLights[15].colour.x, g_globalSpotLights[15].colour.y, g_globalSpotLights[15].colour.z, g_globalSpotLights[15].colour.w);
    fxo_cb_4[461] = float4(g_globalSpotLights[15].attenuation.x, g_globalSpotLights[15].attenuation.y, g_globalSpotLights[15].attenuation.z, g_globalSpotLights[15].attenuation.w);
    fxo_cb_4[462] = float4(g_globalSpotLights[15].orientation.x, g_globalSpotLights[15].orientation.y, g_globalSpotLights[15].orientation.z, g_globalSpotLights[15].orientation.w);
    fxo_cb_4[463] = float4(g_globalSpotLights[15].lightmaskParams.x, g_globalSpotLights[15].lightmaskParams.y, g_globalSpotLights[15].lightmaskParams.z, g_globalSpotLights[15].lightmaskParams.w);
    fxo_cb_4[464] = float4(g_globalSpotLights[16].position.x, g_globalSpotLights[16].position.y, g_globalSpotLights[16].position.z, g_globalSpotLights[16].position.w);
    fxo_cb_4[465] = float4(g_globalSpotLights[16].colour.x, g_globalSpotLights[16].colour.y, g_globalSpotLights[16].colour.z, g_globalSpotLights[16].colour.w);
    fxo_cb_4[466] = float4(g_globalSpotLights[16].attenuation.x, g_globalSpotLights[16].attenuation.y, g_globalSpotLights[16].attenuation.z, g_globalSpotLights[16].attenuation.w);
    fxo_cb_4[467] = float4(g_globalSpotLights[16].orientation.x, g_globalSpotLights[16].orientation.y, g_globalSpotLights[16].orientation.z, g_globalSpotLights[16].orientation.w);
    fxo_cb_4[468] = float4(g_globalSpotLights[16].lightmaskParams.x, g_globalSpotLights[16].lightmaskParams.y, g_globalSpotLights[16].lightmaskParams.z, g_globalSpotLights[16].lightmaskParams.w);
    fxo_cb_4[469] = float4(g_globalSpotLights[17].position.x, g_globalSpotLights[17].position.y, g_globalSpotLights[17].position.z, g_globalSpotLights[17].position.w);
    fxo_cb_4[470] = float4(g_globalSpotLights[17].colour.x, g_globalSpotLights[17].colour.y, g_globalSpotLights[17].colour.z, g_globalSpotLights[17].colour.w);
    fxo_cb_4[471] = float4(g_globalSpotLights[17].attenuation.x, g_globalSpotLights[17].attenuation.y, g_globalSpotLights[17].attenuation.z, g_globalSpotLights[17].attenuation.w);
    fxo_cb_4[472] = float4(g_globalSpotLights[17].orientation.x, g_globalSpotLights[17].orientation.y, g_globalSpotLights[17].orientation.z, g_globalSpotLights[17].orientation.w);
    fxo_cb_4[473] = float4(g_globalSpotLights[17].lightmaskParams.x, g_globalSpotLights[17].lightmaskParams.y, g_globalSpotLights[17].lightmaskParams.z, g_globalSpotLights[17].lightmaskParams.w);
    fxo_cb_4[474] = float4(g_globalSpotLights[18].position.x, g_globalSpotLights[18].position.y, g_globalSpotLights[18].position.z, g_globalSpotLights[18].position.w);
    fxo_cb_4[475] = float4(g_globalSpotLights[18].colour.x, g_globalSpotLights[18].colour.y, g_globalSpotLights[18].colour.z, g_globalSpotLights[18].colour.w);
    fxo_cb_4[476] = float4(g_globalSpotLights[18].attenuation.x, g_globalSpotLights[18].attenuation.y, g_globalSpotLights[18].attenuation.z, g_globalSpotLights[18].attenuation.w);
    fxo_cb_4[477] = float4(g_globalSpotLights[18].orientation.x, g_globalSpotLights[18].orientation.y, g_globalSpotLights[18].orientation.z, g_globalSpotLights[18].orientation.w);
    fxo_cb_4[478] = float4(g_globalSpotLights[18].lightmaskParams.x, g_globalSpotLights[18].lightmaskParams.y, g_globalSpotLights[18].lightmaskParams.z, g_globalSpotLights[18].lightmaskParams.w);
    fxo_cb_4[479] = float4(g_globalSpotLights[19].position.x, g_globalSpotLights[19].position.y, g_globalSpotLights[19].position.z, g_globalSpotLights[19].position.w);
    fxo_cb_4[480] = float4(g_globalSpotLights[19].colour.x, g_globalSpotLights[19].colour.y, g_globalSpotLights[19].colour.z, g_globalSpotLights[19].colour.w);
    fxo_cb_4[481] = float4(g_globalSpotLights[19].attenuation.x, g_globalSpotLights[19].attenuation.y, g_globalSpotLights[19].attenuation.z, g_globalSpotLights[19].attenuation.w);
    fxo_cb_4[482] = float4(g_globalSpotLights[19].orientation.x, g_globalSpotLights[19].orientation.y, g_globalSpotLights[19].orientation.z, g_globalSpotLights[19].orientation.w);
    fxo_cb_4[483] = float4(g_globalSpotLights[19].lightmaskParams.x, g_globalSpotLights[19].lightmaskParams.y, g_globalSpotLights[19].lightmaskParams.z, g_globalSpotLights[19].lightmaskParams.w);
    fxo_cb_4[484] = float4(g_globalSpotLights[20].position.x, g_globalSpotLights[20].position.y, g_globalSpotLights[20].position.z, g_globalSpotLights[20].position.w);
    fxo_cb_4[485] = float4(g_globalSpotLights[20].colour.x, g_globalSpotLights[20].colour.y, g_globalSpotLights[20].colour.z, g_globalSpotLights[20].colour.w);
    fxo_cb_4[486] = float4(g_globalSpotLights[20].attenuation.x, g_globalSpotLights[20].attenuation.y, g_globalSpotLights[20].attenuation.z, g_globalSpotLights[20].attenuation.w);
    fxo_cb_4[487] = float4(g_globalSpotLights[20].orientation.x, g_globalSpotLights[20].orientation.y, g_globalSpotLights[20].orientation.z, g_globalSpotLights[20].orientation.w);
    fxo_cb_4[488] = float4(g_globalSpotLights[20].lightmaskParams.x, g_globalSpotLights[20].lightmaskParams.y, g_globalSpotLights[20].lightmaskParams.z, g_globalSpotLights[20].lightmaskParams.w);
    fxo_cb_4[489] = float4(g_globalSpotLights[21].position.x, g_globalSpotLights[21].position.y, g_globalSpotLights[21].position.z, g_globalSpotLights[21].position.w);
    fxo_cb_4[490] = float4(g_globalSpotLights[21].colour.x, g_globalSpotLights[21].colour.y, g_globalSpotLights[21].colour.z, g_globalSpotLights[21].colour.w);
    fxo_cb_4[491] = float4(g_globalSpotLights[21].attenuation.x, g_globalSpotLights[21].attenuation.y, g_globalSpotLights[21].attenuation.z, g_globalSpotLights[21].attenuation.w);
    fxo_cb_4[492] = float4(g_globalSpotLights[21].orientation.x, g_globalSpotLights[21].orientation.y, g_globalSpotLights[21].orientation.z, g_globalSpotLights[21].orientation.w);
    fxo_cb_4[493] = float4(g_globalSpotLights[21].lightmaskParams.x, g_globalSpotLights[21].lightmaskParams.y, g_globalSpotLights[21].lightmaskParams.z, g_globalSpotLights[21].lightmaskParams.w);
    fxo_cb_4[494] = float4(g_globalSpotLights[22].position.x, g_globalSpotLights[22].position.y, g_globalSpotLights[22].position.z, g_globalSpotLights[22].position.w);
    fxo_cb_4[495] = float4(g_globalSpotLights[22].colour.x, g_globalSpotLights[22].colour.y, g_globalSpotLights[22].colour.z, g_globalSpotLights[22].colour.w);
    fxo_cb_4[496] = float4(g_globalSpotLights[22].attenuation.x, g_globalSpotLights[22].attenuation.y, g_globalSpotLights[22].attenuation.z, g_globalSpotLights[22].attenuation.w);
    fxo_cb_4[497] = float4(g_globalSpotLights[22].orientation.x, g_globalSpotLights[22].orientation.y, g_globalSpotLights[22].orientation.z, g_globalSpotLights[22].orientation.w);
    fxo_cb_4[498] = float4(g_globalSpotLights[22].lightmaskParams.x, g_globalSpotLights[22].lightmaskParams.y, g_globalSpotLights[22].lightmaskParams.z, g_globalSpotLights[22].lightmaskParams.w);
    fxo_cb_4[499] = float4(g_globalSpotLights[23].position.x, g_globalSpotLights[23].position.y, g_globalSpotLights[23].position.z, g_globalSpotLights[23].position.w);
    fxo_cb_4[500] = float4(g_globalSpotLights[23].colour.x, g_globalSpotLights[23].colour.y, g_globalSpotLights[23].colour.z, g_globalSpotLights[23].colour.w);
    fxo_cb_4[501] = float4(g_globalSpotLights[23].attenuation.x, g_globalSpotLights[23].attenuation.y, g_globalSpotLights[23].attenuation.z, g_globalSpotLights[23].attenuation.w);
    fxo_cb_4[502] = float4(g_globalSpotLights[23].orientation.x, g_globalSpotLights[23].orientation.y, g_globalSpotLights[23].orientation.z, g_globalSpotLights[23].orientation.w);
    fxo_cb_4[503] = float4(g_globalSpotLights[23].lightmaskParams.x, g_globalSpotLights[23].lightmaskParams.y, g_globalSpotLights[23].lightmaskParams.z, g_globalSpotLights[23].lightmaskParams.w);
    fxo_cb_4[504] = float4(g_globalSpotLights[24].position.x, g_globalSpotLights[24].position.y, g_globalSpotLights[24].position.z, g_globalSpotLights[24].position.w);
    fxo_cb_4[505] = float4(g_globalSpotLights[24].colour.x, g_globalSpotLights[24].colour.y, g_globalSpotLights[24].colour.z, g_globalSpotLights[24].colour.w);
    fxo_cb_4[506] = float4(g_globalSpotLights[24].attenuation.x, g_globalSpotLights[24].attenuation.y, g_globalSpotLights[24].attenuation.z, g_globalSpotLights[24].attenuation.w);
    fxo_cb_4[507] = float4(g_globalSpotLights[24].orientation.x, g_globalSpotLights[24].orientation.y, g_globalSpotLights[24].orientation.z, g_globalSpotLights[24].orientation.w);
    fxo_cb_4[508] = float4(g_globalSpotLights[24].lightmaskParams.x, g_globalSpotLights[24].lightmaskParams.y, g_globalSpotLights[24].lightmaskParams.z, g_globalSpotLights[24].lightmaskParams.w);
    fxo_cb_4[509] = float4(g_globalSpotLights[25].position.x, g_globalSpotLights[25].position.y, g_globalSpotLights[25].position.z, g_globalSpotLights[25].position.w);
    fxo_cb_4[510] = float4(g_globalSpotLights[25].colour.x, g_globalSpotLights[25].colour.y, g_globalSpotLights[25].colour.z, g_globalSpotLights[25].colour.w);
    fxo_cb_4[511] = float4(g_globalSpotLights[25].attenuation.x, g_globalSpotLights[25].attenuation.y, g_globalSpotLights[25].attenuation.z, g_globalSpotLights[25].attenuation.w);
    fxo_cb_4[512] = float4(g_globalSpotLights[25].orientation.x, g_globalSpotLights[25].orientation.y, g_globalSpotLights[25].orientation.z, g_globalSpotLights[25].orientation.w);
    fxo_cb_4[513] = float4(g_globalSpotLights[25].lightmaskParams.x, g_globalSpotLights[25].lightmaskParams.y, g_globalSpotLights[25].lightmaskParams.z, g_globalSpotLights[25].lightmaskParams.w);
    fxo_cb_4[514] = float4(g_globalSpotLights[26].position.x, g_globalSpotLights[26].position.y, g_globalSpotLights[26].position.z, g_globalSpotLights[26].position.w);
    fxo_cb_4[515] = float4(g_globalSpotLights[26].colour.x, g_globalSpotLights[26].colour.y, g_globalSpotLights[26].colour.z, g_globalSpotLights[26].colour.w);
    fxo_cb_4[516] = float4(g_globalSpotLights[26].attenuation.x, g_globalSpotLights[26].attenuation.y, g_globalSpotLights[26].attenuation.z, g_globalSpotLights[26].attenuation.w);
    fxo_cb_4[517] = float4(g_globalSpotLights[26].orientation.x, g_globalSpotLights[26].orientation.y, g_globalSpotLights[26].orientation.z, g_globalSpotLights[26].orientation.w);
    fxo_cb_4[518] = float4(g_globalSpotLights[26].lightmaskParams.x, g_globalSpotLights[26].lightmaskParams.y, g_globalSpotLights[26].lightmaskParams.z, g_globalSpotLights[26].lightmaskParams.w);
    fxo_cb_4[519] = float4(g_globalSpotLights[27].position.x, g_globalSpotLights[27].position.y, g_globalSpotLights[27].position.z, g_globalSpotLights[27].position.w);
    fxo_cb_4[520] = float4(g_globalSpotLights[27].colour.x, g_globalSpotLights[27].colour.y, g_globalSpotLights[27].colour.z, g_globalSpotLights[27].colour.w);
    fxo_cb_4[521] = float4(g_globalSpotLights[27].attenuation.x, g_globalSpotLights[27].attenuation.y, g_globalSpotLights[27].attenuation.z, g_globalSpotLights[27].attenuation.w);
    fxo_cb_4[522] = float4(g_globalSpotLights[27].orientation.x, g_globalSpotLights[27].orientation.y, g_globalSpotLights[27].orientation.z, g_globalSpotLights[27].orientation.w);
    fxo_cb_4[523] = float4(g_globalSpotLights[27].lightmaskParams.x, g_globalSpotLights[27].lightmaskParams.y, g_globalSpotLights[27].lightmaskParams.z, g_globalSpotLights[27].lightmaskParams.w);
    fxo_cb_4[524] = float4(g_globalSpotLights[28].position.x, g_globalSpotLights[28].position.y, g_globalSpotLights[28].position.z, g_globalSpotLights[28].position.w);
    fxo_cb_4[525] = float4(g_globalSpotLights[28].colour.x, g_globalSpotLights[28].colour.y, g_globalSpotLights[28].colour.z, g_globalSpotLights[28].colour.w);
    fxo_cb_4[526] = float4(g_globalSpotLights[28].attenuation.x, g_globalSpotLights[28].attenuation.y, g_globalSpotLights[28].attenuation.z, g_globalSpotLights[28].attenuation.w);
    fxo_cb_4[527] = float4(g_globalSpotLights[28].orientation.x, g_globalSpotLights[28].orientation.y, g_globalSpotLights[28].orientation.z, g_globalSpotLights[28].orientation.w);
    fxo_cb_4[528] = float4(g_globalSpotLights[28].lightmaskParams.x, g_globalSpotLights[28].lightmaskParams.y, g_globalSpotLights[28].lightmaskParams.z, g_globalSpotLights[28].lightmaskParams.w);
    fxo_cb_4[529] = float4(g_globalSpotLights[29].position.x, g_globalSpotLights[29].position.y, g_globalSpotLights[29].position.z, g_globalSpotLights[29].position.w);
    fxo_cb_4[530] = float4(g_globalSpotLights[29].colour.x, g_globalSpotLights[29].colour.y, g_globalSpotLights[29].colour.z, g_globalSpotLights[29].colour.w);
    fxo_cb_4[531] = float4(g_globalSpotLights[29].attenuation.x, g_globalSpotLights[29].attenuation.y, g_globalSpotLights[29].attenuation.z, g_globalSpotLights[29].attenuation.w);
    fxo_cb_4[532] = float4(g_globalSpotLights[29].orientation.x, g_globalSpotLights[29].orientation.y, g_globalSpotLights[29].orientation.z, g_globalSpotLights[29].orientation.w);
    fxo_cb_4[533] = float4(g_globalSpotLights[29].lightmaskParams.x, g_globalSpotLights[29].lightmaskParams.y, g_globalSpotLights[29].lightmaskParams.z, g_globalSpotLights[29].lightmaskParams.w);
    fxo_cb_4[534] = float4(g_globalSpotLights[30].position.x, g_globalSpotLights[30].position.y, g_globalSpotLights[30].position.z, g_globalSpotLights[30].position.w);
    fxo_cb_4[535] = float4(g_globalSpotLights[30].colour.x, g_globalSpotLights[30].colour.y, g_globalSpotLights[30].colour.z, g_globalSpotLights[30].colour.w);
    fxo_cb_4[536] = float4(g_globalSpotLights[30].attenuation.x, g_globalSpotLights[30].attenuation.y, g_globalSpotLights[30].attenuation.z, g_globalSpotLights[30].attenuation.w);
    fxo_cb_4[537] = float4(g_globalSpotLights[30].orientation.x, g_globalSpotLights[30].orientation.y, g_globalSpotLights[30].orientation.z, g_globalSpotLights[30].orientation.w);
    fxo_cb_4[538] = float4(g_globalSpotLights[30].lightmaskParams.x, g_globalSpotLights[30].lightmaskParams.y, g_globalSpotLights[30].lightmaskParams.z, g_globalSpotLights[30].lightmaskParams.w);
    fxo_cb_4[539] = float4(g_globalSpotLights[31].position.x, g_globalSpotLights[31].position.y, g_globalSpotLights[31].position.z, g_globalSpotLights[31].position.w);
    fxo_cb_4[540] = float4(g_globalSpotLights[31].colour.x, g_globalSpotLights[31].colour.y, g_globalSpotLights[31].colour.z, g_globalSpotLights[31].colour.w);
    fxo_cb_4[541] = float4(g_globalSpotLights[31].attenuation.x, g_globalSpotLights[31].attenuation.y, g_globalSpotLights[31].attenuation.z, g_globalSpotLights[31].attenuation.w);
    fxo_cb_4[542] = float4(g_globalSpotLights[31].orientation.x, g_globalSpotLights[31].orientation.y, g_globalSpotLights[31].orientation.z, g_globalSpotLights[31].orientation.w);
    fxo_cb_4[543] = float4(g_globalSpotLights[31].lightmaskParams.x, g_globalSpotLights[31].lightmaskParams.y, g_globalSpotLights[31].lightmaskParams.z, g_globalSpotLights[31].lightmaskParams.w);
    fxo_cb_4[544] = float4(g_globalSpotLights[32].position.x, g_globalSpotLights[32].position.y, g_globalSpotLights[32].position.z, g_globalSpotLights[32].position.w);
    fxo_cb_4[545] = float4(g_globalSpotLights[32].colour.x, g_globalSpotLights[32].colour.y, g_globalSpotLights[32].colour.z, g_globalSpotLights[32].colour.w);
    fxo_cb_4[546] = float4(g_globalSpotLights[32].attenuation.x, g_globalSpotLights[32].attenuation.y, g_globalSpotLights[32].attenuation.z, g_globalSpotLights[32].attenuation.w);
    fxo_cb_4[547] = float4(g_globalSpotLights[32].orientation.x, g_globalSpotLights[32].orientation.y, g_globalSpotLights[32].orientation.z, g_globalSpotLights[32].orientation.w);
    fxo_cb_4[548] = float4(g_globalSpotLights[32].lightmaskParams.x, g_globalSpotLights[32].lightmaskParams.y, g_globalSpotLights[32].lightmaskParams.z, g_globalSpotLights[32].lightmaskParams.w);
    fxo_cb_4[549] = float4(g_globalSpotLights[33].position.x, g_globalSpotLights[33].position.y, g_globalSpotLights[33].position.z, g_globalSpotLights[33].position.w);
    fxo_cb_4[550] = float4(g_globalSpotLights[33].colour.x, g_globalSpotLights[33].colour.y, g_globalSpotLights[33].colour.z, g_globalSpotLights[33].colour.w);
    fxo_cb_4[551] = float4(g_globalSpotLights[33].attenuation.x, g_globalSpotLights[33].attenuation.y, g_globalSpotLights[33].attenuation.z, g_globalSpotLights[33].attenuation.w);
    fxo_cb_4[552] = float4(g_globalSpotLights[33].orientation.x, g_globalSpotLights[33].orientation.y, g_globalSpotLights[33].orientation.z, g_globalSpotLights[33].orientation.w);
    fxo_cb_4[553] = float4(g_globalSpotLights[33].lightmaskParams.x, g_globalSpotLights[33].lightmaskParams.y, g_globalSpotLights[33].lightmaskParams.z, g_globalSpotLights[33].lightmaskParams.w);
    fxo_cb_4[554] = float4(g_globalSpotLights[34].position.x, g_globalSpotLights[34].position.y, g_globalSpotLights[34].position.z, g_globalSpotLights[34].position.w);
    fxo_cb_4[555] = float4(g_globalSpotLights[34].colour.x, g_globalSpotLights[34].colour.y, g_globalSpotLights[34].colour.z, g_globalSpotLights[34].colour.w);
    fxo_cb_4[556] = float4(g_globalSpotLights[34].attenuation.x, g_globalSpotLights[34].attenuation.y, g_globalSpotLights[34].attenuation.z, g_globalSpotLights[34].attenuation.w);
    fxo_cb_4[557] = float4(g_globalSpotLights[34].orientation.x, g_globalSpotLights[34].orientation.y, g_globalSpotLights[34].orientation.z, g_globalSpotLights[34].orientation.w);
    fxo_cb_4[558] = float4(g_globalSpotLights[34].lightmaskParams.x, g_globalSpotLights[34].lightmaskParams.y, g_globalSpotLights[34].lightmaskParams.z, g_globalSpotLights[34].lightmaskParams.w);
    fxo_cb_4[559] = float4(g_globalSpotLights[35].position.x, g_globalSpotLights[35].position.y, g_globalSpotLights[35].position.z, g_globalSpotLights[35].position.w);
    fxo_cb_4[560] = float4(g_globalSpotLights[35].colour.x, g_globalSpotLights[35].colour.y, g_globalSpotLights[35].colour.z, g_globalSpotLights[35].colour.w);
    fxo_cb_4[561] = float4(g_globalSpotLights[35].attenuation.x, g_globalSpotLights[35].attenuation.y, g_globalSpotLights[35].attenuation.z, g_globalSpotLights[35].attenuation.w);
    fxo_cb_4[562] = float4(g_globalSpotLights[35].orientation.x, g_globalSpotLights[35].orientation.y, g_globalSpotLights[35].orientation.z, g_globalSpotLights[35].orientation.w);
    fxo_cb_4[563] = float4(g_globalSpotLights[35].lightmaskParams.x, g_globalSpotLights[35].lightmaskParams.y, g_globalSpotLights[35].lightmaskParams.z, g_globalSpotLights[35].lightmaskParams.w);
    fxo_cb_4[564] = float4(g_globalSpotLights[36].position.x, g_globalSpotLights[36].position.y, g_globalSpotLights[36].position.z, g_globalSpotLights[36].position.w);
    fxo_cb_4[565] = float4(g_globalSpotLights[36].colour.x, g_globalSpotLights[36].colour.y, g_globalSpotLights[36].colour.z, g_globalSpotLights[36].colour.w);
    fxo_cb_4[566] = float4(g_globalSpotLights[36].attenuation.x, g_globalSpotLights[36].attenuation.y, g_globalSpotLights[36].attenuation.z, g_globalSpotLights[36].attenuation.w);
    fxo_cb_4[567] = float4(g_globalSpotLights[36].orientation.x, g_globalSpotLights[36].orientation.y, g_globalSpotLights[36].orientation.z, g_globalSpotLights[36].orientation.w);
    fxo_cb_4[568] = float4(g_globalSpotLights[36].lightmaskParams.x, g_globalSpotLights[36].lightmaskParams.y, g_globalSpotLights[36].lightmaskParams.z, g_globalSpotLights[36].lightmaskParams.w);
    fxo_cb_4[569] = float4(g_globalSpotLights[37].position.x, g_globalSpotLights[37].position.y, g_globalSpotLights[37].position.z, g_globalSpotLights[37].position.w);
    fxo_cb_4[570] = float4(g_globalSpotLights[37].colour.x, g_globalSpotLights[37].colour.y, g_globalSpotLights[37].colour.z, g_globalSpotLights[37].colour.w);
    fxo_cb_4[571] = float4(g_globalSpotLights[37].attenuation.x, g_globalSpotLights[37].attenuation.y, g_globalSpotLights[37].attenuation.z, g_globalSpotLights[37].attenuation.w);
    fxo_cb_4[572] = float4(g_globalSpotLights[37].orientation.x, g_globalSpotLights[37].orientation.y, g_globalSpotLights[37].orientation.z, g_globalSpotLights[37].orientation.w);
    fxo_cb_4[573] = float4(g_globalSpotLights[37].lightmaskParams.x, g_globalSpotLights[37].lightmaskParams.y, g_globalSpotLights[37].lightmaskParams.z, g_globalSpotLights[37].lightmaskParams.w);
    fxo_cb_4[574] = float4(g_globalSpotLights[38].position.x, g_globalSpotLights[38].position.y, g_globalSpotLights[38].position.z, g_globalSpotLights[38].position.w);
    fxo_cb_4[575] = float4(g_globalSpotLights[38].colour.x, g_globalSpotLights[38].colour.y, g_globalSpotLights[38].colour.z, g_globalSpotLights[38].colour.w);
    fxo_cb_4[576] = float4(g_globalSpotLights[38].attenuation.x, g_globalSpotLights[38].attenuation.y, g_globalSpotLights[38].attenuation.z, g_globalSpotLights[38].attenuation.w);
    fxo_cb_4[577] = float4(g_globalSpotLights[38].orientation.x, g_globalSpotLights[38].orientation.y, g_globalSpotLights[38].orientation.z, g_globalSpotLights[38].orientation.w);
    fxo_cb_4[578] = float4(g_globalSpotLights[38].lightmaskParams.x, g_globalSpotLights[38].lightmaskParams.y, g_globalSpotLights[38].lightmaskParams.z, g_globalSpotLights[38].lightmaskParams.w);
    fxo_cb_4[579] = float4(g_globalSpotLights[39].position.x, g_globalSpotLights[39].position.y, g_globalSpotLights[39].position.z, g_globalSpotLights[39].position.w);
    fxo_cb_4[580] = float4(g_globalSpotLights[39].colour.x, g_globalSpotLights[39].colour.y, g_globalSpotLights[39].colour.z, g_globalSpotLights[39].colour.w);
    fxo_cb_4[581] = float4(g_globalSpotLights[39].attenuation.x, g_globalSpotLights[39].attenuation.y, g_globalSpotLights[39].attenuation.z, g_globalSpotLights[39].attenuation.w);
    fxo_cb_4[582] = float4(g_globalSpotLights[39].orientation.x, g_globalSpotLights[39].orientation.y, g_globalSpotLights[39].orientation.z, g_globalSpotLights[39].orientation.w);
    fxo_cb_4[583] = float4(g_globalSpotLights[39].lightmaskParams.x, g_globalSpotLights[39].lightmaskParams.y, g_globalSpotLights[39].lightmaskParams.z, g_globalSpotLights[39].lightmaskParams.w);
    fxo_cb_4[584] = float4(g_globalSpotLights[40].position.x, g_globalSpotLights[40].position.y, g_globalSpotLights[40].position.z, g_globalSpotLights[40].position.w);
    fxo_cb_4[585] = float4(g_globalSpotLights[40].colour.x, g_globalSpotLights[40].colour.y, g_globalSpotLights[40].colour.z, g_globalSpotLights[40].colour.w);
    fxo_cb_4[586] = float4(g_globalSpotLights[40].attenuation.x, g_globalSpotLights[40].attenuation.y, g_globalSpotLights[40].attenuation.z, g_globalSpotLights[40].attenuation.w);
    fxo_cb_4[587] = float4(g_globalSpotLights[40].orientation.x, g_globalSpotLights[40].orientation.y, g_globalSpotLights[40].orientation.z, g_globalSpotLights[40].orientation.w);
    fxo_cb_4[588] = float4(g_globalSpotLights[40].lightmaskParams.x, g_globalSpotLights[40].lightmaskParams.y, g_globalSpotLights[40].lightmaskParams.z, g_globalSpotLights[40].lightmaskParams.w);
    fxo_cb_4[589] = float4(g_globalSpotLights[41].position.x, g_globalSpotLights[41].position.y, g_globalSpotLights[41].position.z, g_globalSpotLights[41].position.w);
    fxo_cb_4[590] = float4(g_globalSpotLights[41].colour.x, g_globalSpotLights[41].colour.y, g_globalSpotLights[41].colour.z, g_globalSpotLights[41].colour.w);
    fxo_cb_4[591] = float4(g_globalSpotLights[41].attenuation.x, g_globalSpotLights[41].attenuation.y, g_globalSpotLights[41].attenuation.z, g_globalSpotLights[41].attenuation.w);
    fxo_cb_4[592] = float4(g_globalSpotLights[41].orientation.x, g_globalSpotLights[41].orientation.y, g_globalSpotLights[41].orientation.z, g_globalSpotLights[41].orientation.w);
    fxo_cb_4[593] = float4(g_globalSpotLights[41].lightmaskParams.x, g_globalSpotLights[41].lightmaskParams.y, g_globalSpotLights[41].lightmaskParams.z, g_globalSpotLights[41].lightmaskParams.w);
    fxo_cb_4[594] = float4(g_globalSpotLights[42].position.x, g_globalSpotLights[42].position.y, g_globalSpotLights[42].position.z, g_globalSpotLights[42].position.w);
    fxo_cb_4[595] = float4(g_globalSpotLights[42].colour.x, g_globalSpotLights[42].colour.y, g_globalSpotLights[42].colour.z, g_globalSpotLights[42].colour.w);
    fxo_cb_4[596] = float4(g_globalSpotLights[42].attenuation.x, g_globalSpotLights[42].attenuation.y, g_globalSpotLights[42].attenuation.z, g_globalSpotLights[42].attenuation.w);
    fxo_cb_4[597] = float4(g_globalSpotLights[42].orientation.x, g_globalSpotLights[42].orientation.y, g_globalSpotLights[42].orientation.z, g_globalSpotLights[42].orientation.w);
    fxo_cb_4[598] = float4(g_globalSpotLights[42].lightmaskParams.x, g_globalSpotLights[42].lightmaskParams.y, g_globalSpotLights[42].lightmaskParams.z, g_globalSpotLights[42].lightmaskParams.w);
    fxo_cb_4[599] = float4(g_globalSpotLights[43].position.x, g_globalSpotLights[43].position.y, g_globalSpotLights[43].position.z, g_globalSpotLights[43].position.w);
    fxo_cb_4[600] = float4(g_globalSpotLights[43].colour.x, g_globalSpotLights[43].colour.y, g_globalSpotLights[43].colour.z, g_globalSpotLights[43].colour.w);
    fxo_cb_4[601] = float4(g_globalSpotLights[43].attenuation.x, g_globalSpotLights[43].attenuation.y, g_globalSpotLights[43].attenuation.z, g_globalSpotLights[43].attenuation.w);
    fxo_cb_4[602] = float4(g_globalSpotLights[43].orientation.x, g_globalSpotLights[43].orientation.y, g_globalSpotLights[43].orientation.z, g_globalSpotLights[43].orientation.w);
    fxo_cb_4[603] = float4(g_globalSpotLights[43].lightmaskParams.x, g_globalSpotLights[43].lightmaskParams.y, g_globalSpotLights[43].lightmaskParams.z, g_globalSpotLights[43].lightmaskParams.w);
    fxo_cb_4[604] = float4(g_globalSpotLights[44].position.x, g_globalSpotLights[44].position.y, g_globalSpotLights[44].position.z, g_globalSpotLights[44].position.w);
    fxo_cb_4[605] = float4(g_globalSpotLights[44].colour.x, g_globalSpotLights[44].colour.y, g_globalSpotLights[44].colour.z, g_globalSpotLights[44].colour.w);
    fxo_cb_4[606] = float4(g_globalSpotLights[44].attenuation.x, g_globalSpotLights[44].attenuation.y, g_globalSpotLights[44].attenuation.z, g_globalSpotLights[44].attenuation.w);
    fxo_cb_4[607] = float4(g_globalSpotLights[44].orientation.x, g_globalSpotLights[44].orientation.y, g_globalSpotLights[44].orientation.z, g_globalSpotLights[44].orientation.w);
    fxo_cb_4[608] = float4(g_globalSpotLights[44].lightmaskParams.x, g_globalSpotLights[44].lightmaskParams.y, g_globalSpotLights[44].lightmaskParams.z, g_globalSpotLights[44].lightmaskParams.w);
    fxo_cb_4[609] = float4(g_globalSpotLights[45].position.x, g_globalSpotLights[45].position.y, g_globalSpotLights[45].position.z, g_globalSpotLights[45].position.w);
    fxo_cb_4[610] = float4(g_globalSpotLights[45].colour.x, g_globalSpotLights[45].colour.y, g_globalSpotLights[45].colour.z, g_globalSpotLights[45].colour.w);
    fxo_cb_4[611] = float4(g_globalSpotLights[45].attenuation.x, g_globalSpotLights[45].attenuation.y, g_globalSpotLights[45].attenuation.z, g_globalSpotLights[45].attenuation.w);
    fxo_cb_4[612] = float4(g_globalSpotLights[45].orientation.x, g_globalSpotLights[45].orientation.y, g_globalSpotLights[45].orientation.z, g_globalSpotLights[45].orientation.w);
    fxo_cb_4[613] = float4(g_globalSpotLights[45].lightmaskParams.x, g_globalSpotLights[45].lightmaskParams.y, g_globalSpotLights[45].lightmaskParams.z, g_globalSpotLights[45].lightmaskParams.w);
    fxo_cb_4[614] = float4(g_globalSpotLights[46].position.x, g_globalSpotLights[46].position.y, g_globalSpotLights[46].position.z, g_globalSpotLights[46].position.w);
    fxo_cb_4[615] = float4(g_globalSpotLights[46].colour.x, g_globalSpotLights[46].colour.y, g_globalSpotLights[46].colour.z, g_globalSpotLights[46].colour.w);
    fxo_cb_4[616] = float4(g_globalSpotLights[46].attenuation.x, g_globalSpotLights[46].attenuation.y, g_globalSpotLights[46].attenuation.z, g_globalSpotLights[46].attenuation.w);
    fxo_cb_4[617] = float4(g_globalSpotLights[46].orientation.x, g_globalSpotLights[46].orientation.y, g_globalSpotLights[46].orientation.z, g_globalSpotLights[46].orientation.w);
    fxo_cb_4[618] = float4(g_globalSpotLights[46].lightmaskParams.x, g_globalSpotLights[46].lightmaskParams.y, g_globalSpotLights[46].lightmaskParams.z, g_globalSpotLights[46].lightmaskParams.w);
    fxo_cb_4[619] = float4(g_globalSpotLights[47].position.x, g_globalSpotLights[47].position.y, g_globalSpotLights[47].position.z, g_globalSpotLights[47].position.w);
    fxo_cb_4[620] = float4(g_globalSpotLights[47].colour.x, g_globalSpotLights[47].colour.y, g_globalSpotLights[47].colour.z, g_globalSpotLights[47].colour.w);
    fxo_cb_4[621] = float4(g_globalSpotLights[47].attenuation.x, g_globalSpotLights[47].attenuation.y, g_globalSpotLights[47].attenuation.z, g_globalSpotLights[47].attenuation.w);
    fxo_cb_4[622] = float4(g_globalSpotLights[47].orientation.x, g_globalSpotLights[47].orientation.y, g_globalSpotLights[47].orientation.z, g_globalSpotLights[47].orientation.w);
    fxo_cb_4[623] = float4(g_globalSpotLights[47].lightmaskParams.x, g_globalSpotLights[47].lightmaskParams.y, g_globalSpotLights[47].lightmaskParams.z, g_globalSpotLights[47].lightmaskParams.w);
    fxo_cb_4[624] = float4(g_globalSpotLights[48].position.x, g_globalSpotLights[48].position.y, g_globalSpotLights[48].position.z, g_globalSpotLights[48].position.w);
    fxo_cb_4[625] = float4(g_globalSpotLights[48].colour.x, g_globalSpotLights[48].colour.y, g_globalSpotLights[48].colour.z, g_globalSpotLights[48].colour.w);
    fxo_cb_4[626] = float4(g_globalSpotLights[48].attenuation.x, g_globalSpotLights[48].attenuation.y, g_globalSpotLights[48].attenuation.z, g_globalSpotLights[48].attenuation.w);
    fxo_cb_4[627] = float4(g_globalSpotLights[48].orientation.x, g_globalSpotLights[48].orientation.y, g_globalSpotLights[48].orientation.z, g_globalSpotLights[48].orientation.w);
    fxo_cb_4[628] = float4(g_globalSpotLights[48].lightmaskParams.x, g_globalSpotLights[48].lightmaskParams.y, g_globalSpotLights[48].lightmaskParams.z, g_globalSpotLights[48].lightmaskParams.w);
    fxo_cb_4[629] = float4(g_globalSpotLights[49].position.x, g_globalSpotLights[49].position.y, g_globalSpotLights[49].position.z, g_globalSpotLights[49].position.w);
    fxo_cb_4[630] = float4(g_globalSpotLights[49].colour.x, g_globalSpotLights[49].colour.y, g_globalSpotLights[49].colour.z, g_globalSpotLights[49].colour.w);
    fxo_cb_4[631] = float4(g_globalSpotLights[49].attenuation.x, g_globalSpotLights[49].attenuation.y, g_globalSpotLights[49].attenuation.z, g_globalSpotLights[49].attenuation.w);
    fxo_cb_4[632] = float4(g_globalSpotLights[49].orientation.x, g_globalSpotLights[49].orientation.y, g_globalSpotLights[49].orientation.z, g_globalSpotLights[49].orientation.w);
    fxo_cb_4[633] = float4(g_globalSpotLights[49].lightmaskParams.x, g_globalSpotLights[49].lightmaskParams.y, g_globalSpotLights[49].lightmaskParams.z, g_globalSpotLights[49].lightmaskParams.w);
    fxo_cb_4[634] = float4(g_globalSpotLights[50].position.x, g_globalSpotLights[50].position.y, g_globalSpotLights[50].position.z, g_globalSpotLights[50].position.w);
    fxo_cb_4[635] = float4(g_globalSpotLights[50].colour.x, g_globalSpotLights[50].colour.y, g_globalSpotLights[50].colour.z, g_globalSpotLights[50].colour.w);
    fxo_cb_4[636] = float4(g_globalSpotLights[50].attenuation.x, g_globalSpotLights[50].attenuation.y, g_globalSpotLights[50].attenuation.z, g_globalSpotLights[50].attenuation.w);
    fxo_cb_4[637] = float4(g_globalSpotLights[50].orientation.x, g_globalSpotLights[50].orientation.y, g_globalSpotLights[50].orientation.z, g_globalSpotLights[50].orientation.w);
    fxo_cb_4[638] = float4(g_globalSpotLights[50].lightmaskParams.x, g_globalSpotLights[50].lightmaskParams.y, g_globalSpotLights[50].lightmaskParams.z, g_globalSpotLights[50].lightmaskParams.w);
    fxo_cb_4[639] = float4(g_globalSpotLights[51].position.x, g_globalSpotLights[51].position.y, g_globalSpotLights[51].position.z, g_globalSpotLights[51].position.w);
    fxo_cb_4[640] = float4(g_globalSpotLights[51].colour.x, g_globalSpotLights[51].colour.y, g_globalSpotLights[51].colour.z, g_globalSpotLights[51].colour.w);
    fxo_cb_4[641] = float4(g_globalSpotLights[51].attenuation.x, g_globalSpotLights[51].attenuation.y, g_globalSpotLights[51].attenuation.z, g_globalSpotLights[51].attenuation.w);
    fxo_cb_4[642] = float4(g_globalSpotLights[51].orientation.x, g_globalSpotLights[51].orientation.y, g_globalSpotLights[51].orientation.z, g_globalSpotLights[51].orientation.w);
    fxo_cb_4[643] = float4(g_globalSpotLights[51].lightmaskParams.x, g_globalSpotLights[51].lightmaskParams.y, g_globalSpotLights[51].lightmaskParams.z, g_globalSpotLights[51].lightmaskParams.w);
    fxo_cb_4[644] = float4(g_globalSpotLights[52].position.x, g_globalSpotLights[52].position.y, g_globalSpotLights[52].position.z, g_globalSpotLights[52].position.w);
    fxo_cb_4[645] = float4(g_globalSpotLights[52].colour.x, g_globalSpotLights[52].colour.y, g_globalSpotLights[52].colour.z, g_globalSpotLights[52].colour.w);
    fxo_cb_4[646] = float4(g_globalSpotLights[52].attenuation.x, g_globalSpotLights[52].attenuation.y, g_globalSpotLights[52].attenuation.z, g_globalSpotLights[52].attenuation.w);
    fxo_cb_4[647] = float4(g_globalSpotLights[52].orientation.x, g_globalSpotLights[52].orientation.y, g_globalSpotLights[52].orientation.z, g_globalSpotLights[52].orientation.w);
    fxo_cb_4[648] = float4(g_globalSpotLights[52].lightmaskParams.x, g_globalSpotLights[52].lightmaskParams.y, g_globalSpotLights[52].lightmaskParams.z, g_globalSpotLights[52].lightmaskParams.w);
    fxo_cb_4[649] = float4(g_globalSpotLights[53].position.x, g_globalSpotLights[53].position.y, g_globalSpotLights[53].position.z, g_globalSpotLights[53].position.w);
    fxo_cb_4[650] = float4(g_globalSpotLights[53].colour.x, g_globalSpotLights[53].colour.y, g_globalSpotLights[53].colour.z, g_globalSpotLights[53].colour.w);
    fxo_cb_4[651] = float4(g_globalSpotLights[53].attenuation.x, g_globalSpotLights[53].attenuation.y, g_globalSpotLights[53].attenuation.z, g_globalSpotLights[53].attenuation.w);
    fxo_cb_4[652] = float4(g_globalSpotLights[53].orientation.x, g_globalSpotLights[53].orientation.y, g_globalSpotLights[53].orientation.z, g_globalSpotLights[53].orientation.w);
    fxo_cb_4[653] = float4(g_globalSpotLights[53].lightmaskParams.x, g_globalSpotLights[53].lightmaskParams.y, g_globalSpotLights[53].lightmaskParams.z, g_globalSpotLights[53].lightmaskParams.w);
    fxo_cb_4[654] = float4(g_globalSpotLights[54].position.x, g_globalSpotLights[54].position.y, g_globalSpotLights[54].position.z, g_globalSpotLights[54].position.w);
    fxo_cb_4[655] = float4(g_globalSpotLights[54].colour.x, g_globalSpotLights[54].colour.y, g_globalSpotLights[54].colour.z, g_globalSpotLights[54].colour.w);
    fxo_cb_4[656] = float4(g_globalSpotLights[54].attenuation.x, g_globalSpotLights[54].attenuation.y, g_globalSpotLights[54].attenuation.z, g_globalSpotLights[54].attenuation.w);
    fxo_cb_4[657] = float4(g_globalSpotLights[54].orientation.x, g_globalSpotLights[54].orientation.y, g_globalSpotLights[54].orientation.z, g_globalSpotLights[54].orientation.w);
    fxo_cb_4[658] = float4(g_globalSpotLights[54].lightmaskParams.x, g_globalSpotLights[54].lightmaskParams.y, g_globalSpotLights[54].lightmaskParams.z, g_globalSpotLights[54].lightmaskParams.w);
    fxo_cb_4[659] = float4(g_globalSpotLights[55].position.x, g_globalSpotLights[55].position.y, g_globalSpotLights[55].position.z, g_globalSpotLights[55].position.w);
    fxo_cb_4[660] = float4(g_globalSpotLights[55].colour.x, g_globalSpotLights[55].colour.y, g_globalSpotLights[55].colour.z, g_globalSpotLights[55].colour.w);
    fxo_cb_4[661] = float4(g_globalSpotLights[55].attenuation.x, g_globalSpotLights[55].attenuation.y, g_globalSpotLights[55].attenuation.z, g_globalSpotLights[55].attenuation.w);
    fxo_cb_4[662] = float4(g_globalSpotLights[55].orientation.x, g_globalSpotLights[55].orientation.y, g_globalSpotLights[55].orientation.z, g_globalSpotLights[55].orientation.w);
    fxo_cb_4[663] = float4(g_globalSpotLights[55].lightmaskParams.x, g_globalSpotLights[55].lightmaskParams.y, g_globalSpotLights[55].lightmaskParams.z, g_globalSpotLights[55].lightmaskParams.w);
    fxo_cb_4[664] = float4(g_globalSpotLights[56].position.x, g_globalSpotLights[56].position.y, g_globalSpotLights[56].position.z, g_globalSpotLights[56].position.w);
    fxo_cb_4[665] = float4(g_globalSpotLights[56].colour.x, g_globalSpotLights[56].colour.y, g_globalSpotLights[56].colour.z, g_globalSpotLights[56].colour.w);
    fxo_cb_4[666] = float4(g_globalSpotLights[56].attenuation.x, g_globalSpotLights[56].attenuation.y, g_globalSpotLights[56].attenuation.z, g_globalSpotLights[56].attenuation.w);
    fxo_cb_4[667] = float4(g_globalSpotLights[56].orientation.x, g_globalSpotLights[56].orientation.y, g_globalSpotLights[56].orientation.z, g_globalSpotLights[56].orientation.w);
    fxo_cb_4[668] = float4(g_globalSpotLights[56].lightmaskParams.x, g_globalSpotLights[56].lightmaskParams.y, g_globalSpotLights[56].lightmaskParams.z, g_globalSpotLights[56].lightmaskParams.w);
    fxo_cb_4[669] = float4(g_globalSpotLights[57].position.x, g_globalSpotLights[57].position.y, g_globalSpotLights[57].position.z, g_globalSpotLights[57].position.w);
    fxo_cb_4[670] = float4(g_globalSpotLights[57].colour.x, g_globalSpotLights[57].colour.y, g_globalSpotLights[57].colour.z, g_globalSpotLights[57].colour.w);
    fxo_cb_4[671] = float4(g_globalSpotLights[57].attenuation.x, g_globalSpotLights[57].attenuation.y, g_globalSpotLights[57].attenuation.z, g_globalSpotLights[57].attenuation.w);
    fxo_cb_4[672] = float4(g_globalSpotLights[57].orientation.x, g_globalSpotLights[57].orientation.y, g_globalSpotLights[57].orientation.z, g_globalSpotLights[57].orientation.w);
    fxo_cb_4[673] = float4(g_globalSpotLights[57].lightmaskParams.x, g_globalSpotLights[57].lightmaskParams.y, g_globalSpotLights[57].lightmaskParams.z, g_globalSpotLights[57].lightmaskParams.w);
    fxo_cb_4[674] = float4(g_globalSpotLights[58].position.x, g_globalSpotLights[58].position.y, g_globalSpotLights[58].position.z, g_globalSpotLights[58].position.w);
    fxo_cb_4[675] = float4(g_globalSpotLights[58].colour.x, g_globalSpotLights[58].colour.y, g_globalSpotLights[58].colour.z, g_globalSpotLights[58].colour.w);
    fxo_cb_4[676] = float4(g_globalSpotLights[58].attenuation.x, g_globalSpotLights[58].attenuation.y, g_globalSpotLights[58].attenuation.z, g_globalSpotLights[58].attenuation.w);
    fxo_cb_4[677] = float4(g_globalSpotLights[58].orientation.x, g_globalSpotLights[58].orientation.y, g_globalSpotLights[58].orientation.z, g_globalSpotLights[58].orientation.w);
    fxo_cb_4[678] = float4(g_globalSpotLights[58].lightmaskParams.x, g_globalSpotLights[58].lightmaskParams.y, g_globalSpotLights[58].lightmaskParams.z, g_globalSpotLights[58].lightmaskParams.w);
    fxo_cb_4[679] = float4(g_globalSpotLights[59].position.x, g_globalSpotLights[59].position.y, g_globalSpotLights[59].position.z, g_globalSpotLights[59].position.w);
    fxo_cb_4[680] = float4(g_globalSpotLights[59].colour.x, g_globalSpotLights[59].colour.y, g_globalSpotLights[59].colour.z, g_globalSpotLights[59].colour.w);
    fxo_cb_4[681] = float4(g_globalSpotLights[59].attenuation.x, g_globalSpotLights[59].attenuation.y, g_globalSpotLights[59].attenuation.z, g_globalSpotLights[59].attenuation.w);
    fxo_cb_4[682] = float4(g_globalSpotLights[59].orientation.x, g_globalSpotLights[59].orientation.y, g_globalSpotLights[59].orientation.z, g_globalSpotLights[59].orientation.w);
    fxo_cb_4[683] = float4(g_globalSpotLights[59].lightmaskParams.x, g_globalSpotLights[59].lightmaskParams.y, g_globalSpotLights[59].lightmaskParams.z, g_globalSpotLights[59].lightmaskParams.w);
    fxo_cb_4[684] = float4(g_globalSpotLights[60].position.x, g_globalSpotLights[60].position.y, g_globalSpotLights[60].position.z, g_globalSpotLights[60].position.w);
    fxo_cb_4[685] = float4(g_globalSpotLights[60].colour.x, g_globalSpotLights[60].colour.y, g_globalSpotLights[60].colour.z, g_globalSpotLights[60].colour.w);
    fxo_cb_4[686] = float4(g_globalSpotLights[60].attenuation.x, g_globalSpotLights[60].attenuation.y, g_globalSpotLights[60].attenuation.z, g_globalSpotLights[60].attenuation.w);
    fxo_cb_4[687] = float4(g_globalSpotLights[60].orientation.x, g_globalSpotLights[60].orientation.y, g_globalSpotLights[60].orientation.z, g_globalSpotLights[60].orientation.w);
    fxo_cb_4[688] = float4(g_globalSpotLights[60].lightmaskParams.x, g_globalSpotLights[60].lightmaskParams.y, g_globalSpotLights[60].lightmaskParams.z, g_globalSpotLights[60].lightmaskParams.w);
    fxo_cb_4[689] = float4(g_globalSpotLights[61].position.x, g_globalSpotLights[61].position.y, g_globalSpotLights[61].position.z, g_globalSpotLights[61].position.w);
    fxo_cb_4[690] = float4(g_globalSpotLights[61].colour.x, g_globalSpotLights[61].colour.y, g_globalSpotLights[61].colour.z, g_globalSpotLights[61].colour.w);
    fxo_cb_4[691] = float4(g_globalSpotLights[61].attenuation.x, g_globalSpotLights[61].attenuation.y, g_globalSpotLights[61].attenuation.z, g_globalSpotLights[61].attenuation.w);
    fxo_cb_4[692] = float4(g_globalSpotLights[61].orientation.x, g_globalSpotLights[61].orientation.y, g_globalSpotLights[61].orientation.z, g_globalSpotLights[61].orientation.w);
    fxo_cb_4[693] = float4(g_globalSpotLights[61].lightmaskParams.x, g_globalSpotLights[61].lightmaskParams.y, g_globalSpotLights[61].lightmaskParams.z, g_globalSpotLights[61].lightmaskParams.w);
    fxo_cb_4[694] = float4(g_globalSpotLights[62].position.x, g_globalSpotLights[62].position.y, g_globalSpotLights[62].position.z, g_globalSpotLights[62].position.w);
    fxo_cb_4[695] = float4(g_globalSpotLights[62].colour.x, g_globalSpotLights[62].colour.y, g_globalSpotLights[62].colour.z, g_globalSpotLights[62].colour.w);
    fxo_cb_4[696] = float4(g_globalSpotLights[62].attenuation.x, g_globalSpotLights[62].attenuation.y, g_globalSpotLights[62].attenuation.z, g_globalSpotLights[62].attenuation.w);
    fxo_cb_4[697] = float4(g_globalSpotLights[62].orientation.x, g_globalSpotLights[62].orientation.y, g_globalSpotLights[62].orientation.z, g_globalSpotLights[62].orientation.w);
    fxo_cb_4[698] = float4(g_globalSpotLights[62].lightmaskParams.x, g_globalSpotLights[62].lightmaskParams.y, g_globalSpotLights[62].lightmaskParams.z, g_globalSpotLights[62].lightmaskParams.w);
    fxo_cb_4[699] = float4(g_globalSpotLights[63].position.x, g_globalSpotLights[63].position.y, g_globalSpotLights[63].position.z, g_globalSpotLights[63].position.w);
    fxo_cb_4[700] = float4(g_globalSpotLights[63].colour.x, g_globalSpotLights[63].colour.y, g_globalSpotLights[63].colour.z, g_globalSpotLights[63].colour.w);
    fxo_cb_4[701] = float4(g_globalSpotLights[63].attenuation.x, g_globalSpotLights[63].attenuation.y, g_globalSpotLights[63].attenuation.z, g_globalSpotLights[63].attenuation.w);
    fxo_cb_4[702] = float4(g_globalSpotLights[63].orientation.x, g_globalSpotLights[63].orientation.y, g_globalSpotLights[63].orientation.z, g_globalSpotLights[63].orientation.w);
    fxo_cb_4[703] = float4(g_globalSpotLights[63].lightmaskParams.x, g_globalSpotLights[63].lightmaskParams.y, g_globalSpotLights[63].lightmaskParams.z, g_globalSpotLights[63].lightmaskParams.w);
    fxo_cb_4[704] = float4(g_globalSpotLights[64].position.x, g_globalSpotLights[64].position.y, g_globalSpotLights[64].position.z, g_globalSpotLights[64].position.w);
    fxo_cb_4[705] = float4(g_globalSpotLights[64].colour.x, g_globalSpotLights[64].colour.y, g_globalSpotLights[64].colour.z, g_globalSpotLights[64].colour.w);
    fxo_cb_4[706] = float4(g_globalSpotLights[64].attenuation.x, g_globalSpotLights[64].attenuation.y, g_globalSpotLights[64].attenuation.z, g_globalSpotLights[64].attenuation.w);
    fxo_cb_4[707] = float4(g_globalSpotLights[64].orientation.x, g_globalSpotLights[64].orientation.y, g_globalSpotLights[64].orientation.z, g_globalSpotLights[64].orientation.w);
    fxo_cb_4[708] = float4(g_globalSpotLights[64].lightmaskParams.x, g_globalSpotLights[64].lightmaskParams.y, g_globalSpotLights[64].lightmaskParams.z, g_globalSpotLights[64].lightmaskParams.w);
    fxo_cb_4[709] = float4(g_globalSpotLights[65].position.x, g_globalSpotLights[65].position.y, g_globalSpotLights[65].position.z, g_globalSpotLights[65].position.w);
    fxo_cb_4[710] = float4(g_globalSpotLights[65].colour.x, g_globalSpotLights[65].colour.y, g_globalSpotLights[65].colour.z, g_globalSpotLights[65].colour.w);
    fxo_cb_4[711] = float4(g_globalSpotLights[65].attenuation.x, g_globalSpotLights[65].attenuation.y, g_globalSpotLights[65].attenuation.z, g_globalSpotLights[65].attenuation.w);
    fxo_cb_4[712] = float4(g_globalSpotLights[65].orientation.x, g_globalSpotLights[65].orientation.y, g_globalSpotLights[65].orientation.z, g_globalSpotLights[65].orientation.w);
    fxo_cb_4[713] = float4(g_globalSpotLights[65].lightmaskParams.x, g_globalSpotLights[65].lightmaskParams.y, g_globalSpotLights[65].lightmaskParams.z, g_globalSpotLights[65].lightmaskParams.w);
    fxo_cb_4[714] = float4(g_globalSpotLights[66].position.x, g_globalSpotLights[66].position.y, g_globalSpotLights[66].position.z, g_globalSpotLights[66].position.w);
    fxo_cb_4[715] = float4(g_globalSpotLights[66].colour.x, g_globalSpotLights[66].colour.y, g_globalSpotLights[66].colour.z, g_globalSpotLights[66].colour.w);
    fxo_cb_4[716] = float4(g_globalSpotLights[66].attenuation.x, g_globalSpotLights[66].attenuation.y, g_globalSpotLights[66].attenuation.z, g_globalSpotLights[66].attenuation.w);
    fxo_cb_4[717] = float4(g_globalSpotLights[66].orientation.x, g_globalSpotLights[66].orientation.y, g_globalSpotLights[66].orientation.z, g_globalSpotLights[66].orientation.w);
    fxo_cb_4[718] = float4(g_globalSpotLights[66].lightmaskParams.x, g_globalSpotLights[66].lightmaskParams.y, g_globalSpotLights[66].lightmaskParams.z, g_globalSpotLights[66].lightmaskParams.w);
    fxo_cb_4[719] = float4(g_globalSpotLights[67].position.x, g_globalSpotLights[67].position.y, g_globalSpotLights[67].position.z, g_globalSpotLights[67].position.w);
    fxo_cb_4[720] = float4(g_globalSpotLights[67].colour.x, g_globalSpotLights[67].colour.y, g_globalSpotLights[67].colour.z, g_globalSpotLights[67].colour.w);
    fxo_cb_4[721] = float4(g_globalSpotLights[67].attenuation.x, g_globalSpotLights[67].attenuation.y, g_globalSpotLights[67].attenuation.z, g_globalSpotLights[67].attenuation.w);
    fxo_cb_4[722] = float4(g_globalSpotLights[67].orientation.x, g_globalSpotLights[67].orientation.y, g_globalSpotLights[67].orientation.z, g_globalSpotLights[67].orientation.w);
    fxo_cb_4[723] = float4(g_globalSpotLights[67].lightmaskParams.x, g_globalSpotLights[67].lightmaskParams.y, g_globalSpotLights[67].lightmaskParams.z, g_globalSpotLights[67].lightmaskParams.w);
    fxo_cb_4[724] = float4(g_globalSpotLights[68].position.x, g_globalSpotLights[68].position.y, g_globalSpotLights[68].position.z, g_globalSpotLights[68].position.w);
    fxo_cb_4[725] = float4(g_globalSpotLights[68].colour.x, g_globalSpotLights[68].colour.y, g_globalSpotLights[68].colour.z, g_globalSpotLights[68].colour.w);
    fxo_cb_4[726] = float4(g_globalSpotLights[68].attenuation.x, g_globalSpotLights[68].attenuation.y, g_globalSpotLights[68].attenuation.z, g_globalSpotLights[68].attenuation.w);
    fxo_cb_4[727] = float4(g_globalSpotLights[68].orientation.x, g_globalSpotLights[68].orientation.y, g_globalSpotLights[68].orientation.z, g_globalSpotLights[68].orientation.w);
    fxo_cb_4[728] = float4(g_globalSpotLights[68].lightmaskParams.x, g_globalSpotLights[68].lightmaskParams.y, g_globalSpotLights[68].lightmaskParams.z, g_globalSpotLights[68].lightmaskParams.w);
    fxo_cb_4[729] = float4(g_globalSpotLights[69].position.x, g_globalSpotLights[69].position.y, g_globalSpotLights[69].position.z, g_globalSpotLights[69].position.w);
    fxo_cb_4[730] = float4(g_globalSpotLights[69].colour.x, g_globalSpotLights[69].colour.y, g_globalSpotLights[69].colour.z, g_globalSpotLights[69].colour.w);
    fxo_cb_4[731] = float4(g_globalSpotLights[69].attenuation.x, g_globalSpotLights[69].attenuation.y, g_globalSpotLights[69].attenuation.z, g_globalSpotLights[69].attenuation.w);
    fxo_cb_4[732] = float4(g_globalSpotLights[69].orientation.x, g_globalSpotLights[69].orientation.y, g_globalSpotLights[69].orientation.z, g_globalSpotLights[69].orientation.w);
    fxo_cb_4[733] = float4(g_globalSpotLights[69].lightmaskParams.x, g_globalSpotLights[69].lightmaskParams.y, g_globalSpotLights[69].lightmaskParams.z, g_globalSpotLights[69].lightmaskParams.w);
    fxo_cb_4[734] = float4(g_globalSpotLights[70].position.x, g_globalSpotLights[70].position.y, g_globalSpotLights[70].position.z, g_globalSpotLights[70].position.w);
    fxo_cb_4[735] = float4(g_globalSpotLights[70].colour.x, g_globalSpotLights[70].colour.y, g_globalSpotLights[70].colour.z, g_globalSpotLights[70].colour.w);
    fxo_cb_4[736] = float4(g_globalSpotLights[70].attenuation.x, g_globalSpotLights[70].attenuation.y, g_globalSpotLights[70].attenuation.z, g_globalSpotLights[70].attenuation.w);
    fxo_cb_4[737] = float4(g_globalSpotLights[70].orientation.x, g_globalSpotLights[70].orientation.y, g_globalSpotLights[70].orientation.z, g_globalSpotLights[70].orientation.w);
    fxo_cb_4[738] = float4(g_globalSpotLights[70].lightmaskParams.x, g_globalSpotLights[70].lightmaskParams.y, g_globalSpotLights[70].lightmaskParams.z, g_globalSpotLights[70].lightmaskParams.w);
    fxo_cb_4[739] = float4(g_globalSpotLights[71].position.x, g_globalSpotLights[71].position.y, g_globalSpotLights[71].position.z, g_globalSpotLights[71].position.w);
    fxo_cb_4[740] = float4(g_globalSpotLights[71].colour.x, g_globalSpotLights[71].colour.y, g_globalSpotLights[71].colour.z, g_globalSpotLights[71].colour.w);
    fxo_cb_4[741] = float4(g_globalSpotLights[71].attenuation.x, g_globalSpotLights[71].attenuation.y, g_globalSpotLights[71].attenuation.z, g_globalSpotLights[71].attenuation.w);
    fxo_cb_4[742] = float4(g_globalSpotLights[71].orientation.x, g_globalSpotLights[71].orientation.y, g_globalSpotLights[71].orientation.z, g_globalSpotLights[71].orientation.w);
    fxo_cb_4[743] = float4(g_globalSpotLights[71].lightmaskParams.x, g_globalSpotLights[71].lightmaskParams.y, g_globalSpotLights[71].lightmaskParams.z, g_globalSpotLights[71].lightmaskParams.w);
    fxo_cb_4[744] = float4(g_globalSpotLights[72].position.x, g_globalSpotLights[72].position.y, g_globalSpotLights[72].position.z, g_globalSpotLights[72].position.w);
    fxo_cb_4[745] = float4(g_globalSpotLights[72].colour.x, g_globalSpotLights[72].colour.y, g_globalSpotLights[72].colour.z, g_globalSpotLights[72].colour.w);
    fxo_cb_4[746] = float4(g_globalSpotLights[72].attenuation.x, g_globalSpotLights[72].attenuation.y, g_globalSpotLights[72].attenuation.z, g_globalSpotLights[72].attenuation.w);
    fxo_cb_4[747] = float4(g_globalSpotLights[72].orientation.x, g_globalSpotLights[72].orientation.y, g_globalSpotLights[72].orientation.z, g_globalSpotLights[72].orientation.w);
    fxo_cb_4[748] = float4(g_globalSpotLights[72].lightmaskParams.x, g_globalSpotLights[72].lightmaskParams.y, g_globalSpotLights[72].lightmaskParams.z, g_globalSpotLights[72].lightmaskParams.w);
    fxo_cb_4[749] = float4(g_globalSpotLights[73].position.x, g_globalSpotLights[73].position.y, g_globalSpotLights[73].position.z, g_globalSpotLights[73].position.w);
    fxo_cb_4[750] = float4(g_globalSpotLights[73].colour.x, g_globalSpotLights[73].colour.y, g_globalSpotLights[73].colour.z, g_globalSpotLights[73].colour.w);
    fxo_cb_4[751] = float4(g_globalSpotLights[73].attenuation.x, g_globalSpotLights[73].attenuation.y, g_globalSpotLights[73].attenuation.z, g_globalSpotLights[73].attenuation.w);
    fxo_cb_4[752] = float4(g_globalSpotLights[73].orientation.x, g_globalSpotLights[73].orientation.y, g_globalSpotLights[73].orientation.z, g_globalSpotLights[73].orientation.w);
    fxo_cb_4[753] = float4(g_globalSpotLights[73].lightmaskParams.x, g_globalSpotLights[73].lightmaskParams.y, g_globalSpotLights[73].lightmaskParams.z, g_globalSpotLights[73].lightmaskParams.w);
    fxo_cb_4[754] = float4(g_globalSpotLights[74].position.x, g_globalSpotLights[74].position.y, g_globalSpotLights[74].position.z, g_globalSpotLights[74].position.w);
    fxo_cb_4[755] = float4(g_globalSpotLights[74].colour.x, g_globalSpotLights[74].colour.y, g_globalSpotLights[74].colour.z, g_globalSpotLights[74].colour.w);
    fxo_cb_4[756] = float4(g_globalSpotLights[74].attenuation.x, g_globalSpotLights[74].attenuation.y, g_globalSpotLights[74].attenuation.z, g_globalSpotLights[74].attenuation.w);
    fxo_cb_4[757] = float4(g_globalSpotLights[74].orientation.x, g_globalSpotLights[74].orientation.y, g_globalSpotLights[74].orientation.z, g_globalSpotLights[74].orientation.w);
    fxo_cb_4[758] = float4(g_globalSpotLights[74].lightmaskParams.x, g_globalSpotLights[74].lightmaskParams.y, g_globalSpotLights[74].lightmaskParams.z, g_globalSpotLights[74].lightmaskParams.w);
    fxo_cb_4[759] = float4(g_globalSpotLights[75].position.x, g_globalSpotLights[75].position.y, g_globalSpotLights[75].position.z, g_globalSpotLights[75].position.w);
    fxo_cb_4[760] = float4(g_globalSpotLights[75].colour.x, g_globalSpotLights[75].colour.y, g_globalSpotLights[75].colour.z, g_globalSpotLights[75].colour.w);
    fxo_cb_4[761] = float4(g_globalSpotLights[75].attenuation.x, g_globalSpotLights[75].attenuation.y, g_globalSpotLights[75].attenuation.z, g_globalSpotLights[75].attenuation.w);
    fxo_cb_4[762] = float4(g_globalSpotLights[75].orientation.x, g_globalSpotLights[75].orientation.y, g_globalSpotLights[75].orientation.z, g_globalSpotLights[75].orientation.w);
    fxo_cb_4[763] = float4(g_globalSpotLights[75].lightmaskParams.x, g_globalSpotLights[75].lightmaskParams.y, g_globalSpotLights[75].lightmaskParams.z, g_globalSpotLights[75].lightmaskParams.w);
    fxo_cb_4[764] = float4(g_globalSpotLights[76].position.x, g_globalSpotLights[76].position.y, g_globalSpotLights[76].position.z, g_globalSpotLights[76].position.w);
    fxo_cb_4[765] = float4(g_globalSpotLights[76].colour.x, g_globalSpotLights[76].colour.y, g_globalSpotLights[76].colour.z, g_globalSpotLights[76].colour.w);
    fxo_cb_4[766] = float4(g_globalSpotLights[76].attenuation.x, g_globalSpotLights[76].attenuation.y, g_globalSpotLights[76].attenuation.z, g_globalSpotLights[76].attenuation.w);
    fxo_cb_4[767] = float4(g_globalSpotLights[76].orientation.x, g_globalSpotLights[76].orientation.y, g_globalSpotLights[76].orientation.z, g_globalSpotLights[76].orientation.w);
    fxo_cb_4[768] = float4(g_globalSpotLights[76].lightmaskParams.x, g_globalSpotLights[76].lightmaskParams.y, g_globalSpotLights[76].lightmaskParams.z, g_globalSpotLights[76].lightmaskParams.w);
    fxo_cb_4[769] = float4(g_globalSpotLights[77].position.x, g_globalSpotLights[77].position.y, g_globalSpotLights[77].position.z, g_globalSpotLights[77].position.w);
    fxo_cb_4[770] = float4(g_globalSpotLights[77].colour.x, g_globalSpotLights[77].colour.y, g_globalSpotLights[77].colour.z, g_globalSpotLights[77].colour.w);
    fxo_cb_4[771] = float4(g_globalSpotLights[77].attenuation.x, g_globalSpotLights[77].attenuation.y, g_globalSpotLights[77].attenuation.z, g_globalSpotLights[77].attenuation.w);
    fxo_cb_4[772] = float4(g_globalSpotLights[77].orientation.x, g_globalSpotLights[77].orientation.y, g_globalSpotLights[77].orientation.z, g_globalSpotLights[77].orientation.w);
    fxo_cb_4[773] = float4(g_globalSpotLights[77].lightmaskParams.x, g_globalSpotLights[77].lightmaskParams.y, g_globalSpotLights[77].lightmaskParams.z, g_globalSpotLights[77].lightmaskParams.w);
    fxo_cb_4[774] = float4(g_globalSpotLights[78].position.x, g_globalSpotLights[78].position.y, g_globalSpotLights[78].position.z, g_globalSpotLights[78].position.w);
    fxo_cb_4[775] = float4(g_globalSpotLights[78].colour.x, g_globalSpotLights[78].colour.y, g_globalSpotLights[78].colour.z, g_globalSpotLights[78].colour.w);
    fxo_cb_4[776] = float4(g_globalSpotLights[78].attenuation.x, g_globalSpotLights[78].attenuation.y, g_globalSpotLights[78].attenuation.z, g_globalSpotLights[78].attenuation.w);
    fxo_cb_4[777] = float4(g_globalSpotLights[78].orientation.x, g_globalSpotLights[78].orientation.y, g_globalSpotLights[78].orientation.z, g_globalSpotLights[78].orientation.w);
    fxo_cb_4[778] = float4(g_globalSpotLights[78].lightmaskParams.x, g_globalSpotLights[78].lightmaskParams.y, g_globalSpotLights[78].lightmaskParams.z, g_globalSpotLights[78].lightmaskParams.w);
    fxo_cb_4[779] = float4(g_globalSpotLights[79].position.x, g_globalSpotLights[79].position.y, g_globalSpotLights[79].position.z, g_globalSpotLights[79].position.w);
    fxo_cb_4[780] = float4(g_globalSpotLights[79].colour.x, g_globalSpotLights[79].colour.y, g_globalSpotLights[79].colour.z, g_globalSpotLights[79].colour.w);
    fxo_cb_4[781] = float4(g_globalSpotLights[79].attenuation.x, g_globalSpotLights[79].attenuation.y, g_globalSpotLights[79].attenuation.z, g_globalSpotLights[79].attenuation.w);
    fxo_cb_4[782] = float4(g_globalSpotLights[79].orientation.x, g_globalSpotLights[79].orientation.y, g_globalSpotLights[79].orientation.z, g_globalSpotLights[79].orientation.w);
    fxo_cb_4[783] = float4(g_globalSpotLights[79].lightmaskParams.x, g_globalSpotLights[79].lightmaskParams.y, g_globalSpotLights[79].lightmaskParams.z, g_globalSpotLights[79].lightmaskParams.w);
    fxo_cb_4[784] = float4(g_globalSpotLights[80].position.x, g_globalSpotLights[80].position.y, g_globalSpotLights[80].position.z, g_globalSpotLights[80].position.w);
    fxo_cb_4[785] = float4(g_globalSpotLights[80].colour.x, g_globalSpotLights[80].colour.y, g_globalSpotLights[80].colour.z, g_globalSpotLights[80].colour.w);
    fxo_cb_4[786] = float4(g_globalSpotLights[80].attenuation.x, g_globalSpotLights[80].attenuation.y, g_globalSpotLights[80].attenuation.z, g_globalSpotLights[80].attenuation.w);
    fxo_cb_4[787] = float4(g_globalSpotLights[80].orientation.x, g_globalSpotLights[80].orientation.y, g_globalSpotLights[80].orientation.z, g_globalSpotLights[80].orientation.w);
    fxo_cb_4[788] = float4(g_globalSpotLights[80].lightmaskParams.x, g_globalSpotLights[80].lightmaskParams.y, g_globalSpotLights[80].lightmaskParams.z, g_globalSpotLights[80].lightmaskParams.w);
    fxo_cb_4[789] = float4(g_globalSpotLights[81].position.x, g_globalSpotLights[81].position.y, g_globalSpotLights[81].position.z, g_globalSpotLights[81].position.w);
    fxo_cb_4[790] = float4(g_globalSpotLights[81].colour.x, g_globalSpotLights[81].colour.y, g_globalSpotLights[81].colour.z, g_globalSpotLights[81].colour.w);
    fxo_cb_4[791] = float4(g_globalSpotLights[81].attenuation.x, g_globalSpotLights[81].attenuation.y, g_globalSpotLights[81].attenuation.z, g_globalSpotLights[81].attenuation.w);
    fxo_cb_4[792] = float4(g_globalSpotLights[81].orientation.x, g_globalSpotLights[81].orientation.y, g_globalSpotLights[81].orientation.z, g_globalSpotLights[81].orientation.w);
    fxo_cb_4[793] = float4(g_globalSpotLights[81].lightmaskParams.x, g_globalSpotLights[81].lightmaskParams.y, g_globalSpotLights[81].lightmaskParams.z, g_globalSpotLights[81].lightmaskParams.w);
    fxo_cb_4[794] = float4(g_globalSpotLights[82].position.x, g_globalSpotLights[82].position.y, g_globalSpotLights[82].position.z, g_globalSpotLights[82].position.w);
    fxo_cb_4[795] = float4(g_globalSpotLights[82].colour.x, g_globalSpotLights[82].colour.y, g_globalSpotLights[82].colour.z, g_globalSpotLights[82].colour.w);
    fxo_cb_4[796] = float4(g_globalSpotLights[82].attenuation.x, g_globalSpotLights[82].attenuation.y, g_globalSpotLights[82].attenuation.z, g_globalSpotLights[82].attenuation.w);
    fxo_cb_4[797] = float4(g_globalSpotLights[82].orientation.x, g_globalSpotLights[82].orientation.y, g_globalSpotLights[82].orientation.z, g_globalSpotLights[82].orientation.w);
    fxo_cb_4[798] = float4(g_globalSpotLights[82].lightmaskParams.x, g_globalSpotLights[82].lightmaskParams.y, g_globalSpotLights[82].lightmaskParams.z, g_globalSpotLights[82].lightmaskParams.w);
    fxo_cb_4[799] = float4(g_globalSpotLights[83].position.x, g_globalSpotLights[83].position.y, g_globalSpotLights[83].position.z, g_globalSpotLights[83].position.w);
    fxo_cb_4[800] = float4(g_globalSpotLights[83].colour.x, g_globalSpotLights[83].colour.y, g_globalSpotLights[83].colour.z, g_globalSpotLights[83].colour.w);
    fxo_cb_4[801] = float4(g_globalSpotLights[83].attenuation.x, g_globalSpotLights[83].attenuation.y, g_globalSpotLights[83].attenuation.z, g_globalSpotLights[83].attenuation.w);
    fxo_cb_4[802] = float4(g_globalSpotLights[83].orientation.x, g_globalSpotLights[83].orientation.y, g_globalSpotLights[83].orientation.z, g_globalSpotLights[83].orientation.w);
    fxo_cb_4[803] = float4(g_globalSpotLights[83].lightmaskParams.x, g_globalSpotLights[83].lightmaskParams.y, g_globalSpotLights[83].lightmaskParams.z, g_globalSpotLights[83].lightmaskParams.w);
    fxo_cb_4[804] = float4(g_globalSpotLights[84].position.x, g_globalSpotLights[84].position.y, g_globalSpotLights[84].position.z, g_globalSpotLights[84].position.w);
    fxo_cb_4[805] = float4(g_globalSpotLights[84].colour.x, g_globalSpotLights[84].colour.y, g_globalSpotLights[84].colour.z, g_globalSpotLights[84].colour.w);
    fxo_cb_4[806] = float4(g_globalSpotLights[84].attenuation.x, g_globalSpotLights[84].attenuation.y, g_globalSpotLights[84].attenuation.z, g_globalSpotLights[84].attenuation.w);
    fxo_cb_4[807] = float4(g_globalSpotLights[84].orientation.x, g_globalSpotLights[84].orientation.y, g_globalSpotLights[84].orientation.z, g_globalSpotLights[84].orientation.w);
    fxo_cb_4[808] = float4(g_globalSpotLights[84].lightmaskParams.x, g_globalSpotLights[84].lightmaskParams.y, g_globalSpotLights[84].lightmaskParams.z, g_globalSpotLights[84].lightmaskParams.w);
    fxo_cb_4[809] = float4(g_globalSpotLights[85].position.x, g_globalSpotLights[85].position.y, g_globalSpotLights[85].position.z, g_globalSpotLights[85].position.w);
    fxo_cb_4[810] = float4(g_globalSpotLights[85].colour.x, g_globalSpotLights[85].colour.y, g_globalSpotLights[85].colour.z, g_globalSpotLights[85].colour.w);
    fxo_cb_4[811] = float4(g_globalSpotLights[85].attenuation.x, g_globalSpotLights[85].attenuation.y, g_globalSpotLights[85].attenuation.z, g_globalSpotLights[85].attenuation.w);
    fxo_cb_4[812] = float4(g_globalSpotLights[85].orientation.x, g_globalSpotLights[85].orientation.y, g_globalSpotLights[85].orientation.z, g_globalSpotLights[85].orientation.w);
    fxo_cb_4[813] = float4(g_globalSpotLights[85].lightmaskParams.x, g_globalSpotLights[85].lightmaskParams.y, g_globalSpotLights[85].lightmaskParams.z, g_globalSpotLights[85].lightmaskParams.w);
    fxo_cb_4[814] = float4(g_globalSpotLights[86].position.x, g_globalSpotLights[86].position.y, g_globalSpotLights[86].position.z, g_globalSpotLights[86].position.w);
    fxo_cb_4[815] = float4(g_globalSpotLights[86].colour.x, g_globalSpotLights[86].colour.y, g_globalSpotLights[86].colour.z, g_globalSpotLights[86].colour.w);
    fxo_cb_4[816] = float4(g_globalSpotLights[86].attenuation.x, g_globalSpotLights[86].attenuation.y, g_globalSpotLights[86].attenuation.z, g_globalSpotLights[86].attenuation.w);
    fxo_cb_4[817] = float4(g_globalSpotLights[86].orientation.x, g_globalSpotLights[86].orientation.y, g_globalSpotLights[86].orientation.z, g_globalSpotLights[86].orientation.w);
    fxo_cb_4[818] = float4(g_globalSpotLights[86].lightmaskParams.x, g_globalSpotLights[86].lightmaskParams.y, g_globalSpotLights[86].lightmaskParams.z, g_globalSpotLights[86].lightmaskParams.w);
    fxo_cb_4[819] = float4(g_globalSpotLights[87].position.x, g_globalSpotLights[87].position.y, g_globalSpotLights[87].position.z, g_globalSpotLights[87].position.w);
    fxo_cb_4[820] = float4(g_globalSpotLights[87].colour.x, g_globalSpotLights[87].colour.y, g_globalSpotLights[87].colour.z, g_globalSpotLights[87].colour.w);
    fxo_cb_4[821] = float4(g_globalSpotLights[87].attenuation.x, g_globalSpotLights[87].attenuation.y, g_globalSpotLights[87].attenuation.z, g_globalSpotLights[87].attenuation.w);
    fxo_cb_4[822] = float4(g_globalSpotLights[87].orientation.x, g_globalSpotLights[87].orientation.y, g_globalSpotLights[87].orientation.z, g_globalSpotLights[87].orientation.w);
    fxo_cb_4[823] = float4(g_globalSpotLights[87].lightmaskParams.x, g_globalSpotLights[87].lightmaskParams.y, g_globalSpotLights[87].lightmaskParams.z, g_globalSpotLights[87].lightmaskParams.w);
    fxo_cb_4[824] = float4(g_globalSpotLights[88].position.x, g_globalSpotLights[88].position.y, g_globalSpotLights[88].position.z, g_globalSpotLights[88].position.w);
    fxo_cb_4[825] = float4(g_globalSpotLights[88].colour.x, g_globalSpotLights[88].colour.y, g_globalSpotLights[88].colour.z, g_globalSpotLights[88].colour.w);
    fxo_cb_4[826] = float4(g_globalSpotLights[88].attenuation.x, g_globalSpotLights[88].attenuation.y, g_globalSpotLights[88].attenuation.z, g_globalSpotLights[88].attenuation.w);
    fxo_cb_4[827] = float4(g_globalSpotLights[88].orientation.x, g_globalSpotLights[88].orientation.y, g_globalSpotLights[88].orientation.z, g_globalSpotLights[88].orientation.w);
    fxo_cb_4[828] = float4(g_globalSpotLights[88].lightmaskParams.x, g_globalSpotLights[88].lightmaskParams.y, g_globalSpotLights[88].lightmaskParams.z, g_globalSpotLights[88].lightmaskParams.w);
    fxo_cb_4[829] = float4(g_globalSpotLights[89].position.x, g_globalSpotLights[89].position.y, g_globalSpotLights[89].position.z, g_globalSpotLights[89].position.w);
    fxo_cb_4[830] = float4(g_globalSpotLights[89].colour.x, g_globalSpotLights[89].colour.y, g_globalSpotLights[89].colour.z, g_globalSpotLights[89].colour.w);
    fxo_cb_4[831] = float4(g_globalSpotLights[89].attenuation.x, g_globalSpotLights[89].attenuation.y, g_globalSpotLights[89].attenuation.z, g_globalSpotLights[89].attenuation.w);
    fxo_cb_4[832] = float4(g_globalSpotLights[89].orientation.x, g_globalSpotLights[89].orientation.y, g_globalSpotLights[89].orientation.z, g_globalSpotLights[89].orientation.w);
    fxo_cb_4[833] = float4(g_globalSpotLights[89].lightmaskParams.x, g_globalSpotLights[89].lightmaskParams.y, g_globalSpotLights[89].lightmaskParams.z, g_globalSpotLights[89].lightmaskParams.w);
    fxo_cb_4[834] = float4(g_globalSpotLights[90].position.x, g_globalSpotLights[90].position.y, g_globalSpotLights[90].position.z, g_globalSpotLights[90].position.w);
    fxo_cb_4[835] = float4(g_globalSpotLights[90].colour.x, g_globalSpotLights[90].colour.y, g_globalSpotLights[90].colour.z, g_globalSpotLights[90].colour.w);
    fxo_cb_4[836] = float4(g_globalSpotLights[90].attenuation.x, g_globalSpotLights[90].attenuation.y, g_globalSpotLights[90].attenuation.z, g_globalSpotLights[90].attenuation.w);
    fxo_cb_4[837] = float4(g_globalSpotLights[90].orientation.x, g_globalSpotLights[90].orientation.y, g_globalSpotLights[90].orientation.z, g_globalSpotLights[90].orientation.w);
    fxo_cb_4[838] = float4(g_globalSpotLights[90].lightmaskParams.x, g_globalSpotLights[90].lightmaskParams.y, g_globalSpotLights[90].lightmaskParams.z, g_globalSpotLights[90].lightmaskParams.w);
    fxo_cb_4[839] = float4(g_globalSpotLights[91].position.x, g_globalSpotLights[91].position.y, g_globalSpotLights[91].position.z, g_globalSpotLights[91].position.w);
    fxo_cb_4[840] = float4(g_globalSpotLights[91].colour.x, g_globalSpotLights[91].colour.y, g_globalSpotLights[91].colour.z, g_globalSpotLights[91].colour.w);
    fxo_cb_4[841] = float4(g_globalSpotLights[91].attenuation.x, g_globalSpotLights[91].attenuation.y, g_globalSpotLights[91].attenuation.z, g_globalSpotLights[91].attenuation.w);
    fxo_cb_4[842] = float4(g_globalSpotLights[91].orientation.x, g_globalSpotLights[91].orientation.y, g_globalSpotLights[91].orientation.z, g_globalSpotLights[91].orientation.w);
    fxo_cb_4[843] = float4(g_globalSpotLights[91].lightmaskParams.x, g_globalSpotLights[91].lightmaskParams.y, g_globalSpotLights[91].lightmaskParams.z, g_globalSpotLights[91].lightmaskParams.w);
    fxo_cb_4[844] = float4(g_globalSpotLights[92].position.x, g_globalSpotLights[92].position.y, g_globalSpotLights[92].position.z, g_globalSpotLights[92].position.w);
    fxo_cb_4[845] = float4(g_globalSpotLights[92].colour.x, g_globalSpotLights[92].colour.y, g_globalSpotLights[92].colour.z, g_globalSpotLights[92].colour.w);
    fxo_cb_4[846] = float4(g_globalSpotLights[92].attenuation.x, g_globalSpotLights[92].attenuation.y, g_globalSpotLights[92].attenuation.z, g_globalSpotLights[92].attenuation.w);
    fxo_cb_4[847] = float4(g_globalSpotLights[92].orientation.x, g_globalSpotLights[92].orientation.y, g_globalSpotLights[92].orientation.z, g_globalSpotLights[92].orientation.w);
    fxo_cb_4[848] = float4(g_globalSpotLights[92].lightmaskParams.x, g_globalSpotLights[92].lightmaskParams.y, g_globalSpotLights[92].lightmaskParams.z, g_globalSpotLights[92].lightmaskParams.w);
    fxo_cb_4[849] = float4(g_globalSpotLights[93].position.x, g_globalSpotLights[93].position.y, g_globalSpotLights[93].position.z, g_globalSpotLights[93].position.w);
    fxo_cb_4[850] = float4(g_globalSpotLights[93].colour.x, g_globalSpotLights[93].colour.y, g_globalSpotLights[93].colour.z, g_globalSpotLights[93].colour.w);
    fxo_cb_4[851] = float4(g_globalSpotLights[93].attenuation.x, g_globalSpotLights[93].attenuation.y, g_globalSpotLights[93].attenuation.z, g_globalSpotLights[93].attenuation.w);
    fxo_cb_4[852] = float4(g_globalSpotLights[93].orientation.x, g_globalSpotLights[93].orientation.y, g_globalSpotLights[93].orientation.z, g_globalSpotLights[93].orientation.w);
    fxo_cb_4[853] = float4(g_globalSpotLights[93].lightmaskParams.x, g_globalSpotLights[93].lightmaskParams.y, g_globalSpotLights[93].lightmaskParams.z, g_globalSpotLights[93].lightmaskParams.w);
    fxo_cb_4[854] = float4(g_globalSpotLights[94].position.x, g_globalSpotLights[94].position.y, g_globalSpotLights[94].position.z, g_globalSpotLights[94].position.w);
    fxo_cb_4[855] = float4(g_globalSpotLights[94].colour.x, g_globalSpotLights[94].colour.y, g_globalSpotLights[94].colour.z, g_globalSpotLights[94].colour.w);
    fxo_cb_4[856] = float4(g_globalSpotLights[94].attenuation.x, g_globalSpotLights[94].attenuation.y, g_globalSpotLights[94].attenuation.z, g_globalSpotLights[94].attenuation.w);
    fxo_cb_4[857] = float4(g_globalSpotLights[94].orientation.x, g_globalSpotLights[94].orientation.y, g_globalSpotLights[94].orientation.z, g_globalSpotLights[94].orientation.w);
    fxo_cb_4[858] = float4(g_globalSpotLights[94].lightmaskParams.x, g_globalSpotLights[94].lightmaskParams.y, g_globalSpotLights[94].lightmaskParams.z, g_globalSpotLights[94].lightmaskParams.w);
    fxo_cb_4[859] = float4(g_globalSpotLights[95].position.x, g_globalSpotLights[95].position.y, g_globalSpotLights[95].position.z, g_globalSpotLights[95].position.w);
    fxo_cb_4[860] = float4(g_globalSpotLights[95].colour.x, g_globalSpotLights[95].colour.y, g_globalSpotLights[95].colour.z, g_globalSpotLights[95].colour.w);
    fxo_cb_4[861] = float4(g_globalSpotLights[95].attenuation.x, g_globalSpotLights[95].attenuation.y, g_globalSpotLights[95].attenuation.z, g_globalSpotLights[95].attenuation.w);
    fxo_cb_4[862] = float4(g_globalSpotLights[95].orientation.x, g_globalSpotLights[95].orientation.y, g_globalSpotLights[95].orientation.z, g_globalSpotLights[95].orientation.w);
    fxo_cb_4[863] = float4(g_globalSpotLights[95].lightmaskParams.x, g_globalSpotLights[95].lightmaskParams.y, g_globalSpotLights[95].lightmaskParams.z, g_globalSpotLights[95].lightmaskParams.w);
    fxo_cb_4[864] = float4(g_globalSpotLights[96].position.x, g_globalSpotLights[96].position.y, g_globalSpotLights[96].position.z, g_globalSpotLights[96].position.w);
    fxo_cb_4[865] = float4(g_globalSpotLights[96].colour.x, g_globalSpotLights[96].colour.y, g_globalSpotLights[96].colour.z, g_globalSpotLights[96].colour.w);
    fxo_cb_4[866] = float4(g_globalSpotLights[96].attenuation.x, g_globalSpotLights[96].attenuation.y, g_globalSpotLights[96].attenuation.z, g_globalSpotLights[96].attenuation.w);
    fxo_cb_4[867] = float4(g_globalSpotLights[96].orientation.x, g_globalSpotLights[96].orientation.y, g_globalSpotLights[96].orientation.z, g_globalSpotLights[96].orientation.w);
    fxo_cb_4[868] = float4(g_globalSpotLights[96].lightmaskParams.x, g_globalSpotLights[96].lightmaskParams.y, g_globalSpotLights[96].lightmaskParams.z, g_globalSpotLights[96].lightmaskParams.w);
    fxo_cb_4[869] = float4(g_globalSpotLights[97].position.x, g_globalSpotLights[97].position.y, g_globalSpotLights[97].position.z, g_globalSpotLights[97].position.w);
    fxo_cb_4[870] = float4(g_globalSpotLights[97].colour.x, g_globalSpotLights[97].colour.y, g_globalSpotLights[97].colour.z, g_globalSpotLights[97].colour.w);
    fxo_cb_4[871] = float4(g_globalSpotLights[97].attenuation.x, g_globalSpotLights[97].attenuation.y, g_globalSpotLights[97].attenuation.z, g_globalSpotLights[97].attenuation.w);
    fxo_cb_4[872] = float4(g_globalSpotLights[97].orientation.x, g_globalSpotLights[97].orientation.y, g_globalSpotLights[97].orientation.z, g_globalSpotLights[97].orientation.w);
    fxo_cb_4[873] = float4(g_globalSpotLights[97].lightmaskParams.x, g_globalSpotLights[97].lightmaskParams.y, g_globalSpotLights[97].lightmaskParams.z, g_globalSpotLights[97].lightmaskParams.w);
    fxo_cb_4[874] = float4(g_globalSpotLights[98].position.x, g_globalSpotLights[98].position.y, g_globalSpotLights[98].position.z, g_globalSpotLights[98].position.w);
    fxo_cb_4[875] = float4(g_globalSpotLights[98].colour.x, g_globalSpotLights[98].colour.y, g_globalSpotLights[98].colour.z, g_globalSpotLights[98].colour.w);
    fxo_cb_4[876] = float4(g_globalSpotLights[98].attenuation.x, g_globalSpotLights[98].attenuation.y, g_globalSpotLights[98].attenuation.z, g_globalSpotLights[98].attenuation.w);
    fxo_cb_4[877] = float4(g_globalSpotLights[98].orientation.x, g_globalSpotLights[98].orientation.y, g_globalSpotLights[98].orientation.z, g_globalSpotLights[98].orientation.w);
    fxo_cb_4[878] = float4(g_globalSpotLights[98].lightmaskParams.x, g_globalSpotLights[98].lightmaskParams.y, g_globalSpotLights[98].lightmaskParams.z, g_globalSpotLights[98].lightmaskParams.w);
    fxo_cb_4[879] = float4(g_globalSpotLights[99].position.x, g_globalSpotLights[99].position.y, g_globalSpotLights[99].position.z, g_globalSpotLights[99].position.w);
    fxo_cb_4[880] = float4(g_globalSpotLights[99].colour.x, g_globalSpotLights[99].colour.y, g_globalSpotLights[99].colour.z, g_globalSpotLights[99].colour.w);
    fxo_cb_4[881] = float4(g_globalSpotLights[99].attenuation.x, g_globalSpotLights[99].attenuation.y, g_globalSpotLights[99].attenuation.z, g_globalSpotLights[99].attenuation.w);
    fxo_cb_4[882] = float4(g_globalSpotLights[99].orientation.x, g_globalSpotLights[99].orientation.y, g_globalSpotLights[99].orientation.z, g_globalSpotLights[99].orientation.w);
    fxo_cb_4[883] = float4(g_globalSpotLights[99].lightmaskParams.x, g_globalSpotLights[99].lightmaskParams.y, g_globalSpotLights[99].lightmaskParams.z, g_globalSpotLights[99].lightmaskParams.w);
    fxo_cb_4[884] = float4(g_globalSpotLights[100].position.x, g_globalSpotLights[100].position.y, g_globalSpotLights[100].position.z, g_globalSpotLights[100].position.w);
    fxo_cb_4[885] = float4(g_globalSpotLights[100].colour.x, g_globalSpotLights[100].colour.y, g_globalSpotLights[100].colour.z, g_globalSpotLights[100].colour.w);
    fxo_cb_4[886] = float4(g_globalSpotLights[100].attenuation.x, g_globalSpotLights[100].attenuation.y, g_globalSpotLights[100].attenuation.z, g_globalSpotLights[100].attenuation.w);
    fxo_cb_4[887] = float4(g_globalSpotLights[100].orientation.x, g_globalSpotLights[100].orientation.y, g_globalSpotLights[100].orientation.z, g_globalSpotLights[100].orientation.w);
    fxo_cb_4[888] = float4(g_globalSpotLights[100].lightmaskParams.x, g_globalSpotLights[100].lightmaskParams.y, g_globalSpotLights[100].lightmaskParams.z, g_globalSpotLights[100].lightmaskParams.w);
    fxo_cb_4[889] = float4(g_globalSpotLights[101].position.x, g_globalSpotLights[101].position.y, g_globalSpotLights[101].position.z, g_globalSpotLights[101].position.w);
    fxo_cb_4[890] = float4(g_globalSpotLights[101].colour.x, g_globalSpotLights[101].colour.y, g_globalSpotLights[101].colour.z, g_globalSpotLights[101].colour.w);
    fxo_cb_4[891] = float4(g_globalSpotLights[101].attenuation.x, g_globalSpotLights[101].attenuation.y, g_globalSpotLights[101].attenuation.z, g_globalSpotLights[101].attenuation.w);
    fxo_cb_4[892] = float4(g_globalSpotLights[101].orientation.x, g_globalSpotLights[101].orientation.y, g_globalSpotLights[101].orientation.z, g_globalSpotLights[101].orientation.w);
    fxo_cb_4[893] = float4(g_globalSpotLights[101].lightmaskParams.x, g_globalSpotLights[101].lightmaskParams.y, g_globalSpotLights[101].lightmaskParams.z, g_globalSpotLights[101].lightmaskParams.w);
    fxo_cb_4[894] = float4(g_globalSpotLights[102].position.x, g_globalSpotLights[102].position.y, g_globalSpotLights[102].position.z, g_globalSpotLights[102].position.w);
    fxo_cb_4[895] = float4(g_globalSpotLights[102].colour.x, g_globalSpotLights[102].colour.y, g_globalSpotLights[102].colour.z, g_globalSpotLights[102].colour.w);
    fxo_cb_4[896] = float4(g_globalSpotLights[102].attenuation.x, g_globalSpotLights[102].attenuation.y, g_globalSpotLights[102].attenuation.z, g_globalSpotLights[102].attenuation.w);
    fxo_cb_4[897] = float4(g_globalSpotLights[102].orientation.x, g_globalSpotLights[102].orientation.y, g_globalSpotLights[102].orientation.z, g_globalSpotLights[102].orientation.w);
    fxo_cb_4[898] = float4(g_globalSpotLights[102].lightmaskParams.x, g_globalSpotLights[102].lightmaskParams.y, g_globalSpotLights[102].lightmaskParams.z, g_globalSpotLights[102].lightmaskParams.w);
    fxo_cb_4[899] = float4(g_globalSpotLights[103].position.x, g_globalSpotLights[103].position.y, g_globalSpotLights[103].position.z, g_globalSpotLights[103].position.w);
    fxo_cb_4[900] = float4(g_globalSpotLights[103].colour.x, g_globalSpotLights[103].colour.y, g_globalSpotLights[103].colour.z, g_globalSpotLights[103].colour.w);
    fxo_cb_4[901] = float4(g_globalSpotLights[103].attenuation.x, g_globalSpotLights[103].attenuation.y, g_globalSpotLights[103].attenuation.z, g_globalSpotLights[103].attenuation.w);
    fxo_cb_4[902] = float4(g_globalSpotLights[103].orientation.x, g_globalSpotLights[103].orientation.y, g_globalSpotLights[103].orientation.z, g_globalSpotLights[103].orientation.w);
    fxo_cb_4[903] = float4(g_globalSpotLights[103].lightmaskParams.x, g_globalSpotLights[103].lightmaskParams.y, g_globalSpotLights[103].lightmaskParams.z, g_globalSpotLights[103].lightmaskParams.w);
    fxo_cb_4[904] = float4(g_globalSpotLights[104].position.x, g_globalSpotLights[104].position.y, g_globalSpotLights[104].position.z, g_globalSpotLights[104].position.w);
    fxo_cb_4[905] = float4(g_globalSpotLights[104].colour.x, g_globalSpotLights[104].colour.y, g_globalSpotLights[104].colour.z, g_globalSpotLights[104].colour.w);
    fxo_cb_4[906] = float4(g_globalSpotLights[104].attenuation.x, g_globalSpotLights[104].attenuation.y, g_globalSpotLights[104].attenuation.z, g_globalSpotLights[104].attenuation.w);
    fxo_cb_4[907] = float4(g_globalSpotLights[104].orientation.x, g_globalSpotLights[104].orientation.y, g_globalSpotLights[104].orientation.z, g_globalSpotLights[104].orientation.w);
    fxo_cb_4[908] = float4(g_globalSpotLights[104].lightmaskParams.x, g_globalSpotLights[104].lightmaskParams.y, g_globalSpotLights[104].lightmaskParams.z, g_globalSpotLights[104].lightmaskParams.w);
    fxo_cb_4[909] = float4(g_globalSpotLights[105].position.x, g_globalSpotLights[105].position.y, g_globalSpotLights[105].position.z, g_globalSpotLights[105].position.w);
    fxo_cb_4[910] = float4(g_globalSpotLights[105].colour.x, g_globalSpotLights[105].colour.y, g_globalSpotLights[105].colour.z, g_globalSpotLights[105].colour.w);
    fxo_cb_4[911] = float4(g_globalSpotLights[105].attenuation.x, g_globalSpotLights[105].attenuation.y, g_globalSpotLights[105].attenuation.z, g_globalSpotLights[105].attenuation.w);
    fxo_cb_4[912] = float4(g_globalSpotLights[105].orientation.x, g_globalSpotLights[105].orientation.y, g_globalSpotLights[105].orientation.z, g_globalSpotLights[105].orientation.w);
    fxo_cb_4[913] = float4(g_globalSpotLights[105].lightmaskParams.x, g_globalSpotLights[105].lightmaskParams.y, g_globalSpotLights[105].lightmaskParams.z, g_globalSpotLights[105].lightmaskParams.w);
    fxo_cb_4[914] = float4(g_globalSpotLights[106].position.x, g_globalSpotLights[106].position.y, g_globalSpotLights[106].position.z, g_globalSpotLights[106].position.w);
    fxo_cb_4[915] = float4(g_globalSpotLights[106].colour.x, g_globalSpotLights[106].colour.y, g_globalSpotLights[106].colour.z, g_globalSpotLights[106].colour.w);
    fxo_cb_4[916] = float4(g_globalSpotLights[106].attenuation.x, g_globalSpotLights[106].attenuation.y, g_globalSpotLights[106].attenuation.z, g_globalSpotLights[106].attenuation.w);
    fxo_cb_4[917] = float4(g_globalSpotLights[106].orientation.x, g_globalSpotLights[106].orientation.y, g_globalSpotLights[106].orientation.z, g_globalSpotLights[106].orientation.w);
    fxo_cb_4[918] = float4(g_globalSpotLights[106].lightmaskParams.x, g_globalSpotLights[106].lightmaskParams.y, g_globalSpotLights[106].lightmaskParams.z, g_globalSpotLights[106].lightmaskParams.w);
    fxo_cb_4[919] = float4(g_globalSpotLights[107].position.x, g_globalSpotLights[107].position.y, g_globalSpotLights[107].position.z, g_globalSpotLights[107].position.w);
    fxo_cb_4[920] = float4(g_globalSpotLights[107].colour.x, g_globalSpotLights[107].colour.y, g_globalSpotLights[107].colour.z, g_globalSpotLights[107].colour.w);
    fxo_cb_4[921] = float4(g_globalSpotLights[107].attenuation.x, g_globalSpotLights[107].attenuation.y, g_globalSpotLights[107].attenuation.z, g_globalSpotLights[107].attenuation.w);
    fxo_cb_4[922] = float4(g_globalSpotLights[107].orientation.x, g_globalSpotLights[107].orientation.y, g_globalSpotLights[107].orientation.z, g_globalSpotLights[107].orientation.w);
    fxo_cb_4[923] = float4(g_globalSpotLights[107].lightmaskParams.x, g_globalSpotLights[107].lightmaskParams.y, g_globalSpotLights[107].lightmaskParams.z, g_globalSpotLights[107].lightmaskParams.w);
    fxo_cb_4[924] = float4(g_globalSpotLights[108].position.x, g_globalSpotLights[108].position.y, g_globalSpotLights[108].position.z, g_globalSpotLights[108].position.w);
    fxo_cb_4[925] = float4(g_globalSpotLights[108].colour.x, g_globalSpotLights[108].colour.y, g_globalSpotLights[108].colour.z, g_globalSpotLights[108].colour.w);
    fxo_cb_4[926] = float4(g_globalSpotLights[108].attenuation.x, g_globalSpotLights[108].attenuation.y, g_globalSpotLights[108].attenuation.z, g_globalSpotLights[108].attenuation.w);
    fxo_cb_4[927] = float4(g_globalSpotLights[108].orientation.x, g_globalSpotLights[108].orientation.y, g_globalSpotLights[108].orientation.z, g_globalSpotLights[108].orientation.w);
    fxo_cb_4[928] = float4(g_globalSpotLights[108].lightmaskParams.x, g_globalSpotLights[108].lightmaskParams.y, g_globalSpotLights[108].lightmaskParams.z, g_globalSpotLights[108].lightmaskParams.w);
    fxo_cb_4[929] = float4(g_globalSpotLights[109].position.x, g_globalSpotLights[109].position.y, g_globalSpotLights[109].position.z, g_globalSpotLights[109].position.w);
    fxo_cb_4[930] = float4(g_globalSpotLights[109].colour.x, g_globalSpotLights[109].colour.y, g_globalSpotLights[109].colour.z, g_globalSpotLights[109].colour.w);
    fxo_cb_4[931] = float4(g_globalSpotLights[109].attenuation.x, g_globalSpotLights[109].attenuation.y, g_globalSpotLights[109].attenuation.z, g_globalSpotLights[109].attenuation.w);
    fxo_cb_4[932] = float4(g_globalSpotLights[109].orientation.x, g_globalSpotLights[109].orientation.y, g_globalSpotLights[109].orientation.z, g_globalSpotLights[109].orientation.w);
    fxo_cb_4[933] = float4(g_globalSpotLights[109].lightmaskParams.x, g_globalSpotLights[109].lightmaskParams.y, g_globalSpotLights[109].lightmaskParams.z, g_globalSpotLights[109].lightmaskParams.w);
    fxo_cb_4[934] = float4(g_globalSpotLights[110].position.x, g_globalSpotLights[110].position.y, g_globalSpotLights[110].position.z, g_globalSpotLights[110].position.w);
    fxo_cb_4[935] = float4(g_globalSpotLights[110].colour.x, g_globalSpotLights[110].colour.y, g_globalSpotLights[110].colour.z, g_globalSpotLights[110].colour.w);
    fxo_cb_4[936] = float4(g_globalSpotLights[110].attenuation.x, g_globalSpotLights[110].attenuation.y, g_globalSpotLights[110].attenuation.z, g_globalSpotLights[110].attenuation.w);
    fxo_cb_4[937] = float4(g_globalSpotLights[110].orientation.x, g_globalSpotLights[110].orientation.y, g_globalSpotLights[110].orientation.z, g_globalSpotLights[110].orientation.w);
    fxo_cb_4[938] = float4(g_globalSpotLights[110].lightmaskParams.x, g_globalSpotLights[110].lightmaskParams.y, g_globalSpotLights[110].lightmaskParams.z, g_globalSpotLights[110].lightmaskParams.w);
    fxo_cb_4[939] = float4(g_globalSpotLights[111].position.x, g_globalSpotLights[111].position.y, g_globalSpotLights[111].position.z, g_globalSpotLights[111].position.w);
    fxo_cb_4[940] = float4(g_globalSpotLights[111].colour.x, g_globalSpotLights[111].colour.y, g_globalSpotLights[111].colour.z, g_globalSpotLights[111].colour.w);
    fxo_cb_4[941] = float4(g_globalSpotLights[111].attenuation.x, g_globalSpotLights[111].attenuation.y, g_globalSpotLights[111].attenuation.z, g_globalSpotLights[111].attenuation.w);
    fxo_cb_4[942] = float4(g_globalSpotLights[111].orientation.x, g_globalSpotLights[111].orientation.y, g_globalSpotLights[111].orientation.z, g_globalSpotLights[111].orientation.w);
    fxo_cb_4[943] = float4(g_globalSpotLights[111].lightmaskParams.x, g_globalSpotLights[111].lightmaskParams.y, g_globalSpotLights[111].lightmaskParams.z, g_globalSpotLights[111].lightmaskParams.w);
    fxo_cb_4[944] = float4(g_globalSpotLights[112].position.x, g_globalSpotLights[112].position.y, g_globalSpotLights[112].position.z, g_globalSpotLights[112].position.w);
    fxo_cb_4[945] = float4(g_globalSpotLights[112].colour.x, g_globalSpotLights[112].colour.y, g_globalSpotLights[112].colour.z, g_globalSpotLights[112].colour.w);
    fxo_cb_4[946] = float4(g_globalSpotLights[112].attenuation.x, g_globalSpotLights[112].attenuation.y, g_globalSpotLights[112].attenuation.z, g_globalSpotLights[112].attenuation.w);
    fxo_cb_4[947] = float4(g_globalSpotLights[112].orientation.x, g_globalSpotLights[112].orientation.y, g_globalSpotLights[112].orientation.z, g_globalSpotLights[112].orientation.w);
    fxo_cb_4[948] = float4(g_globalSpotLights[112].lightmaskParams.x, g_globalSpotLights[112].lightmaskParams.y, g_globalSpotLights[112].lightmaskParams.z, g_globalSpotLights[112].lightmaskParams.w);
    fxo_cb_4[949] = float4(g_globalSpotLights[113].position.x, g_globalSpotLights[113].position.y, g_globalSpotLights[113].position.z, g_globalSpotLights[113].position.w);
    fxo_cb_4[950] = float4(g_globalSpotLights[113].colour.x, g_globalSpotLights[113].colour.y, g_globalSpotLights[113].colour.z, g_globalSpotLights[113].colour.w);
    fxo_cb_4[951] = float4(g_globalSpotLights[113].attenuation.x, g_globalSpotLights[113].attenuation.y, g_globalSpotLights[113].attenuation.z, g_globalSpotLights[113].attenuation.w);
    fxo_cb_4[952] = float4(g_globalSpotLights[113].orientation.x, g_globalSpotLights[113].orientation.y, g_globalSpotLights[113].orientation.z, g_globalSpotLights[113].orientation.w);
    fxo_cb_4[953] = float4(g_globalSpotLights[113].lightmaskParams.x, g_globalSpotLights[113].lightmaskParams.y, g_globalSpotLights[113].lightmaskParams.z, g_globalSpotLights[113].lightmaskParams.w);
    fxo_cb_4[954] = float4(g_globalSpotLights[114].position.x, g_globalSpotLights[114].position.y, g_globalSpotLights[114].position.z, g_globalSpotLights[114].position.w);
    fxo_cb_4[955] = float4(g_globalSpotLights[114].colour.x, g_globalSpotLights[114].colour.y, g_globalSpotLights[114].colour.z, g_globalSpotLights[114].colour.w);
    fxo_cb_4[956] = float4(g_globalSpotLights[114].attenuation.x, g_globalSpotLights[114].attenuation.y, g_globalSpotLights[114].attenuation.z, g_globalSpotLights[114].attenuation.w);
    fxo_cb_4[957] = float4(g_globalSpotLights[114].orientation.x, g_globalSpotLights[114].orientation.y, g_globalSpotLights[114].orientation.z, g_globalSpotLights[114].orientation.w);
    fxo_cb_4[958] = float4(g_globalSpotLights[114].lightmaskParams.x, g_globalSpotLights[114].lightmaskParams.y, g_globalSpotLights[114].lightmaskParams.z, g_globalSpotLights[114].lightmaskParams.w);
    fxo_cb_4[959] = float4(g_globalSpotLights[115].position.x, g_globalSpotLights[115].position.y, g_globalSpotLights[115].position.z, g_globalSpotLights[115].position.w);
    fxo_cb_4[960] = float4(g_globalSpotLights[115].colour.x, g_globalSpotLights[115].colour.y, g_globalSpotLights[115].colour.z, g_globalSpotLights[115].colour.w);
    fxo_cb_4[961] = float4(g_globalSpotLights[115].attenuation.x, g_globalSpotLights[115].attenuation.y, g_globalSpotLights[115].attenuation.z, g_globalSpotLights[115].attenuation.w);
    fxo_cb_4[962] = float4(g_globalSpotLights[115].orientation.x, g_globalSpotLights[115].orientation.y, g_globalSpotLights[115].orientation.z, g_globalSpotLights[115].orientation.w);
    fxo_cb_4[963] = float4(g_globalSpotLights[115].lightmaskParams.x, g_globalSpotLights[115].lightmaskParams.y, g_globalSpotLights[115].lightmaskParams.z, g_globalSpotLights[115].lightmaskParams.w);
    fxo_cb_4[964] = float4(g_globalSpotLights[116].position.x, g_globalSpotLights[116].position.y, g_globalSpotLights[116].position.z, g_globalSpotLights[116].position.w);
    fxo_cb_4[965] = float4(g_globalSpotLights[116].colour.x, g_globalSpotLights[116].colour.y, g_globalSpotLights[116].colour.z, g_globalSpotLights[116].colour.w);
    fxo_cb_4[966] = float4(g_globalSpotLights[116].attenuation.x, g_globalSpotLights[116].attenuation.y, g_globalSpotLights[116].attenuation.z, g_globalSpotLights[116].attenuation.w);
    fxo_cb_4[967] = float4(g_globalSpotLights[116].orientation.x, g_globalSpotLights[116].orientation.y, g_globalSpotLights[116].orientation.z, g_globalSpotLights[116].orientation.w);
    fxo_cb_4[968] = float4(g_globalSpotLights[116].lightmaskParams.x, g_globalSpotLights[116].lightmaskParams.y, g_globalSpotLights[116].lightmaskParams.z, g_globalSpotLights[116].lightmaskParams.w);
    fxo_cb_4[969] = float4(g_globalSpotLights[117].position.x, g_globalSpotLights[117].position.y, g_globalSpotLights[117].position.z, g_globalSpotLights[117].position.w);
    fxo_cb_4[970] = float4(g_globalSpotLights[117].colour.x, g_globalSpotLights[117].colour.y, g_globalSpotLights[117].colour.z, g_globalSpotLights[117].colour.w);
    fxo_cb_4[971] = float4(g_globalSpotLights[117].attenuation.x, g_globalSpotLights[117].attenuation.y, g_globalSpotLights[117].attenuation.z, g_globalSpotLights[117].attenuation.w);
    fxo_cb_4[972] = float4(g_globalSpotLights[117].orientation.x, g_globalSpotLights[117].orientation.y, g_globalSpotLights[117].orientation.z, g_globalSpotLights[117].orientation.w);
    fxo_cb_4[973] = float4(g_globalSpotLights[117].lightmaskParams.x, g_globalSpotLights[117].lightmaskParams.y, g_globalSpotLights[117].lightmaskParams.z, g_globalSpotLights[117].lightmaskParams.w);
    fxo_cb_4[974] = float4(g_globalSpotLights[118].position.x, g_globalSpotLights[118].position.y, g_globalSpotLights[118].position.z, g_globalSpotLights[118].position.w);
    fxo_cb_4[975] = float4(g_globalSpotLights[118].colour.x, g_globalSpotLights[118].colour.y, g_globalSpotLights[118].colour.z, g_globalSpotLights[118].colour.w);
    fxo_cb_4[976] = float4(g_globalSpotLights[118].attenuation.x, g_globalSpotLights[118].attenuation.y, g_globalSpotLights[118].attenuation.z, g_globalSpotLights[118].attenuation.w);
    fxo_cb_4[977] = float4(g_globalSpotLights[118].orientation.x, g_globalSpotLights[118].orientation.y, g_globalSpotLights[118].orientation.z, g_globalSpotLights[118].orientation.w);
    fxo_cb_4[978] = float4(g_globalSpotLights[118].lightmaskParams.x, g_globalSpotLights[118].lightmaskParams.y, g_globalSpotLights[118].lightmaskParams.z, g_globalSpotLights[118].lightmaskParams.w);
    fxo_cb_4[979] = float4(g_globalSpotLights[119].position.x, g_globalSpotLights[119].position.y, g_globalSpotLights[119].position.z, g_globalSpotLights[119].position.w);
    fxo_cb_4[980] = float4(g_globalSpotLights[119].colour.x, g_globalSpotLights[119].colour.y, g_globalSpotLights[119].colour.z, g_globalSpotLights[119].colour.w);
    fxo_cb_4[981] = float4(g_globalSpotLights[119].attenuation.x, g_globalSpotLights[119].attenuation.y, g_globalSpotLights[119].attenuation.z, g_globalSpotLights[119].attenuation.w);
    fxo_cb_4[982] = float4(g_globalSpotLights[119].orientation.x, g_globalSpotLights[119].orientation.y, g_globalSpotLights[119].orientation.z, g_globalSpotLights[119].orientation.w);
    fxo_cb_4[983] = float4(g_globalSpotLights[119].lightmaskParams.x, g_globalSpotLights[119].lightmaskParams.y, g_globalSpotLights[119].lightmaskParams.z, g_globalSpotLights[119].lightmaskParams.w);
    fxo_cb_4[984] = float4(g_globalSpotLights[120].position.x, g_globalSpotLights[120].position.y, g_globalSpotLights[120].position.z, g_globalSpotLights[120].position.w);
    fxo_cb_4[985] = float4(g_globalSpotLights[120].colour.x, g_globalSpotLights[120].colour.y, g_globalSpotLights[120].colour.z, g_globalSpotLights[120].colour.w);
    fxo_cb_4[986] = float4(g_globalSpotLights[120].attenuation.x, g_globalSpotLights[120].attenuation.y, g_globalSpotLights[120].attenuation.z, g_globalSpotLights[120].attenuation.w);
    fxo_cb_4[987] = float4(g_globalSpotLights[120].orientation.x, g_globalSpotLights[120].orientation.y, g_globalSpotLights[120].orientation.z, g_globalSpotLights[120].orientation.w);
    fxo_cb_4[988] = float4(g_globalSpotLights[120].lightmaskParams.x, g_globalSpotLights[120].lightmaskParams.y, g_globalSpotLights[120].lightmaskParams.z, g_globalSpotLights[120].lightmaskParams.w);
    fxo_cb_4[989] = float4(g_globalSpotLights[121].position.x, g_globalSpotLights[121].position.y, g_globalSpotLights[121].position.z, g_globalSpotLights[121].position.w);
    fxo_cb_4[990] = float4(g_globalSpotLights[121].colour.x, g_globalSpotLights[121].colour.y, g_globalSpotLights[121].colour.z, g_globalSpotLights[121].colour.w);
    fxo_cb_4[991] = float4(g_globalSpotLights[121].attenuation.x, g_globalSpotLights[121].attenuation.y, g_globalSpotLights[121].attenuation.z, g_globalSpotLights[121].attenuation.w);
    fxo_cb_4[992] = float4(g_globalSpotLights[121].orientation.x, g_globalSpotLights[121].orientation.y, g_globalSpotLights[121].orientation.z, g_globalSpotLights[121].orientation.w);
    fxo_cb_4[993] = float4(g_globalSpotLights[121].lightmaskParams.x, g_globalSpotLights[121].lightmaskParams.y, g_globalSpotLights[121].lightmaskParams.z, g_globalSpotLights[121].lightmaskParams.w);
    fxo_cb_4[994] = float4(g_globalSpotLights[122].position.x, g_globalSpotLights[122].position.y, g_globalSpotLights[122].position.z, g_globalSpotLights[122].position.w);
    fxo_cb_4[995] = float4(g_globalSpotLights[122].colour.x, g_globalSpotLights[122].colour.y, g_globalSpotLights[122].colour.z, g_globalSpotLights[122].colour.w);
    fxo_cb_4[996] = float4(g_globalSpotLights[122].attenuation.x, g_globalSpotLights[122].attenuation.y, g_globalSpotLights[122].attenuation.z, g_globalSpotLights[122].attenuation.w);
    fxo_cb_4[997] = float4(g_globalSpotLights[122].orientation.x, g_globalSpotLights[122].orientation.y, g_globalSpotLights[122].orientation.z, g_globalSpotLights[122].orientation.w);
    fxo_cb_4[998] = float4(g_globalSpotLights[122].lightmaskParams.x, g_globalSpotLights[122].lightmaskParams.y, g_globalSpotLights[122].lightmaskParams.z, g_globalSpotLights[122].lightmaskParams.w);
    fxo_cb_4[999] = float4(g_globalSpotLights[123].position.x, g_globalSpotLights[123].position.y, g_globalSpotLights[123].position.z, g_globalSpotLights[123].position.w);
    fxo_cb_4[1000] = float4(g_globalSpotLights[123].colour.x, g_globalSpotLights[123].colour.y, g_globalSpotLights[123].colour.z, g_globalSpotLights[123].colour.w);
    fxo_cb_4[1001] = float4(g_globalSpotLights[123].attenuation.x, g_globalSpotLights[123].attenuation.y, g_globalSpotLights[123].attenuation.z, g_globalSpotLights[123].attenuation.w);
    fxo_cb_4[1002] = float4(g_globalSpotLights[123].orientation.x, g_globalSpotLights[123].orientation.y, g_globalSpotLights[123].orientation.z, g_globalSpotLights[123].orientation.w);
    fxo_cb_4[1003] = float4(g_globalSpotLights[123].lightmaskParams.x, g_globalSpotLights[123].lightmaskParams.y, g_globalSpotLights[123].lightmaskParams.z, g_globalSpotLights[123].lightmaskParams.w);
    fxo_cb_4[1004] = float4(g_globalSpotLights[124].position.x, g_globalSpotLights[124].position.y, g_globalSpotLights[124].position.z, g_globalSpotLights[124].position.w);
    fxo_cb_4[1005] = float4(g_globalSpotLights[124].colour.x, g_globalSpotLights[124].colour.y, g_globalSpotLights[124].colour.z, g_globalSpotLights[124].colour.w);
    fxo_cb_4[1006] = float4(g_globalSpotLights[124].attenuation.x, g_globalSpotLights[124].attenuation.y, g_globalSpotLights[124].attenuation.z, g_globalSpotLights[124].attenuation.w);
    fxo_cb_4[1007] = float4(g_globalSpotLights[124].orientation.x, g_globalSpotLights[124].orientation.y, g_globalSpotLights[124].orientation.z, g_globalSpotLights[124].orientation.w);
    fxo_cb_4[1008] = float4(g_globalSpotLights[124].lightmaskParams.x, g_globalSpotLights[124].lightmaskParams.y, g_globalSpotLights[124].lightmaskParams.z, g_globalSpotLights[124].lightmaskParams.w);
    fxo_cb_4[1009] = float4(g_globalSpotLights[125].position.x, g_globalSpotLights[125].position.y, g_globalSpotLights[125].position.z, g_globalSpotLights[125].position.w);
    fxo_cb_4[1010] = float4(g_globalSpotLights[125].colour.x, g_globalSpotLights[125].colour.y, g_globalSpotLights[125].colour.z, g_globalSpotLights[125].colour.w);
    fxo_cb_4[1011] = float4(g_globalSpotLights[125].attenuation.x, g_globalSpotLights[125].attenuation.y, g_globalSpotLights[125].attenuation.z, g_globalSpotLights[125].attenuation.w);
    fxo_cb_4[1012] = float4(g_globalSpotLights[125].orientation.x, g_globalSpotLights[125].orientation.y, g_globalSpotLights[125].orientation.z, g_globalSpotLights[125].orientation.w);
    fxo_cb_4[1013] = float4(g_globalSpotLights[125].lightmaskParams.x, g_globalSpotLights[125].lightmaskParams.y, g_globalSpotLights[125].lightmaskParams.z, g_globalSpotLights[125].lightmaskParams.w);
    fxo_cb_4[1014] = float4(g_globalSpotLights[126].position.x, g_globalSpotLights[126].position.y, g_globalSpotLights[126].position.z, g_globalSpotLights[126].position.w);
    fxo_cb_4[1015] = float4(g_globalSpotLights[126].colour.x, g_globalSpotLights[126].colour.y, g_globalSpotLights[126].colour.z, g_globalSpotLights[126].colour.w);
    fxo_cb_4[1016] = float4(g_globalSpotLights[126].attenuation.x, g_globalSpotLights[126].attenuation.y, g_globalSpotLights[126].attenuation.z, g_globalSpotLights[126].attenuation.w);
    fxo_cb_4[1017] = float4(g_globalSpotLights[126].orientation.x, g_globalSpotLights[126].orientation.y, g_globalSpotLights[126].orientation.z, g_globalSpotLights[126].orientation.w);
    fxo_cb_4[1018] = float4(g_globalSpotLights[126].lightmaskParams.x, g_globalSpotLights[126].lightmaskParams.y, g_globalSpotLights[126].lightmaskParams.z, g_globalSpotLights[126].lightmaskParams.w);
    fxo_cb_4[1019] = float4(g_globalSpotLights[127].position.x, g_globalSpotLights[127].position.y, g_globalSpotLights[127].position.z, g_globalSpotLights[127].position.w);
    fxo_cb_4[1020] = float4(g_globalSpotLights[127].colour.x, g_globalSpotLights[127].colour.y, g_globalSpotLights[127].colour.z, g_globalSpotLights[127].colour.w);
    fxo_cb_4[1021] = float4(g_globalSpotLights[127].attenuation.x, g_globalSpotLights[127].attenuation.y, g_globalSpotLights[127].attenuation.z, g_globalSpotLights[127].attenuation.w);
    fxo_cb_4[1022] = float4(g_globalSpotLights[127].orientation.x, g_globalSpotLights[127].orientation.y, g_globalSpotLights[127].orientation.z, g_globalSpotLights[127].orientation.w);
    fxo_cb_4[1023] = float4(g_globalSpotLights[127].lightmaskParams.x, g_globalSpotLights[127].lightmaskParams.y, g_globalSpotLights[127].lightmaskParams.z, g_globalSpotLights[127].lightmaskParams.w);

    r0.x = asuint(((uint4(groupThreadID, 0u).xxxx * (4u).xxxx) + uint4(groupThreadID, 0u).yyyy)).x;

    if (asuint((groupIndex.xxxx).x) == 0u) {
        r0.yz = asuint((asfloat(((asint(uint4(groupID, 0u).xxyx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).yz;
        r0.y = ((r0.zzzz & r0.yyyy)).y;

        if (asuint((r0.yyyy).x) != 0u) {
            g_lightCountList[uint2(0u, 0u)] = (uint4(0u, 0u, 0u, 0u)).x;
        }

        r0.y = asuint(((0.0f).xxxx)).y;

        while (true) {
            r0.z = asuint((float4(asint(r0.yyyy)))).z;
            r0.z = asuint((asfloat(((asfloat(r0.zzzz) >= (16.0f).xxxx)) ? 0xffffffffu : 0u))).z;

            if (asuint((r0.zzzz).x) != 0u) {
                break;
            }

            fxo_shared_0_2[asuint(r0.yyyy).x].words[(0u >> 2u) + 0u] = asuint((0u).xxxx).x;
            fxo_shared_0_4[asuint(r0.yyyy).x].words[(0u >> 2u) + 0u] = asuint((0u).xxxx).x;
            r0.y = (asint((r0.yyyy + (1u).xxxx))).y;
        }
    }

    GroupMemoryBarrierWithGroupSync();

    precise float4 fxo_tmp_precise_s1 = mad(float4(g_clusterShadingParams.x, g_clusterShadingParams.y, g_clusterShadingParams.z, g_clusterShadingParams.w).zzzz, (0.06f).xxxx, (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    uint fxo_tmp_expr_s3 = asuint(fxo_tmp_ssa_s2).z;
    uint4 fxo_tmp_ssa_s4 = asuint((log2(asfloat(uint4(fxo_tmp_expr_s3, fxo_tmp_expr_s3, fxo_tmp_expr_s3, fxo_tmp_expr_s3)))));
    precise float4 fxo_tmp_precise_s5 = (asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)) * (0.6931472f).xxxx);
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    uint fxo_tmp_expr_s7 = asuint(fxo_tmp_ssa_s6).z;
    uint4 fxo_tmp_ssa_s8 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s7, fxo_tmp_expr_s7, fxo_tmp_expr_s7, fxo_tmp_expr_s7)))));
    precise float4 fxo_tmp_precise_s9 = (asfloat(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)) * (16.0f).xxxx);
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    uint4 fxo_tmp_ssa_s11 = asuint((float4(uint4(groupThreadID, 0u).zzzz)));
    uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s10).z;
    precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w)) / asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
    uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
    uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s14).w;
    precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) * (1.442695f).xxxx);
    uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
    uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s17).w;
    uint4 fxo_tmp_ssa_s19 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18)))));
    precise float4 fxo_tmp_precise_s20 = (asfloat(uint4(fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w)) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
    uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s21).w;
    precise float4 fxo_tmp_precise_s23 = (asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22)) * (16.666668f).xxxx);
    uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
    uint4 fxo_expr_6 = uint4(groupThreadID, 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6.zzzz);
    bool4 fxo_expr_8 = (fxo_expr_7 >= asuint((1u).xxxx));
    float4 fxo_expr_9 = asfloat((fxo_expr_8) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_243_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_9).y, asuint(fxo_expr_9).y, asuint(fxo_expr_9).y, asuint(fxo_expr_9).y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s24).w, asuint(fxo_tmp_ssa_s24).w, asuint(fxo_tmp_ssa_s24).w, asuint(fxo_tmp_ssa_s24).w)) : (-0.01f).xxxx));
    uint4 fxo_expr_10 = uint4(groupThreadID, 0u);
    uint4 fxo_expr_11 = (fxo_expr_10.zzzz + (1u).xxxx);
    uint4 fxo_ssa_258_0 = asuint((float4(uint4(asint(fxo_expr_11).w, asint(fxo_expr_11).w, asint(fxo_expr_11).w, asint(fxo_expr_11).w))));
    precise float4 fxo_precise_263 = (asfloat(uint4(fxo_ssa_258_0.w, fxo_ssa_258_0.w, fxo_ssa_258_0.w, fxo_ssa_258_0.w)) / asfloat(uint4(asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).z)));
    uint4 fxo_ssa_263_0 = asuint((fxo_precise_263));
    precise float4 fxo_precise_270 = (asfloat(uint4(asuint(fxo_ssa_263_0).z, asuint(fxo_ssa_263_0).z, asuint(fxo_ssa_263_0).z, asuint(fxo_ssa_263_0).z)) * (1.442695f).xxxx);
    uint4 fxo_ssa_270_0 = asuint((fxo_precise_270));
    uint4 fxo_ssa_277_0 = asuint((exp2(asfloat(uint4(asuint(fxo_ssa_270_0).z, asuint(fxo_ssa_270_0).z, asuint(fxo_ssa_270_0).z, asuint(fxo_ssa_270_0).z)))));
    precise float4 fxo_precise_282 = (asfloat(uint4(fxo_ssa_277_0.z, fxo_ssa_277_0.z, fxo_ssa_277_0.z, fxo_ssa_277_0.z)) + (-1.0f).xxxx);
    uint4 fxo_ssa_282_0 = asuint((fxo_precise_282));
    precise float4 fxo_precise_289 = (asfloat(uint4(asuint(fxo_ssa_282_0).z, asuint(fxo_ssa_282_0).z, asuint(fxo_ssa_282_0).z, asuint(fxo_ssa_282_0).z)) * (16.666668f).xxxx);
    uint4 fxo_ssa_289_0 = asuint((fxo_precise_289));
    uint4 fxo_tmp_ssa_s41 = asuint((float4(uint4(groupID, 0u).xyxx)));
    uint4 fxo_tmp_ssa_s42 = asuint((float4(g_shadowBias, asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW).wwww));
    uint4 fxo_tmp_ssa_s43 = asuint((float4(g_clusterScreenSizeH, asfloat(g_numBlocksInRow), 0.0f, 0.0f).xxxx));
    precise float4 fxo_tmp_precise_s44 = (asfloat(uint4(fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s43.w)) / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxy);
    precise float4 fxo_tmp_precise_s45 = (asfloat(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.y, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.y)) + float4(1.0f, 1.0f, 0.5f, 0.5f));
    precise float4 fxo_tmp_precise_s46 = (asfloat(uint4(fxo_tmp_ssa_s41.y, fxo_tmp_ssa_s41.y, fxo_tmp_ssa_s41.y, fxo_tmp_ssa_s41.x)) + float4(0.0f, 0.0f, 1.0f, 1.0f));
    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
    precise float4 fxo_precise_340 = (asfloat(uint4(fxo_ssa_243_0.y, fxo_ssa_243_0.y, fxo_ssa_243_0.y, fxo_ssa_243_0.y)) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
    uint4 fxo_ssa_340_0 = asuint((fxo_precise_340));
    precise float4 fxo_tmp_precise_s50 = mad(asfloat(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.y, fxo_tmp_ssa_s41.x, asuint(fxo_tmp_ssa_s47).z)), fxo_tmp_precise_s44.zwzw, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxy));
    precise float4 fxo_precise_359 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(asuint(fxo_ssa_340_0).w, asuint(fxo_ssa_340_0).w, asuint(fxo_ssa_340_0).w, asuint(fxo_ssa_340_0).w)));
    uint4 fxo_ssa_359_0 = asuint((fxo_precise_359));
    precise float4 fxo_tmp_precise_s53 = (fxo_tmp_precise_s50.yyyy * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s54 = mad(fxo_tmp_precise_s50.xxxx, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s53);
    precise float4 fxo_precise_387 = mad(asfloat(uint4(asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s54);
    precise float4 fxo_precise_397 = (fxo_precise_387 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_405 = (fxo_precise_397.xyzx / fxo_precise_397.wwww);
    uint4 fxo_ssa_405_0 = asuint((fxo_precise_405));
    precise float4 fxo_precise_412 = (asfloat(uint4(asuint(fxo_ssa_405_0).y, asuint(fxo_ssa_405_0).y, asuint(fxo_ssa_405_0).y, asuint(fxo_ssa_405_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_412_0 = asuint((fxo_precise_412));
    precise float4 fxo_precise_420 = mad(asfloat(uint4(asuint(fxo_ssa_405_0).x, asuint(fxo_ssa_405_0).x, asuint(fxo_ssa_405_0).x, asuint(fxo_ssa_405_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_412_0).x, asuint(fxo_ssa_412_0).y, asuint(fxo_ssa_412_0).x, asuint(fxo_ssa_412_0).z)));
    uint4 fxo_ssa_420_0 = asuint((fxo_precise_420));
    precise float4 fxo_precise_430 = mad(asfloat(uint4(asuint(fxo_ssa_405_0).z, asuint(fxo_ssa_405_0).z, asuint(fxo_ssa_405_0).z, asuint(fxo_ssa_405_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_420_0).x, asuint(fxo_ssa_420_0).y, asuint(fxo_ssa_420_0).w, asuint(fxo_ssa_420_0).x)));
    uint4 fxo_ssa_430_0 = asuint((fxo_precise_430));
    precise float4 fxo_precise_440 = (asfloat(uint4(asuint(fxo_ssa_430_0).x, asuint(fxo_ssa_430_0).y, asuint(fxo_ssa_430_0).z, asuint(fxo_ssa_430_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_440_0 = asuint((fxo_precise_440));
    precise float4 fxo_precise_448 = (asfloat(uint4(asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z)) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
    uint4 fxo_ssa_448_0 = asuint((fxo_precise_448));
    precise float4 fxo_precise_456 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(asuint(fxo_ssa_448_0).z, asuint(fxo_ssa_448_0).z, asuint(fxo_ssa_448_0).z, asuint(fxo_ssa_448_0).z)));
    uint4 fxo_ssa_456_0 = asuint((fxo_precise_456));
    precise float4 fxo_precise_466 = mad(asfloat(uint4(asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s54);
    precise float4 fxo_precise_476 = (fxo_precise_466 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_484 = (fxo_precise_476.xyzx / fxo_precise_476.wwww);
    uint4 fxo_ssa_484_0 = asuint((fxo_precise_484));
    precise float4 fxo_precise_491 = (asfloat(uint4(asuint(fxo_ssa_484_0).y, asuint(fxo_ssa_484_0).y, asuint(fxo_ssa_484_0).y, asuint(fxo_ssa_484_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]));
    precise float4 fxo_precise_499 = mad(asfloat(uint4(asuint(fxo_ssa_484_0).x, asuint(fxo_ssa_484_0).x, asuint(fxo_ssa_484_0).x, asuint(fxo_ssa_484_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]), fxo_precise_491);
    precise float4 fxo_precise_509 = mad(asfloat(uint4(asuint(fxo_ssa_484_0).z, asuint(fxo_ssa_484_0).z, asuint(fxo_ssa_484_0).z, asuint(fxo_ssa_484_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]), fxo_precise_499);
    precise float4 fxo_precise_519 = (fxo_precise_509 + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]));
    precise float4 fxo_tmp_precise_s79 = (fxo_tmp_precise_s50.wwww * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s80 = mad(fxo_tmp_precise_s50.zzzz, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s79);
    precise float4 fxo_precise_545 = mad(asfloat(uint4(asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s80);
    precise float4 fxo_precise_555 = (fxo_precise_545 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_563 = (fxo_precise_555.xyzx / fxo_precise_555.wwww);
    uint4 fxo_ssa_563_0 = asuint((fxo_precise_563));
    precise float4 fxo_precise_570 = (asfloat(uint4(asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_570_0 = asuint((fxo_precise_570));
    precise float4 fxo_precise_578 = mad(asfloat(uint4(asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_570_0).x, asuint(fxo_ssa_570_0).y, asuint(fxo_ssa_570_0).x, asuint(fxo_ssa_570_0).z)));
    uint4 fxo_ssa_578_0 = asuint((fxo_precise_578));
    precise float4 fxo_precise_588 = mad(asfloat(uint4(asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_578_0).x, asuint(fxo_ssa_578_0).y, asuint(fxo_ssa_578_0).w, asuint(fxo_ssa_578_0).x)));
    uint4 fxo_ssa_588_0 = asuint((fxo_precise_588));
    precise float4 fxo_precise_598 = (asfloat(uint4(asuint(fxo_ssa_588_0).x, asuint(fxo_ssa_588_0).y, asuint(fxo_ssa_588_0).z, asuint(fxo_ssa_588_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_598_0 = asuint((fxo_precise_598));
    precise float4 fxo_precise_606 = mad(asfloat(uint4(asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s80);
    precise float4 fxo_precise_616 = (fxo_precise_606 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_624 = (fxo_precise_616.xyzx / fxo_precise_616.wwww);
    uint4 fxo_ssa_624_0 = asuint((fxo_precise_624));
    precise float4 fxo_precise_631 = (asfloat(uint4(asuint(fxo_ssa_624_0).y, asuint(fxo_ssa_624_0).y, asuint(fxo_ssa_624_0).y, asuint(fxo_ssa_624_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_631_0 = asuint((fxo_precise_631));
    precise float4 fxo_precise_639 = mad(asfloat(uint4(asuint(fxo_ssa_624_0).x, asuint(fxo_ssa_624_0).x, asuint(fxo_ssa_624_0).x, asuint(fxo_ssa_624_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_631_0).x, asuint(fxo_ssa_631_0).y, asuint(fxo_ssa_631_0).x, asuint(fxo_ssa_631_0).z)));
    uint4 fxo_ssa_639_0 = asuint((fxo_precise_639));
    precise float4 fxo_precise_649 = mad(asfloat(uint4(asuint(fxo_ssa_624_0).z, asuint(fxo_ssa_624_0).z, asuint(fxo_ssa_624_0).z, asuint(fxo_ssa_624_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_639_0).x, asuint(fxo_ssa_639_0).y, asuint(fxo_ssa_639_0).w, asuint(fxo_ssa_639_0).x)));
    uint4 fxo_ssa_649_0 = asuint((fxo_precise_649));
    precise float4 fxo_precise_659 = (asfloat(uint4(asuint(fxo_ssa_649_0).x, asuint(fxo_ssa_649_0).y, asuint(fxo_ssa_649_0).z, asuint(fxo_ssa_649_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_659_0 = asuint((fxo_precise_659));
    precise float4 fxo_tmp_precise_s105 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).w, fxo_tmp_ssa_s41.y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).w)), fxo_tmp_precise_s44.zwzz, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
    precise float4 fxo_tmp_precise_s107 = (asfloat(uint4(asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).y)) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s108 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).x)), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s107);
    precise float4 fxo_precise_696 = mad(asfloat(uint4(asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s108);
    precise float4 fxo_precise_706 = (fxo_precise_696 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_714 = (fxo_precise_706.xyzx / fxo_precise_706.wwww);
    uint4 fxo_ssa_714_0 = asuint((fxo_precise_714));
    precise float4 fxo_precise_721 = (asfloat(uint4(asuint(fxo_ssa_714_0).y, asuint(fxo_ssa_714_0).y, asuint(fxo_ssa_714_0).y, asuint(fxo_ssa_714_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_721_0 = asuint((fxo_precise_721));
    precise float4 fxo_precise_729 = mad(asfloat(uint4(asuint(fxo_ssa_714_0).x, asuint(fxo_ssa_714_0).x, asuint(fxo_ssa_714_0).x, asuint(fxo_ssa_714_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_721_0).x, asuint(fxo_ssa_721_0).y, asuint(fxo_ssa_721_0).x, asuint(fxo_ssa_721_0).z)));
    uint4 fxo_ssa_729_0 = asuint((fxo_precise_729));
    precise float4 fxo_precise_739 = mad(asfloat(uint4(asuint(fxo_ssa_714_0).z, asuint(fxo_ssa_714_0).z, asuint(fxo_ssa_714_0).z, asuint(fxo_ssa_714_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_729_0).x, asuint(fxo_ssa_729_0).y, asuint(fxo_ssa_729_0).w, asuint(fxo_ssa_729_0).x)));
    uint4 fxo_ssa_739_0 = asuint((fxo_precise_739));
    precise float4 fxo_precise_749 = (asfloat(uint4(asuint(fxo_ssa_739_0).x, asuint(fxo_ssa_739_0).y, asuint(fxo_ssa_739_0).z, asuint(fxo_ssa_739_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_749_0 = asuint((fxo_precise_749));
    precise float4 fxo_precise_757 = mad(asfloat(uint4(asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s108);
    precise float4 fxo_precise_767 = (fxo_precise_757 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_775 = (fxo_precise_767.xyzx / fxo_precise_767.wwww);
    uint4 fxo_ssa_775_0 = asuint((fxo_precise_775));
    precise float4 fxo_precise_782 = (asfloat(uint4(asuint(fxo_ssa_775_0).y, asuint(fxo_ssa_775_0).y, asuint(fxo_ssa_775_0).y, asuint(fxo_ssa_775_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]));
    precise float4 fxo_precise_790 = mad(asfloat(uint4(asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]), fxo_precise_782);
    precise float4 fxo_precise_800 = mad(asfloat(uint4(asuint(fxo_ssa_775_0).z, asuint(fxo_ssa_775_0).z, asuint(fxo_ssa_775_0).z, asuint(fxo_ssa_775_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]), fxo_precise_790);
    precise float4 fxo_precise_810 = (fxo_precise_800 + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]));
    precise float4 fxo_tmp_precise_s129 = mad(fxo_tmp_precise_s45, fxo_tmp_precise_s44, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxy));
    precise float4 fxo_tmp_precise_s130 = (fxo_tmp_precise_s129.yyyy * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s131 = mad(fxo_tmp_precise_s129.xxxx, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s130);
    precise float4 fxo_precise_847 = mad(asfloat(uint4(asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s131);
    precise float4 fxo_precise_857 = (fxo_precise_847 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_865 = (fxo_precise_857.xyzx / fxo_precise_857.wwww);
    uint4 fxo_ssa_865_0 = asuint((fxo_precise_865));
    precise float4 fxo_precise_872 = (asfloat(uint4(asuint(fxo_ssa_865_0).y, asuint(fxo_ssa_865_0).y, asuint(fxo_ssa_865_0).y, asuint(fxo_ssa_865_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_872_0 = asuint((fxo_precise_872));
    precise float4 fxo_precise_880 = mad(asfloat(uint4(asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_872_0).x, asuint(fxo_ssa_872_0).y, asuint(fxo_ssa_872_0).x, asuint(fxo_ssa_872_0).z)));
    uint4 fxo_ssa_880_0 = asuint((fxo_precise_880));
    precise float4 fxo_precise_890 = mad(asfloat(uint4(asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_880_0).x, asuint(fxo_ssa_880_0).y, asuint(fxo_ssa_880_0).w, asuint(fxo_ssa_880_0).x)));
    uint4 fxo_ssa_890_0 = asuint((fxo_precise_890));
    precise float4 fxo_precise_900 = (asfloat(uint4(asuint(fxo_ssa_890_0).x, asuint(fxo_ssa_890_0).y, asuint(fxo_ssa_890_0).z, asuint(fxo_ssa_890_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_900_0 = asuint((fxo_precise_900));
    precise float4 fxo_precise_908 = mad(asfloat(uint4(asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s131);
    precise float4 fxo_precise_918 = (fxo_precise_908 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_926 = (fxo_precise_918.xyzx / fxo_precise_918.wwww);
    uint4 fxo_ssa_926_0 = asuint((fxo_precise_926));
    precise float4 fxo_precise_933 = (asfloat(uint4(asuint(fxo_ssa_926_0).y, asuint(fxo_ssa_926_0).y, asuint(fxo_ssa_926_0).y, asuint(fxo_ssa_926_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_933_0 = asuint((fxo_precise_933));
    precise float4 fxo_precise_941 = mad(asfloat(uint4(asuint(fxo_ssa_926_0).x, asuint(fxo_ssa_926_0).x, asuint(fxo_ssa_926_0).x, asuint(fxo_ssa_926_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_933_0).x, asuint(fxo_ssa_933_0).y, asuint(fxo_ssa_933_0).x, asuint(fxo_ssa_933_0).z)));
    uint4 fxo_ssa_941_0 = asuint((fxo_precise_941));
    precise float4 fxo_precise_951 = mad(asfloat(uint4(asuint(fxo_ssa_926_0).z, asuint(fxo_ssa_926_0).z, asuint(fxo_ssa_926_0).z, asuint(fxo_ssa_926_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).w, asuint(fxo_ssa_941_0).x)));
    uint4 fxo_ssa_951_0 = asuint((fxo_precise_951));
    precise float4 fxo_precise_961 = (asfloat(uint4(asuint(fxo_ssa_951_0).x, asuint(fxo_ssa_951_0).y, asuint(fxo_ssa_951_0).z, asuint(fxo_ssa_951_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_961_0 = asuint((fxo_precise_961));
    precise float4 fxo_tmp_precise_s156 = (fxo_tmp_precise_s129.wwww * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s157 = mad(fxo_tmp_precise_s129.zzzz, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s156);
    precise float4 fxo_precise_987 = mad(asfloat(uint4(asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w, asuint(fxo_ssa_359_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s157);
    precise float4 fxo_precise_997 = (fxo_precise_987 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_1005 = (fxo_precise_997.xyzx / fxo_precise_997.wwww);
    uint4 fxo_ssa_1005_0 = asuint((fxo_precise_1005));
    uint fxo_expr_12 = asuint(fxo_ssa_1005_0).y;
    precise float4 fxo_precise_1012 = (asfloat(uint4(fxo_expr_12, fxo_expr_12, fxo_expr_12, fxo_expr_12)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_1012_0 = asuint((fxo_precise_1012));
    uint fxo_expr_13 = asuint(fxo_ssa_1005_0).x;
    precise float4 fxo_precise_1020 = mad(asfloat(uint4(fxo_expr_13, fxo_expr_13, fxo_expr_13, fxo_expr_13)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_1012_0).x, asuint(fxo_ssa_1012_0).y, asuint(fxo_ssa_1012_0).x, asuint(fxo_ssa_1012_0).z)));
    uint4 fxo_ssa_1020_0 = asuint((fxo_precise_1020));
    uint fxo_expr_14 = asuint(fxo_ssa_1005_0).z;
    precise float4 fxo_precise_1030 = mad(asfloat(uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1020_0).x, asuint(fxo_ssa_1020_0).y, asuint(fxo_ssa_1020_0).w, asuint(fxo_ssa_1020_0).x)));
    uint4 fxo_ssa_1030_0 = asuint((fxo_precise_1030));
    precise float4 fxo_precise_1040 = (asfloat(uint4(asuint(fxo_ssa_1030_0).x, asuint(fxo_ssa_1030_0).y, asuint(fxo_ssa_1030_0).z, asuint(fxo_ssa_1030_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_1040_0 = asuint((fxo_precise_1040));
    precise float4 fxo_precise_1048 = mad(asfloat(uint4(asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z, asuint(fxo_ssa_456_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s157);
    precise float4 fxo_precise_1058 = (fxo_precise_1048 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_1066 = (fxo_precise_1058.xyzx / fxo_precise_1058.wwww);
    uint4 fxo_ssa_1066_0 = asuint((fxo_precise_1066));
    uint fxo_expr_15 = asuint(fxo_ssa_1066_0).y;
    precise float4 fxo_precise_1073 = (asfloat(uint4(fxo_expr_15, fxo_expr_15, fxo_expr_15, fxo_expr_15)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_1073_0 = asuint((fxo_precise_1073));
    uint fxo_expr_16 = asuint(fxo_ssa_1066_0).x;
    precise float4 fxo_precise_1081 = mad(asfloat(uint4(fxo_expr_16, fxo_expr_16, fxo_expr_16, fxo_expr_16)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_1073_0).x, asuint(fxo_ssa_1073_0).y, asuint(fxo_ssa_1073_0).x, asuint(fxo_ssa_1073_0).z)));
    uint4 fxo_ssa_1081_0 = asuint((fxo_precise_1081));
    uint fxo_expr_17 = asuint(fxo_ssa_1066_0).z;
    precise float4 fxo_precise_1091 = mad(asfloat(uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1081_0).x, asuint(fxo_ssa_1081_0).y, asuint(fxo_ssa_1081_0).w, asuint(fxo_ssa_1081_0).x)));
    uint4 fxo_ssa_1091_0 = asuint((fxo_precise_1091));
    precise float4 fxo_precise_1101 = (asfloat(uint4(asuint(fxo_ssa_1091_0).x, asuint(fxo_ssa_1091_0).y, asuint(fxo_ssa_1091_0).z, asuint(fxo_ssa_1091_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_1101_0 = asuint((fxo_precise_1101));
    uint4 fxo_ssa_1109_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_440_0).x, asuint(fxo_ssa_440_0).x, asuint(fxo_ssa_440_0).x, asuint(fxo_ssa_440_0).y)), float4(0.0f, 0.0f, -9999.0f, -9999.0f))));
    uint4 fxo_ssa_1119_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_440_0).x, asuint(fxo_ssa_440_0).y, asuint(fxo_ssa_440_0).x, asuint(fxo_ssa_440_0).x)), float4(9999.0f, 9999.0f, 0.0f, 0.0f))));
    uint4 fxo_ssa_1129_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z)) >= asfloat(uint4(asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1136_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1129_0.w, fxo_ssa_1129_0.w, fxo_ssa_1129_0.w, fxo_ssa_1129_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z)) : asfloat(uint4(asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z, asuint(fxo_ssa_289_0).z))));
    uint4 fxo_ssa_1145_0 = asuint((asfloat(((asfloat(uint4(fxo_ssa_243_0.y, fxo_ssa_243_0.y, fxo_ssa_243_0.y, fxo_ssa_243_0.y)) >= asfloat(uint4(asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1152_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1145_0.w, fxo_ssa_1145_0.w, fxo_ssa_1145_0.w, fxo_ssa_1145_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).z)) : asfloat(uint4(fxo_ssa_243_0.y, fxo_ssa_243_0.y, fxo_ssa_243_0.y, fxo_ssa_243_0.y))));
    uint4 fxo_ssa_1161_0 = asuint((max(asfloat(uint4(fxo_ssa_1109_0.z, fxo_ssa_1109_0.z, fxo_ssa_1109_0.z, fxo_ssa_1109_0.w)), asfloat(uint4(asuint(fxo_ssa_598_0).x, asuint(fxo_ssa_598_0).x, asuint(fxo_ssa_598_0).x, asuint(fxo_ssa_598_0).y)))));
    uint4 fxo_ssa_1168_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_598_0).x, asuint(fxo_ssa_598_0).y, asuint(fxo_ssa_598_0).x, asuint(fxo_ssa_598_0).x)), asfloat(uint4(fxo_ssa_1119_0.x, fxo_ssa_1119_0.y, fxo_ssa_1119_0.x, fxo_ssa_1119_0.x)))));
    uint4 fxo_ssa_1175_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z)) >= asfloat(uint4(fxo_ssa_1136_0.z, fxo_ssa_1136_0.z, fxo_ssa_1136_0.z, fxo_ssa_1136_0.z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1182_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1175_0.w, fxo_ssa_1175_0.w, fxo_ssa_1175_0.w, fxo_ssa_1175_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z)) : asfloat(uint4(fxo_ssa_1136_0.z, fxo_ssa_1136_0.z, fxo_ssa_1136_0.z, fxo_ssa_1136_0.z))));
    uint4 fxo_ssa_1191_0 = asuint((asfloat(((asfloat(uint4(fxo_ssa_1152_0.y, fxo_ssa_1152_0.y, fxo_ssa_1152_0.y, fxo_ssa_1152_0.y)) >= asfloat(uint4(asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1198_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1191_0.w, fxo_ssa_1191_0.w, fxo_ssa_1191_0.w, fxo_ssa_1191_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).z)) : asfloat(uint4(fxo_ssa_1152_0.y, fxo_ssa_1152_0.y, fxo_ssa_1152_0.y, fxo_ssa_1152_0.y))));
    uint4 fxo_ssa_1207_0 = asuint((max(asfloat(uint4(fxo_ssa_1161_0.z, fxo_ssa_1161_0.z, fxo_ssa_1161_0.z, fxo_ssa_1161_0.w)), asfloat(uint4(asuint(fxo_ssa_749_0).x, asuint(fxo_ssa_749_0).x, asuint(fxo_ssa_749_0).x, asuint(fxo_ssa_749_0).y)))));
    uint4 fxo_ssa_1214_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_749_0).x, asuint(fxo_ssa_749_0).y, asuint(fxo_ssa_749_0).x, asuint(fxo_ssa_749_0).x)), asfloat(uint4(fxo_ssa_1168_0.x, fxo_ssa_1168_0.y, fxo_ssa_1168_0.x, fxo_ssa_1168_0.x)))));
    uint4 fxo_ssa_1221_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z)) >= asfloat(uint4(fxo_ssa_1182_0.z, fxo_ssa_1182_0.z, fxo_ssa_1182_0.z, fxo_ssa_1182_0.z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1228_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1221_0.w, fxo_ssa_1221_0.w, fxo_ssa_1221_0.w, fxo_ssa_1221_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z)) : asfloat(uint4(fxo_ssa_1182_0.z, fxo_ssa_1182_0.z, fxo_ssa_1182_0.z, fxo_ssa_1182_0.z))));
    uint4 fxo_ssa_1237_0 = asuint((asfloat(((asfloat(uint4(fxo_ssa_1198_0.y, fxo_ssa_1198_0.y, fxo_ssa_1198_0.y, fxo_ssa_1198_0.y)) >= asfloat(uint4(asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1244_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1237_0.w, fxo_ssa_1237_0.w, fxo_ssa_1237_0.w, fxo_ssa_1237_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).z)) : asfloat(uint4(fxo_ssa_1198_0.y, fxo_ssa_1198_0.y, fxo_ssa_1198_0.y, fxo_ssa_1198_0.y))));
    uint4 fxo_ssa_1253_0 = asuint((max(asfloat(uint4(fxo_ssa_1207_0.z, fxo_ssa_1207_0.z, fxo_ssa_1207_0.z, fxo_ssa_1207_0.w)), asfloat(uint4(asuint(fxo_ssa_900_0).x, asuint(fxo_ssa_900_0).x, asuint(fxo_ssa_900_0).x, asuint(fxo_ssa_900_0).y)))));
    uint4 fxo_ssa_1260_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_900_0).x, asuint(fxo_ssa_900_0).y, asuint(fxo_ssa_900_0).x, asuint(fxo_ssa_900_0).x)), asfloat(uint4(fxo_ssa_1214_0.x, fxo_ssa_1214_0.y, fxo_ssa_1214_0.x, fxo_ssa_1214_0.x)))));
    uint4 fxo_ssa_1267_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z)) >= asfloat(uint4(fxo_ssa_1228_0.z, fxo_ssa_1228_0.z, fxo_ssa_1228_0.z, fxo_ssa_1228_0.z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1274_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1267_0.w, fxo_ssa_1267_0.w, fxo_ssa_1267_0.w, fxo_ssa_1267_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z)) : asfloat(uint4(fxo_ssa_1228_0.z, fxo_ssa_1228_0.z, fxo_ssa_1228_0.z, fxo_ssa_1228_0.z))));
    uint4 fxo_ssa_1283_0 = asuint((asfloat(((asfloat(uint4(fxo_ssa_1244_0.y, fxo_ssa_1244_0.y, fxo_ssa_1244_0.y, fxo_ssa_1244_0.y)) >= asfloat(uint4(asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1290_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1283_0.w, fxo_ssa_1283_0.w, fxo_ssa_1283_0.w, fxo_ssa_1283_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).z)) : asfloat(uint4(fxo_ssa_1244_0.y, fxo_ssa_1244_0.y, fxo_ssa_1244_0.y, fxo_ssa_1244_0.y))));
    uint4 fxo_ssa_1299_0 = asuint((max(asfloat(uint4(fxo_ssa_1253_0.z, fxo_ssa_1253_0.z, fxo_ssa_1253_0.z, fxo_ssa_1253_0.w)), fxo_precise_519.xxxy)));
    uint4 fxo_ssa_1306_0 = asuint((min(fxo_precise_519.xyxx, asfloat(uint4(fxo_ssa_1260_0.x, fxo_ssa_1260_0.y, fxo_ssa_1260_0.x, fxo_ssa_1260_0.x)))));
    uint fxo_expr_18 = fxo_ssa_1274_0.z;
    uint4 fxo_expr_19 = uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18);
    bool4 fxo_expr_20 = (fxo_precise_519.zzzz >= asfloat(fxo_expr_19));
    float4 fxo_expr_21 = asfloat((fxo_expr_20) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_1320_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_21).w, asuint(fxo_expr_21).w, asuint(fxo_expr_21).w, asuint(fxo_expr_21).w))) != 0u ? fxo_precise_519.zzzz : asfloat(uint4(fxo_ssa_1274_0.z, fxo_ssa_1274_0.z, fxo_ssa_1274_0.z, fxo_ssa_1274_0.z))));
    uint fxo_expr_22 = fxo_ssa_1290_0.y;
    uint4 fxo_expr_23 = uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_22);
    bool4 fxo_expr_24 = (asfloat(fxo_expr_23) >= fxo_precise_519.zzzz);
    float4 fxo_expr_25 = asfloat((fxo_expr_24) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_1336_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w))) != 0u ? fxo_precise_519.zzzz : asfloat(uint4(fxo_ssa_1290_0.y, fxo_ssa_1290_0.y, fxo_ssa_1290_0.y, fxo_ssa_1290_0.y))));
    uint4 fxo_ssa_1345_0 = asuint((max(asfloat(uint4(fxo_ssa_1299_0.z, fxo_ssa_1299_0.z, fxo_ssa_1299_0.z, fxo_ssa_1299_0.w)), asfloat(uint4(asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).y)))));
    uint4 fxo_ssa_1352_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).y, asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).x)), asfloat(uint4(fxo_ssa_1306_0.x, fxo_ssa_1306_0.y, fxo_ssa_1306_0.x, fxo_ssa_1306_0.x)))));
    uint4 fxo_ssa_1359_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z)) >= asfloat(uint4(fxo_ssa_1320_0.z, fxo_ssa_1320_0.z, fxo_ssa_1320_0.z, fxo_ssa_1320_0.z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1366_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1359_0.w, fxo_ssa_1359_0.w, fxo_ssa_1359_0.w, fxo_ssa_1359_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z)) : asfloat(uint4(fxo_ssa_1320_0.z, fxo_ssa_1320_0.z, fxo_ssa_1320_0.z, fxo_ssa_1320_0.z))));
    uint4 fxo_ssa_1375_0 = asuint((asfloat(((asfloat(uint4(fxo_ssa_1336_0.y, fxo_ssa_1336_0.y, fxo_ssa_1336_0.y, fxo_ssa_1336_0.y)) >= asfloat(uint4(asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1382_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1375_0.w, fxo_ssa_1375_0.w, fxo_ssa_1375_0.w, fxo_ssa_1375_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).z)) : asfloat(uint4(fxo_ssa_1336_0.y, fxo_ssa_1336_0.y, fxo_ssa_1336_0.y, fxo_ssa_1336_0.y))));
    uint4 fxo_ssa_1391_0 = asuint((max(asfloat(uint4(fxo_ssa_1345_0.z, fxo_ssa_1345_0.z, fxo_ssa_1345_0.z, fxo_ssa_1345_0.w)), fxo_precise_810.xxxy)));
    uint4 fxo_ssa_1398_0 = asuint((min(fxo_precise_810.xyxx, asfloat(uint4(fxo_ssa_1352_0.x, fxo_ssa_1352_0.y, fxo_ssa_1352_0.x, fxo_ssa_1352_0.x)))));
    uint fxo_expr_26 = fxo_ssa_1366_0.z;
    uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
    bool4 fxo_expr_28 = (fxo_precise_810.zzzz >= asfloat(fxo_expr_27));
    float4 fxo_expr_29 = asfloat((fxo_expr_28) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_1412_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_29).w, asuint(fxo_expr_29).w, asuint(fxo_expr_29).w, asuint(fxo_expr_29).w))) != 0u ? fxo_precise_810.zzzz : asfloat(uint4(fxo_ssa_1366_0.z, fxo_ssa_1366_0.z, fxo_ssa_1366_0.z, fxo_ssa_1366_0.z))));
    uint fxo_expr_30 = fxo_ssa_1382_0.y;
    uint4 fxo_expr_31 = uint4(fxo_expr_30, fxo_expr_30, fxo_expr_30, fxo_expr_30);
    bool4 fxo_expr_32 = (asfloat(fxo_expr_31) >= fxo_precise_810.zzzz);
    float4 fxo_expr_33 = asfloat((fxo_expr_32) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_1428_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_33).w, asuint(fxo_expr_33).w, asuint(fxo_expr_33).w, asuint(fxo_expr_33).w))) != 0u ? fxo_precise_810.zzzz : asfloat(uint4(fxo_ssa_1382_0.y, fxo_ssa_1382_0.y, fxo_ssa_1382_0.y, fxo_ssa_1382_0.y))));
    uint4 fxo_ssa_1437_0 = asuint((max(asfloat(uint4(fxo_ssa_1391_0.z, fxo_ssa_1391_0.w, fxo_ssa_1391_0.z, fxo_ssa_1391_0.z)), asfloat(uint4(asuint(fxo_ssa_961_0).x, asuint(fxo_ssa_961_0).y, asuint(fxo_ssa_961_0).x, asuint(fxo_ssa_961_0).x)))));
    uint4 fxo_ssa_1444_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_961_0).x, asuint(fxo_ssa_961_0).y, asuint(fxo_ssa_961_0).x, asuint(fxo_ssa_961_0).x)), asfloat(uint4(fxo_ssa_1398_0.x, fxo_ssa_1398_0.y, fxo_ssa_1398_0.x, fxo_ssa_1398_0.x)))));
    uint4 fxo_ssa_1451_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z)) >= asfloat(uint4(fxo_ssa_1412_0.z, fxo_ssa_1412_0.z, fxo_ssa_1412_0.z, fxo_ssa_1412_0.z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1458_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1451_0.w, fxo_ssa_1451_0.w, fxo_ssa_1451_0.w, fxo_ssa_1451_0.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z)) : asfloat(uint4(fxo_ssa_1412_0.z, fxo_ssa_1412_0.z, fxo_ssa_1412_0.z, fxo_ssa_1412_0.z))));
    uint4 fxo_ssa_1467_0 = asuint((asfloat(((asfloat(uint4(fxo_ssa_1428_0.y, fxo_ssa_1428_0.y, fxo_ssa_1428_0.y, fxo_ssa_1428_0.y)) >= asfloat(uint4(asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_1474_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1467_0.z, fxo_ssa_1467_0.z, fxo_ssa_1467_0.z, fxo_ssa_1467_0.z))) != 0u ? asfloat(uint4(asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).z)) : asfloat(uint4(fxo_ssa_1428_0.y, fxo_ssa_1428_0.y, fxo_ssa_1428_0.y, fxo_ssa_1428_0.y))));
    precise float4 fxo_precise_1483 = ((-asfloat(uint4(asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).y, asuint(fxo_ssa_659_0).z))) + fxo_precise_519.xxyz);
    uint4 fxo_ssa_1483_0 = asuint((fxo_precise_1483));
    uint4 fxo_expr_34 = asuint(fxo_ssa_1483_0);
    uint4 fxo_expr_35 = uint4(fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w, fxo_expr_34.y);
    precise float4 fxo_precise_1498 = (fxo_precise_519 + (-fxo_precise_810));
    float4 fxo_expr_36 = asfloat(fxo_expr_35);
    float4 fxo_expr_37 = dot(fxo_expr_36.xyz, fxo_expr_36.xyz).xxxx;
    uint4 fxo_ssa_1513_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_37).y, asuint(fxo_expr_37).y, asuint(dot(fxo_precise_1498.xyzw, fxo_precise_1498.xyzw).xxxx).z, asuint(fxo_expr_37).y)))));
    uint4 fxo_ssa_1518_0 = asuint((max(asfloat(uint4(fxo_ssa_1513_0.z, fxo_ssa_1513_0.z, fxo_ssa_1513_0.z, fxo_ssa_1513_0.z)), asfloat(uint4(fxo_ssa_1513_0.y, fxo_ssa_1513_0.y, fxo_ssa_1513_0.y, fxo_ssa_1513_0.y)))));
    uint4 fxo_tmp_expr_s257 = uint4(fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s43.w);
    precise float4 fxo_tmp_precise_s258 = (asfloat(fxo_tmp_expr_s257) + asfloat(fxo_tmp_expr_s257));
    uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
    uint4 fxo_tmp_ssa_s260 = asuint(((1.0f / asfloat(uint4(asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).w)))));
    precise float4 fxo_tmp_precise_s261 = (asfloat(uint4(fxo_tmp_ssa_s260.z, fxo_tmp_ssa_s260.z, fxo_tmp_ssa_s260.z, fxo_tmp_ssa_s260.w)) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy);
    uint4 fxo_tmp_ssa_s262 = asuint((fxo_tmp_precise_s261));
    precise float4 fxo_tmp_precise_s263 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy, asfloat(uint4(fxo_tmp_ssa_s260.z, fxo_tmp_ssa_s260.z, fxo_tmp_ssa_s260.z, fxo_tmp_ssa_s260.w)), (-asfloat(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.y))));
    uint4 fxo_tmp_ssa_s264 = asuint((fxo_tmp_precise_s263));
    uint fxo_tmp_expr_s265 = asuint(fxo_tmp_ssa_s262).z;
    precise float4 fxo_tmp_precise_s266 = (asfloat(uint4(fxo_tmp_expr_s265, fxo_tmp_expr_s265, fxo_tmp_expr_s265, fxo_tmp_expr_s265)) * float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]).xxxx);
    uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
    uint fxo_tmp_expr_s268 = asuint(fxo_tmp_ssa_s262).w;
    precise float4 fxo_tmp_precise_s269 = (asfloat(uint4(fxo_tmp_expr_s268, fxo_tmp_expr_s268, fxo_tmp_expr_s268, fxo_tmp_expr_s268)) * (-float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]).yyyy));
    uint4 fxo_tmp_ssa_s270 = asuint((fxo_tmp_precise_s269));
    precise float4 fxo_tmp_precise_s271 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s267).y, asuint(fxo_tmp_ssa_s264).z, asuint(fxo_tmp_ssa_s270).x, asuint(fxo_tmp_ssa_s264).w))) + float4(0.0f, 1.0f, 0.0f, 1.0f));
    float4 fxo_tmp_expr_s272 = fxo_tmp_precise_s271.xyxx;
    float4 fxo_tmp_expr_s273 = dot(fxo_tmp_expr_s272.xy, fxo_tmp_expr_s272.xy).xxxx;
    uint4 fxo_tmp_ssa_s274 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s273).z, asuint(fxo_tmp_expr_s273).z, asuint(fxo_tmp_expr_s273).z, asuint(fxo_tmp_expr_s273).z)))));
    uint4 fxo_tmp_ssa_s275 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s274.z, fxo_tmp_ssa_s274.z, fxo_tmp_ssa_s274.z, fxo_tmp_ssa_s274.z)))));
    precise float4 fxo_tmp_precise_s276 = (asfloat(uint4(fxo_tmp_ssa_s275.z, fxo_tmp_ssa_s275.z, fxo_tmp_ssa_s275.z, fxo_tmp_ssa_s275.z)) * fxo_tmp_precise_s271.xxxy);
    uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
    uint4 fxo_tmp_expr_s278 = asuint(fxo_tmp_ssa_s267);
    uint4 fxo_tmp_expr_s279 = uint4(fxo_tmp_expr_s278.y, asuint(fxo_tmp_ssa_s264).z, fxo_tmp_expr_s278.y, fxo_tmp_expr_s278.y);
    float4 fxo_tmp_expr_s280 = asfloat(fxo_tmp_expr_s279);
    float4 fxo_tmp_expr_s281 = dot(fxo_tmp_expr_s280.xy, fxo_tmp_expr_s280.xy).xxxx;
    uint4 fxo_tmp_ssa_s282 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s281).x, asuint(fxo_tmp_expr_s281).x, asuint(fxo_tmp_expr_s281).x, asuint(fxo_tmp_expr_s281).x)))));
    uint4 fxo_tmp_ssa_s283 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s282.x, fxo_tmp_ssa_s282.x, fxo_tmp_ssa_s282.x, fxo_tmp_ssa_s282.x)))));
    precise float4 fxo_tmp_precise_s284 = (asfloat(uint4(fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s267).y, asuint(fxo_tmp_ssa_s264).z, asuint(fxo_tmp_ssa_s267).y, asuint(fxo_tmp_ssa_s267).y)));
    uint4 fxo_tmp_ssa_s285 = asuint((fxo_tmp_precise_s284));
    uint4 fxo_expr_47 = asuint(fxo_tmp_precise_s271);
    uint4 fxo_expr_48 = uint4(fxo_expr_47.z, fxo_expr_47.w, fxo_expr_47.z, fxo_expr_47.z);
    float4 fxo_expr_49 = asfloat(fxo_expr_48);
    float4 fxo_expr_50 = dot(fxo_expr_49.xy, fxo_expr_49.xy).xxxx;
    uint4 fxo_ssa_1639_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_50).y, asuint(fxo_expr_50).y, asuint(fxo_expr_50).y, asuint(fxo_expr_50).y)))));
    uint4 fxo_ssa_1644_0 = asuint(((1.0f / asfloat(uint4(fxo_ssa_1639_0.y, fxo_ssa_1639_0.y, fxo_ssa_1639_0.y, fxo_ssa_1639_0.y)))));
    uint4 fxo_expr_51 = asuint(fxo_tmp_precise_s271);
    precise float4 fxo_precise_1649 = (asfloat(uint4(fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.w)) * asfloat(uint4(fxo_ssa_1644_0.y, fxo_ssa_1644_0.y, fxo_ssa_1644_0.y, fxo_ssa_1644_0.y)));
    uint4 fxo_ssa_1649_0 = asuint((fxo_precise_1649));
    uint4 fxo_tmp_expr_s294 = asuint(fxo_tmp_ssa_s270);
    uint4 fxo_tmp_expr_s295 = uint4(fxo_tmp_expr_s294.x, asuint(fxo_tmp_ssa_s264).w, fxo_tmp_expr_s294.x, fxo_tmp_expr_s294.x);
    float4 fxo_tmp_expr_s296 = asfloat(fxo_tmp_expr_s295);
    float4 fxo_tmp_expr_s297 = dot(fxo_tmp_expr_s296.xy, fxo_tmp_expr_s296.xy).xxxx;
    uint4 fxo_tmp_ssa_s298 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s297).y, asuint(fxo_tmp_expr_s297).y, asuint(fxo_tmp_expr_s297).y, asuint(fxo_tmp_expr_s297).y)))));
    uint4 fxo_tmp_ssa_s299 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s298.y, fxo_tmp_ssa_s298.y, fxo_tmp_ssa_s298.y, fxo_tmp_ssa_s298.y)))));
    precise float4 fxo_tmp_precise_s300 = (asfloat(uint4(fxo_tmp_ssa_s299.y, fxo_tmp_ssa_s299.y, fxo_tmp_ssa_s299.y, fxo_tmp_ssa_s299.y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s270).x, asuint(fxo_tmp_ssa_s264).w, asuint(fxo_tmp_ssa_s270).x, asuint(fxo_tmp_ssa_s270).x)));
    uint4 fxo_tmp_ssa_s301 = asuint((fxo_tmp_precise_s300));
    precise float4 fxo_precise_1680 = ((-asfloat(uint4(asuint(fxo_ssa_440_0).x, asuint(fxo_ssa_440_0).y, asuint(fxo_ssa_440_0).z, asuint(fxo_ssa_440_0).x))) + fxo_precise_519.xyzx);
    uint4 fxo_ssa_1680_0 = asuint((fxo_precise_1680));
    uint4 fxo_expr_56 = asuint(fxo_ssa_1680_0);
    uint4 fxo_expr_57 = uint4(fxo_expr_56.x, fxo_expr_56.y, fxo_expr_56.z, fxo_expr_56.x);
    float4 fxo_expr_58 = asfloat(fxo_expr_57);
    float4 fxo_expr_59 = dot(fxo_expr_58.xyz, fxo_expr_58.xyz).xxxx;
    uint4 fxo_ssa_1695_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_59).z, asuint(fxo_expr_59).z, asuint(fxo_expr_59).z, asuint(fxo_expr_59).z)))));
    precise float4 fxo_precise_1700 = (asfloat(uint4(fxo_ssa_1695_0.z, fxo_ssa_1695_0.z, fxo_ssa_1695_0.z, fxo_ssa_1695_0.z)) * asfloat(uint4(asuint(fxo_ssa_1680_0).x, asuint(fxo_ssa_1680_0).y, asuint(fxo_ssa_1680_0).z, asuint(fxo_ssa_1680_0).x)));
    uint4 fxo_ssa_1700_0 = asuint((fxo_precise_1700));
    precise float4 fxo_precise_1707 = ((-asfloat(uint4(asuint(fxo_ssa_598_0).x, asuint(fxo_ssa_598_0).y, asuint(fxo_ssa_598_0).z, asuint(fxo_ssa_598_0).x))) + asfloat(uint4(asuint(fxo_ssa_659_0).x, asuint(fxo_ssa_659_0).y, asuint(fxo_ssa_659_0).z, asuint(fxo_ssa_659_0).x)));
    uint4 fxo_ssa_1707_0 = asuint((fxo_precise_1707));
    uint4 fxo_expr_60 = asuint(fxo_ssa_1707_0);
    uint4 fxo_expr_61 = uint4(fxo_expr_60.x, fxo_expr_60.y, fxo_expr_60.z, fxo_expr_60.x);
    float4 fxo_expr_62 = asfloat(fxo_expr_61);
    float4 fxo_expr_63 = dot(fxo_expr_62.xyz, fxo_expr_62.xyz).xxxx;
    uint4 fxo_ssa_1722_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_63).z, asuint(fxo_expr_63).z, asuint(fxo_expr_63).z, asuint(fxo_expr_63).z)))));
    precise float4 fxo_precise_1727 = (asfloat(uint4(fxo_ssa_1722_0.z, fxo_ssa_1722_0.z, fxo_ssa_1722_0.z, fxo_ssa_1722_0.z)) * asfloat(uint4(asuint(fxo_ssa_1707_0).x, asuint(fxo_ssa_1707_0).y, asuint(fxo_ssa_1707_0).z, asuint(fxo_ssa_1707_0).x)));
    uint4 fxo_ssa_1727_0 = asuint((fxo_precise_1727));
    precise float4 fxo_precise_1734 = ((-asfloat(uint4(asuint(fxo_ssa_749_0).x, asuint(fxo_ssa_749_0).y, asuint(fxo_ssa_749_0).z, asuint(fxo_ssa_749_0).x))) + fxo_precise_810.xyzx);
    uint4 fxo_ssa_1734_0 = asuint((fxo_precise_1734));
    uint4 fxo_expr_64 = asuint(fxo_ssa_1734_0);
    uint4 fxo_expr_65 = uint4(fxo_expr_64.x, fxo_expr_64.y, fxo_expr_64.z, fxo_expr_64.x);
    float4 fxo_expr_66 = asfloat(fxo_expr_65);
    float4 fxo_expr_67 = dot(fxo_expr_66.xyz, fxo_expr_66.xyz).xxxx;
    uint4 fxo_ssa_1749_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_67).z, asuint(fxo_expr_67).z, asuint(fxo_expr_67).z, asuint(fxo_expr_67).z)))));
    precise float4 fxo_precise_1754 = (asfloat(uint4(fxo_ssa_1749_0.z, fxo_ssa_1749_0.z, fxo_ssa_1749_0.z, fxo_ssa_1749_0.z)) * asfloat(uint4(asuint(fxo_ssa_1734_0).x, asuint(fxo_ssa_1734_0).y, asuint(fxo_ssa_1734_0).z, asuint(fxo_ssa_1734_0).x)));
    uint4 fxo_ssa_1754_0 = asuint((fxo_precise_1754));
    precise float4 fxo_precise_1761 = ((-asfloat(uint4(asuint(fxo_ssa_900_0).x, asuint(fxo_ssa_900_0).y, asuint(fxo_ssa_900_0).z, asuint(fxo_ssa_900_0).x))) + asfloat(uint4(asuint(fxo_ssa_961_0).x, asuint(fxo_ssa_961_0).y, asuint(fxo_ssa_961_0).z, asuint(fxo_ssa_961_0).x)));
    uint4 fxo_ssa_1761_0 = asuint((fxo_precise_1761));
    uint4 fxo_expr_68 = asuint(fxo_ssa_1761_0);
    uint4 fxo_expr_69 = uint4(fxo_expr_68.x, fxo_expr_68.y, fxo_expr_68.z, fxo_expr_68.x);
    float4 fxo_expr_70 = asfloat(fxo_expr_69);
    float4 fxo_expr_71 = dot(fxo_expr_70.xyz, fxo_expr_70.xyz).xxxx;
    uint4 fxo_ssa_1776_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_71).z, asuint(fxo_expr_71).z, asuint(fxo_expr_71).z, asuint(fxo_expr_71).z)))));
    precise float4 fxo_precise_1781 = (asfloat(uint4(fxo_ssa_1776_0.z, fxo_ssa_1776_0.z, fxo_ssa_1776_0.z, fxo_ssa_1776_0.z)) * asfloat(uint4(asuint(fxo_ssa_1761_0).x, asuint(fxo_ssa_1761_0).y, asuint(fxo_ssa_1761_0).z, asuint(fxo_ssa_1761_0).x)));
    uint4 fxo_ssa_1781_0 = asuint((fxo_precise_1781));
    precise float4 fxo_precise_1788 = ((-asfloat(uint4(asuint(fxo_ssa_1040_0).x, asuint(fxo_ssa_1040_0).y, asuint(fxo_ssa_1040_0).z, asuint(fxo_ssa_1040_0).x))) + asfloat(uint4(asuint(fxo_ssa_1101_0).x, asuint(fxo_ssa_1101_0).y, asuint(fxo_ssa_1101_0).z, asuint(fxo_ssa_1101_0).x)));
    uint4 fxo_ssa_1788_0 = asuint((fxo_precise_1788));
    uint4 fxo_expr_72 = asuint(fxo_ssa_1788_0);
    uint4 fxo_expr_73 = uint4(fxo_expr_72.x, fxo_expr_72.y, fxo_expr_72.z, fxo_expr_72.x);
    float4 fxo_expr_74 = asfloat(fxo_expr_73);
    float4 fxo_expr_75 = dot(fxo_expr_74.xyz, fxo_expr_74.xyz).xxxx;
    uint4 fxo_ssa_1803_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_75).z, asuint(fxo_expr_75).z, asuint(fxo_expr_75).z, asuint(fxo_expr_75).z)))));
    precise float4 fxo_precise_1808 = (asfloat(uint4(fxo_ssa_1803_0.z, fxo_ssa_1803_0.z, fxo_ssa_1803_0.z, fxo_ssa_1803_0.z)) * asfloat(uint4(asuint(fxo_ssa_1788_0).x, asuint(fxo_ssa_1788_0).y, asuint(fxo_ssa_1788_0).z, asuint(fxo_ssa_1788_0).x)));
    uint4 fxo_ssa_1808_0 = asuint((fxo_precise_1808));
    precise float4 fxo_precise_1815 = (asfloat(uint4(fxo_ssa_1437_0.x, fxo_ssa_1437_0.y, fxo_ssa_1458_0.z, fxo_ssa_1437_0.x)) + (-asfloat(uint4(fxo_ssa_1444_0.x, fxo_ssa_1444_0.y, fxo_ssa_1474_0.z, fxo_ssa_1444_0.x))));
    uint4 fxo_ssa_1815_0 = asuint((fxo_precise_1815));
    uint4 fxo_expr_76 = asuint(fxo_ssa_1815_0);
    uint4 fxo_expr_77 = uint4(fxo_expr_76.x, fxo_expr_76.y, fxo_expr_76.z, fxo_expr_76.x);

    r0.y = fxo_ssa_1518_0.y;
    r0.zw = asuint(fxo_tmp_ssa_s277).zw;
    r1.xy = asuint(fxo_tmp_ssa_s285).xy;
    r1.zw = asuint(fxo_ssa_1649_0).zw;
    r2.xy = asuint(fxo_tmp_ssa_s301).xy;
    r2.z = asuint(dot(asfloat(fxo_expr_77).xyz, asfloat(fxo_expr_77).xyz).xxxx).z;
    r2.w = asuint(fxo_tmp_ssa_s264).w;
    r3.xyz = asuint(fxo_ssa_1808_0).xyz;
    r3.w = asuint(fxo_ssa_1081_0).w;
    r4.xyz = asuint(fxo_ssa_1781_0).xyz;
    r4.w = asuint(fxo_ssa_941_0).w;
    r5.xyz = asuint(fxo_ssa_1727_0).xyz;
    r5.w = asuint(fxo_ssa_639_0).w;
    r6.xyz = asuint(fxo_ssa_1700_0).xyz;
    r6.w = asuint(fxo_precise_519).w;
    r7.xyz = asuint(fxo_ssa_440_0).xyz;
    r7.w = asuint(fxo_ssa_420_0).w;
    r8.xyz = asuint(fxo_ssa_598_0).xyz;
    r8.w = asuint(fxo_ssa_578_0).w;
    r9.xyz = asuint(fxo_ssa_1754_0).xyz;
    r9.w = asuint(fxo_precise_810).w;
    r10.xyz = asuint(fxo_ssa_749_0).xyz;
    r10.w = asuint(fxo_ssa_729_0).w;
    r11.xyz = asuint(fxo_ssa_900_0).xyz;
    r11.w = asuint(fxo_ssa_880_0).w;
    r12.xyz = asuint(fxo_ssa_1040_0).xyz;
    r12.w = asuint(fxo_ssa_1020_0).w;
    r13.xy = fxo_ssa_1437_0.xy;
    r13.z = fxo_ssa_1458_0.z;
    r14.xy = fxo_ssa_1444_0.xy;
    r14.z = fxo_ssa_1474_0.z;
    r15.xyz = asuint(fxo_ssa_1815_0).xyz;
    r15.w = asuint(fxo_precise_1498).w;
    r2.w = (uint4(groupThreadID, 0u).zzzz << ((2u).xxxx & 31u)).w;

    uint4 fxo_tmp_ssa_s351 = uint4(groupThreadID, 0u).zzzz;
    uint4 fxo_tmp_ssa_s352 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));

    r15.x = fxo_tmp_ssa_s351.x;
    r15.y = fxo_tmp_ssa_s352.y;
    r15.z = fxo_tmp_ssa_s351.z;
    r15.w = fxo_tmp_ssa_s352.w;
    r3.w = r0.xxxx.w;

    while (true) {
        r4.w = asuint((asfloat(((asuint(r3.wwww) >= asuint(asuint(float4(g_shadowBias, asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW).yyyy)))) ? 0xffffffffu : 0u))).w;

        if (asuint((r4.wwww).x) != 0u) {
            break;
        }

        r4.w = ((r3.wwww * asuint((asfloat(3u)).xxxx))).w;

        precise float4 fxo_tmp_precise_s364 = (float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx * fxo_cb_4[asuint((asfloat(r4.wwww)).x)].yyyy);
        uint4 fxo_tmp_ssa_s365 = asuint((fxo_tmp_precise_s364));

        r16.xyz = fxo_tmp_ssa_s365.xyz;

        precise float4 fxo_tmp_precise_s366 = mad(fxo_cb_4[asuint((asfloat(r4.wwww)).x)].xxxx, float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));

        r16.xyz = fxo_tmp_ssa_s367.xyz;

        precise float4 fxo_tmp_precise_s368 = mad(fxo_cb_4[asuint((asfloat(r4.wwww)).x)].zzzz, float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s369 = asuint((fxo_tmp_precise_s368));

        r16.xyz = fxo_tmp_ssa_s369.xyz;

        precise float4 fxo_tmp_precise_s370 = (asfloat(r16.xyzx) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s371 = asuint((fxo_tmp_precise_s370));

        r16.xyz = fxo_tmp_ssa_s371.xyz;

        precise float4 fxo_tmp_precise_s372 = ((1.001f).xxxx * fxo_cb_4[(1 + asuint((asfloat(r4.wwww)).x))].wwww);
        uint4 fxo_tmp_ssa_s373 = asuint((fxo_tmp_precise_s372));

        r4.w = fxo_tmp_ssa_s373.w;

        precise float4 fxo_tmp_precise_s374 = (asfloat(r7.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s375 = asuint((fxo_tmp_precise_s374));

        r17.xyz = fxo_tmp_ssa_s375.xyz;
        r5.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
        r6.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s376 = mad((-asfloat(r4.wwww)), asfloat(r4.wwww), asfloat(r6.wwww));
        uint4 fxo_tmp_ssa_s377 = asuint((fxo_tmp_precise_s376));

        r6.w = fxo_tmp_ssa_s377.w;
        r7.w = asuint((asfloat((((0.0f).xxxx < asfloat(r6.wwww))) ? 0xffffffffu : 0u))).w;
        r8.w = asuint((asfloat((((0.0f).xxxx < asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
        r7.w = ((r7.wwww & r8.wwww)).w;

        precise float4 fxo_tmp_precise_s378 = mad(asfloat(r5.wwww), asfloat(r5.wwww), (-asfloat(r6.wwww)));
        uint4 fxo_tmp_ssa_s379 = asuint((fxo_tmp_precise_s378));

        r6.w = fxo_tmp_ssa_s379.w;
        r8.w = asuint((asfloat(((asfloat(r6.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r6.w = asuint((sqrt(asfloat(r6.wwww)))).w;

        precise float4 fxo_tmp_precise_s380 = ((-asfloat(r5.wwww)) + (-asfloat(r6.wwww)));
        uint4 fxo_tmp_ssa_s381 = asuint((fxo_tmp_precise_s380));

        r5.w = fxo_tmp_ssa_s381.w;
        r5.w = asuint((max(asfloat(r5.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s382 = (asfloat(r5.wwww) * asfloat(r5.wwww));
        uint4 fxo_tmp_ssa_s383 = asuint((fxo_tmp_precise_s382));

        r5.w = fxo_tmp_ssa_s383.w;
        r5.w = asuint((asfloat(((asfloat(r2.zzzz) >= asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
        r5.w = ((r5.wwww & r8.wwww)).w;
        r5.w = asuint((asuint(asfloat(r7.wwww)) != 0u ? (0.0f).xxxx : asfloat(r5.wwww))).w;

        precise float4 fxo_tmp_precise_s384 = (asfloat(r8.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s385 = asuint((fxo_tmp_precise_s384));

        r17.xyz = fxo_tmp_ssa_s385.xyz;
        r6.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
        r7.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s386 = mad((-asfloat(r4.wwww)), asfloat(r4.wwww), asfloat(r7.wwww));
        uint4 fxo_tmp_ssa_s387 = asuint((fxo_tmp_precise_s386));

        r7.w = fxo_tmp_ssa_s387.w;
        r8.w = asuint((asfloat((((0.0f).xxxx < asfloat(r7.wwww))) ? 0xffffffffu : 0u))).w;
        r9.w = asuint((asfloat((((0.0f).xxxx < asfloat(r6.wwww))) ? 0xffffffffu : 0u))).w;
        r8.w = ((r8.wwww & r9.wwww)).w;

        precise float4 fxo_tmp_precise_s388 = mad(asfloat(r6.wwww), asfloat(r6.wwww), (-asfloat(r7.wwww)));
        uint4 fxo_tmp_ssa_s389 = asuint((fxo_tmp_precise_s388));

        r7.w = fxo_tmp_ssa_s389.w;
        r9.w = asuint((asfloat(((asfloat(r7.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r7.w = asuint((sqrt(asfloat(r7.wwww)))).w;

        precise float4 fxo_tmp_precise_s390 = ((-asfloat(r6.wwww)) + (-asfloat(r7.wwww)));
        uint4 fxo_tmp_ssa_s391 = asuint((fxo_tmp_precise_s390));

        r6.w = fxo_tmp_ssa_s391.w;
        r6.w = asuint((max(asfloat(r6.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s392 = (asfloat(r6.wwww) * asfloat(r6.wwww));
        uint4 fxo_tmp_ssa_s393 = asuint((fxo_tmp_precise_s392));

        r6.w = fxo_tmp_ssa_s393.w;
        r6.w = asuint((asfloat(((asfloat(r2.zzzz) >= asfloat(r6.wwww))) ? 0xffffffffu : 0u))).w;
        r6.w = ((r6.wwww & r9.wwww)).w;
        r6.w = asuint((asuint(asfloat(r8.wwww)) != 0u ? (0.0f).xxxx : asfloat(r6.wwww))).w;

        precise float4 fxo_tmp_precise_s394 = (asfloat(r10.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s395 = asuint((fxo_tmp_precise_s394));

        r17.xyz = fxo_tmp_ssa_s395.xyz;
        r7.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r9.xyzx).xyz).xxxx)).w;
        r8.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s396 = mad((-asfloat(r4.wwww)), asfloat(r4.wwww), asfloat(r8.wwww));
        uint4 fxo_tmp_ssa_s397 = asuint((fxo_tmp_precise_s396));

        r8.w = fxo_tmp_ssa_s397.w;
        r9.w = asuint((asfloat((((0.0f).xxxx < asfloat(r8.wwww))) ? 0xffffffffu : 0u))).w;
        r10.w = asuint((asfloat((((0.0f).xxxx < asfloat(r7.wwww))) ? 0xffffffffu : 0u))).w;
        r9.w = ((r9.wwww & r10.wwww)).w;

        precise float4 fxo_tmp_precise_s398 = mad(asfloat(r7.wwww), asfloat(r7.wwww), (-asfloat(r8.wwww)));
        uint4 fxo_tmp_ssa_s399 = asuint((fxo_tmp_precise_s398));

        r8.w = fxo_tmp_ssa_s399.w;
        r10.w = asuint((asfloat(((asfloat(r8.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r8.w = asuint((sqrt(asfloat(r8.wwww)))).w;

        precise float4 fxo_tmp_precise_s400 = ((-asfloat(r7.wwww)) + (-asfloat(r8.wwww)));
        uint4 fxo_tmp_ssa_s401 = asuint((fxo_tmp_precise_s400));

        r7.w = fxo_tmp_ssa_s401.w;
        r7.w = asuint((max(asfloat(r7.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s402 = (asfloat(r7.wwww) * asfloat(r7.wwww));
        uint4 fxo_tmp_ssa_s403 = asuint((fxo_tmp_precise_s402));

        r7.w = fxo_tmp_ssa_s403.w;
        r7.w = asuint((asfloat(((asfloat(r2.zzzz) >= asfloat(r7.wwww))) ? 0xffffffffu : 0u))).w;
        r7.w = ((r7.wwww & r10.wwww)).w;
        r7.w = asuint((asuint(asfloat(r9.wwww)) != 0u ? (0.0f).xxxx : asfloat(r7.wwww))).w;

        precise float4 fxo_tmp_precise_s404 = (asfloat(r11.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s405 = asuint((fxo_tmp_precise_s404));

        r17.xyz = fxo_tmp_ssa_s405.xyz;
        r8.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r9.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s406 = mad((-asfloat(r4.wwww)), asfloat(r4.wwww), asfloat(r9.wwww));
        uint4 fxo_tmp_ssa_s407 = asuint((fxo_tmp_precise_s406));

        r9.w = fxo_tmp_ssa_s407.w;
        r10.w = asuint((asfloat((((0.0f).xxxx < asfloat(r9.wwww))) ? 0xffffffffu : 0u))).w;
        r11.w = asuint((asfloat((((0.0f).xxxx < asfloat(r8.wwww))) ? 0xffffffffu : 0u))).w;
        r10.w = ((r10.wwww & r11.wwww)).w;

        precise float4 fxo_tmp_precise_s408 = mad(asfloat(r8.wwww), asfloat(r8.wwww), (-asfloat(r9.wwww)));
        uint4 fxo_tmp_ssa_s409 = asuint((fxo_tmp_precise_s408));

        r9.w = fxo_tmp_ssa_s409.w;
        r11.w = asuint((asfloat(((asfloat(r9.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r9.w = asuint((sqrt(asfloat(r9.wwww)))).w;

        precise float4 fxo_tmp_precise_s410 = ((-asfloat(r8.wwww)) + (-asfloat(r9.wwww)));
        uint4 fxo_tmp_ssa_s411 = asuint((fxo_tmp_precise_s410));

        r8.w = fxo_tmp_ssa_s411.w;
        r8.w = asuint((max(asfloat(r8.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s412 = (asfloat(r8.wwww) * asfloat(r8.wwww));
        uint4 fxo_tmp_ssa_s413 = asuint((fxo_tmp_precise_s412));

        r8.w = fxo_tmp_ssa_s413.w;
        r8.w = asuint((asfloat(((asfloat(r2.zzzz) >= asfloat(r8.wwww))) ? 0xffffffffu : 0u))).w;
        r8.w = ((r8.wwww & r11.wwww)).w;
        r8.w = asuint((asuint(asfloat(r10.wwww)) != 0u ? (0.0f).xxxx : asfloat(r8.wwww))).w;

        precise float4 fxo_tmp_precise_s414 = (asfloat(r12.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s415 = asuint((fxo_tmp_precise_s414));

        r17.xyz = fxo_tmp_ssa_s415.xyz;
        r9.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
        r10.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s416 = mad((-asfloat(r4.wwww)), asfloat(r4.wwww), asfloat(r10.wwww));
        uint4 fxo_tmp_ssa_s417 = asuint((fxo_tmp_precise_s416));

        r10.w = fxo_tmp_ssa_s417.w;
        r11.w = asuint((asfloat((((0.0f).xxxx < asfloat(r10.wwww))) ? 0xffffffffu : 0u))).w;
        r12.w = asuint((asfloat((((0.0f).xxxx < asfloat(r9.wwww))) ? 0xffffffffu : 0u))).w;
        r11.w = ((r11.wwww & r12.wwww)).w;

        precise float4 fxo_tmp_precise_s418 = mad(asfloat(r9.wwww), asfloat(r9.wwww), (-asfloat(r10.wwww)));
        uint4 fxo_tmp_ssa_s419 = asuint((fxo_tmp_precise_s418));

        r10.w = fxo_tmp_ssa_s419.w;
        r12.w = asuint((asfloat(((asfloat(r10.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r10.w = asuint((sqrt(asfloat(r10.wwww)))).w;

        precise float4 fxo_tmp_precise_s420 = ((-asfloat(r9.wwww)) + (-asfloat(r10.wwww)));
        uint4 fxo_tmp_ssa_s421 = asuint((fxo_tmp_precise_s420));

        r9.w = fxo_tmp_ssa_s421.w;
        r9.w = asuint((max(asfloat(r9.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s422 = (asfloat(r9.wwww) * asfloat(r9.wwww));
        uint4 fxo_tmp_ssa_s423 = asuint((fxo_tmp_precise_s422));

        r9.w = fxo_tmp_ssa_s423.w;
        r9.w = asuint((asfloat(((asfloat(r2.zzzz) >= asfloat(r9.wwww))) ? 0xffffffffu : 0u))).w;
        r9.w = ((r9.wwww & r12.wwww)).w;
        r9.w = asuint((asuint(asfloat(r11.wwww)) != 0u ? (0.0f).xxxx : asfloat(r9.wwww))).w;
        r5.w = ((uint4)((asuint(r5.wwww) | asuint(r6.wwww)))).w;
        r5.w = ((uint4)((asuint(r7.wwww) | asuint(r5.wwww)))).w;
        r5.w = ((uint4)((asuint(r8.wwww) | asuint(r5.wwww)))).w;
        r5.w = ((uint4)((asuint(r9.wwww) | asuint(r5.wwww)))).w;

        if (asuint((r5.wwww).x) == 0u) {
            r6.w = asuint((asfloat(((asfloat(r4.wwww) < asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;

            if (asuint((r6.wwww).x) != 0u) {
                r6.w = asuint((dot(asfloat(r0.zwzz).xy, asfloat(r16.xzxx).xy).xxxx)).w;
                r6.w = asuint((asfloat(((asfloat(r6.wwww) >= (-asfloat(r4.wwww)))) ? 0xffffffffu : 0u))).w;
                r7.w = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r16.xzxx).xy).xxxx)).w;
                r7.w = asuint((asfloat(((asfloat(r7.wwww) >= (-asfloat(r4.wwww)))) ? 0xffffffffu : 0u))).w;
                r6.w = ((r6.wwww & r7.wwww)).w;
                r7.w = asuint((dot(asfloat(r1.zwzz).xy, asfloat(r16.yzyy).xy).xxxx)).w;
                r7.w = asuint((asfloat(((asfloat(r7.wwww) >= (-asfloat(r4.wwww)))) ? 0xffffffffu : 0u))).w;
                r6.w = ((r6.wwww & r7.wwww)).w;
                r7.w = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r16.yzyy).xy).xxxx)).w;
                r7.w = asuint((asfloat(((asfloat(r7.wwww) >= (-asfloat(r4.wwww)))) ? 0xffffffffu : 0u))).w;
                r6.w = ((r6.wwww & r7.wwww)).w;

                precise float4 fxo_tmp_precise_s424 = ((-asfloat(r14.zzzz)) + asfloat(r16.zzzz));
                uint4 fxo_tmp_ssa_s425 = asuint((fxo_tmp_precise_s424));

                r7.w = fxo_tmp_ssa_s425.w;
                r7.w = asuint((asfloat(((asfloat(r7.wwww) >= (-asfloat(r4.wwww)))) ? 0xffffffffu : 0u))).w;
                r6.w = ((r6.wwww & r7.wwww)).w;

                precise float4 fxo_tmp_precise_s426 = (asfloat(r13.zzzz) + (-asfloat(r16.zzzz)));
                uint4 fxo_tmp_ssa_s427 = asuint((fxo_tmp_precise_s426));

                r7.w = fxo_tmp_ssa_s427.w;
                r4.w = asuint((asfloat(((asfloat(r7.wwww) >= (-asfloat(r4.wwww)))) ? 0xffffffffu : 0u))).w;
                r5.w = ((r4.wwww & r6.wwww)).w;
            }
        }
        else {
            r5.w = asuint(((asfloat(4294967295u)).xxxx)).w;
        }

        if (asuint((r5.wwww).x) != 0u) {
            uint fxo_atomic_previous_2709;

            InterlockedAdd(fxo_shared_0_2[asuint(r15.xyxx).x].words[asuint(r15.xyxx).y >> 2u], asuint((1u).xxxx).x, fxo_atomic_previous_2709);
            r16.x = (fxo_atomic_previous_2709.xxxx).x;
            fxo_shared_0_3[asuint(r16.xxxx).x].words[(asuint(r2.wwww).x >> 2) + 0u] = asuint(r3.wwww).x;
        }

        r3.w = (asint((r3.wwww + (16u).xxxx))).w;
    }

    precise float4 fxo_tmp_precise_s353 = (asfloat(r13.xxyz) + asfloat(r14.xxyz));
    uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));
    precise float4 fxo_tmp_precise_s355 = ((-asfloat(r13.xyzx)) + asfloat(r14.xyzx));
    uint4 fxo_tmp_ssa_s356 = asuint((fxo_tmp_precise_s355));
    uint4 fxo_tmp_expr_s357 = asuint(fxo_tmp_ssa_s356);
    uint4 fxo_tmp_expr_s358 = uint4(fxo_tmp_expr_s357.x, fxo_tmp_expr_s357.y, fxo_tmp_expr_s357.z, fxo_tmp_expr_s357.x);
    float4 fxo_tmp_expr_s359 = asfloat(fxo_tmp_expr_s358);
    float4 fxo_tmp_expr_s360 = dot(fxo_tmp_expr_s359.xyz, fxo_tmp_expr_s359.xyz).xxxx;
    uint4 fxo_tmp_ssa_s361 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s360).x, asuint(fxo_tmp_expr_s360).x, asuint(fxo_tmp_expr_s360).x, asuint(fxo_tmp_expr_s360).x)))));
    precise float4 fxo_tmp_precise_s362 = (asfloat(uint4(fxo_tmp_ssa_s361.x, fxo_tmp_ssa_s361.x, fxo_tmp_ssa_s361.x, fxo_tmp_ssa_s361.x)) * (0.5f).xxxx);
    uint4 fxo_tmp_ssa_s363 = asuint((fxo_tmp_precise_s362));

    r0.yzw = asuint(fxo_tmp_ssa_s354).yzw;
    r1.x = asuint(fxo_tmp_ssa_s363).x;
    r1.yz = asuint(fxo_tmp_ssa_s356).yz;
    r1.y = r0.xxxx.y;

    while (true) {
        r1.z = asuint((asfloat(((asuint(r1.yyyy) >= asuint(asuint(float4(g_shadowBias, asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW).zzzz)))) ? 0xffffffffu : 0u))).z;

        if (asuint((r1.zzzz).x) != 0u) {
            break;
        }

        r1.z = ((r1.yyyy * asuint((asfloat(5u)).xxxx))).z;

        precise float4 fxo_tmp_precise_s428 = (float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx * fxo_cb_4[(384 + asuint((asfloat(r1.zzzz)).x))].yyyy);
        uint4 fxo_tmp_ssa_s429 = asuint((fxo_tmp_precise_s428));

        r2.xyz = fxo_tmp_ssa_s429.xyz;

        precise float4 fxo_tmp_precise_s430 = mad(fxo_cb_4[(384 + asuint((asfloat(r1.zzzz)).x))].xxxx, float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s431 = asuint((fxo_tmp_precise_s430));

        r2.xyz = fxo_tmp_ssa_s431.xyz;

        precise float4 fxo_tmp_precise_s432 = mad(fxo_cb_4[(384 + asuint((asfloat(r1.zzzz)).x))].zzzz, float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s433 = asuint((fxo_tmp_precise_s432));

        r2.xyz = fxo_tmp_ssa_s433.xyz;

        precise float4 fxo_tmp_precise_s434 = (asfloat(r2.xyzx) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s435 = asuint((fxo_tmp_precise_s434));

        r2.xyz = fxo_tmp_ssa_s435.xyz;

        precise float4 fxo_tmp_precise_s436 = (float4(1.0f, 0.0f, 0.0f, 0.0f) * fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].xyzx);
        uint4 fxo_tmp_ssa_s437 = asuint((fxo_tmp_precise_s436));

        r3.xyz = fxo_tmp_ssa_s437.xyz;

        precise float4 fxo_tmp_precise_s438 = mad(fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].zxyz, float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(r3.xyzx)));
        uint4 fxo_tmp_ssa_s439 = asuint((fxo_tmp_precise_s438));

        r3.xyz = fxo_tmp_ssa_s439.xyz;

        precise float4 fxo_tmp_precise_s440 = mad(fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].wwww, float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r3.xyzx));
        uint4 fxo_tmp_ssa_s441 = asuint((fxo_tmp_precise_s440));

        r3.xyz = fxo_tmp_ssa_s441.xyz;

        precise float4 fxo_tmp_precise_s442 = (asfloat(r3.xyzx) * fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].zxyz);
        uint4 fxo_tmp_ssa_s443 = asuint((fxo_tmp_precise_s442));

        r4.xyz = fxo_tmp_ssa_s443.xyz;

        precise float4 fxo_tmp_precise_s444 = mad(fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].yzxy, asfloat(r3.yzxy), (-asfloat(r4.xyzx)));
        uint4 fxo_tmp_ssa_s445 = asuint((fxo_tmp_precise_s444));

        r3.xyz = fxo_tmp_ssa_s445.xyz;

        precise float4 fxo_tmp_precise_s446 = mad(asfloat(r3.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, 0.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s447 = asuint((fxo_tmp_precise_s446));

        r3.xyz = fxo_tmp_ssa_s447.xyz;

        precise float4 fxo_tmp_precise_s448 = (asfloat(r3.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s449 = asuint((fxo_tmp_precise_s448));

        r4.xyz = fxo_tmp_ssa_s449.xyz;

        precise float4 fxo_tmp_precise_s450 = mad(asfloat(r3.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(r4.xyxz));
        uint4 fxo_tmp_ssa_s451 = asuint((fxo_tmp_precise_s450));

        r3.xyw = fxo_tmp_ssa_s451.xyw;

        precise float4 fxo_tmp_precise_s452 = mad(asfloat(r3.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r3.xywx));
        uint4 fxo_tmp_ssa_s453 = asuint((fxo_tmp_precise_s452));

        r3.xyz = fxo_tmp_ssa_s453.xyz;

        precise float4 fxo_tmp_precise_s454 = (fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].wwww * fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].zzzz);
        uint4 fxo_tmp_ssa_s455 = asuint((fxo_tmp_precise_s454));

        r1.w = fxo_tmp_ssa_s455.w;

        precise float4 fxo_tmp_precise_s456 = (asfloat(r1.wwww) / fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].yyyy);
        uint4 fxo_tmp_ssa_s457 = asuint((fxo_tmp_precise_s456));

        r1.w = fxo_tmp_ssa_s457.w;

        precise float4 fxo_tmp_precise_s458 = mad(asfloat(r0.yzwy), float4(0.5f, 0.5f, 0.5f, 0.0f), (-asfloat(r2.xyzx)));
        uint4 fxo_tmp_ssa_s459 = asuint((fxo_tmp_precise_s458));

        r2.xyz = fxo_tmp_ssa_s459.xyz;
        r3.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r2.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;

        precise float4 fxo_tmp_precise_s460 = mad((-asfloat(r2.xxxx)), asfloat(r2.xxxx), asfloat(r3.wwww));
        uint4 fxo_tmp_ssa_s461 = asuint((fxo_tmp_precise_s460));

        r2.y = fxo_tmp_ssa_s461.y;
        r2.y = asuint((sqrt(asfloat(r2.yyyy)))).y;

        precise float4 fxo_tmp_precise_s462 = (asfloat(r1.wwww) * asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s463 = asuint((fxo_tmp_precise_s462));

        r1.w = fxo_tmp_ssa_s463.w;

        precise float4 fxo_tmp_precise_s464 = mad(fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].zzzz, asfloat(r2.yyyy), (-asfloat(r1.wwww)));
        uint4 fxo_tmp_ssa_s465 = asuint((fxo_tmp_precise_s464));

        r1.w = fxo_tmp_ssa_s465.w;
        r1.w = asuint((asfloat(((asfloat(r1.xxxx) < asfloat(r1.wwww))) ? 0xffffffffu : 0u))).w;

        precise float4 fxo_tmp_precise_s466 = mad(fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].yyyy, (1.001f).xxxx, asfloat(r1.xxxx));
        uint4 fxo_tmp_ssa_s467 = asuint((fxo_tmp_precise_s466));

        r1.z = fxo_tmp_ssa_s467.z;
        r1.z = asuint((asfloat(((asfloat(r1.zzzz) < asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
        r2.x = asuint((asfloat(((asfloat(r2.xxxx) < (-asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).x;
        r1.z = ((uint4)((asuint(r1.zzzz) | asuint(r1.wwww)))).z;
        r1.z = ((uint4)((asuint(r2.xxxx) | asuint(r1.zzzz)))).z;

        if (asuint((r1.zzzz).x) == 0u) {
            uint fxo_atomic_previous_3086;

            InterlockedAdd(fxo_shared_0_4[asuint(r15.zwzz).x].words[asuint(r15.zwzz).y >> 2u], asuint((1u).xxxx).x, fxo_atomic_previous_3086);
            r3.x = (fxo_atomic_previous_3086.xxxx).x;
            fxo_shared_0_5[asuint(r3.xxxx).x].words[(asuint(r2.wwww).x >> 2) + 0u] = asuint(r1.yyyy).x;
        }

        r1.y = (asint((r1.yyyy + (16u).xxxx))).y;
    }

    if (asuint((groupIndex.xxxx).x) == 0u) {
        fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint((0u).xxxx).x;
        fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint((0u).xxxx).x;
    }

    GroupMemoryBarrierWithGroupSync();

    if (asuint((r0.xxxx).x) == 0u) {
        r0.y = asuint((asfloat(uint4(fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(((asuint((0u).xxxx) < asuint(r0.yyyy))) ? 0xffffffffu : 0u))).z;
        r0.w = asuint((asfloat(uint4(fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).w;
        r1.x = asuint((asfloat(((asuint((0u).xxxx) < asuint(r0.wwww))) ? 0xffffffffu : 0u))).x;
        r0.z = ((uint4)((asuint(r0.zzzz) | asuint(r1.xxxx)))).z;

        if (asuint((r0.zzzz).x) != 0u) {
            r0.y = (asint((r0.wwww + r0.yyyy))).y;

            uint fxo_atomic_previous_3181;

            InterlockedAdd(fxo_shared_0_0[asuint((0u).xxxx).x >> 2u], asuint(r0.yyyy).x, fxo_atomic_previous_3181);
            r1.x = (fxo_atomic_previous_3181.xxxx).x;
        }
        else {
            r1.x = asuint(((0.0f).xxxx)).x;
        }
    }
    else {
        r1.x = asuint(((0.0f).xxxx)).x;
    }

    GroupMemoryBarrierWithGroupSync();

    if (asuint((groupIndex.xxxx).x) == 0u) {
        r0.y = asuint((asfloat(uint4(fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 0u])))).y;

        uint fxo_atomic_previous_3214;

        InterlockedAdd(g_lightCountList[asuint(uint4(0u, 0u, 0u, 0u)).xy], asuint(r0.yyyy).x, fxo_atomic_previous_3214);
        r3.x = (fxo_atomic_previous_3214.xxxx).x;
        fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r3.xxxx).x;
    }

    GroupMemoryBarrierWithGroupSync();

    if (asuint((r0.xxxx).x) == 0u) {
        r0.y = asuint((asfloat(uint4(fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).z;
        r0.w = (asint((r1.xxxx + r0.zzzz))).w;
        r1.y = asuint(((0.0f).xxxx)).y;

        while (true) {
            r1.z = asuint((asfloat(((asuint(r1.yyyy) >= asuint(r0.yyyy))) ? 0xffffffffu : 0u))).z;

            if (asuint((r1.zzzz).x) != 0u) {
                break;
            }

            r1.z = (asint((r0.wwww + r1.yyyy))).z;
            r1.w = asuint((asfloat(uint4(fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r2.wwww).x >> 2) + 0u], fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r2.wwww).x >> 2) + 0u], fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r2.wwww).x >> 2) + 0u], fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r2.wwww).x >> 2) + 0u])))).w;
            g_lightIndexListRW[asuint(r1.zzzz).x] = asuint(r1.wwww).x;
            r1.y = (asint((r1.yyyy + (1u).xxxx))).y;
        }

        r0.y = asuint((asfloat(uint4(fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).z;
        r0.w = (asint((r1.xxxx + r0.zzzz))).w;
        r1.y = asuint((asfloat(uint4(fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.w = (asint((r0.wwww + r1.yyyy))).w;
        r1.z = asuint(((0.0f).xxxx)).z;

        while (true) {
            r1.w = asuint((asfloat(((asuint(r1.zzzz) >= asuint(r0.yyyy))) ? 0xffffffffu : 0u))).w;

            if (asuint((r1.wwww).x) != 0u) {
                break;
            }

            r1.w = (asint((r0.wwww + r1.zzzz))).w;
            r2.x = asuint((asfloat(uint4(fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r2.wwww).x >> 2) + 0u], fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r2.wwww).x >> 2) + 0u], fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r2.wwww).x >> 2) + 0u], fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r2.wwww).x >> 2) + 0u])))).x;
            g_lightIndexListRW[asuint(r1.wwww).x] = asuint(r2.xxxx).x;
            r1.z = (asint((r1.zzzz + (1u).xxxx))).z;
        }
    }

    GroupMemoryBarrierWithGroupSync();

    if (asuint((r0.xxxx).x) == 0u) {
        r0.x = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r0.x = (asint((r1.xxxx + r0.xxxx))).x;
        r0.y = asuint((asfloat(uint4(fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.y = (r0.yyyy << ((18u).xxxx & 31u)).y;
        r0.x = ((uint4)((asuint(r0.yyyy) | asuint(r0.xxxx)))).x;
        r0.y = asuint((asfloat(uint4(fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.y = (r0.yyyy << ((25u).xxxx & 31u)).y;
        r0.x = ((uint4)((asuint(r0.yyyy) | asuint(r0.xxxx)))).x;
        r1.xy = uint4(groupID, 0u).xyxx.xy;
        r1.zw = uint4(groupThreadID, 0u).zzzz.zw;
        g_frustumLights[asuint(r1.xyzw).xyz] = (r0.xxxx).x;
    }

    return;
}

technique ClusteredAssignLights
{
    pass Pass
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

