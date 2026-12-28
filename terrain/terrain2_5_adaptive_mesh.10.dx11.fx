// Decompiled by fxopack.

struct fxo_tess_input_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_output_1 { float2 field0 : TEXCOORD0; float3 field1 : TEXCOORD1; float4 field2 : TEXCCORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_patch_1 { float SV_InsideTessFactor[1] : SV_InsideTessFactor; float SV_TessFactor[3] : SV_TessFactor; };
struct fxo_tess_input_2 { float2 field0 : TEXCOORD0; float3 field1 : TEXCOORD1; float4 field2 : TEXCCORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_output_2 { float4 field0 : SV_Position0; float3 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; };
struct fxo_tess_patch_2 { float SV_TessFactor[3] : SV_TessFactor; float SV_InsideTessFactor[1] : SV_InsideTessFactor; };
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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
};

struct TerrainDataVS
{
    float4 terrainBounds;
    float4 terrainBoundsSlopeOffset;
    float4 texLodDists;
};

struct TerrainBorder
{
    float4 scale;
    float4 offset;
};

struct BlockDataVS
{
    float4x4 worldMatrix;
    float4 normalBlendBorderSize;
    float4 shadowSize;
};

struct BlockDataPS
{
    float4 layerIndex;
    float4 layerMask;
    float4 layerUProjection[4];
    float4 layerVProjection[4];
    float4 tileColor[4];
    float4 tileMacroColor[4];
    float4 blendMacroInfluence[4];
    float4 microDisplacement[4];
    float4 macroDisplacement[4];
};

struct CascadeDesc
{
    float4 bound;
    float4 tileScale;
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
float4x4 g_vtFrustum0IndirectionTexMat;
float4x4 g_vtFrustum1IndirectionTexMat;
float4 g_vtFrustum0Params;
float4 g_vtFrustum1Params;
float4 g_vtAtlas0Params;
float4 g_vtAtlas1Params;
float4 g_vtAtlas2Params;
float4 g_vtSlowCacheAtlas0Params;
float4 g_vtSlowCacheAtlas1Params;
float4 g_vtSlowCacheAtlas2Params;
float4 g_vtParams;
float4 g_vtSpaceSize;
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4 g_vtAtlas3Params;
float4 g_vtSlowCacheAtlas3Params;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float g_vtDisplacementDistance;
float g_edgeDrawerData < bool exposedRuntime = true; >;
bool g_hasHoles;
float3 g_cameraTarget;
float g_terrainScale;
TerrainDataVS g_terrainDataVS;
float4 g_tileBorderSize;
TerrainBorder g_terrainBorder;
BlockDataVS g_blockDataVS;
BlockDataPS g_blockDataPS[2];
float g_blockResolution;
float g_blockAtlasIdx;
float4 g_blockLodParams;
float g_lodBias;
float4 g_albedoGlossAvg;
float4 g_albedoGlossMacroAvg;
float g_tessDistanceRcp = 0.016666668;
float g_tessScreenSize = 5.0;
float g_tessFactorMax = 32.0;
float g_tessDisplaceDist = 1.0;
bool g_tessZoomMode;
float g_tessDistZoomDependency;
float4x4 g_tessFrustum;
float4 g_fakeShadowsParams = float4(0.5, 0.15, 1.0, 0.0);
float g_cascadeTransitionRange;
bool g_dxt1FormatGlobalAM;
CascadeDesc g_cascadeDesc[2];
int g_cascadesCount;
float4 g_cascadeTMSize = float4(1024.0, 1024.0, 0.0, 0.0);
float4 g_outlandTileBorderSize;
bool g_enableLocalAdaptiveDetalization;
float4 g_hizTextureDRRParams;
float4 g_hizParams;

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
selection bool g_vtUseSlowAndFastCaches = true : [false, true];
selection bool g_vtSingleIndirectionTex = false : [false, true];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_tilesAnisotropy = 8 : [1, 2, 4, 8];
selection bool g_vtIsReady = false : [true, false];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];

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
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtAtlas3Texture;
Texture2D g_vtSlowCacheAtlas3Texture;
Texture2D g_normalMap;
Texture2D g_holesMap;
Texture2D g_blendMap0;
Texture2D g_blendMap1;
Texture2D g_blendMap2;
Texture2D g_blendMap3;
Texture2D g_globalAlbedoMap;
Texture2D g_globalOverlayMap;
Texture2DArray g_albedoHeightArray;
Texture2DArray g_normalGlossArray;
Texture2DArray g_albedoHeightMacroArray;
Texture2DArray g_normalGlossMacroArray;
Texture2D g_shadowMap;
Texture2D g_cascadeHM0;
Texture2D g_cascadeHM1;
Texture2D g_cascadeNM0;
Texture2D g_cascadeNM1;
Texture2D g_cascadeTM0;
Texture2D g_cascadeTM1;
Texture2DArray g_outlandTileSet;
Texture2D g_hizTexture;

#define FXO_MAXANISOTROPY(x0) (x0 == 1) ? 1 : (x0 == 6) ? 2 : (x0 == 7) ? 4 : (x0 == 8) ? 8 : 16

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
SamplerState SS_OUTLAND_TILES_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (int(g_cascadesMipBias) == 0) ? 0.0 : (int(g_cascadesMipBias) == 1) ? -1.0 : -2.0;
};
SamplerState g_vtAtlasSampler_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
};
SamplerState g_vtAtlasSamplerShift_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
};
sampler g_afAtlasSampler1Sampler = sampler_state
{
    Texture = g_afAtlasTexture1;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_afAtlasSampler2Sampler = sampler_state
{
    Texture = g_afAtlasTexture2;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler atlasIndirectHMSampler = sampler_state
{
    Texture = g_atlasIndirectHM;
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

sampler cascadeHM0Sampler = sampler_state
{
    Texture = g_cascadeHM0;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler cascadeHM1Sampler = sampler_state
{
    Texture = g_cascadeHM1;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler cascadeNM0Sampler = sampler_state
{
    Texture = g_cascadeNM0;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_cascadeShadow0Sampler = sampler_state
{
    Texture = g_cascadeNM0;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler cascadeNM1Sampler = sampler_state
{
    Texture = g_cascadeNM1;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler cascadeTM0Sampler = sampler_state
{
    Texture = g_cascadeTM0;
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

sampler cascadeTM1Sampler = sampler_state
{
    Texture = g_cascadeTM1;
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

sampler g_vtAtlasSampler_1 = sampler_state
{
    Texture = g_globalAlbedoMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
    };
};

sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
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

sampler g_vtAtlasSampler = sampler_state
{
    Texture = g_vtAtlas3Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = FXO_MAXANISOTROPY(g_vtColorPassFilter);
        MipLODBias = 0.0;
    };
};

sampler g_vtFrustum0IndirectionTextureSampler = sampler_state
{
    Texture = g_vtFrustum0IndirectionTexture;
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

// fxo_hull_patch_begin
fxo_tess_patch_1 fxo_hull_patch_1(InputPatch<fxo_tess_input_1, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    fxo_tess_patch_1 patchResult;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v2[0].xyzw = vertices[0].field2;
    v2[1].xyzw = vertices[1].field2;
    v2[2].xyzw = vertices[2].field2;
    v3[0].xyz = vertices[0].field3;
    v3[1].xyz = vertices[1].field3;
    v3[2].xyz = vertices[2].field3;

    uint4 fxo_ssa_108_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_117 = (asfloat(uint4(fxo_ssa_108_0.x, fxo_ssa_108_0.x, fxo_ssa_108_0.x, fxo_ssa_108_0.x)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_117_0 = asuint((fxo_precise_117));
    uint fxo_expr_0 = asuint(fxo_ssa_117_0).x;
    precise float4 fxo_precise_125 = (asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_125_0 = asuint((fxo_precise_125));
    uint fxo_expr_1 = asuint(fxo_ssa_125_0).x;
    uint4 fxo_ssa_140_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_149 = (asfloat(uint4(fxo_ssa_140_0.y, fxo_ssa_140_0.y, fxo_ssa_140_0.y, fxo_ssa_140_0.y)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_149_0 = asuint((fxo_precise_149));
    uint fxo_expr_2 = asuint(fxo_ssa_149_0).y;
    precise float4 fxo_precise_157 = (asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_157_0 = asuint((fxo_precise_157));
    uint fxo_expr_3 = asuint(fxo_ssa_157_0).y;
    uint4 fxo_expr_4 = uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1);
    bool4 fxo_expr_5 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_172_0 = ((uint4(asuint(fxo_expr_6).x, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3)))) ? 0xffffffffu : 0u)).y, asuint(fxo_expr_6).x, asuint(fxo_expr_6).x) & uint4(1u, 1u, 0u, 0u)));
    uint4 fxo_ssa_189_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_198 = (asfloat(uint4(fxo_ssa_189_0.y, fxo_ssa_189_0.y, fxo_ssa_189_0.y, fxo_ssa_189_0.y)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_198_0 = asuint((fxo_precise_198));
    uint fxo_expr_7 = asuint(fxo_ssa_198_0).y;
    precise float4 fxo_precise_206 = (asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_206_0 = asuint((fxo_precise_206));
    uint fxo_expr_8 = asuint(fxo_ssa_206_0).y;
    uint4 fxo_expr_9 = uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8);
    bool4 fxo_expr_10 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_9));
    float4 fxo_expr_11 = asfloat((fxo_expr_10) ? 0xffffffffu : 0u);
    uint4 fxo_expr_12 = asuint(fxo_expr_11);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.y, fxo_expr_12.y, fxo_expr_12.y, fxo_expr_12.y);
    uint4 fxo_expr_14 = (fxo_expr_13 & (1u).xxxx);
    uint fxo_expr_15 = fxo_ssa_172_0.y;
    uint4 fxo_expr_16 = uint4(fxo_expr_15, fxo_expr_15, fxo_expr_15, fxo_expr_15);
    uint fxo_expr_17 = fxo_ssa_172_0.x;
    uint4 fxo_expr_18 = uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17);
    uint4 fxo_expr_19 = (fxo_expr_16 + fxo_expr_18);
    uint4 fxo_expr_20 = uint4(fxo_expr_14.y, fxo_expr_14.y, fxo_expr_14.y, fxo_expr_14.y);
    int4 fxo_expr_21 = asint(fxo_expr_19);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    uint4 fxo_expr_23 = (fxo_expr_20 + fxo_expr_22);
    uint4 fxo_ssa_235_0 = asuint((float4(asint(uint4(asint(fxo_expr_23).x, asint(fxo_expr_23).x, asint(fxo_expr_23).x, asint(fxo_expr_23).x)))));
    uint fxo_expr_24 = fxo_ssa_235_0.x;
    uint4 fxo_expr_25 = uint4(fxo_expr_24, fxo_expr_24, fxo_expr_24, fxo_expr_24);
    bool4 fxo_expr_26 = (asfloat(fxo_expr_25) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_27 = asfloat((fxo_expr_26) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_256_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_265 = (asfloat(uint4(fxo_ssa_256_0.z, fxo_ssa_256_0.z, fxo_ssa_256_0.z, fxo_ssa_256_0.z)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_265_0 = asuint((fxo_precise_265));
    precise float4 fxo_precise_273 = (asfloat(uint4(asuint(fxo_ssa_265_0).z, asuint(fxo_ssa_265_0).z, asuint(fxo_ssa_265_0).z, asuint(fxo_ssa_265_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_273_0 = asuint((fxo_precise_273));
    uint4 fxo_ssa_288_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_297 = (asfloat(uint4(fxo_ssa_288_0.w, fxo_ssa_288_0.w, fxo_ssa_288_0.w, fxo_ssa_288_0.w)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_297_0 = asuint((fxo_precise_297));
    precise float4 fxo_precise_305 = (asfloat(uint4(asuint(fxo_ssa_297_0).w, asuint(fxo_ssa_297_0).w, asuint(fxo_ssa_297_0).w, asuint(fxo_ssa_297_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_305_0 = asuint((fxo_precise_305));
    uint4 fxo_expr_28 = asuint(fxo_ssa_273_0);
    uint4 fxo_expr_29 = uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z);
    bool4 fxo_expr_30 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_320_0 = ((uint4(asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_305_0).w, asuint(fxo_ssa_305_0).w, asuint(fxo_ssa_305_0).w, asuint(fxo_ssa_305_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 0u, 1u, 1u)));
    uint4 fxo_ssa_337_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_346 = (asfloat(uint4(fxo_ssa_337_0.w, fxo_ssa_337_0.w, fxo_ssa_337_0.w, fxo_ssa_337_0.w)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_346_0 = asuint((fxo_precise_346));
    precise float4 fxo_precise_354 = (asfloat(uint4(asuint(fxo_ssa_346_0).w, asuint(fxo_ssa_346_0).w, asuint(fxo_ssa_346_0).w, asuint(fxo_ssa_346_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_354_0 = asuint((fxo_precise_354));
    uint4 fxo_expr_32 = asuint(fxo_ssa_354_0);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
    bool4 fxo_expr_34 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_33));
    float4 fxo_expr_35 = asfloat((fxo_expr_34) ? 0xffffffffu : 0u);
    uint4 fxo_expr_36 = asuint(fxo_expr_35);
    uint4 fxo_expr_37 = uint4(fxo_expr_36.w, fxo_expr_36.w, fxo_expr_36.w, fxo_expr_36.w);
    uint4 fxo_expr_38 = (fxo_expr_37 & (1u).xxxx);
    uint fxo_expr_39 = fxo_ssa_320_0.w;
    uint4 fxo_expr_40 = uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39);
    uint fxo_expr_41 = fxo_ssa_320_0.z;
    uint4 fxo_expr_42 = uint4(fxo_expr_41, fxo_expr_41, fxo_expr_41, fxo_expr_41);
    uint4 fxo_expr_43 = (fxo_expr_40 + fxo_expr_42);
    uint4 fxo_expr_44 = uint4(fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w);
    int4 fxo_expr_45 = asint(fxo_expr_43);
    uint4 fxo_expr_46 = uint4(fxo_expr_45.z, fxo_expr_45.z, fxo_expr_45.z, fxo_expr_45.z);
    uint4 fxo_expr_47 = (fxo_expr_44 + fxo_expr_46);
    uint4 fxo_ssa_383_0 = asuint((float4(asint(uint4(asint(fxo_expr_47).z, asint(fxo_expr_47).z, asint(fxo_expr_47).z, asint(fxo_expr_47).z)))));
    uint fxo_expr_48 = fxo_ssa_383_0.z;
    uint4 fxo_expr_49 = uint4(fxo_expr_48, fxo_expr_48, fxo_expr_48, fxo_expr_48);
    bool4 fxo_expr_50 = (asfloat(fxo_expr_49) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_51 = asfloat((fxo_expr_50) ? 0xffffffffu : 0u);
    uint fxo_expr_52 = fxo_ssa_383_0.z;
    uint4 fxo_expr_53 = uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52);
    bool4 fxo_expr_54 = (asfloat(fxo_expr_53) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_55 = asfloat((fxo_expr_54) ? 0xffffffffu : 0u);
    uint4 fxo_expr_56 = asuint(fxo_expr_27);
    uint4 fxo_expr_57 = uint4(fxo_expr_56.x, fxo_expr_56.x, fxo_expr_56.x, fxo_expr_56.x);
    float4 fxo_expr_58 = (asuint(asfloat(fxo_expr_57)) != 0u ? (asfloat(2u)).xxxx : (asfloat(1u)).xxxx);
    uint4 fxo_expr_59 = asuint(fxo_expr_51);
    uint4 fxo_expr_60 = uint4(fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z);
    uint4 fxo_expr_61 = (fxo_expr_60 & (1u).xxxx);
    uint4 fxo_ssa_402_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_55).z, asuint(fxo_expr_55).z, asuint(fxo_expr_55).z, asuint(fxo_expr_55).z))) != 0u ? asfloat(uint4(asuint(fxo_expr_58).y, asuint(fxo_expr_58).y, asuint(fxo_expr_58).y, asuint(fxo_expr_58).y)) : asfloat(uint4(fxo_expr_61.w, fxo_expr_61.w, fxo_expr_61.w, fxo_expr_61.w))));
    uint fxo_expr_62 = fxo_ssa_235_0.x;
    uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
    bool4 fxo_expr_64 = (asfloat(fxo_expr_63) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_65 = asfloat((fxo_expr_64) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_411_0 = ((uint4)(~asuint(uint4(asuint(fxo_expr_65).x, asuint(fxo_expr_65).x, asuint(asfloat(((asfloat(uint4(fxo_ssa_383_0.z, fxo_ssa_383_0.z, fxo_ssa_383_0.z, fxo_ssa_383_0.z)) >= (asfloat(1065353216u)).xxxx)) ? 0xffffffffu : 0u)).z, asuint(fxo_expr_65).x))));
    uint4 fxo_ssa_423_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_432 = (asfloat(uint4(fxo_ssa_423_0.z, fxo_ssa_423_0.z, fxo_ssa_423_0.z, fxo_ssa_423_0.z)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_432_0 = asuint((fxo_precise_432));
    precise float4 fxo_precise_440 = (asfloat(uint4(asuint(fxo_ssa_432_0).z, asuint(fxo_ssa_432_0).z, asuint(fxo_ssa_432_0).z, asuint(fxo_ssa_432_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_440_0 = asuint((fxo_precise_440));
    uint4 fxo_ssa_455_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_464 = (asfloat(uint4(fxo_ssa_455_0.w, fxo_ssa_455_0.w, fxo_ssa_455_0.w, fxo_ssa_455_0.w)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_464_0 = asuint((fxo_precise_464));
    precise float4 fxo_precise_472 = (asfloat(uint4(asuint(fxo_ssa_464_0).w, asuint(fxo_ssa_464_0).w, asuint(fxo_ssa_464_0).w, asuint(fxo_ssa_464_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_472_0 = asuint((fxo_precise_472));
    uint4 fxo_expr_66 = asuint(fxo_ssa_440_0);
    uint4 fxo_expr_67 = uint4(fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z);
    bool4 fxo_expr_68 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_67));
    float4 fxo_expr_69 = asfloat((fxo_expr_68) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_487_0 = ((uint4(asuint(fxo_expr_69).z, asuint(fxo_expr_69).z, asuint(fxo_expr_69).z, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_472_0).w, asuint(fxo_ssa_472_0).w, asuint(fxo_ssa_472_0).w, asuint(fxo_ssa_472_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 0u, 1u, 1u)));
    uint4 fxo_ssa_504_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_513 = (asfloat(uint4(fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_513_0 = asuint((fxo_precise_513));
    precise float4 fxo_precise_521 = (asfloat(uint4(asuint(fxo_ssa_513_0).w, asuint(fxo_ssa_513_0).w, asuint(fxo_ssa_513_0).w, asuint(fxo_ssa_513_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_521_0 = asuint((fxo_precise_521));
    uint4 fxo_expr_70 = asuint(fxo_ssa_521_0);
    uint4 fxo_expr_71 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
    bool4 fxo_expr_72 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_71));
    float4 fxo_expr_73 = asfloat((fxo_expr_72) ? 0xffffffffu : 0u);
    uint4 fxo_expr_74 = asuint(fxo_expr_73);
    uint4 fxo_expr_75 = uint4(fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w);
    uint4 fxo_expr_76 = (fxo_expr_75 & (1u).xxxx);
    uint fxo_expr_77 = fxo_ssa_487_0.w;
    uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
    uint fxo_expr_79 = fxo_ssa_487_0.z;
    uint4 fxo_expr_80 = uint4(fxo_expr_79, fxo_expr_79, fxo_expr_79, fxo_expr_79);
    uint4 fxo_expr_81 = (fxo_expr_78 + fxo_expr_80);
    uint4 fxo_expr_82 = uint4(fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w);
    int4 fxo_expr_83 = asint(fxo_expr_81);
    uint4 fxo_expr_84 = uint4(fxo_expr_83.z, fxo_expr_83.z, fxo_expr_83.z, fxo_expr_83.z);
    uint4 fxo_expr_85 = (fxo_expr_82 + fxo_expr_84);
    uint4 fxo_ssa_550_0 = asuint((float4(asint(uint4(asint(fxo_expr_85).z, asint(fxo_expr_85).z, asint(fxo_expr_85).z, asint(fxo_expr_85).z)))));
    uint fxo_expr_86 = fxo_ssa_550_0.z;
    uint4 fxo_expr_87 = uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86);
    bool4 fxo_expr_88 = (asfloat(fxo_expr_87) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_89 = asfloat((fxo_expr_88) ? 0xffffffffu : 0u);
    uint fxo_expr_90 = fxo_ssa_550_0.z;
    uint4 fxo_expr_91 = uint4(fxo_expr_90, fxo_expr_90, fxo_expr_90, fxo_expr_90);
    bool4 fxo_expr_92 = (asfloat(fxo_expr_91) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_93 = asfloat((fxo_expr_92) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_571_0 = ((uint4)(~asuint(uint4(asuint(fxo_expr_93).z, asuint(fxo_expr_93).z, asuint(fxo_expr_93).z, asuint(fxo_expr_93).z))));
    uint fxo_expr_94 = fxo_ssa_411_0.z;
    uint4 fxo_expr_95 = uint4(fxo_expr_94, fxo_expr_94, fxo_expr_94, fxo_expr_94);
    uint fxo_expr_96 = fxo_ssa_411_0.x;
    uint4 fxo_expr_97 = uint4(fxo_expr_96, fxo_expr_96, fxo_expr_96, fxo_expr_96);
    uint4 fxo_expr_98 = (asuint(fxo_expr_95) | asuint(fxo_expr_97));
    uint fxo_expr_99 = fxo_ssa_411_0.z;
    uint4 fxo_expr_100 = uint4(fxo_expr_99, fxo_expr_99, fxo_expr_99, fxo_expr_99);
    uint fxo_expr_101 = fxo_ssa_411_0.x;
    uint4 fxo_expr_102 = uint4(fxo_expr_101, fxo_expr_101, fxo_expr_101, fxo_expr_101);
    uint4 fxo_expr_103 = (asuint(fxo_expr_100) | asuint(fxo_expr_102));
    uint4 fxo_expr_104 = asuint(fxo_expr_89);
    uint4 fxo_expr_105 = uint4(fxo_expr_104.z, fxo_expr_104.z, fxo_expr_104.z, fxo_expr_104.z);
    float4 fxo_expr_106 = (asuint(asfloat(fxo_expr_105)) != 0u ? (asfloat(3u)).xxxx : (asfloat(2u)).xxxx);
    uint4 fxo_ssa_583_0 = asuint((asuint(asfloat(uint4(fxo_expr_103.x, fxo_expr_103.x, fxo_expr_103.x, fxo_expr_103.x))) != 0u ? asfloat(uint4(fxo_ssa_402_0.y, fxo_ssa_402_0.y, fxo_ssa_402_0.y, fxo_ssa_402_0.y)) : asfloat(uint4(asuint(fxo_expr_106).w, asuint(fxo_expr_106).w, asuint(fxo_expr_106).w, asuint(fxo_expr_106).w))));
    uint4 fxo_ssa_592_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_601 = (asfloat(uint4(fxo_ssa_592_0.y, fxo_ssa_592_0.y, fxo_ssa_592_0.y, fxo_ssa_592_0.y)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_601_0 = asuint((fxo_precise_601));
    precise float4 fxo_precise_609 = (asfloat(uint4(asuint(fxo_ssa_601_0).y, asuint(fxo_ssa_601_0).y, asuint(fxo_ssa_601_0).y, asuint(fxo_ssa_601_0).y)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_609_0 = asuint((fxo_precise_609));
    uint4 fxo_ssa_624_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_633 = (asfloat(uint4(fxo_ssa_624_0.w, fxo_ssa_624_0.w, fxo_ssa_624_0.w, fxo_ssa_624_0.w)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_633_0 = asuint((fxo_precise_633));
    precise float4 fxo_precise_641 = (asfloat(uint4(asuint(fxo_ssa_633_0).w, asuint(fxo_ssa_633_0).w, asuint(fxo_ssa_633_0).w, asuint(fxo_ssa_633_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_641_0 = asuint((fxo_precise_641));
    uint4 fxo_expr_107 = asuint(fxo_ssa_609_0);
    uint4 fxo_expr_108 = uint4(fxo_expr_107.y, fxo_expr_107.y, fxo_expr_107.y, fxo_expr_107.y);
    bool4 fxo_expr_109 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_108));
    float4 fxo_expr_110 = asfloat((fxo_expr_109) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_656_0 = ((uint4(asuint(fxo_expr_110).y, asuint(fxo_expr_110).y, asuint(fxo_expr_110).y, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_641_0).w, asuint(fxo_ssa_641_0).w, asuint(fxo_ssa_641_0).w, asuint(fxo_ssa_641_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 1u, 0u, 1u)));
    uint4 fxo_ssa_673_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_682 = (asfloat(uint4(fxo_ssa_673_0.w, fxo_ssa_673_0.w, fxo_ssa_673_0.w, fxo_ssa_673_0.w)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_682_0 = asuint((fxo_precise_682));
    precise float4 fxo_precise_690 = (asfloat(uint4(asuint(fxo_ssa_682_0).w, asuint(fxo_ssa_682_0).w, asuint(fxo_ssa_682_0).w, asuint(fxo_ssa_682_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_690_0 = asuint((fxo_precise_690));
    uint4 fxo_expr_111 = asuint(fxo_ssa_690_0);
    uint4 fxo_expr_112 = uint4(fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w);
    bool4 fxo_expr_113 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_112));
    float4 fxo_expr_114 = asfloat((fxo_expr_113) ? 0xffffffffu : 0u);
    uint4 fxo_expr_115 = asuint(fxo_expr_114);
    uint4 fxo_expr_116 = uint4(fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w);
    uint4 fxo_expr_117 = (fxo_expr_116 & (1u).xxxx);
    uint fxo_expr_118 = fxo_ssa_656_0.w;
    uint4 fxo_expr_119 = uint4(fxo_expr_118, fxo_expr_118, fxo_expr_118, fxo_expr_118);
    uint fxo_expr_120 = fxo_ssa_656_0.y;
    uint4 fxo_expr_121 = uint4(fxo_expr_120, fxo_expr_120, fxo_expr_120, fxo_expr_120);
    uint4 fxo_expr_122 = (fxo_expr_119 + fxo_expr_121);
    uint4 fxo_expr_123 = uint4(fxo_expr_117.w, fxo_expr_117.w, fxo_expr_117.w, fxo_expr_117.w);
    int4 fxo_expr_124 = asint(fxo_expr_122);
    uint4 fxo_expr_125 = uint4(fxo_expr_124.y, fxo_expr_124.y, fxo_expr_124.y, fxo_expr_124.y);
    uint4 fxo_expr_126 = (fxo_expr_123 + fxo_expr_125);
    uint4 fxo_ssa_719_0 = asuint((float4(asint(uint4(asint(fxo_expr_126).y, asint(fxo_expr_126).y, asint(fxo_expr_126).y, asint(fxo_expr_126).y)))));
    uint fxo_expr_127 = fxo_ssa_719_0.y;
    uint4 fxo_expr_128 = uint4(fxo_expr_127, fxo_expr_127, fxo_expr_127, fxo_expr_127);
    bool4 fxo_expr_129 = (asfloat(fxo_expr_128) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_130 = asfloat((fxo_expr_129) ? 0xffffffffu : 0u);
    uint fxo_expr_131 = fxo_ssa_571_0.z;
    uint4 fxo_expr_132 = uint4(fxo_expr_131, fxo_expr_131, fxo_expr_131, fxo_expr_131);
    uint4 fxo_expr_133 = uint4(fxo_expr_98.x, fxo_expr_98.x, fxo_expr_98.x, fxo_expr_98.x);
    uint4 fxo_expr_134 = (asuint(fxo_expr_132) | asuint(fxo_expr_133));
    uint4 fxo_expr_135 = asuint(fxo_expr_130);
    uint4 fxo_expr_136 = uint4(fxo_expr_135.y, fxo_expr_135.y, fxo_expr_135.y, fxo_expr_135.y);
    float4 fxo_expr_137 = (asuint(asfloat(fxo_expr_136)) != 0u ? (asfloat(4u)).xxxx : (asfloat(3u)).xxxx);
    uint4 fxo_ssa_740_0 = asuint((asuint(asfloat(uint4(fxo_expr_134.z, fxo_expr_134.z, fxo_expr_134.z, fxo_expr_134.z))) != 0u ? asfloat(uint4(fxo_ssa_583_0.x, fxo_ssa_583_0.x, fxo_ssa_583_0.x, fxo_ssa_583_0.x)) : asfloat(uint4(asuint(fxo_expr_137).y, asuint(fxo_expr_137).y, asuint(fxo_expr_137).y, asuint(fxo_expr_137).y))));
    uint fxo_expr_138 = fxo_ssa_740_0.x;
    uint4 fxo_expr_139 = uint4(fxo_expr_138, fxo_expr_138, fxo_expr_138, fxo_expr_138);
    bool4 fxo_expr_140 = (asint(fxo_expr_139) == asint((4u).xxxx));
    float4 fxo_expr_141 = asfloat((fxo_expr_140) ? 0xffffffffu : 0u);
    precise float4 fxo_precise_763 = saturate(((asfloat(1092616192u)).xxxx * v3[0].yyyy));
    uint4 fxo_ssa_763_0 = asuint((fxo_precise_763));
    precise float4 fxo_precise_771 = mad(asfloat(uint4(asuint(fxo_ssa_763_0).y, asuint(fxo_ssa_763_0).y, asuint(fxo_ssa_763_0).y, asuint(fxo_ssa_763_0).y)), (asfloat(3221225472u)).xxxx, (asfloat(1077936128u)).xxxx);
    uint4 fxo_ssa_771_0 = asuint((fxo_precise_771));
    uint4 fxo_expr_142 = asuint(fxo_ssa_763_0);
    uint4 fxo_expr_143 = uint4(fxo_expr_142.y, fxo_expr_142.y, fxo_expr_142.y, fxo_expr_142.y);
    precise float4 fxo_precise_780 = (asfloat(fxo_expr_143) * asfloat(fxo_expr_143));
    uint4 fxo_ssa_780_0 = asuint((fxo_precise_780));
    precise float4 fxo_precise_787 = (asfloat(uint4(asuint(fxo_ssa_780_0).y, asuint(fxo_ssa_780_0).y, asuint(fxo_ssa_780_0).y, asuint(fxo_ssa_780_0).y)) * asfloat(uint4(asuint(fxo_ssa_771_0).z, asuint(fxo_ssa_771_0).z, asuint(fxo_ssa_771_0).z, asuint(fxo_ssa_771_0).z)));
    uint4 fxo_ssa_787_0 = asuint((fxo_precise_787));
    precise float4 fxo_precise_794 = saturate(((asfloat(1092616192u)).xxxx * v3[1].yyyy));
    uint4 fxo_ssa_794_0 = asuint((fxo_precise_794));
    precise float4 fxo_precise_802 = mad(asfloat(uint4(asuint(fxo_ssa_794_0).z, asuint(fxo_ssa_794_0).z, asuint(fxo_ssa_794_0).z, asuint(fxo_ssa_794_0).z)), (asfloat(3221225472u)).xxxx, (asfloat(1077936128u)).xxxx);
    uint4 fxo_ssa_802_0 = asuint((fxo_precise_802));
    uint4 fxo_expr_144 = asuint(fxo_ssa_794_0);
    uint4 fxo_expr_145 = uint4(fxo_expr_144.z, fxo_expr_144.z, fxo_expr_144.z, fxo_expr_144.z);
    precise float4 fxo_precise_811 = (asfloat(fxo_expr_145) * asfloat(fxo_expr_145));
    uint4 fxo_ssa_811_0 = asuint((fxo_precise_811));
    precise float4 fxo_precise_818 = mad(asfloat(uint4(asuint(fxo_ssa_802_0).w, asuint(fxo_ssa_802_0).w, asuint(fxo_ssa_802_0).w, asuint(fxo_ssa_802_0).w)), asfloat(uint4(asuint(fxo_ssa_811_0).z, asuint(fxo_ssa_811_0).z, asuint(fxo_ssa_811_0).z, asuint(fxo_ssa_811_0).z)), asfloat(uint4(asuint(fxo_ssa_787_0).y, asuint(fxo_ssa_787_0).y, asuint(fxo_ssa_787_0).y, asuint(fxo_ssa_787_0).y)));
    uint4 fxo_ssa_818_0 = asuint((fxo_precise_818));
    precise float4 fxo_precise_827 = (asfloat(uint4(asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_827_0 = asuint((fxo_precise_827));
    precise float4 fxo_precise_834 = (v3[2].xxxx + v3[1].xxxx);
    uint4 fxo_ssa_834_0 = asuint((fxo_precise_834));
    precise float4 fxo_precise_843 = (asfloat(uint4(asuint(fxo_ssa_834_0).z, asuint(fxo_ssa_834_0).z, asuint(fxo_ssa_834_0).z, asuint(fxo_ssa_834_0).z)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_843_0 = asuint((fxo_precise_843));
    precise float4 fxo_precise_850 = (v3[0].xxxx + v3[2].xxxx);
    uint4 fxo_ssa_850_0 = asuint((fxo_precise_850));
    precise float4 fxo_precise_859 = (asfloat(uint4(asuint(fxo_ssa_850_0).z, asuint(fxo_ssa_850_0).z, asuint(fxo_ssa_850_0).z, asuint(fxo_ssa_850_0).z)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_859_0 = asuint((fxo_precise_859));
    precise float4 fxo_precise_866 = (v3[1].xxxx + v3[0].xxxx);
    uint4 fxo_ssa_866_0 = asuint((fxo_precise_866));
    precise float4 fxo_precise_875 = (asfloat(uint4(asuint(fxo_ssa_866_0).z, asuint(fxo_ssa_866_0).z, asuint(fxo_ssa_866_0).z, asuint(fxo_ssa_866_0).z)) + v3[2].xxxx);
    uint4 fxo_ssa_875_0 = asuint((fxo_precise_875));
    precise float4 fxo_precise_883 = (asfloat(uint4(asuint(fxo_ssa_866_0).z, asuint(fxo_ssa_866_0).z, asuint(fxo_ssa_866_0).z, asuint(fxo_ssa_875_0).w)) * float4(asfloat(0u), asfloat(0u), asfloat(1056964608u), asfloat(1051372203u)));
    uint4 fxo_ssa_883_0 = asuint((fxo_precise_883));
    uint4 fxo_ssa_893_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_ssa_843_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_883_0).z, asuint(fxo_ssa_883_0).w))) < float4(asfloat(981668463u), asfloat(981668463u), asfloat(981668463u), asfloat(981668463u)))) ? 0xffffffffu : 0u)));
    precise float4 fxo_precise_914 = mad(asfloat((fxo_ssa_893_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).zzzz), (-asfloat(uint4(asuint(fxo_ssa_827_0).y, asuint(fxo_ssa_827_0).y, asuint(fxo_ssa_827_0).y, asuint(fxo_ssa_827_0).y))), asfloat(uint4(asuint(fxo_ssa_827_0).y, asuint(fxo_ssa_827_0).y, asuint(fxo_ssa_827_0).y, asuint(fxo_ssa_827_0).y)));
    uint4 fxo_ssa_914_0 = asuint((fxo_precise_914));
    precise float4 fxo_precise_924 = saturate(((asfloat(1092616192u)).xxxx * v3[2].yyyy));
    uint4 fxo_ssa_924_0 = asuint((fxo_precise_924));
    precise float4 fxo_precise_932 = mad(asfloat(uint4(asuint(fxo_ssa_924_0).y, asuint(fxo_ssa_924_0).y, asuint(fxo_ssa_924_0).y, asuint(fxo_ssa_924_0).y)), (asfloat(3221225472u)).xxxx, (asfloat(1077936128u)).xxxx);
    uint4 fxo_ssa_932_0 = asuint((fxo_precise_932));
    uint4 fxo_expr_146 = asuint(fxo_ssa_924_0);
    uint4 fxo_expr_147 = uint4(fxo_expr_146.y, fxo_expr_146.y, fxo_expr_146.y, fxo_expr_146.y);
    precise float4 fxo_precise_941 = (asfloat(fxo_expr_147) * asfloat(fxo_expr_147));
    uint4 fxo_ssa_941_0 = asuint((fxo_precise_941));
    precise float4 fxo_precise_948 = mad(asfloat(uint4(asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z)), asfloat(uint4(asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y)), asfloat(uint4(asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x)));
    uint4 fxo_ssa_948_0 = asuint((fxo_precise_948));
    precise float4 fxo_precise_957 = (asfloat(uint4(asuint(fxo_ssa_948_0).x, asuint(fxo_ssa_948_0).x, asuint(fxo_ssa_948_0).x, asuint(fxo_ssa_948_0).x)) * (asfloat(1051372203u)).xxxx);
    uint4 fxo_ssa_957_0 = asuint((fxo_precise_957));
    precise float4 fxo_precise_964 = mad(asfloat((fxo_ssa_893_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).wwww), (-asfloat(uint4(asuint(fxo_ssa_957_0).x, asuint(fxo_ssa_957_0).x, asuint(fxo_ssa_957_0).x, asuint(fxo_ssa_957_0).x))), asfloat(uint4(asuint(fxo_ssa_957_0).x, asuint(fxo_ssa_957_0).x, asuint(fxo_ssa_957_0).x, asuint(fxo_ssa_957_0).x)));
    uint4 fxo_ssa_964_0 = asuint((fxo_precise_964));
    precise float4 fxo_precise_974 = mad(asfloat(uint4(asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z)), asfloat(uint4(asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y)), asfloat(uint4(asuint(fxo_ssa_787_0).y, asuint(fxo_ssa_787_0).y, asuint(fxo_ssa_787_0).y, asuint(fxo_ssa_787_0).y)));
    uint4 fxo_ssa_974_0 = asuint((fxo_precise_974));
    precise float4 fxo_precise_983 = (asfloat(uint4(asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).y)) * asfloat(uint4(asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z, asuint(fxo_ssa_932_0).z)));
    uint4 fxo_ssa_983_0 = asuint((fxo_precise_983));
    precise float4 fxo_precise_990 = mad(asfloat(uint4(asuint(fxo_ssa_802_0).w, asuint(fxo_ssa_802_0).w, asuint(fxo_ssa_802_0).w, asuint(fxo_ssa_802_0).w)), asfloat(uint4(asuint(fxo_ssa_811_0).z, asuint(fxo_ssa_811_0).z, asuint(fxo_ssa_811_0).z, asuint(fxo_ssa_811_0).z)), asfloat(uint4(asuint(fxo_ssa_983_0).x, asuint(fxo_ssa_983_0).x, asuint(fxo_ssa_983_0).x, asuint(fxo_ssa_983_0).x)));
    uint4 fxo_ssa_990_0 = asuint((fxo_precise_990));
    precise float4 fxo_precise_999 = (asfloat(uint4(asuint(fxo_ssa_974_0).y, asuint(fxo_ssa_974_0).y, asuint(fxo_ssa_990_0).z, asuint(fxo_ssa_974_0).y)) * float4(asfloat(0u), asfloat(1056964608u), asfloat(1056964608u), asfloat(0u)));
    uint4 fxo_ssa_999_0 = asuint((fxo_precise_999));
    precise float4 fxo_precise_1009 = mad(asfloat((fxo_ssa_893_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xxxx), (-asfloat(uint4(asuint(fxo_ssa_999_0).z, asuint(fxo_ssa_999_0).z, asuint(fxo_ssa_999_0).z, asuint(fxo_ssa_999_0).z))), asfloat(uint4(asuint(fxo_ssa_999_0).z, asuint(fxo_ssa_999_0).z, asuint(fxo_ssa_999_0).z, asuint(fxo_ssa_999_0).z)));
    uint4 fxo_ssa_1009_0 = asuint((fxo_precise_1009));
    precise float4 fxo_precise_1019 = mad(asfloat((fxo_ssa_893_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).yyyy), (-asfloat(uint4(asuint(fxo_ssa_999_0).y, asuint(fxo_ssa_999_0).y, asuint(fxo_ssa_999_0).y, asuint(fxo_ssa_999_0).y))), asfloat(uint4(asuint(fxo_ssa_999_0).y, asuint(fxo_ssa_999_0).y, asuint(fxo_ssa_999_0).y, asuint(fxo_ssa_999_0).y)));
    uint4 fxo_ssa_1019_0 = asuint((fxo_precise_1019));
    precise float4 fxo_precise_1029 = saturate((asfloat(uint4(asuint(fxo_ssa_843_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_883_0).z, asuint(fxo_ssa_883_0).w)) + asfloat(uint4(asuint(fxo_ssa_1009_0).x, asuint(fxo_ssa_1019_0).y, asuint(fxo_ssa_914_0).z, asuint(fxo_ssa_964_0).w))));
    precise float4 fxo_precise_1036 = (asfloat(uint4(asuint(fxo_ssa_843_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_883_0).z, asuint(fxo_ssa_883_0).w)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    precise float4 fxo_precise_1044 = (fxo_precise_1029 * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    precise float4 fxo_precise_1052 = (v0[2].wwww + v0[1].wwww);
    uint4 fxo_ssa_1052_0 = asuint((fxo_precise_1052));
    precise float4 fxo_precise_1061 = (asfloat(uint4(asuint(fxo_ssa_1052_0).y, asuint(fxo_ssa_1052_0).y, asuint(fxo_ssa_1052_0).y, asuint(fxo_ssa_1052_0).y)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_1061_0 = asuint((fxo_precise_1061));
    precise float4 fxo_precise_1069 = (asfloat(uint4(asuint(fxo_ssa_1061_0).y, asuint(fxo_ssa_1061_0).y, asuint(fxo_ssa_1061_0).y, asuint(fxo_ssa_1061_0).y)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_1069_0 = asuint((fxo_precise_1069));
    precise float4 fxo_precise_1076 = (v0[0].wwww + v0[2].wwww);
    uint4 fxo_ssa_1076_0 = asuint((fxo_precise_1076));
    precise float4 fxo_precise_1085 = (asfloat(uint4(asuint(fxo_ssa_1076_0).y, asuint(fxo_ssa_1076_0).y, asuint(fxo_ssa_1076_0).y, asuint(fxo_ssa_1076_0).y)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_1085_0 = asuint((fxo_precise_1085));
    precise float4 fxo_precise_1093 = (asfloat(uint4(asuint(fxo_ssa_1085_0).y, asuint(fxo_ssa_1085_0).y, asuint(fxo_ssa_1085_0).y, asuint(fxo_ssa_1085_0).y)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_1093_0 = asuint((fxo_precise_1093));
    precise float4 fxo_precise_1100 = (v0[1].wwww + v0[0].wwww);
    uint4 fxo_ssa_1100_0 = asuint((fxo_precise_1100));
    precise float4 fxo_precise_1109 = (asfloat(uint4(asuint(fxo_ssa_1100_0).y, asuint(fxo_ssa_1100_0).y, asuint(fxo_ssa_1100_0).y, asuint(fxo_ssa_1100_0).y)) + v0[2].wwww);
    uint4 fxo_ssa_1109_0 = asuint((fxo_precise_1109));
    precise float4 fxo_precise_1117 = (asfloat(uint4(asuint(fxo_ssa_1100_0).y, asuint(fxo_ssa_1100_0).y, asuint(fxo_ssa_1100_0).y, asuint(fxo_ssa_1100_0).y)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_1117_0 = asuint((fxo_precise_1117));
    precise float4 fxo_precise_1125 = (asfloat(uint4(asuint(fxo_ssa_1117_0).y, asuint(fxo_ssa_1117_0).y, asuint(fxo_ssa_1117_0).y, asuint(fxo_ssa_1117_0).y)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_1125_0 = asuint((fxo_precise_1125));
    precise float4 fxo_precise_1132 = (asfloat(uint4(asuint(fxo_ssa_1109_0).z, asuint(fxo_ssa_1109_0).z, asuint(fxo_ssa_1109_0).z, asuint(fxo_ssa_1109_0).z)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_1132_0 = asuint((fxo_precise_1132));
    precise float4 fxo_precise_1140 = (asfloat(uint4(asuint(fxo_ssa_1132_0).y, asuint(fxo_ssa_1132_0).y, asuint(fxo_ssa_1132_0).y, asuint(fxo_ssa_1132_0).y)) * (asfloat(1051260355u)).xxxx);
    uint4 fxo_ssa_1140_0 = asuint((fxo_precise_1140));
    uint4 fxo_ssa_1147_0 = asuint((min(fxo_precise_1044, asfloat(uint4(asuint(fxo_ssa_1069_0).x, asuint(fxo_ssa_1093_0).y, asuint(fxo_ssa_1125_0).z, asuint(fxo_ssa_1140_0).w)))));
    uint4 fxo_ssa_1154_0 = asuint((min(fxo_precise_1036, asfloat(uint4(asuint(fxo_ssa_1069_0).x, asuint(fxo_ssa_1093_0).y, asuint(fxo_ssa_1125_0).z, asuint(fxo_ssa_1140_0).w)))));
    uint4 fxo_ssa_1161_0 = asuint((asuint(float4(asfloat((g_enableLocalAdaptiveDetalization) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(fxo_ssa_1147_0) : asfloat(fxo_ssa_1154_0)));
    uint4 fxo_ssa_1171_0 = asuint((max(asfloat(fxo_ssa_1161_0), float4(asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u)))));
    uint4 fxo_expr_148 = asuint(fxo_expr_141);
    uint4 fxo_expr_149 = uint4(fxo_expr_148.x, fxo_expr_148.x, fxo_expr_148.x, fxo_expr_148.x);
    uint4 fxo_expr_150 = (fxo_expr_149 & (1065353216u).xxxx);
    precise float4 fxo_precise_1181 = (asfloat(uint4(fxo_expr_150.x, fxo_expr_150.x, fxo_expr_150.x, fxo_expr_150.x)) * asfloat(fxo_ssa_1171_0));
    uint4 fxo_ssa_1188_0 = asuint((min(fxo_precise_1181, float4(asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u)))));
    r0.xyzw = fxo_ssa_1188_0.xyzw;
    r1.xyzw = fxo_ssa_1171_0.xyzw;
    r2.xyzw = fxo_ssa_1154_0.xyzw;
    r3.x = asuint(fxo_ssa_1069_0).x;
    r3.y = asuint(fxo_ssa_1093_0).y;
    r3.z = asuint(fxo_ssa_1125_0).z;
    r3.w = asuint(fxo_ssa_1140_0).w;
    r4.x = asuint(fxo_ssa_1009_0).x;
    r4.y = asuint(fxo_ssa_1019_0).y;
    r4.z = asuint(fxo_ssa_914_0).z;
    r4.w = asuint(fxo_ssa_964_0).w;
    o0.x = (asfloat(r0.xxxx)).x;
    o1.x = (asfloat(r0.yyyy)).x;
    o2.x = (asfloat(r0.zzzz)).x;
    o3.x = (asfloat(r0.wwww)).x;
    patchResult.SV_TessFactor[0] = o0.x;
    patchResult.SV_TessFactor[1] = o1.x;
    patchResult.SV_TessFactor[2] = o2.x;
    patchResult.SV_InsideTessFactor[0] = o3.x;
    return patchResult;

}
// fxo_hull_patch_end
struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 texcoord0 : TEXCOORD0;
    uint sv_instanceid0 : SV_InstanceID0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    bool condition = 0 < g_cascadesCount;
    float2 value1 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value2 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value2.y * (value1.y * (value2.x * value1.x));
    bool condition1 = condition && product * product == 0.0;
    int value3 = condition1 ? 1 : 0;
    bool condition2 = value3 < g_cascadesCount && condition1;
    float2 value4 = max(sum1 - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value5 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value5.y * (value4.y * (value5.x * value4.x));
    float4 value6 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    float cascadeHM0X;

    if (!((condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value3) != 0))
    {
        float2 ratio = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }

    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum2 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value7 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value8 = max(sum1 - value7.xy, 0.0);
    float2 value9 = max(value7.zw - sum1, 0.0);
    float product2 = value9.y * (value8.y * (value9.x * value8.x));

    output.sv_position0 = float4(transformed.xy, product2 * product2 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord1 = float2(sum2.x, 1.0 - sum2.y);
    output.texcoord2 = float4(sum1.x, cascadeHM0X, sum1.y, 0.0);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool VtIsReady)
{
    PS_OUTPUT output;
    bool condition = 0 < g_cascadesCount;
    float2 value = max(input.texcoord0.xz - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value1 = max(g_cascadeDesc[0].bound.zw - input.texcoord0.xz, 0.0);
    float product = value1.y * (value.y * (value1.x * value.x));
    bool condition1 = condition && product * product == 0.0;
    int value2 = condition1 ? 1 : 0;
    bool condition2 = value2 < g_cascadesCount && condition1;
    float2 value3 = max(input.texcoord0.xz - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value4 = max(g_cascadeDesc[1].bound.zw - input.texcoord0.xz, 0.0);
    float product1 = value4.y * (value3.y * (value3.x * value4.x));
    float4 value5 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    uint value6 = condition2 ? (product1 * product1 == 0.0 ? 2u : 1u) : uint(value2);
    bool condition3 = value6 != 0u;
    float cascadeNM0X, value7;
    float2 sum;

    if (!condition3)
    {
        float2 ratio = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, 1.0 - ratio.y));

        sum = cascadeNM0Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM0Sample.x;
        value7 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        float2 ratio1 = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio1.x, 1.0 - ratio1.y));

        sum = cascadeNM1Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM1Sample.x;
        value7 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }

    float value32, value43, value33, value30, value45, value42, value31, value44;
    int value37, value38, value34, value35, value36, value39, value40, value41;

    if (!condition3)
    {
        float2 ratio2 = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float sum1 = 1.0 - ratio2.y;
        float product2 = ratio2.x * g_cascadeTMSize.x;
        float product3 = sum1 * g_cascadeTMSize.y;
        float2 ratio3 = 1.0 / g_cascadeTMSize.xy;
        float value8 = floor(product2);
        float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
            float4(float2(ratio3.x * (value8 + 0.5), ratio3.y * (floor(product3) + 0.5)), 0.0, 0.0));
        float2 product4 = ratio3.x * (floor(ratio2.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product5 = ratio3.y * (floor(sum1 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.x, product5.x), 0.0, 0.0));
        float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.y, product5.y), 0.0, 0.0));
        float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.x, product5.y), 0.0, 0.0));
        float value9 = floor(cascadeTM0Sample.x * 255.9961);
        float value10 = floor(cascadeTM0Sample1.x * 255.9961);
        float value11 = floor(cascadeTM0Sample2.x * 255.9961);
        float value12 = floor(cascadeTM0Sample3.x * 255.9961);
        float sum2 = cascadeTM0Sample.x * 65535.0 - value9 * 256.0;
        float sum3 = cascadeTM0Sample1.x * 65535.0 - value10 * 256.0;
        float sum4 = cascadeTM0Sample2.x * 65535.0 - value11 * 256.0;
        float sum5 = cascadeTM0Sample3.x * 65535.0 - value12 * 256.0;
        float value13 = floor(sum2 * 0.0625);
        float value14 = floor(sum3 * 0.0625);
        float value15 = floor(sum4 * 0.0625);
        float value16 = floor(sum5 * 0.0625);
        float value17 = frac(product2);
        float value18 = frac(product3);
        float sum6 = 1.0 - value18;
        float sum7 = 1.0 - value17;
        float product6 = sum6 * sum7;
        float product7 = value17 * sum6;
        float product8 = value18 * sum7;
        float product9 = value18 * value17;

        value32 = (1.0 - value11 * 0.003921569) * product8;
        value37 = int(sum5 - value16 * 16.0);
        value38 = int(value13);
        value43 = value10 * 0.003921569 * product7;
        value33 = (1.0 - value12 * 0.003921569) * product9;
        value30 = (1.0 - value9 * 0.003921569) * product6;
        value45 = value12 * 0.003921569 * product9;
        value42 = value9 * 0.003921569 * product6;
        value34 = int(sum2 - value13 * 16.0);
        value35 = int(sum3 - value14 * 16.0);
        value36 = int(sum4 - value15 * 16.0);
        value31 = (1.0 - value10 * 0.003921569) * product7;
        value39 = int(value14);
        value40 = int(value15);
        value41 = int(value16);
        value44 = value11 * 0.003921569 * product8;
    }
    else
    {
        float2 ratio4 = (input.texcoord0.xz - value5.xy) / (value5.zw - value5.xy);
        float sum8 = 1.0 - ratio4.y;
        float product10 = ratio4.x * g_cascadeTMSize.x;
        float product11 = sum8 * g_cascadeTMSize.y;
        float2 ratio5 = 1.0 / g_cascadeTMSize.xy;
        float value19 = floor(product10);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio5.x * (value19 + 0.5), ratio5.y * (floor(product11) + 0.5)), 0.0, 0.0));
        float2 product12 = ratio5.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product13 = ratio5.y * (floor(sum8 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product12.x, product13.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product12.y, product13.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product12.x, product13.y), 0.0, 0.0));
        float value20 = floor(cascadeTM1Sample.x * 255.9961);
        float value21 = floor(cascadeTM1Sample1.x * 255.9961);
        float value22 = floor(cascadeTM1Sample2.x * 255.9961);
        float value23 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum9 = cascadeTM1Sample.x * 65535.0 - value20 * 256.0;
        float sum10 = cascadeTM1Sample1.x * 65535.0 - value21 * 256.0;
        float sum11 = cascadeTM1Sample2.x * 65535.0 - value22 * 256.0;
        float sum12 = cascadeTM1Sample3.x * 65535.0 - value23 * 256.0;
        float value24 = floor(sum9 * 0.0625);
        float value25 = floor(sum10 * 0.0625);
        float value26 = floor(sum11 * 0.0625);
        float value27 = floor(sum12 * 0.0625);
        float value28 = frac(product10);
        float value29 = frac(product11);
        float sum13 = 1.0 - value29;
        float sum14 = 1.0 - value28;
        float product14 = sum13 * sum14;
        float product15 = value28 * sum13;
        float product16 = value29 * sum14;
        float product17 = value29 * value28;

        value32 = (1.0 - value22 * 0.003921569) * product16;
        value37 = int(sum12 - value27 * 16.0);
        value38 = int(value24);
        value43 = product15 * (value21 * 0.003921569);
        value33 = (1.0 - value23 * 0.003921569) * product17;
        value30 = (1.0 - value20 * 0.003921569) * product14;
        value45 = product17 * (value23 * 0.003921569);
        value42 = product14 * (value20 * 0.003921569);
        value34 = int(sum9 - value24 * 16.0);
        value35 = int(sum10 - value25 * 16.0);
        value36 = int(sum11 - value26 * 16.0);
        value31 = (1.0 - value21 * 0.003921569) * product15;
        value39 = int(value25);
        value40 = int(value26);
        value41 = int(value27);
        value44 = product16 * (value22 * 0.003921569);
    }

    float2 tileScale = g_cascadeDesc[value6].tileScale.xy;
    float sum15 = g_outlandTileBorderSize.z * frac((input.texcoord0.x - value5.x) / tileScale.x)
        + g_outlandTileBorderSize.x;
    float sum16 = g_outlandTileBorderSize.w * frac((value5.w - input.texcoord0.z) / tileScale.y)
        + g_outlandTileBorderSize.y;
    float4 outlandTileSetSample = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value34)));
    float product18 = max(outlandTileSetSample.w, 0.003921569) * value42;
    float4 outlandTileSetSample1 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value35)));
    float product19 = max(outlandTileSetSample1.w, 0.003921569) * value43;
    float4 outlandTileSetSample2 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value36)));
    float product20 = max(outlandTileSetSample2.w, 0.003921569) * value44;
    float4 outlandTileSetSample3 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value37)));
    float product21 = max(outlandTileSetSample3.w, 0.003921569) * value45;
    float4 outlandTileSetSample4 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value38)));
    float product22 = max(outlandTileSetSample4.w, 0.003921569) * value30;
    float4 outlandTileSetSample5 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value39)));
    float product23 = max(outlandTileSetSample5.w, 0.003921569) * value31;
    float4 outlandTileSetSample6 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value40)));
    float product24 = max(outlandTileSetSample6.w, 0.003921569) * value32;
    float4 outlandTileSetSample7 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum15, sum16, float(value41)));
    float product25 = max(outlandTileSetSample7.w, 0.003921569) * value33;
    float sum17 = dot(float4(product18, product19, product20, product21), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product22, product23, product24, product25), float4(1.0, 1.0, 1.0, 1.0));
    float ratio6 = product18 / sum17;
    float3 sum18 = outlandTileSetSample3.xyz * (product21 / sum17)
        + (outlandTileSetSample2.xyz * (product20 / sum17)
        + (outlandTileSetSample.xyz * ratio6 + product19 / sum17 * outlandTileSetSample1.xyz));
    float ratio7 = product22 / sum17;
    float ratio8 = product23 / sum17;
    float ratio9 = product24 / sum17;
    float2 sum19 = sum * 0.5 + 0.5;

    output.sv_target0 = float4(0.23137255, 0.09803922, 0.0, 0.06666667);
    output.sv_target1 = float4(sum19.y, value7 * 0.5 + 0.5, sum19.x, 0.0);
    output.sv_target2 = float4(outlandTileSetSample7.xyz * (product25 / sum17)
        + (outlandTileSetSample6.xyz * ratio9
        + (outlandTileSetSample5.xyz * ratio8 + (outlandTileSetSample4.xyz * ratio7 + sum18))), cascadeNM0X - 1.0
        + 1.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    bool condition = 0 < g_cascadesCount;
    float2 value1 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value2 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value2.y * (value1.y * (value2.x * value1.x));
    bool condition1 = condition && product * product == 0.0;
    int value3 = condition1 ? 1 : 0;
    bool condition2 = value3 < g_cascadesCount && condition1;
    float2 sum2 = sum1 - g_cascadeDesc[1].bound.xy;
    float2 value4 = max(sum2, 0.0);
    float2 value5 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value5.y * (value4.y * (value5.x * value4.x));
    float4 value6 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    int value7 = condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value3;
    float cascadeHM0X;

    if (value7 == 0)
    {
        float2 ratio = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }

    float2 sum3 = value6.zw - value6.xy;
    float product2 = min(sum3.y, sum3.x) * 0.1;
    float2 value8 = min(condition2 ? value5 : condition ? value2 : 0.0, condition2 ? value4 : condition ? value1 : 0.0);
    float product3 = (g_cascadesCount != 0 ? 1.0 : 0.0) * (1.0 - min(min(value8.y, value8.x) / product2, 1.0));

    if (value7 + 1 < g_cascadesCount && 0.0 < product3)
    {
        float2 ratio2 = sum2 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);

        cascadeHM0X = lerp(cascadeHM0X,
            tex2Dlod(cascadeHM1Sampler, float4(float2(ratio2.x, 1.0 - ratio2.y), 0.0, 0.0)).x, product3);
    }

    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum4 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value9 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value10 = max(sum1 - value9.xy, 0.0);
    float2 value11 = max(value9.zw - sum1, 0.0);
    float product4 = value11.y * (value10.y * (value11.x * value10.x));

    output.sv_position0 = float4(transformed.xy, product4 * product4 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord1 = float2(sum4.x, 1.0 - sum4.y);
    output.texcoord2 = float4(sum1.x, cascadeHM0X, sum1.y, 0.0);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool VtIsReady)
{
    PS_OUTPUT output;
    float2 sum = input.texcoord0.xz - g_cascadeDesc[0].bound.xy;
    float2 sum1 = g_cascadeDesc[0].bound.zw - input.texcoord0.xz;
    float2 sum2 = g_cascadeDesc[0].bound.zw - g_cascadeDesc[0].bound.xy;
    float2 ratio = sum / sum2;
    float sum3 = 1.0 - ratio.y;
    float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, sum3));
    float2 sum4 = cascadeNM0Sample.yw * 2.0 - 1.0;
    float value = sqrt(1.0 - min(dot(sum4.yx, sum4.yx), 1.0));
    float product = ratio.x * g_cascadeTMSize.x;
    float product1 = sum3 * g_cascadeTMSize.y;
    float2 ratio1 = 1.0 / g_cascadeTMSize.xy;
    float value1 = floor(product);
    float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
        float4(float2(ratio1.x * (value1 + 0.5), ratio1.y * (floor(product1) + 0.5)), 0.0, 0.0));
    float2 product2 = ratio1.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
    float2 product3 = ratio1.y * (floor(sum3 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
    float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product2.x, product3.x), 0.0, 0.0));
    float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product2.y, product3.y), 0.0, 0.0));
    float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product2.x, product3.y), 0.0, 0.0));
    float value2 = floor(cascadeTM0Sample.x * 255.9961);
    float value3 = floor(cascadeTM0Sample1.x * 255.9961);
    float value4 = floor(cascadeTM0Sample2.x * 255.9961);
    float value5 = floor(cascadeTM0Sample3.x * 255.9961);
    float sum5 = cascadeTM0Sample.x * 65535.0 - value2 * 256.0;
    float sum6 = cascadeTM0Sample1.x * 65535.0 - value3 * 256.0;
    float sum7 = cascadeTM0Sample2.x * 65535.0 - value4 * 256.0;
    float sum8 = cascadeTM0Sample3.x * 65535.0 - value5 * 256.0;
    float value6 = floor(sum5 * 0.0625);
    float value7 = floor(sum6 * 0.0625);
    float value8 = floor(sum7 * 0.0625);
    float value9 = floor(sum8 * 0.0625);
    float value10 = frac(product);
    float value11 = frac(product1);
    float sum9 = 1.0 - value11;
    float sum10 = 1.0 - value10;
    float product4 = sum9 * sum10;
    float product5 = value10 * sum9;
    float product6 = value11 * sum10;
    float product7 = value11 * value10;
    float sum11 = g_outlandTileBorderSize.z * frac(sum.x / g_cascadeDesc[0].tileScale.x) + g_outlandTileBorderSize.x;
    float sum12 = g_outlandTileBorderSize.w * frac(sum1.y / g_cascadeDesc[0].tileScale.y) + g_outlandTileBorderSize.y;
    float4 outlandTileSetSample = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum5 - value6 * 16.0)));
    float product8 = max(outlandTileSetSample.w, 0.003921569) * (value2 * 0.003921569 * product4);
    float4 outlandTileSetSample1 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum6 - value7 * 16.0)));
    float product9 = max(outlandTileSetSample1.w, 0.003921569) * (value3 * 0.003921569 * product5);
    float4 outlandTileSetSample2 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum7 - value8 * 16.0)));
    float product10 = max(outlandTileSetSample2.w, 0.003921569) * (value4 * 0.003921569 * product6);
    float4 outlandTileSetSample3 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum8 - value9 * 16.0)));
    float product11 = max(outlandTileSetSample3.w, 0.003921569) * (value5 * 0.003921569 * product7);
    float4 outlandTileSetSample4 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value6));
    float product12 = max(outlandTileSetSample4.w, 0.003921569) * ((1.0 - value2 * 0.003921569) * product4);
    float4 outlandTileSetSample5 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value7));
    float product13 = max(outlandTileSetSample5.w, 0.003921569) * ((1.0 - value3 * 0.003921569) * product5);
    float4 outlandTileSetSample6 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value8));
    float product14 = max(outlandTileSetSample6.w, 0.003921569) * ((1.0 - value4 * 0.003921569) * product6);
    float4 outlandTileSetSample7 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value9));
    float product15 = max(outlandTileSetSample7.w, 0.003921569) * ((1.0 - value5 * 0.003921569) * product7);
    float sum13 = dot(float4(product8, product9, product10, product11), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product12, product13, product14, product15), float4(1.0, 1.0, 1.0, 1.0));
    float ratio2 = product8 / sum13;
    float3 sum14 = outlandTileSetSample3.xyz * (product11 / sum13)
        + (outlandTileSetSample2.xyz * (product10 / sum13)
        + (outlandTileSetSample.xyz * ratio2 + product9 / sum13 * outlandTileSetSample1.xyz));
    float ratio3 = product12 / sum13;
    float3 sum15 = outlandTileSetSample7.xyz * (product15 / sum13)
        + (outlandTileSetSample6.xyz * (product14 / sum13)
        + (outlandTileSetSample5.xyz * (product13 / sum13) + (outlandTileSetSample4.xyz * ratio3 + sum14)));
    float product16 = min(sum2.y, sum2.x) * 0.1;
    float2 value12 = min(max(sum, 0.0), max(sum1, 0.0));
    float product17 = (1.0 - min(min(value12.y, value12.x) / product16, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float cascadeNM0X;
    float3 value24;

    if (1 < g_cascadesCount && 0.0 < product17)
    {
        float2 sum16 = input.texcoord0.xz - g_cascadeDesc[1].bound.xy;
        float2 ratio4 = sum16 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
        float sum17 = 1.0 - ratio4.y;
        float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio4.x, sum17));
        float2 sum18 = cascadeNM1Sample.yw * 2.0 - 1.0;
        float product18 = ratio4.x * g_cascadeTMSize.x;
        float product19 = sum17 * g_cascadeTMSize.y;
        float value13 = floor(product18);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio1.x * (value13 + 0.5), ratio1.y * (floor(product19) + 0.5)), 0.0, 0.0));
        float2 product20 = ratio1.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product21 = ratio1.y * (floor(sum17 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product20.x, product21.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product20.y, product21.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product20.x, product21.y), 0.0, 0.0));
        float value14 = floor(cascadeTM1Sample.x * 255.9961);
        float value15 = floor(cascadeTM1Sample1.x * 255.9961);
        float value16 = floor(cascadeTM1Sample2.x * 255.9961);
        float value17 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum19 = cascadeTM1Sample.x * 65535.0 - value14 * 256.0;
        float sum20 = cascadeTM1Sample1.x * 65535.0 - value15 * 256.0;
        float sum21 = cascadeTM1Sample2.x * 65535.0 - value16 * 256.0;
        float sum22 = cascadeTM1Sample3.x * 65535.0 - value17 * 256.0;
        float value18 = floor(sum19 * 0.0625);
        float value19 = floor(sum20 * 0.0625);
        float value20 = floor(sum21 * 0.0625);
        float value21 = floor(sum22 * 0.0625);
        float value22 = frac(product18);
        float value23 = frac(product19);
        float sum23 = 1.0 - value23;
        float sum24 = 1.0 - value22;
        float product22 = sum23 * sum24;
        float product23 = value22 * sum23;
        float product24 = value23 * sum24;
        float product25 = value23 * value22;
        float sum25 = g_outlandTileBorderSize.z * frac(sum16.x / g_cascadeDesc[1].tileScale.x)
            + g_outlandTileBorderSize.x;
        float sum26 = g_outlandTileBorderSize.w
            * frac((g_cascadeDesc[1].bound.w - input.texcoord0.z) / g_cascadeDesc[1].tileScale.y)
            + g_outlandTileBorderSize.y;
        float4 outlandTileSetSample8 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum19 - value18 * 16.0)));
        float product26 = max(outlandTileSetSample8.w, 0.003921569) * (value14 * 0.003921569 * product22);
        float4 outlandTileSetSample9 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum20 - value19 * 16.0)));
        float product27 = max(outlandTileSetSample9.w, 0.003921569) * (value15 * 0.003921569 * product23);
        float4 outlandTileSetSample10 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum21 - value20 * 16.0)));
        float product28 = max(outlandTileSetSample10.w, 0.003921569) * (value16 * 0.003921569 * product24);
        float4 outlandTileSetSample11 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum22 - value21 * 16.0)));
        float product29 = max(outlandTileSetSample11.w, 0.003921569) * (value17 * 0.003921569 * product25);
        float4 outlandTileSetSample12 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value18));
        float product30 = max(outlandTileSetSample12.w, 0.003921569) * ((1.0 - value14 * 0.003921569) * product22);
        float4 outlandTileSetSample13 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value19));
        float product31 = max(outlandTileSetSample13.w, 0.003921569) * ((1.0 - value15 * 0.003921569) * product23);
        float4 outlandTileSetSample14 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value20));
        float product32 = max(outlandTileSetSample14.w, 0.003921569) * ((1.0 - value16 * 0.003921569) * product24);
        float4 outlandTileSetSample15 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value21));
        float product33 = max(outlandTileSetSample15.w, 0.003921569) * ((1.0 - value17 * 0.003921569) * product25);
        float sum27 = dot(float4(product26, product27, product28, product29), float4(1.0, 1.0, 1.0, 1.0))
            + dot(float4(product30, product31, product32, product33), float4(1.0, 1.0, 1.0, 1.0));
        float ratio5 = product26 / sum27;
        float3 sum28 = outlandTileSetSample11.xyz * (product29 / sum27)
            + (outlandTileSetSample10.xyz * (product28 / sum27)
            + (outlandTileSetSample8.xyz * ratio5 + product27 / sum27 * outlandTileSetSample9.xyz));
        float ratio6 = product30 / sum27;
        float ratio7 = product31 / sum27;

        cascadeNM0X = lerp(cascadeNM0Sample.x, cascadeNM1Sample.x, product17);
        sum15 = lerp(sum15, outlandTileSetSample15.xyz * (product33 / sum27)
            + (outlandTileSetSample14.xyz * (product32 / sum27)
            + (outlandTileSetSample13.xyz * ratio7 + (outlandTileSetSample12.xyz * ratio6 + sum28))), product17);
        value24 = normalize(float3(lerp(sum4.yx, sum18.yx, product17),
            lerp(value, sqrt(1.0 - min(dot(sum18.yx, sum18.yx), 1.0)), product17)));
    }
    else
    {
        cascadeNM0X = cascadeNM0Sample.x;
        value24 = float3(sum4.yx, value);
    }

    output.sv_target0 = float4(0.23137255, 0.09803922, 0.0, 0.06666667);
    output.sv_target1 = float4(value24.xzy * 0.5 + 0.5, 0.0);
    output.sv_target2 = float4(sum15, cascadeNM0X - 1.0 + 1.0);

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value1 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value1;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value1 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value2 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value3 = floor(atlasIndirectHMSample.x - value2 / g_atlasDescHM.grid.z);
    float sum4 = value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum5 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum6 = (value3 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum4;
    float sum7 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum5;
    float sum8 = min(sum6, sum3.x * sum6) + sum4;
    float sum9 = min(sum7, sum3.y * sum7) + sum5;
    float value4 = frac(sum8);
    float value5 = frac(sum9);
    int value6 = int(sum8);
    int value7 = int(sum9);
    float4 atlasTilesHMSample = g_atlasTilesHM.Load(int3(value6, value7, 0));
    int value8 = value6 + 1;
    int value9 = 0 + 0;
    float4 atlasTilesHMSample1 = g_atlasTilesHM.Load(int3(value8, value7 + 0, value9));
    int value10 = value6 + 0;
    int value11 = value7 + 1;
    float blended = lerp(lerp(atlasTilesHMSample.x, atlasTilesHMSample1.x, value4),
        lerp(g_atlasTilesHM.Load(int3(value10, value11, value9)).x,
        g_atlasTilesHM.Load(int3(value8, value11, value9)).x, value4), value5);
    float4 sum10 = g_terrainBorder.offset - sum1.xyxy * g_terrainBorder.scale;
    float2 value12 = min(sum10.yw, sum10.xz);
    float sum11 = 1.0 - saturate(min(value12.y, value12.x));
    float value13 = sum11 * sum11 != 0.0 ? 1.0 : 0.0;
    float sum13 = blended - g_cameraTarget.y;
    float2 sum12 = sum1 - g_cameraTarget.xz;
    float4 transformed = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_vtFrustum1IndirectionTexMat);
    float2 sum14 = transformed.xy - floor(transformed.xy);
    bool2 condition = transformed.zw == saturate(transformed.zw);
    float4 vtFrustum1IndirectionTextureXyzw;

    if (condition.y && condition.x)
    {
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum14, g_vtParams.w - 6.0);
    }
    else
    {
        vtFrustum1IndirectionTextureXyzw = 0.0;
    }

    if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
    {
        float2 transformed1 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_vtFrustum0IndirectionTexMat).xy;

        sum14 = transformed1 - floor(transformed1);
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum14, -2.0);
    }

    float3 value14;

    if (int(g_vtParams.w - frac(abs(vtFrustum1IndirectionTextureXyzw.w)) * 16.0) >= 3
        && 0.0 != vtFrustum1IndirectionTextureXyzw.w)
    {
        float factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum1IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);

        value14 = factor * (tex2Dlod(g_vtAtlasSampler,
            float4(floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas3Params.xy * sum14
            + vtFrustum1IndirectionTextureXyzw.xy, 0.0, 0.0)).xyw - 0.5) + 0.5;
    }
    else
    {
        value14 = 0.5;
    }

    float3 sum15 = value14 * 2.0 - 1.0;
    float product = (1.0 - saturate(value13 + length(float3(sum12.x, sum13, sum12.y)) / g_vtDisplacementDistance))
        * (sum15.z * g_tessDisplaceDist);
    float sum17 = sqrt(1.0 - min(dot(sum15.xy, sum15.xy), 1.0)) * product + blended;
    float2 sum16 = sum15.xy * product + sum1;
    float4 transformed2 = mul(float4(float3(sum16.x, sum17, sum16.y), 1.0), g_jitteredViewProjMat);
    float2 sum18 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value15 = 0 < g_cascadesCount ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value16 = max(sum1 - value15.xy, 0.0);
    float2 value17 = max(value15.zw - sum1, 0.0);
    float product1 = value17.y * (value16.y * (value17.x * value16.x));

    output.sv_position0 = float4(transformed2.xy, product1 * product1 == 0.0 ? -10000.0 : transformed2.z,
        transformed2.w);
    output.texcoord0 = float3(sum1.x, blended, sum1.y);
    output.texcoord1 = float2(sum18.x, 1.0 - sum18.y);
    output.texcoord2 = float4(sum16.x, sum17, sum16.y, 0.0);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;

    output.sv_target0.w = 0.06666667;

    float factor, value19, vtAtlas2TextureX, dotProduct4;
    float2 product4, product5, value7, blended, vtSlowCacheAtlas2TextureXy, vtSlowCacheAtlas2TextureXy1, sum13;
    float3 vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1, vtAtlas1TextureXyw;
    float4 vtSlowCacheAtlas1TextureXyzw, vtSlowCacheAtlas1TextureXyzw1, blended1, vtAtlas2TextureSample,
        vtAtlas1TextureSample;

    if (VtIsReady)
    {
        float sum2, value3, value2;
        float2 sum1, gradientX, gradientY, sum;
        float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;

        if (!VtSingleIndirectionTex)
        {
            float4 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);

            sum = transformed.xy - floor(transformed.xy);

            float2 product = transformed.xy * g_vtFrustum1Params.x;

            gradientX = ddx(product);
            gradientY = ddy(product);

            float dotProduct = dot(gradientX, gradientX);
            float dotProduct1 = dot(gradientY, gradientY);
            bool2 condition = transformed.zw == saturate(transformed.zw);

            sum2 = max(log2(max(dotProduct1, dotProduct)) * 0.5, 0.0);

            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct1, dotProduct)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }

            if (condition.y && condition.x && sum2 < g_vtFrustum1Params.y)
            {
                float value1 = floor(sum2);

                vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, value1);
            }
            else
            {
                vtFrustum1IndirectionTextureXyzw = 0.0;
            }

            if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
            {
                float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

                sum = transformed2 - floor(transformed2);
                vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, floor(sum2 - g_vtFrustum1Params.y));
            }

            value2 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));

            if (!VtUseSlowAndFastCaches)
            {
                value3 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            }
        }
        else
        {
            float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum1 = transformed1 - floor(transformed1);

            float2 product1 = transformed1 * g_vtFrustum0Params.x;

            gradientX = ddx(product1);
            gradientY = ddy(product1);

            float dotProduct2 = dot(gradientY, gradientY);
            float dotProduct3 = dot(gradientX, gradientX);

            sum2 = max(log2(max(dotProduct2, dotProduct3)) * 0.5, 0.0);

            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct2, dotProduct3)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }

            float value = floor(sum2);

            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtFrustum0IndirectionTextureSampler,
                float4(sum1, 0.0, value));
            value2 = frac(abs(vtFrustum0IndirectionTextureSample.w));
        }

        float vtFrustum0IndirectionTextureZ;

        if (!VtSingleIndirectionTex)
        {
            vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
        }
        else
        {
            vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
        }

        factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);

        float2 sum3;

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter != 1)
            {
                sum3 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5) * float2(1.06, 0.138)
                    + float2(0.164, 0.839);
            }
            else
            {
                value19 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
            }
        }

        float product2;
        float2 product7, product8, product10, product11;

        if (VtColorPassFilter != 1)
        {
            product2 = value2 * 16.0;

            if (!VtUseSlowAndFastCaches)
            {
                float value4 = exp2(-product2);
                float4 product3 = value4 * g_vtAtlas0Params.xyxy * sum3.xxyy;

                product4 = gradientX * product3.xy;
                product5 = gradientY * product3.zw;

                float4 product6 = value4 * g_vtAtlas1Params.xyxy * sum3.xxyy;

                product7 = gradientX * product6.xy;
                product8 = gradientY * product6.zw;

                float4 product9 = value4 * g_vtAtlas2Params.xyxy * sum3.xxyy;

                product10 = gradientX * product9.xy;
                product11 = gradientY * product9.zw;
            }
        }

        float2 value6, value8;

        if (!VtUseSlowAndFastCaches)
        {
            float value5;

            if (VtSingleIndirectionTex)
            {
                value5 = floor(abs(vtFrustum0IndirectionTextureSample.w));
            }
            else
            {
                value6 = value3 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value6 = value5 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value7 = value3 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value7 = value5 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value8 = value3 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value8 = value5 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }

            if (VtColorPassFilter != 1)
            {
                blended = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value6, product10,
                    product11).xy, g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, value6, product10,
                    product11).xy, factor);
                blended1 = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value8, product7, product8),
                    g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, value8, product7, product8), factor);
            }
        }
        else if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value9 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value10 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);

                vtSlowCacheAtlas1TextureXyzw = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10);
                vtSlowCacheAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10).xyz;
                vtSlowCacheAtlas2TextureXy = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10).xy;
            }
            else
            {
                float value11 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum4 = value11 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum6 = value11 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum7 = value11 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float value13;
                float2 product13, product14, product16, product17, product19, product20;

                if (VtColorPassFilter != 1)
                {
                    float value12 = exp2(-product2);
                    float2 sum5 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                        * float2(1.06, 0.138) + float2(0.164, 0.839);
                    float4 product12 = value12 * g_vtAtlas0Params.xyxy * sum5.xxyy;

                    product13 = gradientX * product12.xy;
                    product14 = gradientY * product12.zw;

                    float4 product15 = value12 * g_vtAtlas1Params.xyxy * sum5.xxyy;

                    product16 = gradientX * product15.xy;
                    product17 = gradientY * product15.zw;

                    float4 product18 = value12 * g_vtAtlas2Params.xyxy * sum5.xxyy;

                    product19 = gradientX * product18.xy;
                    product20 = gradientY * product18.zw;
                }
                else
                {
                    value13 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas1TextureXyzw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum6,
                        value13);
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas1TextureXyzw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared,
                        sum6, product16, product17),
                        g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum6, product16, product17), factor);
                }
                else
                {
                    vtSlowCacheAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum4,
                        value13).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum4,
                        product13, product14).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum4, product13, product14).xyz, factor);
                }
                else
                {
                    vtSlowCacheAtlas2TextureXy = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum7,
                        value13).xy;
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas2TextureXy = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum7,
                        product19, product20).xy,
                        g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum7, product19, product20).xy, factor);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
        {
            float value14 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float value15 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);

            vtSlowCacheAtlas1TextureXyzw1 = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15);
            vtSlowCacheAtlas0TextureXyz1 = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15).xyz;
            vtSlowCacheAtlas2TextureXy1 = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15).xy;
        }
        else
        {
            float value16 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float2 sum8 = value16 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum10 = value16 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum11 = value16 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float value18;
            float2 product22, product23, product25, product26, product28, product29;

            if (VtColorPassFilter != 1)
            {
                float value17 = exp2(-product2);
                float2 sum9 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                    * float2(1.06, 0.138) + float2(0.164, 0.839);
                float4 product21 = value17 * g_vtAtlas0Params.xyxy * sum9.xxyy;

                product22 = gradientX * product21.xy;
                product23 = gradientY * product21.zw;

                float4 product24 = value17 * g_vtAtlas1Params.xyxy * sum9.xxyy;

                product25 = gradientX * product24.xy;
                product26 = gradientY * product24.zw;

                float4 product27 = value17 * g_vtAtlas2Params.xyxy * sum9.xxyy;

                product28 = gradientX * product27.xy;
                product29 = gradientY * product27.zw;
            }
            else
            {
                value18 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw1 = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum10, value18);
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas1TextureXyzw1 = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum10,
                    product25, product26), g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum10, product25,
                    product26), factor);
            }
            else
            {
                vtSlowCacheAtlas0TextureXyz1 = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum8,
                    value18).xyz;
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum8,
                    product22, product23).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum8, product22, product23).xyz, factor);
            }
            else
            {
                vtSlowCacheAtlas2TextureXy1 = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum11, value18).xy;
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas2TextureXy1 = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum11,
                    product28, product29).xy,
                    g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum11, product28, product29).xy, factor);
            }
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureSample = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value6, value19);
                vtAtlas1TextureSample = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value8, value19);
                vtAtlas2TextureX = vtAtlas2TextureSample.x;
            }
            else
            {
                vtAtlas2TextureX = blended.x;
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            vtAtlas2TextureX = vtSlowCacheAtlas2TextureXy1.x;
        }
        else
        {
            vtAtlas2TextureX = vtSlowCacheAtlas2TextureXy.x;
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas1TextureXyw = vtAtlas1TextureSample.xyw;
            }
            else
            {
                vtAtlas1TextureXyw = blended1.xyw;
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            vtAtlas1TextureXyw = vtSlowCacheAtlas1TextureXyzw1.xyw;
        }
        else
        {
            vtAtlas1TextureXyw = vtSlowCacheAtlas1TextureXyzw.xyw;
        }

        float2 sum12 = vtAtlas1TextureXyw.yz * 2.0 - 1.0;

        dotProduct4 = dot(float3(sum12.yx, 1.0), float3(-sum12.yx, 1.0));
        sum13 = sqrt(max(dotProduct4, 0.0001)) * sum12 * 2.0 + 0.0;
        output.sv_target0.x = saturate(vtAtlas1TextureXyw.x * 3.0 - 2.0) * 0.23137255;
    }
    else
    {
        output.sv_target0.x = 0.0;
        output.sv_target0.yz = 0.0;
    }

    if (VtIsReady)
    {
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                output.sv_target0.yz = float2(vtAtlas2TextureSample.y, vtAtlas1TextureSample.z);
            }
            else
            {
                output.sv_target0.yz = float2(blended.y, blended1.z);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target0.yz = float2(vtSlowCacheAtlas2TextureXy1.y, vtSlowCacheAtlas1TextureXyzw1.z);
        }
        else
        {
            output.sv_target0.yz = float2(vtSlowCacheAtlas2TextureXy.y, vtSlowCacheAtlas1TextureXyzw.z);
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz;
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                output.sv_target2.xyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value7, value19).xyz;
            }
            else
            {
                output.sv_target2.xyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value7,
                    product4, product5).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, value7, product4, product5).xyz, factor);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz1;
        }
    }
    else
    {
        output.sv_target2.xyz = tex2Dlod(g_vtAtlasSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
        output.sv_target2.w = 1.0;
    }

    if (VtIsReady)
    {
        output.sv_target2.w = 1.0 - vtAtlas2TextureX;
        output.sv_target1 = float4(normalize(float3(sum13.y, dotProduct4 * 2.0 - 1.0, sum13.x)) * 0.5 + 0.5, 1.0
            - vtAtlas1TextureXyw.x);
    }
    else
    {
        output.sv_target1 = float4(0.5, 1.0, 0.5, 0.0);
    }

    return output;
}

VS_OUTPUT fxo_entry6(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value1 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value1;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value1 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value2 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value3 = floor(atlasIndirectHMSample.x - value2 / g_atlasDescHM.grid.z);
    float sum4 = value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum5 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum6 = (value3 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum4;
    float sum7 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum5;
    float sum8 = min(sum6, sum6 * sum3.x) + sum4;
    float sum9 = min(sum7, sum7 * sum3.y) + sum5;
    float value4 = frac(sum8);
    float value5 = frac(sum9);
    int value6 = int(sum8);
    int value7 = int(sum9);
    int value8 = value6 + 1;
    int value9 = value7 + 1;
    int value10 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value6 + 0, value9, value10)).x,
        g_atlasTilesHM.Load(int3(value8, value9, value10)).x, value4);
    float blended1 = lerp(lerp(g_atlasTilesHM.Load(int3(value6, value7, 0)).x,
        g_atlasTilesHM.Load(int3(value8, value7 + 0, value10)).x, value4), blended, value5);
    float4 transformed = mul(float4(float3(sum1.x, blended1, sum1.y), 1.0), g_jitteredViewProjMat);
    float4 value11 = 0 < g_cascadesCount ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value12 = max(sum1 - value11.xy, 0.0);
    float2 value13 = max(value11.zw - sum1, 0.0);
    float product = value13.y * (value12.y * (value13.x * value12.x));
    float2 sum10 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;

    output.sv_position0 = float4(transformed.xy, product * product == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, blended1, sum1.y);
    output.texcoord1 = float2(sum10.x, 1.0 - sum10.y);
    output.texcoord2 = float4(sum1.x, blended1, sum1.y, 0.0);

    return output;
}

PS_OUTPUT_1 fxo_entry7()
{
    PS_OUTPUT_1 output;

    output.sv_target0 = 0.5019608;

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;

    output.sv_target0.w = 0.06666667;

    float factor, value19, vtAtlas2TextureX, dotProduct4;
    float2 product4, product5, value7, blended, vtSlowCacheAtlas2TextureXy, vtSlowCacheAtlas2TextureXy1, sum13;
    float3 vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1, vtAtlas1TextureXyw;
    float4 vtSlowCacheAtlas1TextureXyzw, vtSlowCacheAtlas1TextureXyzw1, blended1, vtAtlas2TextureSample,
        vtAtlas1TextureSample;

    if (VtIsReady)
    {
        float sum2, value3, value2;
        float2 sum1, gradientX, gradientY, sum;
        float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;

        if (!VtSingleIndirectionTex)
        {
            float4 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);

            sum = transformed.xy - floor(transformed.xy);

            float2 product = transformed.xy * g_vtFrustum1Params.x;

            gradientX = ddx(product);
            gradientY = ddy(product);

            float dotProduct = dot(gradientX, gradientX);
            float dotProduct1 = dot(gradientY, gradientY);
            bool2 condition = transformed.zw == saturate(transformed.zw);

            sum2 = max(log2(max(dotProduct1, dotProduct)) * 0.5, 0.0);

            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct1, dotProduct)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }

            if (condition.y && condition.x && sum2 < g_vtFrustum1Params.y)
            {
                float value1 = floor(sum2);

                vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, value1);
            }
            else
            {
                vtFrustum1IndirectionTextureXyzw = 0.0;
            }

            if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
            {
                float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

                sum = transformed2 - floor(transformed2);
                vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, floor(sum2 - g_vtFrustum1Params.y));
            }

            value2 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));

            if (!VtUseSlowAndFastCaches)
            {
                value3 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            }
        }
        else
        {
            float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum1 = transformed1 - floor(transformed1);

            float2 product1 = transformed1 * g_vtFrustum0Params.x;

            gradientX = ddx(product1);
            gradientY = ddy(product1);

            float dotProduct2 = dot(gradientY, gradientY);
            float dotProduct3 = dot(gradientX, gradientX);

            sum2 = max(log2(max(dotProduct2, dotProduct3)) * 0.5, 0.0);

            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct2, dotProduct3)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }

            float value = floor(sum2);

            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtFrustum0IndirectionTextureSampler,
                float4(sum1, 0.0, value));
            value2 = frac(abs(vtFrustum0IndirectionTextureSample.w));
        }

        float vtFrustum0IndirectionTextureZ;

        if (!VtSingleIndirectionTex)
        {
            vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
        }
        else
        {
            vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
        }

        factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);

        float2 sum3;

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter != 1)
            {
                sum3 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5) * float2(1.06, 0.138)
                    + float2(0.164, 0.839);
            }
            else
            {
                value19 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
            }
        }

        float product2;
        float2 product7, product8, product10, product11;

        if (VtColorPassFilter != 1)
        {
            product2 = value2 * 16.0;

            if (!VtUseSlowAndFastCaches)
            {
                float value4 = exp2(-product2);
                float4 product3 = value4 * g_vtAtlas0Params.xyxy * sum3.xxyy;

                product4 = gradientX * product3.xy;
                product5 = gradientY * product3.zw;

                float4 product6 = value4 * g_vtAtlas1Params.xyxy * sum3.xxyy;

                product7 = gradientX * product6.xy;
                product8 = gradientY * product6.zw;

                float4 product9 = value4 * g_vtAtlas2Params.xyxy * sum3.xxyy;

                product10 = gradientX * product9.xy;
                product11 = gradientY * product9.zw;
            }
        }

        float2 value6, value8;

        if (!VtUseSlowAndFastCaches)
        {
            float value5;

            if (VtSingleIndirectionTex)
            {
                value5 = floor(abs(vtFrustum0IndirectionTextureSample.w));
            }
            else
            {
                value6 = value3 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value6 = value5 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value7 = value3 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value7 = value5 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value8 = value3 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value8 = value5 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }

            if (VtColorPassFilter != 1)
            {
                blended = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value6, product10,
                    product11).xy, g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, value6, product10,
                    product11).xy, factor);
                blended1 = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value8, product7, product8),
                    g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, value8, product7, product8), factor);
            }
        }
        else if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value9 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value10 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);

                vtSlowCacheAtlas1TextureXyzw = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10);
                vtSlowCacheAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10).xyz;
                vtSlowCacheAtlas2TextureXy = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10).xy;
            }
            else
            {
                float value11 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum4 = value11 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum6 = value11 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum7 = value11 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float value13;
                float2 product13, product14, product16, product17, product19, product20;

                if (VtColorPassFilter != 1)
                {
                    float value12 = exp2(-product2);
                    float2 sum5 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                        * float2(1.06, 0.138) + float2(0.164, 0.839);
                    float4 product12 = value12 * g_vtAtlas0Params.xyxy * sum5.xxyy;

                    product13 = gradientX * product12.xy;
                    product14 = gradientY * product12.zw;

                    float4 product15 = value12 * g_vtAtlas1Params.xyxy * sum5.xxyy;

                    product16 = gradientX * product15.xy;
                    product17 = gradientY * product15.zw;

                    float4 product18 = value12 * g_vtAtlas2Params.xyxy * sum5.xxyy;

                    product19 = gradientX * product18.xy;
                    product20 = gradientY * product18.zw;
                }
                else
                {
                    value13 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas1TextureXyzw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum6,
                        value13);
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas1TextureXyzw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared,
                        sum6, product16, product17),
                        g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum6, product16, product17), factor);
                }
                else
                {
                    vtSlowCacheAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum4,
                        value13).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum4,
                        product13, product14).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum4, product13, product14).xyz, factor);
                }
                else
                {
                    vtSlowCacheAtlas2TextureXy = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum7,
                        value13).xy;
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas2TextureXy = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum7,
                        product19, product20).xy,
                        g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum7, product19, product20).xy, factor);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
        {
            float value14 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float value15 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);

            vtSlowCacheAtlas1TextureXyzw1 = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15);
            vtSlowCacheAtlas0TextureXyz1 = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15).xyz;
            vtSlowCacheAtlas2TextureXy1 = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15).xy;
        }
        else
        {
            float value16 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float2 sum8 = value16 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum10 = value16 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum11 = value16 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float value18;
            float2 product22, product23, product25, product26, product28, product29;

            if (VtColorPassFilter != 1)
            {
                float value17 = exp2(-product2);
                float2 sum9 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                    * float2(1.06, 0.138) + float2(0.164, 0.839);
                float4 product21 = value17 * g_vtAtlas0Params.xyxy * sum9.xxyy;

                product22 = gradientX * product21.xy;
                product23 = gradientY * product21.zw;

                float4 product24 = value17 * g_vtAtlas1Params.xyxy * sum9.xxyy;

                product25 = gradientX * product24.xy;
                product26 = gradientY * product24.zw;

                float4 product27 = value17 * g_vtAtlas2Params.xyxy * sum9.xxyy;

                product28 = gradientX * product27.xy;
                product29 = gradientY * product27.zw;
            }
            else
            {
                value18 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw1 = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum10, value18);
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas1TextureXyzw1 = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum10,
                    product25, product26), g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum10, product25,
                    product26), factor);
            }
            else
            {
                vtSlowCacheAtlas0TextureXyz1 = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum8,
                    value18).xyz;
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum8,
                    product22, product23).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum8, product22, product23).xyz, factor);
            }
            else
            {
                vtSlowCacheAtlas2TextureXy1 = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum11, value18).xy;
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas2TextureXy1 = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum11,
                    product28, product29).xy,
                    g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum11, product28, product29).xy, factor);
            }
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureSample = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value6, value19);
                vtAtlas1TextureSample = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value8, value19);
                vtAtlas2TextureX = vtAtlas2TextureSample.x;
            }
            else
            {
                vtAtlas2TextureX = blended.x;
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            vtAtlas2TextureX = vtSlowCacheAtlas2TextureXy1.x;
        }
        else
        {
            vtAtlas2TextureX = vtSlowCacheAtlas2TextureXy.x;
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas1TextureXyw = vtAtlas1TextureSample.xyw;
            }
            else
            {
                vtAtlas1TextureXyw = blended1.xyw;
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            vtAtlas1TextureXyw = vtSlowCacheAtlas1TextureXyzw1.xyw;
        }
        else
        {
            vtAtlas1TextureXyw = vtSlowCacheAtlas1TextureXyzw.xyw;
        }

        float2 sum12 = vtAtlas1TextureXyw.yz * 2.0 - 1.0;

        dotProduct4 = dot(float3(sum12.yx, 1.0), float3(-sum12.yx, 1.0));
        sum13 = sqrt(max(dotProduct4, 0.0001)) * sum12 * 2.0 + 0.0;
        output.sv_target0.x = saturate(vtAtlas1TextureXyw.x * 3.0 - 2.0) * 0.23137255;
    }
    else
    {
        output.sv_target0.x = 0.0;
        output.sv_target0.yz = 0.0;
    }

    if (VtIsReady)
    {
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                output.sv_target0.yz = float2(vtAtlas2TextureSample.y, vtAtlas1TextureSample.z);
            }
            else
            {
                output.sv_target0.yz = float2(blended.y, blended1.z);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target0.yz = float2(vtSlowCacheAtlas2TextureXy1.y, vtSlowCacheAtlas1TextureXyzw1.z);
        }
        else
        {
            output.sv_target0.yz = float2(vtSlowCacheAtlas2TextureXy.y, vtSlowCacheAtlas1TextureXyzw.z);
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz;
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                output.sv_target2.xyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value7, value19).xyz;
            }
            else
            {
                output.sv_target2.xyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value7,
                    product4, product5).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, value7, product4, product5).xyz, factor);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz1;
        }
    }
    else
    {
        output.sv_target2.xyz = tex2Dlod(g_vtAtlasSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
        output.sv_target2.w = 1.0;
    }

    if (VtIsReady)
    {
        output.sv_target2.w = 1.0 - vtAtlas2TextureX;
        output.sv_target1 = float4(normalize(float3(sum13.y, dotProduct4 * 2.0 - 1.0, sum13.x)) * 0.5 + 0.5, 1.0
            - vtAtlas1TextureXyw.x);
    }
    else
    {
        output.sv_target1 = float4(0.5, 1.0, 0.5, 0.0);
    }

    return output;
}

VS_OUTPUT fxo_entry9(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value1 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value1;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value1 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value2 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value3 = floor(atlasIndirectHMSample.x - value2 / g_atlasDescHM.grid.z);
    float sum4 = value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum5 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum6 = (value3 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum4;
    float sum7 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum5;
    float sum8 = min(sum6, sum3.x * sum6) + sum4;
    float sum9 = min(sum7, sum3.y * sum7) + sum5;
    float value4 = frac(sum8);
    float value5 = frac(sum9);
    int value6 = int(sum8);
    int value7 = int(sum9);
    float4 atlasTilesHMSample = g_atlasTilesHM.Load(int3(value6, value7, 0));
    int value8 = value6 + 1;
    int value9 = 0 + 0;
    float4 atlasTilesHMSample1 = g_atlasTilesHM.Load(int3(value8, value7 + 0, value9));
    int value10 = value6 + 0;
    int value11 = value7 + 1;
    float blended = lerp(lerp(atlasTilesHMSample.x, atlasTilesHMSample1.x, value4),
        lerp(g_atlasTilesHM.Load(int3(value10, value11, value9)).x,
        g_atlasTilesHM.Load(int3(value8, value11, value9)).x, value4), value5);
    bool condition = 0 < g_cascadesCount;
    float2 value12 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value13 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value13.y * (value12.y * (value13.x * value12.x));
    bool condition1 = condition && product * product == 0.0;
    int value14 = condition1 ? 1 : 0;
    bool condition2 = value14 < g_cascadesCount && condition1;
    float2 value15 = max(sum1 - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value16 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value16.y * (value15.y * (value16.x * value15.x));
    float4 value17 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    float cascadeHM0X;

    if (!((condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value14) != 0))
    {
        float2 ratio = (sum1 - value17.xy) / (value17.zw - value17.xy);

        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value17.xy) / (value17.zw - value17.xy);

        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }

    float2 value18 = min(max(sum1 - g_atlasDescHM.bound.xy, 0.0), max(g_atlasDescHM.bound.zw - sum1, 0.0));
    float value19 = min(value18.y, value18.x);
    float blended1 = lerp(blended, cascadeHM0X, (g_cascadesCount != 0 ? 1.0 : 0.0)
        * (1.0 - min(value19 / g_cascadeTransitionRange, 1.0)));
    float4 transformed = mul(float4(float3(sum1.x, blended1, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum10 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value20 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value21 = max(sum1 - value20.xy, 0.0);
    float2 value22 = max(value20.zw - sum1, 0.0);
    float product2 = value22.y * (value21.y * (value22.x * value21.x));

    output.sv_position0 = float4(transformed.xy, product2 * product2 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, blended1, sum1.y);
    output.texcoord1 = float2(sum10.x, 1.0 - sum10.y);
    output.texcoord2 = float4(sum1.x, blended1, sum1.y, 0.0);

    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    bool condition1 = 0 < g_cascadesCount;
    float2 value11 = max(input.texcoord0.xz - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value12 = max(g_cascadeDesc[0].bound.zw - input.texcoord0.xz, 0.0);
    float product12 = value12.y * (value11.y * (value11.x * value12.x));
    bool condition2 = condition1 && product12 * product12 == 0.0;
    int value13 = condition2 ? 1 : 0;
    bool condition3 = value13 < g_cascadesCount && condition2;
    float2 value14 = max(input.texcoord0.xz - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value15 = max(g_cascadeDesc[1].bound.zw - input.texcoord0.xz, 0.0);
    float product13 = value15.y * (value14.y * (value14.x * value15.x));
    float4 value16 = condition3 ? g_cascadeDesc[1].bound : condition1 ? g_cascadeDesc[0].bound : 0.0;
    uint value17 = condition3 ? (product13 * product13 == 0.0 ? 2u : 1u) : uint(value13);
    bool condition4 = value17 != 0u;
    float cascadeNM0X, value18;
    float2 sum4;

    if (!condition4)
    {
        float2 ratio = (input.texcoord0.xz - value16.xy) / (value16.zw - value16.xy);
        float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, 1.0 - ratio.y));

        sum4 = cascadeNM0Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM0Sample.x;
        value18 = sqrt(1.0 - min(dot(sum4.yx, sum4.yx), 1.0));
    }
    else
    {
        float2 ratio1 = (input.texcoord0.xz - value16.xy) / (value16.zw - value16.xy);
        float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio1.x, 1.0 - ratio1.y));

        sum4 = cascadeNM1Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM1Sample.x;
        value18 = sqrt(1.0 - min(dot(sum4.yx, sum4.yx), 1.0));
    }

    float value41, value53, value42, value44, value54, value56, value43, value55;
    int value45, value49, value46, value47, value48, value50, value51, value52;

    if (!condition4)
    {
        float2 ratio2 = (input.texcoord0.xz - value16.xy) / (value16.zw - value16.xy);
        float sum5 = 1.0 - ratio2.y;
        float product14 = ratio2.x * g_cascadeTMSize.x;
        float product15 = sum5 * g_cascadeTMSize.y;
        float2 ratio3 = 1.0 / g_cascadeTMSize.xy;
        float value19 = floor(product14);
        float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
            float4(float2(ratio3.x * (value19 + 0.5), ratio3.y * (floor(product15) + 0.5)), 0.0, 0.0));
        float2 product16 = ratio3.x * (floor(ratio2.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product17 = ratio3.y * (floor(sum5 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product16.x, product17.x), 0.0, 0.0));
        float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product16.y, product17.y), 0.0, 0.0));
        float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product16.x, product17.y), 0.0, 0.0));
        float value20 = floor(cascadeTM0Sample.x * 255.9961);
        float value21 = floor(cascadeTM0Sample1.x * 255.9961);
        float value22 = floor(cascadeTM0Sample2.x * 255.9961);
        float value23 = floor(cascadeTM0Sample3.x * 255.9961);
        float sum6 = cascadeTM0Sample.x * 65535.0 - value20 * 256.0;
        float sum7 = cascadeTM0Sample1.x * 65535.0 - value21 * 256.0;
        float sum8 = cascadeTM0Sample2.x * 65535.0 - value22 * 256.0;
        float sum9 = cascadeTM0Sample3.x * 65535.0 - value23 * 256.0;
        float value24 = floor(sum6 * 0.0625);
        float value25 = floor(sum7 * 0.0625);
        float value26 = floor(sum8 * 0.0625);
        float value27 = floor(sum9 * 0.0625);
        float value28 = frac(product14);
        float value29 = frac(product15);
        float sum10 = 1.0 - value29;
        float sum11 = 1.0 - value28;
        float product18 = sum10 * sum11;
        float product19 = value28 * sum10;
        float product20 = value29 * sum11;
        float product21 = value29 * value28;

        value41 = (1.0 - value20 * 0.003921569) * product18;
        value45 = int(sum6 - value24 * 16.0);
        value49 = int(value24);
        value53 = value20 * 0.003921569 * product18;
        value42 = (1.0 - value21 * 0.003921569) * product19;
        value44 = (1.0 - value23 * 0.003921569) * product21;
        value54 = value21 * 0.003921569 * product19;
        value56 = value23 * 0.003921569 * product21;
        value46 = int(sum7 - value25 * 16.0);
        value47 = int(sum8 - value26 * 16.0);
        value48 = int(sum9 - value27 * 16.0);
        value50 = int(value25);
        value51 = int(value26);
        value52 = int(value27);
        value43 = (1.0 - value22 * 0.003921569) * product20;
        value55 = value22 * 0.003921569 * product20;
    }
    else
    {
        float2 ratio4 = (input.texcoord0.xz - value16.xy) / (value16.zw - value16.xy);
        float sum12 = 1.0 - ratio4.y;
        float product22 = ratio4.x * g_cascadeTMSize.x;
        float product23 = sum12 * g_cascadeTMSize.y;
        float2 ratio5 = 1.0 / g_cascadeTMSize.xy;
        float value30 = floor(product22);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio5.x * (value30 + 0.5), ratio5.y * (floor(product23) + 0.5)), 0.0, 0.0));
        float2 product24 = ratio5.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product25 = ratio5.y * (floor(sum12 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product24.x, product25.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product24.y, product25.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product24.x, product25.y), 0.0, 0.0));
        float value31 = floor(cascadeTM1Sample.x * 255.9961);
        float value32 = floor(cascadeTM1Sample1.x * 255.9961);
        float value33 = floor(cascadeTM1Sample2.x * 255.9961);
        float value34 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum13 = cascadeTM1Sample.x * 65535.0 - value31 * 256.0;
        float sum14 = cascadeTM1Sample1.x * 65535.0 - value32 * 256.0;
        float sum15 = cascadeTM1Sample2.x * 65535.0 - value33 * 256.0;
        float sum16 = cascadeTM1Sample3.x * 65535.0 - value34 * 256.0;
        float value35 = floor(sum13 * 0.0625);
        float value36 = floor(sum14 * 0.0625);
        float value37 = floor(sum15 * 0.0625);
        float value38 = floor(sum16 * 0.0625);
        float value39 = frac(product22);
        float value40 = frac(product23);
        float sum17 = 1.0 - value40;
        float sum18 = 1.0 - value39;
        float product26 = sum17 * sum18;
        float product27 = value39 * sum17;
        float product28 = value40 * sum18;
        float product29 = value40 * value39;

        value41 = (1.0 - value31 * 0.003921569) * product26;
        value45 = int(sum13 - value35 * 16.0);
        value49 = int(value35);
        value53 = product26 * (value31 * 0.003921569);
        value42 = (1.0 - value32 * 0.003921569) * product27;
        value44 = (1.0 - value34 * 0.003921569) * product29;
        value54 = product27 * (value32 * 0.003921569);
        value56 = product29 * (value34 * 0.003921569);
        value46 = int(sum14 - value36 * 16.0);
        value47 = int(sum15 - value37 * 16.0);
        value48 = int(sum16 - value38 * 16.0);
        value50 = int(value36);
        value51 = int(value37);
        value52 = int(value38);
        value43 = (1.0 - value33 * 0.003921569) * product28;
        value55 = product28 * (value33 * 0.003921569);
    }

    float sum19 = g_outlandTileBorderSize.z
        * frac((input.texcoord0.x - value16.x) / g_cascadeDesc[value17].tileScale.x) + g_outlandTileBorderSize.x;
    float sum20 = g_outlandTileBorderSize.w
        * frac((value16.w - input.texcoord0.z) / g_cascadeDesc[value17].tileScale.y) + g_outlandTileBorderSize.y;
    float4 outlandTileSetSample = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value45)));
    float product30 = max(outlandTileSetSample.w, 0.003921569) * value53;
    float4 outlandTileSetSample1 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value46)));
    float product31 = max(outlandTileSetSample1.w, 0.003921569) * value54;
    float4 outlandTileSetSample2 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value47)));
    float product32 = max(outlandTileSetSample2.w, 0.003921569) * value55;
    float4 outlandTileSetSample3 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value48)));
    float product33 = max(outlandTileSetSample3.w, 0.003921569) * value56;
    float4 outlandTileSetSample4 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value49)));
    float product34 = max(outlandTileSetSample4.w, 0.003921569) * value41;
    float4 outlandTileSetSample5 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value50)));
    float product35 = max(outlandTileSetSample5.w, 0.003921569) * value42;
    float4 outlandTileSetSample6 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value51)));
    float product36 = max(outlandTileSetSample6.w, 0.003921569) * value43;
    float4 outlandTileSetSample7 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum19, sum20, float(value52)));
    float product37 = max(outlandTileSetSample7.w, 0.003921569) * value44;
    float sum21 = dot(float4(product30, product31, product32, product33), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product34, product35, product36, product37), float4(1.0, 1.0, 1.0, 1.0));
    float ratio6 = product30 / sum21;
    float3 sum22 = outlandTileSetSample3.xyz * (product33 / sum21)
        + (outlandTileSetSample2.xyz * (product32 / sum21)
        + (outlandTileSetSample.xyz * ratio6 + product31 / sum21 * outlandTileSetSample1.xyz));
    float ratio7 = product34 / sum21;
    float ratio8 = product35 / sum21;
    float ratio9 = product36 / sum21;
    float ratio10 = product37 / sum21;
    float2 value57 = max(input.texcoord0.xz - g_atlasDescHM.bound.xy, 0.0);
    float2 value58 = max(g_atlasDescHM.bound.zw - input.texcoord0.xz, 0.0);

    output.sv_target0.w = 0.06666667;

    float sum2, value3, product2, factor, value72;
    float2 sum, gradientX, gradientY, sum1, value7, product4, product5, value9, product7, product8, value10, product10,
        product11;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;

    if (VtIsReady)
    {
        bool2 condition;
        float dotProduct, dotProduct1, dotProduct2, dotProduct3, value;

        if (VtSingleIndirectionTex)
        {
            float2 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum = transformed - floor(transformed);

            float2 product = transformed * g_vtFrustum0Params.x;

            gradientX = ddx(product);
            gradientY = ddy(product);
            dotProduct = dot(gradientX, gradientX);
            dotProduct1 = dot(gradientY, gradientY);
        }
        else
        {
            float4 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);

            sum1 = transformed1.xy - floor(transformed1.xy);

            float2 product1 = transformed1.xy * g_vtFrustum1Params.x;

            gradientX = ddx(product1);
            gradientY = ddy(product1);
            dotProduct2 = dot(gradientX, gradientX);
            dotProduct3 = dot(gradientY, gradientY);
            condition = transformed1.zw == saturate(transformed1.zw);
            value = log2(max(dotProduct3, dotProduct2));
        }

        if (VtSingleIndirectionTex)
        {
            value = log2(max(dotProduct1, dotProduct));
        }

        sum2 = max(value * 0.5, 0.0);

        float2 sum3;

        if (VtColorPassFilter != 1 && !VtUseSlowAndFastCaches)
        {
            sum3 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5) * float2(1.06, 0.138)
                + float2(0.164, 0.839);
        }

        float value1;

        if (VtColorPassFilter != 1 && !VtSingleIndirectionTex)
        {
            value1 = log2(min(dotProduct3, dotProduct2));
        }
        else if (VtColorPassFilter != 1)
        {
            value1 = log2(min(dotProduct1, dotProduct));
        }

        if (VtColorPassFilter != 1)
        {
            sum2 -= min(sum2 - max(value1 * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
                : VtColorPassFilter == 8 ? 3.0 : 4.0);
        }

        float value5, value6;

        if (!VtSingleIndirectionTex)
        {
            if (condition.y && condition.x && sum2 < g_vtFrustum1Params.y)
            {
                float value4 = floor(sum2);

                vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum1, value4);
            }
            else
            {
                vtFrustum1IndirectionTextureXyzw = 0.0;
            }

            if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
            {
                float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

                sum1 = transformed2 - floor(transformed2);
                vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum1, floor(sum2 - g_vtFrustum1Params.y));
            }

            value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));

            if (!VtUseSlowAndFastCaches)
            {
                value6 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            }
        }
        else
        {
            float value2 = floor(sum2);

            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtFrustum0IndirectionTextureSampler,
                float4(sum, 0.0, value2));
            value3 = frac(abs(vtFrustum0IndirectionTextureSample.w));

            if (!VtUseSlowAndFastCaches)
            {
                value5 = floor(abs(vtFrustum0IndirectionTextureSample.w));
            }
        }

        float vtFrustum0IndirectionTextureZ;

        if (!VtSingleIndirectionTex)
        {
            vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
        }
        else
        {
            vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
        }

        factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);

        if (VtColorPassFilter != 1)
        {
            product2 = value3 * 16.0;

            if (!VtUseSlowAndFastCaches)
            {
                float value8 = exp2(-product2);
                float4 product3 = value8 * g_vtAtlas0Params.xyxy * sum3.xxyy;

                product4 = gradientX * product3.xy;
                product5 = gradientY * product3.zw;

                float4 product6 = value8 * g_vtAtlas1Params.xyxy * sum3.xxyy;

                product7 = gradientX * product6.xy;
                product8 = gradientY * product6.zw;

                float4 product9 = value8 * g_vtAtlas2Params.xyxy * sum3.xxyy;

                product10 = gradientX * product9.xy;
                product11 = gradientY * product9.zw;
            }
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (!VtSingleIndirectionTex)
            {
                value7 = value6 * g_vtAtlas0Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy;
            }
            else
            {
                value7 = value5 * g_vtAtlas0Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
            }

            if (!VtSingleIndirectionTex)
            {
                value9 = value6 * g_vtAtlas1Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy;
            }
            else
            {
                value9 = value5 * g_vtAtlas1Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
            }

            if (!VtSingleIndirectionTex)
            {
                value10 = value6 * g_vtAtlas2Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy;
            }
            else
            {
                value10 = value5 * g_vtAtlas2Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
            }

            if (VtColorPassFilter == 1)
            {
                value72 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
            }
        }
    }

    float vtAtlas2TextureY;
    float2 value59, value60;
    float3 vtAtlas0TextureXyz;
    float4 vtAtlas1TextureXyzw;

    if (!VtUseSlowAndFastCaches && (VtColorPassFilter == 1 || VtSingleIndirectionTex) || VtColorPassFilter == 1
        && VtSingleIndirectionTex || !VtIsReady)
    {
        value60 = min(value58, value57);
    }
    else
    {
        value59 = min(value57, value58);

        if (!VtSingleIndirectionTex && VtUseSlowAndFastCaches)
        {
            if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
            {
                float value67 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
                float value68 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);

                vtAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value67
                    * g_vtSlowCacheAtlas0Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy, value68).xyz;
                vtAtlas1TextureXyzw = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value67
                    * g_vtSlowCacheAtlas1Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy, value68);
                vtAtlas2TextureY = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value67
                    * g_vtSlowCacheAtlas2Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy, value68).y;
            }
            else
            {
                float value69 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
                float2 sum27 = value69 * g_vtAtlas0Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy;
                float2 sum29 = value69 * g_vtAtlas1Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy;
                float2 sum30 = value69 * g_vtAtlas2Params.xy * sum1 + vtFrustum1IndirectionTextureXyzw.xy;
                float value71;
                float2 product49, product50, product52, product53, product55, product56;

                if (VtColorPassFilter != 1)
                {
                    float value70 = exp2(-product2);
                    float2 sum28 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                        * float2(1.06, 0.138) + float2(0.164, 0.839);
                    float4 product48 = value70 * g_vtAtlas0Params.xyxy * sum28.xxyy;

                    product49 = gradientX * product48.xy;
                    product50 = gradientY * product48.zw;

                    float4 product51 = value70 * g_vtAtlas1Params.xyxy * sum28.xxyy;

                    product52 = gradientX * product51.xy;
                    product53 = gradientY * product51.zw;

                    float4 product54 = value70 * g_vtAtlas2Params.xyxy * sum28.xxyy;

                    product55 = gradientX * product54.xy;
                    product56 = gradientY * product54.zw;
                }
                else
                {
                    value71 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                    vtAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum27, value71).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    vtAtlas0TextureXyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum27,
                        product49, product50).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum27, product49, product50).xyz, factor);
                }
                else
                {
                    vtAtlas1TextureXyzw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum29, value71);
                }

                if (VtColorPassFilter != 1)
                {
                    vtAtlas1TextureXyzw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum29,
                        product52, product53), g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum29, product52,
                        product53), factor);
                }
                else
                {
                    vtAtlas2TextureY = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum30, value71).y;
                }

                if (VtColorPassFilter != 1)
                {
                    vtAtlas2TextureY = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum30,
                        product55, product56).y,
                        g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum30, product55, product56).y, factor);
                }
            }
        }
    }

    float value61;

    if (!VtUseSlowAndFastCaches && (VtColorPassFilter == 1 || VtSingleIndirectionTex) || VtColorPassFilter == 1
        && VtSingleIndirectionTex || !VtIsReady)
    {
        value61 = min(value60.y, value60.x);
    }
    else
    {
        value61 = min(value59.y, value59.x);
    }

    float product38 = (1.0 - min(value61 / g_cascadeTransitionRange, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float sum33, value73, factor1, sum35;
    float2 sum32;

    if (VtIsReady)
    {
        if (VtSingleIndirectionTex && VtUseSlowAndFastCaches)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value62 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value63 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);

                vtAtlas2TextureY = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value62
                    * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum0IndirectionTextureSample.xy, value63).y;
                vtAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value62
                    * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum0IndirectionTextureSample.xy, value63).xyz;
                vtAtlas1TextureXyzw = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value62
                    * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum0IndirectionTextureSample.xy, value63);
            }
            else
            {
                float value64 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum23 = value64 * g_vtAtlas0Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
                float2 sum25 = value64 * g_vtAtlas1Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
                float2 sum26 = value64 * g_vtAtlas2Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
                float value66;
                float2 product40, product41, product43, product44, product46, product47;

                if (VtColorPassFilter != 1)
                {
                    float value65 = exp2(-product2);
                    float2 sum24 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                        * float2(1.06, 0.138) + float2(0.164, 0.839);
                    float4 product39 = value65 * g_vtAtlas0Params.xyxy * sum24.xxyy;

                    product40 = gradientX * product39.xy;
                    product41 = gradientY * product39.zw;

                    float4 product42 = value65 * g_vtAtlas1Params.xyxy * sum24.xxyy;

                    product43 = gradientX * product42.xy;
                    product44 = gradientY * product42.zw;

                    float4 product45 = value65 * g_vtAtlas2Params.xyxy * sum24.xxyy;

                    product46 = gradientX * product45.xy;
                    product47 = gradientY * product45.zw;
                }
                else
                {
                    value66 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                    vtAtlas2TextureY = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum26, value66).y;
                }

                if (VtColorPassFilter != 1)
                {
                    vtAtlas2TextureY = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum26,
                        product46, product47).y,
                        g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum26, product46, product47).y, factor);
                }
                else
                {
                    vtAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum23, value66).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    vtAtlas0TextureXyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum23,
                        product40, product41).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum23, product40, product41).xyz, factor);
                }
                else
                {
                    vtAtlas1TextureXyzw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum25, value66);
                }

                if (VtColorPassFilter != 1)
                {
                    vtAtlas1TextureXyzw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum25,
                        product43, product44), g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum25, product43,
                        product44), factor);
                }
            }
        }
        else if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas1TextureXyzw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value9, value72);
            }
            else
            {
                vtAtlas1TextureXyzw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value9, product7,
                    product8), g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, value9, product7, product8),
                    factor);
            }

            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureY = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value10, value72).y;
            }
            else
            {
                vtAtlas2TextureY = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value10, product10,
                    product11).y, g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, value10, product10,
                    product11).y, factor);
            }
        }

        float2 sum31 = vtAtlas1TextureXyzw.yw * 2.0 - 1.0;
        float dotProduct4 = dot(float3(sum31.yx, 1.0), float3(-sum31.yx, 1.0));

        sum33 = dotProduct4 * 2.0 - 1.0;
        sum32 = sqrt(max(dotProduct4, 0.0001)) * sum31 * 2.0 + 0.0;
        value73 = rsqrt(dot(float3(sum32.y, sum33, sum32.x), float3(sum32.y, sum33, sum32.x)));
        factor1 = saturate(vtAtlas1TextureXyzw.x * 3.0 - 2.0);
        sum35 = 1.0 - vtAtlas1TextureXyzw.x;

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value7, value72).xyz;
            }
            else
            {
                vtAtlas0TextureXyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value7, product4,
                    product5).xyz, g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, value7, product4,
                    product5).xyz, factor);
            }
        }
    }
    else
    {
        vtAtlas0TextureXyz = tex2Dlod(g_vtAtlasSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
    }

    float3 value74;

    if (VtIsReady)
    {
        value74 = normalize(float3(sum32.y, sum33, sum32.x));
    }
    else
    {
        value74 = float3(0.0, 1.0, 0.0);
    }

    float value76;

    if (VtIsReady)
    {
        value76 = -sum33 * value73;
    }
    else
    {
        value76 = -1.0;
    }

    float2 value75;

    if (VtIsReady)
    {
        value75 = -sum32 * value73;
    }
    else
    {
        value75 = -0.0;
    }

    float2 sum34 = (product38 * (value75 + sum4) + value74.zx) * 0.5 + 0.5;

    output.sv_target1.xyz = float3(sum34.y, (product38 * (value76 + value18) + value74.y) * 0.5 + 0.5, sum34.x);
    output.sv_target2 = float4(lerp(vtAtlas0TextureXyz, outlandTileSetSample7.xyz * ratio10
        + (outlandTileSetSample6.xyz * ratio9
        + (outlandTileSetSample5.xyz * ratio8 + (outlandTileSetSample4.xyz * ratio7 + sum22))), product38), product38
        * (cascadeNM0X - 1.0) + 1.0);

    if (VtIsReady)
    {
        output.sv_target1.w = sum35 - product38 * sum35;
    }
    else
    {
        output.sv_target1.w = 0.0;
        output.sv_target0.xyz = float3(product38 * float2(0.23137255, 0.09803922), 0.0);
    }

    if (VtIsReady)
    {
        output.sv_target0.xyz = float3(product38 * (0.23137255 - factor1 * 0.23137255) + factor1 * 0.23137255,
            lerp(vtAtlas2TextureY, 0.09803922, product38), vtAtlas1TextureXyzw.z - product38 * vtAtlas1TextureXyzw.z);
    }

    return output;
}

VS_OUTPUT fxo_entry11(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float2 sum1 = instancingStreamSample1.x * input.texcoord0.zw
        * saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y)) + sum;
    bool condition = 0 < g_cascadesCount;
    float2 value1 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value2 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value2.y * (value1.y * (value2.x * value1.x));
    bool condition1 = condition && product * product == 0.0;
    int value3 = condition1 ? 1 : 0;
    bool condition2 = value3 < g_cascadesCount && condition1;
    float2 sum2 = sum1 - g_cascadeDesc[1].bound.xy;
    float2 value4 = max(sum2, 0.0);
    float2 value5 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value5.y * (value4.y * (value5.x * value4.x));
    float4 value6 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    int value7 = condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value3;
    float cascadeHM0X;

    if (value7 == 0)
    {
        float2 ratio = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value6.xy) / (value6.zw - value6.xy);

        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }

    float2 sum3 = value6.zw - value6.xy;
    float product2 = min(sum3.y, sum3.x) * 0.1;
    float2 value8 = min(condition2 ? value5 : condition ? value2 : 0.0, condition2 ? value4 : condition ? value1 : 0.0);
    float product3 = (g_cascadesCount != 0 ? 1.0 : 0.0) * (1.0 - min(min(value8.y, value8.x) / product2, 1.0));

    if (value7 + 1 < g_cascadesCount && 0.0 < product3)
    {
        float2 ratio2 = sum2 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);

        cascadeHM0X = lerp(cascadeHM0X,
            tex2Dlod(cascadeHM1Sampler, float4(float2(ratio2.x, 1.0 - ratio2.y), 0.0, 0.0)).x, product3);
    }

    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum4 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value9 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value10 = max(sum1 - value9.xy, 0.0);
    float2 value11 = max(value9.zw - sum1, 0.0);
    float product4 = value11.y * (value10.y * (value11.x * value10.x));

    output.sv_position0 = float4(transformed.xy, product4 * product4 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord1 = float2(sum4.x, 1.0 - sum4.y);
    output.texcoord2 = float4(sum1.x, cascadeHM0X, sum1.y, 0.0);

    return output;
}

PS_OUTPUT fxo_entry12(VS_OUTPUT input, uniform bool VtIsReady)
{
    PS_OUTPUT output;
    float2 value = max(input.texcoord0.xz - g_atlasDescHM.bound.xy, 0.0);
    float2 value1 = max(g_atlasDescHM.bound.zw - input.texcoord0.xz, 0.0);
    float product = value1.y * (value.y * (value1.x * value.x));

    if (product * product != 0.0)
    {
        discard;
    }

    float2 sum = input.texcoord0.xz - g_cascadeDesc[0].bound.xy;
    float2 sum1 = g_cascadeDesc[0].bound.zw - input.texcoord0.xz;
    float2 sum2 = g_cascadeDesc[0].bound.zw - g_cascadeDesc[0].bound.xy;
    float2 ratio = sum / sum2;
    float sum3 = 1.0 - ratio.y;
    float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, sum3));
    float2 sum4 = cascadeNM0Sample.yw * 2.0 - 1.0;
    float value2 = sqrt(1.0 - min(dot(sum4.yx, sum4.yx), 1.0));
    float product1 = ratio.x * g_cascadeTMSize.x;
    float product2 = sum3 * g_cascadeTMSize.y;
    float2 ratio1 = 1.0 / g_cascadeTMSize.xy;
    float value3 = floor(product1);
    float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
        float4(float2(ratio1.x * (value3 + 0.5), ratio1.y * (floor(product2) + 0.5)), 0.0, 0.0));
    float2 product3 = ratio1.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
    float2 product4 = ratio1.y * (floor(sum3 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
    float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product3.x, product4.x), 0.0, 0.0));
    float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product3.y, product4.y), 0.0, 0.0));
    float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product3.x, product4.y), 0.0, 0.0));
    float value4 = floor(cascadeTM0Sample.x * 255.9961);
    float value5 = floor(cascadeTM0Sample1.x * 255.9961);
    float value6 = floor(cascadeTM0Sample2.x * 255.9961);
    float value7 = floor(cascadeTM0Sample3.x * 255.9961);
    float sum5 = cascadeTM0Sample.x * 65535.0 - value4 * 256.0;
    float sum6 = cascadeTM0Sample1.x * 65535.0 - value5 * 256.0;
    float sum7 = cascadeTM0Sample2.x * 65535.0 - value6 * 256.0;
    float sum8 = cascadeTM0Sample3.x * 65535.0 - value7 * 256.0;
    float value8 = floor(sum5 * 0.0625);
    float value9 = floor(sum6 * 0.0625);
    float value10 = floor(sum7 * 0.0625);
    float value11 = floor(sum8 * 0.0625);
    float value12 = frac(product1);
    float value13 = frac(product2);
    float sum9 = 1.0 - value13;
    float sum10 = 1.0 - value12;
    float product5 = sum9 * sum10;
    float product6 = value12 * sum9;
    float product7 = value13 * sum10;
    float product8 = value13 * value12;
    float sum11 = g_outlandTileBorderSize.z * frac(sum.x / g_cascadeDesc[0].tileScale.x) + g_outlandTileBorderSize.x;
    float sum12 = g_outlandTileBorderSize.w * frac(sum1.y / g_cascadeDesc[0].tileScale.y) + g_outlandTileBorderSize.y;
    float4 outlandTileSetSample = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum5 - value8 * 16.0)));
    float product9 = max(outlandTileSetSample.w, 0.003921569) * (value4 * 0.003921569 * product5);
    float4 outlandTileSetSample1 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum6 - value9 * 16.0)));
    float product10 = max(outlandTileSetSample1.w, 0.003921569) * (value5 * 0.003921569 * product6);
    float4 outlandTileSetSample2 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum7 - value10 * 16.0)));
    float product11 = max(outlandTileSetSample2.w, 0.003921569) * (value6 * 0.003921569 * product7);
    float4 outlandTileSetSample3 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
        float3(sum11, sum12, trunc(sum8 - value11 * 16.0)));
    float product12 = max(outlandTileSetSample3.w, 0.003921569) * (value7 * 0.003921569 * product8);
    float4 outlandTileSetSample4 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value8));
    float product13 = max(outlandTileSetSample4.w, 0.003921569) * ((1.0 - value4 * 0.003921569) * product5);
    float4 outlandTileSetSample5 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value9));
    float product14 = max(outlandTileSetSample5.w, 0.003921569) * ((1.0 - value5 * 0.003921569) * product6);
    float4 outlandTileSetSample6 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value10));
    float product15 = max(outlandTileSetSample6.w, 0.003921569) * ((1.0 - value6 * 0.003921569) * product7);
    float4 outlandTileSetSample7 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum11, sum12, value11));
    float product16 = max(outlandTileSetSample7.w, 0.003921569) * ((1.0 - value7 * 0.003921569) * product8);
    float sum13 = dot(float4(product9, product10, product11, product12), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product13, product14, product15, product16), float4(1.0, 1.0, 1.0, 1.0));
    float ratio2 = product9 / sum13;
    float3 sum14 = outlandTileSetSample3.xyz * (product12 / sum13)
        + (outlandTileSetSample2.xyz * (product11 / sum13)
        + (outlandTileSetSample.xyz * ratio2 + product10 / sum13 * outlandTileSetSample1.xyz));
    float ratio3 = product13 / sum13;
    float3 sum15 = outlandTileSetSample7.xyz * (product16 / sum13)
        + (outlandTileSetSample6.xyz * (product15 / sum13)
        + (outlandTileSetSample5.xyz * (product14 / sum13) + (outlandTileSetSample4.xyz * ratio3 + sum14)));
    float product17 = min(sum2.y, sum2.x) * 0.1;
    float2 value14 = min(max(sum, 0.0), max(sum1, 0.0));
    float product18 = (1.0 - min(min(value14.y, value14.x) / product17, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float cascadeNM0X;
    float3 value26;

    if (1 < g_cascadesCount && 0.0 < product18)
    {
        float2 sum16 = input.texcoord0.xz - g_cascadeDesc[1].bound.xy;
        float2 ratio4 = sum16 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
        float sum17 = 1.0 - ratio4.y;
        float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio4.x, sum17));
        float2 sum18 = cascadeNM1Sample.yw * 2.0 - 1.0;
        float product19 = ratio4.x * g_cascadeTMSize.x;
        float product20 = sum17 * g_cascadeTMSize.y;
        float value15 = floor(product19);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio1.x * (value15 + 0.5), ratio1.y * (floor(product20) + 0.5)), 0.0, 0.0));
        float2 product21 = ratio1.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product22 = ratio1.y * (floor(sum17 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product21.x, product22.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product21.y, product22.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product21.x, product22.y), 0.0, 0.0));
        float value16 = floor(cascadeTM1Sample.x * 255.9961);
        float value17 = floor(cascadeTM1Sample1.x * 255.9961);
        float value18 = floor(cascadeTM1Sample2.x * 255.9961);
        float value19 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum19 = cascadeTM1Sample.x * 65535.0 - value16 * 256.0;
        float sum20 = cascadeTM1Sample1.x * 65535.0 - value17 * 256.0;
        float sum21 = cascadeTM1Sample2.x * 65535.0 - value18 * 256.0;
        float sum22 = cascadeTM1Sample3.x * 65535.0 - value19 * 256.0;
        float value20 = floor(sum19 * 0.0625);
        float value21 = floor(sum20 * 0.0625);
        float value22 = floor(sum21 * 0.0625);
        float value23 = floor(sum22 * 0.0625);
        float value24 = frac(product19);
        float value25 = frac(product20);
        float sum23 = 1.0 - value25;
        float sum24 = 1.0 - value24;
        float product23 = sum23 * sum24;
        float product24 = value24 * sum23;
        float product25 = value25 * sum24;
        float product26 = value25 * value24;
        float sum25 = g_outlandTileBorderSize.z * frac(sum16.x / g_cascadeDesc[1].tileScale.x)
            + g_outlandTileBorderSize.x;
        float sum26 = g_outlandTileBorderSize.w
            * frac((g_cascadeDesc[1].bound.w - input.texcoord0.z) / g_cascadeDesc[1].tileScale.y)
            + g_outlandTileBorderSize.y;
        float4 outlandTileSetSample8 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum19 - value20 * 16.0)));
        float product27 = max(outlandTileSetSample8.w, 0.003921569) * (value16 * 0.003921569 * product23);
        float4 outlandTileSetSample9 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum20 - value21 * 16.0)));
        float product28 = max(outlandTileSetSample9.w, 0.003921569) * (value17 * 0.003921569 * product24);
        float4 outlandTileSetSample10 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum21 - value22 * 16.0)));
        float product29 = max(outlandTileSetSample10.w, 0.003921569) * (value18 * 0.003921569 * product25);
        float4 outlandTileSetSample11 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared,
            float3(sum25, sum26, trunc(sum22 - value23 * 16.0)));
        float product30 = max(outlandTileSetSample11.w, 0.003921569) * (value19 * 0.003921569 * product26);
        float4 outlandTileSetSample12 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value20));
        float product31 = max(outlandTileSetSample12.w, 0.003921569) * ((1.0 - value16 * 0.003921569) * product23);
        float4 outlandTileSetSample13 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value21));
        float product32 = max(outlandTileSetSample13.w, 0.003921569) * ((1.0 - value17 * 0.003921569) * product24);
        float4 outlandTileSetSample14 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value22));
        float product33 = max(outlandTileSetSample14.w, 0.003921569) * ((1.0 - value18 * 0.003921569) * product25);
        float4 outlandTileSetSample15 = g_outlandTileSet.Sample(SS_OUTLAND_TILES_shared, float3(sum25, sum26, value23));
        float product34 = max(outlandTileSetSample15.w, 0.003921569) * ((1.0 - value19 * 0.003921569) * product26);
        float sum27 = dot(float4(product27, product28, product29, product30), float4(1.0, 1.0, 1.0, 1.0))
            + dot(float4(product31, product32, product33, product34), float4(1.0, 1.0, 1.0, 1.0));
        float ratio5 = product27 / sum27;
        float3 sum28 = outlandTileSetSample11.xyz * (product30 / sum27)
            + (outlandTileSetSample10.xyz * (product29 / sum27)
            + (outlandTileSetSample8.xyz * ratio5 + product28 / sum27 * outlandTileSetSample9.xyz));
        float ratio6 = product31 / sum27;
        float ratio7 = product32 / sum27;

        cascadeNM0X = lerp(cascadeNM0Sample.x, cascadeNM1Sample.x, product18);
        value26 = normalize(float3(lerp(sum4.yx, sum18.yx, product18),
            lerp(value2, sqrt(1.0 - min(dot(sum18.yx, sum18.yx), 1.0)), product18)));
        sum15 = lerp(sum15, outlandTileSetSample15.xyz * (product34 / sum27)
            + (outlandTileSetSample14.xyz * (product33 / sum27)
            + (outlandTileSetSample13.xyz * ratio7 + (outlandTileSetSample12.xyz * ratio6 + sum28))), product18);
    }
    else
    {
        cascadeNM0X = cascadeNM0Sample.x;
        value26 = float3(sum4.yx, value2);
    }

    output.sv_target0 = float4(0.23137255, 0.09803922, 0.0, 0.06666667);
    output.sv_target1 = float4(value26.xzy * 0.5 + 0.5, 0.0);
    output.sv_target2 = float4(sum15, cascadeNM0X - 1.0 + 1.0);

    return output;
}

VS_OUTPUT_1 fxo_entry13(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value + 2);
    float2 sum = input.texcoord0.xy * instancingStreamSample.w + instancingStreamSample.xz;
    float factor = saturate(instancingStreamSample1.z * (length(sum - g_cameraTarget.xz) - instancingStreamSample1.y));
    float2 product = instancingStreamSample1.x * input.texcoord0.zw;
    float2 sum1 = product * factor + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value1 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value1;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value1 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value2 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value3 = floor(atlasIndirectHMSample.x - value2 / g_atlasDescHM.grid.z);
    float sum4 = value3 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum5 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum6 = (value3 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum4;
    float sum7 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum5;
    float sum8 = min(sum6, sum3.x * sum6) + sum4;
    float sum9 = min(sum7, sum3.y * sum7) + sum5;
    float value4 = frac(sum8);
    float value5 = frac(sum9);
    int value6 = int(sum8);
    int value7 = int(sum9);
    float4 atlasTilesHMSample = g_atlasTilesHM.Load(int3(value6, value7, 0));
    int value8 = value6 + 1;
    int value9 = 0 + 0;
    float4 atlasTilesHMSample1 = g_atlasTilesHM.Load(int3(value8, value7 + 0, value9));
    int value10 = value6 + 0;
    int value11 = value7 + 1;
    float blended = lerp(lerp(atlasTilesHMSample.x, atlasTilesHMSample1.x, value4),
        lerp(g_atlasTilesHM.Load(int3(value10, value11, value9)).x,
        g_atlasTilesHM.Load(int3(value8, value11, value9)).x, value4), value5);
    float4 sum10 = g_terrainBorder.offset - sum1.xyxy * g_terrainBorder.scale;
    float2 value12 = min(sum10.yw, sum10.xz);
    float sum11 = 1.0 - saturate(min(value12.y, value12.x));
    float value13 = sum11 * sum11 != 0.0 ? 1.0 : 0.0;
    float2 sum12 = sum1 - g_cameraTarget.xz;
    float vectorLength = length(float3(sum12.x, blended - g_cameraTarget.y, sum12.y));
    float ratio = vectorLength / g_vtDisplacementDistance;
    float4 transformed = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_vtFrustum1IndirectionTexMat);
    float2 sum13 = transformed.xy - floor(transformed.xy);
    bool2 condition = saturate(transformed.zw) == transformed.zw;
    float4 vtFrustum1IndirectionTextureXyzw;

    if (condition.y && condition.x)
    {
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum13, g_vtParams.w - 4.0);
    }
    else
    {
        vtFrustum1IndirectionTextureXyzw = 0.0;
    }

    if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
    {
        float2 transformed1 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_vtFrustum0IndirectionTexMat).xy;

        sum13 = transformed1 - floor(transformed1);
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum13, 0.0);
    }

    float2 value14;

    if (int(g_vtParams.w - frac(abs(vtFrustum1IndirectionTextureXyzw.w)) * 16.0) >= 3
        && 0.0 != vtFrustum1IndirectionTextureXyzw.w)
    {
        float factor1 = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum1IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);

        value14 = factor1 * (tex2Dlod(g_vtAtlasSampler,
            float4(floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas3Params.xy * sum13
            + vtFrustum1IndirectionTextureXyzw.xy, 0.0, 0.0)).xy - 0.5) + 0.5;
    }
    else
    {
        value14 = 0.5;
    }

    float2 sum14 = value14 * 2.0 - 1.0;
    float3 transformed2 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade1[0].cullMatrix).xyw;
    float2 ratio1 = transformed2.xy / transformed2.z;
    bool2 condition1 = ratio1 >= -1.0;
    bool2 condition2 = 1.0 >= ratio1;
    bool condition3 = condition1.y && condition1.x && condition2.y && condition2.x;
    float2 transformed3 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade1[0].textureMatrix).xy;
    float3 transformed4 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade1[1].cullMatrix).xyw;
    float2 ratio2 = transformed4.xy / transformed4.z;
    bool2 condition4 = ratio2 >= -1.0;
    bool2 condition5 = 1.0 >= ratio2;
    bool condition6 = condition4.y && condition4.x && condition5.y && condition5.x;
    float value15;
    float2 value16;

    if (condition6)
    {
        float2 factor2 = saturate((abs(ratio1) - 0.4) * 1.6666666);

        value15 = max(factor2.y, factor2.x);

        float3 transformed5 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade1[0].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed5.xy / transformed5.z), normalize(ratio1)))
        {
            value15 = 0.0;
        }

        value16 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade1[1].textureMatrix).xy;
    }
    else
    {
        value15 = 0.0;
        value16 = transformed3;
    }

    float2 value17 = condition3 ? transformed3 : 0.0;
    float2 value18 = condition3 ? value16 : 0.0;
    float value19 = condition3 ? value15 : 0.0;

    if (!condition3)
    {
        float2 transformed6 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade1[1].textureMatrix).xy;

        value17 = condition6 ? transformed6 : value17;
        condition3 = condition6 ? true : false;
        value18 = condition6 ? transformed6 : value18;
    }

    float2 afAtlasTexture1Xw;

    if (condition3)
    {
        float4 afAtlasTexture1Sample = tex2Dlod(g_afAtlasSampler1Sampler, float4(value17, 0.0, 0.0));

        if (0.001 < value19)
        {
            afAtlasTexture1Xw = lerp(afAtlasTexture1Sample.xw,
                tex2Dlod(g_afAtlasSampler1Sampler, float4(value18, 0.0, 0.0)).xw, value19);
        }
        else
        {
            afAtlasTexture1Xw = afAtlasTexture1Sample.xw;
        }
    }
    else
    {
        afAtlasTexture1Xw = 0.0;
    }

    float value20 = condition3 ? afAtlasTexture1Xw.y * 2.0 - 1.0 : 0.0;
    float value21 = condition3 ? afAtlasTexture1Xw.x : 0.0;
    float3 transformed7 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade2[0].cullMatrix).xyw;
    float2 ratio3 = transformed7.xy / transformed7.z;
    bool2 condition7 = ratio3 >= -1.0;
    bool2 condition8 = 1.0 >= ratio3;
    bool condition9 = condition7.y && condition7.x && condition8.y && condition8.x;
    float2 transformed8 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade2[0].textureMatrix).xy;
    float3 transformed9 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade2[1].cullMatrix).xyw;
    float2 ratio4 = transformed9.xy / transformed9.z;
    bool2 condition10 = ratio4 >= -1.0;
    bool2 condition11 = 1.0 >= ratio4;
    bool condition12 = condition10.y && condition10.x && condition11.y && condition11.x;
    float value22;
    float2 value23;

    if (condition12)
    {
        float2 factor3 = saturate((abs(ratio3) - 0.4) * 1.6666666);

        value22 = max(factor3.y, factor3.x);

        float3 transformed10 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade2[0].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed10.xy / transformed10.z), normalize(ratio3)))
        {
            value22 = 0.0;
        }

        value23 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade2[1].textureMatrix).xy;
    }
    else
    {
        value22 = 0.0;
        value23 = transformed8;
    }

    float2 value24 = condition9 ? transformed8 : 0.0;
    float2 value25 = condition9 ? value23 : 0.0;
    float value26 = condition9 ? value22 : 0.0;

    if (!condition9)
    {
        float2 transformed11 = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_afCascade2[1].textureMatrix).xy;

        value24 = condition12 ? transformed11 : value24;
        condition9 = condition12 ? true : false;
        value25 = condition12 ? transformed11 : value25;
    }

    float afAtlasTexture2W;

    if (condition9)
    {
        float4 afAtlasTexture2Sample = tex2Dlod(g_afAtlasSampler2Sampler, float4(value24, 0.0, 0.0));

        if (0.001 < value26)
        {
            afAtlasTexture2W = lerp(afAtlasTexture2Sample.w,
                tex2Dlod(g_afAtlasSampler2Sampler, float4(value25, 0.0, 0.0)).w, value26);
        }
        else
        {
            afAtlasTexture2W = afAtlasTexture2Sample.w;
        }
    }
    else
    {
        afAtlasTexture2W = 0.0;
    }

    float factor4 = saturate((condition9 ? afAtlasTexture2W : 0.0) * 7.692308);
    float product1 = factor4 * factor4 * (3.0 - factor4 * 2.0) * (17.0 / g_tessFactorMax);
    float value27 = g_tessZoomMode ? 15.0 / (g_tessDistZoomDependency * (g_lodCameraPos.w - 1.0) + 1.0) : 15.0;

    output.sv_position0 = float4(sum1.x, blended, sum1.y, 1.0
        - min(1.0 - 1.0 / g_tessFactorMax, saturate(vectorLength * g_tessDistanceRcp + value13)));
    output.texcoord0 = product / instancingStreamSample.w * factor + input.texcoord0.xy;
    output.texcoord1 = float4(sum14.x, sqrt(1.0 - min(dot(sum14, sum14), 1.0)), sum14.y, 1.0
        - saturate(value13 + ratio));
    output.texcoord2 = float3(product1, 1.0 - saturate(vectorLength / value27), (1.0 - saturate(value21 * 1.25))
        * value20);

    return output;
}

PS_OUTPUT fxo_entry14(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;

    output.sv_target0.w = 0.06666667;

    float factor, value19, vtAtlas2TextureX, dotProduct4;
    float2 product4, product5, value7, blended, vtSlowCacheAtlas2TextureXy, vtSlowCacheAtlas2TextureXy1, sum13;
    float3 gradientX1, gradientY1, product12, vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1,
        vtAtlas1TextureXyw;
    float4 vtSlowCacheAtlas1TextureXyzw, vtSlowCacheAtlas1TextureXyzw1, blended1, vtAtlas2TextureSample,
        vtAtlas1TextureSample;

    if (VtIsReady)
    {
        float sum2, value3, value2;
        float2 gradientX, gradientY, sum;
        float4 vtFrustum1IndirectionTextureXyzw;

        if (!VtSingleIndirectionTex)
        {
            float4 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);

            sum = transformed.xy - floor(transformed.xy);

            float2 product = transformed.xy * g_vtFrustum1Params.x;

            gradientX = ddx(product);
            gradientY = ddy(product);

            float dotProduct = dot(gradientX, gradientX);
            float dotProduct1 = dot(gradientY, gradientY);
            bool2 condition = transformed.zw == saturate(transformed.zw);

            sum2 = max(log2(max(dotProduct1, dotProduct)) * 0.5, 0.0);

            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct1, dotProduct)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }

            if (condition.y && condition.x && sum2 < g_vtFrustum1Params.y)
            {
                float value1 = floor(sum2);

                vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, value1);
            }
            else
            {
                vtFrustum1IndirectionTextureXyzw = 0.0;
            }

            if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
            {
                float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

                sum = transformed2 - floor(transformed2);
                vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum, floor(sum2 - g_vtFrustum1Params.y));
            }

            value2 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));

            if (!VtUseSlowAndFastCaches)
            {
                value3 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            }
        }

        gradientX1 = ddx(input.texcoord2.xyz);
        gradientY1 = ddy(input.texcoord2.xyz);
        product12 = gradientX1 * gradientY1.zxy;

        float vtFrustum0IndirectionTextureZ;
        float2 sum1;
        float4 vtFrustum0IndirectionTextureSample;

        if (VtSingleIndirectionTex)
        {
            float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;

            sum1 = transformed1 - floor(transformed1);

            float2 product1 = transformed1 * g_vtFrustum0Params.x;

            gradientX = ddx(product1);
            gradientY = ddy(product1);

            float dotProduct2 = dot(gradientY, gradientY);
            float dotProduct3 = dot(gradientX, gradientX);

            sum2 = max(log2(max(dotProduct2, dotProduct3)) * 0.5, 0.0);

            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct2, dotProduct3)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }

            float value = floor(sum2);

            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtFrustum0IndirectionTextureSampler,
                float4(sum1, 0.0, value));
            value2 = frac(abs(vtFrustum0IndirectionTextureSample.w));
        }
        else
        {
            vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
        }

        if (VtSingleIndirectionTex)
        {
            vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
        }

        factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);

        float2 sum3;

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter != 1)
            {
                sum3 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5) * float2(1.06, 0.138)
                    + float2(0.164, 0.839);
            }
            else
            {
                value19 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
            }
        }

        float product2;
        float2 product7, product8, product10, product11;

        if (VtColorPassFilter != 1)
        {
            product2 = value2 * 16.0;

            if (!VtUseSlowAndFastCaches)
            {
                float value4 = exp2(-product2);
                float4 product3 = value4 * g_vtAtlas0Params.xyxy * sum3.xxyy;

                product4 = gradientX * product3.xy;
                product5 = gradientY * product3.zw;

                float4 product6 = value4 * g_vtAtlas1Params.xyxy * sum3.xxyy;

                product7 = gradientX * product6.xy;
                product8 = gradientY * product6.zw;

                float4 product9 = value4 * g_vtAtlas2Params.xyxy * sum3.xxyy;

                product10 = gradientX * product9.xy;
                product11 = gradientY * product9.zw;
            }
        }

        float2 value6, value8;

        if (!VtUseSlowAndFastCaches)
        {
            float value5;

            if (VtSingleIndirectionTex)
            {
                value5 = floor(abs(vtFrustum0IndirectionTextureSample.w));
            }
            else
            {
                value6 = value3 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value6 = value5 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value7 = value3 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value7 = value5 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value8 = value3 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }

            if (VtSingleIndirectionTex)
            {
                value8 = value5 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }

            if (VtColorPassFilter != 1)
            {
                blended = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value6, product10,
                    product11).xy, g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, value6, product10,
                    product11).xy, factor);
                blended1 = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value8, product7, product8),
                    g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, value8, product7, product8), factor);
            }
        }
        else if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value9 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value10 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);

                vtSlowCacheAtlas1TextureXyzw = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10);
                vtSlowCacheAtlas0TextureXyz = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10).xyz;
                vtSlowCacheAtlas2TextureXy = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value9
                    * g_vtSlowCacheAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, value10).xy;
            }
            else
            {
                float value11 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum4 = value11 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum6 = value11 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum7 = value11 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float value13;
                float2 product14, product15, product17, product18, product20, product21;

                if (VtColorPassFilter != 1)
                {
                    float value12 = exp2(-product2);
                    float2 sum5 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                        * float2(1.06, 0.138) + float2(0.164, 0.839);
                    float4 product13 = value12 * g_vtAtlas0Params.xyxy * sum5.xxyy;

                    product14 = gradientX * product13.xy;
                    product15 = gradientY * product13.zw;

                    float4 product16 = value12 * g_vtAtlas1Params.xyxy * sum5.xxyy;

                    product17 = gradientX * product16.xy;
                    product18 = gradientY * product16.zw;

                    float4 product19 = value12 * g_vtAtlas2Params.xyxy * sum5.xxyy;

                    product20 = gradientX * product19.xy;
                    product21 = gradientY * product19.zw;
                }
                else
                {
                    value13 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas1TextureXyzw = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum6,
                        value13);
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas1TextureXyzw = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared,
                        sum6, product17, product18),
                        g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum6, product17, product18), factor);
                }
                else
                {
                    vtSlowCacheAtlas0TextureXyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum4,
                        value13).xyz;
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum4,
                        product14, product15).xyz,
                        g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum4, product14, product15).xyz, factor);
                }
                else
                {
                    vtSlowCacheAtlas2TextureXy = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum7,
                        value13).xy;
                }

                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas2TextureXy = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum7,
                        product20, product21).xy,
                        g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum7, product20, product21).xy, factor);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
        {
            float value14 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float value15 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);

            vtSlowCacheAtlas1TextureXyzw1 = g_vtSlowCacheAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15);
            vtSlowCacheAtlas0TextureXyz1 = g_vtSlowCacheAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15).xyz;
            vtSlowCacheAtlas2TextureXy1 = g_vtSlowCacheAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value14
                * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, value15).xy;
        }
        else
        {
            float value16 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float2 sum8 = value16 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum10 = value16 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum11 = value16 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float value18;
            float2 product23, product24, product26, product27, product29, product30;

            if (VtColorPassFilter != 1)
            {
                float value17 = exp2(-product2);
                float2 sum9 = min(max(g_screen.xy * float2(0.00052083336, 0.0009259259), 1.0), 2.5)
                    * float2(1.06, 0.138) + float2(0.164, 0.839);
                float4 product22 = value17 * g_vtAtlas0Params.xyxy * sum9.xxyy;

                product23 = gradientX * product22.xy;
                product24 = gradientY * product22.zw;

                float4 product25 = value17 * g_vtAtlas1Params.xyxy * sum9.xxyy;

                product26 = gradientX * product25.xy;
                product27 = gradientY * product25.zw;

                float4 product28 = value17 * g_vtAtlas2Params.xyxy * sum9.xxyy;

                product29 = gradientX * product28.xy;
                product30 = gradientY * product28.zw;
            }
            else
            {
                value18 = min(1.0 - factor + max(sum2 - value2 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw1 = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, sum10, value18);
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas1TextureXyzw1 = lerp(g_vtAtlas1Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum10,
                    product26, product27), g_vtAtlas1Texture.SampleGrad(g_vtAtlasSampler_shared, sum10, product26,
                    product27), factor);
            }
            else
            {
                vtSlowCacheAtlas0TextureXyz1 = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, sum8,
                    value18).xyz;
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum8,
                    product23, product24).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, sum8, product23, product24).xyz, factor);
            }
            else
            {
                vtSlowCacheAtlas2TextureXy1 = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, sum11, value18).xy;
            }

            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas2TextureXy1 = lerp(g_vtAtlas2Texture.SampleGrad(g_vtAtlasSamplerShift_shared, sum11,
                    product29, product30).xy,
                    g_vtAtlas2Texture.SampleGrad(g_vtAtlasSampler_shared, sum11, product29, product30).xy, factor);
            }
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureSample = g_vtAtlas2Texture.SampleLevel(g_vtAtlasSampler_shared, value6, value19);
                vtAtlas1TextureSample = g_vtAtlas1Texture.SampleLevel(g_vtAtlasSampler_shared, value8, value19);
                vtAtlas2TextureX = vtAtlas2TextureSample.x;
            }
            else
            {
                vtAtlas2TextureX = blended.x;
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            vtAtlas2TextureX = vtSlowCacheAtlas2TextureXy1.x;
        }
        else
        {
            vtAtlas2TextureX = vtSlowCacheAtlas2TextureXy.x;
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas1TextureXyw = vtAtlas1TextureSample.xyw;
            }
            else
            {
                vtAtlas1TextureXyw = blended1.xyw;
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            vtAtlas1TextureXyw = vtSlowCacheAtlas1TextureXyzw1.xyw;
        }
        else
        {
            vtAtlas1TextureXyw = vtSlowCacheAtlas1TextureXyzw.xyw;
        }

        float2 sum12 = vtAtlas1TextureXyw.yz * 2.0 - 1.0;

        dotProduct4 = dot(float3(sum12.yx, 1.0), float3(-sum12.yx, 1.0));
        sum13 = sqrt(max(dotProduct4, 0.0001)) * sum12 * 2.0 + 0.0;
        output.sv_target0.x = saturate(vtAtlas1TextureXyw.x * 3.0 - 2.0) * 0.23137255;
    }
    else
    {
        output.sv_target0.x = 0.0;
        output.sv_target0.yz = 0.0;
    }

    if (VtIsReady)
    {
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                output.sv_target0.yz = float2(vtAtlas2TextureSample.y, vtAtlas1TextureSample.z);
            }
            else
            {
                output.sv_target0.yz = float2(blended.y, blended1.z);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target0.yz = float2(vtSlowCacheAtlas2TextureXy1.y, vtSlowCacheAtlas1TextureXyzw1.z);
        }
        else
        {
            output.sv_target0.yz = float2(vtSlowCacheAtlas2TextureXy.y, vtSlowCacheAtlas1TextureXyzw.z);
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz;
        }

        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                output.sv_target2.xyz = g_vtAtlas0Texture.SampleLevel(g_vtAtlasSampler_shared, value7, value19).xyz;
            }
            else
            {
                output.sv_target2.xyz = lerp(g_vtAtlas0Texture.SampleGrad(g_vtAtlasSamplerShift_shared, value7,
                    product4, product5).xyz,
                    g_vtAtlas0Texture.SampleGrad(g_vtAtlasSampler_shared, value7, product4, product5).xyz, factor);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz1;
        }
    }
    else
    {
        output.sv_target2.xyz = tex2Dlod(g_vtAtlasSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
        output.sv_target2.w = 1.0;
    }

    if (VtIsReady)
    {
        output.sv_target2.w = 1.0 - vtAtlas2TextureX;
        output.sv_target1 = float4(lerp(normalize(float3(sum13.y, dotProduct4 * 2.0 - 1.0, sum13.x)),
            normalize(gradientX1.yzx * gradientY1.zxy - product12.zxy), input.texcoord2.w) * 0.5 + 0.5, 1.0
            - vtAtlas1TextureXyw.x);
    }
    else
    {
        output.sv_target1 = float4(0.5, 1.0, 0.5, 0.0);
    }

    return output;
}

[domain("tri")]
fxo_tess_output_2 fxo_entry15(fxo_tess_patch_2 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_2, 3> vertices)
{
    fxo_tess_output_2 output;
    precise float3 sum = domainLocation.x * vertices[0].field1 + domainLocation.y * vertices[1].field1
        + domainLocation.z * vertices[2].field1;
    float ratio = (vertices[2].field3.x * domainLocation.z
        + (vertices[0].field3.x * domainLocation.x + domainLocation.y * vertices[1].field3.x))
        / (17.0 / g_tessFactorMax);
    float value = g_enableLocalAdaptiveDetalization ? 0.0 : 3.0 - ratio * ratio * 3.0;
    float4 transformed = mul(float4(sum, 1.0), g_vtFrustum1IndirectionTexMat);
    float2 sum1 = transformed.xy - floor(transformed.xy);
    bool2 condition = transformed.zw == saturate(transformed.zw);
    float4 vtFrustum1IndirectionTextureXyzw;

    if (condition.y && condition.x)
    {
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum1IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum1, value + g_vtParams.w - 6.0);
    }
    else
    {
        vtFrustum1IndirectionTextureXyzw = 0.0;
    }

    if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
    {
        float2 transformed1 = mul(float4(sum, 1.0), g_vtFrustum0IndirectionTexMat).xy;

        sum1 = transformed1 - floor(transformed1);
        vtFrustum1IndirectionTextureXyzw = g_vtFrustum0IndirectionTexture.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, sum1, value - 2.0);
    }

    float3 value1;

    if (int(g_vtParams.w - frac(abs(vtFrustum1IndirectionTextureXyzw.w)) * 16.0) >= 3
        && 0.0 != vtFrustum1IndirectionTextureXyzw.w)
    {
        float factor = saturate(saturate((g_vtParams.x + 32767.0 - vtFrustum1IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);

        value1 = factor * (tex2Dlod(g_vtAtlasSampler,
            float4(floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas3Params.xy * sum1
            + vtFrustum1IndirectionTextureXyzw.xy, 0.0, 0.0)).xyw - 0.5) + 0.5;
    }
    else
    {
        value1 = 0.5;
    }

    float3 sum2 = value1 * 2.0 - 1.0;
    float3 transformed2 = mul(float4(sum, 1.0), g_afCascade1[0].cullMatrix).xyw;
    float2 ratio1 = transformed2.xy / transformed2.z;
    bool2 condition1 = ratio1 >= -1.0;
    bool2 condition2 = 1.0 >= ratio1;
    bool condition3 = condition1.y && condition1.x && condition2.y && condition2.x;
    float2 transformed3 = mul(float4(sum, 1.0), g_afCascade1[0].textureMatrix).xy;
    float3 transformed4 = mul(float4(sum, 1.0), g_afCascade1[1].cullMatrix).xyw;
    float2 ratio2 = transformed4.xy / transformed4.z;
    bool2 condition4 = ratio2 >= -1.0;
    bool2 condition5 = 1.0 >= ratio2;
    bool condition6 = condition4.y && condition4.x && condition5.y && condition5.x;
    float value2;
    float2 value3;

    if (condition6)
    {
        float2 factor1 = saturate((abs(ratio1) - 0.4) * 1.6666666);

        value2 = max(factor1.y, factor1.x);

        float3 transformed5 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade1[0].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed5.xy / transformed5.z), normalize(ratio1)))
        {
            value2 = 0.0;
        }

        value3 = mul(float4(sum, 1.0), g_afCascade1[1].textureMatrix).xy;
    }
    else
    {
        value2 = 0.0;
        value3 = transformed3;
    }

    float2 value4 = condition3 ? transformed3 : 0.0;
    float2 value5 = condition3 ? value3 : 0.0;
    float value6 = condition3 ? value2 : 0.0;

    if (!condition3)
    {
        float2 transformed6 = mul(float4(sum, 1.0), g_afCascade1[1].textureMatrix).xy;

        value4 = condition6 ? transformed6 : value4;
        condition3 = condition6 ? true : false;
        value5 = condition6 ? transformed6 : value5;
    }

    float afAtlasTexture1X;

    if (condition3)
    {
        float4 afAtlasTexture1Sample = tex2Dlod(g_afAtlasSampler1Sampler, float4(value4, 0.0, 0.0));

        if (0.001 < value6)
        {
            afAtlasTexture1X = lerp(afAtlasTexture1Sample.x,
                tex2Dlod(g_afAtlasSampler1Sampler, float4(value5, 0.0, 0.0)).x, value6);
        }
        else
        {
            afAtlasTexture1X = afAtlasTexture1Sample.x;
        }
    }
    else
    {
        afAtlasTexture1X = 0.0;
    }

    bool condition7 = 0.0 != (condition3 ? 1.0 : 0.0) * g_afElementsMask[7];
    float factor2 = saturate((condition3 ? afAtlasTexture1X : 0.0) * 1.25);
    float value7 = condition7 ? (0.0 < sum2.z ? (1.0 - factor2) * sum2.z : sum2.z) : sum2.z;
    float product = value7 * g_tessDisplaceDist;
    float value8 = g_tessZoomThresholdAndScale.x < product
        ? lerp(g_tessZoomThresholdAndScale.x, value7 * g_tessDisplaceDist, g_tessZoomThresholdAndScale.z) : product;
    bool condition8 = value8 < g_tessZoomThresholdAndScale.y;
    float product1 = (g_tessZoomMode
        ? (condition8 ? lerp(g_tessZoomThresholdAndScale.y, value8, g_tessZoomThresholdAndScale.w) : value8) : product)
        * (vertices[2].field2.w * domainLocation.z
        + (vertices[0].field2.w * domainLocation.x + domainLocation.y * vertices[1].field2.w));
    float sum4 = sqrt(1.0 - min(dot(sum2.xy, sum2.xy), 1.0)) * product1 + sum.y;
    float2 sum3 = sum2.xy * product1 + sum.xz;
    float4 transformed7 = mul(float4(float3(sum3.x, sum4, sum3.y), 1.0), g_jitteredViewProjMat);
    float2 sum5 = sum.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value9 = 0 < g_cascadesCount ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value10 = max(sum.xz - value9.xy, 0.0);
    float2 value11 = max(value9.zw - sum.xz, 0.0);
    float product2 = value11.y * (value10.y * (value11.x * value10.x));

    output.field0 = float4(transformed7.xy, product2 * product2 == 0.0 ? -10000.0 : transformed7.z, transformed7.w);
    output.field1 = sum;
    output.field2 = float2(sum5.x, 1.0 - sum5.y);
    output.field3 = float4(sum3.x, sum4, sum3.y, condition7 ? factor2 : 0.0);

    return output;
}


[domain("tri")]
[partitioning("fractional_odd")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_1")]
[maxtessfactor(33.000000)]
fxo_tess_output_1 fxo_entry16(InputPatch<fxo_tess_input_1, 3> vertices, uint controlPointID : SV_OutputControlPointID)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    fxo_tess_output_1 stageVertex;
    uint4 r0 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v2[0].xyzw = vertices[0].field2;
    v2[1].xyzw = vertices[1].field2;
    v2[2].xyzw = vertices[2].field2;
    v3[0].xyz = vertices[0].field3;
    v3[1].xyz = vertices[1].field3;
    v3[2].xyz = vertices[2].field3;

    uint4 fxo_tmp_ssa_s1 = controlPointID.xxxx;

    o0.xy = (v1[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)].xyxx).xy;
    o1.xyz = (v0[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)].xyzx).xyz;
    o2.xyzw = (v2[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o3.xyz = (v3[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)].xyzx).xyz;
    r0.x = fxo_tmp_ssa_s1.x;
    stageVertex.field0 = o0.xy;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyzw;
    stageVertex.field3 = o3.xyz;

    return stageVertex;
}

VS_OUTPUT_2 fxo_entry17(VS_INPUT_1 input)
{
    VS_OUTPUT_2 output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT_1 fxo_entry18(VS_OUTPUT_2 input)
{
    PS_OUTPUT_1 output;
    float3 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).x), 1.0),
        g_worldReconstructionMat).xzw;
    float2 ratio = transformed.xy / transformed.z;
    float2 value = min(max(ratio - g_atlasDescHM.bound.xy, 0.0), max(g_atlasDescHM.bound.zw - ratio, 0.0));
    float2 sum = g_atlasDescHM.bound.zw - g_atlasDescHM.bound.xy;
    float sum1 = 1.0 - min(min(value.y, value.x) / (min(sum.y, sum.x) * 0.1), 1.0);
    bool condition = g_cascadesCount != 0;
    float2 ratio1 = (ratio - g_cascadeDesc[0].bound.xy) / (g_cascadeDesc[0].bound.zw - g_cascadeDesc[0].bound.xy);

    output.sv_target0 = (condition ? 1.0 : 0.0) * sum1
        * (1.0 - tex2Dlod(g_cascadeShadow0Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 5.0)).x);

    return output;
}

technique AdaptiveMeshCascade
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_vtIsReady);
    }
}

technique AdaptiveMeshCrossCascade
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3(g_vtIsReady);
    }
}

technique AdaptiveMeshDisplacement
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

technique AdaptiveMeshEdgeDrawer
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
            DepthAccess = (g_destructibleOverlay) ? READ : READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GREATER;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = GREEN;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique AdaptiveMeshInner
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry8(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

technique AdaptiveMeshInnerToCascade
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry9();
        PixelShader = compile ps_4_0 fxo_entry10(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

technique AdaptiveMeshOutland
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry11();
        PixelShader = compile ps_4_0 fxo_entry12(g_vtIsReady);
    }
}

technique AdaptiveMeshTessellation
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = (g_isWireframe) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 16;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry13();
        PixelShader = compile ps_4_0 fxo_entry14(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
        HullShader = compile hs_5_0 fxo_entry16();
        DomainShader = compile ds_5_0 fxo_entry15();
    }
}

technique FSOutlandShadowBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = MAX;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 96;
            StencilWriteMask = 0;
            ColorWriteMask0 = BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry17();
        PixelShader = compile ps_4_0 fxo_entry18();
    }
}

