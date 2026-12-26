// Decompiled by fxopack.

struct fxo_tess_input_11 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_output_11 { float2 field0 : TEXCOORD0; float3 field1 : TEXCOORD1; float4 field2 : TEXCCORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_patch_11 { float SV_InsideTessFactor[1] : SV_InsideTessFactor; float SV_TessFactor[3] : SV_TessFactor; };
struct fxo_tess_input_12 { float2 field0 : TEXCOORD0; float3 field1 : TEXCOORD1; float4 field2 : TEXCCORD1; float3 field3 : TEXCOORD2; };
struct fxo_tess_output_12 { float4 field0 : SV_Position0; float4 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; float4 field4 : TEXCOORD3; float2 field5 : TEXCOORD4; };
struct fxo_tess_patch_12 { float SV_TessFactor[3] : SV_TessFactor; float SV_InsideTessFactor[1] : SV_InsideTessFactor; };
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

struct TerrainDataPS
{
    float4 atlasParams;
    float4 atlasBorderSize;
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
    float4 tileOffset01;
    float4 tileOffset23;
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

struct TileAtlasLayout
{
    float4 borderSize;
    float4 tileScale;
    float4 tileOffset[8];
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

ubuffer VTConstants
{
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
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
bool g_hasHoles;
float3 g_cameraTarget;
float g_terrainScale;
TerrainDataVS g_terrainDataVS;
TerrainDataPS g_terrainDataPS;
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
TileAtlasLayout g_outlandTileLayout;
float g_blendMacroInfluence = 1.0;
float g_blendGlobalThreshold = 0.5;
bool g_enableLocalAdaptiveDetalization;
float4 g_hizTextureDRRParams;
float4 g_hizParams;
float g_generateTiling;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_atlasAnisotropy = 8 : [1, 2, 4, 8];
selection int g_blockLayersCount = 1 : [1, 2];
selection bool g_bakeShadow = false : [true, false];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection int g_blendMode = 0 : [0, 1];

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
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
Texture2D g_normalMap;
Texture2D g_holesMap;
Texture2D g_blendMap0;
Texture2D g_blendMap1;
Texture2D g_blendMap2;
Texture2D g_blendMap3;
Texture2D g_globalAlbedoMap;
Texture2D g_globalOverlayMap;
Texture2D g_albedoHeightAtlas;
Texture2D g_normalGlossAtlas;
Texture2D g_albedoHeightMacroAtlas;
Texture2D g_normalGlossMacroAtlas;
Texture2D g_shadowMap;
Texture2D g_cascadeHM0;
Texture2D g_cascadeHM1;
Texture2D g_cascadeNM0;
Texture2D g_cascadeNM1;
Texture2D g_cascadeTM0;
Texture2D g_cascadeTM1;
Texture2D g_outlandTileAtlas;
Texture2D g_hizTexture;

SamplerState SS_TILES_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_atlasAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
};
sampler g_albedoHeightAtlasSampler = sampler_state
{
    Texture = g_albedoHeightAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_atlasAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_albedoHeightAtlasSamplerBilinearSampler = sampler_state
{
    Texture = g_albedoHeightAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_albedoHeightMacroAtlasSampler = sampler_state
{
    Texture = g_albedoHeightMacroAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_atlasAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_albedoHeightMacroAtlasSamplerBilinearSampler = sampler_state
{
    Texture = g_albedoHeightMacroAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler atlasTilesHMSampler = sampler_state
{
    Texture = g_atlasTilesHM;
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

sampler g_shadowMapSampler = sampler_state
{
    Texture = g_shadowMap;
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
fxo_tess_patch_11 fxo_hull_patch_11(InputPatch<fxo_tess_input_11, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    fxo_tess_patch_11 patchResult;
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

    uint4 fxo_ssa_104_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_113 = (asfloat(uint4(fxo_ssa_104_0.x, fxo_ssa_104_0.x, fxo_ssa_104_0.x, fxo_ssa_104_0.x)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_113_0 = asuint((fxo_precise_113));
    uint fxo_expr_0 = asuint(fxo_ssa_113_0).x;
    precise float4 fxo_precise_121 = (asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_121_0 = asuint((fxo_precise_121));
    uint fxo_expr_1 = asuint(fxo_ssa_121_0).x;
    uint4 fxo_ssa_136_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_145 = (asfloat(uint4(fxo_ssa_136_0.y, fxo_ssa_136_0.y, fxo_ssa_136_0.y, fxo_ssa_136_0.y)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_145_0 = asuint((fxo_precise_145));
    uint fxo_expr_2 = asuint(fxo_ssa_145_0).y;
    precise float4 fxo_precise_153 = (asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_153_0 = asuint((fxo_precise_153));
    uint fxo_expr_3 = asuint(fxo_ssa_153_0).y;
    uint4 fxo_expr_4 = uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1);
    bool4 fxo_expr_5 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_168_0 = ((uint4(asuint(fxo_expr_6).x, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3)))) ? 0xffffffffu : 0u)).y, asuint(fxo_expr_6).x, asuint(fxo_expr_6).x) & uint4(1u, 1u, 0u, 0u)));
    uint4 fxo_ssa_185_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_194 = (asfloat(uint4(fxo_ssa_185_0.y, fxo_ssa_185_0.y, fxo_ssa_185_0.y, fxo_ssa_185_0.y)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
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
    bool4 fxo_expr_26 = (asfloat(fxo_expr_25) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_27 = asfloat((fxo_expr_26) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_243_0 = ((uint4)(~asuint(uint4(asuint(fxo_expr_27).x, asuint(fxo_expr_27).x, asuint(fxo_expr_27).x, asuint(fxo_expr_27).x))));
    uint4 fxo_ssa_248_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_257 = (asfloat(uint4(fxo_ssa_248_0.z, fxo_ssa_248_0.z, fxo_ssa_248_0.z, fxo_ssa_248_0.z)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_257_0 = asuint((fxo_precise_257));
    precise float4 fxo_precise_265 = (asfloat(uint4(asuint(fxo_ssa_257_0).z, asuint(fxo_ssa_257_0).z, asuint(fxo_ssa_257_0).z, asuint(fxo_ssa_257_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_265_0 = asuint((fxo_precise_265));
    uint4 fxo_ssa_280_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_289 = (asfloat(uint4(fxo_ssa_280_0.w, fxo_ssa_280_0.w, fxo_ssa_280_0.w, fxo_ssa_280_0.w)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_289_0 = asuint((fxo_precise_289));
    precise float4 fxo_precise_297 = (asfloat(uint4(asuint(fxo_ssa_289_0).w, asuint(fxo_ssa_289_0).w, asuint(fxo_ssa_289_0).w, asuint(fxo_ssa_289_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_297_0 = asuint((fxo_precise_297));
    uint4 fxo_expr_28 = asuint(fxo_ssa_265_0);
    uint4 fxo_expr_29 = uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z);
    bool4 fxo_expr_30 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_312_0 = ((uint4(asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_297_0).w, asuint(fxo_ssa_297_0).w, asuint(fxo_ssa_297_0).w, asuint(fxo_ssa_297_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 0u, 1u, 1u)));
    uint4 fxo_ssa_329_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_338 = (asfloat(uint4(fxo_ssa_329_0.w, fxo_ssa_329_0.w, fxo_ssa_329_0.w, fxo_ssa_329_0.w)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_338_0 = asuint((fxo_precise_338));
    precise float4 fxo_precise_346 = (asfloat(uint4(asuint(fxo_ssa_338_0).w, asuint(fxo_ssa_338_0).w, asuint(fxo_ssa_338_0).w, asuint(fxo_ssa_338_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_346_0 = asuint((fxo_precise_346));
    uint4 fxo_expr_32 = asuint(fxo_ssa_346_0);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
    bool4 fxo_expr_34 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_33));
    float4 fxo_expr_35 = asfloat((fxo_expr_34) ? 0xffffffffu : 0u);
    uint4 fxo_expr_36 = asuint(fxo_expr_35);
    uint4 fxo_expr_37 = uint4(fxo_expr_36.w, fxo_expr_36.w, fxo_expr_36.w, fxo_expr_36.w);
    uint4 fxo_expr_38 = (fxo_expr_37 & (1u).xxxx);
    uint fxo_expr_39 = fxo_ssa_312_0.w;
    uint4 fxo_expr_40 = uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39);
    uint fxo_expr_41 = fxo_ssa_312_0.z;
    uint4 fxo_expr_42 = uint4(fxo_expr_41, fxo_expr_41, fxo_expr_41, fxo_expr_41);
    uint4 fxo_expr_43 = (fxo_expr_40 + fxo_expr_42);
    uint4 fxo_expr_44 = uint4(fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w);
    int4 fxo_expr_45 = asint(fxo_expr_43);
    uint4 fxo_expr_46 = uint4(fxo_expr_45.z, fxo_expr_45.z, fxo_expr_45.z, fxo_expr_45.z);
    uint4 fxo_expr_47 = (fxo_expr_44 + fxo_expr_46);
    uint4 fxo_ssa_375_0 = asuint((float4(asint(uint4(asint(fxo_expr_47).z, asint(fxo_expr_47).z, asint(fxo_expr_47).z, asint(fxo_expr_47).z)))));
    uint fxo_expr_48 = fxo_ssa_375_0.z;
    uint4 fxo_expr_49 = uint4(fxo_expr_48, fxo_expr_48, fxo_expr_48, fxo_expr_48);
    bool4 fxo_expr_50 = (asfloat(fxo_expr_49) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_51 = asfloat((fxo_expr_50) ? 0xffffffffu : 0u);
    uint fxo_expr_52 = fxo_ssa_231_0.x;
    uint4 fxo_expr_53 = uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52);
    bool4 fxo_expr_54 = (asfloat(fxo_expr_53) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_55 = asfloat((fxo_expr_54) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_387_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_51).z, asuint(fxo_expr_51).z, asuint(fxo_expr_51).z, asuint(fxo_expr_51).z)) | asuint(uint4(asuint(fxo_expr_55).x, asuint(fxo_expr_55).x, asuint(fxo_expr_55).x, asuint(fxo_expr_55).x)))));
    uint fxo_expr_56 = fxo_ssa_231_0.x;
    uint4 fxo_expr_57 = uint4(fxo_expr_56, fxo_expr_56, fxo_expr_56, fxo_expr_56);
    bool4 fxo_expr_58 = (asfloat(fxo_expr_57) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_59 = asfloat((fxo_expr_58) ? 0xffffffffu : 0u);
    uint fxo_expr_60 = fxo_ssa_387_0.z;
    uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
    uint fxo_expr_62 = fxo_ssa_243_0.y;
    uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
    uint4 fxo_expr_64 = (fxo_expr_61 & fxo_expr_63);
    uint4 fxo_ssa_401_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_59).x, asuint(fxo_expr_59).x, asuint(fxo_expr_59).x, asuint(fxo_expr_59).x)) | asuint(uint4(fxo_expr_64.y, fxo_expr_64.y, fxo_expr_64.y, fxo_expr_64.y)))));
    uint4 fxo_ssa_408_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_417 = (asfloat(uint4(fxo_ssa_408_0.y, fxo_ssa_408_0.y, fxo_ssa_408_0.y, fxo_ssa_408_0.y)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_417_0 = asuint((fxo_precise_417));
    precise float4 fxo_precise_425 = (asfloat(uint4(asuint(fxo_ssa_417_0).y, asuint(fxo_ssa_417_0).y, asuint(fxo_ssa_417_0).y, asuint(fxo_ssa_417_0).y)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_425_0 = asuint((fxo_precise_425));
    uint4 fxo_ssa_440_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_449 = (asfloat(uint4(fxo_ssa_440_0.z, fxo_ssa_440_0.z, fxo_ssa_440_0.z, fxo_ssa_440_0.z)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_449_0 = asuint((fxo_precise_449));
    precise float4 fxo_precise_457 = (asfloat(uint4(asuint(fxo_ssa_449_0).z, asuint(fxo_ssa_449_0).z, asuint(fxo_ssa_449_0).z, asuint(fxo_ssa_449_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_457_0 = asuint((fxo_precise_457));
    uint4 fxo_expr_65 = asuint(fxo_ssa_425_0);
    uint4 fxo_expr_66 = uint4(fxo_expr_65.y, fxo_expr_65.y, fxo_expr_65.y, fxo_expr_65.y);
    bool4 fxo_expr_67 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_66));
    float4 fxo_expr_68 = asfloat((fxo_expr_67) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_472_0 = ((uint4(asuint(fxo_expr_68).y, asuint(fxo_expr_68).y, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_457_0).z, asuint(fxo_ssa_457_0).z, asuint(fxo_ssa_457_0).z, asuint(fxo_ssa_457_0).z)))) ? 0xffffffffu : 0u)).z, asuint(fxo_expr_68).y) & uint4(0u, 1u, 1u, 0u)));
    uint4 fxo_ssa_489_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_498 = (asfloat(uint4(fxo_ssa_489_0.z, fxo_ssa_489_0.z, fxo_ssa_489_0.z, fxo_ssa_489_0.z)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_498_0 = asuint((fxo_precise_498));
    precise float4 fxo_precise_506 = (asfloat(uint4(asuint(fxo_ssa_498_0).z, asuint(fxo_ssa_498_0).z, asuint(fxo_ssa_498_0).z, asuint(fxo_ssa_498_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_506_0 = asuint((fxo_precise_506));
    uint4 fxo_expr_69 = asuint(fxo_ssa_506_0);
    uint4 fxo_expr_70 = uint4(fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z);
    bool4 fxo_expr_71 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_70));
    float4 fxo_expr_72 = asfloat((fxo_expr_71) ? 0xffffffffu : 0u);
    uint4 fxo_expr_73 = asuint(fxo_expr_72);
    uint4 fxo_expr_74 = uint4(fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z);
    uint4 fxo_expr_75 = (fxo_expr_74 & (1u).xxxx);
    uint fxo_expr_76 = fxo_ssa_472_0.z;
    uint4 fxo_expr_77 = uint4(fxo_expr_76, fxo_expr_76, fxo_expr_76, fxo_expr_76);
    uint fxo_expr_78 = fxo_ssa_472_0.y;
    uint4 fxo_expr_79 = uint4(fxo_expr_78, fxo_expr_78, fxo_expr_78, fxo_expr_78);
    uint4 fxo_expr_80 = (fxo_expr_77 + fxo_expr_79);
    uint4 fxo_expr_81 = uint4(fxo_expr_75.z, fxo_expr_75.z, fxo_expr_75.z, fxo_expr_75.z);
    int4 fxo_expr_82 = asint(fxo_expr_80);
    uint4 fxo_expr_83 = uint4(fxo_expr_82.y, fxo_expr_82.y, fxo_expr_82.y, fxo_expr_82.y);
    uint4 fxo_expr_84 = (fxo_expr_81 + fxo_expr_83);
    uint4 fxo_ssa_535_0 = asuint((float4(asint(uint4(asint(fxo_expr_84).y, asint(fxo_expr_84).y, asint(fxo_expr_84).y, asint(fxo_expr_84).y)))));
    uint fxo_expr_85 = fxo_ssa_535_0.y;
    uint4 fxo_expr_86 = uint4(fxo_expr_85, fxo_expr_85, fxo_expr_85, fxo_expr_85);
    bool4 fxo_expr_87 = (asfloat(fxo_expr_86) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_88 = asfloat((fxo_expr_87) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_547_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_88).y, asuint(fxo_expr_88).y, asuint(fxo_expr_88).y, asuint(fxo_expr_88).y)) | asuint(uint4(fxo_ssa_401_0.x, fxo_ssa_401_0.x, fxo_ssa_401_0.x, fxo_ssa_401_0.x)))));
    uint4 fxo_ssa_554_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_563 = (asfloat(uint4(fxo_ssa_554_0.y, fxo_ssa_554_0.y, fxo_ssa_554_0.y, fxo_ssa_554_0.y)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_563_0 = asuint((fxo_precise_563));
    precise float4 fxo_precise_571 = (asfloat(uint4(asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).y, asuint(fxo_ssa_563_0).y)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_571_0 = asuint((fxo_precise_571));
    uint4 fxo_ssa_586_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_595 = (asfloat(uint4(fxo_ssa_586_0.z, fxo_ssa_586_0.z, fxo_ssa_586_0.z, fxo_ssa_586_0.z)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_595_0 = asuint((fxo_precise_595));
    precise float4 fxo_precise_603 = (asfloat(uint4(asuint(fxo_ssa_595_0).z, asuint(fxo_ssa_595_0).z, asuint(fxo_ssa_595_0).z, asuint(fxo_ssa_595_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_603_0 = asuint((fxo_precise_603));
    uint4 fxo_expr_89 = asuint(fxo_ssa_571_0);
    uint4 fxo_expr_90 = uint4(fxo_expr_89.y, fxo_expr_89.y, fxo_expr_89.y, fxo_expr_89.y);
    bool4 fxo_expr_91 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_90));
    float4 fxo_expr_92 = asfloat((fxo_expr_91) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_618_0 = ((uint4(asuint(fxo_expr_92).y, asuint(fxo_expr_92).y, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_603_0).z, asuint(fxo_ssa_603_0).z, asuint(fxo_ssa_603_0).z, asuint(fxo_ssa_603_0).z)))) ? 0xffffffffu : 0u)).z, asuint(fxo_expr_92).y) & uint4(0u, 1u, 1u, 0u)));
    uint4 fxo_ssa_635_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_644 = (asfloat(uint4(fxo_ssa_635_0.z, fxo_ssa_635_0.z, fxo_ssa_635_0.z, fxo_ssa_635_0.z)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_644_0 = asuint((fxo_precise_644));
    precise float4 fxo_precise_652 = (asfloat(uint4(asuint(fxo_ssa_644_0).z, asuint(fxo_ssa_644_0).z, asuint(fxo_ssa_644_0).z, asuint(fxo_ssa_644_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_652_0 = asuint((fxo_precise_652));
    uint4 fxo_expr_93 = asuint(fxo_ssa_652_0);
    uint4 fxo_expr_94 = uint4(fxo_expr_93.z, fxo_expr_93.z, fxo_expr_93.z, fxo_expr_93.z);
    bool4 fxo_expr_95 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_94));
    float4 fxo_expr_96 = asfloat((fxo_expr_95) ? 0xffffffffu : 0u);
    uint4 fxo_expr_97 = asuint(fxo_expr_96);
    uint4 fxo_expr_98 = uint4(fxo_expr_97.z, fxo_expr_97.z, fxo_expr_97.z, fxo_expr_97.z);
    uint4 fxo_expr_99 = (fxo_expr_98 & (1u).xxxx);
    uint fxo_expr_100 = fxo_ssa_618_0.z;
    uint4 fxo_expr_101 = uint4(fxo_expr_100, fxo_expr_100, fxo_expr_100, fxo_expr_100);
    uint fxo_expr_102 = fxo_ssa_618_0.y;
    uint4 fxo_expr_103 = uint4(fxo_expr_102, fxo_expr_102, fxo_expr_102, fxo_expr_102);
    uint4 fxo_expr_104 = (fxo_expr_101 + fxo_expr_103);
    uint4 fxo_expr_105 = uint4(fxo_expr_99.z, fxo_expr_99.z, fxo_expr_99.z, fxo_expr_99.z);
    int4 fxo_expr_106 = asint(fxo_expr_104);
    uint4 fxo_expr_107 = uint4(fxo_expr_106.y, fxo_expr_106.y, fxo_expr_106.y, fxo_expr_106.y);
    uint4 fxo_expr_108 = (fxo_expr_105 + fxo_expr_107);
    uint4 fxo_ssa_681_0 = asuint((float4(asint(uint4(asint(fxo_expr_108).y, asint(fxo_expr_108).y, asint(fxo_expr_108).y, asint(fxo_expr_108).y)))));
    uint fxo_expr_109 = fxo_ssa_681_0.y;
    uint4 fxo_expr_110 = uint4(fxo_expr_109, fxo_expr_109, fxo_expr_109, fxo_expr_109);
    bool4 fxo_expr_111 = (asfloat(fxo_expr_110) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_112 = asfloat((fxo_expr_111) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_693_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_112).y, asuint(fxo_expr_112).y, asuint(fxo_expr_112).y, asuint(fxo_expr_112).y)) | asuint(uint4(fxo_ssa_547_0.x, fxo_ssa_547_0.x, fxo_ssa_547_0.x, fxo_ssa_547_0.x)))));
    o0.x = ((asfloat(0u)).xxxx).x;
    o1.x = ((asfloat(0u)).xxxx).x;
    o2.x = ((asfloat(0u)).xxxx).x;
    o3.x = ((asfloat(0u)).xxxx).x;
    r0.x = fxo_ssa_693_0.x;
    r0.y = asuint(asfloat(((asfloat(uint4(fxo_ssa_681_0.y, fxo_ssa_681_0.y, fxo_ssa_681_0.y, fxo_ssa_681_0.y)) < (asfloat(1065353216u)).xxxx)) ? 0xffffffffu : 0u)).y;
    r0.z = (uint4(asuint(fxo_expr_96).z, asuint(fxo_expr_96).z, asuint(fxo_expr_96).z, asuint(fxo_expr_96).z) & (1u).xxxx).z;
    r0.w = (uint4(asuint(fxo_expr_35).w, asuint(fxo_expr_35).w, asuint(fxo_expr_35).w, asuint(fxo_expr_35).w) & (1u).xxxx).w;
    if (asuint((r0.xxxx).x) != 0u) {
        patchResult.SV_TessFactor[0] = o0.x;
        patchResult.SV_TessFactor[1] = o1.x;
        patchResult.SV_TessFactor[2] = o2.x;
        patchResult.SV_InsideTessFactor[0] = o3.x;
        return patchResult;
    }
    precise float4 fxo_precise_723 = (v0[2].wwww + v0[1].wwww);
    uint4 fxo_ssa_723_0 = asuint((fxo_precise_723));
    precise float4 fxo_precise_732 = (asfloat(uint4(asuint(fxo_ssa_723_0).x, asuint(fxo_ssa_723_0).x, asuint(fxo_ssa_723_0).x, asuint(fxo_ssa_723_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_732_0 = asuint((fxo_precise_732));
    precise float4 fxo_precise_740 = (asfloat(uint4(asuint(fxo_ssa_732_0).x, asuint(fxo_ssa_732_0).x, asuint(fxo_ssa_732_0).x, asuint(fxo_ssa_732_0).x)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_740_0 = asuint((fxo_precise_740));
    precise float4 fxo_precise_747 = (v0[0].wwww + v0[2].wwww);
    uint4 fxo_ssa_747_0 = asuint((fxo_precise_747));
    precise float4 fxo_precise_756 = (asfloat(uint4(asuint(fxo_ssa_747_0).x, asuint(fxo_ssa_747_0).x, asuint(fxo_ssa_747_0).x, asuint(fxo_ssa_747_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_756_0 = asuint((fxo_precise_756));
    precise float4 fxo_precise_764 = (asfloat(uint4(asuint(fxo_ssa_756_0).x, asuint(fxo_ssa_756_0).x, asuint(fxo_ssa_756_0).x, asuint(fxo_ssa_756_0).x)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_764_0 = asuint((fxo_precise_764));
    precise float4 fxo_precise_771 = (v0[1].wwww + v0[0].wwww);
    uint4 fxo_ssa_771_0 = asuint((fxo_precise_771));
    precise float4 fxo_precise_780 = (asfloat(uint4(asuint(fxo_ssa_771_0).x, asuint(fxo_ssa_771_0).x, asuint(fxo_ssa_771_0).x, asuint(fxo_ssa_771_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_780_0 = asuint((fxo_precise_780));
    precise float4 fxo_precise_788 = (asfloat(uint4(asuint(fxo_ssa_771_0).x, asuint(fxo_ssa_771_0).x, asuint(fxo_ssa_771_0).x, asuint(fxo_ssa_771_0).x)) + v0[2].wwww);
    uint4 fxo_ssa_788_0 = asuint((fxo_precise_788));
    precise float4 fxo_precise_796 = (asfloat(uint4(asuint(fxo_ssa_788_0).x, asuint(fxo_ssa_788_0).x, asuint(fxo_ssa_788_0).x, asuint(fxo_ssa_788_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_796_0 = asuint((fxo_precise_796));
    precise float4 fxo_precise_804 = (asfloat(uint4(asuint(fxo_ssa_780_0).y, asuint(fxo_ssa_780_0).y, asuint(fxo_ssa_780_0).y, asuint(fxo_ssa_796_0).x)) * float4(asfloat(0u), asfloat(0u), asfloat(1056964608u), asfloat(1051260355u)));
    uint4 fxo_ssa_804_0 = asuint((fxo_precise_804));
    uint4 fxo_ssa_814_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_740_0).x, asuint(fxo_ssa_764_0).y, asuint(fxo_ssa_804_0).z, asuint(fxo_ssa_804_0).w)), float4(asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u)))));
    r0.xyzw = fxo_ssa_814_0.xyzw;
    r1.x = asuint(fxo_ssa_796_0).x;
    r1.y = asuint(fxo_ssa_780_0).y;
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
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float2 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target4 : SV_Target4;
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
    float4 texcoord2 : TEXCOORD2;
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
    output.texcoord2 = float4(g_blockDataVS.shadowSize.y * input.texcoord0.xy + g_blockDataVS.shadowSize.x,
        (sum1.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw)
        * float2(1.0, -1.0) + float2(0.0, 1.0));
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);
    output.texcoord4 = input.texcoord0.xy;
    return output;
}

static const float4 fxo_table1_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool BakeShadow, uniform int BlendMode, uniform int BlockLayersCount)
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
    float product3 = sum1 * g_terrainDataPS.atlasParams.x;
    float product4 = sum2 * g_terrainDataPS.atlasParams.y;
    float product5 = sum3 * g_terrainDataPS.atlasParams.x;
    float product6 = sum4 * g_terrainDataPS.atlasParams.y;
    float gradientX = ddx(product3);
    float gradientX1 = ddx(product4);
    float gradientX2 = ddx(product5);
    float gradientX3 = ddx(product6);
    float gradientY = ddy(product3);
    float gradientY1 = ddy(product4);
    float gradientY2 = ddy(product5);
    float gradientY3 = ddy(product6);
    float product7 = sum5 * g_terrainDataPS.atlasParams.x;
    float product8 = sum6 * g_terrainDataPS.atlasParams.y;
    float product9 = sum7 * g_terrainDataPS.atlasParams.x;
    float product10 = sum8 * g_terrainDataPS.atlasParams.y;
    float gradientX4 = ddx(product7);
    float gradientX5 = ddx(product8);
    float gradientX6 = ddx(product9);
    float gradientX7 = ddx(product10);
    float gradientY4 = ddy(product7);
    float gradientY5 = ddy(product8);
    float gradientY6 = ddy(product9);
    float gradientY7 = ddy(product10);
    float sum9 = (g_terrainDataPS.atlasBorderSize.z * frac(sum1 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum10 = (g_terrainDataPS.atlasBorderSize.w * frac(sum2 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum11 = (g_terrainDataPS.atlasBorderSize.z * frac(sum3 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum12 = (g_terrainDataPS.atlasBorderSize.w * frac(sum4 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float sum13 = (g_terrainDataPS.atlasBorderSize.z * frac(sum5 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum14 = (g_terrainDataPS.atlasBorderSize.w * frac(sum6 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum15 = (g_terrainDataPS.atlasBorderSize.z * frac(sum7 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum16 = (g_terrainDataPS.atlasBorderSize.w * frac(sum8 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float sum17 = (g_terrainDataPS.atlasBorderSize.z * frac(sum1) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum18 = (g_terrainDataPS.atlasBorderSize.w * frac(sum2) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum19 = (g_terrainDataPS.atlasBorderSize.z * frac(sum3) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum20 = (g_terrainDataPS.atlasBorderSize.w * frac(sum4) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float sum21 = (g_terrainDataPS.atlasBorderSize.z * frac(sum5) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum22 = (g_terrainDataPS.atlasBorderSize.w * frac(sum6) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum23 = (g_terrainDataPS.atlasBorderSize.z * frac(sum7) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum24 = (g_terrainDataPS.atlasBorderSize.w * frac(sum8) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float4 albedoHeightMacroAtlasSample = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum9, sum10),
        float2(gradientX * 0.125, gradientX1 * 0.125), float2(gradientY * 0.125, gradientY1 * 0.125));
    float4 albedoHeightAtlasSample = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum17, sum18),
        float2(gradientX, gradientX1), float2(gradientY, gradientY1));
    float4 albedoHeightMacroAtlasSample1 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum11, sum12),
        float2(gradientX2 * 0.125, gradientX3 * 0.125), float2(gradientY2 * 0.125, gradientY3 * 0.125));
    float4 albedoHeightAtlasSample1 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum19, sum20),
        float2(gradientX2, gradientX3), float2(gradientY2, gradientY3));
    float4 albedoHeightMacroAtlasSample2 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum13, sum14),
        float2(gradientX4 * 0.125, gradientX5 * 0.125), float2(gradientY4 * 0.125, gradientY5 * 0.125));
    float4 albedoHeightAtlasSample2 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum21, sum22),
        float2(gradientX4, gradientX5), float2(gradientY4, gradientY5));
    float4 albedoHeightMacroAtlasSample3 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum15, sum16),
        float2(gradientX6 * 0.125, gradientX7 * 0.125), float2(gradientY6 * 0.125, gradientY7 * 0.125));
    float4 albedoHeightAtlasSample3 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum23, sum24),
        float2(gradientX6, gradientX7), float2(gradientY6, gradientY7));
    float dotProduct1 = dot(float4(albedoHeightAtlasSample.w, albedoHeightAtlasSample1.w, albedoHeightAtlasSample2.w,
        albedoHeightAtlasSample3.w), float4(product1.yx, product2.yx));
    float value8 = max(albedoHeightAtlasSample.w, 0.003921569);
    float value9 = max(albedoHeightAtlasSample1.w, 0.003921569);
    float value10 = max(albedoHeightAtlasSample2.w, 0.003921569);
    float value11 = max(albedoHeightAtlasSample3.w, 0.003921569);
    float sum33 = 1.0 - sum.y * sum.x;
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0));
    float value22 = g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w;
    float2 sum42 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value23 = sqrt(1.0 - min(dot(sum42.yx, sum42.yx), 1.0));
    float product63 = max(value23 - 0.99, 0.0) * 100.0;
    if (BakeShadow)
    {
        output.sv_target2.w = g_simplifiedDeferredParams.terrainBakedShadowFactor
            * (tex2D(g_shadowMapSampler, input.texcoord2.xy).y - 1.0) + 1.0;
    }
    else
    {
        output.sv_target2.w = 1.0;
    }
    output.sv_target4 = 0.0;
    float blended, sum41, blended1, blended2, blended3;
    float3 sum34, sum35, sum36, factor;
    if (BlendMode == 0)
    {
        blended = lerp(albedoHeightAtlasSample.w, albedoHeightMacroAtlasSample.w, input.texcoord3.y);
        blended1 = lerp(albedoHeightAtlasSample1.w, albedoHeightMacroAtlasSample1.w, input.texcoord3.y);
        blended2 = lerp(albedoHeightAtlasSample2.w, albedoHeightMacroAtlasSample2.w, input.texcoord3.y);
        blended3 = lerp(albedoHeightAtlasSample3.w, albedoHeightMacroAtlasSample3.w, input.texcoord3.y);
        sum34 = g_blockDataPS[0].blendMacroInfluence[0].x
            * (saturate(albedoHeightMacroAtlasSample.xyz - g_blockDataPS[0].tileColor[0].xyz * product)
            - albedoHeightMacroAtlasSample.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample.xyz;
        sum35 = g_blockDataPS[0].blendMacroInfluence[1].x
            * (saturate(albedoHeightMacroAtlasSample1.xyz - g_blockDataPS[0].tileColor[1].xyz * product)
            - albedoHeightMacroAtlasSample1.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample1.xyz;
        sum36 = g_blockDataPS[0].blendMacroInfluence[2].x
            * (saturate(albedoHeightMacroAtlasSample2.xyz - g_blockDataPS[0].tileColor[2].xyz * product)
            - albedoHeightMacroAtlasSample2.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample2.xyz;
        factor = saturate(albedoHeightMacroAtlasSample3.xyz - g_blockDataPS[0].tileColor[3].xyz * product);
        sum41 = input.texcoord3.y + input.texcoord3.x;
    }
    float blended4, product45, value16, value20, blended5, value17, value18, value19, product46, product47, product48,
        product57, product58;
    float2 ratio3, ratio2;
    float3 sum37, sum38, sum39, factor1;
    float4 albedoHeightMacroAtlasSample4, albedoHeightAtlasSample4, albedoHeightMacroAtlasSample5,
        albedoHeightAtlasSample5, albedoHeightMacroAtlasSample6, albedoHeightAtlasSample6,
        albedoHeightMacroAtlasSample7, albedoHeightAtlasSample7;
    if (BlockLayersCount == 2)
    {
        float2 product11 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        float2 product12 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;
        dotProduct += dot(float4(product11.yx, product12.yx), float4(1.0, 1.0, 1.0, 1.0));
        float sum25 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum26 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum27 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum28 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float sum29 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum30 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum31 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum32 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float product13 = sum26 * 0.125;
        float product14 = sum28 * 0.125;
        float product15 = sum30 * 0.125;
        float product16 = sum32 * 0.125;
        float product17 = sum25 * g_terrainDataPS.atlasParams.x;
        float product18 = sum26 * g_terrainDataPS.atlasParams.y;
        float product19 = sum27 * g_terrainDataPS.atlasParams.x;
        float product20 = sum28 * g_terrainDataPS.atlasParams.y;
        float gradientX8 = ddx(product17);
        float gradientX9 = ddx(product18);
        float gradientX10 = ddx(product19);
        float gradientX11 = ddx(product20);
        float gradientY8 = ddy(product17);
        float gradientY9 = ddy(product18);
        float gradientY10 = ddy(product19);
        float gradientY11 = ddy(product20);
        float product21 = sum29 * g_terrainDataPS.atlasParams.x;
        float product22 = sum30 * g_terrainDataPS.atlasParams.y;
        float product23 = sum31 * g_terrainDataPS.atlasParams.x;
        float product24 = sum32 * g_terrainDataPS.atlasParams.y;
        float gradientX12 = ddx(product21);
        float gradientX13 = ddx(product22);
        float gradientX14 = ddx(product23);
        float gradientX15 = ddx(product24);
        float gradientY12 = ddy(product21);
        float gradientY13 = ddy(product22);
        float gradientY14 = ddy(product23);
        float gradientY15 = ddy(product24);
        float product25 = gradientX8 * 0.125;
        float product26 = gradientX9 * 0.125;
        float product27 = gradientX10 * 0.125;
        float product28 = gradientX11 * 0.125;
        float product29 = gradientY8 * 0.125;
        float product30 = gradientY9 * 0.125;
        float product31 = gradientY10 * 0.125;
        float product32 = gradientY11 * 0.125;
        float product33 = gradientX12 * 0.125;
        float product34 = gradientX13 * 0.125;
        float product35 = gradientX14 * 0.125;
        float product36 = gradientX15 * 0.125;
        float product37 = gradientY12 * 0.125;
        float product38 = gradientY13 * 0.125;
        float product39 = gradientY14 * 0.125;
        float product40 = gradientY15 * 0.125;
        float value = frac(sum25 * 0.125);
        float value1 = frac(sum27 * 0.125);
        float value2 = frac(sum29 * 0.125);
        float value3 = frac(sum31 * 0.125);
        float value4 = frac(sum25);
        float value5 = frac(sum27);
        float value6 = frac(sum29);
        float value7 = frac(sum31);
        albedoHeightMacroAtlasSample4 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product13) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), float2(product25, product26),
            float2(product29, product30));
        albedoHeightAtlasSample4 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value4 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum26) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), float2(gradientX8, gradientX9),
            float2(gradientY8, gradientY9));
        albedoHeightMacroAtlasSample5 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value1 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product14) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), float2(product27, product28),
            float2(product31, product32));
        albedoHeightAtlasSample5 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value5 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum28) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), float2(gradientX10, gradientX11),
            float2(gradientY10, gradientY11));
        albedoHeightMacroAtlasSample6 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value2 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product15) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), float2(product33, product34),
            float2(product37, product38));
        albedoHeightAtlasSample6 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value6 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum30) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), float2(gradientX12, gradientX13),
            float2(gradientY12, gradientY13));
        albedoHeightMacroAtlasSample7 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value3 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product16) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), float2(product35, product36),
            float2(product39, product40));
        albedoHeightAtlasSample7 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value7 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum32) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), float2(gradientX14, gradientX15),
            float2(gradientY14, gradientY15));
        ratio2 = product11 / dotProduct;
        ratio3 = product12 / dotProduct;
        product45 = ratio2.y * max(albedoHeightMacroAtlasSample4.w, 0.003921569);
        product46 = ratio2.x * max(albedoHeightMacroAtlasSample5.w, 0.003921569);
        product47 = ratio3.y * max(albedoHeightMacroAtlasSample6.w, 0.003921569);
        product48 = ratio3.x * max(albedoHeightMacroAtlasSample7.w, 0.003921569);
        value16 = max(albedoHeightAtlasSample4.w, 0.003921569);
        value17 = max(albedoHeightAtlasSample5.w, 0.003921569);
        value18 = max(albedoHeightAtlasSample6.w, 0.003921569);
        value19 = max(albedoHeightAtlasSample7.w, 0.003921569);
        product57 = ratio3.y * value18;
        product58 = ratio3.x * value19;
        value20 = max(ratio2.x * value17, ratio2.y * value16);
        if (BlendMode == 0)
        {
            blended4 = lerp(albedoHeightAtlasSample4.w, albedoHeightMacroAtlasSample4.w, input.texcoord3.y);
            blended5 = lerp(albedoHeightAtlasSample5.w, albedoHeightMacroAtlasSample5.w, input.texcoord3.y);
            sum37 = g_blockDataPS[1].blendMacroInfluence[0].x
                * (saturate(albedoHeightMacroAtlasSample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product)
                - albedoHeightMacroAtlasSample4.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample4.xyz;
            sum38 = g_blockDataPS[1].blendMacroInfluence[1].x
                * (saturate(albedoHeightMacroAtlasSample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product)
                - albedoHeightMacroAtlasSample5.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample5.xyz;
            sum39 = g_blockDataPS[1].blendMacroInfluence[2].x
                * (saturate(albedoHeightMacroAtlasSample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product)
                - albedoHeightMacroAtlasSample6.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample6.xyz;
            factor1 = saturate(albedoHeightMacroAtlasSample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product);
        }
        dotProduct1 += dot(float4(albedoHeightAtlasSample4.w, albedoHeightAtlasSample5.w, albedoHeightAtlasSample6.w,
            albedoHeightAtlasSample7.w), float4(product11.yx, product12.yx));
    }
    float2 ratio = product1 / dotProduct;
    float2 ratio1 = product2 / dotProduct;
    float product41 = ratio.y * max(albedoHeightMacroAtlasSample.w, 0.003921569);
    float product42 = ratio.x * max(albedoHeightMacroAtlasSample1.w, 0.003921569);
    float product43 = ratio1.y * max(albedoHeightMacroAtlasSample2.w, 0.003921569);
    float product44 = ratio1.x * max(albedoHeightMacroAtlasSample3.w, 0.003921569);
    float dotProduct2 = dot(float4(product41, product42, product43, product44), float4(1.0, 1.0, 1.0, 1.0));
    float product49 = ratio.y * value8;
    float product50 = ratio.x * value9;
    float product51 = ratio1.y * value10;
    float product52 = ratio1.x * value11;
    float product53 = value8 * ratio.y;
    float value12;
    if (BlockLayersCount == 1)
    {
        value12 = product53;
    }
    else
    {
        value12 = product49;
    }
    float product54 = value9 * ratio.x;
    float value13;
    if (BlockLayersCount == 1)
    {
        value13 = product54;
    }
    else
    {
        value13 = product50;
    }
    float product55 = value10 * ratio1.y;
    float value14;
    if (BlockLayersCount == 1)
    {
        value14 = product55;
    }
    else
    {
        value14 = product51;
    }
    float product56 = value11 * ratio1.x;
    float value21, product61, value15, product59, product62, product60;
    if (BlockLayersCount == 1)
    {
        value15 = product56;
    }
    else
    {
        value15 = product52;
        dotProduct2 += dot(float4(product45, product46, product47, product48), float4(1.0, 1.0, 1.0, 1.0));
        value21 = max(max(max(max(product56, product55), max(product54, product53)), 0.0),
            max(max(product58, product57), value20));
        product59 = ratio2.y * max(value16 * ratio2.y - value21 + 0.05, 0.0);
        product60 = ratio2.x * max(value17 * ratio2.x - value21 + 0.05, 0.0);
        product61 = ratio3.y * max(value18 * ratio3.y - value21 + 0.05, 0.0);
        product62 = ratio3.x * max(value19 * ratio3.x - value21 + 0.05, 0.0);
    }
    if (BlockLayersCount == 1)
    {
        value21 = max(max(max(product52, product51), max(product50, product49)), 0.0);
    }
    float product64 = ratio.y * max(value12 + 0.05 - value21, 0.0);
    float product65 = ratio.x * max(value13 + 0.05 - value21, 0.0);
    float product66 = ratio1.y * max(value14 + 0.05 - value21, 0.0);
    float product67 = ratio1.x * max(value15 + 0.05 - value21, 0.0);
    float dotProduct3 = dot(float4(product64, product65, product66, product67), float4(1.0, 1.0, 1.0, 1.0));
    float3 sum69;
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
        sum69 = globalAlbedoMapSample.xyz - sum40 * sum.x;
    }
    float blended10, blended11, blended12, blended13;
    uint value28;
    if (BlockLayersCount == 2)
    {
        dotProduct3 += dot(float4(product59, product60, product61, product62), float4(1.0, 1.0, 1.0, 1.0));
        blended10 = lerp(product59 / dotProduct3, product45 / dotProduct2, input.texcoord3.y);
        blended11 = lerp(product60 / dotProduct3, product46 / dotProduct2, input.texcoord3.y);
        blended12 = lerp(product61 / dotProduct3, product47 / dotProduct2, input.texcoord3.y);
        blended13 = lerp(product62 / dotProduct3, product48 / dotProduct2, input.texcoord3.y);
        bool condition4 = blended11 < blended10;
        bool condition5 = blended12 < blended10;
        bool condition6 = blended13 < blended10;
        uint value27 = blended13 < blended12 ? 2u : 3u;
        value28 = condition4 ? (condition5 ? (condition6 ? 0u : 3u) : value27) : blended12 < blended11
            ? (blended13 < blended11 ? 1u : 3u) : value27;
    }
    float blended6 = lerp(product64 / dotProduct3, product41 / dotProduct2, input.texcoord3.y);
    float blended7 = lerp(product65 / dotProduct3, product42 / dotProduct2, input.texcoord3.y);
    float blended8 = lerp(product66 / dotProduct3, product43 / dotProduct2, input.texcoord3.y);
    float blended9 = lerp(product67 / dotProduct3, product44 / dotProduct2, input.texcoord3.y);
    bool condition = blended7 < blended6;
    bool condition1 = blended8 < blended6;
    bool condition2 = blended9 < blended6;
    uint value24 = blended9 < blended8 ? 2u : 3u;
    uint value25 = condition ? (condition1 ? (condition2 ? 0u : 3u) : value24) : blended8 < blended7
        ? (blended9 < blended7 ? 1u : 3u) : value24;
    float dotProduct4 = dot(float4(blended6, blended7, blended8, blended9), fxo_table1_0[value25]);
    bool condition3 = 0.0 < dotProduct4;
    uint value26 = condition3 ? value25 : 0u;
    float3 sum45 = albedoHeightAtlasSample3.xyz * blended9
        + (albedoHeightAtlasSample2.xyz * blended8
        + (albedoHeightAtlasSample.xyz * blended6 + albedoHeightAtlasSample1.xyz * blended7));
    bool condition7, condition8, condition13;
    bool2 condition12;
    float sum54, value33, sum58, value37, value41, value42, product71, value39, value38, product75, value35, value34,
        product73, value40, product77, value36, sum60, sum59, sum56, sum55, sum61, sum57;
    float4 tileOffset23;
    uint value29, value32;
    if (BlockLayersCount == 2)
    {
        condition7 = (condition3 ? dotProduct4 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
            fxo_table1_0[value28]);
        value29 = condition7 ? value28 : value26;
        sum45 = albedoHeightAtlasSample7.xyz * blended13
            + (albedoHeightAtlasSample6.xyz * blended12
            + (albedoHeightAtlasSample5.xyz * blended11 + (albedoHeightAtlasSample4.xyz * blended10 + sum45)));
        value32 = (condition7 ? 32u : 0u) / 32u;
        float sum46 = dot(g_blockDataPS[value32].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum47 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum48 = dot(g_blockDataPS[value32].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum49 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float sum50 = dot(g_blockDataPS[value32].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum51 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum52 = dot(g_blockDataPS[value32].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum53 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float4 tileOffset01 = g_blockDataPS[value32].tileOffset01;
        sum54 = (g_terrainDataPS.atlasBorderSize.z * frac(sum46 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.x;
        sum55 = (g_terrainDataPS.atlasBorderSize.w * frac(sum47 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.y;
        sum56 = (g_terrainDataPS.atlasBorderSize.z * frac(sum48 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.z;
        sum57 = (g_terrainDataPS.atlasBorderSize.w * frac(sum49 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.w;
        value33 = frac(sum50 * 0.125);
        value34 = frac(sum51 * 0.125);
        value35 = frac(sum52 * 0.125);
        value36 = frac(sum53 * 0.125);
        tileOffset23 = g_blockDataPS[value32].tileOffset23;
        float product70 = sum46 * g_terrainDataPS.atlasParams.x;
        product71 = sum47 * g_terrainDataPS.atlasParams.y;
        float product72 = sum48 * g_terrainDataPS.atlasParams.x;
        product73 = sum49 * g_terrainDataPS.atlasParams.y;
        sum58 = (g_terrainDataPS.atlasBorderSize.z * frac(sum46) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.x;
        sum59 = (g_terrainDataPS.atlasBorderSize.w * frac(sum47) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.y;
        sum60 = (g_terrainDataPS.atlasBorderSize.z * frac(sum48) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.z;
        sum61 = (g_terrainDataPS.atlasBorderSize.w * frac(sum49) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.w;
        value37 = frac(sum50);
        value38 = frac(sum51);
        value39 = frac(sum52);
        value40 = frac(sum53);
        float product74 = sum50 * g_terrainDataPS.atlasParams.x;
        product75 = sum51 * g_terrainDataPS.atlasParams.y;
        float product76 = sum52 * g_terrainDataPS.atlasParams.x;
        product77 = sum53 * g_terrainDataPS.atlasParams.y;
        condition12 = value29 == uint2(1u, 2u);
        condition13 = value29 != 0u;
        value41 = condition13 ? (condition12.x ? ddx(product72) : condition12.y ? ddx(product74) : ddx(product76))
            : ddx(product70);
        value42 = condition13 ? (condition12.x ? ddy(product72) : condition12.y ? ddy(product74) : ddy(product76))
            : ddy(product70);
        if (BlendMode == 0)
        {
            condition8 = (condition7 ? 1 : false && condition3 ? -1 : 0) == 0;
        }
    }
    bool condition9;
    float value30, value57;
    float3 sum43, product68;
    if (BlendMode == 0)
    {
        float3 sum44 = (g_blockDataPS[0].blendMacroInfluence[3].x
            * (factor - albedoHeightMacroAtlasSample3.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample3.xyz)
            * blended9 + (sum36 * blended8 + (sum34 * blended6 + blended7 * sum35));
        if (BlockLayersCount == 2)
        {
            sum44 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor1 - albedoHeightMacroAtlasSample7.xyz * sum33)
                + sum33 * albedoHeightMacroAtlasSample7.xyz) * blended13
                + (sum39 * blended12 + (sum38 * blended11 + (sum37 * blended10 + sum44)));
        }
        else
        {
            value30 = dot(float4(blended, blended1, blended2, blended3), fxo_table1_0[value26]);
        }
        if (BlockLayersCount == 2)
        {
            value30 = dot(float4(condition8 ? blended : blended4, condition8 ? blended1 : blended5, condition8
                ? blended2 : lerp(albedoHeightAtlasSample6.w, albedoHeightMacroAtlasSample6.w, input.texcoord3.y),
                condition8 ? blended3 : lerp(albedoHeightAtlasSample7.w, albedoHeightMacroAtlasSample7.w,
                input.texcoord3.y)), fxo_table1_0[value29]);
        }
        product68 = sum.x * sum44;
        if (BlockLayersCount == 1)
        {
            value57 = g_blockDataPS[0].tileColor[value26].w;
        }
        else
        {
            value57 = g_blockDataPS[value32].tileColor[value29].w;
        }
    }
    else
    {
        sum43 = albedoHeightMacroAtlasSample3.xyz * blended9
            + (albedoHeightMacroAtlasSample2.xyz * blended8
            + (albedoHeightMacroAtlasSample.xyz * blended6 + blended7 * albedoHeightMacroAtlasSample1.xyz));
        if (BlockLayersCount == 2)
        {
            value26 = value29 + (condition7 ? 4u : 0u);
            condition9 = value26 == 6u;
        }
    }
    bool condition11, condition10, condition14;
    float value46, value43;
    float3 value31;
    if (BlendMode == 1 || BlockLayersCount == 1)
    {
        condition11 = value26 == 2u;
        float albedoHeightAtlasW;
        if (BlendMode == 1)
        {
            if (BlockLayersCount == 1)
            {
                albedoHeightAtlasW = albedoHeightAtlasSample3.w;
            }
            else
            {
                albedoHeightAtlasW = value26 == 3u ? albedoHeightAtlasSample3.w : value26 == 4u
                    ? albedoHeightAtlasSample4.w : value26 == 5u ? albedoHeightAtlasSample5.w : condition9
                    ? albedoHeightAtlasSample6.w : albedoHeightAtlasSample7.w;
            }
        }
        condition10 = value26 == 1u;
        if (BlockLayersCount == 1)
        {
            condition14 = value26 != 0u;
            value42 = condition14 ? (condition10 ? gradientX2 : condition11 ? gradientX4 : gradientX6) : gradientX;
            value46 = condition14 ? (condition10 ? gradientY2 : condition11 ? gradientY4 : gradientY6) : gradientY;
        }
        if (BlendMode == 1)
        {
            float product69 = product
                * saturate((value26 == 0u ? albedoHeightAtlasSample.w : condition10 ? albedoHeightAtlasSample1.w
                : condition11 ? albedoHeightAtlasSample2.w : albedoHeightAtlasW) * 3.0);
            if (BlockLayersCount == 1)
            {
                value31 = lerp(sum43, sum45, product69);
            }
            else
            {
                value31 = lerp(albedoHeightMacroAtlasSample7.xyz * blended13
                    + (albedoHeightMacroAtlasSample6.xyz * blended12
                    + (albedoHeightMacroAtlasSample5.xyz * blended11
                    + (albedoHeightMacroAtlasSample4.xyz * blended10 + sum43))), sum45, product69);
            }
        }
        if (BlockLayersCount == 1)
        {
            value43 = condition14 ? (condition10 ? sum19 : condition11 ? sum21 : sum23) : sum17;
        }
    }
    float value44;
    if (BlockLayersCount == 2)
    {
        value43 = condition13 ? (condition12.x ? sum60 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.z * value37 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.x
            : (g_terrainDataPS.atlasBorderSize.z * value39 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.z) : sum58;
    }
    else
    {
        value44 = condition14 ? (condition10 ? sum20 : condition11 ? sum22 : sum24) : sum18;
    }
    float value45;
    if (BlockLayersCount == 2)
    {
        value44 = condition13 ? (condition12.x ? sum61 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.w * value38 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.y
            : (g_terrainDataPS.atlasBorderSize.w * value40 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.w) : sum59;
    }
    else
    {
        value41 = value42;
        value45 = condition14 ? (condition10 ? gradientX3 : condition11 ? gradientX5 : gradientX7) : gradientX1;
    }
    float value47;
    if (BlockLayersCount == 2)
    {
        value45 = condition13 ? (condition12.x ? ddx(product73) : condition12.y ? ddx(product75) : ddx(product77))
            : ddx(product71);
        value46 = value41;
    }
    else
    {
        value47 = value46;
    }
    float value48;
    if (BlockLayersCount == 2)
    {
        value47 = value42;
    }
    else
    {
        value48 = condition14 ? (condition10 ? gradientY3 : condition11 ? gradientY5 : gradientY7) : gradientY1;
    }
    float value49;
    if (BlockLayersCount == 2)
    {
        value48 = condition13 ? (condition12.x ? ddy(product73) : condition12.y ? ddy(product75) : ddy(product77))
            : ddy(product71);
    }
    else
    {
        value49 = condition14 ? (condition10 ? sum11 : condition11 ? sum13 : sum15) : sum9;
    }
    float value50;
    if (BlockLayersCount == 2)
    {
        value49 = condition13 ? (condition12.x ? sum56 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.z * value33 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.x
            : (g_terrainDataPS.atlasBorderSize.z * value35 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.z) : sum54;
    }
    else
    {
        value50 = condition14 ? (condition10 ? sum12 : condition11 ? sum14 : sum16) : sum10;
    }
    if (BlockLayersCount == 2)
    {
        value50 = condition13 ? (condition12.x ? sum57 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.w * value34 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.y
            : (g_terrainDataPS.atlasBorderSize.w * value36 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.w) : sum55;
    }
    float product78 = value42 * 0.125;
    float product79 = value45 * 0.125;
    float product80 = value46 * 0.125;
    float value51;
    if (BlockLayersCount == 1)
    {
        value51 = product78;
    }
    else
    {
        value51 = product80;
    }
    float value52;
    if (BlockLayersCount == 1)
    {
        value52 = product80;
    }
    else
    {
        value52 = product78;
    }
    float product81 = value48 * 0.125;
    float value53;
    if (BlockLayersCount == 1)
    {
        value53 = product81;
    }
    else
    {
        value53 = product79;
    }
    float value54;
    if (BlockLayersCount == 1)
    {
        value54 = product79;
    }
    else
    {
        value54 = product81;
    }
    float4 normalGlossAtlasSample = g_normalGlossAtlas.SampleGrad(SS_TILES_shared, float2(value43, value44),
        float2(value41, value45), float2(value47, value48));
    float2 sum62 = normalGlossAtlasSample.yw * 2.0 - 1.0;
    float value55 = sqrt(1.0 - min(dot(sum62.yx, sum62.yx), 1.0));
    float4 normalGlossMacroAtlasSample = g_normalGlossMacroAtlas.SampleGrad(SS_TILES_shared, float2(value49, value50),
        float2(value51, product79), float2(value52, product81));
    float2 sum63 = normalGlossMacroAtlasSample.yw * 2.0 - 1.0;
    float value56;
    if (BlockLayersCount == 1)
    {
        value56 = g_blockDataPS[0].blendMacroInfluence[value26].y;
    }
    else
    {
        value56 = g_blockDataPS[value32].blendMacroInfluence[value29].y;
    }
    float blended14 = lerp(min(1.0, value56), 1.0, sum33);
    float2 sum64 = normalGlossMacroAtlasSample.yw * 2.0 - 1.0;
    float sum65 = sqrt(1.0 - min(dot(sum63.yx, sum63.yx), 1.0)) - 1.0;
    float3 ratio4 = (product81 * ddx(input.texcoord0.xyz) - product79 * ddy(input.texcoord0.xyz))
        / (value51 * product81 - product79 * value52);
    float dotProduct5 = dot(float3(sum42, value23), ratio4.zxy);
    float3 direction = normalize(float3(ratio4.zx - sum42 * dotProduct5, ratio4.y - value23 * dotProduct5));
    float2 product82 = sum42 * direction.yz;
    float2 product83 = direction.xz * sum42.yx;
    float3 direction1 = normalize(float3(blended14 * sum64.yx + 0.0 + lerp(sum62.yx, 0.0, input.texcoord3.y),
        (blended14 * sum65 + 1.0) * lerp(value55, 1.0, input.texcoord3.y)));
    float sum66 = product78 * g_screen.x + product80 * g_screen.x;
    float sum67 = value54 * g_screen.y + value53 * g_screen.y;
    bool condition15 = 50000.0 < dot(float2(sum66, sum67), float2(sum66, sum67));
    float value58;
    if (BlockLayersCount == 1)
    {
        value58 = g_blockDataPS[0].blendMacroInfluence[value26].z;
    }
    else
    {
        value58 = g_blockDataPS[value32].blendMacroInfluence[value29].z;
    }
    float2 sum68 = (condition15 ? sum42
        : float2(dot(direction1, float3(direction.x, direction.y * value23 - product82.y, sum42.x)),
        dot(direction1, float3(direction.y, product83.y - value23 * direction.x, sum42.y)))) * 0.5 + 0.5;
    float3 value59;
    if (BlendMode == 0)
    {
        value59 = sum45 * product
            + (sum69 * saturate(sum41 + saturate((g_blendGlobalThreshold - value30) / g_blendGlobalThreshold))
            + product68);
    }
    else
    {
        value59 = lerp(value31, globalAlbedoMapSample.xyz, input.texcoord3.x);
    }
    if (g_hasHoles)
    {
        value59 = lerp(value59, float3(1.0, 0.0, 0.0), tex2D(g_holesMapSampler, input.texcoord4).x);
    }
    output.sv_target2.xyz = value59;
    float value60;
    if (BlendMode == 0)
    {
        value60 = saturate((normalGlossMacroAtlasSample.x - value57) * value58 + normalGlossAtlasSample.x);
    }
    else
    {
        value60 = max(normalGlossMacroAtlasSample.x * value58, normalGlossAtlasSample.x);
    }
    float2 blended15 = lerp(float2(value60, min(normalGlossAtlasSample.z, normalGlossMacroAtlasSample.z)),
        normalGlossMacroAtlasSample.xz, input.texcoord3.y);
    output.sv_target1 = float4(sum68.y,
        (condition15 ? value23 : dot(direction1, float3(direction.z, product83.x - product82.x, value23))) * 0.5 + 0.5,
        sum68.x, 1.0 - blended15.y);
    output.sv_target0 = float4(saturate(blended15.y * 3.0 - 2.0) * 0.23137255, blended15.x, max(product63, 0.6)
        * saturate(value22 - dotProduct1 * 0.4), 0.06666667);
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum1 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum2 = value + 1.0;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product2 = (value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum3 = (value1 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float3 product3 = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product1, (sum3 - 0.5) * g_atlasDescHM.tex.x, sum1.x),
        lerp(product2, (sum2 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum1.y)), 0.0,
        0.0)).x * g_blockDataVS.worldMatrix[1].xyz;
    float sum5 = product3.y + sum.y;
    float2 sum4 = product3.xz + (factor * product.zw * g_blockResolution + sum.xz);
    float4 transformed = mul(float4(float3(sum4.x, sum5, sum4.y), 1.0), g_jitteredViewProjMat);
    float2 sum6 = sum4 - g_lodCameraPos.xz;
    float vectorLength = length(float3(sum6.x, sum5 - g_lodCameraPos.y, sum6.y));
    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum4.x, sum5, sum4.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * sum1.xyxy + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = float4(g_blockDataVS.shadowSize.y * sum1 + g_blockDataVS.shadowSize.x,
        (sum4 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw)
        * float2(1.0, -1.0) + float2(0.0, 1.0));
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);
    output.texcoord4 = sum1;
    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum1 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum2 = value + 1.0;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product2 = (value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum3 = (value1 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float3 product3 = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product1, (sum3 - 0.5) * g_atlasDescHM.tex.x, sum1.x),
        lerp(product2, (sum2 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum1.y)), 0.0,
        0.0)).x * g_blockDataVS.worldMatrix[1].xyz;
    float sum5 = product3.y + sum.y;
    float2 sum4 = product3.xz + (factor * product.zw * g_blockResolution + sum.xz);
    float4 sum6 = g_terrainBorder.offset - sum4.xyxy * g_terrainBorder.scale;
    float2 value2 = min(sum6.yw, sum6.xz);
    float sum7 = 1.0 - saturate(min(value2.y, value2.x));
    float value3 = sum7 * sum7 != 0.0 ? 1.0 : 0.0;
    float2 sum8 = sum4 - g_cameraTarget.xz;
    float vectorLength = length(float3(sum8.x, sum5 - g_cameraTarget.y, sum8.y));
    float ratio = vectorLength / g_vtDisplacementFadeParams.w;
    float2 sum9 = tex2Dlod(g_normalMapSampler,
        float4(g_blockDataVS.normalBlendBorderSize.y * sum1 + g_blockDataVS.normalBlendBorderSize.x, 0.0, 0.0)).yw
        * 2.0 - 1.0;
    output.sv_position0 = float4(sum4.x, sum5, sum4.y, 1.0
        - min(1.0 - 1.0 / g_tessFactorMax, saturate(vectorLength * g_tessDistanceRcp + value3)));
    output.texcoord0 = sum1;
    output.texcoord1 = float4(sum9.y, sqrt(1.0 - min(dot(sum9.yx, sum9.yx), 1.0)), sum9.x, 1.0
        - saturate(value3 + ratio));
    output.texcoord2 = 0.0;
    return output;
}

static const float4 fxo_table4_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform bool BakeShadow, uniform int BlendMode, uniform int BlockLayersCount)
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
    float product3 = sum1 * g_terrainDataPS.atlasParams.x;
    float product4 = sum2 * g_terrainDataPS.atlasParams.y;
    float product5 = sum3 * g_terrainDataPS.atlasParams.x;
    float product6 = sum4 * g_terrainDataPS.atlasParams.y;
    float gradientX = ddx(product3);
    float gradientX1 = ddx(product4);
    float gradientX2 = ddx(product5);
    float gradientX3 = ddx(product6);
    float gradientY = ddy(product3);
    float gradientY1 = ddy(product4);
    float gradientY2 = ddy(product5);
    float gradientY3 = ddy(product6);
    float product7 = sum5 * g_terrainDataPS.atlasParams.x;
    float product8 = sum6 * g_terrainDataPS.atlasParams.y;
    float product9 = sum7 * g_terrainDataPS.atlasParams.x;
    float product10 = sum8 * g_terrainDataPS.atlasParams.y;
    float gradientX4 = ddx(product7);
    float gradientX5 = ddx(product8);
    float gradientX6 = ddx(product9);
    float gradientX7 = ddx(product10);
    float gradientY4 = ddy(product7);
    float gradientY5 = ddy(product8);
    float gradientY6 = ddy(product9);
    float gradientY7 = ddy(product10);
    float sum9 = (g_terrainDataPS.atlasBorderSize.z * frac(sum1 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum10 = (g_terrainDataPS.atlasBorderSize.w * frac(sum2 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum11 = (g_terrainDataPS.atlasBorderSize.z * frac(sum3 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum12 = (g_terrainDataPS.atlasBorderSize.w * frac(sum4 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float sum13 = (g_terrainDataPS.atlasBorderSize.z * frac(sum5 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum14 = (g_terrainDataPS.atlasBorderSize.w * frac(sum6 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum15 = (g_terrainDataPS.atlasBorderSize.z * frac(sum7 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum16 = (g_terrainDataPS.atlasBorderSize.w * frac(sum8 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float sum17 = (g_terrainDataPS.atlasBorderSize.z * frac(sum1) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum18 = (g_terrainDataPS.atlasBorderSize.w * frac(sum2) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum19 = (g_terrainDataPS.atlasBorderSize.z * frac(sum3) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum20 = (g_terrainDataPS.atlasBorderSize.w * frac(sum4) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float sum21 = (g_terrainDataPS.atlasBorderSize.z * frac(sum5) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum22 = (g_terrainDataPS.atlasBorderSize.w * frac(sum6) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum23 = (g_terrainDataPS.atlasBorderSize.z * frac(sum7) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum24 = (g_terrainDataPS.atlasBorderSize.w * frac(sum8) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float4 albedoHeightMacroAtlasSample = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum9, sum10),
        float2(gradientX * 0.125, gradientX1 * 0.125), float2(gradientY * 0.125, gradientY1 * 0.125));
    float4 albedoHeightAtlasSample = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum17, sum18),
        float2(gradientX, gradientX1), float2(gradientY, gradientY1));
    float4 albedoHeightMacroAtlasSample1 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum11, sum12),
        float2(gradientX2 * 0.125, gradientX3 * 0.125), float2(gradientY2 * 0.125, gradientY3 * 0.125));
    float4 albedoHeightAtlasSample1 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum19, sum20),
        float2(gradientX2, gradientX3), float2(gradientY2, gradientY3));
    float4 albedoHeightMacroAtlasSample2 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum13, sum14),
        float2(gradientX4 * 0.125, gradientX5 * 0.125), float2(gradientY4 * 0.125, gradientY5 * 0.125));
    float4 albedoHeightAtlasSample2 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum21, sum22),
        float2(gradientX4, gradientX5), float2(gradientY4, gradientY5));
    float4 albedoHeightMacroAtlasSample3 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum15, sum16),
        float2(gradientX6 * 0.125, gradientX7 * 0.125), float2(gradientY6 * 0.125, gradientY7 * 0.125));
    float4 albedoHeightAtlasSample3 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum23, sum24),
        float2(gradientX6, gradientX7), float2(gradientY6, gradientY7));
    float dotProduct1 = dot(float4(albedoHeightAtlasSample.w, albedoHeightAtlasSample1.w, albedoHeightAtlasSample2.w,
        albedoHeightAtlasSample3.w), float4(product1.yx, product2.yx));
    float value8 = max(albedoHeightAtlasSample.w, 0.003921569);
    float value9 = max(albedoHeightAtlasSample1.w, 0.003921569);
    float value10 = max(albedoHeightAtlasSample2.w, 0.003921569);
    float value11 = max(albedoHeightAtlasSample3.w, 0.003921569);
    float sum33 = 1.0 - sum.y * sum.x;
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0));
    float value22 = g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w;
    float2 sum42 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value23 = sqrt(1.0 - min(dot(sum42.yx, sum42.yx), 1.0));
    float product63 = max(value23 - 0.99, 0.0) * 100.0;
    if (BakeShadow)
    {
        output.sv_target2.w = g_simplifiedDeferredParams.terrainBakedShadowFactor
            * (tex2D(g_shadowMapSampler, input.texcoord2.xy).y - 1.0) + 1.0;
    }
    else
    {
        output.sv_target2.w = 1.0;
    }
    output.sv_target4 = 0.0;
    float blended, sum41, blended1, blended2, blended3;
    float3 sum34, sum35, sum36, factor;
    if (BlendMode == 0)
    {
        blended = lerp(albedoHeightAtlasSample.w, albedoHeightMacroAtlasSample.w, input.texcoord3.y);
        blended1 = lerp(albedoHeightAtlasSample1.w, albedoHeightMacroAtlasSample1.w, input.texcoord3.y);
        blended2 = lerp(albedoHeightAtlasSample2.w, albedoHeightMacroAtlasSample2.w, input.texcoord3.y);
        blended3 = lerp(albedoHeightAtlasSample3.w, albedoHeightMacroAtlasSample3.w, input.texcoord3.y);
        sum34 = g_blockDataPS[0].blendMacroInfluence[0].x
            * (saturate(albedoHeightMacroAtlasSample.xyz - g_blockDataPS[0].tileColor[0].xyz * product)
            - albedoHeightMacroAtlasSample.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample.xyz;
        sum35 = g_blockDataPS[0].blendMacroInfluence[1].x
            * (saturate(albedoHeightMacroAtlasSample1.xyz - g_blockDataPS[0].tileColor[1].xyz * product)
            - albedoHeightMacroAtlasSample1.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample1.xyz;
        sum36 = g_blockDataPS[0].blendMacroInfluence[2].x
            * (saturate(albedoHeightMacroAtlasSample2.xyz - g_blockDataPS[0].tileColor[2].xyz * product)
            - albedoHeightMacroAtlasSample2.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample2.xyz;
        factor = saturate(albedoHeightMacroAtlasSample3.xyz - g_blockDataPS[0].tileColor[3].xyz * product);
        sum41 = input.texcoord3.y + input.texcoord3.x;
    }
    float blended4, product45, value16, value20, blended5, value17, value18, value19, product46, product47, product48,
        product57, product58;
    float2 ratio3, ratio2;
    float3 sum37, sum38, sum39, factor1;
    float4 albedoHeightMacroAtlasSample4, albedoHeightAtlasSample4, albedoHeightMacroAtlasSample5,
        albedoHeightAtlasSample5, albedoHeightMacroAtlasSample6, albedoHeightAtlasSample6,
        albedoHeightMacroAtlasSample7, albedoHeightAtlasSample7;
    if (BlockLayersCount == 2)
    {
        float2 product11 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        float2 product12 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;
        dotProduct += dot(float4(product11.yx, product12.yx), float4(1.0, 1.0, 1.0, 1.0));
        float sum25 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum26 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum27 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum28 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float sum29 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum30 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum31 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum32 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float product13 = sum26 * 0.125;
        float product14 = sum28 * 0.125;
        float product15 = sum30 * 0.125;
        float product16 = sum32 * 0.125;
        float product17 = sum25 * g_terrainDataPS.atlasParams.x;
        float product18 = sum26 * g_terrainDataPS.atlasParams.y;
        float product19 = sum27 * g_terrainDataPS.atlasParams.x;
        float product20 = sum28 * g_terrainDataPS.atlasParams.y;
        float gradientX8 = ddx(product17);
        float gradientX9 = ddx(product18);
        float gradientX10 = ddx(product19);
        float gradientX11 = ddx(product20);
        float gradientY8 = ddy(product17);
        float gradientY9 = ddy(product18);
        float gradientY10 = ddy(product19);
        float gradientY11 = ddy(product20);
        float product21 = sum29 * g_terrainDataPS.atlasParams.x;
        float product22 = sum30 * g_terrainDataPS.atlasParams.y;
        float product23 = sum31 * g_terrainDataPS.atlasParams.x;
        float product24 = sum32 * g_terrainDataPS.atlasParams.y;
        float gradientX12 = ddx(product21);
        float gradientX13 = ddx(product22);
        float gradientX14 = ddx(product23);
        float gradientX15 = ddx(product24);
        float gradientY12 = ddy(product21);
        float gradientY13 = ddy(product22);
        float gradientY14 = ddy(product23);
        float gradientY15 = ddy(product24);
        float product25 = gradientX8 * 0.125;
        float product26 = gradientX9 * 0.125;
        float product27 = gradientX10 * 0.125;
        float product28 = gradientX11 * 0.125;
        float product29 = gradientY8 * 0.125;
        float product30 = gradientY9 * 0.125;
        float product31 = gradientY10 * 0.125;
        float product32 = gradientY11 * 0.125;
        float product33 = gradientX12 * 0.125;
        float product34 = gradientX13 * 0.125;
        float product35 = gradientX14 * 0.125;
        float product36 = gradientX15 * 0.125;
        float product37 = gradientY12 * 0.125;
        float product38 = gradientY13 * 0.125;
        float product39 = gradientY14 * 0.125;
        float product40 = gradientY15 * 0.125;
        float value = frac(sum25 * 0.125);
        float value1 = frac(sum27 * 0.125);
        float value2 = frac(sum29 * 0.125);
        float value3 = frac(sum31 * 0.125);
        float value4 = frac(sum25);
        float value5 = frac(sum27);
        float value6 = frac(sum29);
        float value7 = frac(sum31);
        albedoHeightMacroAtlasSample4 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product13) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), float2(product25, product26),
            float2(product29, product30));
        albedoHeightAtlasSample4 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value4 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum26) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), float2(gradientX8, gradientX9),
            float2(gradientY8, gradientY9));
        albedoHeightMacroAtlasSample5 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value1 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product14) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), float2(product27, product28),
            float2(product31, product32));
        albedoHeightAtlasSample5 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value5 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum28) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), float2(gradientX10, gradientX11),
            float2(gradientY10, gradientY11));
        albedoHeightMacroAtlasSample6 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value2 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product15) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), float2(product33, product34),
            float2(product37, product38));
        albedoHeightAtlasSample6 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value6 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum30) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), float2(gradientX12, gradientX13),
            float2(gradientY12, gradientY13));
        albedoHeightMacroAtlasSample7 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value3 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product16) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), float2(product35, product36),
            float2(product39, product40));
        albedoHeightAtlasSample7 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value7 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum32) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), float2(gradientX14, gradientX15),
            float2(gradientY14, gradientY15));
        ratio2 = product11 / dotProduct;
        ratio3 = product12 / dotProduct;
        product45 = ratio2.y * max(albedoHeightMacroAtlasSample4.w, 0.003921569);
        product46 = ratio2.x * max(albedoHeightMacroAtlasSample5.w, 0.003921569);
        product47 = ratio3.y * max(albedoHeightMacroAtlasSample6.w, 0.003921569);
        product48 = ratio3.x * max(albedoHeightMacroAtlasSample7.w, 0.003921569);
        value16 = max(albedoHeightAtlasSample4.w, 0.003921569);
        value17 = max(albedoHeightAtlasSample5.w, 0.003921569);
        value18 = max(albedoHeightAtlasSample6.w, 0.003921569);
        value19 = max(albedoHeightAtlasSample7.w, 0.003921569);
        product57 = ratio3.y * value18;
        product58 = ratio3.x * value19;
        value20 = max(ratio2.x * value17, ratio2.y * value16);
        if (BlendMode == 0)
        {
            blended4 = lerp(albedoHeightAtlasSample4.w, albedoHeightMacroAtlasSample4.w, input.texcoord3.y);
            blended5 = lerp(albedoHeightAtlasSample5.w, albedoHeightMacroAtlasSample5.w, input.texcoord3.y);
            sum37 = g_blockDataPS[1].blendMacroInfluence[0].x
                * (saturate(albedoHeightMacroAtlasSample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product)
                - albedoHeightMacroAtlasSample4.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample4.xyz;
            sum38 = g_blockDataPS[1].blendMacroInfluence[1].x
                * (saturate(albedoHeightMacroAtlasSample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product)
                - albedoHeightMacroAtlasSample5.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample5.xyz;
            sum39 = g_blockDataPS[1].blendMacroInfluence[2].x
                * (saturate(albedoHeightMacroAtlasSample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product)
                - albedoHeightMacroAtlasSample6.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample6.xyz;
            factor1 = saturate(albedoHeightMacroAtlasSample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product);
        }
        dotProduct1 += dot(float4(albedoHeightAtlasSample4.w, albedoHeightAtlasSample5.w, albedoHeightAtlasSample6.w,
            albedoHeightAtlasSample7.w), float4(product11.yx, product12.yx));
    }
    float2 ratio = product1 / dotProduct;
    float2 ratio1 = product2 / dotProduct;
    float product41 = ratio.y * max(albedoHeightMacroAtlasSample.w, 0.003921569);
    float product42 = ratio.x * max(albedoHeightMacroAtlasSample1.w, 0.003921569);
    float product43 = ratio1.y * max(albedoHeightMacroAtlasSample2.w, 0.003921569);
    float product44 = ratio1.x * max(albedoHeightMacroAtlasSample3.w, 0.003921569);
    float dotProduct2 = dot(float4(product41, product42, product43, product44), float4(1.0, 1.0, 1.0, 1.0));
    float product49 = ratio.y * value8;
    float product50 = ratio.x * value9;
    float product51 = ratio1.y * value10;
    float product52 = ratio1.x * value11;
    float product53 = value8 * ratio.y;
    float value12;
    if (BlockLayersCount == 1)
    {
        value12 = product53;
    }
    else
    {
        value12 = product49;
    }
    float product54 = value9 * ratio.x;
    float value13;
    if (BlockLayersCount == 1)
    {
        value13 = product54;
    }
    else
    {
        value13 = product50;
    }
    float product55 = value10 * ratio1.y;
    float value14;
    if (BlockLayersCount == 1)
    {
        value14 = product55;
    }
    else
    {
        value14 = product51;
    }
    float product56 = value11 * ratio1.x;
    float value21, product61, value15, product59, product62, product60;
    if (BlockLayersCount == 1)
    {
        value15 = product56;
    }
    else
    {
        value15 = product52;
        dotProduct2 += dot(float4(product45, product46, product47, product48), float4(1.0, 1.0, 1.0, 1.0));
        value21 = max(max(max(max(product56, product55), max(product54, product53)), 0.0),
            max(max(product58, product57), value20));
        product59 = ratio2.y * max(value16 * ratio2.y - value21 + 0.05, 0.0);
        product60 = ratio2.x * max(value17 * ratio2.x - value21 + 0.05, 0.0);
        product61 = ratio3.y * max(value18 * ratio3.y - value21 + 0.05, 0.0);
        product62 = ratio3.x * max(value19 * ratio3.x - value21 + 0.05, 0.0);
    }
    if (BlockLayersCount == 1)
    {
        value21 = max(max(max(product52, product51), max(product50, product49)), 0.0);
    }
    float product64 = ratio.y * max(value12 + 0.05 - value21, 0.0);
    float product65 = ratio.x * max(value13 + 0.05 - value21, 0.0);
    float product66 = ratio1.y * max(value14 + 0.05 - value21, 0.0);
    float product67 = ratio1.x * max(value15 + 0.05 - value21, 0.0);
    float dotProduct3 = dot(float4(product64, product65, product66, product67), float4(1.0, 1.0, 1.0, 1.0));
    float3 sum69;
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
        sum69 = globalAlbedoMapSample.xyz - sum40 * sum.x;
    }
    float blended10, blended11, blended12, blended13;
    uint value28;
    if (BlockLayersCount == 2)
    {
        dotProduct3 += dot(float4(product59, product60, product61, product62), float4(1.0, 1.0, 1.0, 1.0));
        blended10 = lerp(product59 / dotProduct3, product45 / dotProduct2, input.texcoord3.y);
        blended11 = lerp(product60 / dotProduct3, product46 / dotProduct2, input.texcoord3.y);
        blended12 = lerp(product61 / dotProduct3, product47 / dotProduct2, input.texcoord3.y);
        blended13 = lerp(product62 / dotProduct3, product48 / dotProduct2, input.texcoord3.y);
        bool condition4 = blended11 < blended10;
        bool condition5 = blended12 < blended10;
        bool condition6 = blended13 < blended10;
        uint value27 = blended13 < blended12 ? 2u : 3u;
        value28 = condition4 ? (condition5 ? (condition6 ? 0u : 3u) : value27) : blended12 < blended11
            ? (blended13 < blended11 ? 1u : 3u) : value27;
    }
    float blended6 = lerp(product64 / dotProduct3, product41 / dotProduct2, input.texcoord3.y);
    float blended7 = lerp(product65 / dotProduct3, product42 / dotProduct2, input.texcoord3.y);
    float blended8 = lerp(product66 / dotProduct3, product43 / dotProduct2, input.texcoord3.y);
    float blended9 = lerp(product67 / dotProduct3, product44 / dotProduct2, input.texcoord3.y);
    bool condition = blended7 < blended6;
    bool condition1 = blended8 < blended6;
    bool condition2 = blended9 < blended6;
    uint value24 = blended9 < blended8 ? 2u : 3u;
    uint value25 = condition ? (condition1 ? (condition2 ? 0u : 3u) : value24) : blended8 < blended7
        ? (blended9 < blended7 ? 1u : 3u) : value24;
    float dotProduct4 = dot(float4(blended6, blended7, blended8, blended9), fxo_table4_0[value25]);
    bool condition3 = 0.0 < dotProduct4;
    uint value26 = condition3 ? value25 : 0u;
    float3 sum45 = albedoHeightAtlasSample3.xyz * blended9
        + (albedoHeightAtlasSample2.xyz * blended8
        + (albedoHeightAtlasSample.xyz * blended6 + albedoHeightAtlasSample1.xyz * blended7));
    bool condition7, condition8, condition13;
    bool2 condition12;
    float sum54, value33, sum58, value37, value41, value42, product71, value39, value38, product75, value35, value34,
        product73, value40, product77, value36, sum60, sum59, sum56, sum55, sum61, sum57;
    float4 tileOffset23;
    uint value29, value32;
    if (BlockLayersCount == 2)
    {
        condition7 = (condition3 ? dotProduct4 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
            fxo_table4_0[value28]);
        value29 = condition7 ? value28 : value26;
        sum45 = albedoHeightAtlasSample7.xyz * blended13
            + (albedoHeightAtlasSample6.xyz * blended12
            + (albedoHeightAtlasSample5.xyz * blended11 + (albedoHeightAtlasSample4.xyz * blended10 + sum45)));
        value32 = (condition7 ? 32u : 0u) / 32u;
        float sum46 = dot(g_blockDataPS[value32].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum47 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum48 = dot(g_blockDataPS[value32].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum49 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float sum50 = dot(g_blockDataPS[value32].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum51 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum52 = dot(g_blockDataPS[value32].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum53 = 0.5 - dot(g_blockDataPS[value32].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float4 tileOffset01 = g_blockDataPS[value32].tileOffset01;
        sum54 = (g_terrainDataPS.atlasBorderSize.z * frac(sum46 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.x;
        sum55 = (g_terrainDataPS.atlasBorderSize.w * frac(sum47 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.y;
        sum56 = (g_terrainDataPS.atlasBorderSize.z * frac(sum48 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.z;
        sum57 = (g_terrainDataPS.atlasBorderSize.w * frac(sum49 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.w;
        value33 = frac(sum50 * 0.125);
        value34 = frac(sum51 * 0.125);
        value35 = frac(sum52 * 0.125);
        value36 = frac(sum53 * 0.125);
        tileOffset23 = g_blockDataPS[value32].tileOffset23;
        float product70 = sum46 * g_terrainDataPS.atlasParams.x;
        product71 = sum47 * g_terrainDataPS.atlasParams.y;
        float product72 = sum48 * g_terrainDataPS.atlasParams.x;
        product73 = sum49 * g_terrainDataPS.atlasParams.y;
        sum58 = (g_terrainDataPS.atlasBorderSize.z * frac(sum46) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.x;
        sum59 = (g_terrainDataPS.atlasBorderSize.w * frac(sum47) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.y;
        sum60 = (g_terrainDataPS.atlasBorderSize.z * frac(sum48) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.z;
        sum61 = (g_terrainDataPS.atlasBorderSize.w * frac(sum49) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.w;
        value37 = frac(sum50);
        value38 = frac(sum51);
        value39 = frac(sum52);
        value40 = frac(sum53);
        float product74 = sum50 * g_terrainDataPS.atlasParams.x;
        product75 = sum51 * g_terrainDataPS.atlasParams.y;
        float product76 = sum52 * g_terrainDataPS.atlasParams.x;
        product77 = sum53 * g_terrainDataPS.atlasParams.y;
        condition12 = value29 == uint2(1u, 2u);
        condition13 = value29 != 0u;
        value41 = condition13 ? (condition12.x ? ddx(product72) : condition12.y ? ddx(product74) : ddx(product76))
            : ddx(product70);
        value42 = condition13 ? (condition12.x ? ddy(product72) : condition12.y ? ddy(product74) : ddy(product76))
            : ddy(product70);
        if (BlendMode == 0)
        {
            condition8 = (condition7 ? 1 : false && condition3 ? -1 : 0) == 0;
        }
    }
    bool condition9;
    float value30, value57;
    float3 sum43, product68;
    if (BlendMode == 0)
    {
        float3 sum44 = (g_blockDataPS[0].blendMacroInfluence[3].x
            * (factor - albedoHeightMacroAtlasSample3.xyz * sum33) + sum33 * albedoHeightMacroAtlasSample3.xyz)
            * blended9 + (sum36 * blended8 + (sum34 * blended6 + blended7 * sum35));
        if (BlockLayersCount == 2)
        {
            sum44 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor1 - albedoHeightMacroAtlasSample7.xyz * sum33)
                + sum33 * albedoHeightMacroAtlasSample7.xyz) * blended13
                + (sum39 * blended12 + (sum38 * blended11 + (sum37 * blended10 + sum44)));
        }
        else
        {
            value30 = dot(float4(blended, blended1, blended2, blended3), fxo_table4_0[value26]);
        }
        if (BlockLayersCount == 2)
        {
            value30 = dot(float4(condition8 ? blended : blended4, condition8 ? blended1 : blended5, condition8
                ? blended2 : lerp(albedoHeightAtlasSample6.w, albedoHeightMacroAtlasSample6.w, input.texcoord3.y),
                condition8 ? blended3 : lerp(albedoHeightAtlasSample7.w, albedoHeightMacroAtlasSample7.w,
                input.texcoord3.y)), fxo_table4_0[value29]);
        }
        product68 = sum.x * sum44;
        if (BlockLayersCount == 1)
        {
            value57 = g_blockDataPS[0].tileColor[value26].w;
        }
        else
        {
            value57 = g_blockDataPS[value32].tileColor[value29].w;
        }
    }
    else
    {
        sum43 = albedoHeightMacroAtlasSample3.xyz * blended9
            + (albedoHeightMacroAtlasSample2.xyz * blended8
            + (albedoHeightMacroAtlasSample.xyz * blended6 + blended7 * albedoHeightMacroAtlasSample1.xyz));
        if (BlockLayersCount == 2)
        {
            value26 = value29 + (condition7 ? 4u : 0u);
            condition9 = value26 == 6u;
        }
    }
    bool condition11, condition10, condition14;
    float value46, value43;
    float3 value31;
    if (BlendMode == 1 || BlockLayersCount == 1)
    {
        condition11 = value26 == 2u;
        float albedoHeightAtlasW;
        if (BlendMode == 1)
        {
            if (BlockLayersCount == 1)
            {
                albedoHeightAtlasW = albedoHeightAtlasSample3.w;
            }
            else
            {
                albedoHeightAtlasW = value26 == 3u ? albedoHeightAtlasSample3.w : value26 == 4u
                    ? albedoHeightAtlasSample4.w : value26 == 5u ? albedoHeightAtlasSample5.w : condition9
                    ? albedoHeightAtlasSample6.w : albedoHeightAtlasSample7.w;
            }
        }
        condition10 = value26 == 1u;
        if (BlockLayersCount == 1)
        {
            condition14 = value26 != 0u;
            value42 = condition14 ? (condition10 ? gradientX2 : condition11 ? gradientX4 : gradientX6) : gradientX;
            value46 = condition14 ? (condition10 ? gradientY2 : condition11 ? gradientY4 : gradientY6) : gradientY;
        }
        if (BlendMode == 1)
        {
            float product69 = product
                * saturate((value26 == 0u ? albedoHeightAtlasSample.w : condition10 ? albedoHeightAtlasSample1.w
                : condition11 ? albedoHeightAtlasSample2.w : albedoHeightAtlasW) * 3.0);
            if (BlockLayersCount == 1)
            {
                value31 = lerp(sum43, sum45, product69);
            }
            else
            {
                value31 = lerp(albedoHeightMacroAtlasSample7.xyz * blended13
                    + (albedoHeightMacroAtlasSample6.xyz * blended12
                    + (albedoHeightMacroAtlasSample5.xyz * blended11
                    + (albedoHeightMacroAtlasSample4.xyz * blended10 + sum43))), sum45, product69);
            }
        }
        if (BlockLayersCount == 1)
        {
            value43 = condition14 ? (condition10 ? sum19 : condition11 ? sum21 : sum23) : sum17;
        }
    }
    float value44;
    if (BlockLayersCount == 2)
    {
        value43 = condition13 ? (condition12.x ? sum60 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.z * value37 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.x
            : (g_terrainDataPS.atlasBorderSize.z * value39 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.z) : sum58;
    }
    else
    {
        value44 = condition14 ? (condition10 ? sum20 : condition11 ? sum22 : sum24) : sum18;
    }
    float value45;
    if (BlockLayersCount == 2)
    {
        value44 = condition13 ? (condition12.x ? sum61 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.w * value38 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.y
            : (g_terrainDataPS.atlasBorderSize.w * value40 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.w) : sum59;
    }
    else
    {
        value41 = value42;
        value45 = condition14 ? (condition10 ? gradientX3 : condition11 ? gradientX5 : gradientX7) : gradientX1;
    }
    float value47;
    if (BlockLayersCount == 2)
    {
        value45 = condition13 ? (condition12.x ? ddx(product73) : condition12.y ? ddx(product75) : ddx(product77))
            : ddx(product71);
        value46 = value41;
    }
    else
    {
        value47 = value46;
    }
    float value48;
    if (BlockLayersCount == 2)
    {
        value47 = value42;
    }
    else
    {
        value48 = condition14 ? (condition10 ? gradientY3 : condition11 ? gradientY5 : gradientY7) : gradientY1;
    }
    float value49;
    if (BlockLayersCount == 2)
    {
        value48 = condition13 ? (condition12.x ? ddy(product73) : condition12.y ? ddy(product75) : ddy(product77))
            : ddy(product71);
    }
    else
    {
        value49 = condition14 ? (condition10 ? sum11 : condition11 ? sum13 : sum15) : sum9;
    }
    float value50;
    if (BlockLayersCount == 2)
    {
        value49 = condition13 ? (condition12.x ? sum56 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.z * value33 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.x
            : (g_terrainDataPS.atlasBorderSize.z * value35 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.z) : sum54;
    }
    else
    {
        value50 = condition14 ? (condition10 ? sum12 : condition11 ? sum14 : sum16) : sum10;
    }
    if (BlockLayersCount == 2)
    {
        value50 = condition13 ? (condition12.x ? sum57 : condition12.y
            ? (g_terrainDataPS.atlasBorderSize.w * value34 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.y
            : (g_terrainDataPS.atlasBorderSize.w * value36 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.w) : sum55;
    }
    float product78 = value42 * 0.125;
    float product79 = value45 * 0.125;
    float product80 = value46 * 0.125;
    float value51;
    if (BlockLayersCount == 1)
    {
        value51 = product78;
    }
    else
    {
        value51 = product80;
    }
    float value52;
    if (BlockLayersCount == 1)
    {
        value52 = product80;
    }
    else
    {
        value52 = product78;
    }
    float product81 = value48 * 0.125;
    float value53;
    if (BlockLayersCount == 1)
    {
        value53 = product81;
    }
    else
    {
        value53 = product79;
    }
    float value54;
    if (BlockLayersCount == 1)
    {
        value54 = product79;
    }
    else
    {
        value54 = product81;
    }
    float4 normalGlossAtlasSample = g_normalGlossAtlas.SampleGrad(SS_TILES_shared, float2(value43, value44),
        float2(value41, value45), float2(value47, value48));
    float2 sum62 = normalGlossAtlasSample.yw * 2.0 - 1.0;
    float value55 = sqrt(1.0 - min(dot(sum62.yx, sum62.yx), 1.0));
    float4 normalGlossMacroAtlasSample = g_normalGlossMacroAtlas.SampleGrad(SS_TILES_shared, float2(value49, value50),
        float2(value51, product79), float2(value52, product81));
    float2 sum63 = normalGlossMacroAtlasSample.yw * 2.0 - 1.0;
    float value56;
    if (BlockLayersCount == 1)
    {
        value56 = g_blockDataPS[0].blendMacroInfluence[value26].y;
    }
    else
    {
        value56 = g_blockDataPS[value32].blendMacroInfluence[value29].y;
    }
    float blended14 = lerp(min(1.0, value56), 1.0, sum33);
    float2 sum64 = normalGlossMacroAtlasSample.yw * 2.0 - 1.0;
    float sum65 = sqrt(1.0 - min(dot(sum63.yx, sum63.yx), 1.0)) - 1.0;
    float3 ratio4 = (product81 * ddx(input.texcoord0.xyz) - product79 * ddy(input.texcoord0.xyz))
        / (value51 * product81 - product79 * value52);
    float dotProduct5 = dot(float3(sum42, value23), ratio4.zxy);
    float3 direction = normalize(float3(ratio4.zx - sum42 * dotProduct5, ratio4.y - value23 * dotProduct5));
    float2 product82 = sum42 * direction.yz;
    float2 product83 = direction.xz * sum42.yx;
    float3 direction1 = normalize(float3(blended14 * sum64.yx + 0.0 + lerp(sum62.yx, 0.0, input.texcoord3.y),
        (blended14 * sum65 + 1.0) * lerp(value55, 1.0, input.texcoord3.y)));
    float sum66 = product78 * g_screen.x + product80 * g_screen.x;
    float sum67 = value54 * g_screen.y + value53 * g_screen.y;
    bool condition15 = 50000.0 < dot(float2(sum66, sum67), float2(sum66, sum67));
    float value58;
    if (BlockLayersCount == 1)
    {
        value58 = g_blockDataPS[0].blendMacroInfluence[value26].z;
    }
    else
    {
        value58 = g_blockDataPS[value32].blendMacroInfluence[value29].z;
    }
    float2 sum68 = (condition15 ? sum42
        : float2(dot(direction1, float3(direction.x, direction.y * value23 - product82.y, sum42.x)),
        dot(direction1, float3(direction.y, product83.y - value23 * direction.x, sum42.y)))) * 0.5 + 0.5;
    float3 value59;
    if (BlendMode == 0)
    {
        value59 = sum45 * product
            + (sum69 * saturate(sum41 + saturate((g_blendGlobalThreshold - value30) / g_blendGlobalThreshold))
            + product68);
    }
    else
    {
        value59 = lerp(value31, globalAlbedoMapSample.xyz, input.texcoord3.x);
    }
    if (g_hasHoles)
    {
        value59 = lerp(value59, float3(1.0, 0.0, 0.0), tex2D(g_holesMapSampler, input.texcoord4).x);
    }
    output.sv_target2.xyz = value59;
    float value60;
    if (BlendMode == 0)
    {
        value60 = saturate((normalGlossMacroAtlasSample.x - value57) * value58 + normalGlossAtlasSample.x);
    }
    else
    {
        value60 = max(normalGlossMacroAtlasSample.x * value58, normalGlossAtlasSample.x);
    }
    float2 blended15 = lerp(float2(value60, min(normalGlossAtlasSample.z, normalGlossMacroAtlasSample.z)),
        normalGlossMacroAtlasSample.xz, input.texcoord3.y);
    output.sv_target1 = float4(sum68.y,
        (condition15 ? value23 : dot(direction1, float3(direction.z, product83.x - product82.x, value23))) * 0.5 + 0.5,
        sum68.x, 1.0 - blended15.y);
    output.sv_target0 = float4(saturate(blended15.y * 3.0 - 2.0) * 0.23137255, blended15.x, max(product63, 0.6)
        * saturate(value22 - dotProduct1 * 0.4), 0.06666667);
    return output;
}


[domain("tri")]
fxo_tess_output_12 fxo_entry5(fxo_tess_patch_12 patchConstants, float3 domainLocation : SV_DomainLocation, const OutputPatch<fxo_tess_input_12, 3> vertices, uniform int BlockLayersCount)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    fxo_tess_output_12 stageVertex;
    float4 patch0 = 0;
    float4 patch1 = 0;
    float4 patch2 = 0;
    float4 patch3 = 0;
    float4 domainPoint = float4(domainLocation, 0.0f);
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (BlockLayersCount == 1) {
    }
    else {
        uint4 r5 = 0u;

        v0[0].xy = vertices[0].field0;
        v0[1].xy = vertices[1].field0;
        v0[2].xy = vertices[2].field0;
        v1[0].xyz = vertices[0].field1;
        v1[1].xyz = vertices[1].field1;
        v1[2].xyz = vertices[2].field1;
        v2[0].xyzw = vertices[0].field2;
        v2[1].xyzw = vertices[1].field2;
        v2[2].xyzw = vertices[2].field2;
        v3[0].xyz = vertices[0].field3;
        v3[1].xyz = vertices[1].field3;
        v3[2].xyz = vertices[2].field3;
        patch0.x = patchConstants.SV_TessFactor[0];
        patch1.x = patchConstants.SV_TessFactor[1];
        patch2.x = patchConstants.SV_TessFactor[2];
        patch3.x = patchConstants.SV_InsideTessFactor[0];

        precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v1[1].xyzx);
        uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
        precise float4 fxo_tmp_precise_s3 = mad(v1[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
        uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
        precise float4 fxo_tmp_precise_s5 = mad(v1[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
        uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
        uint4 fxo_tmp_ssa_s7 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[0].x, g_blockDataPS[0].layerUProjection[0].y, g_blockDataPS[0].layerUProjection[0].z, g_blockDataPS[0].layerUProjection[0].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s8 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[0].x, g_blockDataPS[0].layerVProjection[0].y, g_blockDataPS[0].layerVProjection[0].z, g_blockDataPS[0].layerVProjection[0].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s9 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[1].x, g_blockDataPS[0].layerUProjection[1].y, g_blockDataPS[0].layerUProjection[1].z, g_blockDataPS[0].layerUProjection[1].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s10 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[1].x, g_blockDataPS[0].layerVProjection[1].y, g_blockDataPS[0].layerVProjection[1].z, g_blockDataPS[0].layerVProjection[1].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s11 = mad(asfloat(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s10.w)), float4(1.0f, -1.0f, 1.0f, -1.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        precise float4 fxo_tmp_precise_s12 = (fxo_tmp_precise_s11 * float4(0.125f, 0.125f, 0.125f, 0.125f));
        uint4 fxo_tmp_ssa_s13 = asuint((frac(fxo_tmp_precise_s11)));
        precise float4 fxo_tmp_precise_s14 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s13), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s15 = mad(fxo_tmp_precise_s14, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset01.x, g_blockDataPS[0].tileOffset01.y, g_blockDataPS[0].tileOffset01.z, g_blockDataPS[0].tileOffset01.w));
        uint4 fxo_tmp_ssa_s16 = asuint((frac(fxo_tmp_precise_s12)));
        precise float4 fxo_tmp_precise_s17 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s16), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s18 = mad(fxo_tmp_precise_s17, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset01.x, g_blockDataPS[0].tileOffset01.y, g_blockDataPS[0].tileOffset01.z, g_blockDataPS[0].tileOffset01.w));
        uint4 fxo_tmp_ssa_s19 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s18).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s20 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s18).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s21 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x)))));
        precise float4 fxo_tmp_precise_s22 = (asfloat(uint4(fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x)) * float4(g_blockDataPS[0].macroDisplacement[1].x, g_blockDataPS[0].macroDisplacement[1].y, g_blockDataPS[0].macroDisplacement[1].z, g_blockDataPS[0].macroDisplacement[1].w).zzzz);
        uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
        uint fxo_tmp_expr_s24 = asuint(fxo_tmp_ssa_s23).x;
        uint4 fxo_tmp_ssa_s25 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24)))));
        uint4 fxo_tmp_ssa_s26 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)), float4(g_blockDataPS[0].macroDisplacement[1].x, g_blockDataPS[0].macroDisplacement[1].y, g_blockDataPS[0].macroDisplacement[1].z, g_blockDataPS[0].macroDisplacement[1].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[1].x, g_blockDataPS[0].macroDisplacement[1].y, g_blockDataPS[0].macroDisplacement[1].z, g_blockDataPS[0].macroDisplacement[1].w).yyyy);
        uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
        uint4 fxo_tmp_ssa_s29 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w)))));
        precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * float4(g_blockDataPS[0].macroDisplacement[0].x, g_blockDataPS[0].macroDisplacement[0].y, g_blockDataPS[0].macroDisplacement[0].z, g_blockDataPS[0].macroDisplacement[0].w).zzzz);
        uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
        uint fxo_tmp_expr_s32 = asuint(fxo_tmp_ssa_s31).w;
        uint4 fxo_tmp_ssa_s33 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s32, fxo_tmp_expr_s32, fxo_tmp_expr_s32, fxo_tmp_expr_s32)))));
        uint4 fxo_tmp_ssa_s34 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s35 = mad(asfloat(uint4(fxo_tmp_ssa_s34.w, fxo_tmp_ssa_s34.w, fxo_tmp_ssa_s34.w, fxo_tmp_ssa_s34.w)), float4(g_blockDataPS[0].macroDisplacement[0].x, g_blockDataPS[0].macroDisplacement[0].y, g_blockDataPS[0].macroDisplacement[0].z, g_blockDataPS[0].macroDisplacement[0].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[0].x, g_blockDataPS[0].macroDisplacement[0].y, g_blockDataPS[0].macroDisplacement[0].z, g_blockDataPS[0].macroDisplacement[0].w).yyyy);
        uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
        uint4 fxo_tmp_ssa_s37 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[2].x, g_blockDataPS[0].layerUProjection[2].y, g_blockDataPS[0].layerUProjection[2].z, g_blockDataPS[0].layerUProjection[2].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s38 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[2].x, g_blockDataPS[0].layerVProjection[2].y, g_blockDataPS[0].layerVProjection[2].z, g_blockDataPS[0].layerVProjection[2].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s39 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[3].x, g_blockDataPS[0].layerUProjection[3].y, g_blockDataPS[0].layerUProjection[3].z, g_blockDataPS[0].layerUProjection[3].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s40 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[3].x, g_blockDataPS[0].layerVProjection[3].y, g_blockDataPS[0].layerVProjection[3].z, g_blockDataPS[0].layerVProjection[3].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s41 = mad(asfloat(uint4(fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s38.y, fxo_tmp_ssa_s39.z, fxo_tmp_ssa_s40.w)), float4(1.0f, -1.0f, 1.0f, -1.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        precise float4 fxo_tmp_precise_s42 = (fxo_tmp_precise_s41 * float4(0.125f, 0.125f, 0.125f, 0.125f));
        uint4 fxo_tmp_ssa_s43 = asuint((frac(fxo_tmp_precise_s41)));
        precise float4 fxo_tmp_precise_s44 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s43), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s45 = mad(fxo_tmp_precise_s44, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset23.x, g_blockDataPS[0].tileOffset23.y, g_blockDataPS[0].tileOffset23.z, g_blockDataPS[0].tileOffset23.w));
        uint4 fxo_tmp_ssa_s46 = asuint((frac(fxo_tmp_precise_s42)));
        precise float4 fxo_tmp_precise_s47 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s46), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s48 = mad(fxo_tmp_precise_s47, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset23.x, g_blockDataPS[0].tileOffset23.y, g_blockDataPS[0].tileOffset23.z, g_blockDataPS[0].tileOffset23.w));
        uint4 fxo_tmp_ssa_s49 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s48).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s50 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s48).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s51 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x)))));
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x)) * float4(g_blockDataPS[0].macroDisplacement[3].x, g_blockDataPS[0].macroDisplacement[3].y, g_blockDataPS[0].macroDisplacement[3].z, g_blockDataPS[0].macroDisplacement[3].w).zzzz);
        uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
        uint fxo_tmp_expr_s54 = asuint(fxo_tmp_ssa_s53).x;
        uint4 fxo_tmp_ssa_s55 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54)))));
        uint4 fxo_tmp_ssa_s56 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s57 = mad(asfloat(uint4(fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x)), float4(g_blockDataPS[0].macroDisplacement[3].x, g_blockDataPS[0].macroDisplacement[3].y, g_blockDataPS[0].macroDisplacement[3].z, g_blockDataPS[0].macroDisplacement[3].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[3].x, g_blockDataPS[0].macroDisplacement[3].y, g_blockDataPS[0].macroDisplacement[3].z, g_blockDataPS[0].macroDisplacement[3].w).yyyy);
        uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
        uint4 fxo_tmp_ssa_s59 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s49.w, fxo_tmp_ssa_s49.w, fxo_tmp_ssa_s49.w, fxo_tmp_ssa_s49.w)))));
        precise float4 fxo_tmp_precise_s60 = (asfloat(uint4(fxo_tmp_ssa_s59.w, fxo_tmp_ssa_s59.w, fxo_tmp_ssa_s59.w, fxo_tmp_ssa_s59.w)) * float4(g_blockDataPS[0].macroDisplacement[2].x, g_blockDataPS[0].macroDisplacement[2].y, g_blockDataPS[0].macroDisplacement[2].z, g_blockDataPS[0].macroDisplacement[2].w).zzzz);
        uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
        uint fxo_tmp_expr_s62 = asuint(fxo_tmp_ssa_s61).w;
        uint4 fxo_tmp_ssa_s63 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s62, fxo_tmp_expr_s62, fxo_tmp_expr_s62, fxo_tmp_expr_s62)))));
        uint4 fxo_tmp_ssa_s64 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s63.w, fxo_tmp_ssa_s63.w, fxo_tmp_ssa_s63.w, fxo_tmp_ssa_s63.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(fxo_tmp_ssa_s64.w, fxo_tmp_ssa_s64.w, fxo_tmp_ssa_s64.w, fxo_tmp_ssa_s64.w)), float4(g_blockDataPS[0].macroDisplacement[2].x, g_blockDataPS[0].macroDisplacement[2].y, g_blockDataPS[0].macroDisplacement[2].z, g_blockDataPS[0].macroDisplacement[2].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[2].x, g_blockDataPS[0].macroDisplacement[2].y, g_blockDataPS[0].macroDisplacement[2].z, g_blockDataPS[0].macroDisplacement[2].w).yyyy);
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        uint4 fxo_tmp_ssa_s67 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s15).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s68 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s15).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s69 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x)))));
        precise float4 fxo_tmp_precise_s70 = (asfloat(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)) * float4(g_blockDataPS[0].microDisplacement[1].x, g_blockDataPS[0].microDisplacement[1].y, g_blockDataPS[0].microDisplacement[1].z, g_blockDataPS[0].microDisplacement[1].w).zzzz);
        uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
        uint fxo_tmp_expr_s72 = asuint(fxo_tmp_ssa_s71).x;
        uint4 fxo_tmp_ssa_s73 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s72, fxo_tmp_expr_s72, fxo_tmp_expr_s72, fxo_tmp_expr_s72)))));
        uint4 fxo_tmp_ssa_s74 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s73.x, fxo_tmp_ssa_s73.x, fxo_tmp_ssa_s73.x, fxo_tmp_ssa_s73.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s75 = mad(asfloat(uint4(fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x)), float4(g_blockDataPS[0].microDisplacement[1].x, g_blockDataPS[0].microDisplacement[1].y, g_blockDataPS[0].microDisplacement[1].z, g_blockDataPS[0].microDisplacement[1].w).xxxx, float4(g_blockDataPS[0].microDisplacement[1].x, g_blockDataPS[0].microDisplacement[1].y, g_blockDataPS[0].microDisplacement[1].z, g_blockDataPS[0].microDisplacement[1].w).yyyy);
        uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
        uint4 fxo_tmp_ssa_s77 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s67.w, fxo_tmp_ssa_s67.w, fxo_tmp_ssa_s67.w, fxo_tmp_ssa_s67.w)))));
        precise float4 fxo_tmp_precise_s78 = (asfloat(uint4(fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w)) * float4(g_blockDataPS[0].microDisplacement[0].x, g_blockDataPS[0].microDisplacement[0].y, g_blockDataPS[0].microDisplacement[0].z, g_blockDataPS[0].microDisplacement[0].w).zzzz);
        uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
        uint fxo_tmp_expr_s80 = asuint(fxo_tmp_ssa_s79).w;
        uint4 fxo_tmp_ssa_s81 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s80, fxo_tmp_expr_s80, fxo_tmp_expr_s80, fxo_tmp_expr_s80)))));
        uint4 fxo_tmp_ssa_s82 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s83 = mad(asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)), float4(g_blockDataPS[0].microDisplacement[0].x, g_blockDataPS[0].microDisplacement[0].y, g_blockDataPS[0].microDisplacement[0].z, g_blockDataPS[0].microDisplacement[0].w).xxxx, float4(g_blockDataPS[0].microDisplacement[0].x, g_blockDataPS[0].microDisplacement[0].y, g_blockDataPS[0].microDisplacement[0].z, g_blockDataPS[0].microDisplacement[0].w).yyyy);
        uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
        uint4 fxo_tmp_ssa_s85 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s45).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s86 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s45).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s87 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x)))));
        precise float4 fxo_tmp_precise_s88 = (asfloat(uint4(fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x)) * float4(g_blockDataPS[0].microDisplacement[3].x, g_blockDataPS[0].microDisplacement[3].y, g_blockDataPS[0].microDisplacement[3].z, g_blockDataPS[0].microDisplacement[3].w).zzzz);
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        uint fxo_tmp_expr_s90 = asuint(fxo_tmp_ssa_s89).x;
        uint4 fxo_tmp_ssa_s91 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s90, fxo_tmp_expr_s90, fxo_tmp_expr_s90, fxo_tmp_expr_s90)))));
        uint4 fxo_tmp_ssa_s92 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s93 = mad(asfloat(uint4(fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x)), float4(g_blockDataPS[0].microDisplacement[3].x, g_blockDataPS[0].microDisplacement[3].y, g_blockDataPS[0].microDisplacement[3].z, g_blockDataPS[0].microDisplacement[3].w).xxxx, float4(g_blockDataPS[0].microDisplacement[3].x, g_blockDataPS[0].microDisplacement[3].y, g_blockDataPS[0].microDisplacement[3].z, g_blockDataPS[0].microDisplacement[3].w).yyyy);
        uint4 fxo_tmp_ssa_s94 = asuint((fxo_tmp_precise_s93));
        uint4 fxo_tmp_ssa_s95 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s85.w, fxo_tmp_ssa_s85.w, fxo_tmp_ssa_s85.w, fxo_tmp_ssa_s85.w)))));
        precise float4 fxo_tmp_precise_s96 = (asfloat(uint4(fxo_tmp_ssa_s95.w, fxo_tmp_ssa_s95.w, fxo_tmp_ssa_s95.w, fxo_tmp_ssa_s95.w)) * float4(g_blockDataPS[0].microDisplacement[2].x, g_blockDataPS[0].microDisplacement[2].y, g_blockDataPS[0].microDisplacement[2].z, g_blockDataPS[0].microDisplacement[2].w).zzzz);
        uint4 fxo_tmp_ssa_s97 = asuint((fxo_tmp_precise_s96));
        uint fxo_tmp_expr_s98 = asuint(fxo_tmp_ssa_s97).w;
        uint4 fxo_tmp_ssa_s99 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98)))));
        uint4 fxo_tmp_ssa_s100 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s99.w, fxo_tmp_ssa_s99.w, fxo_tmp_ssa_s99.w, fxo_tmp_ssa_s99.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s101 = mad(asfloat(uint4(fxo_tmp_ssa_s100.w, fxo_tmp_ssa_s100.w, fxo_tmp_ssa_s100.w, fxo_tmp_ssa_s100.w)), float4(g_blockDataPS[0].microDisplacement[2].x, g_blockDataPS[0].microDisplacement[2].y, g_blockDataPS[0].microDisplacement[2].z, g_blockDataPS[0].microDisplacement[2].w).xxxx, float4(g_blockDataPS[0].microDisplacement[2].x, g_blockDataPS[0].microDisplacement[2].y, g_blockDataPS[0].microDisplacement[2].z, g_blockDataPS[0].microDisplacement[2].w).yyyy);
        uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
        precise float4 fxo_tmp_precise_s103 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).x, asuint(fxo_tmp_ssa_s28).y, asuint(fxo_tmp_ssa_s66).z, asuint(fxo_tmp_ssa_s58).w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s84).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s94).w)));
        uint4 fxo_tmp_ssa_s104 = asuint((max(fxo_tmp_precise_s103, float4(-1.0f, -1.0f, -1.0f, -1.0f))));
        uint4 fxo_tmp_ssa_s105 = asuint((min(asfloat(fxo_tmp_ssa_s104), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        precise float4 fxo_tmp_precise_s106 = (domainPoint.yyyy * v0[1].xyxx);
        uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
        precise float4 fxo_tmp_precise_s108 = mad(v0[0].xyxx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s107).x, asuint(fxo_tmp_ssa_s107).y, asuint(fxo_tmp_ssa_s107).x, asuint(fxo_tmp_ssa_s107).x)));
        uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
        precise float4 fxo_tmp_precise_s110 = mad(v0[2].xyxx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s109).x, asuint(fxo_tmp_ssa_s109).y, asuint(fxo_tmp_ssa_s109).x, asuint(fxo_tmp_ssa_s109).x)));
        uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
        uint4 fxo_tmp_ssa_s112 = asuint((tex2Dlod(g_blendMapSampler0Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).y, asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).x)).xy, 0.0f, (0.0f).xxxx.x)).wyxz));
        uint4 fxo_tmp_ssa_s113 = asuint((tex2Dlod(g_blendMapSampler1Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).y, asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).x)).xy, 0.0f, (0.0f).xxxx.x)).xzwy));
        precise float4 fxo_tmp_precise_s114 = (asfloat(uint4(fxo_tmp_ssa_s112.x, fxo_tmp_ssa_s112.y, fxo_tmp_ssa_s113.z, fxo_tmp_ssa_s113.w)) * float4(g_blockDataPS[0].layerMask.x, g_blockDataPS[0].layerMask.y, g_blockDataPS[0].layerMask.z, g_blockDataPS[0].layerMask.w));
        uint4 fxo_tmp_ssa_s150 = asuint((dot(float4(g_blockDataPS[1].layerUProjection[0].x, g_blockDataPS[1].layerUProjection[0].y, g_blockDataPS[1].layerUProjection[0].z, g_blockDataPS[1].layerUProjection[0].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s151 = asuint((dot(float4(g_blockDataPS[1].layerVProjection[0].x, g_blockDataPS[1].layerVProjection[0].y, g_blockDataPS[1].layerVProjection[0].z, g_blockDataPS[1].layerVProjection[0].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s152 = asuint((dot(float4(g_blockDataPS[1].layerUProjection[1].x, g_blockDataPS[1].layerUProjection[1].y, g_blockDataPS[1].layerUProjection[1].z, g_blockDataPS[1].layerUProjection[1].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s153 = asuint((dot(float4(g_blockDataPS[1].layerVProjection[1].x, g_blockDataPS[1].layerVProjection[1].y, g_blockDataPS[1].layerVProjection[1].z, g_blockDataPS[1].layerVProjection[1].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s154 = mad(asfloat(uint4(fxo_tmp_ssa_s150.x, fxo_tmp_ssa_s151.y, fxo_tmp_ssa_s152.z, fxo_tmp_ssa_s153.w)), float4(1.0f, -1.0f, 1.0f, -1.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        precise float4 fxo_tmp_precise_s155 = (fxo_tmp_precise_s154 * float4(0.125f, 0.125f, 0.125f, 0.125f));
        uint4 fxo_tmp_ssa_s156 = asuint((frac(fxo_tmp_precise_s154)));
        precise float4 fxo_tmp_precise_s157 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s156), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s158 = mad(fxo_tmp_precise_s157, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[1].tileOffset01.x, g_blockDataPS[1].tileOffset01.y, g_blockDataPS[1].tileOffset01.z, g_blockDataPS[1].tileOffset01.w));
        uint4 fxo_tmp_ssa_s159 = asuint((frac(fxo_tmp_precise_s155)));
        precise float4 fxo_tmp_precise_s160 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s159), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s161 = mad(fxo_tmp_precise_s160, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[1].tileOffset01.x, g_blockDataPS[1].tileOffset01.y, g_blockDataPS[1].tileOffset01.z, g_blockDataPS[1].tileOffset01.w));
        uint4 fxo_tmp_ssa_s162 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s161).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xywz));
        uint4 fxo_tmp_ssa_s163 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s161).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s164 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w)))));
        precise float4 fxo_tmp_precise_s165 = (asfloat(uint4(fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w)) * float4(g_blockDataPS[1].macroDisplacement[1].x, g_blockDataPS[1].macroDisplacement[1].y, g_blockDataPS[1].macroDisplacement[1].z, g_blockDataPS[1].macroDisplacement[1].w).zzzz);
        uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
        uint fxo_tmp_expr_s167 = asuint(fxo_tmp_ssa_s166).w;
        uint4 fxo_tmp_ssa_s168 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s167, fxo_tmp_expr_s167, fxo_tmp_expr_s167, fxo_tmp_expr_s167)))));
        uint4 fxo_tmp_ssa_s169 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s168.w, fxo_tmp_ssa_s168.w, fxo_tmp_ssa_s168.w, fxo_tmp_ssa_s168.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s170 = mad(asfloat(uint4(fxo_tmp_ssa_s169.w, fxo_tmp_ssa_s169.w, fxo_tmp_ssa_s169.w, fxo_tmp_ssa_s169.w)), float4(g_blockDataPS[1].macroDisplacement[1].x, g_blockDataPS[1].macroDisplacement[1].y, g_blockDataPS[1].macroDisplacement[1].z, g_blockDataPS[1].macroDisplacement[1].w).xxxx, float4(g_blockDataPS[1].macroDisplacement[1].x, g_blockDataPS[1].macroDisplacement[1].y, g_blockDataPS[1].macroDisplacement[1].z, g_blockDataPS[1].macroDisplacement[1].w).yyyy);
        uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
        uint4 fxo_tmp_ssa_s172 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s162.z, fxo_tmp_ssa_s162.z, fxo_tmp_ssa_s162.z, fxo_tmp_ssa_s162.z)))));
        precise float4 fxo_tmp_precise_s173 = (asfloat(uint4(fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s172.z)) * float4(g_blockDataPS[1].macroDisplacement[0].x, g_blockDataPS[1].macroDisplacement[0].y, g_blockDataPS[1].macroDisplacement[0].z, g_blockDataPS[1].macroDisplacement[0].w).zzzz);
        uint4 fxo_tmp_ssa_s174 = asuint((fxo_tmp_precise_s173));
        uint4 fxo_tmp_expr_s175 = asuint(fxo_tmp_ssa_s174);
        uint4 fxo_tmp_ssa_s176 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s175.z, fxo_tmp_expr_s175.z, fxo_tmp_expr_s175.z, fxo_tmp_expr_s175.z)))));
        uint4 fxo_tmp_ssa_s177 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s176.z, fxo_tmp_ssa_s176.z, fxo_tmp_ssa_s176.z, fxo_tmp_ssa_s176.z)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s178 = mad(asfloat(uint4(fxo_tmp_ssa_s177.z, fxo_tmp_ssa_s177.z, fxo_tmp_ssa_s177.z, fxo_tmp_ssa_s177.z)), float4(g_blockDataPS[1].macroDisplacement[0].x, g_blockDataPS[1].macroDisplacement[0].y, g_blockDataPS[1].macroDisplacement[0].z, g_blockDataPS[1].macroDisplacement[0].w).xxxx, float4(g_blockDataPS[1].macroDisplacement[0].x, g_blockDataPS[1].macroDisplacement[0].y, g_blockDataPS[1].macroDisplacement[0].z, g_blockDataPS[1].macroDisplacement[0].w).yyyy);
        uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
        uint4 fxo_tmp_ssa_s180 = asuint((dot(float4(g_blockDataPS[1].layerUProjection[2].x, g_blockDataPS[1].layerUProjection[2].y, g_blockDataPS[1].layerUProjection[2].z, g_blockDataPS[1].layerUProjection[2].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s181 = asuint((dot(float4(g_blockDataPS[1].layerVProjection[2].x, g_blockDataPS[1].layerVProjection[2].y, g_blockDataPS[1].layerVProjection[2].z, g_blockDataPS[1].layerVProjection[2].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s182 = asuint((dot(float4(g_blockDataPS[1].layerUProjection[3].x, g_blockDataPS[1].layerUProjection[3].y, g_blockDataPS[1].layerUProjection[3].z, g_blockDataPS[1].layerUProjection[3].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s183 = asuint((dot(float4(g_blockDataPS[1].layerVProjection[3].x, g_blockDataPS[1].layerVProjection[3].y, g_blockDataPS[1].layerVProjection[3].z, g_blockDataPS[1].layerVProjection[3].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s184 = mad(asfloat(uint4(fxo_tmp_ssa_s180.x, fxo_tmp_ssa_s181.y, fxo_tmp_ssa_s182.z, fxo_tmp_ssa_s183.w)), float4(1.0f, -1.0f, 1.0f, -1.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        precise float4 fxo_tmp_precise_s185 = (fxo_tmp_precise_s184 * float4(0.125f, 0.125f, 0.125f, 0.125f));
        uint4 fxo_tmp_ssa_s186 = asuint((frac(fxo_tmp_precise_s184)));
        precise float4 fxo_tmp_precise_s187 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s186), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s188 = mad(fxo_tmp_precise_s187, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[1].tileOffset23.x, g_blockDataPS[1].tileOffset23.y, g_blockDataPS[1].tileOffset23.z, g_blockDataPS[1].tileOffset23.w));
        uint4 fxo_tmp_ssa_s189 = asuint((frac(fxo_tmp_precise_s185)));
        precise float4 fxo_tmp_precise_s190 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s189), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s191 = mad(fxo_tmp_precise_s190, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[1].tileOffset23.x, g_blockDataPS[1].tileOffset23.y, g_blockDataPS[1].tileOffset23.z, g_blockDataPS[1].tileOffset23.w));
        uint4 fxo_tmp_ssa_s192 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s191).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xywz));
        uint4 fxo_tmp_ssa_s193 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s191).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s194 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s193.w, fxo_tmp_ssa_s193.w, fxo_tmp_ssa_s193.w, fxo_tmp_ssa_s193.w)))));
        precise float4 fxo_tmp_precise_s195 = (asfloat(uint4(fxo_tmp_ssa_s194.w, fxo_tmp_ssa_s194.w, fxo_tmp_ssa_s194.w, fxo_tmp_ssa_s194.w)) * float4(g_blockDataPS[1].macroDisplacement[3].x, g_blockDataPS[1].macroDisplacement[3].y, g_blockDataPS[1].macroDisplacement[3].z, g_blockDataPS[1].macroDisplacement[3].w).zzzz);
        uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
        uint fxo_tmp_expr_s197 = asuint(fxo_tmp_ssa_s196).w;
        uint4 fxo_tmp_ssa_s198 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197)))));
        uint4 fxo_tmp_ssa_s199 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w, fxo_tmp_ssa_s198.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s200 = mad(asfloat(uint4(fxo_tmp_ssa_s199.w, fxo_tmp_ssa_s199.w, fxo_tmp_ssa_s199.w, fxo_tmp_ssa_s199.w)), float4(g_blockDataPS[1].macroDisplacement[3].x, g_blockDataPS[1].macroDisplacement[3].y, g_blockDataPS[1].macroDisplacement[3].z, g_blockDataPS[1].macroDisplacement[3].w).xxxx, float4(g_blockDataPS[1].macroDisplacement[3].x, g_blockDataPS[1].macroDisplacement[3].y, g_blockDataPS[1].macroDisplacement[3].z, g_blockDataPS[1].macroDisplacement[3].w).yyyy);
        uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
        uint4 fxo_tmp_ssa_s202 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s192.z, fxo_tmp_ssa_s192.z, fxo_tmp_ssa_s192.z, fxo_tmp_ssa_s192.z)))));
        precise float4 fxo_tmp_precise_s203 = (asfloat(uint4(fxo_tmp_ssa_s202.z, fxo_tmp_ssa_s202.z, fxo_tmp_ssa_s202.z, fxo_tmp_ssa_s202.z)) * float4(g_blockDataPS[1].macroDisplacement[2].x, g_blockDataPS[1].macroDisplacement[2].y, g_blockDataPS[1].macroDisplacement[2].z, g_blockDataPS[1].macroDisplacement[2].w).zzzz);
        uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
        uint fxo_tmp_expr_s205 = asuint(fxo_tmp_ssa_s204).z;
        uint4 fxo_tmp_ssa_s206 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s205, fxo_tmp_expr_s205, fxo_tmp_expr_s205, fxo_tmp_expr_s205)))));
        uint4 fxo_tmp_ssa_s207 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s206.z, fxo_tmp_ssa_s206.z, fxo_tmp_ssa_s206.z, fxo_tmp_ssa_s206.z)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s208 = mad(asfloat(uint4(fxo_tmp_ssa_s207.z, fxo_tmp_ssa_s207.z, fxo_tmp_ssa_s207.z, fxo_tmp_ssa_s207.z)), float4(g_blockDataPS[1].macroDisplacement[2].x, g_blockDataPS[1].macroDisplacement[2].y, g_blockDataPS[1].macroDisplacement[2].z, g_blockDataPS[1].macroDisplacement[2].w).xxxx, float4(g_blockDataPS[1].macroDisplacement[2].x, g_blockDataPS[1].macroDisplacement[2].y, g_blockDataPS[1].macroDisplacement[2].z, g_blockDataPS[1].macroDisplacement[2].w).yyyy);
        uint4 fxo_tmp_ssa_s209 = asuint((fxo_tmp_precise_s208));
        uint4 fxo_tmp_ssa_s210 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s158).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s211 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(uint4(asuint(fxo_tmp_precise_s158).z, asuint(fxo_tmp_precise_s158).w, asuint(fxo_tmp_precise_s158).z, asuint(fxo_tmp_precise_s158).z)).xy, 0.0f, (0.0f).xxxx.x)).xwyz));
        uint4 fxo_tmp_ssa_s212 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s211.y, fxo_tmp_ssa_s211.y, fxo_tmp_ssa_s211.y, fxo_tmp_ssa_s211.y)))));
        precise float4 fxo_tmp_precise_s213 = (asfloat(uint4(fxo_tmp_ssa_s212.y, fxo_tmp_ssa_s212.y, fxo_tmp_ssa_s212.y, fxo_tmp_ssa_s212.y)) * float4(g_blockDataPS[1].microDisplacement[1].x, g_blockDataPS[1].microDisplacement[1].y, g_blockDataPS[1].microDisplacement[1].z, g_blockDataPS[1].microDisplacement[1].w).zzzz);
        uint4 fxo_tmp_ssa_s214 = asuint((fxo_tmp_precise_s213));
        uint fxo_tmp_expr_s215 = asuint(fxo_tmp_ssa_s214).y;
        uint4 fxo_tmp_ssa_s216 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s215, fxo_tmp_expr_s215, fxo_tmp_expr_s215, fxo_tmp_expr_s215)))));
        uint4 fxo_tmp_ssa_s217 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s216.y, fxo_tmp_ssa_s216.y, fxo_tmp_ssa_s216.y, fxo_tmp_ssa_s216.y)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s218 = mad(asfloat(uint4(fxo_tmp_ssa_s217.y, fxo_tmp_ssa_s217.y, fxo_tmp_ssa_s217.y, fxo_tmp_ssa_s217.y)), float4(g_blockDataPS[1].microDisplacement[1].x, g_blockDataPS[1].microDisplacement[1].y, g_blockDataPS[1].microDisplacement[1].z, g_blockDataPS[1].microDisplacement[1].w).xxxx, float4(g_blockDataPS[1].microDisplacement[1].x, g_blockDataPS[1].microDisplacement[1].y, g_blockDataPS[1].microDisplacement[1].z, g_blockDataPS[1].microDisplacement[1].w).yyyy);
        uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
        uint4 fxo_tmp_ssa_s220 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s210.x, fxo_tmp_ssa_s210.x, fxo_tmp_ssa_s210.x, fxo_tmp_ssa_s210.x)))));
        precise float4 fxo_tmp_precise_s221 = (asfloat(uint4(fxo_tmp_ssa_s220.x, fxo_tmp_ssa_s220.x, fxo_tmp_ssa_s220.x, fxo_tmp_ssa_s220.x)) * float4(g_blockDataPS[1].microDisplacement[0].x, g_blockDataPS[1].microDisplacement[0].y, g_blockDataPS[1].microDisplacement[0].z, g_blockDataPS[1].microDisplacement[0].w).zzzz);
        uint4 fxo_tmp_ssa_s222 = asuint((fxo_tmp_precise_s221));
        uint fxo_tmp_expr_s223 = asuint(fxo_tmp_ssa_s222).x;
        uint4 fxo_tmp_ssa_s224 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s223, fxo_tmp_expr_s223, fxo_tmp_expr_s223, fxo_tmp_expr_s223)))));
        uint4 fxo_tmp_ssa_s225 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s224.x, fxo_tmp_ssa_s224.x, fxo_tmp_ssa_s224.x, fxo_tmp_ssa_s224.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s226 = mad(asfloat(uint4(fxo_tmp_ssa_s225.x, fxo_tmp_ssa_s225.x, fxo_tmp_ssa_s225.x, fxo_tmp_ssa_s225.x)), float4(g_blockDataPS[1].microDisplacement[0].x, g_blockDataPS[1].microDisplacement[0].y, g_blockDataPS[1].microDisplacement[0].z, g_blockDataPS[1].microDisplacement[0].w).xxxx, float4(g_blockDataPS[1].microDisplacement[0].x, g_blockDataPS[1].microDisplacement[0].y, g_blockDataPS[1].microDisplacement[0].z, g_blockDataPS[1].microDisplacement[0].w).yyyy);
        uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
        uint4 fxo_tmp_ssa_s228 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s188).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s229 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s188).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xwyz));
        uint4 fxo_tmp_ssa_s230 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s229.y, fxo_tmp_ssa_s229.y, fxo_tmp_ssa_s229.y, fxo_tmp_ssa_s229.y)))));
        precise float4 fxo_tmp_precise_s231 = (asfloat(uint4(fxo_tmp_ssa_s230.y, fxo_tmp_ssa_s230.y, fxo_tmp_ssa_s230.y, fxo_tmp_ssa_s230.y)) * float4(g_blockDataPS[1].microDisplacement[3].x, g_blockDataPS[1].microDisplacement[3].y, g_blockDataPS[1].microDisplacement[3].z, g_blockDataPS[1].microDisplacement[3].w).zzzz);
        uint4 fxo_tmp_ssa_s232 = asuint((fxo_tmp_precise_s231));
        uint fxo_tmp_expr_s233 = asuint(fxo_tmp_ssa_s232).y;
        uint4 fxo_tmp_ssa_s234 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s233, fxo_tmp_expr_s233, fxo_tmp_expr_s233, fxo_tmp_expr_s233)))));
        uint4 fxo_tmp_ssa_s235 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s234.y, fxo_tmp_ssa_s234.y, fxo_tmp_ssa_s234.y, fxo_tmp_ssa_s234.y)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s236 = mad(asfloat(uint4(fxo_tmp_ssa_s235.y, fxo_tmp_ssa_s235.y, fxo_tmp_ssa_s235.y, fxo_tmp_ssa_s235.y)), float4(g_blockDataPS[1].microDisplacement[3].x, g_blockDataPS[1].microDisplacement[3].y, g_blockDataPS[1].microDisplacement[3].z, g_blockDataPS[1].microDisplacement[3].w).xxxx, float4(g_blockDataPS[1].microDisplacement[3].x, g_blockDataPS[1].microDisplacement[3].y, g_blockDataPS[1].microDisplacement[3].z, g_blockDataPS[1].microDisplacement[3].w).yyyy);
        uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
        uint4 fxo_tmp_ssa_s238 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s228.x, fxo_tmp_ssa_s228.x, fxo_tmp_ssa_s228.x, fxo_tmp_ssa_s228.x)))));
        precise float4 fxo_tmp_precise_s239 = (asfloat(uint4(fxo_tmp_ssa_s238.x, fxo_tmp_ssa_s238.x, fxo_tmp_ssa_s238.x, fxo_tmp_ssa_s238.x)) * float4(g_blockDataPS[1].microDisplacement[2].x, g_blockDataPS[1].microDisplacement[2].y, g_blockDataPS[1].microDisplacement[2].z, g_blockDataPS[1].microDisplacement[2].w).zzzz);
        uint4 fxo_tmp_ssa_s240 = asuint((fxo_tmp_precise_s239));
        uint fxo_tmp_expr_s241 = asuint(fxo_tmp_ssa_s240).x;
        uint4 fxo_tmp_ssa_s242 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s241, fxo_tmp_expr_s241, fxo_tmp_expr_s241, fxo_tmp_expr_s241)))));
        uint4 fxo_tmp_ssa_s243 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s242.x, fxo_tmp_ssa_s242.x, fxo_tmp_ssa_s242.x, fxo_tmp_ssa_s242.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s244 = mad(asfloat(uint4(fxo_tmp_ssa_s243.x, fxo_tmp_ssa_s243.x, fxo_tmp_ssa_s243.x, fxo_tmp_ssa_s243.x)), float4(g_blockDataPS[1].microDisplacement[2].x, g_blockDataPS[1].microDisplacement[2].y, g_blockDataPS[1].microDisplacement[2].z, g_blockDataPS[1].microDisplacement[2].w).xxxx, float4(g_blockDataPS[1].microDisplacement[2].x, g_blockDataPS[1].microDisplacement[2].y, g_blockDataPS[1].microDisplacement[2].z, g_blockDataPS[1].microDisplacement[2].w).yyyy);
        uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
        precise float4 fxo_tmp_precise_s246 = (asfloat(uint4(asuint(fxo_tmp_ssa_s179).x, asuint(fxo_tmp_ssa_s171).y, asuint(fxo_tmp_ssa_s209).z, asuint(fxo_tmp_ssa_s201).w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s227).x, asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s245).z, asuint(fxo_tmp_ssa_s237).w)));
        uint4 fxo_tmp_ssa_s247 = asuint((max(fxo_tmp_precise_s246, float4(-1.0f, -1.0f, -1.0f, -1.0f))));
        uint4 fxo_tmp_ssa_s248 = asuint((min(asfloat(fxo_tmp_ssa_s247), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        uint4 fxo_tmp_ssa_s249 = asuint((tex2Dlod(g_blendMapSampler2Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).y, asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).x)).xy, 0.0f, (0.0f).xxxx.x)).wyxz));
        uint4 fxo_tmp_ssa_s250 = asuint((tex2Dlod(g_blendMapSampler3Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).y, asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).x)).xy, 0.0f, (0.0f).xxxx.x)).xzwy));
        precise float4 fxo_tmp_precise_s251 = (asfloat(uint4(fxo_tmp_ssa_s249.x, fxo_tmp_ssa_s249.y, fxo_tmp_ssa_s250.z, fxo_tmp_ssa_s250.w)) * float4(g_blockDataPS[1].layerMask.x, g_blockDataPS[1].layerMask.y, g_blockDataPS[1].layerMask.z, g_blockDataPS[1].layerMask.w));
        precise float4 fxo_tmp_expr_s115 = dot(asfloat(fxo_tmp_ssa_s105).xyzw, fxo_tmp_precise_s114.xyzw).xxxx;
        precise float4 fxo_tmp_expr_s252 = dot(asfloat(fxo_tmp_ssa_s248).xyzw, fxo_tmp_precise_s251.xyzw).xxxx;
        precise float4 fxo_tmp_precise_s253 = (asfloat(uint4(asuint(fxo_tmp_expr_s115).w, asuint(fxo_tmp_expr_s115).w, asuint(fxo_tmp_expr_s115).w, asuint(fxo_tmp_expr_s115).w)) + asfloat(uint4(asuint(fxo_tmp_expr_s252).x, asuint(fxo_tmp_expr_s252).x, asuint(fxo_tmp_expr_s252).x, asuint(fxo_tmp_expr_s252).x)));
        uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
        uint fxo_tmp_expr_s255 = asuint(fxo_tmp_ssa_s254).w;
        precise float4 fxo_tmp_precise_s256 = (asfloat(uint4(fxo_tmp_expr_s255, fxo_tmp_expr_s255, fxo_tmp_expr_s255, fxo_tmp_expr_s255)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
        uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
        precise float4 fxo_tmp_precise_s118 = (domainPoint.yyyy * v2[1]);
        precise float4 fxo_tmp_precise_s119 = mad(v2[0], domainPoint.xxxx, fxo_tmp_precise_s118);
        precise float4 fxo_tmp_precise_s120 = mad(v2[2], domainPoint.zzzz, fxo_tmp_precise_s119);
        float4 fxo_tmp_expr_s121 = fxo_tmp_precise_s120.xyzx;
        float4 fxo_tmp_expr_s122 = dot(fxo_tmp_expr_s121.xyz, fxo_tmp_expr_s121.xyz).xxxx;
        uint4 fxo_tmp_ssa_s123 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s122).z, asuint(fxo_tmp_expr_s122).z, asuint(fxo_tmp_expr_s122).z, asuint(fxo_tmp_expr_s122).z)))));
        precise float4 fxo_tmp_precise_s124 = (fxo_tmp_precise_s120.xyzx * asfloat(uint4(fxo_tmp_ssa_s123.z, fxo_tmp_ssa_s123.z, fxo_tmp_ssa_s123.z, fxo_tmp_ssa_s123.z)));
        uint4 fxo_tmp_ssa_s125 = asuint((fxo_tmp_precise_s124));
        uint fxo_tmp_expr_s258 = asuint(fxo_tmp_ssa_s257).w;
        precise float4 fxo_tmp_precise_s259 = (asfloat(uint4(fxo_tmp_expr_s258, fxo_tmp_expr_s258, fxo_tmp_expr_s258, fxo_tmp_expr_s258)) * asfloat(uint4(asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).y, asuint(fxo_tmp_ssa_s125).z, asuint(fxo_tmp_ssa_s125).x)));
        uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
        uint4 fxo_tmp_expr_s261 = asuint(fxo_tmp_precise_s120);
        precise float4 fxo_tmp_precise_s262 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s260).x, asuint(fxo_tmp_ssa_s260).y, asuint(fxo_tmp_ssa_s260).z, asuint(fxo_tmp_ssa_s260).x)), asfloat(uint4(fxo_tmp_expr_s261.w, fxo_tmp_expr_s261.w, fxo_tmp_expr_s261.w, fxo_tmp_expr_s261.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)));
        uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
        uint fxo_tmp_expr_s264 = asuint(fxo_tmp_ssa_s263).y;
        precise float4 fxo_tmp_precise_s265 = (asfloat(uint4(fxo_tmp_expr_s264, fxo_tmp_expr_s264, fxo_tmp_expr_s264, fxo_tmp_expr_s264)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint fxo_tmp_expr_s266 = asuint(fxo_tmp_ssa_s263).x;
        precise float4 fxo_tmp_precise_s267 = mad(asfloat(uint4(fxo_tmp_expr_s266, fxo_tmp_expr_s266, fxo_tmp_expr_s266, fxo_tmp_expr_s266)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s265);
        uint fxo_tmp_expr_s268 = asuint(fxo_tmp_ssa_s263).z;
        precise float4 fxo_tmp_precise_s269 = mad(asfloat(uint4(fxo_tmp_expr_s268, fxo_tmp_expr_s268, fxo_tmp_expr_s268, fxo_tmp_expr_s268)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s267);
        precise float4 fxo_tmp_precise_s270 = (fxo_tmp_precise_s269 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
        r0.w = asuint(fxo_tmp_ssa_s257).w;
        r1.xyzw = asuint(fxo_tmp_precise_s270).xyzw;
        r2.xy = asuint(fxo_tmp_ssa_s111).xy;
        r2.z = fxo_tmp_ssa_s123.z;
        r2.w = fxo_tmp_ssa_s199.w;
        r3.xyzw = asuint(fxo_tmp_precise_s267).xyzw;
        r4.xyzw = asuint(fxo_tmp_precise_s188).xyzw;
        r5.x = asuint(fxo_tmp_ssa_s227).x;
        r5.y = asuint(fxo_tmp_ssa_s219).y;
        r5.z = asuint(fxo_tmp_ssa_s245).z;
        r5.w = asuint(fxo_tmp_ssa_s237).w;
    }
    if (BlockLayersCount == 1) {

        v0[0].xy = vertices[0].field0;
        v0[1].xy = vertices[1].field0;
        v0[2].xy = vertices[2].field0;
        v1[0].xyz = vertices[0].field1;
        v1[1].xyz = vertices[1].field1;
        v1[2].xyz = vertices[2].field1;
        v2[0].xyzw = vertices[0].field2;
        v2[1].xyzw = vertices[1].field2;
        v2[2].xyzw = vertices[2].field2;
        v3[0].xyz = vertices[0].field3;
        v3[1].xyz = vertices[1].field3;
        v3[2].xyz = vertices[2].field3;
        patch0.x = patchConstants.SV_TessFactor[0];
        patch1.x = patchConstants.SV_TessFactor[1];
        patch2.x = patchConstants.SV_TessFactor[2];
        patch3.x = patchConstants.SV_InsideTessFactor[0];

        precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v1[1].xyzx);
        uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
        precise float4 fxo_tmp_precise_s3 = mad(v1[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
        uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
        precise float4 fxo_tmp_precise_s5 = mad(v1[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
        uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
        uint4 fxo_tmp_ssa_s7 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[0].x, g_blockDataPS[0].layerUProjection[0].y, g_blockDataPS[0].layerUProjection[0].z, g_blockDataPS[0].layerUProjection[0].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s8 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[0].x, g_blockDataPS[0].layerVProjection[0].y, g_blockDataPS[0].layerVProjection[0].z, g_blockDataPS[0].layerVProjection[0].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s9 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[1].x, g_blockDataPS[0].layerUProjection[1].y, g_blockDataPS[0].layerUProjection[1].z, g_blockDataPS[0].layerUProjection[1].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s10 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[1].x, g_blockDataPS[0].layerVProjection[1].y, g_blockDataPS[0].layerVProjection[1].z, g_blockDataPS[0].layerVProjection[1].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s11 = mad(asfloat(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s10.w)), float4(1.0f, -1.0f, 1.0f, -1.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        precise float4 fxo_tmp_precise_s12 = (fxo_tmp_precise_s11 * float4(0.125f, 0.125f, 0.125f, 0.125f));
        uint4 fxo_tmp_ssa_s13 = asuint((frac(fxo_tmp_precise_s11)));
        precise float4 fxo_tmp_precise_s14 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s13), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s15 = mad(fxo_tmp_precise_s14, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset01.x, g_blockDataPS[0].tileOffset01.y, g_blockDataPS[0].tileOffset01.z, g_blockDataPS[0].tileOffset01.w));
        uint4 fxo_tmp_ssa_s16 = asuint((frac(fxo_tmp_precise_s12)));
        precise float4 fxo_tmp_precise_s17 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s16), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s18 = mad(fxo_tmp_precise_s17, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset01.x, g_blockDataPS[0].tileOffset01.y, g_blockDataPS[0].tileOffset01.z, g_blockDataPS[0].tileOffset01.w));
        uint4 fxo_tmp_ssa_s19 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s18).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s20 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s18).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s21 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x)))));
        precise float4 fxo_tmp_precise_s22 = (asfloat(uint4(fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x)) * float4(g_blockDataPS[0].macroDisplacement[1].x, g_blockDataPS[0].macroDisplacement[1].y, g_blockDataPS[0].macroDisplacement[1].z, g_blockDataPS[0].macroDisplacement[1].w).zzzz);
        uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
        uint fxo_tmp_expr_s24 = asuint(fxo_tmp_ssa_s23).x;
        uint4 fxo_tmp_ssa_s25 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24)))));
        uint4 fxo_tmp_ssa_s26 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)), float4(g_blockDataPS[0].macroDisplacement[1].x, g_blockDataPS[0].macroDisplacement[1].y, g_blockDataPS[0].macroDisplacement[1].z, g_blockDataPS[0].macroDisplacement[1].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[1].x, g_blockDataPS[0].macroDisplacement[1].y, g_blockDataPS[0].macroDisplacement[1].z, g_blockDataPS[0].macroDisplacement[1].w).yyyy);
        uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
        uint4 fxo_tmp_ssa_s29 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w, fxo_tmp_ssa_s19.w)))));
        precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * float4(g_blockDataPS[0].macroDisplacement[0].x, g_blockDataPS[0].macroDisplacement[0].y, g_blockDataPS[0].macroDisplacement[0].z, g_blockDataPS[0].macroDisplacement[0].w).zzzz);
        uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
        uint fxo_tmp_expr_s32 = asuint(fxo_tmp_ssa_s31).w;
        uint4 fxo_tmp_ssa_s33 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s32, fxo_tmp_expr_s32, fxo_tmp_expr_s32, fxo_tmp_expr_s32)))));
        uint4 fxo_tmp_ssa_s34 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s35 = mad(asfloat(uint4(fxo_tmp_ssa_s34.w, fxo_tmp_ssa_s34.w, fxo_tmp_ssa_s34.w, fxo_tmp_ssa_s34.w)), float4(g_blockDataPS[0].macroDisplacement[0].x, g_blockDataPS[0].macroDisplacement[0].y, g_blockDataPS[0].macroDisplacement[0].z, g_blockDataPS[0].macroDisplacement[0].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[0].x, g_blockDataPS[0].macroDisplacement[0].y, g_blockDataPS[0].macroDisplacement[0].z, g_blockDataPS[0].macroDisplacement[0].w).yyyy);
        uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
        uint4 fxo_tmp_ssa_s37 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[2].x, g_blockDataPS[0].layerUProjection[2].y, g_blockDataPS[0].layerUProjection[2].z, g_blockDataPS[0].layerUProjection[2].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s38 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[2].x, g_blockDataPS[0].layerVProjection[2].y, g_blockDataPS[0].layerVProjection[2].z, g_blockDataPS[0].layerVProjection[2].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s39 = asuint((dot(float4(g_blockDataPS[0].layerUProjection[3].x, g_blockDataPS[0].layerUProjection[3].y, g_blockDataPS[0].layerUProjection[3].z, g_blockDataPS[0].layerUProjection[3].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        uint4 fxo_tmp_ssa_s40 = asuint((dot(float4(g_blockDataPS[0].layerVProjection[3].x, g_blockDataPS[0].layerVProjection[3].y, g_blockDataPS[0].layerVProjection[3].z, g_blockDataPS[0].layerVProjection[3].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)).xyz).xxxx));
        precise float4 fxo_tmp_precise_s41 = mad(asfloat(uint4(fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s38.y, fxo_tmp_ssa_s39.z, fxo_tmp_ssa_s40.w)), float4(1.0f, -1.0f, 1.0f, -1.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        precise float4 fxo_tmp_precise_s42 = (fxo_tmp_precise_s41 * float4(0.125f, 0.125f, 0.125f, 0.125f));
        uint4 fxo_tmp_ssa_s43 = asuint((frac(fxo_tmp_precise_s41)));
        precise float4 fxo_tmp_precise_s44 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s43), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s45 = mad(fxo_tmp_precise_s44, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset23.x, g_blockDataPS[0].tileOffset23.y, g_blockDataPS[0].tileOffset23.z, g_blockDataPS[0].tileOffset23.w));
        uint4 fxo_tmp_ssa_s46 = asuint((frac(fxo_tmp_precise_s42)));
        precise float4 fxo_tmp_precise_s47 = mad(float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).zwzw, asfloat(fxo_tmp_ssa_s46), float4(g_terrainDataPS.atlasBorderSize.x, g_terrainDataPS.atlasBorderSize.y, g_terrainDataPS.atlasBorderSize.z, g_terrainDataPS.atlasBorderSize.w).xyxy);
        precise float4 fxo_tmp_precise_s48 = mad(fxo_tmp_precise_s47, float4(g_terrainDataPS.atlasParams.x, g_terrainDataPS.atlasParams.y, g_terrainDataPS.atlasParams.z, g_terrainDataPS.atlasParams.w).xyxy, float4(g_blockDataPS[0].tileOffset23.x, g_blockDataPS[0].tileOffset23.y, g_blockDataPS[0].tileOffset23.z, g_blockDataPS[0].tileOffset23.w));
        uint4 fxo_tmp_ssa_s49 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s48).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s50 = asuint((tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s48).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s51 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x)))));
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x)) * float4(g_blockDataPS[0].macroDisplacement[3].x, g_blockDataPS[0].macroDisplacement[3].y, g_blockDataPS[0].macroDisplacement[3].z, g_blockDataPS[0].macroDisplacement[3].w).zzzz);
        uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
        uint fxo_tmp_expr_s54 = asuint(fxo_tmp_ssa_s53).x;
        uint4 fxo_tmp_ssa_s55 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54)))));
        uint4 fxo_tmp_ssa_s56 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s57 = mad(asfloat(uint4(fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x)), float4(g_blockDataPS[0].macroDisplacement[3].x, g_blockDataPS[0].macroDisplacement[3].y, g_blockDataPS[0].macroDisplacement[3].z, g_blockDataPS[0].macroDisplacement[3].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[3].x, g_blockDataPS[0].macroDisplacement[3].y, g_blockDataPS[0].macroDisplacement[3].z, g_blockDataPS[0].macroDisplacement[3].w).yyyy);
        uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
        uint4 fxo_tmp_ssa_s59 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s49.w, fxo_tmp_ssa_s49.w, fxo_tmp_ssa_s49.w, fxo_tmp_ssa_s49.w)))));
        precise float4 fxo_tmp_precise_s60 = (asfloat(uint4(fxo_tmp_ssa_s59.w, fxo_tmp_ssa_s59.w, fxo_tmp_ssa_s59.w, fxo_tmp_ssa_s59.w)) * float4(g_blockDataPS[0].macroDisplacement[2].x, g_blockDataPS[0].macroDisplacement[2].y, g_blockDataPS[0].macroDisplacement[2].z, g_blockDataPS[0].macroDisplacement[2].w).zzzz);
        uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
        uint fxo_tmp_expr_s62 = asuint(fxo_tmp_ssa_s61).w;
        uint4 fxo_tmp_ssa_s63 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s62, fxo_tmp_expr_s62, fxo_tmp_expr_s62, fxo_tmp_expr_s62)))));
        uint4 fxo_tmp_ssa_s64 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s63.w, fxo_tmp_ssa_s63.w, fxo_tmp_ssa_s63.w, fxo_tmp_ssa_s63.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(fxo_tmp_ssa_s64.w, fxo_tmp_ssa_s64.w, fxo_tmp_ssa_s64.w, fxo_tmp_ssa_s64.w)), float4(g_blockDataPS[0].macroDisplacement[2].x, g_blockDataPS[0].macroDisplacement[2].y, g_blockDataPS[0].macroDisplacement[2].z, g_blockDataPS[0].macroDisplacement[2].w).xxxx, float4(g_blockDataPS[0].macroDisplacement[2].x, g_blockDataPS[0].macroDisplacement[2].y, g_blockDataPS[0].macroDisplacement[2].z, g_blockDataPS[0].macroDisplacement[2].w).yyyy);
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        uint4 fxo_tmp_ssa_s67 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s15).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s68 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s15).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s69 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x)))));
        precise float4 fxo_tmp_precise_s70 = (asfloat(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)) * float4(g_blockDataPS[0].microDisplacement[1].x, g_blockDataPS[0].microDisplacement[1].y, g_blockDataPS[0].microDisplacement[1].z, g_blockDataPS[0].microDisplacement[1].w).zzzz);
        uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
        uint fxo_tmp_expr_s72 = asuint(fxo_tmp_ssa_s71).x;
        uint4 fxo_tmp_ssa_s73 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s72, fxo_tmp_expr_s72, fxo_tmp_expr_s72, fxo_tmp_expr_s72)))));
        uint4 fxo_tmp_ssa_s74 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s73.x, fxo_tmp_ssa_s73.x, fxo_tmp_ssa_s73.x, fxo_tmp_ssa_s73.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s75 = mad(asfloat(uint4(fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x)), float4(g_blockDataPS[0].microDisplacement[1].x, g_blockDataPS[0].microDisplacement[1].y, g_blockDataPS[0].microDisplacement[1].z, g_blockDataPS[0].microDisplacement[1].w).xxxx, float4(g_blockDataPS[0].microDisplacement[1].x, g_blockDataPS[0].microDisplacement[1].y, g_blockDataPS[0].microDisplacement[1].z, g_blockDataPS[0].microDisplacement[1].w).yyyy);
        uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
        uint4 fxo_tmp_ssa_s77 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s67.w, fxo_tmp_ssa_s67.w, fxo_tmp_ssa_s67.w, fxo_tmp_ssa_s67.w)))));
        precise float4 fxo_tmp_precise_s78 = (asfloat(uint4(fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w, fxo_tmp_ssa_s77.w)) * float4(g_blockDataPS[0].microDisplacement[0].x, g_blockDataPS[0].microDisplacement[0].y, g_blockDataPS[0].microDisplacement[0].z, g_blockDataPS[0].microDisplacement[0].w).zzzz);
        uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
        uint fxo_tmp_expr_s80 = asuint(fxo_tmp_ssa_s79).w;
        uint4 fxo_tmp_ssa_s81 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s80, fxo_tmp_expr_s80, fxo_tmp_expr_s80, fxo_tmp_expr_s80)))));
        uint4 fxo_tmp_ssa_s82 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w, fxo_tmp_ssa_s81.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s83 = mad(asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)), float4(g_blockDataPS[0].microDisplacement[0].x, g_blockDataPS[0].microDisplacement[0].y, g_blockDataPS[0].microDisplacement[0].z, g_blockDataPS[0].microDisplacement[0].w).xxxx, float4(g_blockDataPS[0].microDisplacement[0].x, g_blockDataPS[0].microDisplacement[0].y, g_blockDataPS[0].microDisplacement[0].z, g_blockDataPS[0].microDisplacement[0].w).yyyy);
        uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
        uint4 fxo_tmp_ssa_s85 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s45).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        uint4 fxo_tmp_ssa_s86 = asuint((tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler, float4(asfloat(asuint(fxo_tmp_precise_s45).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).wxyz));
        uint4 fxo_tmp_ssa_s87 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x)))));
        precise float4 fxo_tmp_precise_s88 = (asfloat(uint4(fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x)) * float4(g_blockDataPS[0].microDisplacement[3].x, g_blockDataPS[0].microDisplacement[3].y, g_blockDataPS[0].microDisplacement[3].z, g_blockDataPS[0].microDisplacement[3].w).zzzz);
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        uint fxo_tmp_expr_s90 = asuint(fxo_tmp_ssa_s89).x;
        uint4 fxo_tmp_ssa_s91 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s90, fxo_tmp_expr_s90, fxo_tmp_expr_s90, fxo_tmp_expr_s90)))));
        uint4 fxo_tmp_ssa_s92 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s93 = mad(asfloat(uint4(fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x)), float4(g_blockDataPS[0].microDisplacement[3].x, g_blockDataPS[0].microDisplacement[3].y, g_blockDataPS[0].microDisplacement[3].z, g_blockDataPS[0].microDisplacement[3].w).xxxx, float4(g_blockDataPS[0].microDisplacement[3].x, g_blockDataPS[0].microDisplacement[3].y, g_blockDataPS[0].microDisplacement[3].z, g_blockDataPS[0].microDisplacement[3].w).yyyy);
        uint4 fxo_tmp_ssa_s94 = asuint((fxo_tmp_precise_s93));
        uint4 fxo_tmp_ssa_s95 = asuint((log2(asfloat(uint4(fxo_tmp_ssa_s85.w, fxo_tmp_ssa_s85.w, fxo_tmp_ssa_s85.w, fxo_tmp_ssa_s85.w)))));
        precise float4 fxo_tmp_precise_s96 = (asfloat(uint4(fxo_tmp_ssa_s95.w, fxo_tmp_ssa_s95.w, fxo_tmp_ssa_s95.w, fxo_tmp_ssa_s95.w)) * float4(g_blockDataPS[0].microDisplacement[2].x, g_blockDataPS[0].microDisplacement[2].y, g_blockDataPS[0].microDisplacement[2].z, g_blockDataPS[0].microDisplacement[2].w).zzzz);
        uint4 fxo_tmp_ssa_s97 = asuint((fxo_tmp_precise_s96));
        uint fxo_tmp_expr_s98 = asuint(fxo_tmp_ssa_s97).w;
        uint4 fxo_tmp_ssa_s99 = asuint((exp2(asfloat(uint4(fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98, fxo_tmp_expr_s98)))));
        uint4 fxo_tmp_ssa_s100 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s99.w, fxo_tmp_ssa_s99.w, fxo_tmp_ssa_s99.w, fxo_tmp_ssa_s99.w)), (1.0f).xxxx)));
        precise float4 fxo_tmp_precise_s101 = mad(asfloat(uint4(fxo_tmp_ssa_s100.w, fxo_tmp_ssa_s100.w, fxo_tmp_ssa_s100.w, fxo_tmp_ssa_s100.w)), float4(g_blockDataPS[0].microDisplacement[2].x, g_blockDataPS[0].microDisplacement[2].y, g_blockDataPS[0].microDisplacement[2].z, g_blockDataPS[0].microDisplacement[2].w).xxxx, float4(g_blockDataPS[0].microDisplacement[2].x, g_blockDataPS[0].microDisplacement[2].y, g_blockDataPS[0].microDisplacement[2].z, g_blockDataPS[0].microDisplacement[2].w).yyyy);
        uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
        precise float4 fxo_tmp_precise_s103 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).x, asuint(fxo_tmp_ssa_s28).y, asuint(fxo_tmp_ssa_s66).z, asuint(fxo_tmp_ssa_s58).w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s84).x, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s94).w)));
        uint4 fxo_tmp_ssa_s104 = asuint((max(fxo_tmp_precise_s103, float4(-1.0f, -1.0f, -1.0f, -1.0f))));
        uint4 fxo_tmp_ssa_s105 = asuint((min(asfloat(fxo_tmp_ssa_s104), float4(1.0f, 1.0f, 1.0f, 1.0f))));
        precise float4 fxo_tmp_precise_s106 = (domainPoint.yyyy * v0[1].xyxx);
        uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
        precise float4 fxo_tmp_precise_s108 = mad(v0[0].xyxx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s107).x, asuint(fxo_tmp_ssa_s107).y, asuint(fxo_tmp_ssa_s107).x, asuint(fxo_tmp_ssa_s107).x)));
        uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
        precise float4 fxo_tmp_precise_s110 = mad(v0[2].xyxx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s109).x, asuint(fxo_tmp_ssa_s109).y, asuint(fxo_tmp_ssa_s109).x, asuint(fxo_tmp_ssa_s109).x)));
        uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
        uint4 fxo_tmp_ssa_s112 = asuint((tex2Dlod(g_blendMapSampler0Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).y, asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).x)).xy, 0.0f, (0.0f).xxxx.x)).wyxz));
        uint4 fxo_tmp_ssa_s113 = asuint((tex2Dlod(g_blendMapSampler1Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).y, asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).x)).xy, 0.0f, (0.0f).xxxx.x)).xzwy));
        precise float4 fxo_tmp_precise_s114 = (asfloat(uint4(fxo_tmp_ssa_s112.x, fxo_tmp_ssa_s112.y, fxo_tmp_ssa_s113.z, fxo_tmp_ssa_s113.w)) * float4(g_blockDataPS[0].layerMask.x, g_blockDataPS[0].layerMask.y, g_blockDataPS[0].layerMask.z, g_blockDataPS[0].layerMask.w));
        precise float4 fxo_tmp_expr_s115 = dot(asfloat(fxo_tmp_ssa_s105).xyzw, fxo_tmp_precise_s114.xyzw).xxxx;
        precise float4 fxo_tmp_precise_s116 = (asfloat(uint4(asuint(fxo_tmp_expr_s115).w, asuint(fxo_tmp_expr_s115).w, asuint(fxo_tmp_expr_s115).w, asuint(fxo_tmp_expr_s115).w)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
        uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
        precise float4 fxo_tmp_precise_s118 = (domainPoint.yyyy * v2[1]);
        precise float4 fxo_tmp_precise_s119 = mad(v2[0], domainPoint.xxxx, fxo_tmp_precise_s118);
        precise float4 fxo_tmp_precise_s120 = mad(v2[2], domainPoint.zzzz, fxo_tmp_precise_s119);
        float4 fxo_tmp_expr_s121 = fxo_tmp_precise_s120.xyzx;
        float4 fxo_tmp_expr_s122 = dot(fxo_tmp_expr_s121.xyz, fxo_tmp_expr_s121.xyz).xxxx;
        uint4 fxo_tmp_ssa_s123 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s122).z, asuint(fxo_tmp_expr_s122).z, asuint(fxo_tmp_expr_s122).z, asuint(fxo_tmp_expr_s122).z)))));
        precise float4 fxo_tmp_precise_s124 = (fxo_tmp_precise_s120.xyzx * asfloat(uint4(fxo_tmp_ssa_s123.z, fxo_tmp_ssa_s123.z, fxo_tmp_ssa_s123.z, fxo_tmp_ssa_s123.z)));
        uint4 fxo_tmp_ssa_s125 = asuint((fxo_tmp_precise_s124));
        precise float4 fxo_tmp_precise_s126 = (asfloat(uint4(asuint(fxo_tmp_ssa_s117).w, asuint(fxo_tmp_ssa_s117).w, asuint(fxo_tmp_ssa_s117).w, asuint(fxo_tmp_ssa_s117).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).y, asuint(fxo_tmp_ssa_s125).z, asuint(fxo_tmp_ssa_s125).x)));
        uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
        uint fxo_tmp_expr_s128 = asuint(fxo_tmp_precise_s120).w;
        precise float4 fxo_tmp_precise_s129 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s127).x, asuint(fxo_tmp_ssa_s127).y, asuint(fxo_tmp_ssa_s127).z, asuint(fxo_tmp_ssa_s127).x)), asfloat(uint4(fxo_tmp_expr_s128, fxo_tmp_expr_s128, fxo_tmp_expr_s128, fxo_tmp_expr_s128)), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)));
        uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
        precise float4 fxo_tmp_precise_s131 = (asfloat(uint4(asuint(fxo_tmp_ssa_s130).y, asuint(fxo_tmp_ssa_s130).y, asuint(fxo_tmp_ssa_s130).y, asuint(fxo_tmp_ssa_s130).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_tmp_precise_s132 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s131);
        precise float4 fxo_tmp_precise_s133 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s130).z, asuint(fxo_tmp_ssa_s130).z, asuint(fxo_tmp_ssa_s130).z, asuint(fxo_tmp_ssa_s130).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s132);
        precise float4 fxo_tmp_precise_s134 = (fxo_tmp_precise_s133 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
        r0.w = asuint(fxo_tmp_ssa_s117).w;
        r1.xyzw = asuint(fxo_tmp_precise_s134).xyzw;
        r2.xy = asuint(fxo_tmp_ssa_s111).xy;
        r2.z = fxo_tmp_ssa_s123.z;
        r2.w = asuint(fxo_tmp_ssa_s58).w;
        r3.xyzw = asuint(fxo_tmp_precise_s132).xyzw;
        r4.x = fxo_tmp_ssa_s56.x;
        r4.yzw = asuint(fxo_tmp_precise_s48).yzw;
    }
    else {
    }
    o0.xyzw = (asfloat(r1)).xyzw;
    o1.w = (asfloat(r1.wwww)).w;
    o1.xyz = (asfloat(r0.xyzx)).xyz;
    precise float4 fxo_tmp_precise_s135 = mad(float4(g_blockDataVS.normalBlendBorderSize.x, g_blockDataVS.normalBlendBorderSize.y, g_blockDataVS.normalBlendBorderSize.z, g_blockDataVS.normalBlendBorderSize.w).yyww, asfloat(r2.xyxy), float4(g_blockDataVS.normalBlendBorderSize.x, g_blockDataVS.normalBlendBorderSize.y, g_blockDataVS.normalBlendBorderSize.z, g_blockDataVS.normalBlendBorderSize.w).xxzz);
    o2.xyzw = (fxo_tmp_precise_s135).xyzw;
    precise float4 fxo_tmp_precise_s136 = mad(asfloat(r0.xzxx), float4(g_terrainDataVS.terrainBoundsSlopeOffset.x, g_terrainDataVS.terrainBoundsSlopeOffset.y, g_terrainDataVS.terrainBoundsSlopeOffset.z, g_terrainDataVS.terrainBoundsSlopeOffset.w).xyxx, float4(g_terrainDataVS.terrainBoundsSlopeOffset.x, g_terrainDataVS.terrainBoundsSlopeOffset.y, g_terrainDataVS.terrainBoundsSlopeOffset.z, g_terrainDataVS.terrainBoundsSlopeOffset.w).zwzz);
    uint4 fxo_tmp_ssa_s137 = asuint((fxo_tmp_precise_s136));
    precise float4 fxo_tmp_precise_s138 = (asfloat(r0.xyzx) + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx));
    uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
    uint4 fxo_tmp_expr_s140 = asuint(fxo_tmp_ssa_s139);
    uint4 fxo_tmp_expr_s141 = uint4(fxo_tmp_expr_s140.x, fxo_tmp_expr_s140.y, fxo_tmp_expr_s140.z, fxo_tmp_expr_s140.x);
    float4 fxo_tmp_expr_s142 = asfloat(fxo_tmp_expr_s141);
    float4 fxo_tmp_expr_s143 = dot(fxo_tmp_expr_s142.xyz, fxo_tmp_expr_s142.xyz).xxxx;
    uint4 fxo_tmp_ssa_s144 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s143).x, asuint(fxo_tmp_expr_s143).x, asuint(fxo_tmp_expr_s143).x, asuint(fxo_tmp_expr_s143).x)))));
    precise float4 fxo_tmp_precise_s145 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).x, asuint(fxo_tmp_ssa_s137).y)), float4(0.0f, 0.0f, 1.0f, -1.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    o3.zw = (fxo_tmp_precise_s145).zw;
    precise float4 fxo_tmp_precise_s146 = mad(float4(g_blockDataVS.shadowSize.x, g_blockDataVS.shadowSize.y, g_blockDataVS.shadowSize.z, g_blockDataVS.shadowSize.w).yyyy, asfloat(r2.xyxx), float4(g_blockDataVS.shadowSize.x, g_blockDataVS.shadowSize.y, g_blockDataVS.shadowSize.z, g_blockDataVS.shadowSize.w).xxxx);
    o3.xy = (fxo_tmp_precise_s146).xy;
    r0.x = fxo_tmp_ssa_s144.x;
    r0.yz = asuint(fxo_tmp_ssa_s139).yz;
    r1.xy = asuint(fxo_tmp_ssa_s137).xy;
    o5.xy = (asfloat(r2.xyxx)).xy;
    precise float4 fxo_tmp_precise_s147 = (asfloat(r0.xxxx) * float4(g_terrainDataVS.texLodDists.x, g_terrainDataVS.texLodDists.y, g_terrainDataVS.texLodDists.z, g_terrainDataVS.texLodDists.w).zzzz);
    uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
    precise float4 fxo_tmp_precise_s149 = saturate(mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_terrainDataVS.texLodDists.x, g_terrainDataVS.texLodDists.y, g_terrainDataVS.texLodDists.z, g_terrainDataVS.texLodDists.w).xxxx, float4(g_terrainDataVS.texLodDists.x, g_terrainDataVS.texLodDists.y, g_terrainDataVS.texLodDists.z, g_terrainDataVS.texLodDists.w).yyyy));
    o4.x = (fxo_tmp_precise_s149).x;
    r0.y = asuint(fxo_tmp_ssa_s148).y;
    o4.y = (saturate(asfloat(r0.yyyy))).y;
    o4.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyzw;
    stageVertex.field2 = o2.xyzw;
    stageVertex.field3 = o3.xyzw;
    stageVertex.field4 = o4.xyzw;
    stageVertex.field5 = o5.xy;
    return stageVertex;
}


[domain("tri")]
[partitioning("fractional_odd")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_11")]
[maxtessfactor(33.000000)]
fxo_tess_output_11 fxo_entry6(InputPatch<fxo_tess_input_11, 3> vertices, uint controlPointID : SV_OutputControlPointID)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    fxo_tess_output_11 stageVertex;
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
    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum1, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * input.texcoord0.xyxy
        + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = float4(g_blockDataVS.shadowSize.y * input.texcoord0.xy + g_blockDataVS.shadowSize.x,
        (sum1.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw)
        * float2(1.0, -1.0) + float2(0.0, 1.0));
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
    float3 value1, value2;
    if (g_generateTiling < 1.0)
    {
        value1 = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));
        if (BlockLayersCount == 2)
        {
            value2 = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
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
        float product12 = product4 * g_terrainDataPS.atlasParams.x;
        float product13 = product5 * g_terrainDataPS.atlasParams.y;
        float product14 = product6 * g_terrainDataPS.atlasParams.x;
        float product15 = product7 * g_terrainDataPS.atlasParams.y;
        float sum = g_terrainDataPS.atlasBorderSize.w * frac(product5) + g_terrainDataPS.atlasBorderSize.y;
        float sum1 = g_terrainDataPS.atlasBorderSize.w * frac(product7) + g_terrainDataPS.atlasBorderSize.y;
        float sum2 = (g_terrainDataPS.atlasBorderSize.z * frac(product4) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
        float sum3 = (g_terrainDataPS.atlasBorderSize.z * frac(product6) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
        float product16 = product8 * g_terrainDataPS.atlasParams.x;
        float product17 = product9 * g_terrainDataPS.atlasParams.y;
        float product18 = product10 * g_terrainDataPS.atlasParams.x;
        float product19 = product11 * g_terrainDataPS.atlasParams.y;
        float sum4 = g_terrainDataPS.atlasBorderSize.w * frac(product9) + g_terrainDataPS.atlasBorderSize.y;
        float sum5 = (g_terrainDataPS.atlasBorderSize.z * frac(product8) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
        float sum6 = (g_terrainDataPS.atlasBorderSize.z * frac(product10) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
        float sum7 = (g_terrainDataPS.atlasBorderSize.w * frac(product11) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
        float gradientX = ddx(product18);
        float gradientX1 = ddx(product19);
        float gradientY = ddy(product18);
        float4 albedoHeightMacroAtlasSample = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2(sum2, sum * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y),
            float2(ddx(product12), ddx(product13)), float2(ddy(product12), ddy(product13)));
        float4 albedoHeightMacroAtlasSample1 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2(sum3, sum1 * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w),
            float2(ddx(product14), ddx(product15)), float2(ddy(product14), ddy(product15)));
        float4 albedoHeightMacroAtlasSample2 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2(sum5, sum4 * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y),
            float2(ddx(product16), ddx(product17)), float2(ddy(product16), ddy(product17)));
        float product35, gradientX2, gradientY1, gradientX3, sum14, sum15;
        float4 albedoHeightMacroAtlasSample3, albedoHeightMacroAtlasSample4, albedoHeightMacroAtlasSample5;
        if (BlockLayersCount == 2)
        {
            float product20 = value * (dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5);
            float product21 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0);
            float product22 = value * (dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5);
            float product23 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0);
            float product24 = value * (dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5);
            float product25 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0);
            float product26 = value * (dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5);
            float product27 = value * (0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0);
            float product28 = product20 * g_terrainDataPS.atlasParams.x;
            float product29 = product21 * g_terrainDataPS.atlasParams.y;
            float product30 = product22 * g_terrainDataPS.atlasParams.x;
            float product31 = product23 * g_terrainDataPS.atlasParams.y;
            float sum8 = g_terrainDataPS.atlasBorderSize.w * frac(product21) + g_terrainDataPS.atlasBorderSize.y;
            float sum9 = g_terrainDataPS.atlasBorderSize.w * frac(product23) + g_terrainDataPS.atlasBorderSize.y;
            float sum10 = (g_terrainDataPS.atlasBorderSize.z * frac(product20) + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x;
            float sum11 = (g_terrainDataPS.atlasBorderSize.z * frac(product22) + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z;
            float product32 = product24 * g_terrainDataPS.atlasParams.x;
            float product33 = product25 * g_terrainDataPS.atlasParams.y;
            float product34 = product26 * g_terrainDataPS.atlasParams.x;
            product35 = product27 * g_terrainDataPS.atlasParams.y;
            float sum12 = g_terrainDataPS.atlasBorderSize.w * frac(product25) + g_terrainDataPS.atlasBorderSize.y;
            float sum13 = (g_terrainDataPS.atlasBorderSize.z * frac(product24) + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x;
            sum14 = (g_terrainDataPS.atlasBorderSize.z * frac(product26) + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z;
            sum15 = (g_terrainDataPS.atlasBorderSize.w * frac(product27) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w;
            gradientX2 = ddx(product34);
            gradientX3 = ddx(product35);
            gradientY1 = ddy(product34);
            albedoHeightMacroAtlasSample3 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
                float2(sum10, sum8 * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y),
                float2(ddx(product28), ddx(product29)), float2(ddy(product28), ddy(product29)));
            albedoHeightMacroAtlasSample4 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
                float2(sum11, sum9 * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w),
                float2(ddx(product30), ddx(product31)), float2(ddy(product30), ddy(product31)));
            albedoHeightMacroAtlasSample5 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
                float2(sum13, sum12 * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y),
                float2(ddx(product32), ddx(product33)), float2(ddy(product32), ddy(product33)));
        }
        value1 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum6, sum7), float2(gradientX, gradientX1),
            float2(gradientY, ddy(product19))).xyz * ratio1.x
            + (albedoHeightMacroAtlasSample2.xyz * ratio1.y
            + (albedoHeightMacroAtlasSample.xyz * ratio.y + ratio.x * albedoHeightMacroAtlasSample1.xyz));
        if (BlockLayersCount == 2)
        {
            value2 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum14, sum15), float2(gradientX2, gradientX3),
                float2(gradientY1, ddy(product35))).xyz * ratio3.x
                + (albedoHeightMacroAtlasSample5.xyz * ratio3.y
                + (albedoHeightMacroAtlasSample3.xyz * ratio2.y + ratio2.x * albedoHeightMacroAtlasSample4.xyz));
        }
    }
    if (BlockLayersCount == 1)
    {
        output.sv_target0.xyz = value1;
    }
    else
    {
        output.sv_target0.xyz = value1 + value2;
    }
    return output;
}

VS_OUTPUT_2 fxo_entry9(VS_INPUT_1 input)
{
    VS_OUTPUT_2 output;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum1 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum2 = value + 1.0;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product2 = (value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum3 = (value1 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float3 product3 = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product1, (sum3 - 0.5) * g_atlasDescHM.tex.x, sum1.x),
        lerp(product2, (sum2 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum1.y)), 0.0,
        0.0)).x * g_blockDataVS.worldMatrix[1].xyz;
    float sum5 = product3.y + sum.y;
    float2 sum4 = product3.xz + (factor * product.zw * g_blockResolution + sum.xz);
    float4 transformed = mul(float4(float3(sum4.x, sum5, sum4.y), 1.0), g_jitteredViewProjMat);
    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum4.x, sum5, sum4.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * sum1.xyxy + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = float4(g_blockDataVS.shadowSize.y * sum1 + g_blockDataVS.shadowSize.x,
        (sum4 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw)
        * float2(1.0, -1.0) + float2(0.0, 1.0));
    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_2 input, uniform int BlendMode)
{
    PS_OUTPUT output;
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0));
    float2 sum = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float2 sum1 = sum * 0.5 + 0.5;
    output.sv_target0 = float4(0.23137255, 0.09803922, g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w,
        0.003921569);
    output.sv_target1 = float4(sum1.y, sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0)) * 0.5 + 0.5, sum1.x, 0.0);
    output.sv_target2.w = 0.0;
    output.sv_target4 = 0.0;
    if (BlendMode == 1)
    {
        float3 sum2 = 1.0 - globalAlbedoMapSample.xyz;
        float4 globalOverlayMapSample = tex2D(g_globalOverlayMapSampler, input.texcoord2.zw);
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
    output.texcoord2 = float4(g_blockDataVS.shadowSize.y * input.texcoord0.xy + g_blockDataVS.shadowSize.x,
        (sum1.xz * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw)
        * float2(1.0, -1.0) + float2(0.0, 1.0));
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);
    output.texcoord4 = input.texcoord0.xy;
    return output;
}

static const float4 fxo_table12_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT fxo_entry12(VS_OUTPUT input, uniform bool BakeShadow, uniform int BlendMode, uniform int BlockLayersCount)
{
    PS_OUTPUT output;
    float sum = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
    float sum1 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
    float sum2 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
    float sum3 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
    float sum4 = (g_terrainDataPS.atlasBorderSize.z * frac(sum) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum5 = (g_terrainDataPS.atlasBorderSize.w * frac(sum1) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum6 = (g_terrainDataPS.atlasBorderSize.z * frac(sum2) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum7 = (g_terrainDataPS.atlasBorderSize.w * frac(sum3) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float sum8 = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
    float sum9 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
    float sum10 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
    float sum11 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
    float sum12 = (g_terrainDataPS.atlasBorderSize.z * frac(sum8) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum13 = (g_terrainDataPS.atlasBorderSize.w * frac(sum9) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum14 = (g_terrainDataPS.atlasBorderSize.z * frac(sum10) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum15 = (g_terrainDataPS.atlasBorderSize.w * frac(sum11) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float product = sum8 * g_terrainDataPS.atlasParams.x;
    float product1 = sum9 * g_terrainDataPS.atlasParams.y;
    float product2 = sum10 * g_terrainDataPS.atlasParams.x;
    float product3 = sum11 * g_terrainDataPS.atlasParams.y;
    float sum16 = (g_terrainDataPS.atlasBorderSize.z * frac(sum8 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum17 = (g_terrainDataPS.atlasBorderSize.w * frac(sum9 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum18 = (g_terrainDataPS.atlasBorderSize.z * frac(sum10 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum19 = (g_terrainDataPS.atlasBorderSize.w * frac(sum11 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float gradientX = ddx(product);
    float gradientX1 = ddx(product1);
    float gradientX2 = ddx(product2);
    float gradientX3 = ddx(product3);
    float gradientY = ddy(product);
    float gradientY1 = ddy(product1);
    float gradientY2 = ddy(product2);
    float gradientY3 = ddy(product3);
    float4 albedoHeightAtlasSample = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum12, sum13),
        float2(gradientX, gradientX1), float2(gradientY, gradientY1));
    float4 albedoHeightAtlasSample1 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum14, sum15),
        float2(gradientX2, gradientX3), float2(gradientY2, gradientY3));
    float product4 = sum * g_terrainDataPS.atlasParams.x;
    float product5 = sum1 * g_terrainDataPS.atlasParams.y;
    float product6 = sum2 * g_terrainDataPS.atlasParams.x;
    float product7 = sum3 * g_terrainDataPS.atlasParams.y;
    float sum20 = (g_terrainDataPS.atlasBorderSize.z * frac(sum * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum21 = (g_terrainDataPS.atlasBorderSize.w * frac(sum1 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum22 = (g_terrainDataPS.atlasBorderSize.z * frac(sum2 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum23 = (g_terrainDataPS.atlasBorderSize.w * frac(sum3 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float gradientX4 = ddx(product4);
    float gradientX5 = ddx(product5);
    float gradientX6 = ddx(product6);
    float gradientX7 = ddx(product7);
    float gradientY4 = ddy(product4);
    float gradientY5 = ddy(product5);
    float gradientY6 = ddy(product6);
    float gradientY7 = ddy(product7);
    float4 albedoHeightAtlasSample2 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum4, sum5),
        float2(gradientX4, gradientX5), float2(gradientY4, gradientY5));
    float4 albedoHeightAtlasSample3 = tex2Dgrad(g_albedoHeightAtlasSampler, float2(sum6, sum7),
        float2(gradientX6, gradientX7), float2(gradientY6, gradientY7));
    float value = max(albedoHeightAtlasSample2.w, 0.003921569);
    float value1 = max(albedoHeightAtlasSample3.w, 0.003921569);
    float value2 = max(albedoHeightAtlasSample.w, 0.003921569);
    float value3 = max(albedoHeightAtlasSample1.w, 0.003921569);
    float2 product10 = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product11 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product10.yx, product11.yx), float4(1.0, 1.0, 1.0, 1.0));
    float dotProduct1 = dot(float4(albedoHeightAtlasSample2.w, albedoHeightAtlasSample3.w, albedoHeightAtlasSample.w,
        albedoHeightAtlasSample1.w), float4(product10.yx, product11.yx));
    float4 albedoHeightMacroAtlasSample = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum16, sum17),
        float2(gradientX * 0.125, gradientX1 * 0.125), float2(gradientY * 0.125, gradientY1 * 0.125));
    float4 albedoHeightMacroAtlasSample1 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum18, sum19),
        float2(gradientX2 * 0.125, gradientX3 * 0.125), float2(gradientY2 * 0.125, gradientY3 * 0.125));
    float4 albedoHeightMacroAtlasSample2 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum20, sum21),
        float2(gradientX4 * 0.125, gradientX5 * 0.125), float2(gradientY4 * 0.125, gradientY5 * 0.125));
    float4 albedoHeightMacroAtlasSample3 = tex2Dgrad(g_albedoHeightMacroAtlasSampler, float2(sum22, sum23),
        float2(gradientX6 * 0.125, gradientX7 * 0.125), float2(gradientY6 * 0.125, gradientY7 * 0.125));
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0));
    float value18 = g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w;
    float2 sum40 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value19 = sqrt(1.0 - min(dot(sum40.yx, sum40.yx), 1.0));
    float product42 = max(value19 - 0.99, 0.0) * 100.0;
    float2 sum41 = 1.0 - input.texcoord3.xy;
    float sum42 = 1.0 - sum41.y * sum41.x;
    float product43 = sum41.x * sum41.y;
    if (BakeShadow)
    {
        output.sv_target2.w = g_simplifiedDeferredParams.terrainBakedShadowFactor
            * (tex2D(g_shadowMapSampler, input.texcoord2.xy).y - 1.0) + 1.0;
    }
    else
    {
        output.sv_target2.w = 1.0;
    }
    output.sv_target4 = 0.0;
    float value12, value14, blended4, product40, value13, value15, value16, blended5, product28, product29, product41,
        product38, product39;
    float2 product8, ratio2, product9, ratio3;
    float3 sum47, sum48, sum49, factor1;
    float4 albedoHeightMacroAtlasSample4, albedoHeightMacroAtlasSample5, albedoHeightMacroAtlasSample6,
        albedoHeightMacroAtlasSample7, albedoHeightAtlasSample4, albedoHeightAtlasSample5, albedoHeightAtlasSample6,
        albedoHeightAtlasSample7;
    if (BlockLayersCount == 2)
    {
        product8 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        product9 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;
        dotProduct += dot(float4(product8.yx, product9.yx), float4(1.0, 1.0, 1.0, 1.0));
        ratio2 = product8 / dotProduct;
        ratio3 = product9 / dotProduct;
        float sum24 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum25 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum26 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum27 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float sum28 = g_terrainDataPS.atlasBorderSize.w * frac(sum25 * 0.125) + g_terrainDataPS.atlasBorderSize.y;
        float sum29 = g_terrainDataPS.atlasBorderSize.w * frac(sum27 * 0.125) + g_terrainDataPS.atlasBorderSize.y;
        float sum30 = (g_terrainDataPS.atlasBorderSize.z * frac(sum24 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x;
        float sum31 = (g_terrainDataPS.atlasBorderSize.z * frac(sum26 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z;
        float product20 = sum24 * g_terrainDataPS.atlasParams.x;
        float product21 = sum25 * g_terrainDataPS.atlasParams.y;
        float product22 = sum26 * g_terrainDataPS.atlasParams.x;
        float product23 = sum27 * g_terrainDataPS.atlasParams.y;
        float value8 = frac(sum24);
        float value9 = frac(sum26);
        float gradientX8 = ddx(product20);
        float gradientX9 = ddx(product21);
        float gradientX10 = ddx(product22);
        float gradientX11 = ddx(product23);
        float gradientY8 = ddy(product20);
        float gradientY9 = ddy(product21);
        float gradientY10 = ddy(product22);
        float gradientY11 = ddy(product23);
        albedoHeightMacroAtlasSample4 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2(sum30, sum28 * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y),
            float2(gradientX8 * 0.125, gradientX9 * 0.125), float2(gradientY8 * 0.125, gradientY9 * 0.125));
        albedoHeightMacroAtlasSample5 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2(sum31, sum29 * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w),
            float2(gradientX10 * 0.125, gradientX11 * 0.125), float2(gradientY10 * 0.125, gradientY11 * 0.125));
        float sum32 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum33 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum34 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum35 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float sum36 = g_terrainDataPS.atlasBorderSize.w * frac(sum33 * 0.125) + g_terrainDataPS.atlasBorderSize.y;
        float sum37 = g_terrainDataPS.atlasBorderSize.w * frac(sum35 * 0.125) + g_terrainDataPS.atlasBorderSize.y;
        float sum38 = (g_terrainDataPS.atlasBorderSize.z * frac(sum32 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x;
        float sum39 = (g_terrainDataPS.atlasBorderSize.z * frac(sum34 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z;
        float product24 = sum32 * g_terrainDataPS.atlasParams.x;
        float product25 = sum33 * g_terrainDataPS.atlasParams.y;
        float product26 = sum34 * g_terrainDataPS.atlasParams.x;
        float product27 = sum35 * g_terrainDataPS.atlasParams.y;
        float value10 = frac(sum32);
        float value11 = frac(sum34);
        float gradientX12 = ddx(product24);
        float gradientX13 = ddx(product25);
        float gradientX14 = ddx(product26);
        float gradientX15 = ddx(product27);
        float gradientY12 = ddy(product24);
        float gradientY13 = ddy(product25);
        float gradientY14 = ddy(product26);
        float gradientY15 = ddy(product27);
        albedoHeightMacroAtlasSample6 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2(sum38, sum36 * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y),
            float2(gradientX12 * 0.125, gradientX13 * 0.125), float2(gradientY12 * 0.125, gradientY13 * 0.125));
        albedoHeightMacroAtlasSample7 = tex2Dgrad(g_albedoHeightMacroAtlasSampler,
            float2(sum39, sum37 * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w),
            float2(gradientX14 * 0.125, gradientX15 * 0.125), float2(gradientY14 * 0.125, gradientY15 * 0.125));
        albedoHeightAtlasSample4 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value8 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum25) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), float2(gradientX8, gradientX9),
            float2(gradientY8, gradientY9));
        value12 = max(albedoHeightAtlasSample4.w, 0.003921569);
        albedoHeightAtlasSample5 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value9 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum27) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), float2(gradientX10, gradientX11),
            float2(gradientY10, gradientY11));
        value13 = max(albedoHeightAtlasSample5.w, 0.003921569);
        value14 = max(value13 * ratio2.x, value12 * ratio2.y);
        albedoHeightAtlasSample6 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value10 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum33) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), float2(gradientX12, gradientX13),
            float2(gradientY12, gradientY13));
        value15 = max(albedoHeightAtlasSample6.w, 0.003921569);
        product28 = value15 * ratio3.y;
        albedoHeightAtlasSample7 = tex2Dgrad(g_albedoHeightAtlasSampler,
            float2((g_terrainDataPS.atlasBorderSize.z * value11 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum35) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), float2(gradientX14, gradientX15),
            float2(gradientY14, gradientY15));
        value16 = max(albedoHeightAtlasSample7.w, 0.003921569);
        product29 = value16 * ratio3.x;
        product38 = max(albedoHeightMacroAtlasSample4.w, 0.003921569) * ratio2.y;
        product39 = max(albedoHeightMacroAtlasSample5.w, 0.003921569) * ratio2.x;
        product40 = max(albedoHeightMacroAtlasSample6.w, 0.003921569) * ratio3.y;
        product41 = max(albedoHeightMacroAtlasSample7.w, 0.003921569) * ratio3.x;
        if (BlendMode == 0)
        {
            blended4 = lerp(albedoHeightAtlasSample4.w, albedoHeightMacroAtlasSample4.w, input.texcoord3.y);
            blended5 = lerp(albedoHeightAtlasSample5.w, albedoHeightMacroAtlasSample5.w, input.texcoord3.y);
            sum47 = g_blockDataPS[1].blendMacroInfluence[0].x
                * (saturate(albedoHeightMacroAtlasSample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product43)
                - albedoHeightMacroAtlasSample4.xyz * sum42) + sum42 * albedoHeightMacroAtlasSample4.xyz;
            sum48 = g_blockDataPS[1].blendMacroInfluence[1].x
                * (saturate(albedoHeightMacroAtlasSample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product43)
                - albedoHeightMacroAtlasSample5.xyz * sum42) + sum42 * albedoHeightMacroAtlasSample5.xyz;
            sum49 = g_blockDataPS[1].blendMacroInfluence[2].x
                * (saturate(albedoHeightMacroAtlasSample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product43)
                - albedoHeightMacroAtlasSample6.xyz * sum42) + sum42 * albedoHeightMacroAtlasSample6.xyz;
            factor1 = saturate(albedoHeightMacroAtlasSample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product43);
        }
    }
    float blended2, sum50, blended3, blended, blended1;
    float3 sum44, sum45, sum46, factor;
    if (BlendMode == 0)
    {
        blended = lerp(albedoHeightAtlasSample2.w, albedoHeightMacroAtlasSample2.w, input.texcoord3.y);
        blended1 = lerp(albedoHeightAtlasSample3.w, albedoHeightMacroAtlasSample3.w, input.texcoord3.y);
        blended2 = lerp(albedoHeightAtlasSample.w, albedoHeightMacroAtlasSample.w, input.texcoord3.y);
        blended3 = lerp(albedoHeightAtlasSample1.w, albedoHeightMacroAtlasSample1.w, input.texcoord3.y);
        sum44 = g_blockDataPS[0].blendMacroInfluence[0].x
            * (saturate(albedoHeightMacroAtlasSample2.xyz - g_blockDataPS[0].tileColor[0].xyz * product43)
            - albedoHeightMacroAtlasSample2.xyz * sum42) + sum42 * albedoHeightMacroAtlasSample2.xyz;
        sum45 = g_blockDataPS[0].blendMacroInfluence[1].x
            * (saturate(albedoHeightMacroAtlasSample3.xyz - g_blockDataPS[0].tileColor[1].xyz * product43)
            - albedoHeightMacroAtlasSample3.xyz * sum42) + sum42 * albedoHeightMacroAtlasSample3.xyz;
        sum46 = g_blockDataPS[0].blendMacroInfluence[2].x
            * (saturate(albedoHeightMacroAtlasSample.xyz - g_blockDataPS[0].tileColor[2].xyz * product43)
            - albedoHeightMacroAtlasSample.xyz * sum42) + sum42 * albedoHeightMacroAtlasSample.xyz;
        factor = saturate(albedoHeightMacroAtlasSample1.xyz - g_blockDataPS[0].tileColor[3].xyz * product43);
        sum50 = input.texcoord3.y + input.texcoord3.x;
    }
    float2 ratio = product10 / dotProduct;
    float2 ratio1 = product11 / dotProduct;
    float product12 = value * ratio.y;
    float product13 = value1 * ratio.x;
    float product14 = value2 * ratio1.y;
    float product15 = value3 * ratio1.x;
    float product16 = value * ratio.y;
    float value4;
    if (BlockLayersCount == 1)
    {
        value4 = product16;
    }
    else
    {
        value4 = product12;
    }
    float product17 = value1 * ratio.x;
    float value5;
    if (BlockLayersCount == 1)
    {
        value5 = product17;
    }
    else
    {
        value5 = product13;
    }
    float product18 = value2 * ratio1.y;
    float value6;
    if (BlockLayersCount == 1)
    {
        value6 = product18;
    }
    else
    {
        value6 = product14;
    }
    float product19 = value3 * ratio1.x;
    float value7;
    if (BlockLayersCount == 1)
    {
        value7 = product19;
    }
    else
    {
        value7 = product15;
        dotProduct1 += dot(float4(albedoHeightAtlasSample4.w, albedoHeightAtlasSample5.w, albedoHeightAtlasSample6.w,
            albedoHeightAtlasSample7.w), float4(product8.yx, product9.yx));
    }
    float product34 = ratio.y * max(albedoHeightMacroAtlasSample2.w, 0.003921569);
    float product35 = ratio.x * max(albedoHeightMacroAtlasSample3.w, 0.003921569);
    float product36 = ratio1.y * max(albedoHeightMacroAtlasSample.w, 0.003921569);
    float product37 = ratio1.x * max(albedoHeightMacroAtlasSample1.w, 0.003921569);
    float dotProduct2 = dot(float4(product34, product35, product36, product37), float4(1.0, 1.0, 1.0, 1.0));
    float value17, product30, product32, product31, product33;
    if (BlockLayersCount == 2)
    {
        value17 = max(max(max(max(product19, product18), max(product17, product16)), 0.0),
            max(max(product29, product28), value14));
        product30 = max(value12 * ratio2.y - value17 + 0.05, 0.0) * ratio2.y;
        product31 = max(value13 * ratio2.x - value17 + 0.05, 0.0) * ratio2.x;
        product32 = max(value15 * ratio3.y - value17 + 0.05, 0.0) * ratio3.y;
        product33 = max(value16 * ratio3.x - value17 + 0.05, 0.0) * ratio3.x;
        dotProduct2 += dot(float4(product38, product39, product40, product41), float4(1.0, 1.0, 1.0, 1.0));
    }
    else
    {
        value17 = max(max(max(product15, product14), max(product13, product12)), 0.0);
    }
    float product44 = max(value4 + 0.05 - value17, 0.0) * ratio.y;
    float product45 = max(value5 + 0.05 - value17, 0.0) * ratio.x;
    float product46 = max(value6 + 0.05 - value17, 0.0) * ratio1.y;
    float product47 = max(value7 + 0.05 - value17, 0.0) * ratio1.x;
    float dotProduct3 = dot(float4(product44, product45, product46, product47), float4(1.0, 1.0, 1.0, 1.0));
    float3 sum77;
    if (BlendMode == 0)
    {
        float3 sum43 = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));
        if (BlockLayersCount == 2)
        {
            sum43 = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[1].xyz * ratio2.x
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + sum43)));
        }
        sum77 = globalAlbedoMapSample.xyz - sum43 * sum41.x;
    }
    float blended8, blended9, blended6, blended7;
    uint value26;
    if (BlockLayersCount == 2)
    {
        dotProduct3 += dot(float4(product30, product31, product32, product33), float4(1.0, 1.0, 1.0, 1.0));
        blended6 = lerp(product30 / dotProduct3, product38 / dotProduct2, input.texcoord3.y);
        blended7 = lerp(product31 / dotProduct3, product39 / dotProduct2, input.texcoord3.y);
        blended8 = lerp(product32 / dotProduct3, product40 / dotProduct2, input.texcoord3.y);
        blended9 = lerp(product33 / dotProduct3, product41 / dotProduct2, input.texcoord3.y);
        bool condition2 = blended8 < blended7;
        uint value24 = blended9 < blended7 ? 1u : 3u;
        uint value25 = blended9 < blended8 ? 2u : 3u;
        value26 = blended7 < blended6 ? (blended8 < blended6 ? (blended9 < blended6 ? 0u : 3u) : value25) : condition2
            ? value24 : value25;
    }
    float blended10 = lerp(product44 / dotProduct3, product34 / dotProduct2, input.texcoord3.y);
    float blended11 = lerp(product45 / dotProduct3, product35 / dotProduct2, input.texcoord3.y);
    float blended12 = lerp(product46 / dotProduct3, product36 / dotProduct2, input.texcoord3.y);
    float blended13 = lerp(product47 / dotProduct3, product37 / dotProduct2, input.texcoord3.y);
    bool condition = blended12 < blended11;
    uint value20 = blended13 < blended11 ? 1u : 3u;
    uint value21 = blended13 < blended12 ? 2u : 3u;
    uint value22 = blended11 < blended10 ? (blended12 < blended10 ? (blended13 < blended10 ? 0u : 3u) : value21)
        : condition ? value20 : value21;
    float dotProduct4 = dot(float4(blended10, blended11, blended12, blended13), fxo_table12_0[value22]);
    bool condition1 = 0.0 < dotProduct4;
    uint value23 = condition1 ? value22 : 0u;
    float3 sum74 = albedoHeightAtlasSample1.xyz * blended13
        + (albedoHeightAtlasSample.xyz * blended12
        + (albedoHeightAtlasSample2.xyz * blended10 + albedoHeightAtlasSample3.xyz * blended11));
    bool condition3, condition5, condition10;
    bool2 condition4;
    float sum55, value29, sum63, value33, value37, value38, value31, value30, product49, product53, value35, value34,
        value32, product51, product55, value36, sum57, sum56, sum65, sum64, sum58, sum66;
    float4 tileOffset23;
    uint value27, value28;
    if (BlockLayersCount == 2)
    {
        condition3 = (condition1 ? dotProduct4 : 0.0) < dot(float4(blended6, blended7, blended8, blended9),
            fxo_table12_0[value26]);
        value27 = condition3 ? value26 : value23;
        value28 = (condition3 ? 32u : 0u) / 32u;
        float sum51 = dot(g_blockDataPS[value28].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum52 = 0.5 - dot(g_blockDataPS[value28].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum53 = dot(g_blockDataPS[value28].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum54 = 0.5 - dot(g_blockDataPS[value28].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float4 tileOffset01 = g_blockDataPS[value28].tileOffset01;
        sum55 = (g_terrainDataPS.atlasBorderSize.z * frac(sum51) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.x;
        sum56 = (g_terrainDataPS.atlasBorderSize.w * frac(sum52) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.y;
        sum57 = (g_terrainDataPS.atlasBorderSize.z * frac(sum53) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.z;
        sum58 = (g_terrainDataPS.atlasBorderSize.w * frac(sum54) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.w;
        float sum59 = dot(g_blockDataPS[value28].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum60 = 0.5 - dot(g_blockDataPS[value28].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum61 = dot(g_blockDataPS[value28].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum62 = 0.5 - dot(g_blockDataPS[value28].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        value29 = frac(sum59);
        value30 = frac(sum60);
        value31 = frac(sum61);
        value32 = frac(sum62);
        tileOffset23 = g_blockDataPS[value28].tileOffset23;
        condition4 = value27 == uint2(1u, 2u);
        condition5 = value27 != 0u;
        float product48 = sum51 * g_terrainDataPS.atlasParams.x;
        product49 = sum52 * g_terrainDataPS.atlasParams.y;
        float product50 = sum53 * g_terrainDataPS.atlasParams.x;
        product51 = sum54 * g_terrainDataPS.atlasParams.y;
        sum63 = (g_terrainDataPS.atlasBorderSize.z * frac(sum51 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.x;
        sum64 = (g_terrainDataPS.atlasBorderSize.w * frac(sum52 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.y;
        sum65 = (g_terrainDataPS.atlasBorderSize.z * frac(sum53 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.z;
        sum66 = (g_terrainDataPS.atlasBorderSize.w * frac(sum54 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.w;
        float product52 = sum59 * g_terrainDataPS.atlasParams.x;
        product53 = sum60 * g_terrainDataPS.atlasParams.y;
        float product54 = sum61 * g_terrainDataPS.atlasParams.x;
        product55 = sum62 * g_terrainDataPS.atlasParams.y;
        value33 = frac(sum59 * 0.125);
        value34 = frac(sum60 * 0.125);
        value35 = frac(sum61 * 0.125);
        value36 = frac(sum62 * 0.125);
        value37 = condition5 ? (condition4.x ? ddy(product50) : condition4.y ? ddy(product52) : ddy(product54))
            : ddy(product48);
        value38 = condition5 ? (condition4.x ? ddx(product50) : condition4.y ? ddx(product52) : ddx(product54))
            : ddx(product48);
        sum74 = albedoHeightAtlasSample7.xyz * blended9
            + (albedoHeightAtlasSample6.xyz * blended8
            + (albedoHeightAtlasSample5.xyz * blended7 + (albedoHeightAtlasSample4.xyz * blended6 + sum74)));
        if (BlendMode == 1)
        {
            value23 = value27 + (condition3 ? 4u : 0u);
            condition10 = value23 == 6u;
        }
    }
    bool condition7, condition8, condition6;
    float value39, value42;
    if (BlendMode == 1 || BlockLayersCount == 1)
    {
        condition7 = value23 == 2u;
        condition6 = value23 == 1u;
        if (BlockLayersCount == 1)
        {
            condition8 = value23 != 0u;
            value38 = condition8 ? (condition6 ? gradientX6 : condition7 ? gradientX : gradientX2) : gradientX4;
            value42 = condition8 ? (condition6 ? gradientY6 : condition7 ? gradientY : gradientY2) : gradientY4;
            value39 = condition8 ? (condition6 ? sum6 : condition7 ? sum12 : sum14) : sum4;
        }
    }
    float value40;
    if (BlockLayersCount == 2)
    {
        value39 = condition5 ? (condition4.x ? sum57 : condition4.y
            ? (g_terrainDataPS.atlasBorderSize.z * value29 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.x
            : (g_terrainDataPS.atlasBorderSize.z * value31 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.z) : sum55;
    }
    else
    {
        value40 = condition8 ? (condition6 ? sum7 : condition7 ? sum13 : sum15) : sum5;
    }
    float value41;
    if (BlockLayersCount == 2)
    {
        value40 = condition5 ? (condition4.x ? sum58 : condition4.y
            ? (g_terrainDataPS.atlasBorderSize.w * value30 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.y
            : (g_terrainDataPS.atlasBorderSize.w * value32 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.w) : sum56;
    }
    else
    {
        value37 = value38;
        value41 = condition8 ? (condition6 ? gradientX7 : condition7 ? gradientX1 : gradientX3) : gradientX5;
    }
    float value43;
    if (BlockLayersCount == 2)
    {
        value41 = condition5 ? (condition4.x ? ddx(product51) : condition4.y ? ddx(product53) : ddx(product55))
            : ddx(product49);
        value42 = value37;
    }
    else
    {
        value43 = value42;
    }
    float value44;
    if (BlockLayersCount == 2)
    {
        value43 = value38;
    }
    else
    {
        value44 = condition8 ? (condition6 ? gradientY7 : condition7 ? gradientY1 : gradientY3) : gradientY5;
    }
    if (BlockLayersCount == 2)
    {
        value44 = condition5 ? (condition4.x ? ddy(product51) : condition4.y ? ddy(product53) : ddy(product55))
            : ddy(product49);
    }
    float4 normalGlossAtlasSample = g_normalGlossAtlas.SampleGrad(SS_TILES_shared, float2(value39, value40),
        float2(value38, value41), float2(value42, value44));
    float product56 = value37 * 0.125;
    float product57 = value41 * 0.125;
    float product58 = value43 * 0.125;
    float value45;
    if (BlockLayersCount == 1)
    {
        value45 = product56;
    }
    else
    {
        value45 = product58;
    }
    float value46;
    if (BlockLayersCount == 1)
    {
        value46 = product58;
    }
    else
    {
        value46 = product56;
    }
    float product59 = value44 * 0.125;
    float value47;
    if (BlockLayersCount == 1)
    {
        value47 = product59;
    }
    else
    {
        value47 = product57;
    }
    float value48;
    if (BlockLayersCount == 1)
    {
        value48 = product57;
    }
    else
    {
        value48 = product59;
    }
    float value49;
    if (BlockLayersCount == 1)
    {
        value49 = condition8 ? (condition6 ? sum22 : condition7 ? sum16 : sum18) : sum20;
    }
    else
    {
        value49 = condition5 ? (condition4.x ? sum65 : condition4.y
            ? (g_terrainDataPS.atlasBorderSize.z * value33 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.x
            : (g_terrainDataPS.atlasBorderSize.z * value35 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.z) : sum63;
    }
    float value50;
    if (BlockLayersCount == 1)
    {
        value50 = condition8 ? (condition6 ? sum23 : condition7 ? sum17 : sum19) : sum21;
    }
    else
    {
        value50 = condition5 ? (condition4.x ? sum66 : condition4.y
            ? (g_terrainDataPS.atlasBorderSize.w * value34 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.y
            : (g_terrainDataPS.atlasBorderSize.w * value36 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.w) : sum64;
    }
    float4 normalGlossMacroAtlasSample = g_normalGlossMacroAtlas.SampleGrad(SS_TILES_shared, float2(value49, value50),
        float2(value45, product57), float2(value46, product59));
    float value52;
    if (BlockLayersCount == 1)
    {
        value52 = g_blockDataPS[0].blendMacroInfluence[value23].z;
    }
    else
    {
        value52 = g_blockDataPS[value28].blendMacroInfluence[value27].z;
    }
    float value53;
    if (BlockLayersCount == 1)
    {
        value53 = min(normalGlossMacroAtlasSample.z, normalGlossAtlasSample.z);
    }
    else
    {
        value53 = min(normalGlossAtlasSample.z, normalGlossMacroAtlasSample.z);
    }
    float2 sum67 = normalGlossAtlasSample.yw * 2.0 - 1.0;
    float sum68 = product56 * g_screen.x + product58 * g_screen.x;
    float sum69 = value48 * g_screen.y + value47 * g_screen.y;
    bool condition9 = 50000.0 < dot(float2(sum68, sum69), float2(sum68, sum69));
    float3 ratio4 = (product59 * ddx(input.texcoord0.xyz) - product57 * ddy(input.texcoord0.xyz))
        / (value45 * product59 - value46 * product57);
    float dotProduct5 = dot(float3(sum40, value19), ratio4.zxy);
    float3 direction = normalize(float3(ratio4.zx - sum40 * dotProduct5, ratio4.y - value19 * dotProduct5));
    float2 product60 = sum40 * direction.yz;
    float2 product61 = direction.xz * sum40.yx;
    float2 blended15 = lerp(sum67, 0.0, input.texcoord3.y);
    float blended16 = lerp(sqrt(1.0 - min(dot(sum67.yx, sum67.yx), 1.0)), 1.0, input.texcoord3.y);
    float2 sum70 = normalGlossMacroAtlasSample.yw * 2.0 - 1.0;
    float2 sum71 = normalGlossMacroAtlasSample.yw * 2.0;
    float value54 = sqrt(1.0 - min(dot(sum70.yx, sum70.yx), 1.0));
    float value55;
    if (BlockLayersCount == 1)
    {
        value55 = g_blockDataPS[0].blendMacroInfluence[value23].y;
    }
    else
    {
        value55 = g_blockDataPS[value28].blendMacroInfluence[value27].y;
    }
    float blended17 = lerp(min(1.0, value55), 1.0, sum42);
    float3 direction1 = normalize(float3(blended15.yx + (blended17 * (sum71.yx - 1.0) + 0.0), blended16
        * (blended17 * (value54 - 1.0) + 1.0)));
    float2 sum72 = (condition9 ? sum40
        : float2(dot(direction1, float3(direction.x, direction.y * value19 - product60.y, sum40.x)),
        dot(direction1, float3(direction.y, product61.y - value19 * direction.x, sum40.y)))) * 0.5 + 0.5;
    float value51, sum76;
    float3 sum73, value57;
    if (BlendMode == 0)
    {
        if (BlockLayersCount == 1)
        {
            value51 = g_blockDataPS[0].tileColor[value23].w;
        }
        else
        {
            value51 = g_blockDataPS[value28].tileColor[value27].w;
        }
        sum73 = (g_blockDataPS[0].blendMacroInfluence[3].x * (factor - albedoHeightMacroAtlasSample1.xyz * sum42)
            + sum42 * albedoHeightMacroAtlasSample1.xyz) * blended13
            + (sum46 * blended12 + (sum44 * blended10 + blended11 * sum45));
        bool condition11;
        float value56;
        if (BlockLayersCount == 2)
        {
            sum73 = (g_blockDataPS[1].blendMacroInfluence[3].x * (factor1 - albedoHeightMacroAtlasSample7.xyz * sum42)
                + sum42 * albedoHeightMacroAtlasSample7.xyz) * blended9
                + (sum49 * blended8 + (sum48 * blended7 + (sum47 * blended6 + sum73)));
            condition11 = (condition3 ? 1 : false && condition1 ? -1 : 0) == 0;
        }
        else
        {
            value56 = dot(float4(blended, blended1, blended2, blended3), fxo_table12_0[value23]);
        }
        if (BlockLayersCount == 2)
        {
            value56 = dot(float4(condition11 ? blended : blended4, condition11 ? blended1 : blended5, condition11
                ? blended2 : lerp(albedoHeightAtlasSample6.w, albedoHeightMacroAtlasSample6.w, input.texcoord3.y),
                condition11 ? blended3 : lerp(albedoHeightAtlasSample7.w, albedoHeightMacroAtlasSample7.w,
                input.texcoord3.y)), fxo_table12_0[value27]);
        }
        sum76 = g_blendGlobalThreshold - value56;
    }
    else
    {
        float albedoHeightAtlasW;
        if (BlockLayersCount == 1)
        {
            albedoHeightAtlasW = albedoHeightAtlasSample1.w;
        }
        else
        {
            albedoHeightAtlasW = value23 == 3u ? albedoHeightAtlasSample1.w : value23 == 4u
                ? albedoHeightAtlasSample4.w : value23 == 5u ? albedoHeightAtlasSample5.w : condition10
                ? albedoHeightAtlasSample6.w : albedoHeightAtlasSample7.w;
        }
        float product62 = saturate((value23 == 0u ? albedoHeightAtlasSample2.w : condition6
            ? albedoHeightAtlasSample3.w : condition7 ? albedoHeightAtlasSample.w : albedoHeightAtlasW) * 3.0)
            * product43;
        float3 sum75 = albedoHeightMacroAtlasSample1.xyz * blended13
            + (albedoHeightMacroAtlasSample.xyz * blended12
            + (albedoHeightMacroAtlasSample2.xyz * blended10 + blended11 * albedoHeightMacroAtlasSample3.xyz));
        if (BlockLayersCount == 1)
        {
            value57 = lerp(sum75, sum74, product62);
        }
        else
        {
            value57 = lerp(albedoHeightMacroAtlasSample7.xyz * blended9
                + (albedoHeightMacroAtlasSample6.xyz * blended8
                + (albedoHeightMacroAtlasSample5.xyz * blended7
                + (albedoHeightMacroAtlasSample4.xyz * blended6 + sum75))), sum74, product62);
        }
    }
    float value58;
    if (BlendMode == 0)
    {
        value58 = saturate((normalGlossMacroAtlasSample.x - value51) * value52 + normalGlossAtlasSample.x);
    }
    else
    {
        value58 = max(normalGlossMacroAtlasSample.x * value52, normalGlossAtlasSample.x);
    }
    float2 blended14 = lerp(float2(value58, value53), normalGlossMacroAtlasSample.xz, input.texcoord3.y);
    output.sv_target1 = float4(sum72.y,
        (condition9 ? value19 : dot(direction1, float3(direction.z, product61.x - product60.x, value19))) * 0.5 + 0.5,
        sum72.x, 1.0 - blended14.y);
    output.sv_target0 = float4(saturate(blended14.y * 3.0 - 2.0) * 0.23137255, blended14.x, max(product42, 0.6)
        * saturate(value18 - dotProduct1 * 0.4), 0.06666667);
    if (BlendMode == 0)
    {
        output.sv_target2.xyz = sum74 * product43
            + (sum77 * saturate(saturate(sum76 / g_blendGlobalThreshold) + sum50) + sum41.x * sum73);
    }
    else
    {
        output.sv_target2.xyz = lerp(value57, globalAlbedoMapSample.xyz, input.texcoord3.x);
    }
    return output;
}

VS_OUTPUT fxo_entry13(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float4 product = input.texcoord0 * g_terrainScale;
    float3 sum = product.x * g_blockDataVS.worldMatrix[0].xyz + product.y * g_blockDataVS.worldMatrix[2].xyz
        + g_blockDataVS.worldMatrix[3].xyz;
    float factor = saturate(length(sum.xz - g_lodCameraPos.xz) * g_blockLodParams.x + g_blockLodParams.y);
    float2 sum1 = factor * input.texcoord0.zw * g_blockResolution + input.texcoord0.xy;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum2 = value + 1.0;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product2 = (value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum3 = (value1 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float3 product3 = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product1, (sum3 - 0.5) * g_atlasDescHM.tex.x, sum1.x),
        lerp(product2, (sum2 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum1.y)), 0.0,
        0.0)).x * g_blockDataVS.worldMatrix[1].xyz;
    float sum5 = product3.y + sum.y;
    float2 sum4 = product3.xz + (factor * product.zw * g_blockResolution + sum.xz);
    float4 transformed = mul(float4(float3(sum4.x, sum5, sum4.y), 1.0), g_jitteredViewProjMat);
    float2 sum6 = sum4 - g_lodCameraPos.xz;
    float vectorLength = length(float3(sum6.x, sum5 - g_lodCameraPos.y, sum6.y));
    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum4.x, sum5, sum4.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * sum1.xyxy + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord2 = float4(g_blockDataVS.shadowSize.y * sum1 + g_blockDataVS.shadowSize.x,
        (sum4 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw)
        * float2(1.0, -1.0) + float2(0.0, 1.0));
    output.texcoord3 = float4(saturate(vectorLength * g_terrainDataVS.texLodDists.x + g_terrainDataVS.texLodDists.y),
        saturate(vectorLength * g_terrainDataVS.texLodDists.z), 0.0, 0.0);
    output.texcoord4 = sum1;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_bakeShadow, g_blendMode, g_blockLayersCount);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_bakeShadow, g_blendMode, g_blockLayersCount);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry4(g_bakeShadow, g_blendMode, g_blockLayersCount);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry12(g_bakeShadow, g_blendMode, g_blockLayersCount);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry12(g_bakeShadow, g_blendMode, g_blockLayersCount);
    }
}

