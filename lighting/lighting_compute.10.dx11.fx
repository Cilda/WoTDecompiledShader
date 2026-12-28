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
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool g_visualizeSplits;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float4 g_kernelSize;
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
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
Texture2D g_dynamicShadowAtlas;
Texture2D g_staticShadowAtlas;
RWTexture3D<uint> g_frustumLights;
RWStructuredBuffer<uint> g_lightIndexListRW;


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
    float4 fxo_cb_4[896];

    fxo_cb_4[0] = float4(g_globalOmniLights[0].position.x, g_globalOmniLights[0].position.y, g_globalOmniLights[0].position.z, g_globalOmniLights[0].position.w);
    fxo_cb_4[1] = float4(g_globalOmniLights[0].colour.x, g_globalOmniLights[0].colour.y, g_globalOmniLights[0].colour.z, g_globalOmniLights[0].colour.w);
    fxo_cb_4[2] = float4(g_globalOmniLights[0].areaRadius.x, g_globalOmniLights[0].areaRadius.y, g_globalOmniLights[0].areaRadius.z, g_globalOmniLights[0].areaRadius.w);
    fxo_cb_4[3] = float4(g_globalOmniLights[1].position.x, g_globalOmniLights[1].position.y, g_globalOmniLights[1].position.z, g_globalOmniLights[1].position.w);
    fxo_cb_4[4] = float4(g_globalOmniLights[1].colour.x, g_globalOmniLights[1].colour.y, g_globalOmniLights[1].colour.z, g_globalOmniLights[1].colour.w);
    fxo_cb_4[5] = float4(g_globalOmniLights[1].areaRadius.x, g_globalOmniLights[1].areaRadius.y, g_globalOmniLights[1].areaRadius.z, g_globalOmniLights[1].areaRadius.w);
    fxo_cb_4[6] = float4(g_globalOmniLights[2].position.x, g_globalOmniLights[2].position.y, g_globalOmniLights[2].position.z, g_globalOmniLights[2].position.w);
    fxo_cb_4[7] = float4(g_globalOmniLights[2].colour.x, g_globalOmniLights[2].colour.y, g_globalOmniLights[2].colour.z, g_globalOmniLights[2].colour.w);
    fxo_cb_4[8] = float4(g_globalOmniLights[2].areaRadius.x, g_globalOmniLights[2].areaRadius.y, g_globalOmniLights[2].areaRadius.z, g_globalOmniLights[2].areaRadius.w);
    fxo_cb_4[9] = float4(g_globalOmniLights[3].position.x, g_globalOmniLights[3].position.y, g_globalOmniLights[3].position.z, g_globalOmniLights[3].position.w);
    fxo_cb_4[10] = float4(g_globalOmniLights[3].colour.x, g_globalOmniLights[3].colour.y, g_globalOmniLights[3].colour.z, g_globalOmniLights[3].colour.w);
    fxo_cb_4[11] = float4(g_globalOmniLights[3].areaRadius.x, g_globalOmniLights[3].areaRadius.y, g_globalOmniLights[3].areaRadius.z, g_globalOmniLights[3].areaRadius.w);
    fxo_cb_4[12] = float4(g_globalOmniLights[4].position.x, g_globalOmniLights[4].position.y, g_globalOmniLights[4].position.z, g_globalOmniLights[4].position.w);
    fxo_cb_4[13] = float4(g_globalOmniLights[4].colour.x, g_globalOmniLights[4].colour.y, g_globalOmniLights[4].colour.z, g_globalOmniLights[4].colour.w);
    fxo_cb_4[14] = float4(g_globalOmniLights[4].areaRadius.x, g_globalOmniLights[4].areaRadius.y, g_globalOmniLights[4].areaRadius.z, g_globalOmniLights[4].areaRadius.w);
    fxo_cb_4[15] = float4(g_globalOmniLights[5].position.x, g_globalOmniLights[5].position.y, g_globalOmniLights[5].position.z, g_globalOmniLights[5].position.w);
    fxo_cb_4[16] = float4(g_globalOmniLights[5].colour.x, g_globalOmniLights[5].colour.y, g_globalOmniLights[5].colour.z, g_globalOmniLights[5].colour.w);
    fxo_cb_4[17] = float4(g_globalOmniLights[5].areaRadius.x, g_globalOmniLights[5].areaRadius.y, g_globalOmniLights[5].areaRadius.z, g_globalOmniLights[5].areaRadius.w);
    fxo_cb_4[18] = float4(g_globalOmniLights[6].position.x, g_globalOmniLights[6].position.y, g_globalOmniLights[6].position.z, g_globalOmniLights[6].position.w);
    fxo_cb_4[19] = float4(g_globalOmniLights[6].colour.x, g_globalOmniLights[6].colour.y, g_globalOmniLights[6].colour.z, g_globalOmniLights[6].colour.w);
    fxo_cb_4[20] = float4(g_globalOmniLights[6].areaRadius.x, g_globalOmniLights[6].areaRadius.y, g_globalOmniLights[6].areaRadius.z, g_globalOmniLights[6].areaRadius.w);
    fxo_cb_4[21] = float4(g_globalOmniLights[7].position.x, g_globalOmniLights[7].position.y, g_globalOmniLights[7].position.z, g_globalOmniLights[7].position.w);
    fxo_cb_4[22] = float4(g_globalOmniLights[7].colour.x, g_globalOmniLights[7].colour.y, g_globalOmniLights[7].colour.z, g_globalOmniLights[7].colour.w);
    fxo_cb_4[23] = float4(g_globalOmniLights[7].areaRadius.x, g_globalOmniLights[7].areaRadius.y, g_globalOmniLights[7].areaRadius.z, g_globalOmniLights[7].areaRadius.w);
    fxo_cb_4[24] = float4(g_globalOmniLights[8].position.x, g_globalOmniLights[8].position.y, g_globalOmniLights[8].position.z, g_globalOmniLights[8].position.w);
    fxo_cb_4[25] = float4(g_globalOmniLights[8].colour.x, g_globalOmniLights[8].colour.y, g_globalOmniLights[8].colour.z, g_globalOmniLights[8].colour.w);
    fxo_cb_4[26] = float4(g_globalOmniLights[8].areaRadius.x, g_globalOmniLights[8].areaRadius.y, g_globalOmniLights[8].areaRadius.z, g_globalOmniLights[8].areaRadius.w);
    fxo_cb_4[27] = float4(g_globalOmniLights[9].position.x, g_globalOmniLights[9].position.y, g_globalOmniLights[9].position.z, g_globalOmniLights[9].position.w);
    fxo_cb_4[28] = float4(g_globalOmniLights[9].colour.x, g_globalOmniLights[9].colour.y, g_globalOmniLights[9].colour.z, g_globalOmniLights[9].colour.w);
    fxo_cb_4[29] = float4(g_globalOmniLights[9].areaRadius.x, g_globalOmniLights[9].areaRadius.y, g_globalOmniLights[9].areaRadius.z, g_globalOmniLights[9].areaRadius.w);
    fxo_cb_4[30] = float4(g_globalOmniLights[10].position.x, g_globalOmniLights[10].position.y, g_globalOmniLights[10].position.z, g_globalOmniLights[10].position.w);
    fxo_cb_4[31] = float4(g_globalOmniLights[10].colour.x, g_globalOmniLights[10].colour.y, g_globalOmniLights[10].colour.z, g_globalOmniLights[10].colour.w);
    fxo_cb_4[32] = float4(g_globalOmniLights[10].areaRadius.x, g_globalOmniLights[10].areaRadius.y, g_globalOmniLights[10].areaRadius.z, g_globalOmniLights[10].areaRadius.w);
    fxo_cb_4[33] = float4(g_globalOmniLights[11].position.x, g_globalOmniLights[11].position.y, g_globalOmniLights[11].position.z, g_globalOmniLights[11].position.w);
    fxo_cb_4[34] = float4(g_globalOmniLights[11].colour.x, g_globalOmniLights[11].colour.y, g_globalOmniLights[11].colour.z, g_globalOmniLights[11].colour.w);
    fxo_cb_4[35] = float4(g_globalOmniLights[11].areaRadius.x, g_globalOmniLights[11].areaRadius.y, g_globalOmniLights[11].areaRadius.z, g_globalOmniLights[11].areaRadius.w);
    fxo_cb_4[36] = float4(g_globalOmniLights[12].position.x, g_globalOmniLights[12].position.y, g_globalOmniLights[12].position.z, g_globalOmniLights[12].position.w);
    fxo_cb_4[37] = float4(g_globalOmniLights[12].colour.x, g_globalOmniLights[12].colour.y, g_globalOmniLights[12].colour.z, g_globalOmniLights[12].colour.w);
    fxo_cb_4[38] = float4(g_globalOmniLights[12].areaRadius.x, g_globalOmniLights[12].areaRadius.y, g_globalOmniLights[12].areaRadius.z, g_globalOmniLights[12].areaRadius.w);
    fxo_cb_4[39] = float4(g_globalOmniLights[13].position.x, g_globalOmniLights[13].position.y, g_globalOmniLights[13].position.z, g_globalOmniLights[13].position.w);
    fxo_cb_4[40] = float4(g_globalOmniLights[13].colour.x, g_globalOmniLights[13].colour.y, g_globalOmniLights[13].colour.z, g_globalOmniLights[13].colour.w);
    fxo_cb_4[41] = float4(g_globalOmniLights[13].areaRadius.x, g_globalOmniLights[13].areaRadius.y, g_globalOmniLights[13].areaRadius.z, g_globalOmniLights[13].areaRadius.w);
    fxo_cb_4[42] = float4(g_globalOmniLights[14].position.x, g_globalOmniLights[14].position.y, g_globalOmniLights[14].position.z, g_globalOmniLights[14].position.w);
    fxo_cb_4[43] = float4(g_globalOmniLights[14].colour.x, g_globalOmniLights[14].colour.y, g_globalOmniLights[14].colour.z, g_globalOmniLights[14].colour.w);
    fxo_cb_4[44] = float4(g_globalOmniLights[14].areaRadius.x, g_globalOmniLights[14].areaRadius.y, g_globalOmniLights[14].areaRadius.z, g_globalOmniLights[14].areaRadius.w);
    fxo_cb_4[45] = float4(g_globalOmniLights[15].position.x, g_globalOmniLights[15].position.y, g_globalOmniLights[15].position.z, g_globalOmniLights[15].position.w);
    fxo_cb_4[46] = float4(g_globalOmniLights[15].colour.x, g_globalOmniLights[15].colour.y, g_globalOmniLights[15].colour.z, g_globalOmniLights[15].colour.w);
    fxo_cb_4[47] = float4(g_globalOmniLights[15].areaRadius.x, g_globalOmniLights[15].areaRadius.y, g_globalOmniLights[15].areaRadius.z, g_globalOmniLights[15].areaRadius.w);
    fxo_cb_4[48] = float4(g_globalOmniLights[16].position.x, g_globalOmniLights[16].position.y, g_globalOmniLights[16].position.z, g_globalOmniLights[16].position.w);
    fxo_cb_4[49] = float4(g_globalOmniLights[16].colour.x, g_globalOmniLights[16].colour.y, g_globalOmniLights[16].colour.z, g_globalOmniLights[16].colour.w);
    fxo_cb_4[50] = float4(g_globalOmniLights[16].areaRadius.x, g_globalOmniLights[16].areaRadius.y, g_globalOmniLights[16].areaRadius.z, g_globalOmniLights[16].areaRadius.w);
    fxo_cb_4[51] = float4(g_globalOmniLights[17].position.x, g_globalOmniLights[17].position.y, g_globalOmniLights[17].position.z, g_globalOmniLights[17].position.w);
    fxo_cb_4[52] = float4(g_globalOmniLights[17].colour.x, g_globalOmniLights[17].colour.y, g_globalOmniLights[17].colour.z, g_globalOmniLights[17].colour.w);
    fxo_cb_4[53] = float4(g_globalOmniLights[17].areaRadius.x, g_globalOmniLights[17].areaRadius.y, g_globalOmniLights[17].areaRadius.z, g_globalOmniLights[17].areaRadius.w);
    fxo_cb_4[54] = float4(g_globalOmniLights[18].position.x, g_globalOmniLights[18].position.y, g_globalOmniLights[18].position.z, g_globalOmniLights[18].position.w);
    fxo_cb_4[55] = float4(g_globalOmniLights[18].colour.x, g_globalOmniLights[18].colour.y, g_globalOmniLights[18].colour.z, g_globalOmniLights[18].colour.w);
    fxo_cb_4[56] = float4(g_globalOmniLights[18].areaRadius.x, g_globalOmniLights[18].areaRadius.y, g_globalOmniLights[18].areaRadius.z, g_globalOmniLights[18].areaRadius.w);
    fxo_cb_4[57] = float4(g_globalOmniLights[19].position.x, g_globalOmniLights[19].position.y, g_globalOmniLights[19].position.z, g_globalOmniLights[19].position.w);
    fxo_cb_4[58] = float4(g_globalOmniLights[19].colour.x, g_globalOmniLights[19].colour.y, g_globalOmniLights[19].colour.z, g_globalOmniLights[19].colour.w);
    fxo_cb_4[59] = float4(g_globalOmniLights[19].areaRadius.x, g_globalOmniLights[19].areaRadius.y, g_globalOmniLights[19].areaRadius.z, g_globalOmniLights[19].areaRadius.w);
    fxo_cb_4[60] = float4(g_globalOmniLights[20].position.x, g_globalOmniLights[20].position.y, g_globalOmniLights[20].position.z, g_globalOmniLights[20].position.w);
    fxo_cb_4[61] = float4(g_globalOmniLights[20].colour.x, g_globalOmniLights[20].colour.y, g_globalOmniLights[20].colour.z, g_globalOmniLights[20].colour.w);
    fxo_cb_4[62] = float4(g_globalOmniLights[20].areaRadius.x, g_globalOmniLights[20].areaRadius.y, g_globalOmniLights[20].areaRadius.z, g_globalOmniLights[20].areaRadius.w);
    fxo_cb_4[63] = float4(g_globalOmniLights[21].position.x, g_globalOmniLights[21].position.y, g_globalOmniLights[21].position.z, g_globalOmniLights[21].position.w);
    fxo_cb_4[64] = float4(g_globalOmniLights[21].colour.x, g_globalOmniLights[21].colour.y, g_globalOmniLights[21].colour.z, g_globalOmniLights[21].colour.w);
    fxo_cb_4[65] = float4(g_globalOmniLights[21].areaRadius.x, g_globalOmniLights[21].areaRadius.y, g_globalOmniLights[21].areaRadius.z, g_globalOmniLights[21].areaRadius.w);
    fxo_cb_4[66] = float4(g_globalOmniLights[22].position.x, g_globalOmniLights[22].position.y, g_globalOmniLights[22].position.z, g_globalOmniLights[22].position.w);
    fxo_cb_4[67] = float4(g_globalOmniLights[22].colour.x, g_globalOmniLights[22].colour.y, g_globalOmniLights[22].colour.z, g_globalOmniLights[22].colour.w);
    fxo_cb_4[68] = float4(g_globalOmniLights[22].areaRadius.x, g_globalOmniLights[22].areaRadius.y, g_globalOmniLights[22].areaRadius.z, g_globalOmniLights[22].areaRadius.w);
    fxo_cb_4[69] = float4(g_globalOmniLights[23].position.x, g_globalOmniLights[23].position.y, g_globalOmniLights[23].position.z, g_globalOmniLights[23].position.w);
    fxo_cb_4[70] = float4(g_globalOmniLights[23].colour.x, g_globalOmniLights[23].colour.y, g_globalOmniLights[23].colour.z, g_globalOmniLights[23].colour.w);
    fxo_cb_4[71] = float4(g_globalOmniLights[23].areaRadius.x, g_globalOmniLights[23].areaRadius.y, g_globalOmniLights[23].areaRadius.z, g_globalOmniLights[23].areaRadius.w);
    fxo_cb_4[72] = float4(g_globalOmniLights[24].position.x, g_globalOmniLights[24].position.y, g_globalOmniLights[24].position.z, g_globalOmniLights[24].position.w);
    fxo_cb_4[73] = float4(g_globalOmniLights[24].colour.x, g_globalOmniLights[24].colour.y, g_globalOmniLights[24].colour.z, g_globalOmniLights[24].colour.w);
    fxo_cb_4[74] = float4(g_globalOmniLights[24].areaRadius.x, g_globalOmniLights[24].areaRadius.y, g_globalOmniLights[24].areaRadius.z, g_globalOmniLights[24].areaRadius.w);
    fxo_cb_4[75] = float4(g_globalOmniLights[25].position.x, g_globalOmniLights[25].position.y, g_globalOmniLights[25].position.z, g_globalOmniLights[25].position.w);
    fxo_cb_4[76] = float4(g_globalOmniLights[25].colour.x, g_globalOmniLights[25].colour.y, g_globalOmniLights[25].colour.z, g_globalOmniLights[25].colour.w);
    fxo_cb_4[77] = float4(g_globalOmniLights[25].areaRadius.x, g_globalOmniLights[25].areaRadius.y, g_globalOmniLights[25].areaRadius.z, g_globalOmniLights[25].areaRadius.w);
    fxo_cb_4[78] = float4(g_globalOmniLights[26].position.x, g_globalOmniLights[26].position.y, g_globalOmniLights[26].position.z, g_globalOmniLights[26].position.w);
    fxo_cb_4[79] = float4(g_globalOmniLights[26].colour.x, g_globalOmniLights[26].colour.y, g_globalOmniLights[26].colour.z, g_globalOmniLights[26].colour.w);
    fxo_cb_4[80] = float4(g_globalOmniLights[26].areaRadius.x, g_globalOmniLights[26].areaRadius.y, g_globalOmniLights[26].areaRadius.z, g_globalOmniLights[26].areaRadius.w);
    fxo_cb_4[81] = float4(g_globalOmniLights[27].position.x, g_globalOmniLights[27].position.y, g_globalOmniLights[27].position.z, g_globalOmniLights[27].position.w);
    fxo_cb_4[82] = float4(g_globalOmniLights[27].colour.x, g_globalOmniLights[27].colour.y, g_globalOmniLights[27].colour.z, g_globalOmniLights[27].colour.w);
    fxo_cb_4[83] = float4(g_globalOmniLights[27].areaRadius.x, g_globalOmniLights[27].areaRadius.y, g_globalOmniLights[27].areaRadius.z, g_globalOmniLights[27].areaRadius.w);
    fxo_cb_4[84] = float4(g_globalOmniLights[28].position.x, g_globalOmniLights[28].position.y, g_globalOmniLights[28].position.z, g_globalOmniLights[28].position.w);
    fxo_cb_4[85] = float4(g_globalOmniLights[28].colour.x, g_globalOmniLights[28].colour.y, g_globalOmniLights[28].colour.z, g_globalOmniLights[28].colour.w);
    fxo_cb_4[86] = float4(g_globalOmniLights[28].areaRadius.x, g_globalOmniLights[28].areaRadius.y, g_globalOmniLights[28].areaRadius.z, g_globalOmniLights[28].areaRadius.w);
    fxo_cb_4[87] = float4(g_globalOmniLights[29].position.x, g_globalOmniLights[29].position.y, g_globalOmniLights[29].position.z, g_globalOmniLights[29].position.w);
    fxo_cb_4[88] = float4(g_globalOmniLights[29].colour.x, g_globalOmniLights[29].colour.y, g_globalOmniLights[29].colour.z, g_globalOmniLights[29].colour.w);
    fxo_cb_4[89] = float4(g_globalOmniLights[29].areaRadius.x, g_globalOmniLights[29].areaRadius.y, g_globalOmniLights[29].areaRadius.z, g_globalOmniLights[29].areaRadius.w);
    fxo_cb_4[90] = float4(g_globalOmniLights[30].position.x, g_globalOmniLights[30].position.y, g_globalOmniLights[30].position.z, g_globalOmniLights[30].position.w);
    fxo_cb_4[91] = float4(g_globalOmniLights[30].colour.x, g_globalOmniLights[30].colour.y, g_globalOmniLights[30].colour.z, g_globalOmniLights[30].colour.w);
    fxo_cb_4[92] = float4(g_globalOmniLights[30].areaRadius.x, g_globalOmniLights[30].areaRadius.y, g_globalOmniLights[30].areaRadius.z, g_globalOmniLights[30].areaRadius.w);
    fxo_cb_4[93] = float4(g_globalOmniLights[31].position.x, g_globalOmniLights[31].position.y, g_globalOmniLights[31].position.z, g_globalOmniLights[31].position.w);
    fxo_cb_4[94] = float4(g_globalOmniLights[31].colour.x, g_globalOmniLights[31].colour.y, g_globalOmniLights[31].colour.z, g_globalOmniLights[31].colour.w);
    fxo_cb_4[95] = float4(g_globalOmniLights[31].areaRadius.x, g_globalOmniLights[31].areaRadius.y, g_globalOmniLights[31].areaRadius.z, g_globalOmniLights[31].areaRadius.w);
    fxo_cb_4[96] = float4(g_globalOmniLights[32].position.x, g_globalOmniLights[32].position.y, g_globalOmniLights[32].position.z, g_globalOmniLights[32].position.w);
    fxo_cb_4[97] = float4(g_globalOmniLights[32].colour.x, g_globalOmniLights[32].colour.y, g_globalOmniLights[32].colour.z, g_globalOmniLights[32].colour.w);
    fxo_cb_4[98] = float4(g_globalOmniLights[32].areaRadius.x, g_globalOmniLights[32].areaRadius.y, g_globalOmniLights[32].areaRadius.z, g_globalOmniLights[32].areaRadius.w);
    fxo_cb_4[99] = float4(g_globalOmniLights[33].position.x, g_globalOmniLights[33].position.y, g_globalOmniLights[33].position.z, g_globalOmniLights[33].position.w);
    fxo_cb_4[100] = float4(g_globalOmniLights[33].colour.x, g_globalOmniLights[33].colour.y, g_globalOmniLights[33].colour.z, g_globalOmniLights[33].colour.w);
    fxo_cb_4[101] = float4(g_globalOmniLights[33].areaRadius.x, g_globalOmniLights[33].areaRadius.y, g_globalOmniLights[33].areaRadius.z, g_globalOmniLights[33].areaRadius.w);
    fxo_cb_4[102] = float4(g_globalOmniLights[34].position.x, g_globalOmniLights[34].position.y, g_globalOmniLights[34].position.z, g_globalOmniLights[34].position.w);
    fxo_cb_4[103] = float4(g_globalOmniLights[34].colour.x, g_globalOmniLights[34].colour.y, g_globalOmniLights[34].colour.z, g_globalOmniLights[34].colour.w);
    fxo_cb_4[104] = float4(g_globalOmniLights[34].areaRadius.x, g_globalOmniLights[34].areaRadius.y, g_globalOmniLights[34].areaRadius.z, g_globalOmniLights[34].areaRadius.w);
    fxo_cb_4[105] = float4(g_globalOmniLights[35].position.x, g_globalOmniLights[35].position.y, g_globalOmniLights[35].position.z, g_globalOmniLights[35].position.w);
    fxo_cb_4[106] = float4(g_globalOmniLights[35].colour.x, g_globalOmniLights[35].colour.y, g_globalOmniLights[35].colour.z, g_globalOmniLights[35].colour.w);
    fxo_cb_4[107] = float4(g_globalOmniLights[35].areaRadius.x, g_globalOmniLights[35].areaRadius.y, g_globalOmniLights[35].areaRadius.z, g_globalOmniLights[35].areaRadius.w);
    fxo_cb_4[108] = float4(g_globalOmniLights[36].position.x, g_globalOmniLights[36].position.y, g_globalOmniLights[36].position.z, g_globalOmniLights[36].position.w);
    fxo_cb_4[109] = float4(g_globalOmniLights[36].colour.x, g_globalOmniLights[36].colour.y, g_globalOmniLights[36].colour.z, g_globalOmniLights[36].colour.w);
    fxo_cb_4[110] = float4(g_globalOmniLights[36].areaRadius.x, g_globalOmniLights[36].areaRadius.y, g_globalOmniLights[36].areaRadius.z, g_globalOmniLights[36].areaRadius.w);
    fxo_cb_4[111] = float4(g_globalOmniLights[37].position.x, g_globalOmniLights[37].position.y, g_globalOmniLights[37].position.z, g_globalOmniLights[37].position.w);
    fxo_cb_4[112] = float4(g_globalOmniLights[37].colour.x, g_globalOmniLights[37].colour.y, g_globalOmniLights[37].colour.z, g_globalOmniLights[37].colour.w);
    fxo_cb_4[113] = float4(g_globalOmniLights[37].areaRadius.x, g_globalOmniLights[37].areaRadius.y, g_globalOmniLights[37].areaRadius.z, g_globalOmniLights[37].areaRadius.w);
    fxo_cb_4[114] = float4(g_globalOmniLights[38].position.x, g_globalOmniLights[38].position.y, g_globalOmniLights[38].position.z, g_globalOmniLights[38].position.w);
    fxo_cb_4[115] = float4(g_globalOmniLights[38].colour.x, g_globalOmniLights[38].colour.y, g_globalOmniLights[38].colour.z, g_globalOmniLights[38].colour.w);
    fxo_cb_4[116] = float4(g_globalOmniLights[38].areaRadius.x, g_globalOmniLights[38].areaRadius.y, g_globalOmniLights[38].areaRadius.z, g_globalOmniLights[38].areaRadius.w);
    fxo_cb_4[117] = float4(g_globalOmniLights[39].position.x, g_globalOmniLights[39].position.y, g_globalOmniLights[39].position.z, g_globalOmniLights[39].position.w);
    fxo_cb_4[118] = float4(g_globalOmniLights[39].colour.x, g_globalOmniLights[39].colour.y, g_globalOmniLights[39].colour.z, g_globalOmniLights[39].colour.w);
    fxo_cb_4[119] = float4(g_globalOmniLights[39].areaRadius.x, g_globalOmniLights[39].areaRadius.y, g_globalOmniLights[39].areaRadius.z, g_globalOmniLights[39].areaRadius.w);
    fxo_cb_4[120] = float4(g_globalOmniLights[40].position.x, g_globalOmniLights[40].position.y, g_globalOmniLights[40].position.z, g_globalOmniLights[40].position.w);
    fxo_cb_4[121] = float4(g_globalOmniLights[40].colour.x, g_globalOmniLights[40].colour.y, g_globalOmniLights[40].colour.z, g_globalOmniLights[40].colour.w);
    fxo_cb_4[122] = float4(g_globalOmniLights[40].areaRadius.x, g_globalOmniLights[40].areaRadius.y, g_globalOmniLights[40].areaRadius.z, g_globalOmniLights[40].areaRadius.w);
    fxo_cb_4[123] = float4(g_globalOmniLights[41].position.x, g_globalOmniLights[41].position.y, g_globalOmniLights[41].position.z, g_globalOmniLights[41].position.w);
    fxo_cb_4[124] = float4(g_globalOmniLights[41].colour.x, g_globalOmniLights[41].colour.y, g_globalOmniLights[41].colour.z, g_globalOmniLights[41].colour.w);
    fxo_cb_4[125] = float4(g_globalOmniLights[41].areaRadius.x, g_globalOmniLights[41].areaRadius.y, g_globalOmniLights[41].areaRadius.z, g_globalOmniLights[41].areaRadius.w);
    fxo_cb_4[126] = float4(g_globalOmniLights[42].position.x, g_globalOmniLights[42].position.y, g_globalOmniLights[42].position.z, g_globalOmniLights[42].position.w);
    fxo_cb_4[127] = float4(g_globalOmniLights[42].colour.x, g_globalOmniLights[42].colour.y, g_globalOmniLights[42].colour.z, g_globalOmniLights[42].colour.w);
    fxo_cb_4[128] = float4(g_globalOmniLights[42].areaRadius.x, g_globalOmniLights[42].areaRadius.y, g_globalOmniLights[42].areaRadius.z, g_globalOmniLights[42].areaRadius.w);
    fxo_cb_4[129] = float4(g_globalOmniLights[43].position.x, g_globalOmniLights[43].position.y, g_globalOmniLights[43].position.z, g_globalOmniLights[43].position.w);
    fxo_cb_4[130] = float4(g_globalOmniLights[43].colour.x, g_globalOmniLights[43].colour.y, g_globalOmniLights[43].colour.z, g_globalOmniLights[43].colour.w);
    fxo_cb_4[131] = float4(g_globalOmniLights[43].areaRadius.x, g_globalOmniLights[43].areaRadius.y, g_globalOmniLights[43].areaRadius.z, g_globalOmniLights[43].areaRadius.w);
    fxo_cb_4[132] = float4(g_globalOmniLights[44].position.x, g_globalOmniLights[44].position.y, g_globalOmniLights[44].position.z, g_globalOmniLights[44].position.w);
    fxo_cb_4[133] = float4(g_globalOmniLights[44].colour.x, g_globalOmniLights[44].colour.y, g_globalOmniLights[44].colour.z, g_globalOmniLights[44].colour.w);
    fxo_cb_4[134] = float4(g_globalOmniLights[44].areaRadius.x, g_globalOmniLights[44].areaRadius.y, g_globalOmniLights[44].areaRadius.z, g_globalOmniLights[44].areaRadius.w);
    fxo_cb_4[135] = float4(g_globalOmniLights[45].position.x, g_globalOmniLights[45].position.y, g_globalOmniLights[45].position.z, g_globalOmniLights[45].position.w);
    fxo_cb_4[136] = float4(g_globalOmniLights[45].colour.x, g_globalOmniLights[45].colour.y, g_globalOmniLights[45].colour.z, g_globalOmniLights[45].colour.w);
    fxo_cb_4[137] = float4(g_globalOmniLights[45].areaRadius.x, g_globalOmniLights[45].areaRadius.y, g_globalOmniLights[45].areaRadius.z, g_globalOmniLights[45].areaRadius.w);
    fxo_cb_4[138] = float4(g_globalOmniLights[46].position.x, g_globalOmniLights[46].position.y, g_globalOmniLights[46].position.z, g_globalOmniLights[46].position.w);
    fxo_cb_4[139] = float4(g_globalOmniLights[46].colour.x, g_globalOmniLights[46].colour.y, g_globalOmniLights[46].colour.z, g_globalOmniLights[46].colour.w);
    fxo_cb_4[140] = float4(g_globalOmniLights[46].areaRadius.x, g_globalOmniLights[46].areaRadius.y, g_globalOmniLights[46].areaRadius.z, g_globalOmniLights[46].areaRadius.w);
    fxo_cb_4[141] = float4(g_globalOmniLights[47].position.x, g_globalOmniLights[47].position.y, g_globalOmniLights[47].position.z, g_globalOmniLights[47].position.w);
    fxo_cb_4[142] = float4(g_globalOmniLights[47].colour.x, g_globalOmniLights[47].colour.y, g_globalOmniLights[47].colour.z, g_globalOmniLights[47].colour.w);
    fxo_cb_4[143] = float4(g_globalOmniLights[47].areaRadius.x, g_globalOmniLights[47].areaRadius.y, g_globalOmniLights[47].areaRadius.z, g_globalOmniLights[47].areaRadius.w);
    fxo_cb_4[144] = float4(g_globalOmniLights[48].position.x, g_globalOmniLights[48].position.y, g_globalOmniLights[48].position.z, g_globalOmniLights[48].position.w);
    fxo_cb_4[145] = float4(g_globalOmniLights[48].colour.x, g_globalOmniLights[48].colour.y, g_globalOmniLights[48].colour.z, g_globalOmniLights[48].colour.w);
    fxo_cb_4[146] = float4(g_globalOmniLights[48].areaRadius.x, g_globalOmniLights[48].areaRadius.y, g_globalOmniLights[48].areaRadius.z, g_globalOmniLights[48].areaRadius.w);
    fxo_cb_4[147] = float4(g_globalOmniLights[49].position.x, g_globalOmniLights[49].position.y, g_globalOmniLights[49].position.z, g_globalOmniLights[49].position.w);
    fxo_cb_4[148] = float4(g_globalOmniLights[49].colour.x, g_globalOmniLights[49].colour.y, g_globalOmniLights[49].colour.z, g_globalOmniLights[49].colour.w);
    fxo_cb_4[149] = float4(g_globalOmniLights[49].areaRadius.x, g_globalOmniLights[49].areaRadius.y, g_globalOmniLights[49].areaRadius.z, g_globalOmniLights[49].areaRadius.w);
    fxo_cb_4[150] = float4(g_globalOmniLights[50].position.x, g_globalOmniLights[50].position.y, g_globalOmniLights[50].position.z, g_globalOmniLights[50].position.w);
    fxo_cb_4[151] = float4(g_globalOmniLights[50].colour.x, g_globalOmniLights[50].colour.y, g_globalOmniLights[50].colour.z, g_globalOmniLights[50].colour.w);
    fxo_cb_4[152] = float4(g_globalOmniLights[50].areaRadius.x, g_globalOmniLights[50].areaRadius.y, g_globalOmniLights[50].areaRadius.z, g_globalOmniLights[50].areaRadius.w);
    fxo_cb_4[153] = float4(g_globalOmniLights[51].position.x, g_globalOmniLights[51].position.y, g_globalOmniLights[51].position.z, g_globalOmniLights[51].position.w);
    fxo_cb_4[154] = float4(g_globalOmniLights[51].colour.x, g_globalOmniLights[51].colour.y, g_globalOmniLights[51].colour.z, g_globalOmniLights[51].colour.w);
    fxo_cb_4[155] = float4(g_globalOmniLights[51].areaRadius.x, g_globalOmniLights[51].areaRadius.y, g_globalOmniLights[51].areaRadius.z, g_globalOmniLights[51].areaRadius.w);
    fxo_cb_4[156] = float4(g_globalOmniLights[52].position.x, g_globalOmniLights[52].position.y, g_globalOmniLights[52].position.z, g_globalOmniLights[52].position.w);
    fxo_cb_4[157] = float4(g_globalOmniLights[52].colour.x, g_globalOmniLights[52].colour.y, g_globalOmniLights[52].colour.z, g_globalOmniLights[52].colour.w);
    fxo_cb_4[158] = float4(g_globalOmniLights[52].areaRadius.x, g_globalOmniLights[52].areaRadius.y, g_globalOmniLights[52].areaRadius.z, g_globalOmniLights[52].areaRadius.w);
    fxo_cb_4[159] = float4(g_globalOmniLights[53].position.x, g_globalOmniLights[53].position.y, g_globalOmniLights[53].position.z, g_globalOmniLights[53].position.w);
    fxo_cb_4[160] = float4(g_globalOmniLights[53].colour.x, g_globalOmniLights[53].colour.y, g_globalOmniLights[53].colour.z, g_globalOmniLights[53].colour.w);
    fxo_cb_4[161] = float4(g_globalOmniLights[53].areaRadius.x, g_globalOmniLights[53].areaRadius.y, g_globalOmniLights[53].areaRadius.z, g_globalOmniLights[53].areaRadius.w);
    fxo_cb_4[162] = float4(g_globalOmniLights[54].position.x, g_globalOmniLights[54].position.y, g_globalOmniLights[54].position.z, g_globalOmniLights[54].position.w);
    fxo_cb_4[163] = float4(g_globalOmniLights[54].colour.x, g_globalOmniLights[54].colour.y, g_globalOmniLights[54].colour.z, g_globalOmniLights[54].colour.w);
    fxo_cb_4[164] = float4(g_globalOmniLights[54].areaRadius.x, g_globalOmniLights[54].areaRadius.y, g_globalOmniLights[54].areaRadius.z, g_globalOmniLights[54].areaRadius.w);
    fxo_cb_4[165] = float4(g_globalOmniLights[55].position.x, g_globalOmniLights[55].position.y, g_globalOmniLights[55].position.z, g_globalOmniLights[55].position.w);
    fxo_cb_4[166] = float4(g_globalOmniLights[55].colour.x, g_globalOmniLights[55].colour.y, g_globalOmniLights[55].colour.z, g_globalOmniLights[55].colour.w);
    fxo_cb_4[167] = float4(g_globalOmniLights[55].areaRadius.x, g_globalOmniLights[55].areaRadius.y, g_globalOmniLights[55].areaRadius.z, g_globalOmniLights[55].areaRadius.w);
    fxo_cb_4[168] = float4(g_globalOmniLights[56].position.x, g_globalOmniLights[56].position.y, g_globalOmniLights[56].position.z, g_globalOmniLights[56].position.w);
    fxo_cb_4[169] = float4(g_globalOmniLights[56].colour.x, g_globalOmniLights[56].colour.y, g_globalOmniLights[56].colour.z, g_globalOmniLights[56].colour.w);
    fxo_cb_4[170] = float4(g_globalOmniLights[56].areaRadius.x, g_globalOmniLights[56].areaRadius.y, g_globalOmniLights[56].areaRadius.z, g_globalOmniLights[56].areaRadius.w);
    fxo_cb_4[171] = float4(g_globalOmniLights[57].position.x, g_globalOmniLights[57].position.y, g_globalOmniLights[57].position.z, g_globalOmniLights[57].position.w);
    fxo_cb_4[172] = float4(g_globalOmniLights[57].colour.x, g_globalOmniLights[57].colour.y, g_globalOmniLights[57].colour.z, g_globalOmniLights[57].colour.w);
    fxo_cb_4[173] = float4(g_globalOmniLights[57].areaRadius.x, g_globalOmniLights[57].areaRadius.y, g_globalOmniLights[57].areaRadius.z, g_globalOmniLights[57].areaRadius.w);
    fxo_cb_4[174] = float4(g_globalOmniLights[58].position.x, g_globalOmniLights[58].position.y, g_globalOmniLights[58].position.z, g_globalOmniLights[58].position.w);
    fxo_cb_4[175] = float4(g_globalOmniLights[58].colour.x, g_globalOmniLights[58].colour.y, g_globalOmniLights[58].colour.z, g_globalOmniLights[58].colour.w);
    fxo_cb_4[176] = float4(g_globalOmniLights[58].areaRadius.x, g_globalOmniLights[58].areaRadius.y, g_globalOmniLights[58].areaRadius.z, g_globalOmniLights[58].areaRadius.w);
    fxo_cb_4[177] = float4(g_globalOmniLights[59].position.x, g_globalOmniLights[59].position.y, g_globalOmniLights[59].position.z, g_globalOmniLights[59].position.w);
    fxo_cb_4[178] = float4(g_globalOmniLights[59].colour.x, g_globalOmniLights[59].colour.y, g_globalOmniLights[59].colour.z, g_globalOmniLights[59].colour.w);
    fxo_cb_4[179] = float4(g_globalOmniLights[59].areaRadius.x, g_globalOmniLights[59].areaRadius.y, g_globalOmniLights[59].areaRadius.z, g_globalOmniLights[59].areaRadius.w);
    fxo_cb_4[180] = float4(g_globalOmniLights[60].position.x, g_globalOmniLights[60].position.y, g_globalOmniLights[60].position.z, g_globalOmniLights[60].position.w);
    fxo_cb_4[181] = float4(g_globalOmniLights[60].colour.x, g_globalOmniLights[60].colour.y, g_globalOmniLights[60].colour.z, g_globalOmniLights[60].colour.w);
    fxo_cb_4[182] = float4(g_globalOmniLights[60].areaRadius.x, g_globalOmniLights[60].areaRadius.y, g_globalOmniLights[60].areaRadius.z, g_globalOmniLights[60].areaRadius.w);
    fxo_cb_4[183] = float4(g_globalOmniLights[61].position.x, g_globalOmniLights[61].position.y, g_globalOmniLights[61].position.z, g_globalOmniLights[61].position.w);
    fxo_cb_4[184] = float4(g_globalOmniLights[61].colour.x, g_globalOmniLights[61].colour.y, g_globalOmniLights[61].colour.z, g_globalOmniLights[61].colour.w);
    fxo_cb_4[185] = float4(g_globalOmniLights[61].areaRadius.x, g_globalOmniLights[61].areaRadius.y, g_globalOmniLights[61].areaRadius.z, g_globalOmniLights[61].areaRadius.w);
    fxo_cb_4[186] = float4(g_globalOmniLights[62].position.x, g_globalOmniLights[62].position.y, g_globalOmniLights[62].position.z, g_globalOmniLights[62].position.w);
    fxo_cb_4[187] = float4(g_globalOmniLights[62].colour.x, g_globalOmniLights[62].colour.y, g_globalOmniLights[62].colour.z, g_globalOmniLights[62].colour.w);
    fxo_cb_4[188] = float4(g_globalOmniLights[62].areaRadius.x, g_globalOmniLights[62].areaRadius.y, g_globalOmniLights[62].areaRadius.z, g_globalOmniLights[62].areaRadius.w);
    fxo_cb_4[189] = float4(g_globalOmniLights[63].position.x, g_globalOmniLights[63].position.y, g_globalOmniLights[63].position.z, g_globalOmniLights[63].position.w);
    fxo_cb_4[190] = float4(g_globalOmniLights[63].colour.x, g_globalOmniLights[63].colour.y, g_globalOmniLights[63].colour.z, g_globalOmniLights[63].colour.w);
    fxo_cb_4[191] = float4(g_globalOmniLights[63].areaRadius.x, g_globalOmniLights[63].areaRadius.y, g_globalOmniLights[63].areaRadius.z, g_globalOmniLights[63].areaRadius.w);
    fxo_cb_4[192] = float4(g_globalOmniLights[64].position.x, g_globalOmniLights[64].position.y, g_globalOmniLights[64].position.z, g_globalOmniLights[64].position.w);
    fxo_cb_4[193] = float4(g_globalOmniLights[64].colour.x, g_globalOmniLights[64].colour.y, g_globalOmniLights[64].colour.z, g_globalOmniLights[64].colour.w);
    fxo_cb_4[194] = float4(g_globalOmniLights[64].areaRadius.x, g_globalOmniLights[64].areaRadius.y, g_globalOmniLights[64].areaRadius.z, g_globalOmniLights[64].areaRadius.w);
    fxo_cb_4[195] = float4(g_globalOmniLights[65].position.x, g_globalOmniLights[65].position.y, g_globalOmniLights[65].position.z, g_globalOmniLights[65].position.w);
    fxo_cb_4[196] = float4(g_globalOmniLights[65].colour.x, g_globalOmniLights[65].colour.y, g_globalOmniLights[65].colour.z, g_globalOmniLights[65].colour.w);
    fxo_cb_4[197] = float4(g_globalOmniLights[65].areaRadius.x, g_globalOmniLights[65].areaRadius.y, g_globalOmniLights[65].areaRadius.z, g_globalOmniLights[65].areaRadius.w);
    fxo_cb_4[198] = float4(g_globalOmniLights[66].position.x, g_globalOmniLights[66].position.y, g_globalOmniLights[66].position.z, g_globalOmniLights[66].position.w);
    fxo_cb_4[199] = float4(g_globalOmniLights[66].colour.x, g_globalOmniLights[66].colour.y, g_globalOmniLights[66].colour.z, g_globalOmniLights[66].colour.w);
    fxo_cb_4[200] = float4(g_globalOmniLights[66].areaRadius.x, g_globalOmniLights[66].areaRadius.y, g_globalOmniLights[66].areaRadius.z, g_globalOmniLights[66].areaRadius.w);
    fxo_cb_4[201] = float4(g_globalOmniLights[67].position.x, g_globalOmniLights[67].position.y, g_globalOmniLights[67].position.z, g_globalOmniLights[67].position.w);
    fxo_cb_4[202] = float4(g_globalOmniLights[67].colour.x, g_globalOmniLights[67].colour.y, g_globalOmniLights[67].colour.z, g_globalOmniLights[67].colour.w);
    fxo_cb_4[203] = float4(g_globalOmniLights[67].areaRadius.x, g_globalOmniLights[67].areaRadius.y, g_globalOmniLights[67].areaRadius.z, g_globalOmniLights[67].areaRadius.w);
    fxo_cb_4[204] = float4(g_globalOmniLights[68].position.x, g_globalOmniLights[68].position.y, g_globalOmniLights[68].position.z, g_globalOmniLights[68].position.w);
    fxo_cb_4[205] = float4(g_globalOmniLights[68].colour.x, g_globalOmniLights[68].colour.y, g_globalOmniLights[68].colour.z, g_globalOmniLights[68].colour.w);
    fxo_cb_4[206] = float4(g_globalOmniLights[68].areaRadius.x, g_globalOmniLights[68].areaRadius.y, g_globalOmniLights[68].areaRadius.z, g_globalOmniLights[68].areaRadius.w);
    fxo_cb_4[207] = float4(g_globalOmniLights[69].position.x, g_globalOmniLights[69].position.y, g_globalOmniLights[69].position.z, g_globalOmniLights[69].position.w);
    fxo_cb_4[208] = float4(g_globalOmniLights[69].colour.x, g_globalOmniLights[69].colour.y, g_globalOmniLights[69].colour.z, g_globalOmniLights[69].colour.w);
    fxo_cb_4[209] = float4(g_globalOmniLights[69].areaRadius.x, g_globalOmniLights[69].areaRadius.y, g_globalOmniLights[69].areaRadius.z, g_globalOmniLights[69].areaRadius.w);
    fxo_cb_4[210] = float4(g_globalOmniLights[70].position.x, g_globalOmniLights[70].position.y, g_globalOmniLights[70].position.z, g_globalOmniLights[70].position.w);
    fxo_cb_4[211] = float4(g_globalOmniLights[70].colour.x, g_globalOmniLights[70].colour.y, g_globalOmniLights[70].colour.z, g_globalOmniLights[70].colour.w);
    fxo_cb_4[212] = float4(g_globalOmniLights[70].areaRadius.x, g_globalOmniLights[70].areaRadius.y, g_globalOmniLights[70].areaRadius.z, g_globalOmniLights[70].areaRadius.w);
    fxo_cb_4[213] = float4(g_globalOmniLights[71].position.x, g_globalOmniLights[71].position.y, g_globalOmniLights[71].position.z, g_globalOmniLights[71].position.w);
    fxo_cb_4[214] = float4(g_globalOmniLights[71].colour.x, g_globalOmniLights[71].colour.y, g_globalOmniLights[71].colour.z, g_globalOmniLights[71].colour.w);
    fxo_cb_4[215] = float4(g_globalOmniLights[71].areaRadius.x, g_globalOmniLights[71].areaRadius.y, g_globalOmniLights[71].areaRadius.z, g_globalOmniLights[71].areaRadius.w);
    fxo_cb_4[216] = float4(g_globalOmniLights[72].position.x, g_globalOmniLights[72].position.y, g_globalOmniLights[72].position.z, g_globalOmniLights[72].position.w);
    fxo_cb_4[217] = float4(g_globalOmniLights[72].colour.x, g_globalOmniLights[72].colour.y, g_globalOmniLights[72].colour.z, g_globalOmniLights[72].colour.w);
    fxo_cb_4[218] = float4(g_globalOmniLights[72].areaRadius.x, g_globalOmniLights[72].areaRadius.y, g_globalOmniLights[72].areaRadius.z, g_globalOmniLights[72].areaRadius.w);
    fxo_cb_4[219] = float4(g_globalOmniLights[73].position.x, g_globalOmniLights[73].position.y, g_globalOmniLights[73].position.z, g_globalOmniLights[73].position.w);
    fxo_cb_4[220] = float4(g_globalOmniLights[73].colour.x, g_globalOmniLights[73].colour.y, g_globalOmniLights[73].colour.z, g_globalOmniLights[73].colour.w);
    fxo_cb_4[221] = float4(g_globalOmniLights[73].areaRadius.x, g_globalOmniLights[73].areaRadius.y, g_globalOmniLights[73].areaRadius.z, g_globalOmniLights[73].areaRadius.w);
    fxo_cb_4[222] = float4(g_globalOmniLights[74].position.x, g_globalOmniLights[74].position.y, g_globalOmniLights[74].position.z, g_globalOmniLights[74].position.w);
    fxo_cb_4[223] = float4(g_globalOmniLights[74].colour.x, g_globalOmniLights[74].colour.y, g_globalOmniLights[74].colour.z, g_globalOmniLights[74].colour.w);
    fxo_cb_4[224] = float4(g_globalOmniLights[74].areaRadius.x, g_globalOmniLights[74].areaRadius.y, g_globalOmniLights[74].areaRadius.z, g_globalOmniLights[74].areaRadius.w);
    fxo_cb_4[225] = float4(g_globalOmniLights[75].position.x, g_globalOmniLights[75].position.y, g_globalOmniLights[75].position.z, g_globalOmniLights[75].position.w);
    fxo_cb_4[226] = float4(g_globalOmniLights[75].colour.x, g_globalOmniLights[75].colour.y, g_globalOmniLights[75].colour.z, g_globalOmniLights[75].colour.w);
    fxo_cb_4[227] = float4(g_globalOmniLights[75].areaRadius.x, g_globalOmniLights[75].areaRadius.y, g_globalOmniLights[75].areaRadius.z, g_globalOmniLights[75].areaRadius.w);
    fxo_cb_4[228] = float4(g_globalOmniLights[76].position.x, g_globalOmniLights[76].position.y, g_globalOmniLights[76].position.z, g_globalOmniLights[76].position.w);
    fxo_cb_4[229] = float4(g_globalOmniLights[76].colour.x, g_globalOmniLights[76].colour.y, g_globalOmniLights[76].colour.z, g_globalOmniLights[76].colour.w);
    fxo_cb_4[230] = float4(g_globalOmniLights[76].areaRadius.x, g_globalOmniLights[76].areaRadius.y, g_globalOmniLights[76].areaRadius.z, g_globalOmniLights[76].areaRadius.w);
    fxo_cb_4[231] = float4(g_globalOmniLights[77].position.x, g_globalOmniLights[77].position.y, g_globalOmniLights[77].position.z, g_globalOmniLights[77].position.w);
    fxo_cb_4[232] = float4(g_globalOmniLights[77].colour.x, g_globalOmniLights[77].colour.y, g_globalOmniLights[77].colour.z, g_globalOmniLights[77].colour.w);
    fxo_cb_4[233] = float4(g_globalOmniLights[77].areaRadius.x, g_globalOmniLights[77].areaRadius.y, g_globalOmniLights[77].areaRadius.z, g_globalOmniLights[77].areaRadius.w);
    fxo_cb_4[234] = float4(g_globalOmniLights[78].position.x, g_globalOmniLights[78].position.y, g_globalOmniLights[78].position.z, g_globalOmniLights[78].position.w);
    fxo_cb_4[235] = float4(g_globalOmniLights[78].colour.x, g_globalOmniLights[78].colour.y, g_globalOmniLights[78].colour.z, g_globalOmniLights[78].colour.w);
    fxo_cb_4[236] = float4(g_globalOmniLights[78].areaRadius.x, g_globalOmniLights[78].areaRadius.y, g_globalOmniLights[78].areaRadius.z, g_globalOmniLights[78].areaRadius.w);
    fxo_cb_4[237] = float4(g_globalOmniLights[79].position.x, g_globalOmniLights[79].position.y, g_globalOmniLights[79].position.z, g_globalOmniLights[79].position.w);
    fxo_cb_4[238] = float4(g_globalOmniLights[79].colour.x, g_globalOmniLights[79].colour.y, g_globalOmniLights[79].colour.z, g_globalOmniLights[79].colour.w);
    fxo_cb_4[239] = float4(g_globalOmniLights[79].areaRadius.x, g_globalOmniLights[79].areaRadius.y, g_globalOmniLights[79].areaRadius.z, g_globalOmniLights[79].areaRadius.w);
    fxo_cb_4[240] = float4(g_globalOmniLights[80].position.x, g_globalOmniLights[80].position.y, g_globalOmniLights[80].position.z, g_globalOmniLights[80].position.w);
    fxo_cb_4[241] = float4(g_globalOmniLights[80].colour.x, g_globalOmniLights[80].colour.y, g_globalOmniLights[80].colour.z, g_globalOmniLights[80].colour.w);
    fxo_cb_4[242] = float4(g_globalOmniLights[80].areaRadius.x, g_globalOmniLights[80].areaRadius.y, g_globalOmniLights[80].areaRadius.z, g_globalOmniLights[80].areaRadius.w);
    fxo_cb_4[243] = float4(g_globalOmniLights[81].position.x, g_globalOmniLights[81].position.y, g_globalOmniLights[81].position.z, g_globalOmniLights[81].position.w);
    fxo_cb_4[244] = float4(g_globalOmniLights[81].colour.x, g_globalOmniLights[81].colour.y, g_globalOmniLights[81].colour.z, g_globalOmniLights[81].colour.w);
    fxo_cb_4[245] = float4(g_globalOmniLights[81].areaRadius.x, g_globalOmniLights[81].areaRadius.y, g_globalOmniLights[81].areaRadius.z, g_globalOmniLights[81].areaRadius.w);
    fxo_cb_4[246] = float4(g_globalOmniLights[82].position.x, g_globalOmniLights[82].position.y, g_globalOmniLights[82].position.z, g_globalOmniLights[82].position.w);
    fxo_cb_4[247] = float4(g_globalOmniLights[82].colour.x, g_globalOmniLights[82].colour.y, g_globalOmniLights[82].colour.z, g_globalOmniLights[82].colour.w);
    fxo_cb_4[248] = float4(g_globalOmniLights[82].areaRadius.x, g_globalOmniLights[82].areaRadius.y, g_globalOmniLights[82].areaRadius.z, g_globalOmniLights[82].areaRadius.w);
    fxo_cb_4[249] = float4(g_globalOmniLights[83].position.x, g_globalOmniLights[83].position.y, g_globalOmniLights[83].position.z, g_globalOmniLights[83].position.w);
    fxo_cb_4[250] = float4(g_globalOmniLights[83].colour.x, g_globalOmniLights[83].colour.y, g_globalOmniLights[83].colour.z, g_globalOmniLights[83].colour.w);
    fxo_cb_4[251] = float4(g_globalOmniLights[83].areaRadius.x, g_globalOmniLights[83].areaRadius.y, g_globalOmniLights[83].areaRadius.z, g_globalOmniLights[83].areaRadius.w);
    fxo_cb_4[252] = float4(g_globalOmniLights[84].position.x, g_globalOmniLights[84].position.y, g_globalOmniLights[84].position.z, g_globalOmniLights[84].position.w);
    fxo_cb_4[253] = float4(g_globalOmniLights[84].colour.x, g_globalOmniLights[84].colour.y, g_globalOmniLights[84].colour.z, g_globalOmniLights[84].colour.w);
    fxo_cb_4[254] = float4(g_globalOmniLights[84].areaRadius.x, g_globalOmniLights[84].areaRadius.y, g_globalOmniLights[84].areaRadius.z, g_globalOmniLights[84].areaRadius.w);
    fxo_cb_4[255] = float4(g_globalOmniLights[85].position.x, g_globalOmniLights[85].position.y, g_globalOmniLights[85].position.z, g_globalOmniLights[85].position.w);
    fxo_cb_4[256] = float4(g_globalOmniLights[85].colour.x, g_globalOmniLights[85].colour.y, g_globalOmniLights[85].colour.z, g_globalOmniLights[85].colour.w);
    fxo_cb_4[257] = float4(g_globalOmniLights[85].areaRadius.x, g_globalOmniLights[85].areaRadius.y, g_globalOmniLights[85].areaRadius.z, g_globalOmniLights[85].areaRadius.w);
    fxo_cb_4[258] = float4(g_globalOmniLights[86].position.x, g_globalOmniLights[86].position.y, g_globalOmniLights[86].position.z, g_globalOmniLights[86].position.w);
    fxo_cb_4[259] = float4(g_globalOmniLights[86].colour.x, g_globalOmniLights[86].colour.y, g_globalOmniLights[86].colour.z, g_globalOmniLights[86].colour.w);
    fxo_cb_4[260] = float4(g_globalOmniLights[86].areaRadius.x, g_globalOmniLights[86].areaRadius.y, g_globalOmniLights[86].areaRadius.z, g_globalOmniLights[86].areaRadius.w);
    fxo_cb_4[261] = float4(g_globalOmniLights[87].position.x, g_globalOmniLights[87].position.y, g_globalOmniLights[87].position.z, g_globalOmniLights[87].position.w);
    fxo_cb_4[262] = float4(g_globalOmniLights[87].colour.x, g_globalOmniLights[87].colour.y, g_globalOmniLights[87].colour.z, g_globalOmniLights[87].colour.w);
    fxo_cb_4[263] = float4(g_globalOmniLights[87].areaRadius.x, g_globalOmniLights[87].areaRadius.y, g_globalOmniLights[87].areaRadius.z, g_globalOmniLights[87].areaRadius.w);
    fxo_cb_4[264] = float4(g_globalOmniLights[88].position.x, g_globalOmniLights[88].position.y, g_globalOmniLights[88].position.z, g_globalOmniLights[88].position.w);
    fxo_cb_4[265] = float4(g_globalOmniLights[88].colour.x, g_globalOmniLights[88].colour.y, g_globalOmniLights[88].colour.z, g_globalOmniLights[88].colour.w);
    fxo_cb_4[266] = float4(g_globalOmniLights[88].areaRadius.x, g_globalOmniLights[88].areaRadius.y, g_globalOmniLights[88].areaRadius.z, g_globalOmniLights[88].areaRadius.w);
    fxo_cb_4[267] = float4(g_globalOmniLights[89].position.x, g_globalOmniLights[89].position.y, g_globalOmniLights[89].position.z, g_globalOmniLights[89].position.w);
    fxo_cb_4[268] = float4(g_globalOmniLights[89].colour.x, g_globalOmniLights[89].colour.y, g_globalOmniLights[89].colour.z, g_globalOmniLights[89].colour.w);
    fxo_cb_4[269] = float4(g_globalOmniLights[89].areaRadius.x, g_globalOmniLights[89].areaRadius.y, g_globalOmniLights[89].areaRadius.z, g_globalOmniLights[89].areaRadius.w);
    fxo_cb_4[270] = float4(g_globalOmniLights[90].position.x, g_globalOmniLights[90].position.y, g_globalOmniLights[90].position.z, g_globalOmniLights[90].position.w);
    fxo_cb_4[271] = float4(g_globalOmniLights[90].colour.x, g_globalOmniLights[90].colour.y, g_globalOmniLights[90].colour.z, g_globalOmniLights[90].colour.w);
    fxo_cb_4[272] = float4(g_globalOmniLights[90].areaRadius.x, g_globalOmniLights[90].areaRadius.y, g_globalOmniLights[90].areaRadius.z, g_globalOmniLights[90].areaRadius.w);
    fxo_cb_4[273] = float4(g_globalOmniLights[91].position.x, g_globalOmniLights[91].position.y, g_globalOmniLights[91].position.z, g_globalOmniLights[91].position.w);
    fxo_cb_4[274] = float4(g_globalOmniLights[91].colour.x, g_globalOmniLights[91].colour.y, g_globalOmniLights[91].colour.z, g_globalOmniLights[91].colour.w);
    fxo_cb_4[275] = float4(g_globalOmniLights[91].areaRadius.x, g_globalOmniLights[91].areaRadius.y, g_globalOmniLights[91].areaRadius.z, g_globalOmniLights[91].areaRadius.w);
    fxo_cb_4[276] = float4(g_globalOmniLights[92].position.x, g_globalOmniLights[92].position.y, g_globalOmniLights[92].position.z, g_globalOmniLights[92].position.w);
    fxo_cb_4[277] = float4(g_globalOmniLights[92].colour.x, g_globalOmniLights[92].colour.y, g_globalOmniLights[92].colour.z, g_globalOmniLights[92].colour.w);
    fxo_cb_4[278] = float4(g_globalOmniLights[92].areaRadius.x, g_globalOmniLights[92].areaRadius.y, g_globalOmniLights[92].areaRadius.z, g_globalOmniLights[92].areaRadius.w);
    fxo_cb_4[279] = float4(g_globalOmniLights[93].position.x, g_globalOmniLights[93].position.y, g_globalOmniLights[93].position.z, g_globalOmniLights[93].position.w);
    fxo_cb_4[280] = float4(g_globalOmniLights[93].colour.x, g_globalOmniLights[93].colour.y, g_globalOmniLights[93].colour.z, g_globalOmniLights[93].colour.w);
    fxo_cb_4[281] = float4(g_globalOmniLights[93].areaRadius.x, g_globalOmniLights[93].areaRadius.y, g_globalOmniLights[93].areaRadius.z, g_globalOmniLights[93].areaRadius.w);
    fxo_cb_4[282] = float4(g_globalOmniLights[94].position.x, g_globalOmniLights[94].position.y, g_globalOmniLights[94].position.z, g_globalOmniLights[94].position.w);
    fxo_cb_4[283] = float4(g_globalOmniLights[94].colour.x, g_globalOmniLights[94].colour.y, g_globalOmniLights[94].colour.z, g_globalOmniLights[94].colour.w);
    fxo_cb_4[284] = float4(g_globalOmniLights[94].areaRadius.x, g_globalOmniLights[94].areaRadius.y, g_globalOmniLights[94].areaRadius.z, g_globalOmniLights[94].areaRadius.w);
    fxo_cb_4[285] = float4(g_globalOmniLights[95].position.x, g_globalOmniLights[95].position.y, g_globalOmniLights[95].position.z, g_globalOmniLights[95].position.w);
    fxo_cb_4[286] = float4(g_globalOmniLights[95].colour.x, g_globalOmniLights[95].colour.y, g_globalOmniLights[95].colour.z, g_globalOmniLights[95].colour.w);
    fxo_cb_4[287] = float4(g_globalOmniLights[95].areaRadius.x, g_globalOmniLights[95].areaRadius.y, g_globalOmniLights[95].areaRadius.z, g_globalOmniLights[95].areaRadius.w);
    fxo_cb_4[288] = float4(g_globalOmniLights[96].position.x, g_globalOmniLights[96].position.y, g_globalOmniLights[96].position.z, g_globalOmniLights[96].position.w);
    fxo_cb_4[289] = float4(g_globalOmniLights[96].colour.x, g_globalOmniLights[96].colour.y, g_globalOmniLights[96].colour.z, g_globalOmniLights[96].colour.w);
    fxo_cb_4[290] = float4(g_globalOmniLights[96].areaRadius.x, g_globalOmniLights[96].areaRadius.y, g_globalOmniLights[96].areaRadius.z, g_globalOmniLights[96].areaRadius.w);
    fxo_cb_4[291] = float4(g_globalOmniLights[97].position.x, g_globalOmniLights[97].position.y, g_globalOmniLights[97].position.z, g_globalOmniLights[97].position.w);
    fxo_cb_4[292] = float4(g_globalOmniLights[97].colour.x, g_globalOmniLights[97].colour.y, g_globalOmniLights[97].colour.z, g_globalOmniLights[97].colour.w);
    fxo_cb_4[293] = float4(g_globalOmniLights[97].areaRadius.x, g_globalOmniLights[97].areaRadius.y, g_globalOmniLights[97].areaRadius.z, g_globalOmniLights[97].areaRadius.w);
    fxo_cb_4[294] = float4(g_globalOmniLights[98].position.x, g_globalOmniLights[98].position.y, g_globalOmniLights[98].position.z, g_globalOmniLights[98].position.w);
    fxo_cb_4[295] = float4(g_globalOmniLights[98].colour.x, g_globalOmniLights[98].colour.y, g_globalOmniLights[98].colour.z, g_globalOmniLights[98].colour.w);
    fxo_cb_4[296] = float4(g_globalOmniLights[98].areaRadius.x, g_globalOmniLights[98].areaRadius.y, g_globalOmniLights[98].areaRadius.z, g_globalOmniLights[98].areaRadius.w);
    fxo_cb_4[297] = float4(g_globalOmniLights[99].position.x, g_globalOmniLights[99].position.y, g_globalOmniLights[99].position.z, g_globalOmniLights[99].position.w);
    fxo_cb_4[298] = float4(g_globalOmniLights[99].colour.x, g_globalOmniLights[99].colour.y, g_globalOmniLights[99].colour.z, g_globalOmniLights[99].colour.w);
    fxo_cb_4[299] = float4(g_globalOmniLights[99].areaRadius.x, g_globalOmniLights[99].areaRadius.y, g_globalOmniLights[99].areaRadius.z, g_globalOmniLights[99].areaRadius.w);
    fxo_cb_4[300] = float4(g_globalOmniLights[100].position.x, g_globalOmniLights[100].position.y, g_globalOmniLights[100].position.z, g_globalOmniLights[100].position.w);
    fxo_cb_4[301] = float4(g_globalOmniLights[100].colour.x, g_globalOmniLights[100].colour.y, g_globalOmniLights[100].colour.z, g_globalOmniLights[100].colour.w);
    fxo_cb_4[302] = float4(g_globalOmniLights[100].areaRadius.x, g_globalOmniLights[100].areaRadius.y, g_globalOmniLights[100].areaRadius.z, g_globalOmniLights[100].areaRadius.w);
    fxo_cb_4[303] = float4(g_globalOmniLights[101].position.x, g_globalOmniLights[101].position.y, g_globalOmniLights[101].position.z, g_globalOmniLights[101].position.w);
    fxo_cb_4[304] = float4(g_globalOmniLights[101].colour.x, g_globalOmniLights[101].colour.y, g_globalOmniLights[101].colour.z, g_globalOmniLights[101].colour.w);
    fxo_cb_4[305] = float4(g_globalOmniLights[101].areaRadius.x, g_globalOmniLights[101].areaRadius.y, g_globalOmniLights[101].areaRadius.z, g_globalOmniLights[101].areaRadius.w);
    fxo_cb_4[306] = float4(g_globalOmniLights[102].position.x, g_globalOmniLights[102].position.y, g_globalOmniLights[102].position.z, g_globalOmniLights[102].position.w);
    fxo_cb_4[307] = float4(g_globalOmniLights[102].colour.x, g_globalOmniLights[102].colour.y, g_globalOmniLights[102].colour.z, g_globalOmniLights[102].colour.w);
    fxo_cb_4[308] = float4(g_globalOmniLights[102].areaRadius.x, g_globalOmniLights[102].areaRadius.y, g_globalOmniLights[102].areaRadius.z, g_globalOmniLights[102].areaRadius.w);
    fxo_cb_4[309] = float4(g_globalOmniLights[103].position.x, g_globalOmniLights[103].position.y, g_globalOmniLights[103].position.z, g_globalOmniLights[103].position.w);
    fxo_cb_4[310] = float4(g_globalOmniLights[103].colour.x, g_globalOmniLights[103].colour.y, g_globalOmniLights[103].colour.z, g_globalOmniLights[103].colour.w);
    fxo_cb_4[311] = float4(g_globalOmniLights[103].areaRadius.x, g_globalOmniLights[103].areaRadius.y, g_globalOmniLights[103].areaRadius.z, g_globalOmniLights[103].areaRadius.w);
    fxo_cb_4[312] = float4(g_globalOmniLights[104].position.x, g_globalOmniLights[104].position.y, g_globalOmniLights[104].position.z, g_globalOmniLights[104].position.w);
    fxo_cb_4[313] = float4(g_globalOmniLights[104].colour.x, g_globalOmniLights[104].colour.y, g_globalOmniLights[104].colour.z, g_globalOmniLights[104].colour.w);
    fxo_cb_4[314] = float4(g_globalOmniLights[104].areaRadius.x, g_globalOmniLights[104].areaRadius.y, g_globalOmniLights[104].areaRadius.z, g_globalOmniLights[104].areaRadius.w);
    fxo_cb_4[315] = float4(g_globalOmniLights[105].position.x, g_globalOmniLights[105].position.y, g_globalOmniLights[105].position.z, g_globalOmniLights[105].position.w);
    fxo_cb_4[316] = float4(g_globalOmniLights[105].colour.x, g_globalOmniLights[105].colour.y, g_globalOmniLights[105].colour.z, g_globalOmniLights[105].colour.w);
    fxo_cb_4[317] = float4(g_globalOmniLights[105].areaRadius.x, g_globalOmniLights[105].areaRadius.y, g_globalOmniLights[105].areaRadius.z, g_globalOmniLights[105].areaRadius.w);
    fxo_cb_4[318] = float4(g_globalOmniLights[106].position.x, g_globalOmniLights[106].position.y, g_globalOmniLights[106].position.z, g_globalOmniLights[106].position.w);
    fxo_cb_4[319] = float4(g_globalOmniLights[106].colour.x, g_globalOmniLights[106].colour.y, g_globalOmniLights[106].colour.z, g_globalOmniLights[106].colour.w);
    fxo_cb_4[320] = float4(g_globalOmniLights[106].areaRadius.x, g_globalOmniLights[106].areaRadius.y, g_globalOmniLights[106].areaRadius.z, g_globalOmniLights[106].areaRadius.w);
    fxo_cb_4[321] = float4(g_globalOmniLights[107].position.x, g_globalOmniLights[107].position.y, g_globalOmniLights[107].position.z, g_globalOmniLights[107].position.w);
    fxo_cb_4[322] = float4(g_globalOmniLights[107].colour.x, g_globalOmniLights[107].colour.y, g_globalOmniLights[107].colour.z, g_globalOmniLights[107].colour.w);
    fxo_cb_4[323] = float4(g_globalOmniLights[107].areaRadius.x, g_globalOmniLights[107].areaRadius.y, g_globalOmniLights[107].areaRadius.z, g_globalOmniLights[107].areaRadius.w);
    fxo_cb_4[324] = float4(g_globalOmniLights[108].position.x, g_globalOmniLights[108].position.y, g_globalOmniLights[108].position.z, g_globalOmniLights[108].position.w);
    fxo_cb_4[325] = float4(g_globalOmniLights[108].colour.x, g_globalOmniLights[108].colour.y, g_globalOmniLights[108].colour.z, g_globalOmniLights[108].colour.w);
    fxo_cb_4[326] = float4(g_globalOmniLights[108].areaRadius.x, g_globalOmniLights[108].areaRadius.y, g_globalOmniLights[108].areaRadius.z, g_globalOmniLights[108].areaRadius.w);
    fxo_cb_4[327] = float4(g_globalOmniLights[109].position.x, g_globalOmniLights[109].position.y, g_globalOmniLights[109].position.z, g_globalOmniLights[109].position.w);
    fxo_cb_4[328] = float4(g_globalOmniLights[109].colour.x, g_globalOmniLights[109].colour.y, g_globalOmniLights[109].colour.z, g_globalOmniLights[109].colour.w);
    fxo_cb_4[329] = float4(g_globalOmniLights[109].areaRadius.x, g_globalOmniLights[109].areaRadius.y, g_globalOmniLights[109].areaRadius.z, g_globalOmniLights[109].areaRadius.w);
    fxo_cb_4[330] = float4(g_globalOmniLights[110].position.x, g_globalOmniLights[110].position.y, g_globalOmniLights[110].position.z, g_globalOmniLights[110].position.w);
    fxo_cb_4[331] = float4(g_globalOmniLights[110].colour.x, g_globalOmniLights[110].colour.y, g_globalOmniLights[110].colour.z, g_globalOmniLights[110].colour.w);
    fxo_cb_4[332] = float4(g_globalOmniLights[110].areaRadius.x, g_globalOmniLights[110].areaRadius.y, g_globalOmniLights[110].areaRadius.z, g_globalOmniLights[110].areaRadius.w);
    fxo_cb_4[333] = float4(g_globalOmniLights[111].position.x, g_globalOmniLights[111].position.y, g_globalOmniLights[111].position.z, g_globalOmniLights[111].position.w);
    fxo_cb_4[334] = float4(g_globalOmniLights[111].colour.x, g_globalOmniLights[111].colour.y, g_globalOmniLights[111].colour.z, g_globalOmniLights[111].colour.w);
    fxo_cb_4[335] = float4(g_globalOmniLights[111].areaRadius.x, g_globalOmniLights[111].areaRadius.y, g_globalOmniLights[111].areaRadius.z, g_globalOmniLights[111].areaRadius.w);
    fxo_cb_4[336] = float4(g_globalOmniLights[112].position.x, g_globalOmniLights[112].position.y, g_globalOmniLights[112].position.z, g_globalOmniLights[112].position.w);
    fxo_cb_4[337] = float4(g_globalOmniLights[112].colour.x, g_globalOmniLights[112].colour.y, g_globalOmniLights[112].colour.z, g_globalOmniLights[112].colour.w);
    fxo_cb_4[338] = float4(g_globalOmniLights[112].areaRadius.x, g_globalOmniLights[112].areaRadius.y, g_globalOmniLights[112].areaRadius.z, g_globalOmniLights[112].areaRadius.w);
    fxo_cb_4[339] = float4(g_globalOmniLights[113].position.x, g_globalOmniLights[113].position.y, g_globalOmniLights[113].position.z, g_globalOmniLights[113].position.w);
    fxo_cb_4[340] = float4(g_globalOmniLights[113].colour.x, g_globalOmniLights[113].colour.y, g_globalOmniLights[113].colour.z, g_globalOmniLights[113].colour.w);
    fxo_cb_4[341] = float4(g_globalOmniLights[113].areaRadius.x, g_globalOmniLights[113].areaRadius.y, g_globalOmniLights[113].areaRadius.z, g_globalOmniLights[113].areaRadius.w);
    fxo_cb_4[342] = float4(g_globalOmniLights[114].position.x, g_globalOmniLights[114].position.y, g_globalOmniLights[114].position.z, g_globalOmniLights[114].position.w);
    fxo_cb_4[343] = float4(g_globalOmniLights[114].colour.x, g_globalOmniLights[114].colour.y, g_globalOmniLights[114].colour.z, g_globalOmniLights[114].colour.w);
    fxo_cb_4[344] = float4(g_globalOmniLights[114].areaRadius.x, g_globalOmniLights[114].areaRadius.y, g_globalOmniLights[114].areaRadius.z, g_globalOmniLights[114].areaRadius.w);
    fxo_cb_4[345] = float4(g_globalOmniLights[115].position.x, g_globalOmniLights[115].position.y, g_globalOmniLights[115].position.z, g_globalOmniLights[115].position.w);
    fxo_cb_4[346] = float4(g_globalOmniLights[115].colour.x, g_globalOmniLights[115].colour.y, g_globalOmniLights[115].colour.z, g_globalOmniLights[115].colour.w);
    fxo_cb_4[347] = float4(g_globalOmniLights[115].areaRadius.x, g_globalOmniLights[115].areaRadius.y, g_globalOmniLights[115].areaRadius.z, g_globalOmniLights[115].areaRadius.w);
    fxo_cb_4[348] = float4(g_globalOmniLights[116].position.x, g_globalOmniLights[116].position.y, g_globalOmniLights[116].position.z, g_globalOmniLights[116].position.w);
    fxo_cb_4[349] = float4(g_globalOmniLights[116].colour.x, g_globalOmniLights[116].colour.y, g_globalOmniLights[116].colour.z, g_globalOmniLights[116].colour.w);
    fxo_cb_4[350] = float4(g_globalOmniLights[116].areaRadius.x, g_globalOmniLights[116].areaRadius.y, g_globalOmniLights[116].areaRadius.z, g_globalOmniLights[116].areaRadius.w);
    fxo_cb_4[351] = float4(g_globalOmniLights[117].position.x, g_globalOmniLights[117].position.y, g_globalOmniLights[117].position.z, g_globalOmniLights[117].position.w);
    fxo_cb_4[352] = float4(g_globalOmniLights[117].colour.x, g_globalOmniLights[117].colour.y, g_globalOmniLights[117].colour.z, g_globalOmniLights[117].colour.w);
    fxo_cb_4[353] = float4(g_globalOmniLights[117].areaRadius.x, g_globalOmniLights[117].areaRadius.y, g_globalOmniLights[117].areaRadius.z, g_globalOmniLights[117].areaRadius.w);
    fxo_cb_4[354] = float4(g_globalOmniLights[118].position.x, g_globalOmniLights[118].position.y, g_globalOmniLights[118].position.z, g_globalOmniLights[118].position.w);
    fxo_cb_4[355] = float4(g_globalOmniLights[118].colour.x, g_globalOmniLights[118].colour.y, g_globalOmniLights[118].colour.z, g_globalOmniLights[118].colour.w);
    fxo_cb_4[356] = float4(g_globalOmniLights[118].areaRadius.x, g_globalOmniLights[118].areaRadius.y, g_globalOmniLights[118].areaRadius.z, g_globalOmniLights[118].areaRadius.w);
    fxo_cb_4[357] = float4(g_globalOmniLights[119].position.x, g_globalOmniLights[119].position.y, g_globalOmniLights[119].position.z, g_globalOmniLights[119].position.w);
    fxo_cb_4[358] = float4(g_globalOmniLights[119].colour.x, g_globalOmniLights[119].colour.y, g_globalOmniLights[119].colour.z, g_globalOmniLights[119].colour.w);
    fxo_cb_4[359] = float4(g_globalOmniLights[119].areaRadius.x, g_globalOmniLights[119].areaRadius.y, g_globalOmniLights[119].areaRadius.z, g_globalOmniLights[119].areaRadius.w);
    fxo_cb_4[360] = float4(g_globalOmniLights[120].position.x, g_globalOmniLights[120].position.y, g_globalOmniLights[120].position.z, g_globalOmniLights[120].position.w);
    fxo_cb_4[361] = float4(g_globalOmniLights[120].colour.x, g_globalOmniLights[120].colour.y, g_globalOmniLights[120].colour.z, g_globalOmniLights[120].colour.w);
    fxo_cb_4[362] = float4(g_globalOmniLights[120].areaRadius.x, g_globalOmniLights[120].areaRadius.y, g_globalOmniLights[120].areaRadius.z, g_globalOmniLights[120].areaRadius.w);
    fxo_cb_4[363] = float4(g_globalOmniLights[121].position.x, g_globalOmniLights[121].position.y, g_globalOmniLights[121].position.z, g_globalOmniLights[121].position.w);
    fxo_cb_4[364] = float4(g_globalOmniLights[121].colour.x, g_globalOmniLights[121].colour.y, g_globalOmniLights[121].colour.z, g_globalOmniLights[121].colour.w);
    fxo_cb_4[365] = float4(g_globalOmniLights[121].areaRadius.x, g_globalOmniLights[121].areaRadius.y, g_globalOmniLights[121].areaRadius.z, g_globalOmniLights[121].areaRadius.w);
    fxo_cb_4[366] = float4(g_globalOmniLights[122].position.x, g_globalOmniLights[122].position.y, g_globalOmniLights[122].position.z, g_globalOmniLights[122].position.w);
    fxo_cb_4[367] = float4(g_globalOmniLights[122].colour.x, g_globalOmniLights[122].colour.y, g_globalOmniLights[122].colour.z, g_globalOmniLights[122].colour.w);
    fxo_cb_4[368] = float4(g_globalOmniLights[122].areaRadius.x, g_globalOmniLights[122].areaRadius.y, g_globalOmniLights[122].areaRadius.z, g_globalOmniLights[122].areaRadius.w);
    fxo_cb_4[369] = float4(g_globalOmniLights[123].position.x, g_globalOmniLights[123].position.y, g_globalOmniLights[123].position.z, g_globalOmniLights[123].position.w);
    fxo_cb_4[370] = float4(g_globalOmniLights[123].colour.x, g_globalOmniLights[123].colour.y, g_globalOmniLights[123].colour.z, g_globalOmniLights[123].colour.w);
    fxo_cb_4[371] = float4(g_globalOmniLights[123].areaRadius.x, g_globalOmniLights[123].areaRadius.y, g_globalOmniLights[123].areaRadius.z, g_globalOmniLights[123].areaRadius.w);
    fxo_cb_4[372] = float4(g_globalOmniLights[124].position.x, g_globalOmniLights[124].position.y, g_globalOmniLights[124].position.z, g_globalOmniLights[124].position.w);
    fxo_cb_4[373] = float4(g_globalOmniLights[124].colour.x, g_globalOmniLights[124].colour.y, g_globalOmniLights[124].colour.z, g_globalOmniLights[124].colour.w);
    fxo_cb_4[374] = float4(g_globalOmniLights[124].areaRadius.x, g_globalOmniLights[124].areaRadius.y, g_globalOmniLights[124].areaRadius.z, g_globalOmniLights[124].areaRadius.w);
    fxo_cb_4[375] = float4(g_globalOmniLights[125].position.x, g_globalOmniLights[125].position.y, g_globalOmniLights[125].position.z, g_globalOmniLights[125].position.w);
    fxo_cb_4[376] = float4(g_globalOmniLights[125].colour.x, g_globalOmniLights[125].colour.y, g_globalOmniLights[125].colour.z, g_globalOmniLights[125].colour.w);
    fxo_cb_4[377] = float4(g_globalOmniLights[125].areaRadius.x, g_globalOmniLights[125].areaRadius.y, g_globalOmniLights[125].areaRadius.z, g_globalOmniLights[125].areaRadius.w);
    fxo_cb_4[378] = float4(g_globalOmniLights[126].position.x, g_globalOmniLights[126].position.y, g_globalOmniLights[126].position.z, g_globalOmniLights[126].position.w);
    fxo_cb_4[379] = float4(g_globalOmniLights[126].colour.x, g_globalOmniLights[126].colour.y, g_globalOmniLights[126].colour.z, g_globalOmniLights[126].colour.w);
    fxo_cb_4[380] = float4(g_globalOmniLights[126].areaRadius.x, g_globalOmniLights[126].areaRadius.y, g_globalOmniLights[126].areaRadius.z, g_globalOmniLights[126].areaRadius.w);
    fxo_cb_4[381] = float4(g_globalOmniLights[127].position.x, g_globalOmniLights[127].position.y, g_globalOmniLights[127].position.z, g_globalOmniLights[127].position.w);
    fxo_cb_4[382] = float4(g_globalOmniLights[127].colour.x, g_globalOmniLights[127].colour.y, g_globalOmniLights[127].colour.z, g_globalOmniLights[127].colour.w);
    fxo_cb_4[383] = float4(g_globalOmniLights[127].areaRadius.x, g_globalOmniLights[127].areaRadius.y, g_globalOmniLights[127].areaRadius.z, g_globalOmniLights[127].areaRadius.w);
    fxo_cb_4[384] = float4(g_globalSpotLights[0].position.x, g_globalSpotLights[0].position.y, g_globalSpotLights[0].position.z, g_globalSpotLights[0].position.w);
    fxo_cb_4[385] = float4(g_globalSpotLights[0].colour.x, g_globalSpotLights[0].colour.y, g_globalSpotLights[0].colour.z, g_globalSpotLights[0].colour.w);
    fxo_cb_4[386] = float4(g_globalSpotLights[0].attenuation.x, g_globalSpotLights[0].attenuation.y, g_globalSpotLights[0].attenuation.z, g_globalSpotLights[0].attenuation.w);
    fxo_cb_4[387] = float4(g_globalSpotLights[0].orientation.x, g_globalSpotLights[0].orientation.y, g_globalSpotLights[0].orientation.z, g_globalSpotLights[0].orientation.w);
    fxo_cb_4[388] = float4(g_globalSpotLights[1].position.x, g_globalSpotLights[1].position.y, g_globalSpotLights[1].position.z, g_globalSpotLights[1].position.w);
    fxo_cb_4[389] = float4(g_globalSpotLights[1].colour.x, g_globalSpotLights[1].colour.y, g_globalSpotLights[1].colour.z, g_globalSpotLights[1].colour.w);
    fxo_cb_4[390] = float4(g_globalSpotLights[1].attenuation.x, g_globalSpotLights[1].attenuation.y, g_globalSpotLights[1].attenuation.z, g_globalSpotLights[1].attenuation.w);
    fxo_cb_4[391] = float4(g_globalSpotLights[1].orientation.x, g_globalSpotLights[1].orientation.y, g_globalSpotLights[1].orientation.z, g_globalSpotLights[1].orientation.w);
    fxo_cb_4[392] = float4(g_globalSpotLights[2].position.x, g_globalSpotLights[2].position.y, g_globalSpotLights[2].position.z, g_globalSpotLights[2].position.w);
    fxo_cb_4[393] = float4(g_globalSpotLights[2].colour.x, g_globalSpotLights[2].colour.y, g_globalSpotLights[2].colour.z, g_globalSpotLights[2].colour.w);
    fxo_cb_4[394] = float4(g_globalSpotLights[2].attenuation.x, g_globalSpotLights[2].attenuation.y, g_globalSpotLights[2].attenuation.z, g_globalSpotLights[2].attenuation.w);
    fxo_cb_4[395] = float4(g_globalSpotLights[2].orientation.x, g_globalSpotLights[2].orientation.y, g_globalSpotLights[2].orientation.z, g_globalSpotLights[2].orientation.w);
    fxo_cb_4[396] = float4(g_globalSpotLights[3].position.x, g_globalSpotLights[3].position.y, g_globalSpotLights[3].position.z, g_globalSpotLights[3].position.w);
    fxo_cb_4[397] = float4(g_globalSpotLights[3].colour.x, g_globalSpotLights[3].colour.y, g_globalSpotLights[3].colour.z, g_globalSpotLights[3].colour.w);
    fxo_cb_4[398] = float4(g_globalSpotLights[3].attenuation.x, g_globalSpotLights[3].attenuation.y, g_globalSpotLights[3].attenuation.z, g_globalSpotLights[3].attenuation.w);
    fxo_cb_4[399] = float4(g_globalSpotLights[3].orientation.x, g_globalSpotLights[3].orientation.y, g_globalSpotLights[3].orientation.z, g_globalSpotLights[3].orientation.w);
    fxo_cb_4[400] = float4(g_globalSpotLights[4].position.x, g_globalSpotLights[4].position.y, g_globalSpotLights[4].position.z, g_globalSpotLights[4].position.w);
    fxo_cb_4[401] = float4(g_globalSpotLights[4].colour.x, g_globalSpotLights[4].colour.y, g_globalSpotLights[4].colour.z, g_globalSpotLights[4].colour.w);
    fxo_cb_4[402] = float4(g_globalSpotLights[4].attenuation.x, g_globalSpotLights[4].attenuation.y, g_globalSpotLights[4].attenuation.z, g_globalSpotLights[4].attenuation.w);
    fxo_cb_4[403] = float4(g_globalSpotLights[4].orientation.x, g_globalSpotLights[4].orientation.y, g_globalSpotLights[4].orientation.z, g_globalSpotLights[4].orientation.w);
    fxo_cb_4[404] = float4(g_globalSpotLights[5].position.x, g_globalSpotLights[5].position.y, g_globalSpotLights[5].position.z, g_globalSpotLights[5].position.w);
    fxo_cb_4[405] = float4(g_globalSpotLights[5].colour.x, g_globalSpotLights[5].colour.y, g_globalSpotLights[5].colour.z, g_globalSpotLights[5].colour.w);
    fxo_cb_4[406] = float4(g_globalSpotLights[5].attenuation.x, g_globalSpotLights[5].attenuation.y, g_globalSpotLights[5].attenuation.z, g_globalSpotLights[5].attenuation.w);
    fxo_cb_4[407] = float4(g_globalSpotLights[5].orientation.x, g_globalSpotLights[5].orientation.y, g_globalSpotLights[5].orientation.z, g_globalSpotLights[5].orientation.w);
    fxo_cb_4[408] = float4(g_globalSpotLights[6].position.x, g_globalSpotLights[6].position.y, g_globalSpotLights[6].position.z, g_globalSpotLights[6].position.w);
    fxo_cb_4[409] = float4(g_globalSpotLights[6].colour.x, g_globalSpotLights[6].colour.y, g_globalSpotLights[6].colour.z, g_globalSpotLights[6].colour.w);
    fxo_cb_4[410] = float4(g_globalSpotLights[6].attenuation.x, g_globalSpotLights[6].attenuation.y, g_globalSpotLights[6].attenuation.z, g_globalSpotLights[6].attenuation.w);
    fxo_cb_4[411] = float4(g_globalSpotLights[6].orientation.x, g_globalSpotLights[6].orientation.y, g_globalSpotLights[6].orientation.z, g_globalSpotLights[6].orientation.w);
    fxo_cb_4[412] = float4(g_globalSpotLights[7].position.x, g_globalSpotLights[7].position.y, g_globalSpotLights[7].position.z, g_globalSpotLights[7].position.w);
    fxo_cb_4[413] = float4(g_globalSpotLights[7].colour.x, g_globalSpotLights[7].colour.y, g_globalSpotLights[7].colour.z, g_globalSpotLights[7].colour.w);
    fxo_cb_4[414] = float4(g_globalSpotLights[7].attenuation.x, g_globalSpotLights[7].attenuation.y, g_globalSpotLights[7].attenuation.z, g_globalSpotLights[7].attenuation.w);
    fxo_cb_4[415] = float4(g_globalSpotLights[7].orientation.x, g_globalSpotLights[7].orientation.y, g_globalSpotLights[7].orientation.z, g_globalSpotLights[7].orientation.w);
    fxo_cb_4[416] = float4(g_globalSpotLights[8].position.x, g_globalSpotLights[8].position.y, g_globalSpotLights[8].position.z, g_globalSpotLights[8].position.w);
    fxo_cb_4[417] = float4(g_globalSpotLights[8].colour.x, g_globalSpotLights[8].colour.y, g_globalSpotLights[8].colour.z, g_globalSpotLights[8].colour.w);
    fxo_cb_4[418] = float4(g_globalSpotLights[8].attenuation.x, g_globalSpotLights[8].attenuation.y, g_globalSpotLights[8].attenuation.z, g_globalSpotLights[8].attenuation.w);
    fxo_cb_4[419] = float4(g_globalSpotLights[8].orientation.x, g_globalSpotLights[8].orientation.y, g_globalSpotLights[8].orientation.z, g_globalSpotLights[8].orientation.w);
    fxo_cb_4[420] = float4(g_globalSpotLights[9].position.x, g_globalSpotLights[9].position.y, g_globalSpotLights[9].position.z, g_globalSpotLights[9].position.w);
    fxo_cb_4[421] = float4(g_globalSpotLights[9].colour.x, g_globalSpotLights[9].colour.y, g_globalSpotLights[9].colour.z, g_globalSpotLights[9].colour.w);
    fxo_cb_4[422] = float4(g_globalSpotLights[9].attenuation.x, g_globalSpotLights[9].attenuation.y, g_globalSpotLights[9].attenuation.z, g_globalSpotLights[9].attenuation.w);
    fxo_cb_4[423] = float4(g_globalSpotLights[9].orientation.x, g_globalSpotLights[9].orientation.y, g_globalSpotLights[9].orientation.z, g_globalSpotLights[9].orientation.w);
    fxo_cb_4[424] = float4(g_globalSpotLights[10].position.x, g_globalSpotLights[10].position.y, g_globalSpotLights[10].position.z, g_globalSpotLights[10].position.w);
    fxo_cb_4[425] = float4(g_globalSpotLights[10].colour.x, g_globalSpotLights[10].colour.y, g_globalSpotLights[10].colour.z, g_globalSpotLights[10].colour.w);
    fxo_cb_4[426] = float4(g_globalSpotLights[10].attenuation.x, g_globalSpotLights[10].attenuation.y, g_globalSpotLights[10].attenuation.z, g_globalSpotLights[10].attenuation.w);
    fxo_cb_4[427] = float4(g_globalSpotLights[10].orientation.x, g_globalSpotLights[10].orientation.y, g_globalSpotLights[10].orientation.z, g_globalSpotLights[10].orientation.w);
    fxo_cb_4[428] = float4(g_globalSpotLights[11].position.x, g_globalSpotLights[11].position.y, g_globalSpotLights[11].position.z, g_globalSpotLights[11].position.w);
    fxo_cb_4[429] = float4(g_globalSpotLights[11].colour.x, g_globalSpotLights[11].colour.y, g_globalSpotLights[11].colour.z, g_globalSpotLights[11].colour.w);
    fxo_cb_4[430] = float4(g_globalSpotLights[11].attenuation.x, g_globalSpotLights[11].attenuation.y, g_globalSpotLights[11].attenuation.z, g_globalSpotLights[11].attenuation.w);
    fxo_cb_4[431] = float4(g_globalSpotLights[11].orientation.x, g_globalSpotLights[11].orientation.y, g_globalSpotLights[11].orientation.z, g_globalSpotLights[11].orientation.w);
    fxo_cb_4[432] = float4(g_globalSpotLights[12].position.x, g_globalSpotLights[12].position.y, g_globalSpotLights[12].position.z, g_globalSpotLights[12].position.w);
    fxo_cb_4[433] = float4(g_globalSpotLights[12].colour.x, g_globalSpotLights[12].colour.y, g_globalSpotLights[12].colour.z, g_globalSpotLights[12].colour.w);
    fxo_cb_4[434] = float4(g_globalSpotLights[12].attenuation.x, g_globalSpotLights[12].attenuation.y, g_globalSpotLights[12].attenuation.z, g_globalSpotLights[12].attenuation.w);
    fxo_cb_4[435] = float4(g_globalSpotLights[12].orientation.x, g_globalSpotLights[12].orientation.y, g_globalSpotLights[12].orientation.z, g_globalSpotLights[12].orientation.w);
    fxo_cb_4[436] = float4(g_globalSpotLights[13].position.x, g_globalSpotLights[13].position.y, g_globalSpotLights[13].position.z, g_globalSpotLights[13].position.w);
    fxo_cb_4[437] = float4(g_globalSpotLights[13].colour.x, g_globalSpotLights[13].colour.y, g_globalSpotLights[13].colour.z, g_globalSpotLights[13].colour.w);
    fxo_cb_4[438] = float4(g_globalSpotLights[13].attenuation.x, g_globalSpotLights[13].attenuation.y, g_globalSpotLights[13].attenuation.z, g_globalSpotLights[13].attenuation.w);
    fxo_cb_4[439] = float4(g_globalSpotLights[13].orientation.x, g_globalSpotLights[13].orientation.y, g_globalSpotLights[13].orientation.z, g_globalSpotLights[13].orientation.w);
    fxo_cb_4[440] = float4(g_globalSpotLights[14].position.x, g_globalSpotLights[14].position.y, g_globalSpotLights[14].position.z, g_globalSpotLights[14].position.w);
    fxo_cb_4[441] = float4(g_globalSpotLights[14].colour.x, g_globalSpotLights[14].colour.y, g_globalSpotLights[14].colour.z, g_globalSpotLights[14].colour.w);
    fxo_cb_4[442] = float4(g_globalSpotLights[14].attenuation.x, g_globalSpotLights[14].attenuation.y, g_globalSpotLights[14].attenuation.z, g_globalSpotLights[14].attenuation.w);
    fxo_cb_4[443] = float4(g_globalSpotLights[14].orientation.x, g_globalSpotLights[14].orientation.y, g_globalSpotLights[14].orientation.z, g_globalSpotLights[14].orientation.w);
    fxo_cb_4[444] = float4(g_globalSpotLights[15].position.x, g_globalSpotLights[15].position.y, g_globalSpotLights[15].position.z, g_globalSpotLights[15].position.w);
    fxo_cb_4[445] = float4(g_globalSpotLights[15].colour.x, g_globalSpotLights[15].colour.y, g_globalSpotLights[15].colour.z, g_globalSpotLights[15].colour.w);
    fxo_cb_4[446] = float4(g_globalSpotLights[15].attenuation.x, g_globalSpotLights[15].attenuation.y, g_globalSpotLights[15].attenuation.z, g_globalSpotLights[15].attenuation.w);
    fxo_cb_4[447] = float4(g_globalSpotLights[15].orientation.x, g_globalSpotLights[15].orientation.y, g_globalSpotLights[15].orientation.z, g_globalSpotLights[15].orientation.w);
    fxo_cb_4[448] = float4(g_globalSpotLights[16].position.x, g_globalSpotLights[16].position.y, g_globalSpotLights[16].position.z, g_globalSpotLights[16].position.w);
    fxo_cb_4[449] = float4(g_globalSpotLights[16].colour.x, g_globalSpotLights[16].colour.y, g_globalSpotLights[16].colour.z, g_globalSpotLights[16].colour.w);
    fxo_cb_4[450] = float4(g_globalSpotLights[16].attenuation.x, g_globalSpotLights[16].attenuation.y, g_globalSpotLights[16].attenuation.z, g_globalSpotLights[16].attenuation.w);
    fxo_cb_4[451] = float4(g_globalSpotLights[16].orientation.x, g_globalSpotLights[16].orientation.y, g_globalSpotLights[16].orientation.z, g_globalSpotLights[16].orientation.w);
    fxo_cb_4[452] = float4(g_globalSpotLights[17].position.x, g_globalSpotLights[17].position.y, g_globalSpotLights[17].position.z, g_globalSpotLights[17].position.w);
    fxo_cb_4[453] = float4(g_globalSpotLights[17].colour.x, g_globalSpotLights[17].colour.y, g_globalSpotLights[17].colour.z, g_globalSpotLights[17].colour.w);
    fxo_cb_4[454] = float4(g_globalSpotLights[17].attenuation.x, g_globalSpotLights[17].attenuation.y, g_globalSpotLights[17].attenuation.z, g_globalSpotLights[17].attenuation.w);
    fxo_cb_4[455] = float4(g_globalSpotLights[17].orientation.x, g_globalSpotLights[17].orientation.y, g_globalSpotLights[17].orientation.z, g_globalSpotLights[17].orientation.w);
    fxo_cb_4[456] = float4(g_globalSpotLights[18].position.x, g_globalSpotLights[18].position.y, g_globalSpotLights[18].position.z, g_globalSpotLights[18].position.w);
    fxo_cb_4[457] = float4(g_globalSpotLights[18].colour.x, g_globalSpotLights[18].colour.y, g_globalSpotLights[18].colour.z, g_globalSpotLights[18].colour.w);
    fxo_cb_4[458] = float4(g_globalSpotLights[18].attenuation.x, g_globalSpotLights[18].attenuation.y, g_globalSpotLights[18].attenuation.z, g_globalSpotLights[18].attenuation.w);
    fxo_cb_4[459] = float4(g_globalSpotLights[18].orientation.x, g_globalSpotLights[18].orientation.y, g_globalSpotLights[18].orientation.z, g_globalSpotLights[18].orientation.w);
    fxo_cb_4[460] = float4(g_globalSpotLights[19].position.x, g_globalSpotLights[19].position.y, g_globalSpotLights[19].position.z, g_globalSpotLights[19].position.w);
    fxo_cb_4[461] = float4(g_globalSpotLights[19].colour.x, g_globalSpotLights[19].colour.y, g_globalSpotLights[19].colour.z, g_globalSpotLights[19].colour.w);
    fxo_cb_4[462] = float4(g_globalSpotLights[19].attenuation.x, g_globalSpotLights[19].attenuation.y, g_globalSpotLights[19].attenuation.z, g_globalSpotLights[19].attenuation.w);
    fxo_cb_4[463] = float4(g_globalSpotLights[19].orientation.x, g_globalSpotLights[19].orientation.y, g_globalSpotLights[19].orientation.z, g_globalSpotLights[19].orientation.w);
    fxo_cb_4[464] = float4(g_globalSpotLights[20].position.x, g_globalSpotLights[20].position.y, g_globalSpotLights[20].position.z, g_globalSpotLights[20].position.w);
    fxo_cb_4[465] = float4(g_globalSpotLights[20].colour.x, g_globalSpotLights[20].colour.y, g_globalSpotLights[20].colour.z, g_globalSpotLights[20].colour.w);
    fxo_cb_4[466] = float4(g_globalSpotLights[20].attenuation.x, g_globalSpotLights[20].attenuation.y, g_globalSpotLights[20].attenuation.z, g_globalSpotLights[20].attenuation.w);
    fxo_cb_4[467] = float4(g_globalSpotLights[20].orientation.x, g_globalSpotLights[20].orientation.y, g_globalSpotLights[20].orientation.z, g_globalSpotLights[20].orientation.w);
    fxo_cb_4[468] = float4(g_globalSpotLights[21].position.x, g_globalSpotLights[21].position.y, g_globalSpotLights[21].position.z, g_globalSpotLights[21].position.w);
    fxo_cb_4[469] = float4(g_globalSpotLights[21].colour.x, g_globalSpotLights[21].colour.y, g_globalSpotLights[21].colour.z, g_globalSpotLights[21].colour.w);
    fxo_cb_4[470] = float4(g_globalSpotLights[21].attenuation.x, g_globalSpotLights[21].attenuation.y, g_globalSpotLights[21].attenuation.z, g_globalSpotLights[21].attenuation.w);
    fxo_cb_4[471] = float4(g_globalSpotLights[21].orientation.x, g_globalSpotLights[21].orientation.y, g_globalSpotLights[21].orientation.z, g_globalSpotLights[21].orientation.w);
    fxo_cb_4[472] = float4(g_globalSpotLights[22].position.x, g_globalSpotLights[22].position.y, g_globalSpotLights[22].position.z, g_globalSpotLights[22].position.w);
    fxo_cb_4[473] = float4(g_globalSpotLights[22].colour.x, g_globalSpotLights[22].colour.y, g_globalSpotLights[22].colour.z, g_globalSpotLights[22].colour.w);
    fxo_cb_4[474] = float4(g_globalSpotLights[22].attenuation.x, g_globalSpotLights[22].attenuation.y, g_globalSpotLights[22].attenuation.z, g_globalSpotLights[22].attenuation.w);
    fxo_cb_4[475] = float4(g_globalSpotLights[22].orientation.x, g_globalSpotLights[22].orientation.y, g_globalSpotLights[22].orientation.z, g_globalSpotLights[22].orientation.w);
    fxo_cb_4[476] = float4(g_globalSpotLights[23].position.x, g_globalSpotLights[23].position.y, g_globalSpotLights[23].position.z, g_globalSpotLights[23].position.w);
    fxo_cb_4[477] = float4(g_globalSpotLights[23].colour.x, g_globalSpotLights[23].colour.y, g_globalSpotLights[23].colour.z, g_globalSpotLights[23].colour.w);
    fxo_cb_4[478] = float4(g_globalSpotLights[23].attenuation.x, g_globalSpotLights[23].attenuation.y, g_globalSpotLights[23].attenuation.z, g_globalSpotLights[23].attenuation.w);
    fxo_cb_4[479] = float4(g_globalSpotLights[23].orientation.x, g_globalSpotLights[23].orientation.y, g_globalSpotLights[23].orientation.z, g_globalSpotLights[23].orientation.w);
    fxo_cb_4[480] = float4(g_globalSpotLights[24].position.x, g_globalSpotLights[24].position.y, g_globalSpotLights[24].position.z, g_globalSpotLights[24].position.w);
    fxo_cb_4[481] = float4(g_globalSpotLights[24].colour.x, g_globalSpotLights[24].colour.y, g_globalSpotLights[24].colour.z, g_globalSpotLights[24].colour.w);
    fxo_cb_4[482] = float4(g_globalSpotLights[24].attenuation.x, g_globalSpotLights[24].attenuation.y, g_globalSpotLights[24].attenuation.z, g_globalSpotLights[24].attenuation.w);
    fxo_cb_4[483] = float4(g_globalSpotLights[24].orientation.x, g_globalSpotLights[24].orientation.y, g_globalSpotLights[24].orientation.z, g_globalSpotLights[24].orientation.w);
    fxo_cb_4[484] = float4(g_globalSpotLights[25].position.x, g_globalSpotLights[25].position.y, g_globalSpotLights[25].position.z, g_globalSpotLights[25].position.w);
    fxo_cb_4[485] = float4(g_globalSpotLights[25].colour.x, g_globalSpotLights[25].colour.y, g_globalSpotLights[25].colour.z, g_globalSpotLights[25].colour.w);
    fxo_cb_4[486] = float4(g_globalSpotLights[25].attenuation.x, g_globalSpotLights[25].attenuation.y, g_globalSpotLights[25].attenuation.z, g_globalSpotLights[25].attenuation.w);
    fxo_cb_4[487] = float4(g_globalSpotLights[25].orientation.x, g_globalSpotLights[25].orientation.y, g_globalSpotLights[25].orientation.z, g_globalSpotLights[25].orientation.w);
    fxo_cb_4[488] = float4(g_globalSpotLights[26].position.x, g_globalSpotLights[26].position.y, g_globalSpotLights[26].position.z, g_globalSpotLights[26].position.w);
    fxo_cb_4[489] = float4(g_globalSpotLights[26].colour.x, g_globalSpotLights[26].colour.y, g_globalSpotLights[26].colour.z, g_globalSpotLights[26].colour.w);
    fxo_cb_4[490] = float4(g_globalSpotLights[26].attenuation.x, g_globalSpotLights[26].attenuation.y, g_globalSpotLights[26].attenuation.z, g_globalSpotLights[26].attenuation.w);
    fxo_cb_4[491] = float4(g_globalSpotLights[26].orientation.x, g_globalSpotLights[26].orientation.y, g_globalSpotLights[26].orientation.z, g_globalSpotLights[26].orientation.w);
    fxo_cb_4[492] = float4(g_globalSpotLights[27].position.x, g_globalSpotLights[27].position.y, g_globalSpotLights[27].position.z, g_globalSpotLights[27].position.w);
    fxo_cb_4[493] = float4(g_globalSpotLights[27].colour.x, g_globalSpotLights[27].colour.y, g_globalSpotLights[27].colour.z, g_globalSpotLights[27].colour.w);
    fxo_cb_4[494] = float4(g_globalSpotLights[27].attenuation.x, g_globalSpotLights[27].attenuation.y, g_globalSpotLights[27].attenuation.z, g_globalSpotLights[27].attenuation.w);
    fxo_cb_4[495] = float4(g_globalSpotLights[27].orientation.x, g_globalSpotLights[27].orientation.y, g_globalSpotLights[27].orientation.z, g_globalSpotLights[27].orientation.w);
    fxo_cb_4[496] = float4(g_globalSpotLights[28].position.x, g_globalSpotLights[28].position.y, g_globalSpotLights[28].position.z, g_globalSpotLights[28].position.w);
    fxo_cb_4[497] = float4(g_globalSpotLights[28].colour.x, g_globalSpotLights[28].colour.y, g_globalSpotLights[28].colour.z, g_globalSpotLights[28].colour.w);
    fxo_cb_4[498] = float4(g_globalSpotLights[28].attenuation.x, g_globalSpotLights[28].attenuation.y, g_globalSpotLights[28].attenuation.z, g_globalSpotLights[28].attenuation.w);
    fxo_cb_4[499] = float4(g_globalSpotLights[28].orientation.x, g_globalSpotLights[28].orientation.y, g_globalSpotLights[28].orientation.z, g_globalSpotLights[28].orientation.w);
    fxo_cb_4[500] = float4(g_globalSpotLights[29].position.x, g_globalSpotLights[29].position.y, g_globalSpotLights[29].position.z, g_globalSpotLights[29].position.w);
    fxo_cb_4[501] = float4(g_globalSpotLights[29].colour.x, g_globalSpotLights[29].colour.y, g_globalSpotLights[29].colour.z, g_globalSpotLights[29].colour.w);
    fxo_cb_4[502] = float4(g_globalSpotLights[29].attenuation.x, g_globalSpotLights[29].attenuation.y, g_globalSpotLights[29].attenuation.z, g_globalSpotLights[29].attenuation.w);
    fxo_cb_4[503] = float4(g_globalSpotLights[29].orientation.x, g_globalSpotLights[29].orientation.y, g_globalSpotLights[29].orientation.z, g_globalSpotLights[29].orientation.w);
    fxo_cb_4[504] = float4(g_globalSpotLights[30].position.x, g_globalSpotLights[30].position.y, g_globalSpotLights[30].position.z, g_globalSpotLights[30].position.w);
    fxo_cb_4[505] = float4(g_globalSpotLights[30].colour.x, g_globalSpotLights[30].colour.y, g_globalSpotLights[30].colour.z, g_globalSpotLights[30].colour.w);
    fxo_cb_4[506] = float4(g_globalSpotLights[30].attenuation.x, g_globalSpotLights[30].attenuation.y, g_globalSpotLights[30].attenuation.z, g_globalSpotLights[30].attenuation.w);
    fxo_cb_4[507] = float4(g_globalSpotLights[30].orientation.x, g_globalSpotLights[30].orientation.y, g_globalSpotLights[30].orientation.z, g_globalSpotLights[30].orientation.w);
    fxo_cb_4[508] = float4(g_globalSpotLights[31].position.x, g_globalSpotLights[31].position.y, g_globalSpotLights[31].position.z, g_globalSpotLights[31].position.w);
    fxo_cb_4[509] = float4(g_globalSpotLights[31].colour.x, g_globalSpotLights[31].colour.y, g_globalSpotLights[31].colour.z, g_globalSpotLights[31].colour.w);
    fxo_cb_4[510] = float4(g_globalSpotLights[31].attenuation.x, g_globalSpotLights[31].attenuation.y, g_globalSpotLights[31].attenuation.z, g_globalSpotLights[31].attenuation.w);
    fxo_cb_4[511] = float4(g_globalSpotLights[31].orientation.x, g_globalSpotLights[31].orientation.y, g_globalSpotLights[31].orientation.z, g_globalSpotLights[31].orientation.w);
    fxo_cb_4[512] = float4(g_globalSpotLights[32].position.x, g_globalSpotLights[32].position.y, g_globalSpotLights[32].position.z, g_globalSpotLights[32].position.w);
    fxo_cb_4[513] = float4(g_globalSpotLights[32].colour.x, g_globalSpotLights[32].colour.y, g_globalSpotLights[32].colour.z, g_globalSpotLights[32].colour.w);
    fxo_cb_4[514] = float4(g_globalSpotLights[32].attenuation.x, g_globalSpotLights[32].attenuation.y, g_globalSpotLights[32].attenuation.z, g_globalSpotLights[32].attenuation.w);
    fxo_cb_4[515] = float4(g_globalSpotLights[32].orientation.x, g_globalSpotLights[32].orientation.y, g_globalSpotLights[32].orientation.z, g_globalSpotLights[32].orientation.w);
    fxo_cb_4[516] = float4(g_globalSpotLights[33].position.x, g_globalSpotLights[33].position.y, g_globalSpotLights[33].position.z, g_globalSpotLights[33].position.w);
    fxo_cb_4[517] = float4(g_globalSpotLights[33].colour.x, g_globalSpotLights[33].colour.y, g_globalSpotLights[33].colour.z, g_globalSpotLights[33].colour.w);
    fxo_cb_4[518] = float4(g_globalSpotLights[33].attenuation.x, g_globalSpotLights[33].attenuation.y, g_globalSpotLights[33].attenuation.z, g_globalSpotLights[33].attenuation.w);
    fxo_cb_4[519] = float4(g_globalSpotLights[33].orientation.x, g_globalSpotLights[33].orientation.y, g_globalSpotLights[33].orientation.z, g_globalSpotLights[33].orientation.w);
    fxo_cb_4[520] = float4(g_globalSpotLights[34].position.x, g_globalSpotLights[34].position.y, g_globalSpotLights[34].position.z, g_globalSpotLights[34].position.w);
    fxo_cb_4[521] = float4(g_globalSpotLights[34].colour.x, g_globalSpotLights[34].colour.y, g_globalSpotLights[34].colour.z, g_globalSpotLights[34].colour.w);
    fxo_cb_4[522] = float4(g_globalSpotLights[34].attenuation.x, g_globalSpotLights[34].attenuation.y, g_globalSpotLights[34].attenuation.z, g_globalSpotLights[34].attenuation.w);
    fxo_cb_4[523] = float4(g_globalSpotLights[34].orientation.x, g_globalSpotLights[34].orientation.y, g_globalSpotLights[34].orientation.z, g_globalSpotLights[34].orientation.w);
    fxo_cb_4[524] = float4(g_globalSpotLights[35].position.x, g_globalSpotLights[35].position.y, g_globalSpotLights[35].position.z, g_globalSpotLights[35].position.w);
    fxo_cb_4[525] = float4(g_globalSpotLights[35].colour.x, g_globalSpotLights[35].colour.y, g_globalSpotLights[35].colour.z, g_globalSpotLights[35].colour.w);
    fxo_cb_4[526] = float4(g_globalSpotLights[35].attenuation.x, g_globalSpotLights[35].attenuation.y, g_globalSpotLights[35].attenuation.z, g_globalSpotLights[35].attenuation.w);
    fxo_cb_4[527] = float4(g_globalSpotLights[35].orientation.x, g_globalSpotLights[35].orientation.y, g_globalSpotLights[35].orientation.z, g_globalSpotLights[35].orientation.w);
    fxo_cb_4[528] = float4(g_globalSpotLights[36].position.x, g_globalSpotLights[36].position.y, g_globalSpotLights[36].position.z, g_globalSpotLights[36].position.w);
    fxo_cb_4[529] = float4(g_globalSpotLights[36].colour.x, g_globalSpotLights[36].colour.y, g_globalSpotLights[36].colour.z, g_globalSpotLights[36].colour.w);
    fxo_cb_4[530] = float4(g_globalSpotLights[36].attenuation.x, g_globalSpotLights[36].attenuation.y, g_globalSpotLights[36].attenuation.z, g_globalSpotLights[36].attenuation.w);
    fxo_cb_4[531] = float4(g_globalSpotLights[36].orientation.x, g_globalSpotLights[36].orientation.y, g_globalSpotLights[36].orientation.z, g_globalSpotLights[36].orientation.w);
    fxo_cb_4[532] = float4(g_globalSpotLights[37].position.x, g_globalSpotLights[37].position.y, g_globalSpotLights[37].position.z, g_globalSpotLights[37].position.w);
    fxo_cb_4[533] = float4(g_globalSpotLights[37].colour.x, g_globalSpotLights[37].colour.y, g_globalSpotLights[37].colour.z, g_globalSpotLights[37].colour.w);
    fxo_cb_4[534] = float4(g_globalSpotLights[37].attenuation.x, g_globalSpotLights[37].attenuation.y, g_globalSpotLights[37].attenuation.z, g_globalSpotLights[37].attenuation.w);
    fxo_cb_4[535] = float4(g_globalSpotLights[37].orientation.x, g_globalSpotLights[37].orientation.y, g_globalSpotLights[37].orientation.z, g_globalSpotLights[37].orientation.w);
    fxo_cb_4[536] = float4(g_globalSpotLights[38].position.x, g_globalSpotLights[38].position.y, g_globalSpotLights[38].position.z, g_globalSpotLights[38].position.w);
    fxo_cb_4[537] = float4(g_globalSpotLights[38].colour.x, g_globalSpotLights[38].colour.y, g_globalSpotLights[38].colour.z, g_globalSpotLights[38].colour.w);
    fxo_cb_4[538] = float4(g_globalSpotLights[38].attenuation.x, g_globalSpotLights[38].attenuation.y, g_globalSpotLights[38].attenuation.z, g_globalSpotLights[38].attenuation.w);
    fxo_cb_4[539] = float4(g_globalSpotLights[38].orientation.x, g_globalSpotLights[38].orientation.y, g_globalSpotLights[38].orientation.z, g_globalSpotLights[38].orientation.w);
    fxo_cb_4[540] = float4(g_globalSpotLights[39].position.x, g_globalSpotLights[39].position.y, g_globalSpotLights[39].position.z, g_globalSpotLights[39].position.w);
    fxo_cb_4[541] = float4(g_globalSpotLights[39].colour.x, g_globalSpotLights[39].colour.y, g_globalSpotLights[39].colour.z, g_globalSpotLights[39].colour.w);
    fxo_cb_4[542] = float4(g_globalSpotLights[39].attenuation.x, g_globalSpotLights[39].attenuation.y, g_globalSpotLights[39].attenuation.z, g_globalSpotLights[39].attenuation.w);
    fxo_cb_4[543] = float4(g_globalSpotLights[39].orientation.x, g_globalSpotLights[39].orientation.y, g_globalSpotLights[39].orientation.z, g_globalSpotLights[39].orientation.w);
    fxo_cb_4[544] = float4(g_globalSpotLights[40].position.x, g_globalSpotLights[40].position.y, g_globalSpotLights[40].position.z, g_globalSpotLights[40].position.w);
    fxo_cb_4[545] = float4(g_globalSpotLights[40].colour.x, g_globalSpotLights[40].colour.y, g_globalSpotLights[40].colour.z, g_globalSpotLights[40].colour.w);
    fxo_cb_4[546] = float4(g_globalSpotLights[40].attenuation.x, g_globalSpotLights[40].attenuation.y, g_globalSpotLights[40].attenuation.z, g_globalSpotLights[40].attenuation.w);
    fxo_cb_4[547] = float4(g_globalSpotLights[40].orientation.x, g_globalSpotLights[40].orientation.y, g_globalSpotLights[40].orientation.z, g_globalSpotLights[40].orientation.w);
    fxo_cb_4[548] = float4(g_globalSpotLights[41].position.x, g_globalSpotLights[41].position.y, g_globalSpotLights[41].position.z, g_globalSpotLights[41].position.w);
    fxo_cb_4[549] = float4(g_globalSpotLights[41].colour.x, g_globalSpotLights[41].colour.y, g_globalSpotLights[41].colour.z, g_globalSpotLights[41].colour.w);
    fxo_cb_4[550] = float4(g_globalSpotLights[41].attenuation.x, g_globalSpotLights[41].attenuation.y, g_globalSpotLights[41].attenuation.z, g_globalSpotLights[41].attenuation.w);
    fxo_cb_4[551] = float4(g_globalSpotLights[41].orientation.x, g_globalSpotLights[41].orientation.y, g_globalSpotLights[41].orientation.z, g_globalSpotLights[41].orientation.w);
    fxo_cb_4[552] = float4(g_globalSpotLights[42].position.x, g_globalSpotLights[42].position.y, g_globalSpotLights[42].position.z, g_globalSpotLights[42].position.w);
    fxo_cb_4[553] = float4(g_globalSpotLights[42].colour.x, g_globalSpotLights[42].colour.y, g_globalSpotLights[42].colour.z, g_globalSpotLights[42].colour.w);
    fxo_cb_4[554] = float4(g_globalSpotLights[42].attenuation.x, g_globalSpotLights[42].attenuation.y, g_globalSpotLights[42].attenuation.z, g_globalSpotLights[42].attenuation.w);
    fxo_cb_4[555] = float4(g_globalSpotLights[42].orientation.x, g_globalSpotLights[42].orientation.y, g_globalSpotLights[42].orientation.z, g_globalSpotLights[42].orientation.w);
    fxo_cb_4[556] = float4(g_globalSpotLights[43].position.x, g_globalSpotLights[43].position.y, g_globalSpotLights[43].position.z, g_globalSpotLights[43].position.w);
    fxo_cb_4[557] = float4(g_globalSpotLights[43].colour.x, g_globalSpotLights[43].colour.y, g_globalSpotLights[43].colour.z, g_globalSpotLights[43].colour.w);
    fxo_cb_4[558] = float4(g_globalSpotLights[43].attenuation.x, g_globalSpotLights[43].attenuation.y, g_globalSpotLights[43].attenuation.z, g_globalSpotLights[43].attenuation.w);
    fxo_cb_4[559] = float4(g_globalSpotLights[43].orientation.x, g_globalSpotLights[43].orientation.y, g_globalSpotLights[43].orientation.z, g_globalSpotLights[43].orientation.w);
    fxo_cb_4[560] = float4(g_globalSpotLights[44].position.x, g_globalSpotLights[44].position.y, g_globalSpotLights[44].position.z, g_globalSpotLights[44].position.w);
    fxo_cb_4[561] = float4(g_globalSpotLights[44].colour.x, g_globalSpotLights[44].colour.y, g_globalSpotLights[44].colour.z, g_globalSpotLights[44].colour.w);
    fxo_cb_4[562] = float4(g_globalSpotLights[44].attenuation.x, g_globalSpotLights[44].attenuation.y, g_globalSpotLights[44].attenuation.z, g_globalSpotLights[44].attenuation.w);
    fxo_cb_4[563] = float4(g_globalSpotLights[44].orientation.x, g_globalSpotLights[44].orientation.y, g_globalSpotLights[44].orientation.z, g_globalSpotLights[44].orientation.w);
    fxo_cb_4[564] = float4(g_globalSpotLights[45].position.x, g_globalSpotLights[45].position.y, g_globalSpotLights[45].position.z, g_globalSpotLights[45].position.w);
    fxo_cb_4[565] = float4(g_globalSpotLights[45].colour.x, g_globalSpotLights[45].colour.y, g_globalSpotLights[45].colour.z, g_globalSpotLights[45].colour.w);
    fxo_cb_4[566] = float4(g_globalSpotLights[45].attenuation.x, g_globalSpotLights[45].attenuation.y, g_globalSpotLights[45].attenuation.z, g_globalSpotLights[45].attenuation.w);
    fxo_cb_4[567] = float4(g_globalSpotLights[45].orientation.x, g_globalSpotLights[45].orientation.y, g_globalSpotLights[45].orientation.z, g_globalSpotLights[45].orientation.w);
    fxo_cb_4[568] = float4(g_globalSpotLights[46].position.x, g_globalSpotLights[46].position.y, g_globalSpotLights[46].position.z, g_globalSpotLights[46].position.w);
    fxo_cb_4[569] = float4(g_globalSpotLights[46].colour.x, g_globalSpotLights[46].colour.y, g_globalSpotLights[46].colour.z, g_globalSpotLights[46].colour.w);
    fxo_cb_4[570] = float4(g_globalSpotLights[46].attenuation.x, g_globalSpotLights[46].attenuation.y, g_globalSpotLights[46].attenuation.z, g_globalSpotLights[46].attenuation.w);
    fxo_cb_4[571] = float4(g_globalSpotLights[46].orientation.x, g_globalSpotLights[46].orientation.y, g_globalSpotLights[46].orientation.z, g_globalSpotLights[46].orientation.w);
    fxo_cb_4[572] = float4(g_globalSpotLights[47].position.x, g_globalSpotLights[47].position.y, g_globalSpotLights[47].position.z, g_globalSpotLights[47].position.w);
    fxo_cb_4[573] = float4(g_globalSpotLights[47].colour.x, g_globalSpotLights[47].colour.y, g_globalSpotLights[47].colour.z, g_globalSpotLights[47].colour.w);
    fxo_cb_4[574] = float4(g_globalSpotLights[47].attenuation.x, g_globalSpotLights[47].attenuation.y, g_globalSpotLights[47].attenuation.z, g_globalSpotLights[47].attenuation.w);
    fxo_cb_4[575] = float4(g_globalSpotLights[47].orientation.x, g_globalSpotLights[47].orientation.y, g_globalSpotLights[47].orientation.z, g_globalSpotLights[47].orientation.w);
    fxo_cb_4[576] = float4(g_globalSpotLights[48].position.x, g_globalSpotLights[48].position.y, g_globalSpotLights[48].position.z, g_globalSpotLights[48].position.w);
    fxo_cb_4[577] = float4(g_globalSpotLights[48].colour.x, g_globalSpotLights[48].colour.y, g_globalSpotLights[48].colour.z, g_globalSpotLights[48].colour.w);
    fxo_cb_4[578] = float4(g_globalSpotLights[48].attenuation.x, g_globalSpotLights[48].attenuation.y, g_globalSpotLights[48].attenuation.z, g_globalSpotLights[48].attenuation.w);
    fxo_cb_4[579] = float4(g_globalSpotLights[48].orientation.x, g_globalSpotLights[48].orientation.y, g_globalSpotLights[48].orientation.z, g_globalSpotLights[48].orientation.w);
    fxo_cb_4[580] = float4(g_globalSpotLights[49].position.x, g_globalSpotLights[49].position.y, g_globalSpotLights[49].position.z, g_globalSpotLights[49].position.w);
    fxo_cb_4[581] = float4(g_globalSpotLights[49].colour.x, g_globalSpotLights[49].colour.y, g_globalSpotLights[49].colour.z, g_globalSpotLights[49].colour.w);
    fxo_cb_4[582] = float4(g_globalSpotLights[49].attenuation.x, g_globalSpotLights[49].attenuation.y, g_globalSpotLights[49].attenuation.z, g_globalSpotLights[49].attenuation.w);
    fxo_cb_4[583] = float4(g_globalSpotLights[49].orientation.x, g_globalSpotLights[49].orientation.y, g_globalSpotLights[49].orientation.z, g_globalSpotLights[49].orientation.w);
    fxo_cb_4[584] = float4(g_globalSpotLights[50].position.x, g_globalSpotLights[50].position.y, g_globalSpotLights[50].position.z, g_globalSpotLights[50].position.w);
    fxo_cb_4[585] = float4(g_globalSpotLights[50].colour.x, g_globalSpotLights[50].colour.y, g_globalSpotLights[50].colour.z, g_globalSpotLights[50].colour.w);
    fxo_cb_4[586] = float4(g_globalSpotLights[50].attenuation.x, g_globalSpotLights[50].attenuation.y, g_globalSpotLights[50].attenuation.z, g_globalSpotLights[50].attenuation.w);
    fxo_cb_4[587] = float4(g_globalSpotLights[50].orientation.x, g_globalSpotLights[50].orientation.y, g_globalSpotLights[50].orientation.z, g_globalSpotLights[50].orientation.w);
    fxo_cb_4[588] = float4(g_globalSpotLights[51].position.x, g_globalSpotLights[51].position.y, g_globalSpotLights[51].position.z, g_globalSpotLights[51].position.w);
    fxo_cb_4[589] = float4(g_globalSpotLights[51].colour.x, g_globalSpotLights[51].colour.y, g_globalSpotLights[51].colour.z, g_globalSpotLights[51].colour.w);
    fxo_cb_4[590] = float4(g_globalSpotLights[51].attenuation.x, g_globalSpotLights[51].attenuation.y, g_globalSpotLights[51].attenuation.z, g_globalSpotLights[51].attenuation.w);
    fxo_cb_4[591] = float4(g_globalSpotLights[51].orientation.x, g_globalSpotLights[51].orientation.y, g_globalSpotLights[51].orientation.z, g_globalSpotLights[51].orientation.w);
    fxo_cb_4[592] = float4(g_globalSpotLights[52].position.x, g_globalSpotLights[52].position.y, g_globalSpotLights[52].position.z, g_globalSpotLights[52].position.w);
    fxo_cb_4[593] = float4(g_globalSpotLights[52].colour.x, g_globalSpotLights[52].colour.y, g_globalSpotLights[52].colour.z, g_globalSpotLights[52].colour.w);
    fxo_cb_4[594] = float4(g_globalSpotLights[52].attenuation.x, g_globalSpotLights[52].attenuation.y, g_globalSpotLights[52].attenuation.z, g_globalSpotLights[52].attenuation.w);
    fxo_cb_4[595] = float4(g_globalSpotLights[52].orientation.x, g_globalSpotLights[52].orientation.y, g_globalSpotLights[52].orientation.z, g_globalSpotLights[52].orientation.w);
    fxo_cb_4[596] = float4(g_globalSpotLights[53].position.x, g_globalSpotLights[53].position.y, g_globalSpotLights[53].position.z, g_globalSpotLights[53].position.w);
    fxo_cb_4[597] = float4(g_globalSpotLights[53].colour.x, g_globalSpotLights[53].colour.y, g_globalSpotLights[53].colour.z, g_globalSpotLights[53].colour.w);
    fxo_cb_4[598] = float4(g_globalSpotLights[53].attenuation.x, g_globalSpotLights[53].attenuation.y, g_globalSpotLights[53].attenuation.z, g_globalSpotLights[53].attenuation.w);
    fxo_cb_4[599] = float4(g_globalSpotLights[53].orientation.x, g_globalSpotLights[53].orientation.y, g_globalSpotLights[53].orientation.z, g_globalSpotLights[53].orientation.w);
    fxo_cb_4[600] = float4(g_globalSpotLights[54].position.x, g_globalSpotLights[54].position.y, g_globalSpotLights[54].position.z, g_globalSpotLights[54].position.w);
    fxo_cb_4[601] = float4(g_globalSpotLights[54].colour.x, g_globalSpotLights[54].colour.y, g_globalSpotLights[54].colour.z, g_globalSpotLights[54].colour.w);
    fxo_cb_4[602] = float4(g_globalSpotLights[54].attenuation.x, g_globalSpotLights[54].attenuation.y, g_globalSpotLights[54].attenuation.z, g_globalSpotLights[54].attenuation.w);
    fxo_cb_4[603] = float4(g_globalSpotLights[54].orientation.x, g_globalSpotLights[54].orientation.y, g_globalSpotLights[54].orientation.z, g_globalSpotLights[54].orientation.w);
    fxo_cb_4[604] = float4(g_globalSpotLights[55].position.x, g_globalSpotLights[55].position.y, g_globalSpotLights[55].position.z, g_globalSpotLights[55].position.w);
    fxo_cb_4[605] = float4(g_globalSpotLights[55].colour.x, g_globalSpotLights[55].colour.y, g_globalSpotLights[55].colour.z, g_globalSpotLights[55].colour.w);
    fxo_cb_4[606] = float4(g_globalSpotLights[55].attenuation.x, g_globalSpotLights[55].attenuation.y, g_globalSpotLights[55].attenuation.z, g_globalSpotLights[55].attenuation.w);
    fxo_cb_4[607] = float4(g_globalSpotLights[55].orientation.x, g_globalSpotLights[55].orientation.y, g_globalSpotLights[55].orientation.z, g_globalSpotLights[55].orientation.w);
    fxo_cb_4[608] = float4(g_globalSpotLights[56].position.x, g_globalSpotLights[56].position.y, g_globalSpotLights[56].position.z, g_globalSpotLights[56].position.w);
    fxo_cb_4[609] = float4(g_globalSpotLights[56].colour.x, g_globalSpotLights[56].colour.y, g_globalSpotLights[56].colour.z, g_globalSpotLights[56].colour.w);
    fxo_cb_4[610] = float4(g_globalSpotLights[56].attenuation.x, g_globalSpotLights[56].attenuation.y, g_globalSpotLights[56].attenuation.z, g_globalSpotLights[56].attenuation.w);
    fxo_cb_4[611] = float4(g_globalSpotLights[56].orientation.x, g_globalSpotLights[56].orientation.y, g_globalSpotLights[56].orientation.z, g_globalSpotLights[56].orientation.w);
    fxo_cb_4[612] = float4(g_globalSpotLights[57].position.x, g_globalSpotLights[57].position.y, g_globalSpotLights[57].position.z, g_globalSpotLights[57].position.w);
    fxo_cb_4[613] = float4(g_globalSpotLights[57].colour.x, g_globalSpotLights[57].colour.y, g_globalSpotLights[57].colour.z, g_globalSpotLights[57].colour.w);
    fxo_cb_4[614] = float4(g_globalSpotLights[57].attenuation.x, g_globalSpotLights[57].attenuation.y, g_globalSpotLights[57].attenuation.z, g_globalSpotLights[57].attenuation.w);
    fxo_cb_4[615] = float4(g_globalSpotLights[57].orientation.x, g_globalSpotLights[57].orientation.y, g_globalSpotLights[57].orientation.z, g_globalSpotLights[57].orientation.w);
    fxo_cb_4[616] = float4(g_globalSpotLights[58].position.x, g_globalSpotLights[58].position.y, g_globalSpotLights[58].position.z, g_globalSpotLights[58].position.w);
    fxo_cb_4[617] = float4(g_globalSpotLights[58].colour.x, g_globalSpotLights[58].colour.y, g_globalSpotLights[58].colour.z, g_globalSpotLights[58].colour.w);
    fxo_cb_4[618] = float4(g_globalSpotLights[58].attenuation.x, g_globalSpotLights[58].attenuation.y, g_globalSpotLights[58].attenuation.z, g_globalSpotLights[58].attenuation.w);
    fxo_cb_4[619] = float4(g_globalSpotLights[58].orientation.x, g_globalSpotLights[58].orientation.y, g_globalSpotLights[58].orientation.z, g_globalSpotLights[58].orientation.w);
    fxo_cb_4[620] = float4(g_globalSpotLights[59].position.x, g_globalSpotLights[59].position.y, g_globalSpotLights[59].position.z, g_globalSpotLights[59].position.w);
    fxo_cb_4[621] = float4(g_globalSpotLights[59].colour.x, g_globalSpotLights[59].colour.y, g_globalSpotLights[59].colour.z, g_globalSpotLights[59].colour.w);
    fxo_cb_4[622] = float4(g_globalSpotLights[59].attenuation.x, g_globalSpotLights[59].attenuation.y, g_globalSpotLights[59].attenuation.z, g_globalSpotLights[59].attenuation.w);
    fxo_cb_4[623] = float4(g_globalSpotLights[59].orientation.x, g_globalSpotLights[59].orientation.y, g_globalSpotLights[59].orientation.z, g_globalSpotLights[59].orientation.w);
    fxo_cb_4[624] = float4(g_globalSpotLights[60].position.x, g_globalSpotLights[60].position.y, g_globalSpotLights[60].position.z, g_globalSpotLights[60].position.w);
    fxo_cb_4[625] = float4(g_globalSpotLights[60].colour.x, g_globalSpotLights[60].colour.y, g_globalSpotLights[60].colour.z, g_globalSpotLights[60].colour.w);
    fxo_cb_4[626] = float4(g_globalSpotLights[60].attenuation.x, g_globalSpotLights[60].attenuation.y, g_globalSpotLights[60].attenuation.z, g_globalSpotLights[60].attenuation.w);
    fxo_cb_4[627] = float4(g_globalSpotLights[60].orientation.x, g_globalSpotLights[60].orientation.y, g_globalSpotLights[60].orientation.z, g_globalSpotLights[60].orientation.w);
    fxo_cb_4[628] = float4(g_globalSpotLights[61].position.x, g_globalSpotLights[61].position.y, g_globalSpotLights[61].position.z, g_globalSpotLights[61].position.w);
    fxo_cb_4[629] = float4(g_globalSpotLights[61].colour.x, g_globalSpotLights[61].colour.y, g_globalSpotLights[61].colour.z, g_globalSpotLights[61].colour.w);
    fxo_cb_4[630] = float4(g_globalSpotLights[61].attenuation.x, g_globalSpotLights[61].attenuation.y, g_globalSpotLights[61].attenuation.z, g_globalSpotLights[61].attenuation.w);
    fxo_cb_4[631] = float4(g_globalSpotLights[61].orientation.x, g_globalSpotLights[61].orientation.y, g_globalSpotLights[61].orientation.z, g_globalSpotLights[61].orientation.w);
    fxo_cb_4[632] = float4(g_globalSpotLights[62].position.x, g_globalSpotLights[62].position.y, g_globalSpotLights[62].position.z, g_globalSpotLights[62].position.w);
    fxo_cb_4[633] = float4(g_globalSpotLights[62].colour.x, g_globalSpotLights[62].colour.y, g_globalSpotLights[62].colour.z, g_globalSpotLights[62].colour.w);
    fxo_cb_4[634] = float4(g_globalSpotLights[62].attenuation.x, g_globalSpotLights[62].attenuation.y, g_globalSpotLights[62].attenuation.z, g_globalSpotLights[62].attenuation.w);
    fxo_cb_4[635] = float4(g_globalSpotLights[62].orientation.x, g_globalSpotLights[62].orientation.y, g_globalSpotLights[62].orientation.z, g_globalSpotLights[62].orientation.w);
    fxo_cb_4[636] = float4(g_globalSpotLights[63].position.x, g_globalSpotLights[63].position.y, g_globalSpotLights[63].position.z, g_globalSpotLights[63].position.w);
    fxo_cb_4[637] = float4(g_globalSpotLights[63].colour.x, g_globalSpotLights[63].colour.y, g_globalSpotLights[63].colour.z, g_globalSpotLights[63].colour.w);
    fxo_cb_4[638] = float4(g_globalSpotLights[63].attenuation.x, g_globalSpotLights[63].attenuation.y, g_globalSpotLights[63].attenuation.z, g_globalSpotLights[63].attenuation.w);
    fxo_cb_4[639] = float4(g_globalSpotLights[63].orientation.x, g_globalSpotLights[63].orientation.y, g_globalSpotLights[63].orientation.z, g_globalSpotLights[63].orientation.w);
    fxo_cb_4[640] = float4(g_globalSpotLights[64].position.x, g_globalSpotLights[64].position.y, g_globalSpotLights[64].position.z, g_globalSpotLights[64].position.w);
    fxo_cb_4[641] = float4(g_globalSpotLights[64].colour.x, g_globalSpotLights[64].colour.y, g_globalSpotLights[64].colour.z, g_globalSpotLights[64].colour.w);
    fxo_cb_4[642] = float4(g_globalSpotLights[64].attenuation.x, g_globalSpotLights[64].attenuation.y, g_globalSpotLights[64].attenuation.z, g_globalSpotLights[64].attenuation.w);
    fxo_cb_4[643] = float4(g_globalSpotLights[64].orientation.x, g_globalSpotLights[64].orientation.y, g_globalSpotLights[64].orientation.z, g_globalSpotLights[64].orientation.w);
    fxo_cb_4[644] = float4(g_globalSpotLights[65].position.x, g_globalSpotLights[65].position.y, g_globalSpotLights[65].position.z, g_globalSpotLights[65].position.w);
    fxo_cb_4[645] = float4(g_globalSpotLights[65].colour.x, g_globalSpotLights[65].colour.y, g_globalSpotLights[65].colour.z, g_globalSpotLights[65].colour.w);
    fxo_cb_4[646] = float4(g_globalSpotLights[65].attenuation.x, g_globalSpotLights[65].attenuation.y, g_globalSpotLights[65].attenuation.z, g_globalSpotLights[65].attenuation.w);
    fxo_cb_4[647] = float4(g_globalSpotLights[65].orientation.x, g_globalSpotLights[65].orientation.y, g_globalSpotLights[65].orientation.z, g_globalSpotLights[65].orientation.w);
    fxo_cb_4[648] = float4(g_globalSpotLights[66].position.x, g_globalSpotLights[66].position.y, g_globalSpotLights[66].position.z, g_globalSpotLights[66].position.w);
    fxo_cb_4[649] = float4(g_globalSpotLights[66].colour.x, g_globalSpotLights[66].colour.y, g_globalSpotLights[66].colour.z, g_globalSpotLights[66].colour.w);
    fxo_cb_4[650] = float4(g_globalSpotLights[66].attenuation.x, g_globalSpotLights[66].attenuation.y, g_globalSpotLights[66].attenuation.z, g_globalSpotLights[66].attenuation.w);
    fxo_cb_4[651] = float4(g_globalSpotLights[66].orientation.x, g_globalSpotLights[66].orientation.y, g_globalSpotLights[66].orientation.z, g_globalSpotLights[66].orientation.w);
    fxo_cb_4[652] = float4(g_globalSpotLights[67].position.x, g_globalSpotLights[67].position.y, g_globalSpotLights[67].position.z, g_globalSpotLights[67].position.w);
    fxo_cb_4[653] = float4(g_globalSpotLights[67].colour.x, g_globalSpotLights[67].colour.y, g_globalSpotLights[67].colour.z, g_globalSpotLights[67].colour.w);
    fxo_cb_4[654] = float4(g_globalSpotLights[67].attenuation.x, g_globalSpotLights[67].attenuation.y, g_globalSpotLights[67].attenuation.z, g_globalSpotLights[67].attenuation.w);
    fxo_cb_4[655] = float4(g_globalSpotLights[67].orientation.x, g_globalSpotLights[67].orientation.y, g_globalSpotLights[67].orientation.z, g_globalSpotLights[67].orientation.w);
    fxo_cb_4[656] = float4(g_globalSpotLights[68].position.x, g_globalSpotLights[68].position.y, g_globalSpotLights[68].position.z, g_globalSpotLights[68].position.w);
    fxo_cb_4[657] = float4(g_globalSpotLights[68].colour.x, g_globalSpotLights[68].colour.y, g_globalSpotLights[68].colour.z, g_globalSpotLights[68].colour.w);
    fxo_cb_4[658] = float4(g_globalSpotLights[68].attenuation.x, g_globalSpotLights[68].attenuation.y, g_globalSpotLights[68].attenuation.z, g_globalSpotLights[68].attenuation.w);
    fxo_cb_4[659] = float4(g_globalSpotLights[68].orientation.x, g_globalSpotLights[68].orientation.y, g_globalSpotLights[68].orientation.z, g_globalSpotLights[68].orientation.w);
    fxo_cb_4[660] = float4(g_globalSpotLights[69].position.x, g_globalSpotLights[69].position.y, g_globalSpotLights[69].position.z, g_globalSpotLights[69].position.w);
    fxo_cb_4[661] = float4(g_globalSpotLights[69].colour.x, g_globalSpotLights[69].colour.y, g_globalSpotLights[69].colour.z, g_globalSpotLights[69].colour.w);
    fxo_cb_4[662] = float4(g_globalSpotLights[69].attenuation.x, g_globalSpotLights[69].attenuation.y, g_globalSpotLights[69].attenuation.z, g_globalSpotLights[69].attenuation.w);
    fxo_cb_4[663] = float4(g_globalSpotLights[69].orientation.x, g_globalSpotLights[69].orientation.y, g_globalSpotLights[69].orientation.z, g_globalSpotLights[69].orientation.w);
    fxo_cb_4[664] = float4(g_globalSpotLights[70].position.x, g_globalSpotLights[70].position.y, g_globalSpotLights[70].position.z, g_globalSpotLights[70].position.w);
    fxo_cb_4[665] = float4(g_globalSpotLights[70].colour.x, g_globalSpotLights[70].colour.y, g_globalSpotLights[70].colour.z, g_globalSpotLights[70].colour.w);
    fxo_cb_4[666] = float4(g_globalSpotLights[70].attenuation.x, g_globalSpotLights[70].attenuation.y, g_globalSpotLights[70].attenuation.z, g_globalSpotLights[70].attenuation.w);
    fxo_cb_4[667] = float4(g_globalSpotLights[70].orientation.x, g_globalSpotLights[70].orientation.y, g_globalSpotLights[70].orientation.z, g_globalSpotLights[70].orientation.w);
    fxo_cb_4[668] = float4(g_globalSpotLights[71].position.x, g_globalSpotLights[71].position.y, g_globalSpotLights[71].position.z, g_globalSpotLights[71].position.w);
    fxo_cb_4[669] = float4(g_globalSpotLights[71].colour.x, g_globalSpotLights[71].colour.y, g_globalSpotLights[71].colour.z, g_globalSpotLights[71].colour.w);
    fxo_cb_4[670] = float4(g_globalSpotLights[71].attenuation.x, g_globalSpotLights[71].attenuation.y, g_globalSpotLights[71].attenuation.z, g_globalSpotLights[71].attenuation.w);
    fxo_cb_4[671] = float4(g_globalSpotLights[71].orientation.x, g_globalSpotLights[71].orientation.y, g_globalSpotLights[71].orientation.z, g_globalSpotLights[71].orientation.w);
    fxo_cb_4[672] = float4(g_globalSpotLights[72].position.x, g_globalSpotLights[72].position.y, g_globalSpotLights[72].position.z, g_globalSpotLights[72].position.w);
    fxo_cb_4[673] = float4(g_globalSpotLights[72].colour.x, g_globalSpotLights[72].colour.y, g_globalSpotLights[72].colour.z, g_globalSpotLights[72].colour.w);
    fxo_cb_4[674] = float4(g_globalSpotLights[72].attenuation.x, g_globalSpotLights[72].attenuation.y, g_globalSpotLights[72].attenuation.z, g_globalSpotLights[72].attenuation.w);
    fxo_cb_4[675] = float4(g_globalSpotLights[72].orientation.x, g_globalSpotLights[72].orientation.y, g_globalSpotLights[72].orientation.z, g_globalSpotLights[72].orientation.w);
    fxo_cb_4[676] = float4(g_globalSpotLights[73].position.x, g_globalSpotLights[73].position.y, g_globalSpotLights[73].position.z, g_globalSpotLights[73].position.w);
    fxo_cb_4[677] = float4(g_globalSpotLights[73].colour.x, g_globalSpotLights[73].colour.y, g_globalSpotLights[73].colour.z, g_globalSpotLights[73].colour.w);
    fxo_cb_4[678] = float4(g_globalSpotLights[73].attenuation.x, g_globalSpotLights[73].attenuation.y, g_globalSpotLights[73].attenuation.z, g_globalSpotLights[73].attenuation.w);
    fxo_cb_4[679] = float4(g_globalSpotLights[73].orientation.x, g_globalSpotLights[73].orientation.y, g_globalSpotLights[73].orientation.z, g_globalSpotLights[73].orientation.w);
    fxo_cb_4[680] = float4(g_globalSpotLights[74].position.x, g_globalSpotLights[74].position.y, g_globalSpotLights[74].position.z, g_globalSpotLights[74].position.w);
    fxo_cb_4[681] = float4(g_globalSpotLights[74].colour.x, g_globalSpotLights[74].colour.y, g_globalSpotLights[74].colour.z, g_globalSpotLights[74].colour.w);
    fxo_cb_4[682] = float4(g_globalSpotLights[74].attenuation.x, g_globalSpotLights[74].attenuation.y, g_globalSpotLights[74].attenuation.z, g_globalSpotLights[74].attenuation.w);
    fxo_cb_4[683] = float4(g_globalSpotLights[74].orientation.x, g_globalSpotLights[74].orientation.y, g_globalSpotLights[74].orientation.z, g_globalSpotLights[74].orientation.w);
    fxo_cb_4[684] = float4(g_globalSpotLights[75].position.x, g_globalSpotLights[75].position.y, g_globalSpotLights[75].position.z, g_globalSpotLights[75].position.w);
    fxo_cb_4[685] = float4(g_globalSpotLights[75].colour.x, g_globalSpotLights[75].colour.y, g_globalSpotLights[75].colour.z, g_globalSpotLights[75].colour.w);
    fxo_cb_4[686] = float4(g_globalSpotLights[75].attenuation.x, g_globalSpotLights[75].attenuation.y, g_globalSpotLights[75].attenuation.z, g_globalSpotLights[75].attenuation.w);
    fxo_cb_4[687] = float4(g_globalSpotLights[75].orientation.x, g_globalSpotLights[75].orientation.y, g_globalSpotLights[75].orientation.z, g_globalSpotLights[75].orientation.w);
    fxo_cb_4[688] = float4(g_globalSpotLights[76].position.x, g_globalSpotLights[76].position.y, g_globalSpotLights[76].position.z, g_globalSpotLights[76].position.w);
    fxo_cb_4[689] = float4(g_globalSpotLights[76].colour.x, g_globalSpotLights[76].colour.y, g_globalSpotLights[76].colour.z, g_globalSpotLights[76].colour.w);
    fxo_cb_4[690] = float4(g_globalSpotLights[76].attenuation.x, g_globalSpotLights[76].attenuation.y, g_globalSpotLights[76].attenuation.z, g_globalSpotLights[76].attenuation.w);
    fxo_cb_4[691] = float4(g_globalSpotLights[76].orientation.x, g_globalSpotLights[76].orientation.y, g_globalSpotLights[76].orientation.z, g_globalSpotLights[76].orientation.w);
    fxo_cb_4[692] = float4(g_globalSpotLights[77].position.x, g_globalSpotLights[77].position.y, g_globalSpotLights[77].position.z, g_globalSpotLights[77].position.w);
    fxo_cb_4[693] = float4(g_globalSpotLights[77].colour.x, g_globalSpotLights[77].colour.y, g_globalSpotLights[77].colour.z, g_globalSpotLights[77].colour.w);
    fxo_cb_4[694] = float4(g_globalSpotLights[77].attenuation.x, g_globalSpotLights[77].attenuation.y, g_globalSpotLights[77].attenuation.z, g_globalSpotLights[77].attenuation.w);
    fxo_cb_4[695] = float4(g_globalSpotLights[77].orientation.x, g_globalSpotLights[77].orientation.y, g_globalSpotLights[77].orientation.z, g_globalSpotLights[77].orientation.w);
    fxo_cb_4[696] = float4(g_globalSpotLights[78].position.x, g_globalSpotLights[78].position.y, g_globalSpotLights[78].position.z, g_globalSpotLights[78].position.w);
    fxo_cb_4[697] = float4(g_globalSpotLights[78].colour.x, g_globalSpotLights[78].colour.y, g_globalSpotLights[78].colour.z, g_globalSpotLights[78].colour.w);
    fxo_cb_4[698] = float4(g_globalSpotLights[78].attenuation.x, g_globalSpotLights[78].attenuation.y, g_globalSpotLights[78].attenuation.z, g_globalSpotLights[78].attenuation.w);
    fxo_cb_4[699] = float4(g_globalSpotLights[78].orientation.x, g_globalSpotLights[78].orientation.y, g_globalSpotLights[78].orientation.z, g_globalSpotLights[78].orientation.w);
    fxo_cb_4[700] = float4(g_globalSpotLights[79].position.x, g_globalSpotLights[79].position.y, g_globalSpotLights[79].position.z, g_globalSpotLights[79].position.w);
    fxo_cb_4[701] = float4(g_globalSpotLights[79].colour.x, g_globalSpotLights[79].colour.y, g_globalSpotLights[79].colour.z, g_globalSpotLights[79].colour.w);
    fxo_cb_4[702] = float4(g_globalSpotLights[79].attenuation.x, g_globalSpotLights[79].attenuation.y, g_globalSpotLights[79].attenuation.z, g_globalSpotLights[79].attenuation.w);
    fxo_cb_4[703] = float4(g_globalSpotLights[79].orientation.x, g_globalSpotLights[79].orientation.y, g_globalSpotLights[79].orientation.z, g_globalSpotLights[79].orientation.w);
    fxo_cb_4[704] = float4(g_globalSpotLights[80].position.x, g_globalSpotLights[80].position.y, g_globalSpotLights[80].position.z, g_globalSpotLights[80].position.w);
    fxo_cb_4[705] = float4(g_globalSpotLights[80].colour.x, g_globalSpotLights[80].colour.y, g_globalSpotLights[80].colour.z, g_globalSpotLights[80].colour.w);
    fxo_cb_4[706] = float4(g_globalSpotLights[80].attenuation.x, g_globalSpotLights[80].attenuation.y, g_globalSpotLights[80].attenuation.z, g_globalSpotLights[80].attenuation.w);
    fxo_cb_4[707] = float4(g_globalSpotLights[80].orientation.x, g_globalSpotLights[80].orientation.y, g_globalSpotLights[80].orientation.z, g_globalSpotLights[80].orientation.w);
    fxo_cb_4[708] = float4(g_globalSpotLights[81].position.x, g_globalSpotLights[81].position.y, g_globalSpotLights[81].position.z, g_globalSpotLights[81].position.w);
    fxo_cb_4[709] = float4(g_globalSpotLights[81].colour.x, g_globalSpotLights[81].colour.y, g_globalSpotLights[81].colour.z, g_globalSpotLights[81].colour.w);
    fxo_cb_4[710] = float4(g_globalSpotLights[81].attenuation.x, g_globalSpotLights[81].attenuation.y, g_globalSpotLights[81].attenuation.z, g_globalSpotLights[81].attenuation.w);
    fxo_cb_4[711] = float4(g_globalSpotLights[81].orientation.x, g_globalSpotLights[81].orientation.y, g_globalSpotLights[81].orientation.z, g_globalSpotLights[81].orientation.w);
    fxo_cb_4[712] = float4(g_globalSpotLights[82].position.x, g_globalSpotLights[82].position.y, g_globalSpotLights[82].position.z, g_globalSpotLights[82].position.w);
    fxo_cb_4[713] = float4(g_globalSpotLights[82].colour.x, g_globalSpotLights[82].colour.y, g_globalSpotLights[82].colour.z, g_globalSpotLights[82].colour.w);
    fxo_cb_4[714] = float4(g_globalSpotLights[82].attenuation.x, g_globalSpotLights[82].attenuation.y, g_globalSpotLights[82].attenuation.z, g_globalSpotLights[82].attenuation.w);
    fxo_cb_4[715] = float4(g_globalSpotLights[82].orientation.x, g_globalSpotLights[82].orientation.y, g_globalSpotLights[82].orientation.z, g_globalSpotLights[82].orientation.w);
    fxo_cb_4[716] = float4(g_globalSpotLights[83].position.x, g_globalSpotLights[83].position.y, g_globalSpotLights[83].position.z, g_globalSpotLights[83].position.w);
    fxo_cb_4[717] = float4(g_globalSpotLights[83].colour.x, g_globalSpotLights[83].colour.y, g_globalSpotLights[83].colour.z, g_globalSpotLights[83].colour.w);
    fxo_cb_4[718] = float4(g_globalSpotLights[83].attenuation.x, g_globalSpotLights[83].attenuation.y, g_globalSpotLights[83].attenuation.z, g_globalSpotLights[83].attenuation.w);
    fxo_cb_4[719] = float4(g_globalSpotLights[83].orientation.x, g_globalSpotLights[83].orientation.y, g_globalSpotLights[83].orientation.z, g_globalSpotLights[83].orientation.w);
    fxo_cb_4[720] = float4(g_globalSpotLights[84].position.x, g_globalSpotLights[84].position.y, g_globalSpotLights[84].position.z, g_globalSpotLights[84].position.w);
    fxo_cb_4[721] = float4(g_globalSpotLights[84].colour.x, g_globalSpotLights[84].colour.y, g_globalSpotLights[84].colour.z, g_globalSpotLights[84].colour.w);
    fxo_cb_4[722] = float4(g_globalSpotLights[84].attenuation.x, g_globalSpotLights[84].attenuation.y, g_globalSpotLights[84].attenuation.z, g_globalSpotLights[84].attenuation.w);
    fxo_cb_4[723] = float4(g_globalSpotLights[84].orientation.x, g_globalSpotLights[84].orientation.y, g_globalSpotLights[84].orientation.z, g_globalSpotLights[84].orientation.w);
    fxo_cb_4[724] = float4(g_globalSpotLights[85].position.x, g_globalSpotLights[85].position.y, g_globalSpotLights[85].position.z, g_globalSpotLights[85].position.w);
    fxo_cb_4[725] = float4(g_globalSpotLights[85].colour.x, g_globalSpotLights[85].colour.y, g_globalSpotLights[85].colour.z, g_globalSpotLights[85].colour.w);
    fxo_cb_4[726] = float4(g_globalSpotLights[85].attenuation.x, g_globalSpotLights[85].attenuation.y, g_globalSpotLights[85].attenuation.z, g_globalSpotLights[85].attenuation.w);
    fxo_cb_4[727] = float4(g_globalSpotLights[85].orientation.x, g_globalSpotLights[85].orientation.y, g_globalSpotLights[85].orientation.z, g_globalSpotLights[85].orientation.w);
    fxo_cb_4[728] = float4(g_globalSpotLights[86].position.x, g_globalSpotLights[86].position.y, g_globalSpotLights[86].position.z, g_globalSpotLights[86].position.w);
    fxo_cb_4[729] = float4(g_globalSpotLights[86].colour.x, g_globalSpotLights[86].colour.y, g_globalSpotLights[86].colour.z, g_globalSpotLights[86].colour.w);
    fxo_cb_4[730] = float4(g_globalSpotLights[86].attenuation.x, g_globalSpotLights[86].attenuation.y, g_globalSpotLights[86].attenuation.z, g_globalSpotLights[86].attenuation.w);
    fxo_cb_4[731] = float4(g_globalSpotLights[86].orientation.x, g_globalSpotLights[86].orientation.y, g_globalSpotLights[86].orientation.z, g_globalSpotLights[86].orientation.w);
    fxo_cb_4[732] = float4(g_globalSpotLights[87].position.x, g_globalSpotLights[87].position.y, g_globalSpotLights[87].position.z, g_globalSpotLights[87].position.w);
    fxo_cb_4[733] = float4(g_globalSpotLights[87].colour.x, g_globalSpotLights[87].colour.y, g_globalSpotLights[87].colour.z, g_globalSpotLights[87].colour.w);
    fxo_cb_4[734] = float4(g_globalSpotLights[87].attenuation.x, g_globalSpotLights[87].attenuation.y, g_globalSpotLights[87].attenuation.z, g_globalSpotLights[87].attenuation.w);
    fxo_cb_4[735] = float4(g_globalSpotLights[87].orientation.x, g_globalSpotLights[87].orientation.y, g_globalSpotLights[87].orientation.z, g_globalSpotLights[87].orientation.w);
    fxo_cb_4[736] = float4(g_globalSpotLights[88].position.x, g_globalSpotLights[88].position.y, g_globalSpotLights[88].position.z, g_globalSpotLights[88].position.w);
    fxo_cb_4[737] = float4(g_globalSpotLights[88].colour.x, g_globalSpotLights[88].colour.y, g_globalSpotLights[88].colour.z, g_globalSpotLights[88].colour.w);
    fxo_cb_4[738] = float4(g_globalSpotLights[88].attenuation.x, g_globalSpotLights[88].attenuation.y, g_globalSpotLights[88].attenuation.z, g_globalSpotLights[88].attenuation.w);
    fxo_cb_4[739] = float4(g_globalSpotLights[88].orientation.x, g_globalSpotLights[88].orientation.y, g_globalSpotLights[88].orientation.z, g_globalSpotLights[88].orientation.w);
    fxo_cb_4[740] = float4(g_globalSpotLights[89].position.x, g_globalSpotLights[89].position.y, g_globalSpotLights[89].position.z, g_globalSpotLights[89].position.w);
    fxo_cb_4[741] = float4(g_globalSpotLights[89].colour.x, g_globalSpotLights[89].colour.y, g_globalSpotLights[89].colour.z, g_globalSpotLights[89].colour.w);
    fxo_cb_4[742] = float4(g_globalSpotLights[89].attenuation.x, g_globalSpotLights[89].attenuation.y, g_globalSpotLights[89].attenuation.z, g_globalSpotLights[89].attenuation.w);
    fxo_cb_4[743] = float4(g_globalSpotLights[89].orientation.x, g_globalSpotLights[89].orientation.y, g_globalSpotLights[89].orientation.z, g_globalSpotLights[89].orientation.w);
    fxo_cb_4[744] = float4(g_globalSpotLights[90].position.x, g_globalSpotLights[90].position.y, g_globalSpotLights[90].position.z, g_globalSpotLights[90].position.w);
    fxo_cb_4[745] = float4(g_globalSpotLights[90].colour.x, g_globalSpotLights[90].colour.y, g_globalSpotLights[90].colour.z, g_globalSpotLights[90].colour.w);
    fxo_cb_4[746] = float4(g_globalSpotLights[90].attenuation.x, g_globalSpotLights[90].attenuation.y, g_globalSpotLights[90].attenuation.z, g_globalSpotLights[90].attenuation.w);
    fxo_cb_4[747] = float4(g_globalSpotLights[90].orientation.x, g_globalSpotLights[90].orientation.y, g_globalSpotLights[90].orientation.z, g_globalSpotLights[90].orientation.w);
    fxo_cb_4[748] = float4(g_globalSpotLights[91].position.x, g_globalSpotLights[91].position.y, g_globalSpotLights[91].position.z, g_globalSpotLights[91].position.w);
    fxo_cb_4[749] = float4(g_globalSpotLights[91].colour.x, g_globalSpotLights[91].colour.y, g_globalSpotLights[91].colour.z, g_globalSpotLights[91].colour.w);
    fxo_cb_4[750] = float4(g_globalSpotLights[91].attenuation.x, g_globalSpotLights[91].attenuation.y, g_globalSpotLights[91].attenuation.z, g_globalSpotLights[91].attenuation.w);
    fxo_cb_4[751] = float4(g_globalSpotLights[91].orientation.x, g_globalSpotLights[91].orientation.y, g_globalSpotLights[91].orientation.z, g_globalSpotLights[91].orientation.w);
    fxo_cb_4[752] = float4(g_globalSpotLights[92].position.x, g_globalSpotLights[92].position.y, g_globalSpotLights[92].position.z, g_globalSpotLights[92].position.w);
    fxo_cb_4[753] = float4(g_globalSpotLights[92].colour.x, g_globalSpotLights[92].colour.y, g_globalSpotLights[92].colour.z, g_globalSpotLights[92].colour.w);
    fxo_cb_4[754] = float4(g_globalSpotLights[92].attenuation.x, g_globalSpotLights[92].attenuation.y, g_globalSpotLights[92].attenuation.z, g_globalSpotLights[92].attenuation.w);
    fxo_cb_4[755] = float4(g_globalSpotLights[92].orientation.x, g_globalSpotLights[92].orientation.y, g_globalSpotLights[92].orientation.z, g_globalSpotLights[92].orientation.w);
    fxo_cb_4[756] = float4(g_globalSpotLights[93].position.x, g_globalSpotLights[93].position.y, g_globalSpotLights[93].position.z, g_globalSpotLights[93].position.w);
    fxo_cb_4[757] = float4(g_globalSpotLights[93].colour.x, g_globalSpotLights[93].colour.y, g_globalSpotLights[93].colour.z, g_globalSpotLights[93].colour.w);
    fxo_cb_4[758] = float4(g_globalSpotLights[93].attenuation.x, g_globalSpotLights[93].attenuation.y, g_globalSpotLights[93].attenuation.z, g_globalSpotLights[93].attenuation.w);
    fxo_cb_4[759] = float4(g_globalSpotLights[93].orientation.x, g_globalSpotLights[93].orientation.y, g_globalSpotLights[93].orientation.z, g_globalSpotLights[93].orientation.w);
    fxo_cb_4[760] = float4(g_globalSpotLights[94].position.x, g_globalSpotLights[94].position.y, g_globalSpotLights[94].position.z, g_globalSpotLights[94].position.w);
    fxo_cb_4[761] = float4(g_globalSpotLights[94].colour.x, g_globalSpotLights[94].colour.y, g_globalSpotLights[94].colour.z, g_globalSpotLights[94].colour.w);
    fxo_cb_4[762] = float4(g_globalSpotLights[94].attenuation.x, g_globalSpotLights[94].attenuation.y, g_globalSpotLights[94].attenuation.z, g_globalSpotLights[94].attenuation.w);
    fxo_cb_4[763] = float4(g_globalSpotLights[94].orientation.x, g_globalSpotLights[94].orientation.y, g_globalSpotLights[94].orientation.z, g_globalSpotLights[94].orientation.w);
    fxo_cb_4[764] = float4(g_globalSpotLights[95].position.x, g_globalSpotLights[95].position.y, g_globalSpotLights[95].position.z, g_globalSpotLights[95].position.w);
    fxo_cb_4[765] = float4(g_globalSpotLights[95].colour.x, g_globalSpotLights[95].colour.y, g_globalSpotLights[95].colour.z, g_globalSpotLights[95].colour.w);
    fxo_cb_4[766] = float4(g_globalSpotLights[95].attenuation.x, g_globalSpotLights[95].attenuation.y, g_globalSpotLights[95].attenuation.z, g_globalSpotLights[95].attenuation.w);
    fxo_cb_4[767] = float4(g_globalSpotLights[95].orientation.x, g_globalSpotLights[95].orientation.y, g_globalSpotLights[95].orientation.z, g_globalSpotLights[95].orientation.w);
    fxo_cb_4[768] = float4(g_globalSpotLights[96].position.x, g_globalSpotLights[96].position.y, g_globalSpotLights[96].position.z, g_globalSpotLights[96].position.w);
    fxo_cb_4[769] = float4(g_globalSpotLights[96].colour.x, g_globalSpotLights[96].colour.y, g_globalSpotLights[96].colour.z, g_globalSpotLights[96].colour.w);
    fxo_cb_4[770] = float4(g_globalSpotLights[96].attenuation.x, g_globalSpotLights[96].attenuation.y, g_globalSpotLights[96].attenuation.z, g_globalSpotLights[96].attenuation.w);
    fxo_cb_4[771] = float4(g_globalSpotLights[96].orientation.x, g_globalSpotLights[96].orientation.y, g_globalSpotLights[96].orientation.z, g_globalSpotLights[96].orientation.w);
    fxo_cb_4[772] = float4(g_globalSpotLights[97].position.x, g_globalSpotLights[97].position.y, g_globalSpotLights[97].position.z, g_globalSpotLights[97].position.w);
    fxo_cb_4[773] = float4(g_globalSpotLights[97].colour.x, g_globalSpotLights[97].colour.y, g_globalSpotLights[97].colour.z, g_globalSpotLights[97].colour.w);
    fxo_cb_4[774] = float4(g_globalSpotLights[97].attenuation.x, g_globalSpotLights[97].attenuation.y, g_globalSpotLights[97].attenuation.z, g_globalSpotLights[97].attenuation.w);
    fxo_cb_4[775] = float4(g_globalSpotLights[97].orientation.x, g_globalSpotLights[97].orientation.y, g_globalSpotLights[97].orientation.z, g_globalSpotLights[97].orientation.w);
    fxo_cb_4[776] = float4(g_globalSpotLights[98].position.x, g_globalSpotLights[98].position.y, g_globalSpotLights[98].position.z, g_globalSpotLights[98].position.w);
    fxo_cb_4[777] = float4(g_globalSpotLights[98].colour.x, g_globalSpotLights[98].colour.y, g_globalSpotLights[98].colour.z, g_globalSpotLights[98].colour.w);
    fxo_cb_4[778] = float4(g_globalSpotLights[98].attenuation.x, g_globalSpotLights[98].attenuation.y, g_globalSpotLights[98].attenuation.z, g_globalSpotLights[98].attenuation.w);
    fxo_cb_4[779] = float4(g_globalSpotLights[98].orientation.x, g_globalSpotLights[98].orientation.y, g_globalSpotLights[98].orientation.z, g_globalSpotLights[98].orientation.w);
    fxo_cb_4[780] = float4(g_globalSpotLights[99].position.x, g_globalSpotLights[99].position.y, g_globalSpotLights[99].position.z, g_globalSpotLights[99].position.w);
    fxo_cb_4[781] = float4(g_globalSpotLights[99].colour.x, g_globalSpotLights[99].colour.y, g_globalSpotLights[99].colour.z, g_globalSpotLights[99].colour.w);
    fxo_cb_4[782] = float4(g_globalSpotLights[99].attenuation.x, g_globalSpotLights[99].attenuation.y, g_globalSpotLights[99].attenuation.z, g_globalSpotLights[99].attenuation.w);
    fxo_cb_4[783] = float4(g_globalSpotLights[99].orientation.x, g_globalSpotLights[99].orientation.y, g_globalSpotLights[99].orientation.z, g_globalSpotLights[99].orientation.w);
    fxo_cb_4[784] = float4(g_globalSpotLights[100].position.x, g_globalSpotLights[100].position.y, g_globalSpotLights[100].position.z, g_globalSpotLights[100].position.w);
    fxo_cb_4[785] = float4(g_globalSpotLights[100].colour.x, g_globalSpotLights[100].colour.y, g_globalSpotLights[100].colour.z, g_globalSpotLights[100].colour.w);
    fxo_cb_4[786] = float4(g_globalSpotLights[100].attenuation.x, g_globalSpotLights[100].attenuation.y, g_globalSpotLights[100].attenuation.z, g_globalSpotLights[100].attenuation.w);
    fxo_cb_4[787] = float4(g_globalSpotLights[100].orientation.x, g_globalSpotLights[100].orientation.y, g_globalSpotLights[100].orientation.z, g_globalSpotLights[100].orientation.w);
    fxo_cb_4[788] = float4(g_globalSpotLights[101].position.x, g_globalSpotLights[101].position.y, g_globalSpotLights[101].position.z, g_globalSpotLights[101].position.w);
    fxo_cb_4[789] = float4(g_globalSpotLights[101].colour.x, g_globalSpotLights[101].colour.y, g_globalSpotLights[101].colour.z, g_globalSpotLights[101].colour.w);
    fxo_cb_4[790] = float4(g_globalSpotLights[101].attenuation.x, g_globalSpotLights[101].attenuation.y, g_globalSpotLights[101].attenuation.z, g_globalSpotLights[101].attenuation.w);
    fxo_cb_4[791] = float4(g_globalSpotLights[101].orientation.x, g_globalSpotLights[101].orientation.y, g_globalSpotLights[101].orientation.z, g_globalSpotLights[101].orientation.w);
    fxo_cb_4[792] = float4(g_globalSpotLights[102].position.x, g_globalSpotLights[102].position.y, g_globalSpotLights[102].position.z, g_globalSpotLights[102].position.w);
    fxo_cb_4[793] = float4(g_globalSpotLights[102].colour.x, g_globalSpotLights[102].colour.y, g_globalSpotLights[102].colour.z, g_globalSpotLights[102].colour.w);
    fxo_cb_4[794] = float4(g_globalSpotLights[102].attenuation.x, g_globalSpotLights[102].attenuation.y, g_globalSpotLights[102].attenuation.z, g_globalSpotLights[102].attenuation.w);
    fxo_cb_4[795] = float4(g_globalSpotLights[102].orientation.x, g_globalSpotLights[102].orientation.y, g_globalSpotLights[102].orientation.z, g_globalSpotLights[102].orientation.w);
    fxo_cb_4[796] = float4(g_globalSpotLights[103].position.x, g_globalSpotLights[103].position.y, g_globalSpotLights[103].position.z, g_globalSpotLights[103].position.w);
    fxo_cb_4[797] = float4(g_globalSpotLights[103].colour.x, g_globalSpotLights[103].colour.y, g_globalSpotLights[103].colour.z, g_globalSpotLights[103].colour.w);
    fxo_cb_4[798] = float4(g_globalSpotLights[103].attenuation.x, g_globalSpotLights[103].attenuation.y, g_globalSpotLights[103].attenuation.z, g_globalSpotLights[103].attenuation.w);
    fxo_cb_4[799] = float4(g_globalSpotLights[103].orientation.x, g_globalSpotLights[103].orientation.y, g_globalSpotLights[103].orientation.z, g_globalSpotLights[103].orientation.w);
    fxo_cb_4[800] = float4(g_globalSpotLights[104].position.x, g_globalSpotLights[104].position.y, g_globalSpotLights[104].position.z, g_globalSpotLights[104].position.w);
    fxo_cb_4[801] = float4(g_globalSpotLights[104].colour.x, g_globalSpotLights[104].colour.y, g_globalSpotLights[104].colour.z, g_globalSpotLights[104].colour.w);
    fxo_cb_4[802] = float4(g_globalSpotLights[104].attenuation.x, g_globalSpotLights[104].attenuation.y, g_globalSpotLights[104].attenuation.z, g_globalSpotLights[104].attenuation.w);
    fxo_cb_4[803] = float4(g_globalSpotLights[104].orientation.x, g_globalSpotLights[104].orientation.y, g_globalSpotLights[104].orientation.z, g_globalSpotLights[104].orientation.w);
    fxo_cb_4[804] = float4(g_globalSpotLights[105].position.x, g_globalSpotLights[105].position.y, g_globalSpotLights[105].position.z, g_globalSpotLights[105].position.w);
    fxo_cb_4[805] = float4(g_globalSpotLights[105].colour.x, g_globalSpotLights[105].colour.y, g_globalSpotLights[105].colour.z, g_globalSpotLights[105].colour.w);
    fxo_cb_4[806] = float4(g_globalSpotLights[105].attenuation.x, g_globalSpotLights[105].attenuation.y, g_globalSpotLights[105].attenuation.z, g_globalSpotLights[105].attenuation.w);
    fxo_cb_4[807] = float4(g_globalSpotLights[105].orientation.x, g_globalSpotLights[105].orientation.y, g_globalSpotLights[105].orientation.z, g_globalSpotLights[105].orientation.w);
    fxo_cb_4[808] = float4(g_globalSpotLights[106].position.x, g_globalSpotLights[106].position.y, g_globalSpotLights[106].position.z, g_globalSpotLights[106].position.w);
    fxo_cb_4[809] = float4(g_globalSpotLights[106].colour.x, g_globalSpotLights[106].colour.y, g_globalSpotLights[106].colour.z, g_globalSpotLights[106].colour.w);
    fxo_cb_4[810] = float4(g_globalSpotLights[106].attenuation.x, g_globalSpotLights[106].attenuation.y, g_globalSpotLights[106].attenuation.z, g_globalSpotLights[106].attenuation.w);
    fxo_cb_4[811] = float4(g_globalSpotLights[106].orientation.x, g_globalSpotLights[106].orientation.y, g_globalSpotLights[106].orientation.z, g_globalSpotLights[106].orientation.w);
    fxo_cb_4[812] = float4(g_globalSpotLights[107].position.x, g_globalSpotLights[107].position.y, g_globalSpotLights[107].position.z, g_globalSpotLights[107].position.w);
    fxo_cb_4[813] = float4(g_globalSpotLights[107].colour.x, g_globalSpotLights[107].colour.y, g_globalSpotLights[107].colour.z, g_globalSpotLights[107].colour.w);
    fxo_cb_4[814] = float4(g_globalSpotLights[107].attenuation.x, g_globalSpotLights[107].attenuation.y, g_globalSpotLights[107].attenuation.z, g_globalSpotLights[107].attenuation.w);
    fxo_cb_4[815] = float4(g_globalSpotLights[107].orientation.x, g_globalSpotLights[107].orientation.y, g_globalSpotLights[107].orientation.z, g_globalSpotLights[107].orientation.w);
    fxo_cb_4[816] = float4(g_globalSpotLights[108].position.x, g_globalSpotLights[108].position.y, g_globalSpotLights[108].position.z, g_globalSpotLights[108].position.w);
    fxo_cb_4[817] = float4(g_globalSpotLights[108].colour.x, g_globalSpotLights[108].colour.y, g_globalSpotLights[108].colour.z, g_globalSpotLights[108].colour.w);
    fxo_cb_4[818] = float4(g_globalSpotLights[108].attenuation.x, g_globalSpotLights[108].attenuation.y, g_globalSpotLights[108].attenuation.z, g_globalSpotLights[108].attenuation.w);
    fxo_cb_4[819] = float4(g_globalSpotLights[108].orientation.x, g_globalSpotLights[108].orientation.y, g_globalSpotLights[108].orientation.z, g_globalSpotLights[108].orientation.w);
    fxo_cb_4[820] = float4(g_globalSpotLights[109].position.x, g_globalSpotLights[109].position.y, g_globalSpotLights[109].position.z, g_globalSpotLights[109].position.w);
    fxo_cb_4[821] = float4(g_globalSpotLights[109].colour.x, g_globalSpotLights[109].colour.y, g_globalSpotLights[109].colour.z, g_globalSpotLights[109].colour.w);
    fxo_cb_4[822] = float4(g_globalSpotLights[109].attenuation.x, g_globalSpotLights[109].attenuation.y, g_globalSpotLights[109].attenuation.z, g_globalSpotLights[109].attenuation.w);
    fxo_cb_4[823] = float4(g_globalSpotLights[109].orientation.x, g_globalSpotLights[109].orientation.y, g_globalSpotLights[109].orientation.z, g_globalSpotLights[109].orientation.w);
    fxo_cb_4[824] = float4(g_globalSpotLights[110].position.x, g_globalSpotLights[110].position.y, g_globalSpotLights[110].position.z, g_globalSpotLights[110].position.w);
    fxo_cb_4[825] = float4(g_globalSpotLights[110].colour.x, g_globalSpotLights[110].colour.y, g_globalSpotLights[110].colour.z, g_globalSpotLights[110].colour.w);
    fxo_cb_4[826] = float4(g_globalSpotLights[110].attenuation.x, g_globalSpotLights[110].attenuation.y, g_globalSpotLights[110].attenuation.z, g_globalSpotLights[110].attenuation.w);
    fxo_cb_4[827] = float4(g_globalSpotLights[110].orientation.x, g_globalSpotLights[110].orientation.y, g_globalSpotLights[110].orientation.z, g_globalSpotLights[110].orientation.w);
    fxo_cb_4[828] = float4(g_globalSpotLights[111].position.x, g_globalSpotLights[111].position.y, g_globalSpotLights[111].position.z, g_globalSpotLights[111].position.w);
    fxo_cb_4[829] = float4(g_globalSpotLights[111].colour.x, g_globalSpotLights[111].colour.y, g_globalSpotLights[111].colour.z, g_globalSpotLights[111].colour.w);
    fxo_cb_4[830] = float4(g_globalSpotLights[111].attenuation.x, g_globalSpotLights[111].attenuation.y, g_globalSpotLights[111].attenuation.z, g_globalSpotLights[111].attenuation.w);
    fxo_cb_4[831] = float4(g_globalSpotLights[111].orientation.x, g_globalSpotLights[111].orientation.y, g_globalSpotLights[111].orientation.z, g_globalSpotLights[111].orientation.w);
    fxo_cb_4[832] = float4(g_globalSpotLights[112].position.x, g_globalSpotLights[112].position.y, g_globalSpotLights[112].position.z, g_globalSpotLights[112].position.w);
    fxo_cb_4[833] = float4(g_globalSpotLights[112].colour.x, g_globalSpotLights[112].colour.y, g_globalSpotLights[112].colour.z, g_globalSpotLights[112].colour.w);
    fxo_cb_4[834] = float4(g_globalSpotLights[112].attenuation.x, g_globalSpotLights[112].attenuation.y, g_globalSpotLights[112].attenuation.z, g_globalSpotLights[112].attenuation.w);
    fxo_cb_4[835] = float4(g_globalSpotLights[112].orientation.x, g_globalSpotLights[112].orientation.y, g_globalSpotLights[112].orientation.z, g_globalSpotLights[112].orientation.w);
    fxo_cb_4[836] = float4(g_globalSpotLights[113].position.x, g_globalSpotLights[113].position.y, g_globalSpotLights[113].position.z, g_globalSpotLights[113].position.w);
    fxo_cb_4[837] = float4(g_globalSpotLights[113].colour.x, g_globalSpotLights[113].colour.y, g_globalSpotLights[113].colour.z, g_globalSpotLights[113].colour.w);
    fxo_cb_4[838] = float4(g_globalSpotLights[113].attenuation.x, g_globalSpotLights[113].attenuation.y, g_globalSpotLights[113].attenuation.z, g_globalSpotLights[113].attenuation.w);
    fxo_cb_4[839] = float4(g_globalSpotLights[113].orientation.x, g_globalSpotLights[113].orientation.y, g_globalSpotLights[113].orientation.z, g_globalSpotLights[113].orientation.w);
    fxo_cb_4[840] = float4(g_globalSpotLights[114].position.x, g_globalSpotLights[114].position.y, g_globalSpotLights[114].position.z, g_globalSpotLights[114].position.w);
    fxo_cb_4[841] = float4(g_globalSpotLights[114].colour.x, g_globalSpotLights[114].colour.y, g_globalSpotLights[114].colour.z, g_globalSpotLights[114].colour.w);
    fxo_cb_4[842] = float4(g_globalSpotLights[114].attenuation.x, g_globalSpotLights[114].attenuation.y, g_globalSpotLights[114].attenuation.z, g_globalSpotLights[114].attenuation.w);
    fxo_cb_4[843] = float4(g_globalSpotLights[114].orientation.x, g_globalSpotLights[114].orientation.y, g_globalSpotLights[114].orientation.z, g_globalSpotLights[114].orientation.w);
    fxo_cb_4[844] = float4(g_globalSpotLights[115].position.x, g_globalSpotLights[115].position.y, g_globalSpotLights[115].position.z, g_globalSpotLights[115].position.w);
    fxo_cb_4[845] = float4(g_globalSpotLights[115].colour.x, g_globalSpotLights[115].colour.y, g_globalSpotLights[115].colour.z, g_globalSpotLights[115].colour.w);
    fxo_cb_4[846] = float4(g_globalSpotLights[115].attenuation.x, g_globalSpotLights[115].attenuation.y, g_globalSpotLights[115].attenuation.z, g_globalSpotLights[115].attenuation.w);
    fxo_cb_4[847] = float4(g_globalSpotLights[115].orientation.x, g_globalSpotLights[115].orientation.y, g_globalSpotLights[115].orientation.z, g_globalSpotLights[115].orientation.w);
    fxo_cb_4[848] = float4(g_globalSpotLights[116].position.x, g_globalSpotLights[116].position.y, g_globalSpotLights[116].position.z, g_globalSpotLights[116].position.w);
    fxo_cb_4[849] = float4(g_globalSpotLights[116].colour.x, g_globalSpotLights[116].colour.y, g_globalSpotLights[116].colour.z, g_globalSpotLights[116].colour.w);
    fxo_cb_4[850] = float4(g_globalSpotLights[116].attenuation.x, g_globalSpotLights[116].attenuation.y, g_globalSpotLights[116].attenuation.z, g_globalSpotLights[116].attenuation.w);
    fxo_cb_4[851] = float4(g_globalSpotLights[116].orientation.x, g_globalSpotLights[116].orientation.y, g_globalSpotLights[116].orientation.z, g_globalSpotLights[116].orientation.w);
    fxo_cb_4[852] = float4(g_globalSpotLights[117].position.x, g_globalSpotLights[117].position.y, g_globalSpotLights[117].position.z, g_globalSpotLights[117].position.w);
    fxo_cb_4[853] = float4(g_globalSpotLights[117].colour.x, g_globalSpotLights[117].colour.y, g_globalSpotLights[117].colour.z, g_globalSpotLights[117].colour.w);
    fxo_cb_4[854] = float4(g_globalSpotLights[117].attenuation.x, g_globalSpotLights[117].attenuation.y, g_globalSpotLights[117].attenuation.z, g_globalSpotLights[117].attenuation.w);
    fxo_cb_4[855] = float4(g_globalSpotLights[117].orientation.x, g_globalSpotLights[117].orientation.y, g_globalSpotLights[117].orientation.z, g_globalSpotLights[117].orientation.w);
    fxo_cb_4[856] = float4(g_globalSpotLights[118].position.x, g_globalSpotLights[118].position.y, g_globalSpotLights[118].position.z, g_globalSpotLights[118].position.w);
    fxo_cb_4[857] = float4(g_globalSpotLights[118].colour.x, g_globalSpotLights[118].colour.y, g_globalSpotLights[118].colour.z, g_globalSpotLights[118].colour.w);
    fxo_cb_4[858] = float4(g_globalSpotLights[118].attenuation.x, g_globalSpotLights[118].attenuation.y, g_globalSpotLights[118].attenuation.z, g_globalSpotLights[118].attenuation.w);
    fxo_cb_4[859] = float4(g_globalSpotLights[118].orientation.x, g_globalSpotLights[118].orientation.y, g_globalSpotLights[118].orientation.z, g_globalSpotLights[118].orientation.w);
    fxo_cb_4[860] = float4(g_globalSpotLights[119].position.x, g_globalSpotLights[119].position.y, g_globalSpotLights[119].position.z, g_globalSpotLights[119].position.w);
    fxo_cb_4[861] = float4(g_globalSpotLights[119].colour.x, g_globalSpotLights[119].colour.y, g_globalSpotLights[119].colour.z, g_globalSpotLights[119].colour.w);
    fxo_cb_4[862] = float4(g_globalSpotLights[119].attenuation.x, g_globalSpotLights[119].attenuation.y, g_globalSpotLights[119].attenuation.z, g_globalSpotLights[119].attenuation.w);
    fxo_cb_4[863] = float4(g_globalSpotLights[119].orientation.x, g_globalSpotLights[119].orientation.y, g_globalSpotLights[119].orientation.z, g_globalSpotLights[119].orientation.w);
    fxo_cb_4[864] = float4(g_globalSpotLights[120].position.x, g_globalSpotLights[120].position.y, g_globalSpotLights[120].position.z, g_globalSpotLights[120].position.w);
    fxo_cb_4[865] = float4(g_globalSpotLights[120].colour.x, g_globalSpotLights[120].colour.y, g_globalSpotLights[120].colour.z, g_globalSpotLights[120].colour.w);
    fxo_cb_4[866] = float4(g_globalSpotLights[120].attenuation.x, g_globalSpotLights[120].attenuation.y, g_globalSpotLights[120].attenuation.z, g_globalSpotLights[120].attenuation.w);
    fxo_cb_4[867] = float4(g_globalSpotLights[120].orientation.x, g_globalSpotLights[120].orientation.y, g_globalSpotLights[120].orientation.z, g_globalSpotLights[120].orientation.w);
    fxo_cb_4[868] = float4(g_globalSpotLights[121].position.x, g_globalSpotLights[121].position.y, g_globalSpotLights[121].position.z, g_globalSpotLights[121].position.w);
    fxo_cb_4[869] = float4(g_globalSpotLights[121].colour.x, g_globalSpotLights[121].colour.y, g_globalSpotLights[121].colour.z, g_globalSpotLights[121].colour.w);
    fxo_cb_4[870] = float4(g_globalSpotLights[121].attenuation.x, g_globalSpotLights[121].attenuation.y, g_globalSpotLights[121].attenuation.z, g_globalSpotLights[121].attenuation.w);
    fxo_cb_4[871] = float4(g_globalSpotLights[121].orientation.x, g_globalSpotLights[121].orientation.y, g_globalSpotLights[121].orientation.z, g_globalSpotLights[121].orientation.w);
    fxo_cb_4[872] = float4(g_globalSpotLights[122].position.x, g_globalSpotLights[122].position.y, g_globalSpotLights[122].position.z, g_globalSpotLights[122].position.w);
    fxo_cb_4[873] = float4(g_globalSpotLights[122].colour.x, g_globalSpotLights[122].colour.y, g_globalSpotLights[122].colour.z, g_globalSpotLights[122].colour.w);
    fxo_cb_4[874] = float4(g_globalSpotLights[122].attenuation.x, g_globalSpotLights[122].attenuation.y, g_globalSpotLights[122].attenuation.z, g_globalSpotLights[122].attenuation.w);
    fxo_cb_4[875] = float4(g_globalSpotLights[122].orientation.x, g_globalSpotLights[122].orientation.y, g_globalSpotLights[122].orientation.z, g_globalSpotLights[122].orientation.w);
    fxo_cb_4[876] = float4(g_globalSpotLights[123].position.x, g_globalSpotLights[123].position.y, g_globalSpotLights[123].position.z, g_globalSpotLights[123].position.w);
    fxo_cb_4[877] = float4(g_globalSpotLights[123].colour.x, g_globalSpotLights[123].colour.y, g_globalSpotLights[123].colour.z, g_globalSpotLights[123].colour.w);
    fxo_cb_4[878] = float4(g_globalSpotLights[123].attenuation.x, g_globalSpotLights[123].attenuation.y, g_globalSpotLights[123].attenuation.z, g_globalSpotLights[123].attenuation.w);
    fxo_cb_4[879] = float4(g_globalSpotLights[123].orientation.x, g_globalSpotLights[123].orientation.y, g_globalSpotLights[123].orientation.z, g_globalSpotLights[123].orientation.w);
    fxo_cb_4[880] = float4(g_globalSpotLights[124].position.x, g_globalSpotLights[124].position.y, g_globalSpotLights[124].position.z, g_globalSpotLights[124].position.w);
    fxo_cb_4[881] = float4(g_globalSpotLights[124].colour.x, g_globalSpotLights[124].colour.y, g_globalSpotLights[124].colour.z, g_globalSpotLights[124].colour.w);
    fxo_cb_4[882] = float4(g_globalSpotLights[124].attenuation.x, g_globalSpotLights[124].attenuation.y, g_globalSpotLights[124].attenuation.z, g_globalSpotLights[124].attenuation.w);
    fxo_cb_4[883] = float4(g_globalSpotLights[124].orientation.x, g_globalSpotLights[124].orientation.y, g_globalSpotLights[124].orientation.z, g_globalSpotLights[124].orientation.w);
    fxo_cb_4[884] = float4(g_globalSpotLights[125].position.x, g_globalSpotLights[125].position.y, g_globalSpotLights[125].position.z, g_globalSpotLights[125].position.w);
    fxo_cb_4[885] = float4(g_globalSpotLights[125].colour.x, g_globalSpotLights[125].colour.y, g_globalSpotLights[125].colour.z, g_globalSpotLights[125].colour.w);
    fxo_cb_4[886] = float4(g_globalSpotLights[125].attenuation.x, g_globalSpotLights[125].attenuation.y, g_globalSpotLights[125].attenuation.z, g_globalSpotLights[125].attenuation.w);
    fxo_cb_4[887] = float4(g_globalSpotLights[125].orientation.x, g_globalSpotLights[125].orientation.y, g_globalSpotLights[125].orientation.z, g_globalSpotLights[125].orientation.w);
    fxo_cb_4[888] = float4(g_globalSpotLights[126].position.x, g_globalSpotLights[126].position.y, g_globalSpotLights[126].position.z, g_globalSpotLights[126].position.w);
    fxo_cb_4[889] = float4(g_globalSpotLights[126].colour.x, g_globalSpotLights[126].colour.y, g_globalSpotLights[126].colour.z, g_globalSpotLights[126].colour.w);
    fxo_cb_4[890] = float4(g_globalSpotLights[126].attenuation.x, g_globalSpotLights[126].attenuation.y, g_globalSpotLights[126].attenuation.z, g_globalSpotLights[126].attenuation.w);
    fxo_cb_4[891] = float4(g_globalSpotLights[126].orientation.x, g_globalSpotLights[126].orientation.y, g_globalSpotLights[126].orientation.z, g_globalSpotLights[126].orientation.w);
    fxo_cb_4[892] = float4(g_globalSpotLights[127].position.x, g_globalSpotLights[127].position.y, g_globalSpotLights[127].position.z, g_globalSpotLights[127].position.w);
    fxo_cb_4[893] = float4(g_globalSpotLights[127].colour.x, g_globalSpotLights[127].colour.y, g_globalSpotLights[127].colour.z, g_globalSpotLights[127].colour.w);
    fxo_cb_4[894] = float4(g_globalSpotLights[127].attenuation.x, g_globalSpotLights[127].attenuation.y, g_globalSpotLights[127].attenuation.z, g_globalSpotLights[127].attenuation.w);
    fxo_cb_4[895] = float4(g_globalSpotLights[127].orientation.x, g_globalSpotLights[127].orientation.y, g_globalSpotLights[127].orientation.z, g_globalSpotLights[127].orientation.w);

    r0.x = asuint(((uint4(groupThreadID, 0u).xxxx * (4u).xxxx) + uint4(groupThreadID, 0u).yyyy)).x;

    if (asuint((groupIndex.xxxx).x) == 0u) {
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

    uint4 fxo_tmp_ssa_s1 = asuint((float4(uint4(groupThreadID, 0u).zzzz)));
    precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z)) * (0.30963728f).xxxx);
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    uint fxo_tmp_expr_s4 = asuint(fxo_tmp_ssa_s3).z;
    uint4 fxo_tmp_ssa_s5 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4)))));
    precise float4 fxo_tmp_precise_s6 = (asfloat(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z)) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint fxo_tmp_expr_s8 = asuint(fxo_tmp_ssa_s7).z;
    precise float4 fxo_tmp_precise_s9 = (asfloat(uint4(fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8)) * (16.666668f).xxxx);
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    uint4 fxo_expr_2 = uint4(groupThreadID, 0u);
    uint4 fxo_expr_3 = asuint(fxo_expr_2.zzzz);
    bool4 fxo_expr_4 = (fxo_expr_3 >= asuint((1u).xxxx));
    float4 fxo_expr_5 = asfloat((fxo_expr_4) ? 0xffffffffu : 0u);
    uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s10).z;
    uint4 fxo_ssa_165_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_5).y, asuint(fxo_expr_5).y, asuint(fxo_expr_5).y, asuint(fxo_expr_5).y))) != 0u ? asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) : (-0.01f).xxxx));
    uint4 fxo_expr_7 = uint4(groupThreadID, 0u);
    uint4 fxo_expr_8 = (fxo_expr_7.zzzz + (1u).xxxx);
    uint4 fxo_ssa_180_0 = asuint((float4(uint4(asint(fxo_expr_8).z, asint(fxo_expr_8).z, asint(fxo_expr_8).z, asint(fxo_expr_8).z))));
    precise float4 fxo_precise_185 = (asfloat(uint4(fxo_ssa_180_0.z, fxo_ssa_180_0.z, fxo_ssa_180_0.z, fxo_ssa_180_0.z)) * (0.30963728f).xxxx);
    uint4 fxo_ssa_185_0 = asuint((fxo_precise_185));
    uint fxo_expr_9 = asuint(fxo_ssa_185_0).z;
    uint4 fxo_ssa_192_0 = asuint((exp2(asfloat(uint4(fxo_expr_9, fxo_expr_9, fxo_expr_9, fxo_expr_9)))));
    precise float4 fxo_precise_197 = (asfloat(uint4(fxo_ssa_192_0.z, fxo_ssa_192_0.z, fxo_ssa_192_0.z, fxo_ssa_192_0.z)) + (-1.0f).xxxx);
    uint4 fxo_ssa_197_0 = asuint((fxo_precise_197));
    precise float4 fxo_precise_204 = (asfloat(uint4(asuint(fxo_ssa_197_0).z, asuint(fxo_ssa_197_0).z, asuint(fxo_ssa_197_0).z, asuint(fxo_ssa_197_0).z)) * (16.666668f).xxxx);
    uint4 fxo_ssa_204_0 = asuint((fxo_precise_204));
    uint4 fxo_tmp_ssa_s27 = asuint((float4(uint4(groupID, 0u).xyxx)));
    precise float4 fxo_tmp_precise_s28 = (float4(asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW, g_clusterScreenSizeH).zwzw / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxy);
    precise float4 fxo_tmp_precise_s29 = (asfloat(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.y)) + float4(1.0f, 1.0f, 0.5f, 0.5f));
    precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.x)) + float4(0.0f, 0.0f, 1.0f, 1.0f));
    uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
    precise float4 fxo_precise_244 = (asfloat(uint4(fxo_ssa_165_0.y, fxo_ssa_165_0.y, fxo_ssa_165_0.y, fxo_ssa_165_0.y)) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
    uint4 fxo_ssa_244_0 = asuint((fxo_precise_244));
    precise float4 fxo_tmp_precise_s34 = mad(asfloat(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.x, asuint(fxo_tmp_ssa_s31).z)), fxo_tmp_precise_s28.zwzw, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxy));
    precise float4 fxo_precise_263 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(asuint(fxo_ssa_244_0).w, asuint(fxo_ssa_244_0).w, asuint(fxo_ssa_244_0).w, asuint(fxo_ssa_244_0).w)));
    uint4 fxo_ssa_263_0 = asuint((fxo_precise_263));
    precise float4 fxo_tmp_precise_s37 = (fxo_tmp_precise_s34.yyyy * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s38 = mad(fxo_tmp_precise_s34.xxxx, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s37);
    precise float4 fxo_precise_291 = mad(asfloat(uint4(asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s38);
    precise float4 fxo_precise_301 = (fxo_precise_291 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_309 = (fxo_precise_301.xyzx / fxo_precise_301.wwww);
    uint4 fxo_ssa_309_0 = asuint((fxo_precise_309));
    precise float4 fxo_precise_316 = (asfloat(uint4(asuint(fxo_ssa_309_0).y, asuint(fxo_ssa_309_0).y, asuint(fxo_ssa_309_0).y, asuint(fxo_ssa_309_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_316_0 = asuint((fxo_precise_316));
    precise float4 fxo_precise_324 = mad(asfloat(uint4(asuint(fxo_ssa_309_0).x, asuint(fxo_ssa_309_0).x, asuint(fxo_ssa_309_0).x, asuint(fxo_ssa_309_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).y, asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).z)));
    uint4 fxo_ssa_324_0 = asuint((fxo_precise_324));
    precise float4 fxo_precise_334 = mad(asfloat(uint4(asuint(fxo_ssa_309_0).z, asuint(fxo_ssa_309_0).z, asuint(fxo_ssa_309_0).z, asuint(fxo_ssa_309_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_324_0).x, asuint(fxo_ssa_324_0).y, asuint(fxo_ssa_324_0).w, asuint(fxo_ssa_324_0).x)));
    uint4 fxo_ssa_334_0 = asuint((fxo_precise_334));
    precise float4 fxo_precise_344 = (asfloat(uint4(asuint(fxo_ssa_334_0).x, asuint(fxo_ssa_334_0).y, asuint(fxo_ssa_334_0).z, asuint(fxo_ssa_334_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_344_0 = asuint((fxo_precise_344));
    precise float4 fxo_precise_352 = (asfloat(uint4(asuint(fxo_ssa_204_0).z, asuint(fxo_ssa_204_0).z, asuint(fxo_ssa_204_0).z, asuint(fxo_ssa_204_0).z)) / float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx);
    uint4 fxo_ssa_352_0 = asuint((fxo_precise_352));
    precise float4 fxo_precise_360 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(asuint(fxo_ssa_352_0).z, asuint(fxo_ssa_352_0).z, asuint(fxo_ssa_352_0).z, asuint(fxo_ssa_352_0).z)));
    uint4 fxo_ssa_360_0 = asuint((fxo_precise_360));
    precise float4 fxo_precise_370 = mad(asfloat(uint4(asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s38);
    precise float4 fxo_precise_380 = (fxo_precise_370 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_388 = (fxo_precise_380.xyzx / fxo_precise_380.wwww);
    uint4 fxo_ssa_388_0 = asuint((fxo_precise_388));
    precise float4 fxo_precise_395 = (asfloat(uint4(asuint(fxo_ssa_388_0).y, asuint(fxo_ssa_388_0).y, asuint(fxo_ssa_388_0).y, asuint(fxo_ssa_388_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]));
    precise float4 fxo_precise_403 = mad(asfloat(uint4(asuint(fxo_ssa_388_0).x, asuint(fxo_ssa_388_0).x, asuint(fxo_ssa_388_0).x, asuint(fxo_ssa_388_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]), fxo_precise_395);
    precise float4 fxo_precise_413 = mad(asfloat(uint4(asuint(fxo_ssa_388_0).z, asuint(fxo_ssa_388_0).z, asuint(fxo_ssa_388_0).z, asuint(fxo_ssa_388_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]), fxo_precise_403);
    precise float4 fxo_precise_423 = (fxo_precise_413 + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]));
    precise float4 fxo_tmp_precise_s63 = (fxo_tmp_precise_s34.wwww * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s64 = mad(fxo_tmp_precise_s34.zzzz, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s63);
    precise float4 fxo_precise_449 = mad(asfloat(uint4(asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s64);
    precise float4 fxo_precise_459 = (fxo_precise_449 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_467 = (fxo_precise_459.xyzx / fxo_precise_459.wwww);
    uint4 fxo_ssa_467_0 = asuint((fxo_precise_467));
    precise float4 fxo_precise_474 = (asfloat(uint4(asuint(fxo_ssa_467_0).y, asuint(fxo_ssa_467_0).y, asuint(fxo_ssa_467_0).y, asuint(fxo_ssa_467_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_474_0 = asuint((fxo_precise_474));
    precise float4 fxo_precise_482 = mad(asfloat(uint4(asuint(fxo_ssa_467_0).x, asuint(fxo_ssa_467_0).x, asuint(fxo_ssa_467_0).x, asuint(fxo_ssa_467_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_474_0).x, asuint(fxo_ssa_474_0).y, asuint(fxo_ssa_474_0).x, asuint(fxo_ssa_474_0).z)));
    uint4 fxo_ssa_482_0 = asuint((fxo_precise_482));
    precise float4 fxo_precise_492 = mad(asfloat(uint4(asuint(fxo_ssa_467_0).z, asuint(fxo_ssa_467_0).z, asuint(fxo_ssa_467_0).z, asuint(fxo_ssa_467_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_482_0).x, asuint(fxo_ssa_482_0).y, asuint(fxo_ssa_482_0).w, asuint(fxo_ssa_482_0).x)));
    uint4 fxo_ssa_492_0 = asuint((fxo_precise_492));
    precise float4 fxo_precise_502 = (asfloat(uint4(asuint(fxo_ssa_492_0).x, asuint(fxo_ssa_492_0).y, asuint(fxo_ssa_492_0).z, asuint(fxo_ssa_492_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_502_0 = asuint((fxo_precise_502));
    precise float4 fxo_precise_510 = mad(asfloat(uint4(asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s64);
    precise float4 fxo_precise_520 = (fxo_precise_510 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_528 = (fxo_precise_520.xyzx / fxo_precise_520.wwww);
    uint4 fxo_ssa_528_0 = asuint((fxo_precise_528));
    precise float4 fxo_precise_535 = (asfloat(uint4(asuint(fxo_ssa_528_0).y, asuint(fxo_ssa_528_0).y, asuint(fxo_ssa_528_0).y, asuint(fxo_ssa_528_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_535_0 = asuint((fxo_precise_535));
    precise float4 fxo_precise_543 = mad(asfloat(uint4(asuint(fxo_ssa_528_0).x, asuint(fxo_ssa_528_0).x, asuint(fxo_ssa_528_0).x, asuint(fxo_ssa_528_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_535_0).x, asuint(fxo_ssa_535_0).y, asuint(fxo_ssa_535_0).x, asuint(fxo_ssa_535_0).z)));
    uint4 fxo_ssa_543_0 = asuint((fxo_precise_543));
    precise float4 fxo_precise_553 = mad(asfloat(uint4(asuint(fxo_ssa_528_0).z, asuint(fxo_ssa_528_0).z, asuint(fxo_ssa_528_0).z, asuint(fxo_ssa_528_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_543_0).x, asuint(fxo_ssa_543_0).y, asuint(fxo_ssa_543_0).w, asuint(fxo_ssa_543_0).x)));
    uint4 fxo_ssa_553_0 = asuint((fxo_precise_553));
    precise float4 fxo_precise_563 = (asfloat(uint4(asuint(fxo_ssa_553_0).x, asuint(fxo_ssa_553_0).y, asuint(fxo_ssa_553_0).z, asuint(fxo_ssa_553_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_563_0 = asuint((fxo_precise_563));
    precise float4 fxo_tmp_precise_s89 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s31).w, fxo_tmp_ssa_s27.y, asuint(fxo_tmp_ssa_s31).w, asuint(fxo_tmp_ssa_s31).w)), fxo_tmp_precise_s28.zwzz, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
    uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
    precise float4 fxo_tmp_precise_s91 = (asfloat(uint4(asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).y)) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s92 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).x)), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s91);
    precise float4 fxo_precise_600 = mad(asfloat(uint4(asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s92);
    precise float4 fxo_precise_610 = (fxo_precise_600 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_618 = (fxo_precise_610.xyzx / fxo_precise_610.wwww);
    uint4 fxo_ssa_618_0 = asuint((fxo_precise_618));
    precise float4 fxo_precise_625 = (asfloat(uint4(asuint(fxo_ssa_618_0).y, asuint(fxo_ssa_618_0).y, asuint(fxo_ssa_618_0).y, asuint(fxo_ssa_618_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_625_0 = asuint((fxo_precise_625));
    precise float4 fxo_precise_633 = mad(asfloat(uint4(asuint(fxo_ssa_618_0).x, asuint(fxo_ssa_618_0).x, asuint(fxo_ssa_618_0).x, asuint(fxo_ssa_618_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_625_0).x, asuint(fxo_ssa_625_0).y, asuint(fxo_ssa_625_0).x, asuint(fxo_ssa_625_0).z)));
    uint4 fxo_ssa_633_0 = asuint((fxo_precise_633));
    precise float4 fxo_precise_643 = mad(asfloat(uint4(asuint(fxo_ssa_618_0).z, asuint(fxo_ssa_618_0).z, asuint(fxo_ssa_618_0).z, asuint(fxo_ssa_618_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_633_0).x, asuint(fxo_ssa_633_0).y, asuint(fxo_ssa_633_0).w, asuint(fxo_ssa_633_0).x)));
    uint4 fxo_ssa_643_0 = asuint((fxo_precise_643));
    precise float4 fxo_precise_653 = (asfloat(uint4(asuint(fxo_ssa_643_0).x, asuint(fxo_ssa_643_0).y, asuint(fxo_ssa_643_0).z, asuint(fxo_ssa_643_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_653_0 = asuint((fxo_precise_653));
    precise float4 fxo_precise_661 = mad(asfloat(uint4(asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s92);
    precise float4 fxo_precise_671 = (fxo_precise_661 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_679 = (fxo_precise_671.xyzx / fxo_precise_671.wwww);
    uint4 fxo_ssa_679_0 = asuint((fxo_precise_679));
    precise float4 fxo_precise_686 = (asfloat(uint4(asuint(fxo_ssa_679_0).y, asuint(fxo_ssa_679_0).y, asuint(fxo_ssa_679_0).y, asuint(fxo_ssa_679_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]));
    precise float4 fxo_precise_694 = mad(asfloat(uint4(asuint(fxo_ssa_679_0).x, asuint(fxo_ssa_679_0).x, asuint(fxo_ssa_679_0).x, asuint(fxo_ssa_679_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]), fxo_precise_686);
    precise float4 fxo_precise_704 = mad(asfloat(uint4(asuint(fxo_ssa_679_0).z, asuint(fxo_ssa_679_0).z, asuint(fxo_ssa_679_0).z, asuint(fxo_ssa_679_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]), fxo_precise_694);
    precise float4 fxo_precise_714 = (fxo_precise_704 + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]));
    precise float4 fxo_tmp_precise_s113 = mad(fxo_tmp_precise_s29, fxo_tmp_precise_s28, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxy));
    precise float4 fxo_tmp_precise_s114 = (fxo_tmp_precise_s113.yyyy * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s115 = mad(fxo_tmp_precise_s113.xxxx, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s114);
    precise float4 fxo_precise_751 = mad(asfloat(uint4(asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s115);
    precise float4 fxo_precise_761 = (fxo_precise_751 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_769 = (fxo_precise_761.xyzx / fxo_precise_761.wwww);
    uint4 fxo_ssa_769_0 = asuint((fxo_precise_769));
    precise float4 fxo_precise_776 = (asfloat(uint4(asuint(fxo_ssa_769_0).y, asuint(fxo_ssa_769_0).y, asuint(fxo_ssa_769_0).y, asuint(fxo_ssa_769_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_776_0 = asuint((fxo_precise_776));
    precise float4 fxo_precise_784 = mad(asfloat(uint4(asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_776_0).x, asuint(fxo_ssa_776_0).y, asuint(fxo_ssa_776_0).x, asuint(fxo_ssa_776_0).z)));
    uint4 fxo_ssa_784_0 = asuint((fxo_precise_784));
    precise float4 fxo_precise_794 = mad(asfloat(uint4(asuint(fxo_ssa_769_0).z, asuint(fxo_ssa_769_0).z, asuint(fxo_ssa_769_0).z, asuint(fxo_ssa_769_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_784_0).x, asuint(fxo_ssa_784_0).y, asuint(fxo_ssa_784_0).w, asuint(fxo_ssa_784_0).x)));
    uint4 fxo_ssa_794_0 = asuint((fxo_precise_794));
    precise float4 fxo_precise_804 = (asfloat(uint4(asuint(fxo_ssa_794_0).x, asuint(fxo_ssa_794_0).y, asuint(fxo_ssa_794_0).z, asuint(fxo_ssa_794_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_804_0 = asuint((fxo_precise_804));
    precise float4 fxo_precise_812 = mad(asfloat(uint4(asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s115);
    precise float4 fxo_precise_822 = (fxo_precise_812 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_830 = (fxo_precise_822.xyzx / fxo_precise_822.wwww);
    uint4 fxo_ssa_830_0 = asuint((fxo_precise_830));
    precise float4 fxo_precise_837 = (asfloat(uint4(asuint(fxo_ssa_830_0).y, asuint(fxo_ssa_830_0).y, asuint(fxo_ssa_830_0).y, asuint(fxo_ssa_830_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_837_0 = asuint((fxo_precise_837));
    precise float4 fxo_precise_845 = mad(asfloat(uint4(asuint(fxo_ssa_830_0).x, asuint(fxo_ssa_830_0).x, asuint(fxo_ssa_830_0).x, asuint(fxo_ssa_830_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_837_0).x, asuint(fxo_ssa_837_0).y, asuint(fxo_ssa_837_0).x, asuint(fxo_ssa_837_0).z)));
    uint4 fxo_ssa_845_0 = asuint((fxo_precise_845));
    precise float4 fxo_precise_855 = mad(asfloat(uint4(asuint(fxo_ssa_830_0).z, asuint(fxo_ssa_830_0).z, asuint(fxo_ssa_830_0).z, asuint(fxo_ssa_830_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_845_0).x, asuint(fxo_ssa_845_0).y, asuint(fxo_ssa_845_0).w, asuint(fxo_ssa_845_0).x)));
    uint4 fxo_ssa_855_0 = asuint((fxo_precise_855));
    precise float4 fxo_precise_865 = (asfloat(uint4(asuint(fxo_ssa_855_0).x, asuint(fxo_ssa_855_0).y, asuint(fxo_ssa_855_0).z, asuint(fxo_ssa_855_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_865_0 = asuint((fxo_precise_865));
    precise float4 fxo_tmp_precise_s140 = (fxo_tmp_precise_s113.wwww * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
    precise float4 fxo_tmp_precise_s141 = mad(fxo_tmp_precise_s113.zzzz, float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), fxo_tmp_precise_s140);
    precise float4 fxo_precise_891 = mad(asfloat(uint4(asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w, asuint(fxo_ssa_263_0).w)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s141);
    precise float4 fxo_precise_901 = (fxo_precise_891 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_909 = (fxo_precise_901.xyzx / fxo_precise_901.wwww);
    uint4 fxo_ssa_909_0 = asuint((fxo_precise_909));
    precise float4 fxo_precise_916 = (asfloat(uint4(asuint(fxo_ssa_909_0).y, asuint(fxo_ssa_909_0).y, asuint(fxo_ssa_909_0).y, asuint(fxo_ssa_909_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_916_0 = asuint((fxo_precise_916));
    precise float4 fxo_precise_924 = mad(asfloat(uint4(asuint(fxo_ssa_909_0).x, asuint(fxo_ssa_909_0).x, asuint(fxo_ssa_909_0).x, asuint(fxo_ssa_909_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_916_0).x, asuint(fxo_ssa_916_0).y, asuint(fxo_ssa_916_0).x, asuint(fxo_ssa_916_0).z)));
    uint4 fxo_ssa_924_0 = asuint((fxo_precise_924));
    precise float4 fxo_precise_934 = mad(asfloat(uint4(asuint(fxo_ssa_909_0).z, asuint(fxo_ssa_909_0).z, asuint(fxo_ssa_909_0).z, asuint(fxo_ssa_909_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_924_0).x, asuint(fxo_ssa_924_0).y, asuint(fxo_ssa_924_0).w, asuint(fxo_ssa_924_0).x)));
    uint4 fxo_ssa_934_0 = asuint((fxo_precise_934));
    precise float4 fxo_precise_944 = (asfloat(uint4(asuint(fxo_ssa_934_0).x, asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).z, asuint(fxo_ssa_934_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_944_0 = asuint((fxo_precise_944));
    precise float4 fxo_precise_952 = mad(asfloat(uint4(asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z, asuint(fxo_ssa_360_0).z)), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), fxo_tmp_precise_s141);
    precise float4 fxo_precise_962 = (fxo_precise_952 + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
    precise float4 fxo_precise_970 = (fxo_precise_962.xyzx / fxo_precise_962.wwww);
    uint4 fxo_ssa_970_0 = asuint((fxo_precise_970));
    precise float4 fxo_precise_977 = (asfloat(uint4(asuint(fxo_ssa_970_0).y, asuint(fxo_ssa_970_0).y, asuint(fxo_ssa_970_0).y, asuint(fxo_ssa_970_0).y)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_977_0 = asuint((fxo_precise_977));
    precise float4 fxo_precise_985 = mad(asfloat(uint4(asuint(fxo_ssa_970_0).x, asuint(fxo_ssa_970_0).x, asuint(fxo_ssa_970_0).x, asuint(fxo_ssa_970_0).x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_977_0).x, asuint(fxo_ssa_977_0).y, asuint(fxo_ssa_977_0).x, asuint(fxo_ssa_977_0).z)));
    uint4 fxo_ssa_985_0 = asuint((fxo_precise_985));
    precise float4 fxo_precise_995 = mad(asfloat(uint4(asuint(fxo_ssa_970_0).z, asuint(fxo_ssa_970_0).z, asuint(fxo_ssa_970_0).z, asuint(fxo_ssa_970_0).z)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_985_0).x, asuint(fxo_ssa_985_0).y, asuint(fxo_ssa_985_0).w, asuint(fxo_ssa_985_0).x)));
    uint4 fxo_ssa_995_0 = asuint((fxo_precise_995));
    precise float4 fxo_precise_1005 = (asfloat(uint4(asuint(fxo_ssa_995_0).x, asuint(fxo_ssa_995_0).y, asuint(fxo_ssa_995_0).z, asuint(fxo_ssa_995_0).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_ssa_1005_0 = asuint((fxo_precise_1005));
    uint4 fxo_ssa_1013_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_344_0).x, asuint(fxo_ssa_344_0).x, asuint(fxo_ssa_344_0).x, asuint(fxo_ssa_344_0).y)), float4(0.0f, 0.0f, -9999.0f, -9999.0f))));
    uint4 fxo_ssa_1023_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_344_0).x, asuint(fxo_ssa_344_0).y, asuint(fxo_ssa_344_0).x, asuint(fxo_ssa_344_0).x)), float4(9999.0f, 9999.0f, 0.0f, 0.0f))));
    uint4 fxo_ssa_1033_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_204_0).z, asuint(fxo_ssa_204_0).z, asuint(fxo_ssa_204_0).z, asuint(fxo_ssa_204_0).z)), asfloat(uint4(asuint(fxo_ssa_344_0).z, asuint(fxo_ssa_344_0).z, asuint(fxo_ssa_344_0).z, asuint(fxo_ssa_344_0).z)))));
    uint4 fxo_ssa_1040_0 = asuint((min(asfloat(uint4(fxo_ssa_165_0.y, fxo_ssa_165_0.y, fxo_ssa_165_0.y, fxo_ssa_165_0.y)), asfloat(uint4(asuint(fxo_ssa_344_0).z, asuint(fxo_ssa_344_0).z, asuint(fxo_ssa_344_0).z, asuint(fxo_ssa_344_0).z)))));
    uint4 fxo_ssa_1047_0 = asuint((max(asfloat(uint4(fxo_ssa_1013_0.z, fxo_ssa_1013_0.z, fxo_ssa_1013_0.z, fxo_ssa_1013_0.w)), asfloat(uint4(asuint(fxo_ssa_502_0).x, asuint(fxo_ssa_502_0).x, asuint(fxo_ssa_502_0).x, asuint(fxo_ssa_502_0).y)))));
    uint4 fxo_ssa_1054_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_502_0).x, asuint(fxo_ssa_502_0).y, asuint(fxo_ssa_502_0).x, asuint(fxo_ssa_502_0).x)), asfloat(uint4(fxo_ssa_1023_0.x, fxo_ssa_1023_0.y, fxo_ssa_1023_0.x, fxo_ssa_1023_0.x)))));
    uint4 fxo_ssa_1061_0 = asuint((max(asfloat(uint4(fxo_ssa_1033_0.z, fxo_ssa_1033_0.z, fxo_ssa_1033_0.z, fxo_ssa_1033_0.z)), asfloat(uint4(asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z)))));
    uint4 fxo_ssa_1068_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z)), asfloat(uint4(fxo_ssa_1040_0.y, fxo_ssa_1040_0.y, fxo_ssa_1040_0.y, fxo_ssa_1040_0.y)))));
    uint4 fxo_ssa_1075_0 = asuint((max(asfloat(uint4(fxo_ssa_1047_0.z, fxo_ssa_1047_0.z, fxo_ssa_1047_0.z, fxo_ssa_1047_0.w)), asfloat(uint4(asuint(fxo_ssa_653_0).x, asuint(fxo_ssa_653_0).x, asuint(fxo_ssa_653_0).x, asuint(fxo_ssa_653_0).y)))));
    uint4 fxo_ssa_1082_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_653_0).x, asuint(fxo_ssa_653_0).y, asuint(fxo_ssa_653_0).x, asuint(fxo_ssa_653_0).x)), asfloat(uint4(fxo_ssa_1054_0.x, fxo_ssa_1054_0.y, fxo_ssa_1054_0.x, fxo_ssa_1054_0.x)))));
    uint4 fxo_ssa_1089_0 = asuint((max(asfloat(uint4(fxo_ssa_1061_0.z, fxo_ssa_1061_0.z, fxo_ssa_1061_0.z, fxo_ssa_1061_0.z)), asfloat(uint4(asuint(fxo_ssa_653_0).z, asuint(fxo_ssa_653_0).z, asuint(fxo_ssa_653_0).z, asuint(fxo_ssa_653_0).z)))));
    uint4 fxo_ssa_1096_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_653_0).z, asuint(fxo_ssa_653_0).z, asuint(fxo_ssa_653_0).z, asuint(fxo_ssa_653_0).z)), asfloat(uint4(fxo_ssa_1068_0.y, fxo_ssa_1068_0.y, fxo_ssa_1068_0.y, fxo_ssa_1068_0.y)))));
    uint4 fxo_ssa_1103_0 = asuint((max(asfloat(uint4(fxo_ssa_1075_0.z, fxo_ssa_1075_0.z, fxo_ssa_1075_0.z, fxo_ssa_1075_0.w)), asfloat(uint4(asuint(fxo_ssa_804_0).x, asuint(fxo_ssa_804_0).x, asuint(fxo_ssa_804_0).x, asuint(fxo_ssa_804_0).y)))));
    uint4 fxo_ssa_1110_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_804_0).x, asuint(fxo_ssa_804_0).y, asuint(fxo_ssa_804_0).x, asuint(fxo_ssa_804_0).x)), asfloat(uint4(fxo_ssa_1082_0.x, fxo_ssa_1082_0.y, fxo_ssa_1082_0.x, fxo_ssa_1082_0.x)))));
    uint4 fxo_ssa_1117_0 = asuint((max(asfloat(uint4(fxo_ssa_1089_0.z, fxo_ssa_1089_0.z, fxo_ssa_1089_0.z, fxo_ssa_1089_0.z)), asfloat(uint4(asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).z)))));
    uint4 fxo_ssa_1124_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).z)), asfloat(uint4(fxo_ssa_1096_0.y, fxo_ssa_1096_0.y, fxo_ssa_1096_0.y, fxo_ssa_1096_0.y)))));
    uint4 fxo_ssa_1131_0 = asuint((max(asfloat(uint4(fxo_ssa_1103_0.z, fxo_ssa_1103_0.z, fxo_ssa_1103_0.z, fxo_ssa_1103_0.w)), fxo_precise_423.xxxy)));
    uint4 fxo_ssa_1138_0 = asuint((min(fxo_precise_423.xyxx, asfloat(uint4(fxo_ssa_1110_0.x, fxo_ssa_1110_0.y, fxo_ssa_1110_0.x, fxo_ssa_1110_0.x)))));
    uint4 fxo_ssa_1145_0 = asuint((max(asfloat(uint4(fxo_ssa_1117_0.z, fxo_ssa_1117_0.z, fxo_ssa_1117_0.z, fxo_ssa_1117_0.z)), fxo_precise_423.zzzz)));
    uint4 fxo_ssa_1152_0 = asuint((min(fxo_precise_423.zzzz, asfloat(uint4(fxo_ssa_1124_0.y, fxo_ssa_1124_0.y, fxo_ssa_1124_0.y, fxo_ssa_1124_0.y)))));
    uint4 fxo_ssa_1159_0 = asuint((max(asfloat(uint4(fxo_ssa_1131_0.z, fxo_ssa_1131_0.z, fxo_ssa_1131_0.z, fxo_ssa_1131_0.w)), asfloat(uint4(asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).y)))));
    uint4 fxo_ssa_1166_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x)), asfloat(uint4(fxo_ssa_1138_0.x, fxo_ssa_1138_0.y, fxo_ssa_1138_0.x, fxo_ssa_1138_0.x)))));
    uint4 fxo_ssa_1173_0 = asuint((max(asfloat(uint4(fxo_ssa_1145_0.z, fxo_ssa_1145_0.z, fxo_ssa_1145_0.z, fxo_ssa_1145_0.z)), asfloat(uint4(asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z)))));
    uint4 fxo_ssa_1180_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).z)), asfloat(uint4(fxo_ssa_1152_0.y, fxo_ssa_1152_0.y, fxo_ssa_1152_0.y, fxo_ssa_1152_0.y)))));
    uint4 fxo_ssa_1187_0 = asuint((max(asfloat(uint4(fxo_ssa_1159_0.z, fxo_ssa_1159_0.z, fxo_ssa_1159_0.z, fxo_ssa_1159_0.w)), fxo_precise_714.xxxy)));
    uint4 fxo_ssa_1194_0 = asuint((min(fxo_precise_714.xyxx, asfloat(uint4(fxo_ssa_1166_0.x, fxo_ssa_1166_0.y, fxo_ssa_1166_0.x, fxo_ssa_1166_0.x)))));
    uint4 fxo_ssa_1201_0 = asuint((max(asfloat(uint4(fxo_ssa_1173_0.z, fxo_ssa_1173_0.z, fxo_ssa_1173_0.z, fxo_ssa_1173_0.z)), fxo_precise_714.zzzz)));
    uint4 fxo_ssa_1208_0 = asuint((min(fxo_precise_714.zzzz, asfloat(uint4(fxo_ssa_1180_0.y, fxo_ssa_1180_0.y, fxo_ssa_1180_0.y, fxo_ssa_1180_0.y)))));
    uint4 fxo_ssa_1215_0 = asuint((max(asfloat(uint4(fxo_ssa_1187_0.z, fxo_ssa_1187_0.w, fxo_ssa_1187_0.z, fxo_ssa_1187_0.z)), asfloat(uint4(asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).y, asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).x)))));
    uint4 fxo_ssa_1222_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).y, asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).x)), asfloat(uint4(fxo_ssa_1194_0.x, fxo_ssa_1194_0.y, fxo_ssa_1194_0.x, fxo_ssa_1194_0.x)))));
    uint4 fxo_ssa_1229_0 = asuint((max(asfloat(uint4(fxo_ssa_1201_0.z, fxo_ssa_1201_0.z, fxo_ssa_1201_0.z, fxo_ssa_1201_0.z)), asfloat(uint4(asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z)))));
    uint4 fxo_ssa_1236_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).z)), asfloat(uint4(fxo_ssa_1208_0.y, fxo_ssa_1208_0.y, fxo_ssa_1208_0.y, fxo_ssa_1208_0.y)))));
    precise float4 fxo_precise_1243 = ((-asfloat(uint4(asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).z))) + fxo_precise_423.xxyz);
    uint4 fxo_ssa_1243_0 = asuint((fxo_precise_1243));
    uint4 fxo_expr_10 = asuint(fxo_ssa_1243_0);
    uint4 fxo_expr_11 = uint4(fxo_expr_10.y, fxo_expr_10.z, fxo_expr_10.w, fxo_expr_10.y);
    precise float4 fxo_precise_1258 = (fxo_precise_423 + (-fxo_precise_714));
    float4 fxo_expr_12 = asfloat(fxo_expr_11);
    float4 fxo_expr_13 = dot(fxo_expr_12.xyz, fxo_expr_12.xyz).xxxx;
    uint4 fxo_ssa_1273_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_13).y, asuint(fxo_expr_13).y, asuint(dot(fxo_precise_1258.xyzw, fxo_precise_1258.xyzw).xxxx).z, asuint(fxo_expr_13).y)))));
    uint4 fxo_ssa_1278_0 = asuint((max(asfloat(uint4(fxo_ssa_1273_0.z, fxo_ssa_1273_0.z, fxo_ssa_1273_0.z, fxo_ssa_1273_0.z)), asfloat(uint4(fxo_ssa_1273_0.y, fxo_ssa_1273_0.y, fxo_ssa_1273_0.y, fxo_ssa_1273_0.y)))));
    precise float4 fxo_tmp_precise_s207 = (float4(asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW, g_clusterScreenSizeH).zzzw + float4(asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW, g_clusterScreenSizeH).zzzw);
    uint4 fxo_tmp_ssa_s208 = asuint((fxo_tmp_precise_s207));
    uint4 fxo_tmp_ssa_s209 = asuint(((1.0f / asfloat(uint4(asuint(fxo_tmp_ssa_s208).z, asuint(fxo_tmp_ssa_s208).z, asuint(fxo_tmp_ssa_s208).z, asuint(fxo_tmp_ssa_s208).w)))));
    precise float4 fxo_tmp_precise_s210 = (asfloat(uint4(fxo_tmp_ssa_s209.z, fxo_tmp_ssa_s209.z, fxo_tmp_ssa_s209.z, fxo_tmp_ssa_s209.w)) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy);
    uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
    precise float4 fxo_tmp_precise_s212 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy, asfloat(uint4(fxo_tmp_ssa_s209.z, fxo_tmp_ssa_s209.z, fxo_tmp_ssa_s209.z, fxo_tmp_ssa_s209.w)), (-asfloat(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.y))));
    uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
    uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s211).z;
    precise float4 fxo_tmp_precise_s215 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]).xxxx);
    uint4 fxo_tmp_ssa_s216 = asuint((fxo_tmp_precise_s215));
    uint fxo_tmp_expr_s217 = asuint(fxo_tmp_ssa_s211).w;
    precise float4 fxo_tmp_precise_s218 = (asfloat(uint4(fxo_tmp_expr_s217, fxo_tmp_expr_s217, fxo_tmp_expr_s217, fxo_tmp_expr_s217)) * (-float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]).yyyy));
    uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
    precise float4 fxo_tmp_precise_s220 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s216).y, asuint(fxo_tmp_ssa_s213).z, asuint(fxo_tmp_ssa_s219).x, asuint(fxo_tmp_ssa_s213).w))) + float4(0.0f, 1.0f, 0.0f, 1.0f));
    float4 fxo_tmp_expr_s221 = fxo_tmp_precise_s220.xyxx;
    float4 fxo_tmp_expr_s222 = dot(fxo_tmp_expr_s221.xy, fxo_tmp_expr_s221.xy).xxxx;
    uint4 fxo_tmp_ssa_s223 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s222).z, asuint(fxo_tmp_expr_s222).z, asuint(fxo_tmp_expr_s222).z, asuint(fxo_tmp_expr_s222).z)))));
    uint4 fxo_tmp_ssa_s224 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s223.z, fxo_tmp_ssa_s223.z, fxo_tmp_ssa_s223.z, fxo_tmp_ssa_s223.z)))));
    precise float4 fxo_tmp_precise_s225 = (asfloat(uint4(fxo_tmp_ssa_s224.z, fxo_tmp_ssa_s224.z, fxo_tmp_ssa_s224.z, fxo_tmp_ssa_s224.z)) * fxo_tmp_precise_s220.xxxy);
    uint4 fxo_tmp_ssa_s226 = asuint((fxo_tmp_precise_s225));
    uint4 fxo_tmp_expr_s227 = asuint(fxo_tmp_ssa_s216);
    uint4 fxo_tmp_expr_s228 = uint4(fxo_tmp_expr_s227.y, asuint(fxo_tmp_ssa_s213).z, fxo_tmp_expr_s227.y, fxo_tmp_expr_s227.y);
    float4 fxo_tmp_expr_s229 = asfloat(fxo_tmp_expr_s228);
    float4 fxo_tmp_expr_s230 = dot(fxo_tmp_expr_s229.xy, fxo_tmp_expr_s229.xy).xxxx;
    uint4 fxo_tmp_ssa_s231 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s230).x, asuint(fxo_tmp_expr_s230).x, asuint(fxo_tmp_expr_s230).x, asuint(fxo_tmp_expr_s230).x)))));
    uint4 fxo_tmp_ssa_s232 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s231.x, fxo_tmp_ssa_s231.x, fxo_tmp_ssa_s231.x, fxo_tmp_ssa_s231.x)))));
    precise float4 fxo_tmp_precise_s233 = (asfloat(uint4(fxo_tmp_ssa_s232.x, fxo_tmp_ssa_s232.x, fxo_tmp_ssa_s232.x, fxo_tmp_ssa_s232.x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s216).y, asuint(fxo_tmp_ssa_s213).z, asuint(fxo_tmp_ssa_s216).y, asuint(fxo_tmp_ssa_s216).y)));
    uint4 fxo_tmp_ssa_s234 = asuint((fxo_tmp_precise_s233));
    uint4 fxo_expr_22 = asuint(fxo_tmp_precise_s220);
    uint4 fxo_expr_23 = uint4(fxo_expr_22.z, fxo_expr_22.w, fxo_expr_22.z, fxo_expr_22.z);
    float4 fxo_expr_24 = asfloat(fxo_expr_23);
    float4 fxo_expr_25 = dot(fxo_expr_24.xy, fxo_expr_24.xy).xxxx;
    uint4 fxo_ssa_1401_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w)))));
    uint4 fxo_ssa_1406_0 = asuint(((1.0f / asfloat(uint4(fxo_ssa_1401_0.w, fxo_ssa_1401_0.w, fxo_ssa_1401_0.w, fxo_ssa_1401_0.w)))));
    uint4 fxo_expr_26 = asuint(fxo_tmp_precise_s220);
    precise float4 fxo_precise_1411 = (asfloat(uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.w)) * asfloat(uint4(fxo_ssa_1406_0.w, fxo_ssa_1406_0.w, fxo_ssa_1406_0.w, fxo_ssa_1406_0.w)));
    uint4 fxo_ssa_1411_0 = asuint((fxo_precise_1411));
    uint4 fxo_tmp_expr_s243 = asuint(fxo_tmp_ssa_s219);
    uint4 fxo_tmp_expr_s244 = uint4(fxo_tmp_expr_s243.x, asuint(fxo_tmp_ssa_s213).w, fxo_tmp_expr_s243.x, fxo_tmp_expr_s243.x);
    float4 fxo_tmp_expr_s245 = asfloat(fxo_tmp_expr_s244);
    float4 fxo_tmp_expr_s246 = dot(fxo_tmp_expr_s245.xy, fxo_tmp_expr_s245.xy).xxxx;
    uint4 fxo_tmp_ssa_s247 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s246).w, asuint(fxo_tmp_expr_s246).w, asuint(fxo_tmp_expr_s246).w, asuint(fxo_tmp_expr_s246).w)))));
    uint4 fxo_tmp_ssa_s248 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s247.w, fxo_tmp_ssa_s247.w, fxo_tmp_ssa_s247.w, fxo_tmp_ssa_s247.w)))));
    precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(fxo_tmp_ssa_s248.w, fxo_tmp_ssa_s248.w, fxo_tmp_ssa_s248.w, fxo_tmp_ssa_s248.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s219).x, asuint(fxo_tmp_ssa_s213).w, asuint(fxo_tmp_ssa_s219).x, asuint(fxo_tmp_ssa_s219).x)));
    uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
    precise float4 fxo_precise_1442 = ((-asfloat(uint4(asuint(fxo_ssa_344_0).x, asuint(fxo_ssa_344_0).y, asuint(fxo_ssa_344_0).z, asuint(fxo_ssa_344_0).x))) + fxo_precise_423.xyzx);
    uint4 fxo_ssa_1442_0 = asuint((fxo_precise_1442));
    uint4 fxo_expr_31 = asuint(fxo_ssa_1442_0);
    uint4 fxo_expr_32 = uint4(fxo_expr_31.x, fxo_expr_31.y, fxo_expr_31.z, fxo_expr_31.x);
    float4 fxo_expr_33 = asfloat(fxo_expr_32);
    float4 fxo_expr_34 = dot(fxo_expr_33.xyz, fxo_expr_33.xyz).xxxx;
    uint4 fxo_ssa_1457_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_34).w, asuint(fxo_expr_34).w, asuint(fxo_expr_34).w, asuint(fxo_expr_34).w)))));
    precise float4 fxo_precise_1462 = (asfloat(uint4(fxo_ssa_1457_0.w, fxo_ssa_1457_0.w, fxo_ssa_1457_0.w, fxo_ssa_1457_0.w)) * asfloat(uint4(asuint(fxo_ssa_1442_0).x, asuint(fxo_ssa_1442_0).y, asuint(fxo_ssa_1442_0).z, asuint(fxo_ssa_1442_0).x)));
    uint4 fxo_ssa_1462_0 = asuint((fxo_precise_1462));
    precise float4 fxo_precise_1469 = ((-asfloat(uint4(asuint(fxo_ssa_502_0).x, asuint(fxo_ssa_502_0).y, asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).x))) + asfloat(uint4(asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).z, asuint(fxo_ssa_563_0).x)));
    uint4 fxo_ssa_1469_0 = asuint((fxo_precise_1469));
    uint4 fxo_expr_35 = asuint(fxo_ssa_1469_0);
    uint4 fxo_expr_36 = uint4(fxo_expr_35.x, fxo_expr_35.y, fxo_expr_35.z, fxo_expr_35.x);
    float4 fxo_expr_37 = asfloat(fxo_expr_36);
    float4 fxo_expr_38 = dot(fxo_expr_37.xyz, fxo_expr_37.xyz).xxxx;
    uint4 fxo_ssa_1484_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_38).w, asuint(fxo_expr_38).w, asuint(fxo_expr_38).w, asuint(fxo_expr_38).w)))));
    precise float4 fxo_precise_1489 = (asfloat(uint4(fxo_ssa_1484_0.w, fxo_ssa_1484_0.w, fxo_ssa_1484_0.w, fxo_ssa_1484_0.w)) * asfloat(uint4(asuint(fxo_ssa_1469_0).x, asuint(fxo_ssa_1469_0).y, asuint(fxo_ssa_1469_0).z, asuint(fxo_ssa_1469_0).x)));
    uint4 fxo_ssa_1489_0 = asuint((fxo_precise_1489));
    precise float4 fxo_precise_1496 = ((-asfloat(uint4(asuint(fxo_ssa_653_0).x, asuint(fxo_ssa_653_0).y, asuint(fxo_ssa_653_0).z, asuint(fxo_ssa_653_0).x))) + fxo_precise_714.xyzx);
    uint4 fxo_ssa_1496_0 = asuint((fxo_precise_1496));
    uint4 fxo_expr_39 = asuint(fxo_ssa_1496_0);
    uint4 fxo_expr_40 = uint4(fxo_expr_39.x, fxo_expr_39.y, fxo_expr_39.z, fxo_expr_39.x);
    float4 fxo_expr_41 = asfloat(fxo_expr_40);
    float4 fxo_expr_42 = dot(fxo_expr_41.xyz, fxo_expr_41.xyz).xxxx;
    uint4 fxo_ssa_1511_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_42).w, asuint(fxo_expr_42).w, asuint(fxo_expr_42).w, asuint(fxo_expr_42).w)))));
    precise float4 fxo_precise_1516 = (asfloat(uint4(fxo_ssa_1511_0.w, fxo_ssa_1511_0.w, fxo_ssa_1511_0.w, fxo_ssa_1511_0.w)) * asfloat(uint4(asuint(fxo_ssa_1496_0).x, asuint(fxo_ssa_1496_0).y, asuint(fxo_ssa_1496_0).z, asuint(fxo_ssa_1496_0).x)));
    uint4 fxo_ssa_1516_0 = asuint((fxo_precise_1516));
    precise float4 fxo_precise_1523 = ((-asfloat(uint4(asuint(fxo_ssa_804_0).x, asuint(fxo_ssa_804_0).y, asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).x))) + asfloat(uint4(asuint(fxo_ssa_865_0).x, asuint(fxo_ssa_865_0).y, asuint(fxo_ssa_865_0).z, asuint(fxo_ssa_865_0).x)));
    uint4 fxo_ssa_1523_0 = asuint((fxo_precise_1523));
    uint4 fxo_expr_43 = asuint(fxo_ssa_1523_0);
    uint4 fxo_expr_44 = uint4(fxo_expr_43.x, fxo_expr_43.y, fxo_expr_43.z, fxo_expr_43.x);
    float4 fxo_expr_45 = asfloat(fxo_expr_44);
    float4 fxo_expr_46 = dot(fxo_expr_45.xyz, fxo_expr_45.xyz).xxxx;
    uint4 fxo_ssa_1538_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_46).w, asuint(fxo_expr_46).w, asuint(fxo_expr_46).w, asuint(fxo_expr_46).w)))));
    precise float4 fxo_precise_1543 = (asfloat(uint4(fxo_ssa_1538_0.w, fxo_ssa_1538_0.w, fxo_ssa_1538_0.w, fxo_ssa_1538_0.w)) * asfloat(uint4(asuint(fxo_ssa_1523_0).x, asuint(fxo_ssa_1523_0).y, asuint(fxo_ssa_1523_0).z, asuint(fxo_ssa_1523_0).x)));
    uint4 fxo_ssa_1543_0 = asuint((fxo_precise_1543));
    precise float4 fxo_precise_1550 = ((-asfloat(uint4(asuint(fxo_ssa_944_0).x, asuint(fxo_ssa_944_0).y, asuint(fxo_ssa_944_0).z, asuint(fxo_ssa_944_0).x))) + asfloat(uint4(asuint(fxo_ssa_1005_0).x, asuint(fxo_ssa_1005_0).y, asuint(fxo_ssa_1005_0).z, asuint(fxo_ssa_1005_0).x)));
    uint4 fxo_ssa_1550_0 = asuint((fxo_precise_1550));
    uint4 fxo_expr_47 = asuint(fxo_ssa_1550_0);
    uint4 fxo_expr_48 = uint4(fxo_expr_47.x, fxo_expr_47.y, fxo_expr_47.z, fxo_expr_47.x);
    float4 fxo_expr_49 = asfloat(fxo_expr_48);
    float4 fxo_expr_50 = dot(fxo_expr_49.xyz, fxo_expr_49.xyz).xxxx;
    uint4 fxo_ssa_1565_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_50).w, asuint(fxo_expr_50).w, asuint(fxo_expr_50).w, asuint(fxo_expr_50).w)))));
    precise float4 fxo_precise_1570 = (asfloat(uint4(fxo_ssa_1565_0.w, fxo_ssa_1565_0.w, fxo_ssa_1565_0.w, fxo_ssa_1565_0.w)) * asfloat(uint4(asuint(fxo_ssa_1550_0).x, asuint(fxo_ssa_1550_0).y, asuint(fxo_ssa_1550_0).z, asuint(fxo_ssa_1550_0).x)));
    uint4 fxo_ssa_1570_0 = asuint((fxo_precise_1570));
    precise float4 fxo_precise_1577 = ((-asfloat(uint4(fxo_ssa_1222_0.x, fxo_ssa_1222_0.y, fxo_ssa_1236_0.z, fxo_ssa_1222_0.x))) + asfloat(uint4(fxo_ssa_1215_0.x, fxo_ssa_1215_0.y, fxo_ssa_1229_0.z, fxo_ssa_1215_0.x)));
    uint4 fxo_ssa_1577_0 = asuint((fxo_precise_1577));
    uint4 fxo_expr_51 = asuint(fxo_ssa_1577_0);
    uint4 fxo_expr_52 = uint4(fxo_expr_51.x, fxo_expr_51.y, fxo_expr_51.z, fxo_expr_51.x);

    r0.y = fxo_ssa_1278_0.y;
    r0.zw = asuint(fxo_tmp_ssa_s226).zw;
    r1.xy = asuint(fxo_tmp_ssa_s234).xy;
    r1.zw = asuint(fxo_ssa_1411_0).zw;
    r2.xyz = asuint(fxo_ssa_1570_0).xyz;
    r2.w = asuint(dot(asfloat(fxo_expr_52).xyz, asfloat(fxo_expr_52).xyz).xxxx).w;
    r3.xyz = asuint(fxo_ssa_1543_0).xyz;
    r3.w = asuint(fxo_ssa_845_0).w;
    r4.xyz = asuint(fxo_ssa_1489_0).xyz;
    r4.w = asuint(fxo_ssa_543_0).w;
    r5.xyz = asuint(fxo_ssa_1462_0).xyz;
    r5.w = asuint(fxo_precise_423).w;
    r6.xyz = asuint(fxo_ssa_344_0).xyz;
    r6.w = asuint(fxo_ssa_324_0).w;
    r7.xyz = asuint(fxo_ssa_502_0).xyz;
    r7.w = asuint(fxo_ssa_482_0).w;
    r8.xyz = asuint(fxo_ssa_1516_0).xyz;
    r8.w = asuint(fxo_precise_714).w;
    r9.xyz = asuint(fxo_ssa_653_0).xyz;
    r9.w = asuint(fxo_ssa_633_0).w;
    r10.xyz = asuint(fxo_ssa_804_0).xyz;
    r10.w = asuint(fxo_ssa_784_0).w;
    r11.xyz = asuint(fxo_ssa_944_0).xyz;
    r11.w = asuint(fxo_ssa_924_0).w;
    r12.xy = fxo_ssa_1222_0.xy;
    r12.z = fxo_ssa_1236_0.z;
    r13.xy = fxo_ssa_1215_0.xy;
    r13.z = fxo_ssa_1229_0.z;
    r14.xy = asuint(fxo_tmp_ssa_s250).xy;
    r14.zw = asuint(fxo_tmp_ssa_s213).zw;
    r15.xyz = asuint(fxo_ssa_1577_0).xyz;
    r3.w = (uint4(groupThreadID, 0u).zzzz << ((2u).xxxx & 31u)).w;

    uint4 fxo_tmp_ssa_s300 = uint4(groupThreadID, 0u).zzzz;
    uint4 fxo_tmp_ssa_s301 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));

    r15.x = fxo_tmp_ssa_s300.x;
    r15.y = fxo_tmp_ssa_s301.y;
    r15.z = fxo_tmp_ssa_s300.z;
    r15.w = fxo_tmp_ssa_s301.w;
    r4.w = r0.xxxx.w;

    while (true) {
        r5.w = asuint((asfloat(((asuint(r4.wwww) >= asuint(asuint(float4(asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW, g_clusterScreenSizeH).xxxx)))) ? 0xffffffffu : 0u))).w;

        if (asuint((r5.wwww).x) != 0u) {
            break;
        }

        r5.w = ((r4.wwww * asuint((asfloat(3u)).xxxx))).w;

        precise float4 fxo_tmp_precise_s313 = (float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx * fxo_cb_4[asuint((asfloat(r5.wwww)).x)].yyyy);
        uint4 fxo_tmp_ssa_s314 = asuint((fxo_tmp_precise_s313));

        r16.xyz = fxo_tmp_ssa_s314.xyz;

        precise float4 fxo_tmp_precise_s315 = mad(fxo_cb_4[asuint((asfloat(r5.wwww)).x)].xxxx, float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s316 = asuint((fxo_tmp_precise_s315));

        r16.xyz = fxo_tmp_ssa_s316.xyz;

        precise float4 fxo_tmp_precise_s317 = mad(fxo_cb_4[asuint((asfloat(r5.wwww)).x)].zzzz, float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r16.xyzx));
        uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));

        r16.xyz = fxo_tmp_ssa_s318.xyz;

        precise float4 fxo_tmp_precise_s319 = (asfloat(r16.xyzx) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s320 = asuint((fxo_tmp_precise_s319));

        r16.xyz = fxo_tmp_ssa_s320.xyz;

        precise float4 fxo_tmp_precise_s321 = ((1.001f).xxxx * fxo_cb_4[(1 + asuint((asfloat(r5.wwww)).x))].wwww);
        uint4 fxo_tmp_ssa_s322 = asuint((fxo_tmp_precise_s321));

        r5.w = fxo_tmp_ssa_s322.w;

        precise float4 fxo_tmp_precise_s323 = (asfloat(r6.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s324 = asuint((fxo_tmp_precise_s323));

        r17.xyz = fxo_tmp_ssa_s324.xyz;
        r6.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
        r7.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s325 = mad((-asfloat(r5.wwww)), asfloat(r5.wwww), asfloat(r7.wwww));
        uint4 fxo_tmp_ssa_s326 = asuint((fxo_tmp_precise_s325));

        r7.w = fxo_tmp_ssa_s326.w;
        r8.w = asuint((asfloat((((0.0f).xxxx < asfloat(r7.wwww))) ? 0xffffffffu : 0u))).w;
        r9.w = asuint((asfloat((((0.0f).xxxx < asfloat(r6.wwww))) ? 0xffffffffu : 0u))).w;
        r8.w = ((r8.wwww & r9.wwww)).w;

        precise float4 fxo_tmp_precise_s327 = mad(asfloat(r6.wwww), asfloat(r6.wwww), (-asfloat(r7.wwww)));
        uint4 fxo_tmp_ssa_s328 = asuint((fxo_tmp_precise_s327));

        r7.w = fxo_tmp_ssa_s328.w;
        r9.w = asuint((asfloat(((asfloat(r7.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r7.w = asuint((sqrt(asfloat(r7.wwww)))).w;

        precise float4 fxo_tmp_precise_s329 = ((-asfloat(r6.wwww)) + (-asfloat(r7.wwww)));
        uint4 fxo_tmp_ssa_s330 = asuint((fxo_tmp_precise_s329));

        r6.w = fxo_tmp_ssa_s330.w;
        r6.w = asuint((max(asfloat(r6.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s331 = (asfloat(r6.wwww) * asfloat(r6.wwww));
        uint4 fxo_tmp_ssa_s332 = asuint((fxo_tmp_precise_s331));

        r6.w = fxo_tmp_ssa_s332.w;
        r6.w = asuint((asfloat(((asfloat(r2.wwww) >= asfloat(r6.wwww))) ? 0xffffffffu : 0u))).w;
        r6.w = ((r6.wwww & r9.wwww)).w;
        r6.w = asuint((asuint(asfloat(r8.wwww)) != 0u ? (0.0f).xxxx : asfloat(r6.wwww))).w;

        precise float4 fxo_tmp_precise_s333 = (asfloat(r7.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s334 = asuint((fxo_tmp_precise_s333));

        r17.xyz = fxo_tmp_ssa_s334.xyz;
        r7.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r8.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s335 = mad((-asfloat(r5.wwww)), asfloat(r5.wwww), asfloat(r8.wwww));
        uint4 fxo_tmp_ssa_s336 = asuint((fxo_tmp_precise_s335));

        r8.w = fxo_tmp_ssa_s336.w;
        r9.w = asuint((asfloat((((0.0f).xxxx < asfloat(r8.wwww))) ? 0xffffffffu : 0u))).w;
        r10.w = asuint((asfloat((((0.0f).xxxx < asfloat(r7.wwww))) ? 0xffffffffu : 0u))).w;
        r9.w = ((r9.wwww & r10.wwww)).w;

        precise float4 fxo_tmp_precise_s337 = mad(asfloat(r7.wwww), asfloat(r7.wwww), (-asfloat(r8.wwww)));
        uint4 fxo_tmp_ssa_s338 = asuint((fxo_tmp_precise_s337));

        r8.w = fxo_tmp_ssa_s338.w;
        r10.w = asuint((asfloat(((asfloat(r8.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r8.w = asuint((sqrt(asfloat(r8.wwww)))).w;

        precise float4 fxo_tmp_precise_s339 = ((-asfloat(r7.wwww)) + (-asfloat(r8.wwww)));
        uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));

        r7.w = fxo_tmp_ssa_s340.w;
        r7.w = asuint((max(asfloat(r7.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s341 = (asfloat(r7.wwww) * asfloat(r7.wwww));
        uint4 fxo_tmp_ssa_s342 = asuint((fxo_tmp_precise_s341));

        r7.w = fxo_tmp_ssa_s342.w;
        r7.w = asuint((asfloat(((asfloat(r2.wwww) >= asfloat(r7.wwww))) ? 0xffffffffu : 0u))).w;
        r7.w = ((r7.wwww & r10.wwww)).w;
        r7.w = asuint((asuint(asfloat(r9.wwww)) != 0u ? (0.0f).xxxx : asfloat(r7.wwww))).w;

        precise float4 fxo_tmp_precise_s343 = (asfloat(r9.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s344 = asuint((fxo_tmp_precise_s343));

        r17.xyz = fxo_tmp_ssa_s344.xyz;
        r8.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
        r9.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s345 = mad((-asfloat(r5.wwww)), asfloat(r5.wwww), asfloat(r9.wwww));
        uint4 fxo_tmp_ssa_s346 = asuint((fxo_tmp_precise_s345));

        r9.w = fxo_tmp_ssa_s346.w;
        r10.w = asuint((asfloat((((0.0f).xxxx < asfloat(r9.wwww))) ? 0xffffffffu : 0u))).w;
        r11.w = asuint((asfloat((((0.0f).xxxx < asfloat(r8.wwww))) ? 0xffffffffu : 0u))).w;
        r10.w = ((r10.wwww & r11.wwww)).w;

        precise float4 fxo_tmp_precise_s347 = mad(asfloat(r8.wwww), asfloat(r8.wwww), (-asfloat(r9.wwww)));
        uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));

        r9.w = fxo_tmp_ssa_s348.w;
        r11.w = asuint((asfloat(((asfloat(r9.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r9.w = asuint((sqrt(asfloat(r9.wwww)))).w;

        precise float4 fxo_tmp_precise_s349 = ((-asfloat(r8.wwww)) + (-asfloat(r9.wwww)));
        uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));

        r8.w = fxo_tmp_ssa_s350.w;
        r8.w = asuint((max(asfloat(r8.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s351 = (asfloat(r8.wwww) * asfloat(r8.wwww));
        uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));

        r8.w = fxo_tmp_ssa_s352.w;
        r8.w = asuint((asfloat(((asfloat(r2.wwww) >= asfloat(r8.wwww))) ? 0xffffffffu : 0u))).w;
        r8.w = ((r8.wwww & r11.wwww)).w;
        r8.w = asuint((asuint(asfloat(r10.wwww)) != 0u ? (0.0f).xxxx : asfloat(r8.wwww))).w;

        precise float4 fxo_tmp_precise_s353 = (asfloat(r10.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));

        r17.xyz = fxo_tmp_ssa_s354.xyz;
        r9.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
        r10.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s355 = mad((-asfloat(r5.wwww)), asfloat(r5.wwww), asfloat(r10.wwww));
        uint4 fxo_tmp_ssa_s356 = asuint((fxo_tmp_precise_s355));

        r10.w = fxo_tmp_ssa_s356.w;
        r11.w = asuint((asfloat((((0.0f).xxxx < asfloat(r10.wwww))) ? 0xffffffffu : 0u))).w;
        r12.w = asuint((asfloat((((0.0f).xxxx < asfloat(r9.wwww))) ? 0xffffffffu : 0u))).w;
        r11.w = ((r11.wwww & r12.wwww)).w;

        precise float4 fxo_tmp_precise_s357 = mad(asfloat(r9.wwww), asfloat(r9.wwww), (-asfloat(r10.wwww)));
        uint4 fxo_tmp_ssa_s358 = asuint((fxo_tmp_precise_s357));

        r10.w = fxo_tmp_ssa_s358.w;
        r12.w = asuint((asfloat(((asfloat(r10.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r10.w = asuint((sqrt(asfloat(r10.wwww)))).w;

        precise float4 fxo_tmp_precise_s359 = ((-asfloat(r9.wwww)) + (-asfloat(r10.wwww)));
        uint4 fxo_tmp_ssa_s360 = asuint((fxo_tmp_precise_s359));

        r9.w = fxo_tmp_ssa_s360.w;
        r9.w = asuint((max(asfloat(r9.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s361 = (asfloat(r9.wwww) * asfloat(r9.wwww));
        uint4 fxo_tmp_ssa_s362 = asuint((fxo_tmp_precise_s361));

        r9.w = fxo_tmp_ssa_s362.w;
        r9.w = asuint((asfloat(((asfloat(r2.wwww) >= asfloat(r9.wwww))) ? 0xffffffffu : 0u))).w;
        r9.w = ((r9.wwww & r12.wwww)).w;
        r9.w = asuint((asuint(asfloat(r11.wwww)) != 0u ? (0.0f).xxxx : asfloat(r9.wwww))).w;

        precise float4 fxo_tmp_precise_s363 = (asfloat(r11.xyzx) + (-asfloat(r16.xyzx)));
        uint4 fxo_tmp_ssa_s364 = asuint((fxo_tmp_precise_s363));

        r17.xyz = fxo_tmp_ssa_s364.xyz;
        r10.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r11.w = asuint((dot(asfloat(r17.xyzx).xyz, asfloat(r17.xyzx).xyz).xxxx)).w;

        precise float4 fxo_tmp_precise_s365 = mad((-asfloat(r5.wwww)), asfloat(r5.wwww), asfloat(r11.wwww));
        uint4 fxo_tmp_ssa_s366 = asuint((fxo_tmp_precise_s365));

        r11.w = fxo_tmp_ssa_s366.w;
        r12.w = asuint((asfloat((((0.0f).xxxx < asfloat(r11.wwww))) ? 0xffffffffu : 0u))).w;
        r13.w = asuint((asfloat((((0.0f).xxxx < asfloat(r10.wwww))) ? 0xffffffffu : 0u))).w;
        r12.w = ((r12.wwww & r13.wwww)).w;

        precise float4 fxo_tmp_precise_s367 = mad(asfloat(r10.wwww), asfloat(r10.wwww), (-asfloat(r11.wwww)));
        uint4 fxo_tmp_ssa_s368 = asuint((fxo_tmp_precise_s367));

        r11.w = fxo_tmp_ssa_s368.w;
        r13.w = asuint((asfloat(((asfloat(r11.wwww) >= (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r11.w = asuint((sqrt(asfloat(r11.wwww)))).w;

        precise float4 fxo_tmp_precise_s369 = ((-asfloat(r10.wwww)) + (-asfloat(r11.wwww)));
        uint4 fxo_tmp_ssa_s370 = asuint((fxo_tmp_precise_s369));

        r10.w = fxo_tmp_ssa_s370.w;
        r10.w = asuint((max(asfloat(r10.wwww), (0.0f).xxxx))).w;

        precise float4 fxo_tmp_precise_s371 = (asfloat(r10.wwww) * asfloat(r10.wwww));
        uint4 fxo_tmp_ssa_s372 = asuint((fxo_tmp_precise_s371));

        r10.w = fxo_tmp_ssa_s372.w;
        r10.w = asuint((asfloat(((asfloat(r2.wwww) >= asfloat(r10.wwww))) ? 0xffffffffu : 0u))).w;
        r10.w = ((r10.wwww & r13.wwww)).w;
        r10.w = asuint((asuint(asfloat(r12.wwww)) != 0u ? (0.0f).xxxx : asfloat(r10.wwww))).w;
        r6.w = ((uint4)((asuint(r6.wwww) | asuint(r7.wwww)))).w;
        r6.w = ((uint4)((asuint(r8.wwww) | asuint(r6.wwww)))).w;
        r6.w = ((uint4)((asuint(r9.wwww) | asuint(r6.wwww)))).w;
        r6.w = ((uint4)((asuint(r10.wwww) | asuint(r6.wwww)))).w;

        if (asuint((r6.wwww).x) == 0u) {
            r7.w = asuint((asfloat(((asfloat(r5.wwww) < asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;

            if (asuint((r7.wwww).x) != 0u) {
                r7.w = asuint((dot(asfloat(r0.zwzz).xy, asfloat(r16.xzxx).xy).xxxx)).w;
                r7.w = asuint((asfloat(((asfloat(r7.wwww) >= (-asfloat(r5.wwww)))) ? 0xffffffffu : 0u))).w;
                r8.w = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r16.xzxx).xy).xxxx)).w;
                r8.w = asuint((asfloat(((asfloat(r8.wwww) >= (-asfloat(r5.wwww)))) ? 0xffffffffu : 0u))).w;
                r7.w = ((r7.wwww & r8.wwww)).w;
                r8.w = asuint((dot(asfloat(r1.zwzz).xy, asfloat(r16.yzyy).xy).xxxx)).w;
                r8.w = asuint((asfloat(((asfloat(r8.wwww) >= (-asfloat(r5.wwww)))) ? 0xffffffffu : 0u))).w;
                r7.w = ((r7.wwww & r8.wwww)).w;
                r8.w = asuint((dot(asfloat(r14.xyxx).xy, asfloat(r16.yzyy).xy).xxxx)).w;
                r8.w = asuint((asfloat(((asfloat(r8.wwww) >= (-asfloat(r5.wwww)))) ? 0xffffffffu : 0u))).w;
                r7.w = ((r7.wwww & r8.wwww)).w;

                precise float4 fxo_tmp_precise_s373 = ((-asfloat(r12.zzzz)) + asfloat(r16.zzzz));
                uint4 fxo_tmp_ssa_s374 = asuint((fxo_tmp_precise_s373));

                r8.w = fxo_tmp_ssa_s374.w;
                r8.w = asuint((asfloat(((asfloat(r8.wwww) >= (-asfloat(r5.wwww)))) ? 0xffffffffu : 0u))).w;
                r7.w = ((r7.wwww & r8.wwww)).w;

                precise float4 fxo_tmp_precise_s375 = (asfloat(r13.zzzz) + (-asfloat(r16.zzzz)));
                uint4 fxo_tmp_ssa_s376 = asuint((fxo_tmp_precise_s375));

                r8.w = fxo_tmp_ssa_s376.w;
                r5.w = asuint((asfloat(((asfloat(r8.wwww) >= (-asfloat(r5.wwww)))) ? 0xffffffffu : 0u))).w;
                r6.w = ((r5.wwww & r7.wwww)).w;
            }
        }
        else {
            r6.w = asuint(((asfloat(4294967295u)).xxxx)).w;
        }

        if (asuint((r6.wwww).x) != 0u) {
            uint fxo_atomic_previous_2471;

            InterlockedAdd(fxo_shared_0_2[asuint(r15.xyxx).x].words[asuint(r15.xyxx).y >> 2u], asuint((1u).xxxx).x, fxo_atomic_previous_2471);
            r16.x = (fxo_atomic_previous_2471.xxxx).x;
            fxo_shared_0_3[asuint(r16.xxxx).x].words[(asuint(r3.wwww).x >> 2) + 0u] = asuint(r4.wwww).x;
        }

        r4.w = (asint((r4.wwww + (16u).xxxx))).w;
    }

    precise float4 fxo_tmp_precise_s302 = (asfloat(r12.xxyz) + asfloat(r13.xxyz));
    uint4 fxo_tmp_ssa_s303 = asuint((fxo_tmp_precise_s302));
    precise float4 fxo_tmp_precise_s304 = (asfloat(r12.xyzx) + (-asfloat(r13.xyzx)));
    uint4 fxo_tmp_ssa_s305 = asuint((fxo_tmp_precise_s304));
    uint4 fxo_tmp_expr_s306 = asuint(fxo_tmp_ssa_s305);
    uint4 fxo_tmp_expr_s307 = uint4(fxo_tmp_expr_s306.x, fxo_tmp_expr_s306.y, fxo_tmp_expr_s306.z, fxo_tmp_expr_s306.x);
    float4 fxo_tmp_expr_s308 = asfloat(fxo_tmp_expr_s307);
    float4 fxo_tmp_expr_s309 = dot(fxo_tmp_expr_s308.xyz, fxo_tmp_expr_s308.xyz).xxxx;
    uint4 fxo_tmp_ssa_s310 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s309).x, asuint(fxo_tmp_expr_s309).x, asuint(fxo_tmp_expr_s309).x, asuint(fxo_tmp_expr_s309).x)))));
    precise float4 fxo_tmp_precise_s311 = (asfloat(uint4(fxo_tmp_ssa_s310.x, fxo_tmp_ssa_s310.x, fxo_tmp_ssa_s310.x, fxo_tmp_ssa_s310.x)) * (0.5f).xxxx);
    uint4 fxo_tmp_ssa_s312 = asuint((fxo_tmp_precise_s311));

    r0.yzw = asuint(fxo_tmp_ssa_s303).yzw;
    r1.x = asuint(fxo_tmp_ssa_s312).x;
    r1.yz = asuint(fxo_tmp_ssa_s305).yz;
    r1.y = r0.xxxx.y;

    while (true) {
        r1.z = asuint((asfloat(((asuint(r1.yyyy) >= asuint(asuint(float4(asfloat(g_pointLightCount), asfloat(g_spotLightCount), g_clusterScreenSizeW, g_clusterScreenSizeH).yyyy)))) ? 0xffffffffu : 0u))).z;

        if (asuint((r1.zzzz).x) != 0u) {
            break;
        }

        r1.z = (r1.yyyy << ((2u).xxxx & 31u)).z;

        precise float4 fxo_tmp_precise_s377 = (float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx * fxo_cb_4[(384 + asuint((asfloat(r1.zzzz)).x))].yyyy);
        uint4 fxo_tmp_ssa_s378 = asuint((fxo_tmp_precise_s377));

        r2.xyz = fxo_tmp_ssa_s378.xyz;

        precise float4 fxo_tmp_precise_s379 = mad(fxo_cb_4[(384 + asuint((asfloat(r1.zzzz)).x))].xxxx, float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s380 = asuint((fxo_tmp_precise_s379));

        r2.xyz = fxo_tmp_ssa_s380.xyz;

        precise float4 fxo_tmp_precise_s381 = mad(fxo_cb_4[(384 + asuint((asfloat(r1.zzzz)).x))].zzzz, float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s382 = asuint((fxo_tmp_precise_s381));

        r2.xyz = fxo_tmp_ssa_s382.xyz;

        precise float4 fxo_tmp_precise_s383 = (asfloat(r2.xyzx) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s384 = asuint((fxo_tmp_precise_s383));

        r2.xyz = fxo_tmp_ssa_s384.xyz;

        precise float4 fxo_tmp_precise_s385 = (float4(1.0f, 0.0f, 0.0f, 0.0f) * fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].xyzx);
        uint4 fxo_tmp_ssa_s386 = asuint((fxo_tmp_precise_s385));

        r3.xyz = fxo_tmp_ssa_s386.xyz;

        precise float4 fxo_tmp_precise_s387 = mad(fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].zxyz, float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(r3.xyzx)));
        uint4 fxo_tmp_ssa_s388 = asuint((fxo_tmp_precise_s387));

        r3.xyz = fxo_tmp_ssa_s388.xyz;

        precise float4 fxo_tmp_precise_s389 = mad(fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].wwww, float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r3.xyzx));
        uint4 fxo_tmp_ssa_s390 = asuint((fxo_tmp_precise_s389));

        r3.xyz = fxo_tmp_ssa_s390.xyz;

        precise float4 fxo_tmp_precise_s391 = (asfloat(r3.xyzx) * fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].zxyz);
        uint4 fxo_tmp_ssa_s392 = asuint((fxo_tmp_precise_s391));

        r4.xyz = fxo_tmp_ssa_s392.xyz;

        precise float4 fxo_tmp_precise_s393 = mad(fxo_cb_4[(387 + asuint((asfloat(r1.zzzz)).x))].yzxy, asfloat(r3.yzxy), (-asfloat(r4.xyzx)));
        uint4 fxo_tmp_ssa_s394 = asuint((fxo_tmp_precise_s393));

        r3.xyz = fxo_tmp_ssa_s394.xyz;

        precise float4 fxo_tmp_precise_s395 = mad(asfloat(r3.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, 0.0f, 1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s396 = asuint((fxo_tmp_precise_s395));

        r3.xyz = fxo_tmp_ssa_s396.xyz;

        precise float4 fxo_tmp_precise_s397 = (asfloat(r3.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s398 = asuint((fxo_tmp_precise_s397));

        r4.xyz = fxo_tmp_ssa_s398.xyz;

        precise float4 fxo_tmp_precise_s399 = mad(asfloat(r3.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s400 = asuint((fxo_tmp_precise_s399));

        r4.xyz = fxo_tmp_ssa_s400.xyz;

        precise float4 fxo_tmp_precise_s401 = mad(asfloat(r3.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s402 = asuint((fxo_tmp_precise_s401));

        r3.xyz = fxo_tmp_ssa_s402.xyz;

        precise float4 fxo_tmp_precise_s403 = mad((-asfloat(r0.yzwy)), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s404 = asuint((fxo_tmp_precise_s403));

        r4.xyz = fxo_tmp_ssa_s404.xyz;

        precise float4 fxo_tmp_precise_s405 = mad(fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].yyyy, (1.001f).xxxx, asfloat(r1.xxxx));
        uint4 fxo_tmp_ssa_s406 = asuint((fxo_tmp_precise_s405));

        r1.w = fxo_tmp_ssa_s406.w;

        precise float4 fxo_tmp_precise_s407 = (asfloat(r1.wwww) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s408 = asuint((fxo_tmp_precise_s407));

        r2.w = fxo_tmp_ssa_s408.w;
        r4.x = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
        r2.w = asuint((asfloat(((asfloat(r4.xxxx) < asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;

        precise float4 fxo_tmp_precise_s409 = (fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].wwww * fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].zzzz);
        uint4 fxo_tmp_ssa_s410 = asuint((fxo_tmp_precise_s409));

        r4.x = fxo_tmp_ssa_s410.x;

        precise float4 fxo_tmp_precise_s411 = (asfloat(r4.xxxx) / fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].yyyy);
        uint4 fxo_tmp_ssa_s412 = asuint((fxo_tmp_precise_s411));

        r4.x = fxo_tmp_ssa_s412.x;

        precise float4 fxo_tmp_precise_s413 = mad(asfloat(r0.yzwy), float4(0.5f, 0.5f, 0.5f, 0.0f), (-asfloat(r2.xyzx)));
        uint4 fxo_tmp_ssa_s414 = asuint((fxo_tmp_precise_s413));

        r2.xyz = fxo_tmp_ssa_s414.xyz;
        r4.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
        r2.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;

        precise float4 fxo_tmp_precise_s415 = mad(asfloat(r2.xxxx), asfloat(r4.xxxx), asfloat(r1.xxxx));
        uint4 fxo_tmp_ssa_s416 = asuint((fxo_tmp_precise_s415));

        r2.y = fxo_tmp_ssa_s416.y;

        precise float4 fxo_tmp_precise_s417 = (asfloat(r2.yyyy) / fxo_cb_4[(386 + asuint((asfloat(r1.zzzz)).x))].zzzz);
        uint4 fxo_tmp_ssa_s418 = asuint((fxo_tmp_precise_s417));

        r1.z = fxo_tmp_ssa_s418.z;

        precise float4 fxo_tmp_precise_s419 = mad((-asfloat(r2.xxxx)), asfloat(r2.xxxx), asfloat(r4.yyyy));
        uint4 fxo_tmp_ssa_s420 = asuint((fxo_tmp_precise_s419));

        r2.y = fxo_tmp_ssa_s420.y;

        precise float4 fxo_tmp_precise_s421 = (asfloat(r1.zzzz) * asfloat(r1.zzzz));
        uint4 fxo_tmp_ssa_s422 = asuint((fxo_tmp_precise_s421));

        r1.z = fxo_tmp_ssa_s422.z;
        r1.z = asuint((asfloat(((asfloat(r2.yyyy) >= asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
        r1.w = asuint((asfloat(((asfloat(r1.wwww) < asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
        r2.x = asuint((asfloat(((asfloat(r2.xxxx) < (-asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).x;
        r1.z = ((uint4)((asuint(r1.wwww) | asuint(r1.zzzz)))).z;
        r1.z = ((uint4)((asuint(r2.xxxx) | asuint(r1.zzzz)))).z;
        r1.z = ((uint4)(~asuint(r1.zzzz))).z;
        r1.z = ((r1.zzzz & r2.wwww)).z;

        if (asuint((r1.zzzz).x) != 0u) {
            uint fxo_atomic_previous_2894;

            InterlockedAdd(fxo_shared_0_4[asuint(r15.zwzz).x].words[asuint(r15.zwzz).y >> 2u], asuint((1u).xxxx).x, fxo_atomic_previous_2894);
            r2.x = (fxo_atomic_previous_2894.xxxx).x;
            fxo_shared_0_5[asuint(r2.xxxx).x].words[(asuint(r3.wwww).x >> 2) + 0u] = asuint(r1.yyyy).x;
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

            uint fxo_atomic_previous_2989;

            InterlockedAdd(fxo_shared_0_0[asuint((0u).xxxx).x >> 2u], asuint(r0.yyyy).x, fxo_atomic_previous_2989);
            r1.x = (fxo_atomic_previous_2989.xxxx).x;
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

        uint fxo_atomic_previous_3022;

        InterlockedAdd(g_lightIndexListRW[asuint(uint4(0u, 0u, 0u, 0u)).x], asuint(r0.yyyy).x, fxo_atomic_previous_3022);
        r2.x = (fxo_atomic_previous_3022.xxxx).x;
        fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r2.xxxx).x;
    }

    GroupMemoryBarrierWithGroupSync();

    if (asuint((r0.xxxx).x) == 0u) {
        r0.y = asuint((asfloat(uint4(fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).z;
        r0.w = (asint((r0.zzzz + r1.xxxx))).w;
        r0.w = (asint((r0.wwww + (1u).xxxx))).w;
        r1.y = asuint(((0.0f).xxxx)).y;

        while (true) {
            r1.z = asuint((asfloat(((asuint(r1.yyyy) >= asuint(r0.yyyy))) ? 0xffffffffu : 0u))).z;

            if (asuint((r1.zzzz).x) != 0u) {
                break;
            }

            r1.z = (asint((r0.wwww + r1.yyyy))).z;
            r1.w = asuint((asfloat(uint4(fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r3.wwww).x >> 2) + 0u], fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r3.wwww).x >> 2) + 0u], fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r3.wwww).x >> 2) + 0u], fxo_shared_0_3[asuint(r1.yyyy).x].words[(asuint(r3.wwww).x >> 2) + 0u])))).w;
            g_lightIndexListRW[asuint(r1.zzzz).x] = asuint(r1.wwww).x;
            r1.y = (asint((r1.yyyy + (1u).xxxx))).y;
        }

        r0.y = asuint((asfloat(uint4(fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_4[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).z;
        r0.w = (asint((r0.zzzz + r1.xxxx))).w;
        r0.w = (asint((r0.wwww + (1u).xxxx))).w;
        r1.y = asuint((asfloat(uint4(fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(asuint(uint4(groupThreadID, 0u).zzzz)).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.w = (asint((r0.wwww + r1.yyyy))).w;
        r1.z = asuint(((0.0f).xxxx)).z;

        while (true) {
            r1.w = asuint((asfloat(((asuint(r1.zzzz) >= asuint(r0.yyyy))) ? 0xffffffffu : 0u))).w;

            if (asuint((r1.wwww).x) != 0u) {
                break;
            }

            r1.w = (asint((r0.wwww + r1.zzzz))).w;
            r2.x = asuint((asfloat(uint4(fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r3.wwww).x >> 2) + 0u], fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r3.wwww).x >> 2) + 0u], fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r3.wwww).x >> 2) + 0u], fxo_shared_0_5[asuint(r1.zzzz).x].words[(asuint(r3.wwww).x >> 2) + 0u])))).x;
            g_lightIndexListRW[asuint(r1.wwww).x] = asuint(r2.xxxx).x;
            r1.z = (asint((r1.zzzz + (1u).xxxx))).z;
        }
    }

    GroupMemoryBarrierWithGroupSync();

    if (asuint((r0.xxxx).x) == 0u) {
        r0.x = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r0.x = (asint((r0.xxxx + r1.xxxx))).x;
        r0.x = (asint((r0.xxxx + (1u).xxxx))).x;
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
            DepthFunc = GEQUAL;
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

