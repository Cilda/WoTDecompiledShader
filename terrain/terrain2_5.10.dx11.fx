// Decompiled by fxopack.

struct fxo_tess_input_7 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_output_7 { float2 field0 : TEXCOORD0; float3 field1 : TEXCOORD1; float4 field2 : TEXCCORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_patch_7 { float SV_InsideTessFactor[1] : SV_InsideTessFactor; float SV_TessFactor[3] : SV_TessFactor; };
struct fxo_tess_input_8 { float2 field0 : TEXCOORD0; float3 field1 : TEXCOORD1; float4 field2 : TEXCCORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_output_8 { float4 field0 : SV_Position0; float4 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float2 field4 : TEXCOORD4; float4 field5 : TEXCOORD3; };
struct fxo_tess_patch_8 { float SV_TessFactor[3] : SV_TessFactor; float SV_InsideTessFactor[1] : SV_InsideTessFactor; };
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
float g_blendMacroInfluence = 1.0;
float g_blendGlobalThreshold = 0.5;
bool g_enableLocalAdaptiveDetalization;
float4 g_hizTextureDRRParams;
float4 g_hizParams;
float g_generateTiling;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_tilesAnisotropy = 8 : [1, 2, 4, 8];
selection int g_blockLayersCount = 1 : [1, 2];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection int g_blendMode = 0 : [0, 1];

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

SamplerState SS_TILES_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_tilesAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
};
SamplerState SS_TILES_BILINEAR_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_blendMapSampler0Sampler = sampler_state
{
    Texture = g_blendMap0;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_blendMapSampler1Sampler = sampler_state
{
    Texture = g_blendMap1;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_blendMapSampler2Sampler = sampler_state
{
    Texture = g_blendMap2;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_blendMapSampler3Sampler = sampler_state
{
    Texture = g_blendMap3;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_globalAlbedoMapSampler = sampler_state
{
    Texture = g_globalAlbedoMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_globalOverlayMapSampler = sampler_state
{
    Texture = g_globalOverlayMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_anisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_holesMapSampler = sampler_state
{
    Texture = g_holesMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_normalMapSampler = sampler_state
{
    Texture = g_normalMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

// fxo_hull_patch_begin
fxo_tess_patch_7 fxo_hull_patch_7(InputPatch<fxo_tess_input_7, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    fxo_tess_patch_7 patchResult;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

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

    uint4 fxo_ssa_104_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_113 = (asfloat(uint4(fxo_ssa_104_0.x, fxo_ssa_104_0.x, fxo_ssa_104_0.x, fxo_ssa_104_0.x)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_113_0 = asuint((fxo_precise_113));
    uint fxo_expr_0 = asuint(fxo_ssa_113_0).x;
    precise float4 fxo_precise_121 = (asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_121_0 = asuint((fxo_precise_121));
    uint fxo_expr_1 = asuint(fxo_ssa_121_0).x;
    uint4 fxo_ssa_136_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_145 = (asfloat(uint4(fxo_ssa_136_0.y, fxo_ssa_136_0.y, fxo_ssa_136_0.y, fxo_ssa_136_0.y)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_145_0 = asuint((fxo_precise_145));
    uint fxo_expr_2 = asuint(fxo_ssa_145_0).y;
    precise float4 fxo_precise_153 = (asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_153_0 = asuint((fxo_precise_153));
    uint fxo_expr_3 = asuint(fxo_ssa_153_0).y;
    uint4 fxo_expr_4 = uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1);
    bool4 fxo_expr_5 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_168_0 = ((uint4(asuint(fxo_expr_6).x, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3)))) ? 0xffffffffu : 0u)).y, asuint(fxo_expr_6).x, asuint(fxo_expr_6).x) & uint4(1u, 1u, 0u, 0u)));
    uint4 fxo_ssa_185_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_194 = (asfloat(uint4(fxo_ssa_185_0.y, fxo_ssa_185_0.y, fxo_ssa_185_0.y, fxo_ssa_185_0.y)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_194_0 = asuint((fxo_precise_194));
    uint fxo_expr_7 = asuint(fxo_ssa_194_0).y;
    precise float4 fxo_precise_202 = (asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_202_0 = asuint((fxo_precise_202));
    uint fxo_expr_8 = asuint(fxo_ssa_202_0).y;
    uint4 fxo_expr_9 = uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8);
    bool4 fxo_expr_10 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_9));
    float4 fxo_expr_11 = asfloat((fxo_expr_10) ? 0xffffffffu : 0u);
    uint4 fxo_expr_12 = asuint(fxo_expr_11);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.y, fxo_expr_12.y, fxo_expr_12.y, fxo_expr_12.y);
    uint4 fxo_expr_14 = (fxo_expr_13 & (1u).xxxx);
    uint fxo_expr_15 = fxo_ssa_168_0.y;
    uint4 fxo_expr_16 = uint4(fxo_expr_15, fxo_expr_15, fxo_expr_15, fxo_expr_15);
    uint fxo_expr_17 = fxo_ssa_168_0.x;
    uint4 fxo_expr_18 = uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17);
    uint4 fxo_expr_19 = (fxo_expr_16 + fxo_expr_18);
    uint4 fxo_expr_20 = uint4(fxo_expr_14.y, fxo_expr_14.y, fxo_expr_14.y, fxo_expr_14.y);
    int4 fxo_expr_21 = asint(fxo_expr_19);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    uint4 fxo_expr_23 = (fxo_expr_20 + fxo_expr_22);
    uint4 fxo_ssa_231_0 = asuint((float4(asint(uint4(asint(fxo_expr_23).x, asint(fxo_expr_23).x, asint(fxo_expr_23).x, asint(fxo_expr_23).x)))));
    uint fxo_expr_24 = fxo_ssa_231_0.x;
    uint4 fxo_expr_25 = uint4(fxo_expr_24, fxo_expr_24, fxo_expr_24, fxo_expr_24);
    bool4 fxo_expr_26 = (asfloat(fxo_expr_25) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_27 = asfloat((fxo_expr_26) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_252_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_261 = (asfloat(uint4(fxo_ssa_252_0.z, fxo_ssa_252_0.z, fxo_ssa_252_0.z, fxo_ssa_252_0.z)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_261_0 = asuint((fxo_precise_261));
    precise float4 fxo_precise_269 = (asfloat(uint4(asuint(fxo_ssa_261_0).z, asuint(fxo_ssa_261_0).z, asuint(fxo_ssa_261_0).z, asuint(fxo_ssa_261_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_269_0 = asuint((fxo_precise_269));
    uint4 fxo_ssa_284_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_293 = (asfloat(uint4(fxo_ssa_284_0.w, fxo_ssa_284_0.w, fxo_ssa_284_0.w, fxo_ssa_284_0.w)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_293_0 = asuint((fxo_precise_293));
    precise float4 fxo_precise_301 = (asfloat(uint4(asuint(fxo_ssa_293_0).w, asuint(fxo_ssa_293_0).w, asuint(fxo_ssa_293_0).w, asuint(fxo_ssa_293_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_301_0 = asuint((fxo_precise_301));
    uint4 fxo_expr_28 = asuint(fxo_ssa_269_0);
    uint4 fxo_expr_29 = uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z);
    bool4 fxo_expr_30 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_316_0 = ((uint4(asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 0u, 1u, 1u)));
    uint4 fxo_ssa_333_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_342 = (asfloat(uint4(fxo_ssa_333_0.w, fxo_ssa_333_0.w, fxo_ssa_333_0.w, fxo_ssa_333_0.w)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_342_0 = asuint((fxo_precise_342));
    precise float4 fxo_precise_350 = (asfloat(uint4(asuint(fxo_ssa_342_0).w, asuint(fxo_ssa_342_0).w, asuint(fxo_ssa_342_0).w, asuint(fxo_ssa_342_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_350_0 = asuint((fxo_precise_350));
    uint4 fxo_expr_32 = asuint(fxo_ssa_350_0);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
    bool4 fxo_expr_34 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_33));
    float4 fxo_expr_35 = asfloat((fxo_expr_34) ? 0xffffffffu : 0u);
    uint4 fxo_expr_36 = asuint(fxo_expr_35);
    uint4 fxo_expr_37 = uint4(fxo_expr_36.w, fxo_expr_36.w, fxo_expr_36.w, fxo_expr_36.w);
    uint4 fxo_expr_38 = (fxo_expr_37 & (1u).xxxx);
    uint fxo_expr_39 = fxo_ssa_316_0.w;
    uint4 fxo_expr_40 = uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39);
    uint fxo_expr_41 = fxo_ssa_316_0.z;
    uint4 fxo_expr_42 = uint4(fxo_expr_41, fxo_expr_41, fxo_expr_41, fxo_expr_41);
    uint4 fxo_expr_43 = (fxo_expr_40 + fxo_expr_42);
    uint4 fxo_expr_44 = uint4(fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w);
    int4 fxo_expr_45 = asint(fxo_expr_43);
    uint4 fxo_expr_46 = uint4(fxo_expr_45.z, fxo_expr_45.z, fxo_expr_45.z, fxo_expr_45.z);
    uint4 fxo_expr_47 = (fxo_expr_44 + fxo_expr_46);
    uint4 fxo_ssa_379_0 = asuint((float4(asint(uint4(asint(fxo_expr_47).z, asint(fxo_expr_47).z, asint(fxo_expr_47).z, asint(fxo_expr_47).z)))));
    uint fxo_expr_48 = fxo_ssa_379_0.z;
    uint4 fxo_expr_49 = uint4(fxo_expr_48, fxo_expr_48, fxo_expr_48, fxo_expr_48);
    bool4 fxo_expr_50 = (asfloat(fxo_expr_49) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_51 = asfloat((fxo_expr_50) ? 0xffffffffu : 0u);
    uint fxo_expr_52 = fxo_ssa_379_0.z;
    uint4 fxo_expr_53 = uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52);
    bool4 fxo_expr_54 = (asfloat(fxo_expr_53) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_55 = asfloat((fxo_expr_54) ? 0xffffffffu : 0u);
    uint4 fxo_expr_56 = asuint(fxo_expr_27);
    uint4 fxo_expr_57 = uint4(fxo_expr_56.x, fxo_expr_56.x, fxo_expr_56.x, fxo_expr_56.x);
    float4 fxo_expr_58 = (asuint(asfloat(fxo_expr_57)) != 0u ? (asfloat(2u)).xxxx : (asfloat(1u)).xxxx);
    uint4 fxo_expr_59 = asuint(fxo_expr_51);
    uint4 fxo_expr_60 = uint4(fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z);
    uint4 fxo_expr_61 = (fxo_expr_60 & (1u).xxxx);
    uint4 fxo_ssa_398_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_55).z, asuint(fxo_expr_55).z, asuint(fxo_expr_55).z, asuint(fxo_expr_55).z))) != 0u ? asfloat(uint4(asuint(fxo_expr_58).y, asuint(fxo_expr_58).y, asuint(fxo_expr_58).y, asuint(fxo_expr_58).y)) : asfloat(uint4(fxo_expr_61.w, fxo_expr_61.w, fxo_expr_61.w, fxo_expr_61.w))));
    uint fxo_expr_62 = fxo_ssa_231_0.x;
    uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
    bool4 fxo_expr_64 = (asfloat(fxo_expr_63) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_65 = asfloat((fxo_expr_64) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_407_0 = ((uint4)(~asuint(uint4(asuint(fxo_expr_65).x, asuint(fxo_expr_65).x, asuint(asfloat(((asfloat(uint4(fxo_ssa_379_0.z, fxo_ssa_379_0.z, fxo_ssa_379_0.z, fxo_ssa_379_0.z)) >= (asfloat(1065353216u)).xxxx)) ? 0xffffffffu : 0u)).z, asuint(fxo_expr_65).x))));
    uint4 fxo_ssa_419_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_428 = (asfloat(uint4(fxo_ssa_419_0.z, fxo_ssa_419_0.z, fxo_ssa_419_0.z, fxo_ssa_419_0.z)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_428_0 = asuint((fxo_precise_428));
    precise float4 fxo_precise_436 = (asfloat(uint4(asuint(fxo_ssa_428_0).z, asuint(fxo_ssa_428_0).z, asuint(fxo_ssa_428_0).z, asuint(fxo_ssa_428_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_436_0 = asuint((fxo_precise_436));
    uint4 fxo_ssa_451_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_460 = (asfloat(uint4(fxo_ssa_451_0.w, fxo_ssa_451_0.w, fxo_ssa_451_0.w, fxo_ssa_451_0.w)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_460_0 = asuint((fxo_precise_460));
    precise float4 fxo_precise_468 = (asfloat(uint4(asuint(fxo_ssa_460_0).w, asuint(fxo_ssa_460_0).w, asuint(fxo_ssa_460_0).w, asuint(fxo_ssa_460_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_468_0 = asuint((fxo_precise_468));
    uint4 fxo_expr_66 = asuint(fxo_ssa_436_0);
    uint4 fxo_expr_67 = uint4(fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z);
    bool4 fxo_expr_68 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_67));
    float4 fxo_expr_69 = asfloat((fxo_expr_68) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_483_0 = ((uint4(asuint(fxo_expr_69).z, asuint(fxo_expr_69).z, asuint(fxo_expr_69).z, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_468_0).w, asuint(fxo_ssa_468_0).w, asuint(fxo_ssa_468_0).w, asuint(fxo_ssa_468_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 0u, 1u, 1u)));
    uint4 fxo_ssa_500_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_509 = (asfloat(uint4(fxo_ssa_500_0.w, fxo_ssa_500_0.w, fxo_ssa_500_0.w, fxo_ssa_500_0.w)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_509_0 = asuint((fxo_precise_509));
    precise float4 fxo_precise_517 = (asfloat(uint4(asuint(fxo_ssa_509_0).w, asuint(fxo_ssa_509_0).w, asuint(fxo_ssa_509_0).w, asuint(fxo_ssa_509_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_517_0 = asuint((fxo_precise_517));
    uint4 fxo_expr_70 = asuint(fxo_ssa_517_0);
    uint4 fxo_expr_71 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
    bool4 fxo_expr_72 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_71));
    float4 fxo_expr_73 = asfloat((fxo_expr_72) ? 0xffffffffu : 0u);
    uint4 fxo_expr_74 = asuint(fxo_expr_73);
    uint4 fxo_expr_75 = uint4(fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w);
    uint4 fxo_expr_76 = (fxo_expr_75 & (1u).xxxx);
    uint fxo_expr_77 = fxo_ssa_483_0.w;
    uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
    uint fxo_expr_79 = fxo_ssa_483_0.z;
    uint4 fxo_expr_80 = uint4(fxo_expr_79, fxo_expr_79, fxo_expr_79, fxo_expr_79);
    uint4 fxo_expr_81 = (fxo_expr_78 + fxo_expr_80);
    uint4 fxo_expr_82 = uint4(fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w);
    int4 fxo_expr_83 = asint(fxo_expr_81);
    uint4 fxo_expr_84 = uint4(fxo_expr_83.z, fxo_expr_83.z, fxo_expr_83.z, fxo_expr_83.z);
    uint4 fxo_expr_85 = (fxo_expr_82 + fxo_expr_84);
    uint4 fxo_ssa_546_0 = asuint((float4(asint(uint4(asint(fxo_expr_85).z, asint(fxo_expr_85).z, asint(fxo_expr_85).z, asint(fxo_expr_85).z)))));
    uint fxo_expr_86 = fxo_ssa_546_0.z;
    uint4 fxo_expr_87 = uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86);
    bool4 fxo_expr_88 = (asfloat(fxo_expr_87) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_89 = asfloat((fxo_expr_88) ? 0xffffffffu : 0u);
    uint fxo_expr_90 = fxo_ssa_546_0.z;
    uint4 fxo_expr_91 = uint4(fxo_expr_90, fxo_expr_90, fxo_expr_90, fxo_expr_90);
    bool4 fxo_expr_92 = (asfloat(fxo_expr_91) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_93 = asfloat((fxo_expr_92) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_567_0 = ((uint4)(~asuint(uint4(asuint(fxo_expr_93).z, asuint(fxo_expr_93).z, asuint(fxo_expr_93).z, asuint(fxo_expr_93).z))));
    uint fxo_expr_94 = fxo_ssa_407_0.z;
    uint4 fxo_expr_95 = uint4(fxo_expr_94, fxo_expr_94, fxo_expr_94, fxo_expr_94);
    uint fxo_expr_96 = fxo_ssa_407_0.x;
    uint4 fxo_expr_97 = uint4(fxo_expr_96, fxo_expr_96, fxo_expr_96, fxo_expr_96);
    uint4 fxo_expr_98 = (asuint(fxo_expr_95) | asuint(fxo_expr_97));
    uint fxo_expr_99 = fxo_ssa_407_0.z;
    uint4 fxo_expr_100 = uint4(fxo_expr_99, fxo_expr_99, fxo_expr_99, fxo_expr_99);
    uint fxo_expr_101 = fxo_ssa_407_0.x;
    uint4 fxo_expr_102 = uint4(fxo_expr_101, fxo_expr_101, fxo_expr_101, fxo_expr_101);
    uint4 fxo_expr_103 = (asuint(fxo_expr_100) | asuint(fxo_expr_102));
    uint4 fxo_expr_104 = asuint(fxo_expr_89);
    uint4 fxo_expr_105 = uint4(fxo_expr_104.z, fxo_expr_104.z, fxo_expr_104.z, fxo_expr_104.z);
    float4 fxo_expr_106 = (asuint(asfloat(fxo_expr_105)) != 0u ? (asfloat(3u)).xxxx : (asfloat(2u)).xxxx);
    uint4 fxo_ssa_579_0 = asuint((asuint(asfloat(uint4(fxo_expr_103.x, fxo_expr_103.x, fxo_expr_103.x, fxo_expr_103.x))) != 0u ? asfloat(uint4(fxo_ssa_398_0.y, fxo_ssa_398_0.y, fxo_ssa_398_0.y, fxo_ssa_398_0.y)) : asfloat(uint4(asuint(fxo_expr_106).w, asuint(fxo_expr_106).w, asuint(fxo_expr_106).w, asuint(fxo_expr_106).w))));
    uint4 fxo_ssa_588_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_597 = (asfloat(uint4(fxo_ssa_588_0.y, fxo_ssa_588_0.y, fxo_ssa_588_0.y, fxo_ssa_588_0.y)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_597_0 = asuint((fxo_precise_597));
    precise float4 fxo_precise_605 = (asfloat(uint4(asuint(fxo_ssa_597_0).y, asuint(fxo_ssa_597_0).y, asuint(fxo_ssa_597_0).y, asuint(fxo_ssa_597_0).y)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_605_0 = asuint((fxo_precise_605));
    uint4 fxo_ssa_620_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_629 = (asfloat(uint4(fxo_ssa_620_0.w, fxo_ssa_620_0.w, fxo_ssa_620_0.w, fxo_ssa_620_0.w)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_629_0 = asuint((fxo_precise_629));
    precise float4 fxo_precise_637 = (asfloat(uint4(asuint(fxo_ssa_629_0).w, asuint(fxo_ssa_629_0).w, asuint(fxo_ssa_629_0).w, asuint(fxo_ssa_629_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_637_0 = asuint((fxo_precise_637));
    uint4 fxo_expr_107 = asuint(fxo_ssa_605_0);
    uint4 fxo_expr_108 = uint4(fxo_expr_107.y, fxo_expr_107.y, fxo_expr_107.y, fxo_expr_107.y);
    bool4 fxo_expr_109 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_108));
    float4 fxo_expr_110 = asfloat((fxo_expr_109) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_652_0 = ((uint4(asuint(fxo_expr_110).y, asuint(fxo_expr_110).y, asuint(fxo_expr_110).y, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_637_0).w, asuint(fxo_ssa_637_0).w, asuint(fxo_ssa_637_0).w, asuint(fxo_ssa_637_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 1u, 0u, 1u)));
    uint4 fxo_ssa_669_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_678 = (asfloat(uint4(fxo_ssa_669_0.w, fxo_ssa_669_0.w, fxo_ssa_669_0.w, fxo_ssa_669_0.w)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_678_0 = asuint((fxo_precise_678));
    precise float4 fxo_precise_686 = (asfloat(uint4(asuint(fxo_ssa_678_0).w, asuint(fxo_ssa_678_0).w, asuint(fxo_ssa_678_0).w, asuint(fxo_ssa_678_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_686_0 = asuint((fxo_precise_686));
    uint4 fxo_expr_111 = asuint(fxo_ssa_686_0);
    uint4 fxo_expr_112 = uint4(fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w);
    bool4 fxo_expr_113 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_112));
    float4 fxo_expr_114 = asfloat((fxo_expr_113) ? 0xffffffffu : 0u);
    uint4 fxo_expr_115 = asuint(fxo_expr_114);
    uint4 fxo_expr_116 = uint4(fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w, fxo_expr_115.w);
    uint4 fxo_expr_117 = (fxo_expr_116 & (1u).xxxx);
    uint fxo_expr_118 = fxo_ssa_652_0.w;
    uint4 fxo_expr_119 = uint4(fxo_expr_118, fxo_expr_118, fxo_expr_118, fxo_expr_118);
    uint fxo_expr_120 = fxo_ssa_652_0.y;
    uint4 fxo_expr_121 = uint4(fxo_expr_120, fxo_expr_120, fxo_expr_120, fxo_expr_120);
    uint4 fxo_expr_122 = (fxo_expr_119 + fxo_expr_121);
    uint4 fxo_expr_123 = uint4(fxo_expr_117.w, fxo_expr_117.w, fxo_expr_117.w, fxo_expr_117.w);
    int4 fxo_expr_124 = asint(fxo_expr_122);
    uint4 fxo_expr_125 = uint4(fxo_expr_124.y, fxo_expr_124.y, fxo_expr_124.y, fxo_expr_124.y);
    uint4 fxo_expr_126 = (fxo_expr_123 + fxo_expr_125);
    uint4 fxo_ssa_715_0 = asuint((float4(asint(uint4(asint(fxo_expr_126).y, asint(fxo_expr_126).y, asint(fxo_expr_126).y, asint(fxo_expr_126).y)))));
    uint fxo_expr_127 = fxo_ssa_715_0.y;
    uint4 fxo_expr_128 = uint4(fxo_expr_127, fxo_expr_127, fxo_expr_127, fxo_expr_127);
    bool4 fxo_expr_129 = (asfloat(fxo_expr_128) >= (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_130 = asfloat((fxo_expr_129) ? 0xffffffffu : 0u);
    uint fxo_expr_131 = fxo_ssa_567_0.z;
    uint4 fxo_expr_132 = uint4(fxo_expr_131, fxo_expr_131, fxo_expr_131, fxo_expr_131);
    uint4 fxo_expr_133 = uint4(fxo_expr_98.x, fxo_expr_98.x, fxo_expr_98.x, fxo_expr_98.x);
    uint4 fxo_expr_134 = (asuint(fxo_expr_132) | asuint(fxo_expr_133));
    uint4 fxo_expr_135 = asuint(fxo_expr_130);
    uint4 fxo_expr_136 = uint4(fxo_expr_135.y, fxo_expr_135.y, fxo_expr_135.y, fxo_expr_135.y);
    float4 fxo_expr_137 = (asuint(asfloat(fxo_expr_136)) != 0u ? (asfloat(4u)).xxxx : (asfloat(3u)).xxxx);
    uint4 fxo_ssa_736_0 = asuint((asuint(asfloat(uint4(fxo_expr_134.z, fxo_expr_134.z, fxo_expr_134.z, fxo_expr_134.z))) != 0u ? asfloat(uint4(fxo_ssa_579_0.x, fxo_ssa_579_0.x, fxo_ssa_579_0.x, fxo_ssa_579_0.x)) : asfloat(uint4(asuint(fxo_expr_137).y, asuint(fxo_expr_137).y, asuint(fxo_expr_137).y, asuint(fxo_expr_137).y))));
    uint fxo_expr_138 = fxo_ssa_736_0.x;
    uint4 fxo_expr_139 = uint4(fxo_expr_138, fxo_expr_138, fxo_expr_138, fxo_expr_138);
    bool4 fxo_expr_140 = (asint(fxo_expr_139) == asint((4u).xxxx));
    float4 fxo_expr_141 = asfloat((fxo_expr_140) ? 0xffffffffu : 0u);
    precise float4 fxo_precise_759 = (v0[2].wwww + v0[1].wwww);
    uint4 fxo_ssa_759_0 = asuint((fxo_precise_759));
    precise float4 fxo_precise_768 = (asfloat(uint4(asuint(fxo_ssa_759_0).y, asuint(fxo_ssa_759_0).y, asuint(fxo_ssa_759_0).y, asuint(fxo_ssa_759_0).y)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_768_0 = asuint((fxo_precise_768));
    precise float4 fxo_precise_776 = (asfloat(uint4(asuint(fxo_ssa_768_0).y, asuint(fxo_ssa_768_0).y, asuint(fxo_ssa_768_0).y, asuint(fxo_ssa_768_0).y)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_776_0 = asuint((fxo_precise_776));
    uint4 fxo_expr_142 = asuint(fxo_expr_141);
    uint4 fxo_expr_143 = uint4(fxo_expr_142.x, fxo_expr_142.x, fxo_expr_142.x, fxo_expr_142.x);
    uint4 fxo_expr_144 = (fxo_expr_143 & (1065353216u).xxxx);
    precise float4 fxo_precise_783 = (asfloat(uint4(fxo_expr_144.x, fxo_expr_144.x, fxo_expr_144.x, fxo_expr_144.x)) * asfloat(uint4(asuint(fxo_ssa_776_0).y, asuint(fxo_ssa_776_0).y, asuint(fxo_ssa_776_0).y, asuint(fxo_ssa_776_0).y)));
    uint4 fxo_ssa_783_0 = asuint((fxo_precise_783));
    precise float4 fxo_precise_790 = (v0[0].wwww + v0[2].wwww);
    uint4 fxo_ssa_790_0 = asuint((fxo_precise_790));
    precise float4 fxo_precise_799 = (asfloat(uint4(asuint(fxo_ssa_790_0).y, asuint(fxo_ssa_790_0).y, asuint(fxo_ssa_790_0).y, asuint(fxo_ssa_790_0).y)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_799_0 = asuint((fxo_precise_799));
    precise float4 fxo_precise_807 = (asfloat(uint4(asuint(fxo_ssa_799_0).y, asuint(fxo_ssa_799_0).y, asuint(fxo_ssa_799_0).y, asuint(fxo_ssa_799_0).y)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_807_0 = asuint((fxo_precise_807));
    uint4 fxo_expr_145 = asuint(fxo_expr_141);
    uint4 fxo_expr_146 = uint4(fxo_expr_145.x, fxo_expr_145.x, fxo_expr_145.x, fxo_expr_145.x);
    uint4 fxo_expr_147 = (fxo_expr_146 & (1065353216u).xxxx);
    precise float4 fxo_precise_814 = (asfloat(uint4(fxo_expr_147.x, fxo_expr_147.x, fxo_expr_147.x, fxo_expr_147.x)) * asfloat(uint4(asuint(fxo_ssa_807_0).y, asuint(fxo_ssa_807_0).y, asuint(fxo_ssa_807_0).y, asuint(fxo_ssa_807_0).y)));
    uint4 fxo_ssa_814_0 = asuint((fxo_precise_814));
    precise float4 fxo_precise_821 = (v0[1].wwww + v0[0].wwww);
    uint4 fxo_ssa_821_0 = asuint((fxo_precise_821));
    precise float4 fxo_precise_830 = (asfloat(uint4(asuint(fxo_ssa_821_0).y, asuint(fxo_ssa_821_0).y, asuint(fxo_ssa_821_0).y, asuint(fxo_ssa_821_0).y)) + v0[2].wwww);
    uint4 fxo_ssa_830_0 = asuint((fxo_precise_830));
    precise float4 fxo_precise_838 = (asfloat(uint4(asuint(fxo_ssa_821_0).y, asuint(fxo_ssa_821_0).y, asuint(fxo_ssa_821_0).y, asuint(fxo_ssa_821_0).y)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_838_0 = asuint((fxo_precise_838));
    precise float4 fxo_precise_846 = (asfloat(uint4(asuint(fxo_ssa_838_0).y, asuint(fxo_ssa_838_0).y, asuint(fxo_ssa_838_0).y, asuint(fxo_ssa_838_0).y)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_846_0 = asuint((fxo_precise_846));
    uint4 fxo_expr_148 = asuint(fxo_expr_141);
    uint4 fxo_expr_149 = uint4(fxo_expr_148.x, fxo_expr_148.x, fxo_expr_148.x, fxo_expr_148.x);
    uint4 fxo_expr_150 = (fxo_expr_149 & (1065353216u).xxxx);
    precise float4 fxo_precise_853 = (asfloat(uint4(fxo_expr_150.x, fxo_expr_150.x, fxo_expr_150.x, fxo_expr_150.x)) * asfloat(uint4(asuint(fxo_ssa_846_0).y, asuint(fxo_ssa_846_0).y, asuint(fxo_ssa_846_0).y, asuint(fxo_ssa_846_0).y)));
    uint4 fxo_ssa_853_0 = asuint((fxo_precise_853));
    precise float4 fxo_precise_860 = (asfloat(uint4(asuint(fxo_ssa_830_0).z, asuint(fxo_ssa_830_0).z, asuint(fxo_ssa_830_0).z, asuint(fxo_ssa_830_0).z)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_860_0 = asuint((fxo_precise_860));
    precise float4 fxo_precise_868 = (asfloat(uint4(asuint(fxo_ssa_860_0).y, asuint(fxo_ssa_860_0).y, asuint(fxo_ssa_860_0).y, asuint(fxo_ssa_860_0).y)) * (asfloat(1051260355u)).xxxx);
    uint4 fxo_ssa_868_0 = asuint((fxo_precise_868));
    uint4 fxo_expr_151 = asuint(fxo_expr_141);
    uint4 fxo_expr_152 = uint4(fxo_expr_151.x, fxo_expr_151.x, fxo_expr_151.x, fxo_expr_151.x);
    uint4 fxo_expr_153 = (fxo_expr_152 & (1065353216u).xxxx);
    precise float4 fxo_precise_875 = (asfloat(uint4(fxo_expr_153.x, fxo_expr_153.x, fxo_expr_153.x, fxo_expr_153.x)) * asfloat(uint4(asuint(fxo_ssa_868_0).y, asuint(fxo_ssa_868_0).y, asuint(fxo_ssa_868_0).y, asuint(fxo_ssa_868_0).y)));
    uint4 fxo_ssa_875_0 = asuint((fxo_precise_875));
    uint4 fxo_ssa_882_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_783_0).x, asuint(fxo_ssa_814_0).y, asuint(fxo_ssa_853_0).z, asuint(fxo_ssa_875_0).w)), float4(asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u)))));
    r0.xyzw = fxo_ssa_882_0.xyzw;
    r1.x = asuint(fxo_ssa_783_0).x;
    r1.y = asuint(fxo_ssa_814_0).y;
    r1.z = asuint(fxo_ssa_853_0).z;
    r1.w = asuint(fxo_ssa_875_0).w;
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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float2 texcoord4 : TEXCOORD4;
    float4 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 texcoord0 : TEXCOORD0;
    float2 position0 : POSITION0;
};

struct VS_INPUT_1
{
    float4 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 product = input.texcoord0.xy * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float3 sum1 = lerp(input.position0.x, input.position0.y,
        saturate(length(sum.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y))
        * g_blockDataVS.worldMatrix[1].xyz + sum;
    float4 transformed = mul(float4(sum1, 1.0), g_jitteredViewProjMat);
    float vectorLength = length(sum1 - g_lodCameraPos.xyz);

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum1, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * input.texcoord0.xyxy
        + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = (sum1.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy
        + g_terrainDataVS.terrainBoundsSlopeOffset.zw) * float2(1.0, -1.0) + float2(0.0, 1.0);
    output.texcoord4 = input.texcoord0.xy;
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);

    return output;
}

static const float4 fxo_table1_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int BlendMode, uniform int BlockLayersCount)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - input.texcoord3.xy;
    float product = sum.x * sum.y;
    float2 product1 = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product2 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product1.yx, product2.yx), float4(1.0, 1.0, 1.0, 1.0));
    float sum1 = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
    float sum2 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
    float sum3 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
    float sum4 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
    float sum5 = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
    float sum6 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
    float sum7 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
    float sum8 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
    float gradientX = ddx(sum1);
    float gradientX1 = ddx(sum2);
    float gradientX2 = ddx(sum3);
    float gradientX3 = ddx(sum4);
    float gradientY = ddy(sum1);
    float gradientY1 = ddy(sum2);
    float gradientY2 = ddy(sum3);
    float gradientY3 = ddy(sum4);
    float gradientX4 = ddx(sum5);
    float gradientX5 = ddx(sum6);
    float gradientX6 = ddx(sum7);
    float gradientX7 = ddx(sum8);
    float gradientY4 = ddy(sum5);
    float gradientY5 = ddy(sum6);
    float gradientY6 = ddy(sum7);
    float gradientY7 = ddy(sum8);
    float sum9 = g_tileBorderSize.z * frac(sum3 * 0.125) + g_tileBorderSize.x;
    float sum10 = g_tileBorderSize.w * frac(sum4 * 0.125) + g_tileBorderSize.y;
    float sum11 = g_tileBorderSize.z * frac(sum1 * 0.125) + g_tileBorderSize.x;
    float sum12 = g_tileBorderSize.w * frac(sum2 * 0.125) + g_tileBorderSize.y;
    float sum13 = g_tileBorderSize.z * frac(sum7 * 0.125) + g_tileBorderSize.x;
    float sum14 = g_tileBorderSize.w * frac(sum8 * 0.125) + g_tileBorderSize.y;
    float sum15 = g_tileBorderSize.z * frac(sum5 * 0.125) + g_tileBorderSize.x;
    float sum16 = g_tileBorderSize.w * frac(sum6 * 0.125) + g_tileBorderSize.y;
    float sum17 = g_tileBorderSize.z * frac(sum3) + g_tileBorderSize.x;
    float sum18 = g_tileBorderSize.w * frac(sum4) + g_tileBorderSize.y;
    float sum19 = g_tileBorderSize.z * frac(sum1) + g_tileBorderSize.x;
    float sum20 = g_tileBorderSize.w * frac(sum2) + g_tileBorderSize.y;
    float sum21 = g_tileBorderSize.z * frac(sum7) + g_tileBorderSize.x;
    float sum22 = g_tileBorderSize.w * frac(sum8) + g_tileBorderSize.y;
    float sum23 = g_tileBorderSize.z * frac(sum5) + g_tileBorderSize.x;
    float sum24 = g_tileBorderSize.w * frac(sum6) + g_tileBorderSize.y;
    float4 albedoHeightMacroArraySample = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum11, sum12, g_blockDataPS[0].layerIndex.x), float2(gradientX * 0.125, gradientX1 * 0.125),
        float2(gradientY * 0.125, gradientY1 * 0.125));
    float4 albedoHeightArraySample = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum19, sum20, g_blockDataPS[0].layerIndex.x), float2(gradientX, gradientX1),
        float2(gradientY, gradientY1));
    float4 albedoHeightMacroArraySample1 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum9, sum10, g_blockDataPS[0].layerIndex.y), float2(gradientX2 * 0.125, gradientX3 * 0.125),
        float2(gradientY2 * 0.125, gradientY3 * 0.125));
    float4 albedoHeightArraySample1 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum17, sum18, g_blockDataPS[0].layerIndex.y), float2(gradientX2, gradientX3),
        float2(gradientY2, gradientY3));
    float4 albedoHeightMacroArraySample2 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum15, sum16, g_blockDataPS[0].layerIndex.z), float2(gradientX4 * 0.125, gradientX5 * 0.125),
        float2(gradientY4 * 0.125, gradientY5 * 0.125));
    float4 albedoHeightArraySample2 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum23, sum24, g_blockDataPS[0].layerIndex.z), float2(gradientX4, gradientX5),
        float2(gradientY4, gradientY5));
    float4 albedoHeightMacroArraySample3 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum13, sum14, g_blockDataPS[0].layerIndex.w), float2(gradientX6 * 0.125, gradientX7 * 0.125),
        float2(gradientY6 * 0.125, gradientY7 * 0.125));
    float4 albedoHeightArraySample3 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum21, sum22, g_blockDataPS[0].layerIndex.w), float2(gradientX6, gradientX7),
        float2(gradientY6, gradientY7));
    float dotProduct1 = dot(float4(albedoHeightArraySample.w, albedoHeightArraySample1.w, albedoHeightArraySample2.w,
        albedoHeightArraySample3.w), float4(product1.yx, product2.yx));
    float value = max(albedoHeightArraySample.w, 0.003921569);
    float value1 = max(albedoHeightArraySample1.w, 0.003921569);
    float value2 = max(albedoHeightArraySample2.w, 0.003921569);
    float value3 = max(albedoHeightArraySample3.w, 0.003921569);
    float sum33 = 1.0 - sum.y * sum.x;
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2, 0.0, 0.0));
    float value14 = g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w;
    float2 sum42 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value15 = sqrt(1.0 - min(dot(sum42.yx, sum42.yx), 1.0));
    float3 gradientX16 = ddx(input.texcoord0.xyz);
    float3 gradientY16 = ddy(input.texcoord0.xyz);
    float3 sum43 = gradientX16 * gradientY16.yzx - gradientX16.yzx * gradientY16;
    float3 sum44 = gradientY16 * sum43.zxy - gradientY16.yzx * sum43.yzx;
    float3 sum45 = sum43 * gradientX16 - gradientX16.zxy * sum43.yzx;
    float product47 = max(value15 - 0.99, 0.0) * 100.0;
    float blended, sum41, blended1, blended2, blended3;
    float3 sum34, sum35, sum36, factor;

    if (BlendMode == 0)
    {
        blended = lerp(albedoHeightArraySample.w, albedoHeightMacroArraySample.w, input.texcoord3.y);
        blended1 = lerp(albedoHeightArraySample1.w, albedoHeightMacroArraySample1.w, input.texcoord3.y);
        blended2 = lerp(albedoHeightArraySample2.w, albedoHeightMacroArraySample2.w, input.texcoord3.y);
        blended3 = lerp(albedoHeightArraySample3.w, albedoHeightMacroArraySample3.w, input.texcoord3.y);
        sum34 = g_blockDataPS[0].blendMacroInfluence[0].x
            * (saturate(albedoHeightMacroArraySample.xyz - g_blockDataPS[0].tileColor[0].xyz * product)
            - albedoHeightMacroArraySample.xyz * sum33) + sum33 * albedoHeightMacroArraySample.xyz;
        sum35 = g_blockDataPS[0].blendMacroInfluence[1].x
            * (saturate(albedoHeightMacroArraySample1.xyz - g_blockDataPS[0].tileColor[1].xyz * product)
            - albedoHeightMacroArraySample1.xyz * sum33) + sum33 * albedoHeightMacroArraySample1.xyz;
        sum36 = g_blockDataPS[0].blendMacroInfluence[2].x
            * (saturate(albedoHeightMacroArraySample2.xyz - g_blockDataPS[0].tileColor[2].xyz * product)
            - albedoHeightMacroArraySample2.xyz * sum33) + sum33 * albedoHeightMacroArraySample2.xyz;
        factor = saturate(albedoHeightMacroArraySample3.xyz - g_blockDataPS[0].tileColor[3].xyz * product);
        sum41 = input.texcoord3.y + input.texcoord3.x;
    }

    float blended5, product31, value9, value12, blended4, value10, value11, value8, product32, product29, product30,
        product41, product42;
    float2 ratio2, ratio3;
    float3 sum37, sum38, sum39, factor1;
    float4 albedoHeightMacroArraySample4, albedoHeightArraySample4, albedoHeightMacroArraySample5,
        albedoHeightArraySample5, albedoHeightMacroArraySample6, albedoHeightArraySample6,
        albedoHeightMacroArraySample7, albedoHeightArraySample7;

    if (BlockLayersCount == 2)
    {
        float2 product3 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        float2 product4 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;

        dotProduct += dot(float4(product3.yx, product4.yx), float4(1.0, 1.0, 1.0, 1.0));

        float sum25 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum26 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum27 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum28 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float sum29 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum30 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum31 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum32 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float product5 = sum25 * 0.125;
        float product6 = sum26 * 0.125;
        float product7 = sum27 * 0.125;
        float product8 = sum28 * 0.125;
        float product9 = sum29 * 0.125;
        float product10 = sum30 * 0.125;
        float product11 = sum31 * 0.125;
        float product12 = sum32 * 0.125;
        float gradientX8 = ddx(sum25);
        float gradientX9 = ddx(sum26);
        float gradientX10 = ddx(sum27);
        float gradientX11 = ddx(sum28);
        float gradientY8 = ddy(sum25);
        float gradientY9 = ddy(sum26);
        float gradientY10 = ddy(sum27);
        float gradientY11 = ddy(sum28);
        float gradientX12 = ddx(sum29);
        float gradientX13 = ddx(sum30);
        float gradientX14 = ddx(sum31);
        float gradientX15 = ddx(sum32);
        float gradientY12 = ddy(sum29);
        float gradientY13 = ddy(sum30);
        float gradientY14 = ddy(sum31);
        float gradientY15 = ddy(sum32);
        float product13 = gradientX8 * 0.125;
        float product14 = gradientX9 * 0.125;
        float product15 = gradientX10 * 0.125;
        float product16 = gradientX11 * 0.125;
        float product17 = gradientY8 * 0.125;
        float product18 = gradientY10 * 0.125;
        float product19 = gradientX12 * 0.125;
        float product20 = gradientX13 * 0.125;
        float product21 = gradientX14 * 0.125;
        float product22 = gradientX15 * 0.125;
        float product23 = gradientY12 * 0.125;
        float product24 = gradientY14 * 0.125;

        albedoHeightMacroArraySample4 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product5) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product6)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), float2(product13, product14),
            float2(product17, gradientY9 * 0.125));
        albedoHeightArraySample4 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum25) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum26)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), float2(gradientX8, gradientX9),
            float2(gradientY8, gradientY9));
        albedoHeightMacroArraySample5 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product7) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product8)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), float2(product15, product16),
            float2(product18, gradientY11 * 0.125));
        albedoHeightArraySample5 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum27) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum28)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), float2(gradientX10, gradientX11),
            float2(gradientY10, gradientY11));
        albedoHeightMacroArraySample6 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product9) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product10)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), float2(product19, product20),
            float2(product23, gradientY13 * 0.125));
        albedoHeightArraySample6 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum29) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum30)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), float2(gradientX12, gradientX13),
            float2(gradientY12, gradientY13));
        albedoHeightMacroArraySample7 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product11) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product12)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), float2(product21, product22),
            float2(product24, gradientY15 * 0.125));
        albedoHeightArraySample7 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum31) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum32)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), float2(gradientX14, gradientX15),
            float2(gradientY14, gradientY15));
        ratio2 = product3 / dotProduct;
        ratio3 = product4 / dotProduct;
        product29 = ratio2.y * max(albedoHeightMacroArraySample4.w, 0.003921569);
        product30 = ratio2.x * max(albedoHeightMacroArraySample5.w, 0.003921569);
        product31 = ratio3.y * max(albedoHeightMacroArraySample6.w, 0.003921569);
        product32 = ratio3.x * max(albedoHeightMacroArraySample7.w, 0.003921569);
        value8 = max(albedoHeightArraySample4.w, 0.003921569);
        value9 = max(albedoHeightArraySample5.w, 0.003921569);
        value10 = max(albedoHeightArraySample6.w, 0.003921569);
        value11 = max(albedoHeightArraySample7.w, 0.003921569);
        product41 = ratio3.y * value10;
        product42 = ratio3.x * value11;
        value12 = max(ratio2.x * value9, ratio2.y * value8);

        if (BlendMode == 0)
        {
            blended4 = lerp(albedoHeightArraySample4.w, albedoHeightMacroArraySample4.w, input.texcoord3.y);
            blended5 = lerp(albedoHeightArraySample5.w, albedoHeightMacroArraySample5.w, input.texcoord3.y);
            sum37 = g_blockDataPS[1].blendMacroInfluence[0].x
                * (saturate(albedoHeightMacroArraySample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product)
                - albedoHeightMacroArraySample4.xyz * sum33) + sum33 * albedoHeightMacroArraySample4.xyz;
            sum38 = g_blockDataPS[1].blendMacroInfluence[1].x
                * (saturate(albedoHeightMacroArraySample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product)
                - albedoHeightMacroArraySample5.xyz * sum33) + sum33 * albedoHeightMacroArraySample5.xyz;
            sum39 = g_blockDataPS[1].blendMacroInfluence[2].x
                * (saturate(albedoHeightMacroArraySample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product)
                - albedoHeightMacroArraySample6.xyz * sum33) + sum33 * albedoHeightMacroArraySample6.xyz;
            factor1 = saturate(albedoHeightMacroArraySample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product);
        }

        dotProduct1 += dot(float4(albedoHeightArraySample4.w, albedoHeightArraySample5.w, albedoHeightArraySample6.w,
            albedoHeightArraySample7.w), float4(product3.yx, product4.yx));
    }

    float2 ratio = product1 / dotProduct;
    float2 ratio1 = product2 / dotProduct;
    float product25 = ratio.y * max(albedoHeightMacroArraySample.w, 0.003921569);
    float product26 = ratio.x * max(albedoHeightMacroArraySample1.w, 0.003921569);
    float product27 = ratio1.y * max(albedoHeightMacroArraySample2.w, 0.003921569);
    float product28 = ratio1.x * max(albedoHeightMacroArraySample3.w, 0.003921569);
    float dotProduct2 = dot(float4(product25, product26, product27, product28), float4(1.0, 1.0, 1.0, 1.0));
    float product33 = ratio.y * value;
    float product34 = ratio.x * value1;
    float product35 = ratio1.y * value2;
    float product36 = ratio1.x * value3;
    float product37 = value * ratio.y;
    float value4;

    if (BlockLayersCount == 1)
    {
        value4 = product37;
    }
    else
    {
        value4 = product33;
    }

    float product38 = value1 * ratio.x;
    float value5;

    if (BlockLayersCount == 1)
    {
        value5 = product38;
    }
    else
    {
        value5 = product34;
    }

    float product39 = value2 * ratio1.y;
    float value6;

    if (BlockLayersCount == 1)
    {
        value6 = product39;
    }
    else
    {
        value6 = product35;
    }

    float product40 = value3 * ratio1.x;
    float value13, product44, value7, product45, product43, product46;

    if (BlockLayersCount == 1)
    {
        value7 = product40;
    }
    else
    {
        value7 = product36;
        dotProduct2 += dot(float4(product29, product30, product31, product32), float4(1.0, 1.0, 1.0, 1.0));
        value13 = max(max(max(max(product40, product39), max(product38, product37)), 0.0),
            max(max(product42, product41), value12));
        product43 = ratio2.y * max(value8 * ratio2.y - value13 + 0.05, 0.0);
        product44 = ratio2.x * max(value9 * ratio2.x - value13 + 0.05, 0.0);
        product45 = ratio3.y * max(value10 * ratio3.y - value13 + 0.05, 0.0);
        product46 = ratio3.x * max(value11 * ratio3.x - value13 + 0.05, 0.0);
    }

    if (BlockLayersCount == 1)
    {
        value13 = max(max(max(product36, product35), max(product34, product33)), 0.0);
    }

    float product48 = ratio.y * max(value4 + 0.05 - value13, 0.0);
    float product49 = ratio.x * max(value5 + 0.05 - value13, 0.0);
    float product50 = ratio1.y * max(value6 + 0.05 - value13, 0.0);
    float product51 = ratio1.x * max(value7 + 0.05 - value13, 0.0);
    float dotProduct3 = dot(float4(product48, product49, product50, product51), float4(1.0, 1.0, 1.0, 1.0));
    float3 sum74;

    if (BlendMode == 0)
    {
        float3 sum40 = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));

        if (BlockLayersCount == 2)
        {
            sum40 = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[1].xyz * ratio2.x
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + sum40)));
        }

        sum74 = globalAlbedoMapSample.xyz - sum40 * sum.x;
    }

    float blended12, blended13, blended10, blended11;
    uint value20;

    if (BlockLayersCount == 2)
    {
        dotProduct3 += dot(float4(product43, product44, product45, product46), float4(1.0, 1.0, 1.0, 1.0));
        blended10 = lerp(product43 / dotProduct3, product29 / dotProduct2, input.texcoord3.y);
        blended11 = lerp(product44 / dotProduct3, product30 / dotProduct2, input.texcoord3.y);
        blended12 = lerp(product45 / dotProduct3, product31 / dotProduct2, input.texcoord3.y);
        blended13 = lerp(product46 / dotProduct3, product32 / dotProduct2, input.texcoord3.y);

        bool condition4 = blended11 < blended10;
        bool condition5 = blended12 < blended10;
        bool condition6 = blended13 < blended10;
        uint value19 = blended13 < blended12 ? 2u : 3u;

        value20 = condition4 ? (condition5 ? (condition6 ? 0u : 3u) : value19) : blended12 < blended11
            ? (blended13 < blended11 ? 1u : 3u) : value19;
    }

    float blended6 = lerp(product48 / dotProduct3, product25 / dotProduct2, input.texcoord3.y);
    float blended7 = lerp(product49 / dotProduct3, product26 / dotProduct2, input.texcoord3.y);
    float blended8 = lerp(product50 / dotProduct3, product27 / dotProduct2, input.texcoord3.y);
    float blended9 = lerp(product51 / dotProduct3, product28 / dotProduct2, input.texcoord3.y);
    bool condition = blended7 < blended6;
    bool condition1 = blended8 < blended6;
    bool condition2 = blended9 < blended6;
    uint value16 = blended9 < blended8 ? 2u : 3u;
    uint value17 = condition ? (condition1 ? (condition2 ? 0u : 3u) : value16) : blended8 < blended7
        ? (blended9 < blended7 ? 1u : 3u) : value16;
    float dotProduct4 = dot(float4(blended6, blended7, blended8, blended9), fxo_table1_0[value17]);
    bool condition3 = 0.0 < dotProduct4;
    uint value18 = condition3 ? value17 : 0u;
    float3 sum48 = albedoHeightArraySample3.xyz * blended9
        + (albedoHeightArraySample2.xyz * blended8
        + (albedoHeightArraySample.xyz * blended6 + albedoHeightArraySample1.xyz * blended7));
    bool condition7, condition8, condition13;
    bool2 condition12;
    float sum53, product54, sum57, sum61, sum55, sum54, product56, product55, sum56, product57, sum63, sum62, value30,
        value32, value29, value31, sum59, sum58, sum64, sum60;
    uint value21, value28, value51;

    if (BlockLayersCount == 2)
    {
        condition7 = (condition3 ? dotProduct4 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
            fxo_table1_0[value20]);
        value21 = condition7 ? value20 : value18;
        sum48 = albedoHeightArraySample7.xyz * blended13
            + (albedoHeightArraySample6.xyz * blended12
            + (albedoHeightArraySample5.xyz * blended11 + (albedoHeightArraySample4.xyz * blended10 + sum48)));

        uint value23 = condition7 ? 30u : 0u;
        uint value25 = value23 + 1u;
        float sum49 = dot(g_blockDataPS[0].layerUProjection[value23].xyz, input.texcoord0.xyz) + 0.5;
        float sum50 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value23].xyz, input.texcoord0.xyz) * 1.0;
        float sum51 = dot(g_blockDataPS[0].layerUProjection[value25].xyz, input.texcoord0.xyz) + 0.5;
        float sum52 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value25].xyz, input.texcoord0.xyz) * 1.0;
        uint value26 = value23 + 2u;
        uint value27 = value23 + 3u;

        sum53 = dot(g_blockDataPS[0].layerUProjection[value26].xyz, input.texcoord0.xyz) + 0.5;
        sum54 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value26].xyz, input.texcoord0.xyz) * 1.0;
        sum55 = dot(g_blockDataPS[0].layerUProjection[value27].xyz, input.texcoord0.xyz) + 0.5;
        sum56 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value27].xyz, input.texcoord0.xyz) * 1.0;
        product54 = sum53 * 0.125;
        product55 = sum54 * 0.125;
        product56 = sum55 * 0.125;
        product57 = sum56 * 0.125;
        sum57 = g_tileBorderSize.z * frac(sum49 * 0.125) + g_tileBorderSize.x;
        sum58 = g_tileBorderSize.w * frac(sum50 * 0.125) + g_tileBorderSize.y;
        sum59 = g_tileBorderSize.z * frac(sum51 * 0.125) + g_tileBorderSize.x;
        sum60 = g_tileBorderSize.w * frac(sum52 * 0.125) + g_tileBorderSize.y;
        sum61 = g_tileBorderSize.z * frac(sum49) + g_tileBorderSize.x;
        sum62 = g_tileBorderSize.w * frac(sum50) + g_tileBorderSize.y;
        sum63 = g_tileBorderSize.z * frac(sum51) + g_tileBorderSize.x;
        sum64 = g_tileBorderSize.w * frac(sum52) + g_tileBorderSize.y;
        condition12 = value21 == uint2(1u, 2u);
        condition13 = value21 != 0u;
        value28 = value23 / 30u;
        value29 = condition13 ? (condition12.x ? ddx(sum51) : condition12.y ? ddx(sum53) : ddx(sum55)) : ddx(sum49);
        value30 = condition13 ? (condition12.x ? ddx(sum52) : condition12.y ? ddx(sum54) : ddx(sum56)) : ddx(sum50);
        value31 = condition13 ? (condition12.x ? ddy(sum51) : condition12.y ? ddy(sum53) : ddy(sum55)) : ddy(sum49);
        value32 = condition13 ? (condition12.x ? ddy(sum52) : condition12.y ? ddy(sum54) : ddy(sum56)) : ddy(sum50);
        value51 = value21 + value23;

        if (BlendMode == 0)
        {
            condition8 = (condition7 ? 1 : false && condition3 ? -1 : 0) == 0;
        }
    }

    bool condition9;
    float value22, value55;
    float3 sum46, product52;

    if (BlendMode == 0)
    {
        float3 sum47 = (g_blockDataPS[0].blendMacroInfluence[3].x
            * (factor - albedoHeightMacroArraySample3.xyz * sum33) + sum33 * albedoHeightMacroArraySample3.xyz)
            * blended9 + (sum36 * blended8 + (sum34 * blended6 + blended7 * sum35));

        if (BlockLayersCount == 2)
        {
            sum47 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor1 - albedoHeightMacroArraySample7.xyz * sum33)
                + sum33 * albedoHeightMacroArraySample7.xyz) * blended13
                + (sum39 * blended12 + (sum38 * blended11 + (sum37 * blended10 + sum47)));
        }
        else
        {
            value22 = dot(float4(blended, blended1, blended2, blended3), fxo_table1_0[value18]);
        }

        if (BlockLayersCount == 2)
        {
            value22 = dot(float4(condition8 ? blended : blended4, condition8 ? blended1 : blended5, condition8
                ? blended2 : lerp(albedoHeightArraySample6.w, albedoHeightMacroArraySample6.w, input.texcoord3.y),
                condition8 ? blended3 : lerp(albedoHeightArraySample7.w, albedoHeightMacroArraySample7.w,
                input.texcoord3.y)), fxo_table1_0[value21]);
        }

        product52 = sum.x * sum47;

        if (BlockLayersCount == 1)
        {
            value55 = g_blockDataPS[0].tileColor[value18].w;
        }
        else
        {
            value55 = g_blockDataPS[0].tileColor[value51].w;
        }
    }
    else
    {
        sum46 = albedoHeightMacroArraySample3.xyz * blended9
            + (albedoHeightMacroArraySample2.xyz * blended8
            + (albedoHeightMacroArraySample.xyz * blended6 + blended7 * albedoHeightMacroArraySample1.xyz));

        if (BlockLayersCount == 2)
        {
            value18 = value21 + (condition7 ? 4u : 0u);
            condition9 = value18 == 6u;
        }
    }

    bool condition11, condition10, condition14;
    float value36, value38, value33;
    float3 value24;

    if (BlendMode == 1 || BlockLayersCount == 1)
    {
        condition11 = value18 == 2u;

        float albedoHeightArrayW;

        if (BlendMode == 1)
        {
            if (BlockLayersCount == 1)
            {
                albedoHeightArrayW = albedoHeightArraySample3.w;
            }
            else
            {
                albedoHeightArrayW = value18 == 3u ? albedoHeightArraySample3.w : value18 == 4u
                    ? albedoHeightArraySample4.w : value18 == 5u ? albedoHeightArraySample5.w : condition9
                    ? albedoHeightArraySample6.w : albedoHeightArraySample7.w;
            }
        }

        condition10 = value18 == 1u;

        if (BlockLayersCount == 1)
        {
            condition14 = value18 != 0u;
            value30 = condition14 ? (condition10 ? gradientX2 : condition11 ? gradientX4 : gradientX6) : gradientX;
            value36 = condition14 ? (condition10 ? gradientX3 : condition11 ? gradientX5 : gradientX7) : gradientX1;
            value32 = condition14 ? (condition10 ? gradientY2 : condition11 ? gradientY4 : gradientY6) : gradientY;
            value38 = condition14 ? (condition10 ? gradientY3 : condition11 ? gradientY5 : gradientY7) : gradientY1;
        }

        if (BlendMode == 1)
        {
            float product53 = product
                * saturate((value18 == 0u ? albedoHeightArraySample.w : condition10 ? albedoHeightArraySample1.w
                : condition11 ? albedoHeightArraySample2.w : albedoHeightArrayW) * 3.0);

            if (BlockLayersCount == 1)
            {
                value24 = lerp(sum46, sum48, product53);
            }
            else
            {
                value24 = lerp(albedoHeightMacroArraySample7.xyz * blended13
                    + (albedoHeightMacroArraySample6.xyz * blended12
                    + (albedoHeightMacroArraySample5.xyz * blended11
                    + (albedoHeightMacroArraySample4.xyz * blended10 + sum46))), sum48, product53);
            }
        }

        if (BlockLayersCount == 1)
        {
            value33 = condition14 ? (condition10 ? sum17 : condition11 ? sum23 : sum21) : sum19;
        }
    }

    float value34;

    if (BlockLayersCount == 2)
    {
        value33 = condition13 ? (condition12.x ? sum63 : condition12.y ? g_tileBorderSize.z * frac(sum53)
            + g_tileBorderSize.x : g_tileBorderSize.z * frac(sum55) + g_tileBorderSize.x) : sum61;
    }
    else
    {
        value34 = condition14 ? (condition10 ? sum18 : condition11 ? sum24 : sum22) : sum20;
    }

    float value35;

    if (BlockLayersCount == 2)
    {
        value34 = condition13 ? (condition12.x ? sum64 : condition12.y ? g_tileBorderSize.w * frac(sum54)
            + g_tileBorderSize.y : g_tileBorderSize.w * frac(sum56) + g_tileBorderSize.y) : sum62;
    }
    else
    {
        value35 = condition14 ? (condition10 ? g_blockDataPS[0].layerIndex.y : condition11
            ? g_blockDataPS[0].layerIndex.z : g_blockDataPS[0].layerIndex.w) : g_blockDataPS[0].layerIndex.x;
    }

    if (BlockLayersCount == 2)
    {
        value35 = condition13 ? (condition12.x ? g_blockDataPS[value28].layerIndex.y : condition12.y
            ? g_blockDataPS[value28].layerIndex.z : g_blockDataPS[value28].layerIndex.w)
            : g_blockDataPS[value28].layerIndex.x;
    }
    else
    {
        value29 = value30;
    }

    float value37;

    if (BlockLayersCount == 2)
    {
        value36 = value29;
    }
    else
    {
        value37 = value36;
    }

    if (BlockLayersCount == 2)
    {
        value37 = value30;
    }
    else
    {
        value31 = value32;
    }

    float value39;

    if (BlockLayersCount == 2)
    {
        value38 = value31;
    }
    else
    {
        value39 = value38;
    }

    float value40;

    if (BlockLayersCount == 2)
    {
        value39 = value32;
    }
    else
    {
        value40 = condition14 ? (condition10 ? sum9 : condition11 ? sum15 : sum13) : sum11;
    }

    float value41;

    if (BlockLayersCount == 2)
    {
        value40 = condition13 ? (condition12.x ? sum59 : condition12.y ? g_tileBorderSize.z * frac(product54)
            + g_tileBorderSize.x : g_tileBorderSize.z * frac(product56) + g_tileBorderSize.x) : sum57;
    }
    else
    {
        value41 = condition14 ? (condition10 ? sum10 : condition11 ? sum16 : sum14) : sum12;
    }

    if (BlockLayersCount == 2)
    {
        value41 = condition13 ? (condition12.x ? sum60 : condition12.y ? g_tileBorderSize.w * frac(product55)
            + g_tileBorderSize.y : g_tileBorderSize.w * frac(product57) + g_tileBorderSize.y) : sum58;
    }

    float product58 = value30 * 0.125;
    float product59 = value36 * 0.125;
    float value42;

    if (BlockLayersCount == 1)
    {
        value42 = product58;
    }
    else
    {
        value42 = product59;
    }

    float value43;

    if (BlockLayersCount == 1)
    {
        value43 = product59;
    }
    else
    {
        value43 = product58;
    }

    float product60 = value32 * 0.125;
    float value44;

    if (BlockLayersCount == 1)
    {
        value44 = product60;
    }
    else
    {
        value44 = product59;
    }

    float value45;

    if (BlockLayersCount == 1)
    {
        value45 = product59;
    }
    else
    {
        value45 = product60;
    }

    float product61 = value38 * 0.125;
    float value46;

    if (BlockLayersCount == 1)
    {
        value46 = product60;
    }
    else
    {
        value46 = product61;
    }

    float value47;

    if (BlockLayersCount == 1)
    {
        value47 = product61;
    }
    else
    {
        value47 = product60;
    }

    float value48;

    if (BlockLayersCount == 1)
    {
        value48 = product61;
    }
    else
    {
        value48 = product58;
    }

    float value49;

    if (BlockLayersCount == 1)
    {
        value49 = product58;
    }
    else
    {
        value49 = product61;
    }

    float4 normalGlossArraySample = g_normalGlossArray.SampleGrad(SS_TILES_shared, float3(value33, value34, value35),
        float2(value29, value37), float2(value31, value39));
    float2 sum65 = normalGlossArraySample.yw * 2.0 - 1.0;
    float value50 = sqrt(1.0 - min(dot(sum65.yx, sum65.yx), 1.0));
    float4 normalGlossMacroArraySample = g_normalGlossMacroArray.SampleGrad(SS_TILES_shared,
        float3(value40, value41, value35), float2(value42, value43), float2(value46, value47));
    float2 sum66 = normalGlossMacroArraySample.yw * 2.0 - 1.0;
    float value52;

    if (BlockLayersCount == 1)
    {
        value52 = g_blockDataPS[0].blendMacroInfluence[value18].y;
    }
    else
    {
        value52 = g_blockDataPS[0].blendMacroInfluence[value51].y;
    }

    float blended14 = lerp(min(1.0, value52), 1.0, sum33);
    float2 sum67 = normalGlossMacroArraySample.yw * 2.0 - 1.0;
    float sum68 = sqrt(1.0 - min(dot(sum66.yx, sum66.yx), 1.0)) - 1.0;
    float3 sum69 = product58 * sum44 + sum45.yzx * product60;
    float3 sum70 = product59 * sum44 + sum45.yzx * product61;
    float3 value53;

    if (BlockLayersCount == 1)
    {
        value53 = normalize(sum69.yzx);
    }
    else
    {
        value53 = normalize(sum70.yzx);
    }

    float3 value54;

    if (BlockLayersCount == 1)
    {
        value54 = normalize(-sum70.yzx);
    }
    else
    {
        value54 = normalize(-sum69.yzx);
    }

    float3 direction = normalize(float3(blended14 * sum67.yx + 0.0 + lerp(sum65.yx, 0.0, input.texcoord3.y),
        (blended14 * sum68 + 1.0) * lerp(value50, 1.0, input.texcoord3.y)));
    float sum71 = value49 * g_screen.x + value44 * g_screen.x;
    float sum72 = value45 * g_screen.y + value48 * g_screen.y;
    bool condition15 = 50000.0 < dot(float2(sum71, sum72), float2(sum71, sum72));
    float value56;

    if (BlockLayersCount == 1)
    {
        value56 = g_blockDataPS[0].blendMacroInfluence[value18].z;
    }
    else
    {
        value56 = g_blockDataPS[0].blendMacroInfluence[value51].z;
    }

    float value57;

    if (BlockLayersCount == 1)
    {
        value57 = min(normalGlossMacroArraySample.z, normalGlossArraySample.z);
    }
    else
    {
        value57 = min(normalGlossArraySample.z, normalGlossMacroArraySample.z);
    }

    float2 sum73 = (condition15 ? sum42
        : float2(dot(direction, float3(value53.z, value54.z, sum42.x)),
        dot(direction.zxy, float3(sum42.y, value53.x, value54.x)))) * 0.5 + 0.5;
    float3 value58;

    if (BlendMode == 0)
    {
        value58 = sum48 * product
            + (sum74 * saturate(sum41 + saturate((g_blendGlobalThreshold - value22) / g_blendGlobalThreshold))
            + product52);
    }
    else
    {
        value58 = lerp(value24, globalAlbedoMapSample.xyz, input.texcoord3.x);
    }

    if (g_hasHoles)
    {
        value58 = lerp(value58, float3(1.0, 0.0, 0.0), tex2D(g_holesMapSampler, input.texcoord4).x);
    }

    output.sv_target2 = float4(value58, 1.0);

    float value59;

    if (BlendMode == 0)
    {
        value59 = saturate((normalGlossMacroArraySample.x - value55) * value56 + normalGlossArraySample.x);
    }
    else
    {
        value59 = max(normalGlossMacroArraySample.x * value56, normalGlossArraySample.x);
    }

    float2 blended15 = lerp(float2(value59, value57), normalGlossMacroArraySample.xz, input.texcoord3.y);

    output.sv_target1 = float4(sum73.y,
        (condition15 ? value15 : dot(direction.xzy, float3(value53.y, value15, value54.y))) * 0.5 + 0.5, sum73.x, 1.0
        - blended15.y);
    output.sv_target0 = float4(saturate(blended15.y * 3.0 - 2.0) * 0.23137255, blended15.x, max(product47, 0.6)
        * saturate(value14 - dotProduct1 * 0.4), 0.06666667);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum1 = value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum2 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum;
    float sum3 = (value + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum1;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum4 = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum4.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum5 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float sum6 = min(sum2, sum2 * sum5.x) + sum;
    float sum7 = min(sum3, sum3 * sum5.y) + sum1;
    float value2 = frac(sum6);
    float value3 = frac(sum7);
    int value4 = int(sum6);
    int value5 = int(sum7);
    int value6 = value4 + 1;
    int value7 = value5 + 1;
    int value8 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value4 + 0, value7, value8)).x,
        g_atlasTilesHM.Load(int3(value6, value7, value8)).x, value2);
    float3 product1 = lerp(lerp(g_atlasTilesHM.Load(int3(value4, value5, 0)).x,
        g_atlasTilesHM.Load(int3(value6, value5 + 0, value8)).x, value2), blended, value3)
        * g_blockDataVS.worldMatrix[1].xyz;
    float sum9 = product1.y + sum4.y;
    float2 sum8 = product1.xz + (factor * product.zw * g_blockResolution + sum4.xz);
    float4 transformed = mul(float4(float3(sum8.x, sum9, sum8.y), 1.0), g_jitteredViewProjMat);
    float2 sum10 = sum8 - g_lodCameraPos.xz;
    float vectorLength = length(float3(sum10.x, sum9 - g_lodCameraPos.y, sum10.y));

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum8.x, sum9, sum8.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * sum5.xyxy + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = (sum8 * g_terrainDataVS.terrainBoundsSlopeOffset.xy
        + g_terrainDataVS.terrainBoundsSlopeOffset.zw) * float2(1.0, -1.0) + float2(0.0, 1.0);
    output.texcoord4 = sum5;
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum1 = value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum2 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum;
    float sum3 = (value + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum1;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum4 = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum4.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum5 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float sum6 = min(sum2, sum2 * sum5.x) + sum;
    float sum7 = min(sum3, sum3 * sum5.y) + sum1;
    float value2 = frac(sum6);
    float value3 = frac(sum7);
    int value4 = int(sum6);
    int value5 = int(sum7);
    int value6 = value4 + 1;
    int value7 = value5 + 1;
    int value8 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value4 + 0, value7, value8)).x,
        g_atlasTilesHM.Load(int3(value6, value7, value8)).x, value2);
    float3 product1 = lerp(lerp(g_atlasTilesHM.Load(int3(value4, value5, 0)).x,
        g_atlasTilesHM.Load(int3(value6, value5 + 0, value8)).x, value2), blended, value3)
        * g_blockDataVS.worldMatrix[1].xyz;
    float sum9 = product1.y + sum4.y;
    float2 sum8 = product1.xz + (factor * product.zw * g_blockResolution + sum4.xz);
    float4 sum10 = g_terrainBorder.offset - sum8.xyxy * g_terrainBorder.scale;
    float2 value9 = min(sum10.yw, sum10.xz);
    float sum11 = 1.0 - saturate(min(value9.y, value9.x));
    float value10 = sum11 * sum11 != 0.0 ? 1.0 : 0.0;
    float2 sum12 = sum8 - g_cameraTarget.xz;
    float vectorLength = length(float3(sum12.x, sum9 - g_cameraTarget.y, sum12.y));
    float ratio = vectorLength / g_vtDisplacementDistance;
    float2 sum13 = tex2Dlod(g_normalMapSampler,
        float4(g_blockDataVS.normalBlendBorderSize.y * sum5 + g_blockDataVS.normalBlendBorderSize.x, 0.0, 0.0)).yw
        * 2.0 - 1.0;

    output.sv_position0 = float4(sum8.x, sum9, sum8.y, 1.0
        - min(1.0 - 1.0 / g_tessFactorMax, saturate(vectorLength * g_tessDistanceRcp + value10)));
    output.texcoord0 = sum5;
    output.texcoord1 = float4(sum13.y, sqrt(1.0 - min(dot(sum13.yx, sum13.yx), 1.0)), sum13.x, 1.0
        - saturate(value10 + ratio));
    output.texcoord2 = 0.0;

    return output;
}

static const float4 fxo_table4_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform int BlendMode, uniform int BlockLayersCount)
{
    PS_OUTPUT output;
    float2 sum = 1.0 - input.texcoord3.xy;
    float product = sum.x * sum.y;
    float2 product1 = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product2 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product1.yx, product2.yx), float4(1.0, 1.0, 1.0, 1.0));
    float sum1 = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
    float sum2 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
    float sum3 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
    float sum4 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
    float sum5 = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
    float sum6 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
    float sum7 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
    float sum8 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
    float gradientX = ddx(sum1);
    float gradientX1 = ddx(sum2);
    float gradientX2 = ddx(sum3);
    float gradientX3 = ddx(sum4);
    float gradientY = ddy(sum1);
    float gradientY1 = ddy(sum2);
    float gradientY2 = ddy(sum3);
    float gradientY3 = ddy(sum4);
    float gradientX4 = ddx(sum5);
    float gradientX5 = ddx(sum6);
    float gradientX6 = ddx(sum7);
    float gradientX7 = ddx(sum8);
    float gradientY4 = ddy(sum5);
    float gradientY5 = ddy(sum6);
    float gradientY6 = ddy(sum7);
    float gradientY7 = ddy(sum8);
    float sum9 = g_tileBorderSize.z * frac(sum3 * 0.125) + g_tileBorderSize.x;
    float sum10 = g_tileBorderSize.w * frac(sum4 * 0.125) + g_tileBorderSize.y;
    float sum11 = g_tileBorderSize.z * frac(sum1 * 0.125) + g_tileBorderSize.x;
    float sum12 = g_tileBorderSize.w * frac(sum2 * 0.125) + g_tileBorderSize.y;
    float sum13 = g_tileBorderSize.z * frac(sum7 * 0.125) + g_tileBorderSize.x;
    float sum14 = g_tileBorderSize.w * frac(sum8 * 0.125) + g_tileBorderSize.y;
    float sum15 = g_tileBorderSize.z * frac(sum5 * 0.125) + g_tileBorderSize.x;
    float sum16 = g_tileBorderSize.w * frac(sum6 * 0.125) + g_tileBorderSize.y;
    float sum17 = g_tileBorderSize.z * frac(sum3) + g_tileBorderSize.x;
    float sum18 = g_tileBorderSize.w * frac(sum4) + g_tileBorderSize.y;
    float sum19 = g_tileBorderSize.z * frac(sum1) + g_tileBorderSize.x;
    float sum20 = g_tileBorderSize.w * frac(sum2) + g_tileBorderSize.y;
    float sum21 = g_tileBorderSize.z * frac(sum7) + g_tileBorderSize.x;
    float sum22 = g_tileBorderSize.w * frac(sum8) + g_tileBorderSize.y;
    float sum23 = g_tileBorderSize.z * frac(sum5) + g_tileBorderSize.x;
    float sum24 = g_tileBorderSize.w * frac(sum6) + g_tileBorderSize.y;
    float4 albedoHeightMacroArraySample = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum11, sum12, g_blockDataPS[0].layerIndex.x), float2(gradientX * 0.125, gradientX1 * 0.125),
        float2(gradientY * 0.125, gradientY1 * 0.125));
    float4 albedoHeightArraySample = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum19, sum20, g_blockDataPS[0].layerIndex.x), float2(gradientX, gradientX1),
        float2(gradientY, gradientY1));
    float4 albedoHeightMacroArraySample1 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum9, sum10, g_blockDataPS[0].layerIndex.y), float2(gradientX2 * 0.125, gradientX3 * 0.125),
        float2(gradientY2 * 0.125, gradientY3 * 0.125));
    float4 albedoHeightArraySample1 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum17, sum18, g_blockDataPS[0].layerIndex.y), float2(gradientX2, gradientX3),
        float2(gradientY2, gradientY3));
    float4 albedoHeightMacroArraySample2 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum15, sum16, g_blockDataPS[0].layerIndex.z), float2(gradientX4 * 0.125, gradientX5 * 0.125),
        float2(gradientY4 * 0.125, gradientY5 * 0.125));
    float4 albedoHeightArraySample2 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum23, sum24, g_blockDataPS[0].layerIndex.z), float2(gradientX4, gradientX5),
        float2(gradientY4, gradientY5));
    float4 albedoHeightMacroArraySample3 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum13, sum14, g_blockDataPS[0].layerIndex.w), float2(gradientX6 * 0.125, gradientX7 * 0.125),
        float2(gradientY6 * 0.125, gradientY7 * 0.125));
    float4 albedoHeightArraySample3 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum21, sum22, g_blockDataPS[0].layerIndex.w), float2(gradientX6, gradientX7),
        float2(gradientY6, gradientY7));
    float dotProduct1 = dot(float4(albedoHeightArraySample.w, albedoHeightArraySample1.w, albedoHeightArraySample2.w,
        albedoHeightArraySample3.w), float4(product1.yx, product2.yx));
    float value = max(albedoHeightArraySample.w, 0.003921569);
    float value1 = max(albedoHeightArraySample1.w, 0.003921569);
    float value2 = max(albedoHeightArraySample2.w, 0.003921569);
    float value3 = max(albedoHeightArraySample3.w, 0.003921569);
    float sum33 = 1.0 - sum.y * sum.x;
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2, 0.0, 0.0));
    float value14 = g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w;
    float2 sum42 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value15 = sqrt(1.0 - min(dot(sum42.yx, sum42.yx), 1.0));
    float3 gradientX16 = ddx(input.texcoord0.xyz);
    float3 gradientY16 = ddy(input.texcoord0.xyz);
    float3 sum43 = gradientX16 * gradientY16.yzx - gradientX16.yzx * gradientY16;
    float3 sum44 = gradientY16 * sum43.zxy - gradientY16.yzx * sum43.yzx;
    float3 sum45 = sum43 * gradientX16 - gradientX16.zxy * sum43.yzx;
    float product47 = max(value15 - 0.99, 0.0) * 100.0;
    float blended, sum41, blended1, blended2, blended3;
    float3 sum34, sum35, sum36, factor;

    if (BlendMode == 0)
    {
        blended = lerp(albedoHeightArraySample.w, albedoHeightMacroArraySample.w, input.texcoord3.y);
        blended1 = lerp(albedoHeightArraySample1.w, albedoHeightMacroArraySample1.w, input.texcoord3.y);
        blended2 = lerp(albedoHeightArraySample2.w, albedoHeightMacroArraySample2.w, input.texcoord3.y);
        blended3 = lerp(albedoHeightArraySample3.w, albedoHeightMacroArraySample3.w, input.texcoord3.y);
        sum34 = g_blockDataPS[0].blendMacroInfluence[0].x
            * (saturate(albedoHeightMacroArraySample.xyz - g_blockDataPS[0].tileColor[0].xyz * product)
            - albedoHeightMacroArraySample.xyz * sum33) + sum33 * albedoHeightMacroArraySample.xyz;
        sum35 = g_blockDataPS[0].blendMacroInfluence[1].x
            * (saturate(albedoHeightMacroArraySample1.xyz - g_blockDataPS[0].tileColor[1].xyz * product)
            - albedoHeightMacroArraySample1.xyz * sum33) + sum33 * albedoHeightMacroArraySample1.xyz;
        sum36 = g_blockDataPS[0].blendMacroInfluence[2].x
            * (saturate(albedoHeightMacroArraySample2.xyz - g_blockDataPS[0].tileColor[2].xyz * product)
            - albedoHeightMacroArraySample2.xyz * sum33) + sum33 * albedoHeightMacroArraySample2.xyz;
        factor = saturate(albedoHeightMacroArraySample3.xyz - g_blockDataPS[0].tileColor[3].xyz * product);
        sum41 = input.texcoord3.y + input.texcoord3.x;
    }

    float blended5, product31, value9, value12, blended4, value10, value11, value8, product32, product29, product30,
        product41, product42;
    float2 ratio2, ratio3;
    float3 sum37, sum38, sum39, factor1;
    float4 albedoHeightMacroArraySample4, albedoHeightArraySample4, albedoHeightMacroArraySample5,
        albedoHeightArraySample5, albedoHeightMacroArraySample6, albedoHeightArraySample6,
        albedoHeightMacroArraySample7, albedoHeightArraySample7;

    if (BlockLayersCount == 2)
    {
        float2 product3 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        float2 product4 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;

        dotProduct += dot(float4(product3.yx, product4.yx), float4(1.0, 1.0, 1.0, 1.0));

        float sum25 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum26 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum27 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum28 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float sum29 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum30 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum31 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum32 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float product5 = sum25 * 0.125;
        float product6 = sum26 * 0.125;
        float product7 = sum27 * 0.125;
        float product8 = sum28 * 0.125;
        float product9 = sum29 * 0.125;
        float product10 = sum30 * 0.125;
        float product11 = sum31 * 0.125;
        float product12 = sum32 * 0.125;
        float gradientX8 = ddx(sum25);
        float gradientX9 = ddx(sum26);
        float gradientX10 = ddx(sum27);
        float gradientX11 = ddx(sum28);
        float gradientY8 = ddy(sum25);
        float gradientY9 = ddy(sum26);
        float gradientY10 = ddy(sum27);
        float gradientY11 = ddy(sum28);
        float gradientX12 = ddx(sum29);
        float gradientX13 = ddx(sum30);
        float gradientX14 = ddx(sum31);
        float gradientX15 = ddx(sum32);
        float gradientY12 = ddy(sum29);
        float gradientY13 = ddy(sum30);
        float gradientY14 = ddy(sum31);
        float gradientY15 = ddy(sum32);
        float product13 = gradientX8 * 0.125;
        float product14 = gradientX9 * 0.125;
        float product15 = gradientX10 * 0.125;
        float product16 = gradientX11 * 0.125;
        float product17 = gradientY8 * 0.125;
        float product18 = gradientY10 * 0.125;
        float product19 = gradientX12 * 0.125;
        float product20 = gradientX13 * 0.125;
        float product21 = gradientX14 * 0.125;
        float product22 = gradientX15 * 0.125;
        float product23 = gradientY12 * 0.125;
        float product24 = gradientY14 * 0.125;

        albedoHeightMacroArraySample4 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product5) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product6)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), float2(product13, product14),
            float2(product17, gradientY9 * 0.125));
        albedoHeightArraySample4 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum25) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum26)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), float2(gradientX8, gradientX9),
            float2(gradientY8, gradientY9));
        albedoHeightMacroArraySample5 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product7) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product8)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), float2(product15, product16),
            float2(product18, gradientY11 * 0.125));
        albedoHeightArraySample5 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum27) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum28)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), float2(gradientX10, gradientX11),
            float2(gradientY10, gradientY11));
        albedoHeightMacroArraySample6 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product9) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product10)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), float2(product19, product20),
            float2(product23, gradientY13 * 0.125));
        albedoHeightArraySample6 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum29) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum30)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), float2(gradientX12, gradientX13),
            float2(gradientY12, gradientY13));
        albedoHeightMacroArraySample7 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(product11) + g_tileBorderSize.x, g_tileBorderSize.w * frac(product12)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), float2(product21, product22),
            float2(product24, gradientY15 * 0.125));
        albedoHeightArraySample7 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum31) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum32)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), float2(gradientX14, gradientX15),
            float2(gradientY14, gradientY15));
        ratio2 = product3 / dotProduct;
        ratio3 = product4 / dotProduct;
        product29 = ratio2.y * max(albedoHeightMacroArraySample4.w, 0.003921569);
        product30 = ratio2.x * max(albedoHeightMacroArraySample5.w, 0.003921569);
        product31 = ratio3.y * max(albedoHeightMacroArraySample6.w, 0.003921569);
        product32 = ratio3.x * max(albedoHeightMacroArraySample7.w, 0.003921569);
        value8 = max(albedoHeightArraySample4.w, 0.003921569);
        value9 = max(albedoHeightArraySample5.w, 0.003921569);
        value10 = max(albedoHeightArraySample6.w, 0.003921569);
        value11 = max(albedoHeightArraySample7.w, 0.003921569);
        product41 = ratio3.y * value10;
        product42 = ratio3.x * value11;
        value12 = max(ratio2.x * value9, ratio2.y * value8);

        if (BlendMode == 0)
        {
            blended4 = lerp(albedoHeightArraySample4.w, albedoHeightMacroArraySample4.w, input.texcoord3.y);
            blended5 = lerp(albedoHeightArraySample5.w, albedoHeightMacroArraySample5.w, input.texcoord3.y);
            sum37 = g_blockDataPS[1].blendMacroInfluence[0].x
                * (saturate(albedoHeightMacroArraySample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product)
                - albedoHeightMacroArraySample4.xyz * sum33) + sum33 * albedoHeightMacroArraySample4.xyz;
            sum38 = g_blockDataPS[1].blendMacroInfluence[1].x
                * (saturate(albedoHeightMacroArraySample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product)
                - albedoHeightMacroArraySample5.xyz * sum33) + sum33 * albedoHeightMacroArraySample5.xyz;
            sum39 = g_blockDataPS[1].blendMacroInfluence[2].x
                * (saturate(albedoHeightMacroArraySample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product)
                - albedoHeightMacroArraySample6.xyz * sum33) + sum33 * albedoHeightMacroArraySample6.xyz;
            factor1 = saturate(albedoHeightMacroArraySample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product);
        }

        dotProduct1 += dot(float4(albedoHeightArraySample4.w, albedoHeightArraySample5.w, albedoHeightArraySample6.w,
            albedoHeightArraySample7.w), float4(product3.yx, product4.yx));
    }

    float2 ratio = product1 / dotProduct;
    float2 ratio1 = product2 / dotProduct;
    float product25 = ratio.y * max(albedoHeightMacroArraySample.w, 0.003921569);
    float product26 = ratio.x * max(albedoHeightMacroArraySample1.w, 0.003921569);
    float product27 = ratio1.y * max(albedoHeightMacroArraySample2.w, 0.003921569);
    float product28 = ratio1.x * max(albedoHeightMacroArraySample3.w, 0.003921569);
    float dotProduct2 = dot(float4(product25, product26, product27, product28), float4(1.0, 1.0, 1.0, 1.0));
    float product33 = ratio.y * value;
    float product34 = ratio.x * value1;
    float product35 = ratio1.y * value2;
    float product36 = ratio1.x * value3;
    float product37 = value * ratio.y;
    float value4;

    if (BlockLayersCount == 1)
    {
        value4 = product37;
    }
    else
    {
        value4 = product33;
    }

    float product38 = value1 * ratio.x;
    float value5;

    if (BlockLayersCount == 1)
    {
        value5 = product38;
    }
    else
    {
        value5 = product34;
    }

    float product39 = value2 * ratio1.y;
    float value6;

    if (BlockLayersCount == 1)
    {
        value6 = product39;
    }
    else
    {
        value6 = product35;
    }

    float product40 = value3 * ratio1.x;
    float value13, product44, value7, product45, product43, product46;

    if (BlockLayersCount == 1)
    {
        value7 = product40;
    }
    else
    {
        value7 = product36;
        dotProduct2 += dot(float4(product29, product30, product31, product32), float4(1.0, 1.0, 1.0, 1.0));
        value13 = max(max(max(max(product40, product39), max(product38, product37)), 0.0),
            max(max(product42, product41), value12));
        product43 = ratio2.y * max(value8 * ratio2.y - value13 + 0.05, 0.0);
        product44 = ratio2.x * max(value9 * ratio2.x - value13 + 0.05, 0.0);
        product45 = ratio3.y * max(value10 * ratio3.y - value13 + 0.05, 0.0);
        product46 = ratio3.x * max(value11 * ratio3.x - value13 + 0.05, 0.0);
    }

    if (BlockLayersCount == 1)
    {
        value13 = max(max(max(product36, product35), max(product34, product33)), 0.0);
    }

    float product48 = ratio.y * max(value4 + 0.05 - value13, 0.0);
    float product49 = ratio.x * max(value5 + 0.05 - value13, 0.0);
    float product50 = ratio1.y * max(value6 + 0.05 - value13, 0.0);
    float product51 = ratio1.x * max(value7 + 0.05 - value13, 0.0);
    float dotProduct3 = dot(float4(product48, product49, product50, product51), float4(1.0, 1.0, 1.0, 1.0));
    float3 sum74;

    if (BlendMode == 0)
    {
        float3 sum40 = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));

        if (BlockLayersCount == 2)
        {
            sum40 = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[1].xyz * ratio2.x
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + sum40)));
        }

        sum74 = globalAlbedoMapSample.xyz - sum40 * sum.x;
    }

    float blended12, blended13, blended10, blended11;
    uint value20;

    if (BlockLayersCount == 2)
    {
        dotProduct3 += dot(float4(product43, product44, product45, product46), float4(1.0, 1.0, 1.0, 1.0));
        blended10 = lerp(product43 / dotProduct3, product29 / dotProduct2, input.texcoord3.y);
        blended11 = lerp(product44 / dotProduct3, product30 / dotProduct2, input.texcoord3.y);
        blended12 = lerp(product45 / dotProduct3, product31 / dotProduct2, input.texcoord3.y);
        blended13 = lerp(product46 / dotProduct3, product32 / dotProduct2, input.texcoord3.y);

        bool condition4 = blended11 < blended10;
        bool condition5 = blended12 < blended10;
        bool condition6 = blended13 < blended10;
        uint value19 = blended13 < blended12 ? 2u : 3u;

        value20 = condition4 ? (condition5 ? (condition6 ? 0u : 3u) : value19) : blended12 < blended11
            ? (blended13 < blended11 ? 1u : 3u) : value19;
    }

    float blended6 = lerp(product48 / dotProduct3, product25 / dotProduct2, input.texcoord3.y);
    float blended7 = lerp(product49 / dotProduct3, product26 / dotProduct2, input.texcoord3.y);
    float blended8 = lerp(product50 / dotProduct3, product27 / dotProduct2, input.texcoord3.y);
    float blended9 = lerp(product51 / dotProduct3, product28 / dotProduct2, input.texcoord3.y);
    bool condition = blended7 < blended6;
    bool condition1 = blended8 < blended6;
    bool condition2 = blended9 < blended6;
    uint value16 = blended9 < blended8 ? 2u : 3u;
    uint value17 = condition ? (condition1 ? (condition2 ? 0u : 3u) : value16) : blended8 < blended7
        ? (blended9 < blended7 ? 1u : 3u) : value16;
    float dotProduct4 = dot(float4(blended6, blended7, blended8, blended9), fxo_table4_0[value17]);
    bool condition3 = 0.0 < dotProduct4;
    uint value18 = condition3 ? value17 : 0u;
    float3 sum48 = albedoHeightArraySample3.xyz * blended9
        + (albedoHeightArraySample2.xyz * blended8
        + (albedoHeightArraySample.xyz * blended6 + albedoHeightArraySample1.xyz * blended7));
    bool condition7, condition8, condition13;
    bool2 condition12;
    float sum53, product54, sum57, sum61, sum55, sum54, product56, product55, sum56, product57, sum63, sum62, value30,
        value32, value29, value31, sum59, sum58, sum64, sum60;
    uint value21, value28, value51;

    if (BlockLayersCount == 2)
    {
        condition7 = (condition3 ? dotProduct4 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
            fxo_table4_0[value20]);
        value21 = condition7 ? value20 : value18;
        sum48 = albedoHeightArraySample7.xyz * blended13
            + (albedoHeightArraySample6.xyz * blended12
            + (albedoHeightArraySample5.xyz * blended11 + (albedoHeightArraySample4.xyz * blended10 + sum48)));

        uint value23 = condition7 ? 30u : 0u;
        uint value25 = value23 + 1u;
        float sum49 = dot(g_blockDataPS[0].layerUProjection[value23].xyz, input.texcoord0.xyz) + 0.5;
        float sum50 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value23].xyz, input.texcoord0.xyz) * 1.0;
        float sum51 = dot(g_blockDataPS[0].layerUProjection[value25].xyz, input.texcoord0.xyz) + 0.5;
        float sum52 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value25].xyz, input.texcoord0.xyz) * 1.0;
        uint value26 = value23 + 2u;
        uint value27 = value23 + 3u;

        sum53 = dot(g_blockDataPS[0].layerUProjection[value26].xyz, input.texcoord0.xyz) + 0.5;
        sum54 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value26].xyz, input.texcoord0.xyz) * 1.0;
        sum55 = dot(g_blockDataPS[0].layerUProjection[value27].xyz, input.texcoord0.xyz) + 0.5;
        sum56 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value27].xyz, input.texcoord0.xyz) * 1.0;
        product54 = sum53 * 0.125;
        product55 = sum54 * 0.125;
        product56 = sum55 * 0.125;
        product57 = sum56 * 0.125;
        sum57 = g_tileBorderSize.z * frac(sum49 * 0.125) + g_tileBorderSize.x;
        sum58 = g_tileBorderSize.w * frac(sum50 * 0.125) + g_tileBorderSize.y;
        sum59 = g_tileBorderSize.z * frac(sum51 * 0.125) + g_tileBorderSize.x;
        sum60 = g_tileBorderSize.w * frac(sum52 * 0.125) + g_tileBorderSize.y;
        sum61 = g_tileBorderSize.z * frac(sum49) + g_tileBorderSize.x;
        sum62 = g_tileBorderSize.w * frac(sum50) + g_tileBorderSize.y;
        sum63 = g_tileBorderSize.z * frac(sum51) + g_tileBorderSize.x;
        sum64 = g_tileBorderSize.w * frac(sum52) + g_tileBorderSize.y;
        condition12 = value21 == uint2(1u, 2u);
        condition13 = value21 != 0u;
        value28 = value23 / 30u;
        value29 = condition13 ? (condition12.x ? ddx(sum51) : condition12.y ? ddx(sum53) : ddx(sum55)) : ddx(sum49);
        value30 = condition13 ? (condition12.x ? ddx(sum52) : condition12.y ? ddx(sum54) : ddx(sum56)) : ddx(sum50);
        value31 = condition13 ? (condition12.x ? ddy(sum51) : condition12.y ? ddy(sum53) : ddy(sum55)) : ddy(sum49);
        value32 = condition13 ? (condition12.x ? ddy(sum52) : condition12.y ? ddy(sum54) : ddy(sum56)) : ddy(sum50);
        value51 = value21 + value23;

        if (BlendMode == 0)
        {
            condition8 = (condition7 ? 1 : false && condition3 ? -1 : 0) == 0;
        }
    }

    bool condition9;
    float value22, value55;
    float3 sum46, product52;

    if (BlendMode == 0)
    {
        float3 sum47 = (g_blockDataPS[0].blendMacroInfluence[3].x
            * (factor - albedoHeightMacroArraySample3.xyz * sum33) + sum33 * albedoHeightMacroArraySample3.xyz)
            * blended9 + (sum36 * blended8 + (sum34 * blended6 + blended7 * sum35));

        if (BlockLayersCount == 2)
        {
            sum47 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor1 - albedoHeightMacroArraySample7.xyz * sum33)
                + sum33 * albedoHeightMacroArraySample7.xyz) * blended13
                + (sum39 * blended12 + (sum38 * blended11 + (sum37 * blended10 + sum47)));
        }
        else
        {
            value22 = dot(float4(blended, blended1, blended2, blended3), fxo_table4_0[value18]);
        }

        if (BlockLayersCount == 2)
        {
            value22 = dot(float4(condition8 ? blended : blended4, condition8 ? blended1 : blended5, condition8
                ? blended2 : lerp(albedoHeightArraySample6.w, albedoHeightMacroArraySample6.w, input.texcoord3.y),
                condition8 ? blended3 : lerp(albedoHeightArraySample7.w, albedoHeightMacroArraySample7.w,
                input.texcoord3.y)), fxo_table4_0[value21]);
        }

        product52 = sum.x * sum47;

        if (BlockLayersCount == 1)
        {
            value55 = g_blockDataPS[0].tileColor[value18].w;
        }
        else
        {
            value55 = g_blockDataPS[0].tileColor[value51].w;
        }
    }
    else
    {
        sum46 = albedoHeightMacroArraySample3.xyz * blended9
            + (albedoHeightMacroArraySample2.xyz * blended8
            + (albedoHeightMacroArraySample.xyz * blended6 + blended7 * albedoHeightMacroArraySample1.xyz));

        if (BlockLayersCount == 2)
        {
            value18 = value21 + (condition7 ? 4u : 0u);
            condition9 = value18 == 6u;
        }
    }

    bool condition11, condition10, condition14;
    float value36, value38, value33;
    float3 value24;

    if (BlendMode == 1 || BlockLayersCount == 1)
    {
        condition11 = value18 == 2u;

        float albedoHeightArrayW;

        if (BlendMode == 1)
        {
            if (BlockLayersCount == 1)
            {
                albedoHeightArrayW = albedoHeightArraySample3.w;
            }
            else
            {
                albedoHeightArrayW = value18 == 3u ? albedoHeightArraySample3.w : value18 == 4u
                    ? albedoHeightArraySample4.w : value18 == 5u ? albedoHeightArraySample5.w : condition9
                    ? albedoHeightArraySample6.w : albedoHeightArraySample7.w;
            }
        }

        condition10 = value18 == 1u;

        if (BlockLayersCount == 1)
        {
            condition14 = value18 != 0u;
            value30 = condition14 ? (condition10 ? gradientX2 : condition11 ? gradientX4 : gradientX6) : gradientX;
            value36 = condition14 ? (condition10 ? gradientX3 : condition11 ? gradientX5 : gradientX7) : gradientX1;
            value32 = condition14 ? (condition10 ? gradientY2 : condition11 ? gradientY4 : gradientY6) : gradientY;
            value38 = condition14 ? (condition10 ? gradientY3 : condition11 ? gradientY5 : gradientY7) : gradientY1;
        }

        if (BlendMode == 1)
        {
            float product53 = product
                * saturate((value18 == 0u ? albedoHeightArraySample.w : condition10 ? albedoHeightArraySample1.w
                : condition11 ? albedoHeightArraySample2.w : albedoHeightArrayW) * 3.0);

            if (BlockLayersCount == 1)
            {
                value24 = lerp(sum46, sum48, product53);
            }
            else
            {
                value24 = lerp(albedoHeightMacroArraySample7.xyz * blended13
                    + (albedoHeightMacroArraySample6.xyz * blended12
                    + (albedoHeightMacroArraySample5.xyz * blended11
                    + (albedoHeightMacroArraySample4.xyz * blended10 + sum46))), sum48, product53);
            }
        }

        if (BlockLayersCount == 1)
        {
            value33 = condition14 ? (condition10 ? sum17 : condition11 ? sum23 : sum21) : sum19;
        }
    }

    float value34;

    if (BlockLayersCount == 2)
    {
        value33 = condition13 ? (condition12.x ? sum63 : condition12.y ? g_tileBorderSize.z * frac(sum53)
            + g_tileBorderSize.x : g_tileBorderSize.z * frac(sum55) + g_tileBorderSize.x) : sum61;
    }
    else
    {
        value34 = condition14 ? (condition10 ? sum18 : condition11 ? sum24 : sum22) : sum20;
    }

    float value35;

    if (BlockLayersCount == 2)
    {
        value34 = condition13 ? (condition12.x ? sum64 : condition12.y ? g_tileBorderSize.w * frac(sum54)
            + g_tileBorderSize.y : g_tileBorderSize.w * frac(sum56) + g_tileBorderSize.y) : sum62;
    }
    else
    {
        value35 = condition14 ? (condition10 ? g_blockDataPS[0].layerIndex.y : condition11
            ? g_blockDataPS[0].layerIndex.z : g_blockDataPS[0].layerIndex.w) : g_blockDataPS[0].layerIndex.x;
    }

    if (BlockLayersCount == 2)
    {
        value35 = condition13 ? (condition12.x ? g_blockDataPS[value28].layerIndex.y : condition12.y
            ? g_blockDataPS[value28].layerIndex.z : g_blockDataPS[value28].layerIndex.w)
            : g_blockDataPS[value28].layerIndex.x;
    }
    else
    {
        value29 = value30;
    }

    float value37;

    if (BlockLayersCount == 2)
    {
        value36 = value29;
    }
    else
    {
        value37 = value36;
    }

    if (BlockLayersCount == 2)
    {
        value37 = value30;
    }
    else
    {
        value31 = value32;
    }

    float value39;

    if (BlockLayersCount == 2)
    {
        value38 = value31;
    }
    else
    {
        value39 = value38;
    }

    float value40;

    if (BlockLayersCount == 2)
    {
        value39 = value32;
    }
    else
    {
        value40 = condition14 ? (condition10 ? sum9 : condition11 ? sum15 : sum13) : sum11;
    }

    float value41;

    if (BlockLayersCount == 2)
    {
        value40 = condition13 ? (condition12.x ? sum59 : condition12.y ? g_tileBorderSize.z * frac(product54)
            + g_tileBorderSize.x : g_tileBorderSize.z * frac(product56) + g_tileBorderSize.x) : sum57;
    }
    else
    {
        value41 = condition14 ? (condition10 ? sum10 : condition11 ? sum16 : sum14) : sum12;
    }

    if (BlockLayersCount == 2)
    {
        value41 = condition13 ? (condition12.x ? sum60 : condition12.y ? g_tileBorderSize.w * frac(product55)
            + g_tileBorderSize.y : g_tileBorderSize.w * frac(product57) + g_tileBorderSize.y) : sum58;
    }

    float product58 = value30 * 0.125;
    float product59 = value36 * 0.125;
    float value42;

    if (BlockLayersCount == 1)
    {
        value42 = product58;
    }
    else
    {
        value42 = product59;
    }

    float value43;

    if (BlockLayersCount == 1)
    {
        value43 = product59;
    }
    else
    {
        value43 = product58;
    }

    float product60 = value32 * 0.125;
    float value44;

    if (BlockLayersCount == 1)
    {
        value44 = product60;
    }
    else
    {
        value44 = product59;
    }

    float value45;

    if (BlockLayersCount == 1)
    {
        value45 = product59;
    }
    else
    {
        value45 = product60;
    }

    float product61 = value38 * 0.125;
    float value46;

    if (BlockLayersCount == 1)
    {
        value46 = product60;
    }
    else
    {
        value46 = product61;
    }

    float value47;

    if (BlockLayersCount == 1)
    {
        value47 = product61;
    }
    else
    {
        value47 = product60;
    }

    float value48;

    if (BlockLayersCount == 1)
    {
        value48 = product61;
    }
    else
    {
        value48 = product58;
    }

    float value49;

    if (BlockLayersCount == 1)
    {
        value49 = product58;
    }
    else
    {
        value49 = product61;
    }

    float4 normalGlossArraySample = g_normalGlossArray.SampleGrad(SS_TILES_shared, float3(value33, value34, value35),
        float2(value29, value37), float2(value31, value39));
    float2 sum65 = normalGlossArraySample.yw * 2.0 - 1.0;
    float value50 = sqrt(1.0 - min(dot(sum65.yx, sum65.yx), 1.0));
    float4 normalGlossMacroArraySample = g_normalGlossMacroArray.SampleGrad(SS_TILES_shared,
        float3(value40, value41, value35), float2(value42, value43), float2(value46, value47));
    float2 sum66 = normalGlossMacroArraySample.yw * 2.0 - 1.0;
    float value52;

    if (BlockLayersCount == 1)
    {
        value52 = g_blockDataPS[0].blendMacroInfluence[value18].y;
    }
    else
    {
        value52 = g_blockDataPS[0].blendMacroInfluence[value51].y;
    }

    float blended14 = lerp(min(1.0, value52), 1.0, sum33);
    float2 sum67 = normalGlossMacroArraySample.yw * 2.0 - 1.0;
    float sum68 = sqrt(1.0 - min(dot(sum66.yx, sum66.yx), 1.0)) - 1.0;
    float3 sum69 = product58 * sum44 + sum45.yzx * product60;
    float3 sum70 = product59 * sum44 + sum45.yzx * product61;
    float3 value53;

    if (BlockLayersCount == 1)
    {
        value53 = normalize(sum69.yzx);
    }
    else
    {
        value53 = normalize(sum70.yzx);
    }

    float3 value54;

    if (BlockLayersCount == 1)
    {
        value54 = normalize(-sum70.yzx);
    }
    else
    {
        value54 = normalize(-sum69.yzx);
    }

    float3 direction = normalize(float3(blended14 * sum67.yx + 0.0 + lerp(sum65.yx, 0.0, input.texcoord3.y),
        (blended14 * sum68 + 1.0) * lerp(value50, 1.0, input.texcoord3.y)));
    float sum71 = value49 * g_screen.x + value44 * g_screen.x;
    float sum72 = value45 * g_screen.y + value48 * g_screen.y;
    bool condition15 = 50000.0 < dot(float2(sum71, sum72), float2(sum71, sum72));
    float value56;

    if (BlockLayersCount == 1)
    {
        value56 = g_blockDataPS[0].blendMacroInfluence[value18].z;
    }
    else
    {
        value56 = g_blockDataPS[0].blendMacroInfluence[value51].z;
    }

    float value57;

    if (BlockLayersCount == 1)
    {
        value57 = min(normalGlossMacroArraySample.z, normalGlossArraySample.z);
    }
    else
    {
        value57 = min(normalGlossArraySample.z, normalGlossMacroArraySample.z);
    }

    float2 sum73 = (condition15 ? sum42
        : float2(dot(direction, float3(value53.z, value54.z, sum42.x)),
        dot(direction.zxy, float3(sum42.y, value53.x, value54.x)))) * 0.5 + 0.5;
    float3 value58;

    if (BlendMode == 0)
    {
        value58 = sum48 * product
            + (sum74 * saturate(sum41 + saturate((g_blendGlobalThreshold - value22) / g_blendGlobalThreshold))
            + product52);
    }
    else
    {
        value58 = lerp(value24, globalAlbedoMapSample.xyz, input.texcoord3.x);
    }

    if (g_hasHoles)
    {
        value58 = lerp(value58, float3(1.0, 0.0, 0.0), tex2D(g_holesMapSampler, input.texcoord4).x);
    }

    output.sv_target2 = float4(value58, 1.0);

    float value59;

    if (BlendMode == 0)
    {
        value59 = saturate((normalGlossMacroArraySample.x - value55) * value56 + normalGlossArraySample.x);
    }
    else
    {
        value59 = max(normalGlossMacroArraySample.x * value56, normalGlossArraySample.x);
    }

    float2 blended15 = lerp(float2(value59, value57), normalGlossMacroArraySample.xz, input.texcoord3.y);

    output.sv_target1 = float4(sum73.y,
        (condition15 ? value15 : dot(direction.xzy, float3(value53.y, value15, value54.y))) * 0.5 + 0.5, sum73.x, 1.0
        - blended15.y);
    output.sv_target0 = float4(saturate(blended15.y * 3.0 - 2.0) * 0.23137255, blended15.x, max(product47, 0.6)
        * saturate(value14 - dotProduct1 * 0.4), 0.06666667);

    return output;
}

[domain("tri")]
fxo_tess_output_8 fxo_entry5(fxo_tess_patch_8 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_8, 3> vertices, uniform int BlockLayersCount)
{
    fxo_tess_output_8 output;
    float3 sum = vertices[2].field1 * domainLocation.z
        + (vertices[0].field1 * domainLocation.x + domainLocation.y * vertices[1].field1);
    float sum1 = dot(g_blockDataPS[0].layerUProjection[0].xyz, sum) + 0.5;
    float sum2 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, sum) * 1.0;
    float sum3 = dot(g_blockDataPS[0].layerUProjection[1].xyz, sum) + 0.5;
    float sum4 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, sum) * 1.0;
    float product = sum2 * 0.125;
    float product1 = sum4 * 0.125;
    float value = frac(sum1 * 0.125);
    float value1 = frac(sum3 * 0.125);
    float value2 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * value + g_tileBorderSize.x, g_tileBorderSize.w * frac(product)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.x), 0.0).w, g_blockDataPS[0].macroDisplacement[0].z), 1.0);
    float value3 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * value1 + g_tileBorderSize.x, g_tileBorderSize.w * frac(product1)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.y), 0.0).w, g_blockDataPS[0].macroDisplacement[1].z), 1.0);
    float sum5 = dot(g_blockDataPS[0].layerUProjection[2].xyz, sum) + 0.5;
    float sum6 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, sum) * 1.0;
    float sum7 = dot(g_blockDataPS[0].layerUProjection[3].xyz, sum) + 0.5;
    float sum8 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, sum) * 1.0;
    float product2 = sum6 * 0.125;
    float product3 = sum8 * 0.125;
    float value4 = frac(sum5 * 0.125);
    float value5 = frac(sum7 * 0.125);
    float value6 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * value4 + g_tileBorderSize.x, g_tileBorderSize.w * frac(product2)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.x), 0.0).w, g_blockDataPS[0].macroDisplacement[2].z), 1.0);
    float value7 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * value5 + g_tileBorderSize.x, g_tileBorderSize.w * frac(product3)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.y), 0.0).w, g_blockDataPS[0].macroDisplacement[3].z), 1.0);
    float4 albedoHeightArraySample = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(sum1) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum2)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.x), 0.0);
    float4 albedoHeightArraySample1 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(sum3) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum4)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.y), 0.0);
    float4 albedoHeightArraySample2 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(sum5) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum6)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.x), 0.0);
    float4 albedoHeightArraySample3 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
        float3(g_tileBorderSize.z * frac(sum7) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum8)
        + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.y), 0.0);
    float value8 = min(max(value2 * g_blockDataPS[0].macroDisplacement[0].x + g_blockDataPS[0].macroDisplacement[0].y
        + (min(pow(albedoHeightArraySample.w, g_blockDataPS[0].microDisplacement[0].z), 1.0)
        * g_blockDataPS[0].microDisplacement[0].x + g_blockDataPS[0].microDisplacement[0].y), -1.0), 1.0);
    float value9 = min(max(value3 * g_blockDataPS[0].macroDisplacement[1].x + g_blockDataPS[0].macroDisplacement[1].y
        + (min(pow(albedoHeightArraySample1.w, g_blockDataPS[0].microDisplacement[1].z), 1.0)
        * g_blockDataPS[0].microDisplacement[1].x + g_blockDataPS[0].microDisplacement[1].y), -1.0), 1.0);
    float value10 = min(max(value6 * g_blockDataPS[0].macroDisplacement[2].x + g_blockDataPS[0].macroDisplacement[2].y
        + (min(pow(albedoHeightArraySample2.w, g_blockDataPS[0].microDisplacement[2].z), 1.0)
        * g_blockDataPS[0].microDisplacement[2].x + g_blockDataPS[0].microDisplacement[2].y), -1.0), 1.0);
    float value11 = min(max(value7 * g_blockDataPS[0].macroDisplacement[3].x + g_blockDataPS[0].macroDisplacement[3].y
        + (min(pow(albedoHeightArraySample3.w, g_blockDataPS[0].microDisplacement[3].z), 1.0)
        * g_blockDataPS[0].microDisplacement[3].x + g_blockDataPS[0].microDisplacement[3].y), -1.0), 1.0);
    float2 sum9 = vertices[2].field0 * domainLocation.z
        + (vertices[0].field0 * domainLocation.x + domainLocation.y * vertices[1].field0);
    float dotProduct = dot(float4(value8, value9, value10, value11),
        float4(tex2Dlod(g_blendMapSampler0Sampler, float4(sum9, 0.0, 0.0)).wy * g_blockDataPS[0].layerMask.xy,
        tex2Dlod(g_blendMapSampler1Sampler, float4(sum9, 0.0, 0.0)).wy * g_blockDataPS[0].layerMask.zw));
    float4 sum21 = vertices[2].field2 * domainLocation.z
        + (vertices[0].field2 * domainLocation.x + domainLocation.y * vertices[1].field2);
    float vectorLength = length(sum - g_lodCameraPos.xyz);

    output.field2 = g_blockDataVS.normalBlendBorderSize.yyww * sum9.xyxy + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.field3 = (sum.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy
        + g_terrainDataVS.terrainBoundsSlopeOffset.zw) * float2(1.0, -1.0) + float2(0.0, 1.0);
    output.field4 = sum9;
    output.field5 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);

    if (BlockLayersCount == 2)
    {
        float sum10 = dot(g_blockDataPS[1].layerUProjection[0].xyz, sum) + 0.5;
        float sum11 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, sum) * 1.0;
        float sum12 = dot(g_blockDataPS[1].layerUProjection[1].xyz, sum) + 0.5;
        float sum13 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, sum) * 1.0;
        float product4 = sum11 * 0.125;
        float product5 = sum13 * 0.125;
        float value12 = frac(sum10 * 0.125);
        float value13 = frac(sum12 * 0.125);
        float value14 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * value12 + g_tileBorderSize.x, g_tileBorderSize.w * frac(product4)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), 0.0).w, g_blockDataPS[1].macroDisplacement[0].z),
            1.0);
        float value15 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * value13 + g_tileBorderSize.x, g_tileBorderSize.w * frac(product5)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), 0.0).w, g_blockDataPS[1].macroDisplacement[1].z),
            1.0);
        float sum14 = dot(g_blockDataPS[1].layerUProjection[2].xyz, sum) + 0.5;
        float sum15 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, sum) * 1.0;
        float sum16 = dot(g_blockDataPS[1].layerUProjection[3].xyz, sum) + 0.5;
        float sum17 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, sum) * 1.0;
        float product6 = sum15 * 0.125;
        float sum18 = g_tileBorderSize.z * frac(sum16) + g_tileBorderSize.x;
        float sum19 = g_tileBorderSize.w * frac(sum17) + g_tileBorderSize.y;
        float value16 = frac(sum14 * 0.125);
        float value17 = frac(sum16 * 0.125);
        float value18 = frac(sum17 * 0.125);
        float value19 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * value16 + g_tileBorderSize.x, g_tileBorderSize.w * frac(product6)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), 0.0).w, g_blockDataPS[1].macroDisplacement[2].z),
            1.0);
        float sum20 = min(pow(g_albedoHeightMacroArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * value17 + g_tileBorderSize.x, g_tileBorderSize.w * value18
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), 0.0).w, g_blockDataPS[1].macroDisplacement[3].z),
            1.0) * g_blockDataPS[1].macroDisplacement[3].x + g_blockDataPS[1].macroDisplacement[3].y;
        float4 albedoHeightArraySample4 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum10) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum11)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), 0.0);
        float4 albedoHeightArraySample5 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum12) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum13)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), 0.0);
        float4 albedoHeightArraySample6 = g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(g_tileBorderSize.z * frac(sum14) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum15)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), 0.0);
        float value20 = max(sum20
            + (min(pow(g_albedoHeightArray.SampleLevel(SS_TILES_BILINEAR_shared,
            float3(sum18, sum19, g_blockDataPS[1].layerIndex.y), 0.0).w, g_blockDataPS[1].microDisplacement[3].z), 1.0)
            * g_blockDataPS[1].microDisplacement[3].x + g_blockDataPS[1].microDisplacement[3].y), -1.0);
        float value21 = min(max(value14 * g_blockDataPS[1].macroDisplacement[0].x
            + g_blockDataPS[1].macroDisplacement[0].y
            + (min(pow(albedoHeightArraySample4.w, g_blockDataPS[1].microDisplacement[0].z), 1.0)
            * g_blockDataPS[1].microDisplacement[0].x + g_blockDataPS[1].microDisplacement[0].y), -1.0), 1.0);
        float value22 = min(max(value15 * g_blockDataPS[1].macroDisplacement[1].x
            + g_blockDataPS[1].macroDisplacement[1].y
            + (min(pow(albedoHeightArraySample5.w, g_blockDataPS[1].microDisplacement[1].z), 1.0)
            * g_blockDataPS[1].microDisplacement[1].x + g_blockDataPS[1].microDisplacement[1].y), -1.0), 1.0);
        float value23 = min(max(value19 * g_blockDataPS[1].macroDisplacement[2].x
            + g_blockDataPS[1].macroDisplacement[2].y
            + (min(pow(albedoHeightArraySample6.w, g_blockDataPS[1].microDisplacement[2].z), 1.0)
            * g_blockDataPS[1].microDisplacement[2].x + g_blockDataPS[1].microDisplacement[2].y), -1.0), 1.0);
        float4 blendMap2Sample = tex2Dlod(g_blendMapSampler2Sampler, float4(sum9, 0.0, 0.0));

        dotProduct += dot(float4(value21, value22, value23, min(value20, 1.0)),
            float4(blendMap2Sample.wy * g_blockDataPS[1].layerMask.xy,
            tex2Dlod(g_blendMapSampler3Sampler, float4(sum9, 0.0, 0.0)).wy * g_blockDataPS[1].layerMask.zw));
    }

    float4 transformed = mul(float4(dotProduct * g_tessDisplaceDist * normalize(sum21.xyz) * sum21.w + sum, 1.0),
        g_jitteredViewProjMat);

    output.field0 = transformed;
    output.field1 = float4(sum, transformed.w);

    return output;
}


[domain("tri")]
[partitioning("fractional_odd")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_7")]
[maxtessfactor(33.000000)]
fxo_tess_output_7 fxo_entry6(InputPatch<fxo_tess_input_7, 3> vertices, uint controlPointID : SV_OutputControlPointID)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    fxo_tess_output_7 stageVertex;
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

VS_OUTPUT_2 fxo_entry7(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float2 product = input.texcoord0.xy * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float3 sum1 = lerp(input.position0.x, input.position0.y,
        saturate(length(sum.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y))
        * g_blockDataVS.worldMatrix[1].xyz + sum;
    float4 transformed = mul(float4(sum1, 1.0), g_jitteredViewProjMat);
    float2 sum2 = sum1.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum1, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * input.texcoord0.xyxy
        + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = float2(sum2.x, 1.0 - sum2.y);

    return output;
}

PS_OUTPUT_1 fxo_entry8(VS_OUTPUT_2 input, uniform int BlockLayersCount)
{
    PS_OUTPUT_1 output;
    float2 product = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product1 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product.yx, product1.yx), float4(1.0, 1.0, 1.0, 1.0));

    output.sv_target0.w = 0.0;

    float2 ratio3, ratio2;

    if (BlockLayersCount == 2)
    {
        float2 product2 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        float2 product3 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;

        dotProduct += dot(float4(product2.yx, product3.yx), float4(1.0, 1.0, 1.0, 1.0));
        ratio2 = product2 / dotProduct;
        ratio3 = product3 / dotProduct;
    }

    float2 ratio = product / dotProduct;
    float2 ratio1 = product1 / dotProduct;
    float3 value7, value8;

    if (g_generateTiling < 1.0)
    {
        value7 = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));

        if (BlockLayersCount == 2)
        {
            value8 = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + ratio2.x
                * g_blockDataPS[1].tileMacroColor[1].xyz));
        }
    }
    else
    {
        float value = min(1.0 / g_generateTiling, 0.125);
        float product4 = value * (dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5);
        float product5 = value * (0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0);
        float product6 = value * (dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5);
        float product7 = value * (0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0);
        float product8 = value * (dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5);
        float product9 = value * (0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0);
        float product10 = value * (dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5);
        float product11 = value * (0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0);
        float value1 = frac(product5);
        float value2 = frac(product7);
        float sum = g_tileBorderSize.z * frac(product6) + g_tileBorderSize.x;
        float sum1 = g_tileBorderSize.z * frac(product4) + g_tileBorderSize.x;
        float value3 = frac(product9);
        float sum2 = g_tileBorderSize.z * frac(product10) + g_tileBorderSize.x;
        float sum3 = g_tileBorderSize.w * frac(product11) + g_tileBorderSize.y;
        float sum4 = g_tileBorderSize.z * frac(product8) + g_tileBorderSize.x;
        float gradientX = ddx(product10);
        float gradientX1 = ddx(product11);
        float gradientY = ddy(product10);
        float4 albedoHeightMacroArraySample = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum1, g_tileBorderSize.w * value1 + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.x),
            float2(ddx(product4), ddx(product5)), float2(ddy(product4), ddy(product5)));
        float4 albedoHeightMacroArraySample1 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum, g_tileBorderSize.w * value2 + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.y),
            float2(ddx(product6), ddx(product7)), float2(ddy(product6), ddy(product7)));
        float4 albedoHeightMacroArraySample2 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum4, g_tileBorderSize.w * value3 + g_tileBorderSize.y, g_blockDataPS[0].layerIndex.z),
            float2(ddx(product8), ddx(product9)), float2(ddy(product8), ddy(product9)));
        float sum7, gradientX3, product19, gradientX2, gradientY1, sum8;
        float4 albedoHeightMacroArraySample3, albedoHeightMacroArraySample4, albedoHeightMacroArraySample5;

        if (BlockLayersCount == 2)
        {
            float product12 = value * (dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5);
            float product13 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0);
            float product14 = value * (dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5);
            float product15 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0);
            float product16 = value * (dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5);
            float product17 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0);
            float product18 = value * (dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5);

            product19 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0);

            float value4 = frac(product13);
            float value5 = frac(product15);
            float sum5 = g_tileBorderSize.z * frac(product14) + g_tileBorderSize.x;
            float sum6 = g_tileBorderSize.z * frac(product12) + g_tileBorderSize.x;
            float value6 = frac(product17);

            sum7 = g_tileBorderSize.z * frac(product18) + g_tileBorderSize.x;
            sum8 = g_tileBorderSize.w * frac(product19) + g_tileBorderSize.y;

            float sum9 = g_tileBorderSize.z * frac(product16) + g_tileBorderSize.x;

            gradientX2 = ddx(product18);
            gradientX3 = ddx(product19);
            gradientY1 = ddy(product18);
            albedoHeightMacroArraySample3 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
                float3(sum6, g_tileBorderSize.w * value4 + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x),
                float2(ddx(product12), ddx(product13)), float2(ddy(product12), ddy(product13)));
            albedoHeightMacroArraySample4 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
                float3(sum5, g_tileBorderSize.w * value5 + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y),
                float2(ddx(product14), ddx(product15)), float2(ddy(product14), ddy(product15)));
            albedoHeightMacroArraySample5 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
                float3(sum9, g_tileBorderSize.w * value6 + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z),
                float2(ddx(product16), ddx(product17)), float2(ddy(product16), ddy(product17)));
        }

        value7 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum2, sum3, g_blockDataPS[0].layerIndex.w), float2(gradientX, gradientX1),
            float2(gradientY, ddy(product11))).xyz * ratio1.x
            + (albedoHeightMacroArraySample2.xyz * ratio1.y
            + (albedoHeightMacroArraySample.xyz * ratio.y + ratio.x * albedoHeightMacroArraySample1.xyz));

        if (BlockLayersCount == 2)
        {
            value8 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
                float3(sum7, sum8, g_blockDataPS[1].layerIndex.w), float2(gradientX2, gradientX3),
                float2(gradientY1, ddy(product19))).xyz * ratio3.x
                + (albedoHeightMacroArraySample5.xyz * ratio3.y
                + (albedoHeightMacroArraySample3.xyz * ratio2.y + ratio2.x * albedoHeightMacroArraySample4.xyz));
        }
    }

    if (BlockLayersCount == 1)
    {
        output.sv_target0.xyz = value7;
    }
    else
    {
        output.sv_target0.xyz = value7 + value8;
    }

    return output;
}

VS_OUTPUT_2 fxo_entry9(VS_INPUT_1 input)
{
    VS_OUTPUT_2 output;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum1 = value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum2 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum;
    float sum3 = (value + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum1;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum4 = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum4.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum5 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float sum6 = min(sum2, sum2 * sum5.x) + sum;
    float sum7 = min(sum3, sum3 * sum5.y) + sum1;
    float value2 = frac(sum6);
    float value3 = frac(sum7);
    int value4 = int(sum6);
    int value5 = int(sum7);
    int value6 = value4 + 1;
    int value7 = value5 + 1;
    int value8 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value4 + 0, value7, value8)).x,
        g_atlasTilesHM.Load(int3(value6, value7, value8)).x, value2);
    float3 product1 = lerp(lerp(g_atlasTilesHM.Load(int3(value4, value5, 0)).x,
        g_atlasTilesHM.Load(int3(value6, value5 + 0, value8)).x, value2), blended, value3)
        * g_blockDataVS.worldMatrix[1].xyz;
    float sum9 = product1.y + sum4.y;
    float2 sum8 = product1.xz + (factor * product.zw * g_blockResolution + sum4.xz);
    float4 transformed = mul(float4(float3(sum8.x, sum9, sum8.y), 1.0), g_jitteredViewProjMat);
    float2 sum10 = sum8 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum8.x, sum9, sum8.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * sum5.xyxy + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = float2(sum10.x, 1.0 - sum10.y);

    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_2 input, uniform int BlendMode)
{
    PS_OUTPUT output;
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2, 0.0, 0.0));
    float2 sum = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float2 sum1 = sum * 0.5 + 0.5;

    output.sv_target0 = float4(0.23137255, 0.09803922, g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w,
        0.003921569);
    output.sv_target1 = float4(sum1.y, sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0)) * 0.5 + 0.5, sum1.x, 0.0);
    output.sv_target2.w = 0.0;

    if (BlendMode == 1)
    {
        float3 sum2 = 1.0 - globalAlbedoMapSample.xyz;
        float4 globalOverlayMapSample = tex2D(g_globalOverlayMapSampler, input.texcoord2);

        output.sv_target2.xyz = globalAlbedoMapSample.xyz < 0.5 ? globalOverlayMapSample.xyz
            * (globalAlbedoMapSample.xyz * 2.0) : 1.0 - sum2 * 2.0 * (1.0 - globalOverlayMapSample.xyz);
    }
    else
    {
        output.sv_target2.xyz = globalAlbedoMapSample.xyz;
    }

    return output;
}

VS_OUTPUT fxo_entry11(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 product = input.texcoord0.xy * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float3 sum1 = lerp(input.position0.x, input.position0.y,
        saturate(length(sum.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y))
        * g_blockDataVS.worldMatrix[1].xyz + sum;
    float4 transformed = mul(float4(sum1, 1.0), g_jitteredViewProjMat);
    float vectorLength = length(sum1 - g_lodCameraPos.xyz);

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum1, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * input.texcoord0.xyxy
        + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = (sum1.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy
        + g_terrainDataVS.terrainBoundsSlopeOffset.zw) * float2(1.0, -1.0) + float2(0.0, 1.0);
    output.texcoord4 = input.texcoord0.xy;
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);

    return output;
}

static const float4 fxo_table12_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT fxo_entry12(VS_OUTPUT input, uniform int BlendMode, uniform int BlockLayersCount)
{
    PS_OUTPUT output;
    float sum = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
    float sum1 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
    float sum2 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
    float sum3 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
    float sum4 = g_tileBorderSize.z * frac(sum2) + g_tileBorderSize.x;
    float sum5 = g_tileBorderSize.w * frac(sum3) + g_tileBorderSize.y;
    float sum6 = g_tileBorderSize.z * frac(sum) + g_tileBorderSize.x;
    float sum7 = g_tileBorderSize.w * frac(sum1) + g_tileBorderSize.y;
    float gradientX = ddx(sum);
    float gradientX1 = ddx(sum1);
    float gradientX2 = ddx(sum2);
    float gradientX3 = ddx(sum3);
    float gradientY = ddy(sum);
    float gradientY1 = ddy(sum1);
    float gradientY2 = ddy(sum2);
    float gradientY3 = ddy(sum3);
    float sum8 = g_tileBorderSize.z * frac(sum2 * 0.125) + g_tileBorderSize.x;
    float sum9 = g_tileBorderSize.w * frac(sum3 * 0.125) + g_tileBorderSize.y;
    float sum10 = g_tileBorderSize.z * frac(sum * 0.125) + g_tileBorderSize.x;
    float sum11 = g_tileBorderSize.w * frac(sum1 * 0.125) + g_tileBorderSize.y;
    float4 albedoHeightArraySample = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum6, sum7, g_blockDataPS[0].layerIndex.z), float2(gradientX, gradientX1),
        float2(gradientY, gradientY1));
    float4 albedoHeightArraySample1 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum4, sum5, g_blockDataPS[0].layerIndex.w), float2(gradientX2, gradientX3),
        float2(gradientY2, gradientY3));
    float sum12 = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
    float sum13 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
    float sum14 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
    float sum15 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
    float sum16 = g_tileBorderSize.z * frac(sum14) + g_tileBorderSize.x;
    float sum17 = g_tileBorderSize.w * frac(sum15) + g_tileBorderSize.y;
    float sum18 = g_tileBorderSize.z * frac(sum12) + g_tileBorderSize.x;
    float sum19 = g_tileBorderSize.w * frac(sum13) + g_tileBorderSize.y;
    float gradientX4 = ddx(sum12);
    float gradientX5 = ddx(sum13);
    float gradientX6 = ddx(sum14);
    float gradientX7 = ddx(sum15);
    float gradientY4 = ddy(sum12);
    float gradientY5 = ddy(sum13);
    float gradientY6 = ddy(sum14);
    float gradientY7 = ddy(sum15);
    float sum20 = g_tileBorderSize.z * frac(sum14 * 0.125) + g_tileBorderSize.x;
    float sum21 = g_tileBorderSize.w * frac(sum15 * 0.125) + g_tileBorderSize.y;
    float sum22 = g_tileBorderSize.z * frac(sum12 * 0.125) + g_tileBorderSize.x;
    float sum23 = g_tileBorderSize.w * frac(sum13 * 0.125) + g_tileBorderSize.y;
    float4 albedoHeightArraySample2 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum18, sum19, g_blockDataPS[0].layerIndex.x), float2(gradientX4, gradientX5),
        float2(gradientY4, gradientY5));
    float4 albedoHeightArraySample3 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
        float3(sum16, sum17, g_blockDataPS[0].layerIndex.y), float2(gradientX6, gradientX7),
        float2(gradientY6, gradientY7));
    float value = max(albedoHeightArraySample2.w, 0.003921569);
    float value1 = max(albedoHeightArraySample3.w, 0.003921569);
    float value2 = max(albedoHeightArraySample.w, 0.003921569);
    float value3 = max(albedoHeightArraySample1.w, 0.003921569);
    float2 product2 = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product3 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product2.yx, product3.yx), float4(1.0, 1.0, 1.0, 1.0));
    float dotProduct1 = dot(float4(albedoHeightArraySample2.w, albedoHeightArraySample3.w, albedoHeightArraySample.w,
        albedoHeightArraySample1.w), float4(product2.yx, product3.yx));
    float4 albedoHeightMacroArraySample = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum10, sum11, g_blockDataPS[0].layerIndex.z), float2(gradientX * 0.125, gradientX1 * 0.125),
        float2(gradientY * 0.125, gradientY1 * 0.125));
    float4 albedoHeightMacroArraySample1 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum8, sum9, g_blockDataPS[0].layerIndex.w), float2(gradientX2 * 0.125, gradientX3 * 0.125),
        float2(gradientY2 * 0.125, gradientY3 * 0.125));
    float4 albedoHeightMacroArraySample2 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum22, sum23, g_blockDataPS[0].layerIndex.x), float2(gradientX4 * 0.125, gradientX5 * 0.125),
        float2(gradientY4 * 0.125, gradientY5 * 0.125));
    float4 albedoHeightMacroArraySample3 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
        float3(sum20, sum21, g_blockDataPS[0].layerIndex.y), float2(gradientX6 * 0.125, gradientX7 * 0.125),
        float2(gradientY6 * 0.125, gradientY7 * 0.125));
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2, 0.0, 0.0));
    float value18 = g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w;
    float2 sum36 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value19 = sqrt(1.0 - min(dot(sum36.yx, sum36.yx), 1.0));
    float product26 = max(value19 - 0.99, 0.0) * 100.0;
    float2 sum37 = 1.0 - input.texcoord3.xy;
    float sum38 = 1.0 - sum37.y * sum37.x;
    float3 gradientX16 = ddx(input.texcoord0.xyz);
    float3 gradientY16 = ddy(input.texcoord0.xyz);
    float3 sum39 = gradientX16 * gradientY16.yzx - gradientX16.yzx * gradientY16;
    float3 sum40 = sum39 * gradientX16 - gradientX16.zxy * sum39.yzx;
    float3 sum41 = gradientY16 * sum39.zxy - gradientY16.yzx * sum39.yzx;
    float product27 = sum37.x * sum37.y;

    output.sv_target2.w = 1.0;

    float value12, value14, blended4, product22, value13, value15, value16, blended5, product12, product13, product23,
        product24, product25;
    float2 product, ratio2, product1, ratio3;
    float3 sum46, sum47, sum48, factor1;
    float4 albedoHeightMacroArraySample4, albedoHeightMacroArraySample5, albedoHeightMacroArraySample6,
        albedoHeightMacroArraySample7, albedoHeightArraySample4, albedoHeightArraySample5, albedoHeightArraySample6,
        albedoHeightArraySample7;

    if (BlockLayersCount == 2)
    {
        product = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        product1 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;
        dotProduct += dot(float4(product.yx, product1.yx), float4(1.0, 1.0, 1.0, 1.0));
        ratio2 = product / dotProduct;
        ratio3 = product1 / dotProduct;

        float sum24 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum25 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum26 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum27 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float value8 = frac(sum25 * 0.125);
        float value9 = frac(sum27 * 0.125);
        float sum28 = g_tileBorderSize.z * frac(sum26 * 0.125) + g_tileBorderSize.x;
        float sum29 = g_tileBorderSize.z * frac(sum24 * 0.125) + g_tileBorderSize.x;
        float gradientX8 = ddx(sum24);
        float gradientX9 = ddx(sum25);
        float gradientX10 = ddx(sum26);
        float gradientX11 = ddx(sum27);
        float gradientY8 = ddy(sum24);
        float gradientY9 = ddy(sum25);
        float gradientY10 = ddy(sum26);
        float gradientY11 = ddy(sum27);

        albedoHeightMacroArraySample4 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum29, g_tileBorderSize.w * value8 + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x),
            float2(gradientX8 * 0.125, gradientX9 * 0.125), float2(gradientY8 * 0.125, gradientY9 * 0.125));
        albedoHeightMacroArraySample5 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum28, g_tileBorderSize.w * value9 + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y),
            float2(gradientX10 * 0.125, gradientX11 * 0.125), float2(gradientY10 * 0.125, gradientY11 * 0.125));

        float sum30 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum31 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum32 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum33 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float value10 = frac(sum31 * 0.125);
        float value11 = frac(sum33 * 0.125);
        float sum34 = g_tileBorderSize.z * frac(sum32 * 0.125) + g_tileBorderSize.x;
        float sum35 = g_tileBorderSize.z * frac(sum30 * 0.125) + g_tileBorderSize.x;
        float gradientX12 = ddx(sum30);
        float gradientX13 = ddx(sum31);
        float gradientX14 = ddx(sum32);
        float gradientX15 = ddx(sum33);
        float gradientY12 = ddy(sum30);
        float gradientY13 = ddy(sum31);
        float gradientY14 = ddy(sum32);
        float gradientY15 = ddy(sum33);

        albedoHeightMacroArraySample6 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum35, g_tileBorderSize.w * value10 + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z),
            float2(gradientX12 * 0.125, gradientX13 * 0.125), float2(gradientY12 * 0.125, gradientY13 * 0.125));
        albedoHeightMacroArraySample7 = g_albedoHeightMacroArray.SampleGrad(SS_TILES_shared,
            float3(sum34, g_tileBorderSize.w * value11 + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w),
            float2(gradientX14 * 0.125, gradientX15 * 0.125), float2(gradientY14 * 0.125, gradientY15 * 0.125));
        albedoHeightArraySample4 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum24) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum25)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.x), float2(gradientX8, gradientX9),
            float2(gradientY8, gradientY9));
        value12 = max(albedoHeightArraySample4.w, 0.003921569);
        albedoHeightArraySample5 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum26) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum27)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.y), float2(gradientX10, gradientX11),
            float2(gradientY10, gradientY11));
        value13 = max(albedoHeightArraySample5.w, 0.003921569);
        value14 = max(ratio2.x * value13, ratio2.y * value12);
        albedoHeightArraySample6 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum30) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum31)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.z), float2(gradientX12, gradientX13),
            float2(gradientY12, gradientY13));
        value15 = max(albedoHeightArraySample6.w, 0.003921569);
        product12 = ratio3.y * value15;
        albedoHeightArraySample7 = g_albedoHeightArray.SampleGrad(SS_TILES_shared,
            float3(g_tileBorderSize.z * frac(sum32) + g_tileBorderSize.x, g_tileBorderSize.w * frac(sum33)
            + g_tileBorderSize.y, g_blockDataPS[1].layerIndex.w), float2(gradientX14, gradientX15),
            float2(gradientY14, gradientY15));
        value16 = max(albedoHeightArraySample7.w, 0.003921569);
        product13 = ratio3.x * value16;
        product22 = max(albedoHeightMacroArraySample4.w, 0.003921569) * ratio2.y;
        product23 = max(albedoHeightMacroArraySample5.w, 0.003921569) * ratio2.x;
        product24 = max(albedoHeightMacroArraySample6.w, 0.003921569) * ratio3.y;
        product25 = max(albedoHeightMacroArraySample7.w, 0.003921569) * ratio3.x;

        if (BlendMode == 0)
        {
            blended4 = lerp(albedoHeightArraySample4.w, albedoHeightMacroArraySample4.w, input.texcoord3.y);
            blended5 = lerp(albedoHeightArraySample5.w, albedoHeightMacroArraySample5.w, input.texcoord3.y);
            sum46 = g_blockDataPS[1].blendMacroInfluence[0].x
                * (saturate(albedoHeightMacroArraySample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product27)
                - albedoHeightMacroArraySample4.xyz * sum38) + sum38 * albedoHeightMacroArraySample4.xyz;
            sum47 = g_blockDataPS[1].blendMacroInfluence[1].x
                * (saturate(albedoHeightMacroArraySample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product27)
                - albedoHeightMacroArraySample5.xyz * sum38) + sum38 * albedoHeightMacroArraySample5.xyz;
            sum48 = g_blockDataPS[1].blendMacroInfluence[2].x
                * (saturate(albedoHeightMacroArraySample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product27)
                - albedoHeightMacroArraySample6.xyz * sum38) + sum38 * albedoHeightMacroArraySample6.xyz;
            factor1 = saturate(albedoHeightMacroArraySample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product27);
        }
    }

    float blended, sum49, blended1, blended2, blended3;
    float3 sum43, sum44, sum45, factor;

    if (BlendMode == 0)
    {
        blended = lerp(albedoHeightArraySample2.w, albedoHeightMacroArraySample2.w, input.texcoord3.y);
        blended1 = lerp(albedoHeightArraySample3.w, albedoHeightMacroArraySample3.w, input.texcoord3.y);
        blended2 = lerp(albedoHeightArraySample.w, albedoHeightMacroArraySample.w, input.texcoord3.y);
        blended3 = lerp(albedoHeightArraySample1.w, albedoHeightMacroArraySample1.w, input.texcoord3.y);
        sum43 = g_blockDataPS[0].blendMacroInfluence[0].x
            * (saturate(albedoHeightMacroArraySample2.xyz - g_blockDataPS[0].tileColor[0].xyz * product27)
            - albedoHeightMacroArraySample2.xyz * sum38) + sum38 * albedoHeightMacroArraySample2.xyz;
        sum44 = g_blockDataPS[0].blendMacroInfluence[1].x
            * (saturate(albedoHeightMacroArraySample3.xyz - g_blockDataPS[0].tileColor[1].xyz * product27)
            - albedoHeightMacroArraySample3.xyz * sum38) + sum38 * albedoHeightMacroArraySample3.xyz;
        sum45 = g_blockDataPS[0].blendMacroInfluence[2].x
            * (saturate(albedoHeightMacroArraySample.xyz - g_blockDataPS[0].tileColor[2].xyz * product27)
            - albedoHeightMacroArraySample.xyz * sum38) + sum38 * albedoHeightMacroArraySample.xyz;
        factor = saturate(albedoHeightMacroArraySample1.xyz - g_blockDataPS[0].tileColor[3].xyz * product27);
        sum49 = input.texcoord3.y + input.texcoord3.x;
    }

    float2 ratio = product2 / dotProduct;
    float2 ratio1 = product3 / dotProduct;
    float product4 = value * ratio.y;
    float product5 = value1 * ratio.x;
    float product6 = value2 * ratio1.y;
    float product7 = value3 * ratio1.x;
    float product8 = value * ratio.y;
    float value4;

    if (BlockLayersCount == 1)
    {
        value4 = product8;
    }
    else
    {
        value4 = product4;
    }

    float product9 = value1 * ratio.x;
    float value5;

    if (BlockLayersCount == 1)
    {
        value5 = product9;
    }
    else
    {
        value5 = product5;
    }

    float product10 = value2 * ratio1.y;
    float value6;

    if (BlockLayersCount == 1)
    {
        value6 = product10;
    }
    else
    {
        value6 = product6;
    }

    float product11 = value3 * ratio1.x;
    float value7;

    if (BlockLayersCount == 1)
    {
        value7 = product11;
    }
    else
    {
        value7 = product7;
        dotProduct1 += dot(float4(albedoHeightArraySample4.w, albedoHeightArraySample5.w, albedoHeightArraySample6.w,
            albedoHeightArraySample7.w), float4(product.yx, product1.yx));
    }

    float product18 = ratio.y * max(albedoHeightMacroArraySample2.w, 0.003921569);
    float product19 = ratio.x * max(albedoHeightMacroArraySample3.w, 0.003921569);
    float product20 = ratio1.y * max(albedoHeightMacroArraySample.w, 0.003921569);
    float product21 = ratio1.x * max(albedoHeightMacroArraySample1.w, 0.003921569);
    float dotProduct2 = dot(float4(product18, product19, product20, product21), float4(1.0, 1.0, 1.0, 1.0));
    float value17, product14, product16, product15, product17;

    if (BlockLayersCount == 2)
    {
        value17 = max(max(max(max(product11, product10), max(product9, product8)), 0.0),
            max(max(product13, product12), value14));
        product14 = ratio2.y * max(value12 * ratio2.y - value17 + 0.05, 0.0);
        product15 = ratio2.x * max(value13 * ratio2.x - value17 + 0.05, 0.0);
        product16 = ratio3.y * max(value15 * ratio3.y - value17 + 0.05, 0.0);
        product17 = ratio3.x * max(value16 * ratio3.x - value17 + 0.05, 0.0);
        dotProduct2 += dot(float4(product22, product23, product24, product25), float4(1.0, 1.0, 1.0, 1.0));
    }
    else
    {
        value17 = max(max(max(product7, product6), max(product5, product4)), 0.0);
    }

    float product28 = max(value4 + 0.05 - value17, 0.0) * ratio.y;
    float product29 = max(value5 + 0.05 - value17, 0.0) * ratio.x;
    float product30 = max(value6 + 0.05 - value17, 0.0) * ratio1.y;
    float product31 = max(value7 + 0.05 - value17, 0.0) * ratio1.x;
    float dotProduct3 = dot(float4(product28, product29, product30, product31), float4(1.0, 1.0, 1.0, 1.0));
    float3 sum76;

    if (BlendMode == 0)
    {
        float3 sum42 = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));

        if (BlockLayersCount == 2)
        {
            sum42 = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[1].xyz * ratio2.x
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + sum42)));
        }

        sum76 = globalAlbedoMapSample.xyz - sum42 * sum37.x;
    }

    float blended6, blended7, blended8, blended9;
    uint value26;

    if (BlockLayersCount == 2)
    {
        dotProduct3 += dot(float4(product14, product15, product16, product17), float4(1.0, 1.0, 1.0, 1.0));
        blended6 = lerp(product14 / dotProduct3, product22 / dotProduct2, input.texcoord3.y);
        blended7 = lerp(product15 / dotProduct3, product23 / dotProduct2, input.texcoord3.y);
        blended8 = lerp(product16 / dotProduct3, product24 / dotProduct2, input.texcoord3.y);
        blended9 = lerp(product17 / dotProduct3, product25 / dotProduct2, input.texcoord3.y);

        bool condition2 = blended8 < blended7;
        uint value24 = blended9 < blended7 ? 1u : 3u;
        uint value25 = blended9 < blended8 ? 2u : 3u;

        value26 = blended7 < blended6 ? (blended8 < blended6 ? (blended9 < blended6 ? 0u : 3u) : value25) : condition2
            ? value24 : value25;
    }

    float blended10 = lerp(product28 / dotProduct3, product18 / dotProduct2, input.texcoord3.y);
    float blended11 = lerp(product29 / dotProduct3, product19 / dotProduct2, input.texcoord3.y);
    float blended12 = lerp(product30 / dotProduct3, product20 / dotProduct2, input.texcoord3.y);
    float blended13 = lerp(product31 / dotProduct3, product21 / dotProduct2, input.texcoord3.y);
    bool condition = blended12 < blended11;
    uint value20 = blended13 < blended11 ? 1u : 3u;
    uint value21 = blended13 < blended12 ? 2u : 3u;
    uint value22 = blended11 < blended10 ? (blended12 < blended10 ? (blended13 < blended10 ? 0u : 3u) : value21)
        : condition ? value20 : value21;
    float dotProduct4 = dot(float4(blended10, blended11, blended12, blended13), fxo_table12_0[value22]);
    bool condition1 = 0.0 < dotProduct4;
    uint value23 = condition1 ? value22 : 0u;
    float3 sum73 = albedoHeightArraySample1.xyz * blended13
        + (albedoHeightArraySample.xyz * blended12
        + (albedoHeightArraySample2.xyz * blended10 + albedoHeightArraySample3.xyz * blended11));
    bool condition3, condition5, condition6;
    bool2 condition4;
    float sum50, sum54, sum58, sum62, product32, sum52, sum51, sum60, sum59, product34, product33, sum53, sum61,
        product35, sum56, sum55, sum64, sum63, sum57, sum65;
    uint value27, value32, value33;

    if (BlockLayersCount == 2)
    {
        condition3 = (condition1 ? dotProduct4 : 0.0) < dot(float4(blended6, blended7, blended8, blended9),
            fxo_table12_0[value26]);
        value27 = condition3 ? value26 : value23;

        uint value28 = condition3 ? 30u : 0u;
        uint value29 = value28 + 1u;

        sum50 = dot(g_blockDataPS[0].layerUProjection[value28].xyz, input.texcoord0.xyz) + 0.5;
        sum51 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value28].xyz, input.texcoord0.xyz) * 1.0;
        sum52 = dot(g_blockDataPS[0].layerUProjection[value29].xyz, input.texcoord0.xyz) + 0.5;
        sum53 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value29].xyz, input.texcoord0.xyz) * 1.0;
        sum54 = g_tileBorderSize.z * frac(sum50) + g_tileBorderSize.x;
        sum55 = g_tileBorderSize.w * frac(sum51) + g_tileBorderSize.y;
        sum56 = g_tileBorderSize.z * frac(sum52) + g_tileBorderSize.x;
        sum57 = g_tileBorderSize.w * frac(sum53) + g_tileBorderSize.y;

        uint value30 = value28 + 2u;
        uint value31 = value28 + 3u;

        sum58 = dot(g_blockDataPS[0].layerUProjection[value30].xyz, input.texcoord0.xyz) + 0.5;
        sum59 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value30].xyz, input.texcoord0.xyz) * 1.0;
        sum60 = dot(g_blockDataPS[0].layerUProjection[value31].xyz, input.texcoord0.xyz) + 0.5;
        sum61 = 0.5 - dot(g_blockDataPS[0].layerVProjection[value31].xyz, input.texcoord0.xyz) * 1.0;
        condition4 = value27 == uint2(1u, 2u);
        condition5 = value27 != 0u;
        sum62 = g_tileBorderSize.z * frac(sum50 * 0.125) + g_tileBorderSize.x;
        sum63 = g_tileBorderSize.w * frac(sum51 * 0.125) + g_tileBorderSize.y;
        sum64 = g_tileBorderSize.z * frac(sum52 * 0.125) + g_tileBorderSize.x;
        sum65 = g_tileBorderSize.w * frac(sum53 * 0.125) + g_tileBorderSize.y;
        product32 = sum58 * 0.125;
        product33 = sum59 * 0.125;
        product34 = sum60 * 0.125;
        product35 = sum61 * 0.125;
        value32 = value28 / 30u;
        value33 = value27 + value28;
        sum73 = albedoHeightArraySample7.xyz * blended9
            + (albedoHeightArraySample6.xyz * blended8
            + (albedoHeightArraySample5.xyz * blended7 + (albedoHeightArraySample4.xyz * blended6 + sum73)));

        if (BlendMode == 1)
        {
            value23 = value27 + (condition3 ? 4u : 0u);
            condition6 = value23 == 6u;
        }
    }

    bool condition8, condition9, condition7;
    float albedoHeightArrayW, value34;
    float3 sum74;

    if (BlendMode == 1 || BlockLayersCount == 1)
    {
        condition8 = value23 == 2u;

        if (BlendMode == 1)
        {
            if (BlockLayersCount == 1)
            {
                albedoHeightArrayW = albedoHeightArraySample1.w;
            }
            else
            {
                albedoHeightArrayW = value23 == 3u ? albedoHeightArraySample1.w : value23 == 4u
                    ? albedoHeightArraySample4.w : value23 == 5u ? albedoHeightArraySample5.w : condition6
                    ? albedoHeightArraySample6.w : albedoHeightArraySample7.w;
            }

            sum74 = albedoHeightMacroArraySample1.xyz * blended13
                + (albedoHeightMacroArraySample.xyz * blended12
                + (albedoHeightMacroArraySample2.xyz * blended10 + blended11 * albedoHeightMacroArraySample3.xyz));
        }

        condition7 = value23 == 1u;

        if (BlockLayersCount == 1)
        {
            condition9 = value23 != 0u;
            value34 = condition9 ? (condition7 ? sum16 : condition8 ? sum6 : sum4) : sum18;
        }
    }

    float value35;

    if (BlockLayersCount == 2)
    {
        value34 = condition5 ? (condition4.x ? sum56 : condition4.y ? g_tileBorderSize.z * frac(sum58)
            + g_tileBorderSize.x : g_tileBorderSize.z * frac(sum60) + g_tileBorderSize.x) : sum54;
    }
    else
    {
        value35 = condition9 ? (condition7 ? sum17 : condition8 ? sum7 : sum5) : sum19;
    }

    float value36;

    if (BlockLayersCount == 2)
    {
        value35 = condition5 ? (condition4.x ? sum57 : condition4.y ? g_tileBorderSize.w * frac(sum59)
            + g_tileBorderSize.y : g_tileBorderSize.w * frac(sum61) + g_tileBorderSize.y) : sum55;
    }
    else
    {
        value36 = condition9 ? (condition7 ? gradientX6 : condition8 ? gradientX : gradientX2) : gradientX4;
    }

    float value37;

    if (BlockLayersCount == 2)
    {
        value36 = condition5 ? (condition4.x ? ddx(sum52) : condition4.y ? ddx(sum58) : ddx(sum60)) : ddx(sum50);
    }
    else
    {
        value37 = condition9 ? (condition7 ? gradientX7 : condition8 ? gradientX1 : gradientX3) : gradientX5;
    }

    float value38;

    if (BlockLayersCount == 2)
    {
        value37 = condition5 ? (condition4.x ? ddx(sum53) : condition4.y ? ddx(sum59) : ddx(sum61)) : ddx(sum51);
    }
    else
    {
        value38 = condition9 ? (condition7 ? gradientY6 : condition8 ? gradientY : gradientY2) : gradientY4;
    }

    float value39;

    if (BlockLayersCount == 2)
    {
        value38 = condition5 ? (condition4.x ? ddy(sum52) : condition4.y ? ddy(sum58) : ddy(sum60)) : ddy(sum50);
    }
    else
    {
        value39 = condition9 ? (condition7 ? gradientY7 : condition8 ? gradientY1 : gradientY3) : gradientY5;
    }

    float value40;

    if (BlockLayersCount == 2)
    {
        value39 = condition5 ? (condition4.x ? ddy(sum53) : condition4.y ? ddy(sum59) : ddy(sum61)) : ddy(sum51);
    }
    else
    {
        value40 = condition9 ? (condition7 ? g_blockDataPS[0].layerIndex.y : condition8 ? g_blockDataPS[0].layerIndex.z
            : g_blockDataPS[0].layerIndex.w) : g_blockDataPS[0].layerIndex.x;
    }

    if (BlockLayersCount == 2)
    {
        value40 = condition5 ? (condition4.x ? g_blockDataPS[value32].layerIndex.y : condition4.y
            ? g_blockDataPS[value32].layerIndex.z : g_blockDataPS[value32].layerIndex.w)
            : g_blockDataPS[value32].layerIndex.x;
    }

    float4 normalGlossArraySample = g_normalGlossArray.SampleGrad(SS_TILES_shared, float3(value34, value35, value40),
        float2(value36, value37), float2(value38, value39));
    float product36 = value36 * 0.125;
    float product37 = value37 * 0.125;
    float product38 = value38 * 0.125;
    float value41;

    if (BlockLayersCount == 1)
    {
        value41 = product38;
    }
    else
    {
        value41 = product36;
    }

    float value42;

    if (BlockLayersCount == 1)
    {
        value42 = product36;
    }
    else
    {
        value42 = product38;
    }

    float product39 = value39 * 0.125;
    float value43;

    if (BlockLayersCount == 1)
    {
        value43 = product39;
    }
    else
    {
        value43 = product37;
    }

    float value44;

    if (BlockLayersCount == 1)
    {
        value44 = product37;
    }
    else
    {
        value44 = product39;
    }

    float value45;

    if (BlockLayersCount == 1)
    {
        value45 = condition9 ? (condition7 ? sum20 : condition8 ? sum10 : sum8) : sum22;
    }
    else
    {
        value45 = condition5 ? (condition4.x ? sum64 : condition4.y ? g_tileBorderSize.z * frac(product32)
            + g_tileBorderSize.x : g_tileBorderSize.z * frac(product34) + g_tileBorderSize.x) : sum62;
    }

    float value46;

    if (BlockLayersCount == 1)
    {
        value46 = condition9 ? (condition7 ? sum21 : condition8 ? sum11 : sum9) : sum23;
    }
    else
    {
        value46 = condition5 ? (condition4.x ? sum65 : condition4.y ? g_tileBorderSize.w * frac(product33)
            + g_tileBorderSize.y : g_tileBorderSize.w * frac(product35) + g_tileBorderSize.y) : sum63;
    }

    float4 normalGlossMacroArraySample = g_normalGlossMacroArray.SampleGrad(SS_TILES_shared,
        float3(value45, value46, value40), float2(product36, product37), float2(product38, product39));
    float value48;

    if (BlockLayersCount == 1)
    {
        value48 = g_blockDataPS[0].blendMacroInfluence[value23].z;
    }
    else
    {
        value48 = g_blockDataPS[0].blendMacroInfluence[value33].z;
    }

    float2 sum66 = normalGlossArraySample.yw * 2.0 - 1.0;
    float2 blended15 = lerp(sum66, 0.0, input.texcoord3.y);
    float blended16 = lerp(sqrt(1.0 - min(dot(sum66.yx, sum66.yx), 1.0)), 1.0, input.texcoord3.y);
    float2 sum67 = normalGlossMacroArraySample.yw * 2.0 - 1.0;
    float2 sum68 = normalGlossMacroArraySample.yw * 2.0;
    float value49 = sqrt(1.0 - min(dot(sum67.yx, sum67.yx), 1.0));
    float value50;

    if (BlockLayersCount == 1)
    {
        value50 = g_blockDataPS[0].blendMacroInfluence[value23].y;
    }
    else
    {
        value50 = g_blockDataPS[0].blendMacroInfluence[value33].y;
    }

    float blended17 = lerp(min(1.0, value50), 1.0, sum38);
    float3 direction = normalize(float3(blended15.yx + (blended17 * (sum68.yx - 1.0) + 0.0), blended16
        * (blended17 * (value49 - 1.0) + 1.0)));
    float sum69 = value42 * g_screen.x + value41 * g_screen.x;
    float sum70 = value44 * g_screen.y + value43 * g_screen.y;
    bool condition10 = 50000.0 < dot(float2(sum69, sum70), float2(sum69, sum70));
    float3 direction1 = normalize(product36 * sum41.yzx + sum40.zxy * product38);
    float3 direction2 = normalize(-(product37 * sum41.yzx + sum40.zxy * product39));
    float2 sum71 = (condition10 ? sum36
        : float2(dot(direction, float3(direction1.z, direction2.z, sum36.x)),
        dot(direction.zxy, float3(sum36.y, direction1.x, direction2.x)))) * 0.5 + 0.5;
    float value47, sum75;
    float3 sum72, value52;

    if (BlendMode == 0)
    {
        if (BlockLayersCount == 1)
        {
            value47 = g_blockDataPS[0].tileColor[value23].w;
        }
        else
        {
            value47 = g_blockDataPS[0].tileColor[value33].w;
        }

        sum72 = (g_blockDataPS[0].blendMacroInfluence[3].x * (factor - albedoHeightMacroArraySample1.xyz * sum38)
            + sum38 * albedoHeightMacroArraySample1.xyz) * blended13
            + (sum45 * blended12 + (sum43 * blended10 + blended11 * sum44));

        bool condition11;
        float value51;

        if (BlockLayersCount == 2)
        {
            sum72 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor1 - albedoHeightMacroArraySample7.xyz * sum38)
                + sum38 * albedoHeightMacroArraySample7.xyz) * blended9
                + (sum48 * blended8 + (sum47 * blended7 + (sum46 * blended6 + sum72)));
            condition11 = (condition3 ? 1 : false && condition1 ? -1 : 0) == 0;
        }
        else
        {
            value51 = dot(float4(blended, blended1, blended2, blended3), fxo_table12_0[value23]);
        }

        if (BlockLayersCount == 2)
        {
            value51 = dot(float4(condition11 ? blended : blended4, condition11 ? blended1 : blended5, condition11
                ? blended2 : lerp(albedoHeightArraySample6.w, albedoHeightMacroArraySample6.w, input.texcoord3.y),
                condition11 ? blended3 : lerp(albedoHeightArraySample7.w, albedoHeightMacroArraySample7.w,
                input.texcoord3.y)), fxo_table12_0[value27]);
        }

        sum75 = g_blendGlobalThreshold - value51;
    }
    else
    {
        float product40 = saturate((value23 == 0u ? albedoHeightArraySample2.w : condition7
            ? albedoHeightArraySample3.w : condition8 ? albedoHeightArraySample.w : albedoHeightArrayW) * 3.0)
            * product27;

        if (BlockLayersCount == 1)
        {
            value52 = lerp(sum74, sum73, product40);
        }
        else
        {
            value52 = lerp(albedoHeightMacroArraySample7.xyz * blended9
                + (albedoHeightMacroArraySample6.xyz * blended8
                + (albedoHeightMacroArraySample5.xyz * blended7
                + (albedoHeightMacroArraySample4.xyz * blended6 + sum74))), sum73, product40);
        }
    }

    float value53;

    if (BlendMode == 0)
    {
        value53 = saturate((normalGlossMacroArraySample.x - value47) * value48 + normalGlossArraySample.x);
    }
    else
    {
        value53 = max(normalGlossMacroArraySample.x * value48, normalGlossArraySample.x);
    }

    float2 blended14 = lerp(float2(value53, min(normalGlossMacroArraySample.z, normalGlossArraySample.z)),
        normalGlossMacroArraySample.xz, input.texcoord3.y);

    output.sv_target1 = float4(sum71.y,
        (condition10 ? value19 : dot(direction.xzy, float3(direction1.y, value19, direction2.y))) * 0.5 + 0.5, sum71.x,
        1.0 - blended14.y);
    output.sv_target0 = float4(saturate(blended14.y * 3.0 - 2.0) * 0.23137255, blended14.x,
        saturate(value18 - dotProduct1 * 0.4) * max(product26, 0.6), 0.06666667);

    if (BlendMode == 0)
    {
        output.sv_target2.xyz = sum73 * product27
            + (sum76 * saturate(saturate(sum75 / g_blendGlobalThreshold) + sum49) + sum37.x * sum72);
    }
    else
    {
        output.sv_target2.xyz = lerp(value52, globalAlbedoMapSample.xyz, input.texcoord3.x);
    }

    return output;
}

VS_OUTPUT fxo_entry13(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum1 = value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
    float sum2 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum;
    float sum3 = (value + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum1;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum4 = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum4.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum5 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float sum6 = min(sum2, sum2 * sum5.x) + sum;
    float sum7 = min(sum3, sum3 * sum5.y) + sum1;
    float value2 = frac(sum6);
    float value3 = frac(sum7);
    int value4 = int(sum6);
    int value5 = int(sum7);
    int value6 = value4 + 1;
    int value7 = value5 + 1;
    int value8 = 0 + 0;
    float blended = lerp(g_atlasTilesHM.Load(int3(value4 + 0, value7, value8)).x,
        g_atlasTilesHM.Load(int3(value6, value7, value8)).x, value2);
    float3 product1 = lerp(lerp(g_atlasTilesHM.Load(int3(value4, value5, 0)).x,
        g_atlasTilesHM.Load(int3(value6, value5 + 0, value8)).x, value2), blended, value3)
        * g_blockDataVS.worldMatrix[1].xyz;
    float sum9 = product1.y + sum4.y;
    float2 sum8 = product1.xz + (factor * product.zw * g_blockResolution + sum4.xz);
    float4 transformed = mul(float4(float3(sum8.x, sum9, sum8.y), 1.0), g_jitteredViewProjMat);
    float2 sum10 = sum8 - g_lodCameraPos.xz;
    float vectorLength = length(float3(sum10.x, sum9 - g_lodCameraPos.y, sum10.y));

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum8.x, sum9, sum8.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * sum5.xyxy + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = (sum8 * g_terrainDataVS.terrainBoundsSlopeOffset.xy
        + g_terrainDataVS.terrainBoundsSlopeOffset.zw) * float2(1.0, -1.0) + float2(0.0, 1.0);
    output.texcoord4 = sum5;
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);

    return output;
}

technique DetailLod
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
        PixelShader = compile ps_4_0 fxo_entry1(g_blendMode, g_blockLayersCount);
    }
}

technique DetailLodGridOnly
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
        PixelShader = compile ps_4_0 fxo_entry1(g_blendMode, g_blockLayersCount);
    }
}

technique DetailLodTessellation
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4(g_blendMode, g_blockLayersCount);
        HullShader = compile hs_5_0 fxo_entry6();
        DomainShader = compile ds_5_0 fxo_entry5(g_blockLayersCount);
    }
}

technique GenGlobalAlbedoMap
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
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8(g_blockLayersCount);
    }
}

technique GenGlobalAlbedoMapGridOnly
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
        PixelShader = compile ps_4_0 fxo_entry8(g_blockLayersCount);
    }
}

technique GlobalLod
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
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry10(g_blendMode);
    }
}

technique GlobalLodGridOnly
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
        PixelShader = compile ps_4_0 fxo_entry10(g_blendMode);
    }
}

technique MacroLod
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
        PixelShader = compile ps_4_0 fxo_entry12(g_blendMode, g_blockLayersCount);
    }
}

technique MacroLodGridOnly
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
        PixelShader = compile ps_4_0 fxo_entry12(g_blendMode, g_blockLayersCount);
    }
}

