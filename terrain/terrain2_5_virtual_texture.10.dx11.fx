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
float4 g_vtTileParams;
float4 g_FSQuadWSBound;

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
selection bool g_writeDisplacements = false : [true, false];
selection bool g_bakeShadow = false : [true, false];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection int g_blendMode = 0 : [0, 1];
selection bool g_readDetail = true : [false, true];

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

sampler g_normalGlossMacroAtlasSampler = sampler_state
{
    Texture = g_normalGlossMacroAtlas;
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

sampler g_vtHeightMapAtlas0TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtHeightMapAtlas0Texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = (g_vtColorPassFilter == 1) ? LINEAR : ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = (g_vtColorPassFilter == 1) ? 1 : (g_vtColorPassFilter == 6) ? 2 : (g_vtColorPassFilter == 7) ? 4 : (g_vtColorPassFilter == 8) ? 8 : 16;
        MipLODBias = 0.0;
    };
};

sampler g_vtHeightMapIndirectionTexture0Sampler = sampler_state
{
    Texture = g_vtHeightMapFrustum0IndirectionTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float2 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
};

struct VS_INPUT_1
{
    float4 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 sum = (input.position0.xy * 0.5 + 0.5) * g_FSQuadWSBound.zw + g_FSQuadWSBound.xy;

    output.sv_position0 = sum.x * g_viewProjMat[0] + sum.y * g_viewProjMat[2] + g_viewProjMat[3];
    output.texcoord0 = float3(sum.x, 0.0, sum.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 transformed = mul(float4(input.texcoord0, 1.0), g_vtHeightMapFrustum0IndirectionTexMat);
    float2 sum = transformed.xy - floor(transformed.xy);
    bool2 condition = transformed.zw == saturate(transformed.zw);
    float4 vtHeightMapFrustum0IndirectionTextureXyzw;

    if (condition.y && condition.x)
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = tex2Dlod(g_vtHeightMapIndirectionTexture0Sampler,
            float4(sum, 0.0, 0.0));
    }
    else
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = 0.0;
    }

    float3 value;

    if (vtHeightMapFrustum0IndirectionTextureXyzw.w != 0.0)
    {
        float factor = saturate(frac((g_vtParams.x + 65536.0 - vtHeightMapFrustum0IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);

        value = factor * (tex2Dlod(g_vtHeightMapAtlas0TextureSmlOrigSampler,
            float4(floor(abs(vtHeightMapFrustum0IndirectionTextureXyzw.w)) * g_vtHeightMapAtlas0Params.xy * sum
            + vtHeightMapFrustum0IndirectionTextureXyzw.xy, 0.0, 0.0)).xyw - 0.5) + 0.5;
    }
    else
    {
        value = 0.5;
    }

    output.sv_target0 = float4(0.0, (value * 2.0 - 1.0) * 0.5 + 0.5);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform bool BakeShadow)
{
    VS_OUTPUT_1 output;
    float value = floor(g_blockAtlasIdx * g_atlasDescHM.grid.z);
    float value1 = floor(g_blockAtlasIdx - value / g_atlasDescHM.grid.z);
    float sum = value + 1.0;
    float product = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product1 = (value * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum1 = (value1 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product, (sum1 - 0.5) * g_atlasDescHM.tex.x, input.texcoord0.x),
        lerp(product1, (sum * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
        input.texcoord0.y)), 0.0, 0.0));
    float2 product2 = input.texcoord0.xy * g_terrainScale;
    float2 sum2 = product2.x * g_blockDataVS.worldMatrix[0].xz + product2.y * g_blockDataVS.worldMatrix[2].xz
        + g_blockDataVS.worldMatrix[3].xz;
    float4 transformed = mul(float4(float3(sum2.x, atlasTilesHMSample.x, sum2.y), 1.0), g_viewProjMat);
    float2 sum3 = sum2 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;

    output.sv_position0 = transformed;
    output.texcoord0 = float4(sum2.x, atlasTilesHMSample.x, sum2.y, transformed.w);
    output.texcoord1 = g_blockDataVS.normalBlendBorderSize.yyww * input.texcoord0.xyxy
        + g_blockDataVS.normalBlendBorderSize.xxzz;
    output.texcoord3 = 0.0;
    output.texcoord4 = input.texcoord0.xy;

    float value2;
    float2 product3;

    if (BakeShadow)
    {
        product3 = sum3 * float2(1.0, -1.0);
        value2 = product3.y;
    }
    else
    {
        value2 = -sum3.y;
        output.texcoord2.xyz = float3(0.0, 0.0, sum3.x);
    }

    if (BakeShadow)
    {
        output.texcoord2.xyz = float3(g_blockDataVS.shadowSize.y * input.texcoord0.xy + g_blockDataVS.shadowSize.x,
            product3.x + 0.0);
    }

    output.texcoord2.w = value2 + 1.0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    if (0.0001 >= tex2D(g_holesMapSampler, input.texcoord4).x)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 sum = min(max(input.texcoord0.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value = min(max(floor(sum * g_atlasDescHM.grid.xy), 0.0), 1.0 / g_atlasDescHM.grid.zw - 1.0);
    float2 sum1 = sum * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float sum2 = value1 + 1.0;
    float product = (value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum3 = (value2 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

    output.sv_target0 = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product, (sum3 - 0.5) * g_atlasDescHM.tex.x, sum1.x),
        lerp(product1, (sum2 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum1.y)), 0.0,
        0.0)).x;

    return output;
}

static const float4 fxo_table5_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT_1 input, uniform bool BakeShadow, uniform int BlendMode, uniform int BlockLayersCount,
    uniform bool ReadDetail, uniform bool WriteDisplacements)
{
    PS_OUTPUT_1 output;
    float2 product = tex2D(g_blendMapSampler0Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.yx;
    float2 product1 = tex2D(g_blendMapSampler1Sampler, input.texcoord1.zw).yw * g_blockDataPS[0].layerMask.wz;
    float dotProduct = dot(float4(product.yx, product1.yx), float4(1.0, 1.0, 1.0, 1.0));
    float4 globalAlbedoMapSample = tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0));
    float sum2 = dot(g_blockDataPS[0].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
    float sum3 = 0.5 - dot(g_blockDataPS[0].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
    float sum4 = dot(g_blockDataPS[0].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
    float sum5 = 0.5 - dot(g_blockDataPS[0].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
    float sum6 = (g_terrainDataPS.atlasBorderSize.z * frac(sum2 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum7 = (g_terrainDataPS.atlasBorderSize.w * frac(sum3 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum8 = (g_terrainDataPS.atlasBorderSize.z * frac(sum4 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum9 = (g_terrainDataPS.atlasBorderSize.w * frac(sum5 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float4 albedoHeightMacroAtlasSample = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2(sum6, sum7), 0.0, g_vtTileParams.y));
    float sum10 = dot(g_blockDataPS[0].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
    float sum11 = 0.5 - dot(g_blockDataPS[0].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
    float sum12 = dot(g_blockDataPS[0].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
    float sum13 = 0.5 - dot(g_blockDataPS[0].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
    float sum14 = (g_terrainDataPS.atlasBorderSize.z * frac(sum10 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum15 = (g_terrainDataPS.atlasBorderSize.w * frac(sum11 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum16 = (g_terrainDataPS.atlasBorderSize.z * frac(sum12 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum17 = (g_terrainDataPS.atlasBorderSize.w * frac(sum13 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float4 albedoHeightMacroAtlasSample1 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2(sum14, sum15), 0.0, g_vtTileParams.y));
    float4 albedoHeightMacroAtlasSample2 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2(sum16, sum17), 0.0, g_vtTileParams.y));
    float4 albedoHeightMacroAtlasSample3 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
        float4(float2(sum8, sum9), 0.0, g_vtTileParams.y));
    float sum39 = (g_terrainDataPS.atlasBorderSize.z * frac(sum2) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.x;
    float sum40 = (g_terrainDataPS.atlasBorderSize.w * frac(sum3) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.y;
    float sum41 = (g_terrainDataPS.atlasBorderSize.z * frac(sum4) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset23.z;
    float sum42 = (g_terrainDataPS.atlasBorderSize.w * frac(sum5) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset23.w;
    float sum43 = (g_terrainDataPS.atlasBorderSize.z * frac(sum10) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.x;
    float sum44 = (g_terrainDataPS.atlasBorderSize.w * frac(sum11) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.y;
    float sum45 = (g_terrainDataPS.atlasBorderSize.z * frac(sum12) + g_terrainDataPS.atlasBorderSize.x)
        * g_terrainDataPS.atlasParams.x + g_blockDataPS[0].tileOffset01.z;
    float sum46 = (g_terrainDataPS.atlasBorderSize.w * frac(sum13) + g_terrainDataPS.atlasBorderSize.y)
        * g_terrainDataPS.atlasParams.y + g_blockDataPS[0].tileOffset01.w;
    float2 sum47 = tex2Dlod(g_normalMapSampler, float4(input.texcoord1.xy, 0.0, 0.0)).yw * 2.0 - 1.0;
    float value11 = sqrt(1.0 - min(dot(sum47.yx, sum47.yx), 1.0));
    float value12 = max(max(value11 - 0.99, 0.0) * 100.0, 0.6);
    float4 albedoHeightAtlasSample = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
        float4(float2(sum43, sum44), 0.0, g_vtTileParams.x));
    float4 albedoHeightAtlasSample1 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
        float4(float2(sum45, sum46), 0.0, g_vtTileParams.x));
    float4 albedoHeightAtlasSample2 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
        float4(float2(sum39, sum40), 0.0, g_vtTileParams.x));
    float4 albedoHeightAtlasSample3 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
        float4(float2(sum41, sum42), 0.0, g_vtTileParams.x));
    float dotProduct4 = dot(float4(albedoHeightAtlasSample.w, albedoHeightAtlasSample1.w, albedoHeightAtlasSample2.w,
        albedoHeightAtlasSample3.w), float4(product.yx, product1.yx));

    if (BakeShadow)
    {
        output.sv_target2.x = tex2D(g_shadowMapSampler, input.texcoord2.xy).y;
    }
    else
    {
        output.sv_target2.x = 1.0;
    }

    output.sv_target2.zw = 0.0;

    float product12, product13, product14, product15;
    float2 product2, ratio2, product3, ratio3;
    float3 blended2, blended3, factor1;
    float4 albedoHeightMacroAtlasSample4, albedoHeightMacroAtlasSample5, albedoHeightMacroAtlasSample6,
        albedoHeightMacroAtlasSample7, albedoHeightAtlasSample4, albedoHeightAtlasSample5, albedoHeightAtlasSample6,
        albedoHeightAtlasSample7;

    if (BlockLayersCount == 2)
    {
        product2 = tex2D(g_blendMapSampler2Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.yx;
        product3 = tex2D(g_blendMapSampler3Sampler, input.texcoord1.zw).yw * g_blockDataPS[1].layerMask.wz;
        dotProduct += dot(float4(product2.yx, product3.yx), float4(1.0, 1.0, 1.0, 1.0));
        ratio2 = product2 / dotProduct;
        ratio3 = product3 / dotProduct;

        float sum18 = dot(g_blockDataPS[1].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        float sum19 = 0.5 - dot(g_blockDataPS[1].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        float sum20 = dot(g_blockDataPS[1].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        float sum21 = 0.5 - dot(g_blockDataPS[1].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        float product4 = sum19 * 0.125;
        float product5 = sum21 * 0.125;
        float value = frac(sum18);
        float value1 = frac(sum20);
        float value2 = frac(sum18 * 0.125);
        float value3 = frac(sum20 * 0.125);

        albedoHeightMacroAtlasSample4 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value2 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product4) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), 0.0, g_vtTileParams.y));
        albedoHeightMacroAtlasSample5 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value3 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product5) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), 0.0, g_vtTileParams.y));

        float sum22 = dot(g_blockDataPS[1].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        float sum23 = 0.5 - dot(g_blockDataPS[1].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        float sum24 = dot(g_blockDataPS[1].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        float sum25 = 0.5 - dot(g_blockDataPS[1].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        float product6 = sum23 * 0.125;
        float product7 = sum25 * 0.125;
        float value4 = frac(sum22);
        float value5 = frac(sum24);
        float value6 = frac(sum22 * 0.125);
        float value7 = frac(sum24 * 0.125);

        albedoHeightMacroAtlasSample6 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value6 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(product6) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), 0.0, g_vtTileParams.y));
        albedoHeightMacroAtlasSample7 = tex2Dlod(g_albedoHeightMacroAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value7 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(product7) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), 0.0, g_vtTileParams.y));
        product12 = max(albedoHeightMacroAtlasSample4.w, 0.003921569) * ratio2.y;
        product13 = max(albedoHeightMacroAtlasSample5.w, 0.003921569) * ratio2.x;
        product14 = max(albedoHeightMacroAtlasSample6.w, 0.003921569) * ratio3.y;
        product15 = max(albedoHeightMacroAtlasSample7.w, 0.003921569) * ratio3.x;
        albedoHeightAtlasSample4 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum19) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.y), 0.0, g_vtTileParams.x));
        albedoHeightAtlasSample5 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value1 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset01.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum21) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset01.w), 0.0, g_vtTileParams.x));
        albedoHeightAtlasSample6 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value4 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.x,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum23) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.y), 0.0, g_vtTileParams.x));
        albedoHeightAtlasSample7 = tex2Dlod(g_albedoHeightAtlasSamplerBilinearSampler,
            float4(float2((g_terrainDataPS.atlasBorderSize.z * value5 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + g_blockDataPS[1].tileOffset23.z,
            (g_terrainDataPS.atlasBorderSize.w * frac(sum25) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + g_blockDataPS[1].tileOffset23.w), 0.0, g_vtTileParams.x));

        if (BlendMode == 0 && !ReadDetail)
        {
            blended2 = lerp(albedoHeightMacroAtlasSample7.xyz, saturate(albedoHeightMacroAtlasSample7.xyz),
                g_blockDataPS[1].blendMacroInfluence[3].x);
            blended3 = lerp(albedoHeightMacroAtlasSample6.xyz, saturate(albedoHeightMacroAtlasSample6.xyz),
                g_blockDataPS[1].blendMacroInfluence[2].x);
            factor1 = saturate(albedoHeightMacroAtlasSample5.xyz);
        }
    }

    float sum1, sum27, product17, sum38, albedoHeightMacroAtlasW2, value13, blended4, albedoHeightMacroAtlasW,
        albedoHeightMacroAtlasW1, albedoHeightMacroAtlasW3, value14, value15, value16, blended5;
    float3 blended, blended1, factor, product16, sum28, sum29, sum30, sum31, sum32, sum33, product18, sum34, sum36;

    if (BlendMode == 0 || ReadDetail)
    {
        sum1 = 1.0 - g_vtTileParams.z;

        if (BlendMode == 0)
        {
            if (!ReadDetail)
            {
                blended = lerp(albedoHeightMacroAtlasSample.xyz, saturate(albedoHeightMacroAtlasSample.xyz),
                    g_blockDataPS[0].blendMacroInfluence[2].x);
                blended1 = lerp(albedoHeightMacroAtlasSample1.xyz, saturate(albedoHeightMacroAtlasSample1.xyz),
                    g_blockDataPS[0].blendMacroInfluence[0].x);
                factor = saturate(albedoHeightMacroAtlasSample2.xyz);
            }

            sum38 = g_vtTileParams.w + g_vtTileParams.z;

            if (ReadDetail)
            {
                albedoHeightMacroAtlasW = lerp(albedoHeightAtlasSample.w, albedoHeightMacroAtlasSample1.w,
                    g_vtTileParams.w);
                albedoHeightMacroAtlasW1 = lerp(albedoHeightAtlasSample1.w, albedoHeightMacroAtlasSample2.w,
                    g_vtTileParams.w);
                albedoHeightMacroAtlasW2 = lerp(albedoHeightAtlasSample2.w, albedoHeightMacroAtlasSample.w,
                    g_vtTileParams.w);
                albedoHeightMacroAtlasW3 = lerp(albedoHeightAtlasSample3.w, albedoHeightMacroAtlasSample3.w,
                    g_vtTileParams.w);

                if (BlockLayersCount == 2)
                {
                    blended4 = lerp(albedoHeightAtlasSample4.w, albedoHeightMacroAtlasSample4.w, g_vtTileParams.w);
                    blended5 = lerp(albedoHeightAtlasSample5.w, albedoHeightMacroAtlasSample5.w, g_vtTileParams.w);
                }
            }
        }

        if (ReadDetail)
        {
            float sum26 = 1.0 - g_vtTileParams.w;

            sum27 = 1.0 - sum26 * sum1;
            product17 = sum1 * sum26;
            value13 = max(albedoHeightAtlasSample.w, 0.003921569);
            value14 = max(albedoHeightAtlasSample1.w, 0.003921569);
            value15 = max(albedoHeightAtlasSample2.w, 0.003921569);
            value16 = max(albedoHeightAtlasSample3.w, 0.003921569);

            if (BlendMode == 0)
            {
                if (BlockLayersCount == 2)
                {
                    product16 = sum27 * albedoHeightMacroAtlasSample4.xyz;
                    sum28 = g_blockDataPS[1].blendMacroInfluence[3].x
                        * (saturate(albedoHeightMacroAtlasSample7.xyz - g_blockDataPS[1].tileColor[3].xyz * product17)
                        - albedoHeightMacroAtlasSample7.xyz * sum27) + sum27 * albedoHeightMacroAtlasSample7.xyz;
                    sum29 = g_blockDataPS[1].blendMacroInfluence[2].x
                        * (saturate(albedoHeightMacroAtlasSample6.xyz - g_blockDataPS[1].tileColor[2].xyz * product17)
                        - albedoHeightMacroAtlasSample6.xyz * sum27) + sum27 * albedoHeightMacroAtlasSample6.xyz;
                    sum30 = g_blockDataPS[1].blendMacroInfluence[1].x
                        * (saturate(albedoHeightMacroAtlasSample5.xyz - g_blockDataPS[1].tileColor[1].xyz * product17)
                        - albedoHeightMacroAtlasSample5.xyz * sum27) + sum27 * albedoHeightMacroAtlasSample5.xyz;
                    sum36 = albedoHeightMacroAtlasSample4.xyz - g_blockDataPS[1].tileColor[0].xyz * product17;
                }

                sum31 = g_blockDataPS[0].blendMacroInfluence[1].x
                    * (saturate(albedoHeightMacroAtlasSample2.xyz - g_blockDataPS[0].tileColor[1].xyz * product17)
                    - albedoHeightMacroAtlasSample2.xyz * sum27) + sum27 * albedoHeightMacroAtlasSample2.xyz;
                sum32 = g_blockDataPS[0].blendMacroInfluence[0].x
                    * (saturate(albedoHeightMacroAtlasSample1.xyz - g_blockDataPS[0].tileColor[0].xyz * product17)
                    - albedoHeightMacroAtlasSample1.xyz * sum27) + sum27 * albedoHeightMacroAtlasSample1.xyz;
                sum33 = g_blockDataPS[0].blendMacroInfluence[2].x
                    * (saturate(albedoHeightMacroAtlasSample.xyz - g_blockDataPS[0].tileColor[2].xyz * product17)
                    - albedoHeightMacroAtlasSample.xyz * sum27) + sum27 * albedoHeightMacroAtlasSample.xyz;
                product18 = sum27 * albedoHeightMacroAtlasSample3.xyz;
                sum34 = albedoHeightMacroAtlasSample3.xyz - g_blockDataPS[0].tileColor[3].xyz * product17;
            }
        }
    }

    float2 ratio = product / dotProduct;
    float2 ratio1 = product1 / dotProduct;
    float product8 = ratio.y * max(albedoHeightMacroAtlasSample1.w, 0.003921569);
    float product9 = ratio.x * max(albedoHeightMacroAtlasSample2.w, 0.003921569);
    float product10 = ratio1.y * max(albedoHeightMacroAtlasSample.w, 0.003921569);
    float product11 = ratio1.x * max(albedoHeightMacroAtlasSample3.w, 0.003921569);
    float dotProduct1 = dot(float4(product8, product9, product10, product11), float4(1.0, 1.0, 1.0, 1.0));

    if (BlockLayersCount == 2)
    {
        dotProduct4 += dot(float4(albedoHeightAtlasSample4.w, albedoHeightAtlasSample5.w, albedoHeightAtlasSample6.w,
            albedoHeightAtlasSample7.w), float4(product2.yx, product3.yx));
    }

    float factor2 = saturate((g_dxt1FormatGlobalAM ? 0.0 : globalAlbedoMapSample.w) - dotProduct4 * 0.4);

    output.sv_target1.z = value12 * factor2;

    float3 sum52;

    if (BlendMode == 0)
    {
        float3 sum = g_blockDataPS[0].tileMacroColor[3].xyz * ratio1.x
            + (g_blockDataPS[0].tileMacroColor[2].xyz * ratio1.y
            + (g_blockDataPS[0].tileMacroColor[0].xyz * ratio.y + ratio.x * g_blockDataPS[0].tileMacroColor[1].xyz));

        if (BlockLayersCount == 2)
        {
            sum = g_blockDataPS[1].tileMacroColor[3].xyz * ratio3.x
                + (g_blockDataPS[1].tileMacroColor[2].xyz * ratio3.y
                + (g_blockDataPS[1].tileMacroColor[1].xyz * ratio2.x
                + (g_blockDataPS[1].tileMacroColor[0].xyz * ratio2.y + sum)));
        }

        sum52 = globalAlbedoMapSample.xyz - sum * sum1;

        if (BlockLayersCount == 1 && !ReadDetail)
        {
            albedoHeightMacroAtlasW = albedoHeightMacroAtlasSample1.w;
            albedoHeightMacroAtlasW1 = albedoHeightMacroAtlasSample2.w;
            albedoHeightMacroAtlasW2 = albedoHeightMacroAtlasSample.w;
            albedoHeightMacroAtlasW3 = albedoHeightMacroAtlasSample3.w;
        }
    }

    float sum51, dotProduct3, sum53, value21, value20, value19;
    float2 sum48;

    if (WriteDisplacements)
    {
        float power = pow(albedoHeightMacroAtlasSample1.w, g_blockDataPS[0].macroDisplacement[0].z);
        float power1 = pow(albedoHeightMacroAtlasSample2.w, g_blockDataPS[0].macroDisplacement[1].z);

        sum48 = sum47 * 0.5 + 0.5;

        float sum49 = min(pow(albedoHeightMacroAtlasSample.w, g_blockDataPS[0].macroDisplacement[2].z), 1.0)
            * g_blockDataPS[0].macroDisplacement[2].x + g_blockDataPS[0].macroDisplacement[2].y
            + (min(pow(albedoHeightAtlasSample2.w, g_blockDataPS[0].microDisplacement[2].z), 1.0)
            * g_blockDataPS[0].microDisplacement[2].x + g_blockDataPS[0].microDisplacement[2].y);
        float sum50 = min(pow(albedoHeightMacroAtlasSample3.w, g_blockDataPS[0].macroDisplacement[3].z), 1.0)
            * g_blockDataPS[0].macroDisplacement[3].x + g_blockDataPS[0].macroDisplacement[3].y
            + (min(pow(albedoHeightAtlasSample3.w, g_blockDataPS[0].microDisplacement[3].z), 1.0)
            * g_blockDataPS[0].microDisplacement[3].x + g_blockDataPS[0].microDisplacement[3].y);
        float value17 = max(min(power, 1.0) * g_blockDataPS[0].macroDisplacement[0].x
            + g_blockDataPS[0].macroDisplacement[0].y
            + (min(pow(albedoHeightAtlasSample.w, g_blockDataPS[0].microDisplacement[0].z), 1.0)
            * g_blockDataPS[0].microDisplacement[0].x + g_blockDataPS[0].microDisplacement[0].y), -1.0);
        float value18 = max(min(power1, 1.0) * g_blockDataPS[0].macroDisplacement[1].x
            + g_blockDataPS[0].macroDisplacement[1].y
            + (min(pow(albedoHeightAtlasSample1.w, g_blockDataPS[0].microDisplacement[1].z), 1.0)
            * g_blockDataPS[0].microDisplacement[1].x + g_blockDataPS[0].microDisplacement[1].y), -1.0);

        dotProduct3 = dot(float4(min(value17, 1.0), min(value18, 1.0), min(max(sum49, -1.0), 1.0),
            min(max(sum50, -1.0), 1.0)), float4(ratio.yx, ratio1.yx));
        sum53 = 0.8 - factor2 * value12;

        if (BlockLayersCount == 2)
        {
            float power2 = pow(albedoHeightMacroAtlasSample6.w, g_blockDataPS[1].macroDisplacement[2].z);
            float power3 = pow(albedoHeightMacroAtlasSample5.w, g_blockDataPS[1].macroDisplacement[1].z);
            float power4 = pow(albedoHeightMacroAtlasSample4.w, g_blockDataPS[1].macroDisplacement[0].z);

            sum51 = min(pow(albedoHeightMacroAtlasSample7.w, g_blockDataPS[1].macroDisplacement[3].z), 1.0)
                * g_blockDataPS[1].macroDisplacement[3].x + g_blockDataPS[1].macroDisplacement[3].y
                + (min(pow(albedoHeightAtlasSample7.w, g_blockDataPS[1].microDisplacement[3].z), 1.0)
                * g_blockDataPS[1].microDisplacement[3].x + g_blockDataPS[1].microDisplacement[3].y);
            value19 = max(min(power4, 1.0) * g_blockDataPS[1].macroDisplacement[0].x
                + g_blockDataPS[1].macroDisplacement[0].y
                + (min(pow(albedoHeightAtlasSample4.w, g_blockDataPS[1].microDisplacement[0].z), 1.0)
                * g_blockDataPS[1].microDisplacement[0].x + g_blockDataPS[1].microDisplacement[0].y), -1.0);
            value20 = max(min(power3, 1.0) * g_blockDataPS[1].macroDisplacement[1].x
                + g_blockDataPS[1].macroDisplacement[1].y
                + (min(pow(albedoHeightAtlasSample5.w, g_blockDataPS[1].microDisplacement[1].z), 1.0)
                * g_blockDataPS[1].microDisplacement[1].x + g_blockDataPS[1].microDisplacement[1].y), -1.0);
            value21 = max(min(power2, 1.0) * g_blockDataPS[1].macroDisplacement[2].x
                + g_blockDataPS[1].macroDisplacement[2].y
                + (min(pow(albedoHeightAtlasSample6.w, g_blockDataPS[1].microDisplacement[2].z), 1.0)
                * g_blockDataPS[1].microDisplacement[2].x + g_blockDataPS[1].microDisplacement[2].y), -1.0);
        }
    }

    float ratio8, value22, value30, value23, value24, value25, product27, product28, ratio9, ratio10, ratio11;

    if (BlockLayersCount == 2)
    {
        dotProduct1 += dot(float4(product12, product13, product14, product15), float4(1.0, 1.0, 1.0, 1.0));
        ratio8 = product12 / dotProduct1;
        ratio9 = product13 / dotProduct1;
        ratio10 = product14 / dotProduct1;
        ratio11 = product15 / dotProduct1;

        if (ReadDetail)
        {
            value22 = max(albedoHeightAtlasSample4.w, 0.003921569);
            value23 = max(albedoHeightAtlasSample5.w, 0.003921569);
            value24 = max(albedoHeightAtlasSample6.w, 0.003921569);
            value25 = max(albedoHeightAtlasSample7.w, 0.003921569);
            product27 = ratio3.y * value24;
            product28 = ratio3.x * value25;
            value30 = max(ratio2.x * value23, ratio2.y * value22);
        }
    }

    float product33, dotProduct5, blended10, product35, blended11, blended12, blended13, product34, product36;
    uint value38;

    if (ReadDetail)
    {
        float product19 = value13 * ratio.y;
        float product20 = value14 * ratio.x;
        float product21 = value15 * ratio1.y;
        float product22 = value16 * ratio1.x;
        float product23 = value13 * ratio.y;
        float value26;

        if (BlockLayersCount == 1)
        {
            value26 = product23;
        }
        else
        {
            value26 = product19;
        }

        float product24 = value14 * ratio.x;
        float value27;

        if (BlockLayersCount == 1)
        {
            value27 = product24;
        }
        else
        {
            value27 = product20;
        }

        float product25 = value15 * ratio1.y;
        float value28;

        if (BlockLayersCount == 1)
        {
            value28 = product25;
        }
        else
        {
            value28 = product21;
        }

        float product26 = value16 * ratio1.x;
        float value31, product30, value29, product31, product29, product32;

        if (BlockLayersCount == 1)
        {
            value29 = product26;
        }
        else
        {
            value29 = product22;
            value31 = max(max(max(max(product26, product25), max(product24, product23)), 0.0),
                max(max(product28, product27), value30));
            product29 = max(value22 * ratio2.y - value31 + 0.05, 0.0) * ratio2.y;
            product30 = max(value23 * ratio2.x - value31 + 0.05, 0.0) * ratio2.x;
            product31 = max(value24 * ratio3.y - value31 + 0.05, 0.0) * ratio3.y;
            product32 = max(value25 * ratio3.x - value31 + 0.05, 0.0) * ratio3.x;
        }

        if (BlockLayersCount == 1)
        {
            value31 = max(max(max(product22, product21), max(product20, product19)), 0.0);
        }

        product33 = max(value26 + 0.05 - value31, 0.0) * ratio.y;
        product34 = max(value27 + 0.05 - value31, 0.0) * ratio.x;
        product35 = max(value28 + 0.05 - value31, 0.0) * ratio1.y;
        product36 = max(value29 + 0.05 - value31, 0.0) * ratio1.x;
        dotProduct5 = dot(float4(product33, product34, product35, product36), float4(1.0, 1.0, 1.0, 1.0));

        if (BlockLayersCount == 2)
        {
            dotProduct5 += dot(float4(product29, product30, product31, product32), float4(1.0, 1.0, 1.0, 1.0));
            blended10 = lerp(product29 / dotProduct5, ratio8, g_vtTileParams.w);
            blended11 = lerp(product30 / dotProduct5, ratio9, g_vtTileParams.w);

            bool condition5 = blended11 < blended10;

            blended12 = lerp(product31 / dotProduct5, ratio10, g_vtTileParams.w);

            bool condition6 = blended12 < blended11;
            bool condition7 = blended12 < blended10;

            blended13 = lerp(product32 / dotProduct5, ratio11, g_vtTileParams.w);

            uint value37 = blended13 < blended12 ? 2u : 3u;

            value38 = condition5 ? (condition7 ? (blended13 < blended10 ? 0u : 3u) : value37) : condition6
                ? (blended13 < blended11 ? 1u : 3u) : value37;
        }
    }

    float ratio4 = product8 / dotProduct1;
    float ratio5 = product9 / dotProduct1;
    float ratio6 = product10 / dotProduct1;
    float ratio7 = product11 / dotProduct1;
    bool condition1;
    float dotProduct2;
    float3 sum37, sum35;
    uint value32;

    if (!ReadDetail)
    {
        if (BlendMode == 1)
        {
            sum35 = albedoHeightMacroAtlasSample3.xyz * ratio7
                + (albedoHeightMacroAtlasSample.xyz * ratio6
                + (albedoHeightMacroAtlasSample1.xyz * ratio4 + albedoHeightMacroAtlasSample2.xyz * ratio5));
        }

        bool condition = ratio6 < ratio5;
        uint value8 = ratio7 < ratio5 ? 1u : 3u;
        uint value9 = ratio7 < ratio6 ? 2u : 3u;
        uint value10 = ratio5 < ratio4 ? (ratio6 < ratio4 ? (ratio7 < ratio4 ? 0u : 3u) : value9) : condition ? value8
            : value9;

        dotProduct2 = dot(float4(ratio4, ratio5, ratio6, ratio7), fxo_table5_0[value10]);
        condition1 = 0.0 < dotProduct2;
        value32 = condition1 ? value10 : 0u;

        if (BlendMode == 0)
        {
            sum37 = lerp(albedoHeightMacroAtlasSample3.xyz, saturate(albedoHeightMacroAtlasSample3.xyz),
                g_blockDataPS[0].blendMacroInfluence[3].x) * ratio7
                + (blended * ratio6 + (blended1 * ratio4
                + lerp(albedoHeightMacroAtlasSample2.xyz, factor, g_blockDataPS[0].blendMacroInfluence[1].x) * ratio5));
        }
    }

    bool condition4, condition3;
    uint value36;

    if (BlockLayersCount == 2)
    {
        if (WriteDisplacements)
        {
            dotProduct3 += dot(float4(min(value19, 1.0), min(value20, 1.0), min(value21, 1.0),
                min(max(sum51, -1.0), 1.0)), float4(ratio2.yx, ratio3.yx));
        }

        if (!ReadDetail)
        {
            bool condition2 = ratio10 < ratio9;
            uint value33 = ratio11 < ratio9 ? 1u : 3u;
            uint value34 = ratio11 < ratio10 ? 2u : 3u;
            uint value35 = ratio9 < ratio8 ? (ratio10 < ratio8 ? (ratio11 < ratio8 ? 0u : 3u) : value34) : condition2
                ? value33 : value34;

            condition3 = (condition1 ? dotProduct2 : 0.0) < dot(float4(ratio8, ratio9, ratio10, ratio11),
                fxo_table5_0[value35]);
            value36 = condition3 ? value35 : value32;

            if (BlendMode == 0)
            {
                condition4 = (condition3 ? 1 : false && condition1 ? -1 : 0) == 0;
            }
        }
    }

    if (WriteDisplacements)
    {
        output.sv_target3.xyw = float3(sum48.yx, (min(max(dotProduct3 * max(sum53, 0.0) * 1.25, -1.0), 1.0) + 1.0)
            * 0.5);
    }
    else
    {
        output.sv_target3.xyw = 0.5;
    }

    bool condition9;
    float blended8, dotProduct6, blended6, blended7, blended9;
    float3 sum54;

    if (ReadDetail)
    {
        blended6 = lerp(product33 / dotProduct5, ratio4, g_vtTileParams.w);
        blended7 = lerp(product34 / dotProduct5, ratio5, g_vtTileParams.w);
        blended8 = lerp(product35 / dotProduct5, ratio6, g_vtTileParams.w);
        blended9 = lerp(product36 / dotProduct5, ratio7, g_vtTileParams.w);
        sum54 = albedoHeightAtlasSample3.xyz * blended9
            + (albedoHeightAtlasSample2.xyz * blended8
            + (albedoHeightAtlasSample.xyz * blended6 + albedoHeightAtlasSample1.xyz * blended7));

        bool condition8 = blended8 < blended7;
        uint value39 = blended9 < blended7 ? 1u : 3u;
        uint value40 = blended9 < blended8 ? 2u : 3u;
        uint value41 = blended7 < blended6 ? (blended8 < blended6 ? (blended9 < blended6 ? 0u : 3u) : value40)
            : condition8 ? value39 : value40;

        dotProduct6 = dot(float4(blended6, blended7, blended8, blended9), fxo_table5_0[value41]);
        condition9 = 0.0 < dotProduct6;
        value32 = condition9 ? value41 : 0u;

        if (BlendMode == 0)
        {
            sum37 = (g_blockDataPS[0].blendMacroInfluence[3].x
                * (saturate(sum34) - albedoHeightMacroAtlasSample3.xyz * sum27) + product18) * blended9
                + (sum33 * blended8 + (sum32 * blended6 + blended7 * sum31));
        }
    }
    else if (BlendMode == 0 && BlockLayersCount == 2)
    {
        sum37 = blended2 * ratio11
            + (blended3 * ratio10 + (lerp(albedoHeightMacroAtlasSample5.xyz, factor1,
            g_blockDataPS[1].blendMacroInfluence[1].x) * ratio9
            + (lerp(albedoHeightMacroAtlasSample4.xyz, saturate(albedoHeightMacroAtlasSample4.xyz),
            g_blockDataPS[1].blendMacroInfluence[0].x) * ratio8 + sum37)));
    }

    float3 sum55;

    if (ReadDetail)
    {
        if (BlendMode == 0 && BlockLayersCount == 2)
        {
            sum37 = sum28 * blended13
                + (sum29 * blended12 + (sum30 * blended11
                + ((g_blockDataPS[1].blendMacroInfluence[0].x
                * (saturate(sum36) - albedoHeightMacroAtlasSample4.xyz * sum27) + product16) * blended10 + sum37)));
        }
        else if (BlendMode == 1)
        {
            sum55 = albedoHeightMacroAtlasSample3.xyz * blended9
                + (albedoHeightMacroAtlasSample.xyz * blended8
                + (albedoHeightMacroAtlasSample1.xyz * blended6 + albedoHeightMacroAtlasSample2.xyz * blended7));
        }
    }

    bool condition10, condition12, condition14;
    float sum56, value50, macroDisplacement2, macroDisplacement, product41, value51, product42, sum58, sum59, sum57,
        sum60, sum61;
    float2 blended16;
    float4 tileOffset01, tileOffset23;
    uint value43, value45;

    if (BlockLayersCount == 1 && WriteDisplacements)
    {
        macroDisplacement = g_blockDataPS[0].macroDisplacement[value32].y;
        macroDisplacement2 = g_blockDataPS[0].macroDisplacement[value32].w;

        if (ReadDetail)
        {
            blended16 = lerp(float2(macroDisplacement, macroDisplacement2),
                g_blockDataPS[0].microDisplacement[value32].yw, product17);
        }
    }
    else if (BlockLayersCount == 2)
    {
        if (ReadDetail)
        {
            condition3 = (condition9 ? dotProduct6 : 0.0) < dot(float4(blended10, blended11, blended12, blended13),
                fxo_table5_0[value38]);
            value36 = condition3 ? value38 : value32;
            sum54 = albedoHeightAtlasSample7.xyz * blended13
                + (albedoHeightAtlasSample6.xyz * blended12
                + (albedoHeightAtlasSample5.xyz * blended11 + (albedoHeightAtlasSample4.xyz * blended10 + sum54)));

            if (BlendMode == 1)
            {
                value43 = value36 + (condition3 ? 4u : 0u);
                condition10 = value43 == 6u;
            }
        }

        value45 = (condition3 ? 32u : 0u) / 32u;
        tileOffset01 = g_blockDataPS[value45].tileOffset01;
        sum2 = dot(g_blockDataPS[value45].layerUProjection[2].xyz, input.texcoord0.xyz) + 0.5;
        sum3 = 0.5 - dot(g_blockDataPS[value45].layerVProjection[2].xyz, input.texcoord0.xyz) * 1.0;
        sum4 = dot(g_blockDataPS[value45].layerUProjection[3].xyz, input.texcoord0.xyz) + 0.5;
        sum5 = 0.5 - dot(g_blockDataPS[value45].layerVProjection[3].xyz, input.texcoord0.xyz) * 1.0;
        product41 = sum4 * 0.125;
        product42 = sum5 * 0.125;
        sum10 = dot(g_blockDataPS[value45].layerUProjection[0].xyz, input.texcoord0.xyz) + 0.5;
        sum11 = 0.5 - dot(g_blockDataPS[value45].layerVProjection[0].xyz, input.texcoord0.xyz) * 1.0;
        sum12 = dot(g_blockDataPS[value45].layerUProjection[1].xyz, input.texcoord0.xyz) + 0.5;
        sum13 = 0.5 - dot(g_blockDataPS[value45].layerVProjection[1].xyz, input.texcoord0.xyz) * 1.0;
        sum60 = (g_terrainDataPS.atlasBorderSize.z * frac(sum12 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.z;
        sum61 = (g_terrainDataPS.atlasBorderSize.w * frac(sum13 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.w;
        condition12 = value36 == 2u;
        value50 = frac(sum2 * 0.125);
        value51 = frac(sum3 * 0.125);
        tileOffset23 = g_blockDataPS[value45].tileOffset23;

        if (ReadDetail)
        {
            sum56 = g_terrainDataPS.atlasBorderSize.z * frac(sum2) + g_terrainDataPS.atlasBorderSize.x;
            sum57 = g_terrainDataPS.atlasBorderSize.w * frac(sum3) + g_terrainDataPS.atlasBorderSize.y;
            sum58 = g_terrainDataPS.atlasBorderSize.z * frac(sum4) + g_terrainDataPS.atlasBorderSize.x;
            sum59 = g_terrainDataPS.atlasBorderSize.w * frac(sum5) + g_terrainDataPS.atlasBorderSize.y;

            if (BlendMode == 0)
            {
                condition14 = (condition3 ? 1 : false && condition9 ? -1 : 0) == 0;
            }
        }
    }

    float value72;
    float3 sum69;

    if (BlendMode == 0)
    {
        float value46;

        if (BlockLayersCount == 1)
        {
            value46 = dot(float4(albedoHeightMacroAtlasW, albedoHeightMacroAtlasW1, albedoHeightMacroAtlasW2,
                albedoHeightMacroAtlasW3), fxo_table5_0[value32]);
        }
        else if (!ReadDetail)
        {
            value46 = dot(float4(condition4 ? albedoHeightMacroAtlasSample1.w : albedoHeightMacroAtlasSample4.w,
                condition4 ? albedoHeightMacroAtlasSample2.w : albedoHeightMacroAtlasSample5.w, condition4
                ? albedoHeightMacroAtlasSample.w : albedoHeightMacroAtlasSample6.w, condition4
                ? albedoHeightMacroAtlasSample3.w : albedoHeightMacroAtlasSample7.w), fxo_table5_0[value36]);
        }
        else
        {
            value46 = dot(float4(condition14 ? albedoHeightMacroAtlasW : blended4, condition14
                ? albedoHeightMacroAtlasW1 : blended5, condition14 ? albedoHeightMacroAtlasW2
                : lerp(albedoHeightAtlasSample6.w, albedoHeightMacroAtlasSample6.w, g_vtTileParams.w), condition14
                ? albedoHeightMacroAtlasW3
                : lerp(albedoHeightAtlasSample7.w, albedoHeightMacroAtlasSample7.w, g_vtTileParams.w)),
                fxo_table5_0[value36]);
        }

        sum69 = sum52 * saturate(saturate((g_blendGlobalThreshold - value46) / g_blendGlobalThreshold) + sum38) + sum1
            * sum37;

        if (ReadDetail)
        {
            if (BlockLayersCount == 1)
            {
                value72 = g_blockDataPS[0].tileColor[value32].w;
            }
            else
            {
                value72 = g_blockDataPS[value45].tileColor[value36].w;
            }
        }
    }

    float albedoHeightAtlasW, blended15, value73;
    uint value44;

    if (ReadDetail)
    {
        float value48;

        if (BlockLayersCount == 1)
        {
            value48 = g_blockDataPS[0].blendMacroInfluence[value32].y;
        }
        else
        {
            value48 = g_blockDataPS[value45].blendMacroInfluence[value36].y;
        }

        blended15 = lerp(min(1.0, value48), 1.0, sum27);

        if (BlockLayersCount == 2)
        {
            sum43 = (g_terrainDataPS.atlasBorderSize.z * frac(sum10) + g_terrainDataPS.atlasBorderSize.x)
                * g_terrainDataPS.atlasParams.x + tileOffset01.x;
            sum44 = (g_terrainDataPS.atlasBorderSize.w * frac(sum11) + g_terrainDataPS.atlasBorderSize.y)
                * g_terrainDataPS.atlasParams.y + tileOffset01.y;
        }
        else
        {
            value73 = g_blockDataPS[0].blendMacroInfluence[value32].z;
        }

        if (BlockLayersCount == 2)
        {
            value73 = g_blockDataPS[value45].blendMacroInfluence[value36].z;
        }
        else if (BlendMode == 1)
        {
            value43 = value32;
            albedoHeightAtlasW = albedoHeightAtlasSample3.w;
        }

        if (BlendMode == 1 && BlockLayersCount == 2)
        {
            albedoHeightAtlasW = value43 == 3u ? albedoHeightAtlasSample3.w : value43 == 4u
                ? albedoHeightAtlasSample4.w : value43 == 5u ? albedoHeightAtlasSample5.w : condition10
                ? albedoHeightAtlasSample6.w : albedoHeightAtlasSample7.w;
            value44 = value43;
        }
    }

    if (BlockLayersCount == 1)
    {
        value44 = value32;
    }

    bool condition13;
    uint value42;

    if (BlockLayersCount == 1 || BlendMode == 1 && ReadDetail)
    {
        condition13 = value44 == 2u;

        if (BlockLayersCount == 1)
        {
            value42 = value32;
        }
    }

    if (BlockLayersCount == 2)
    {
        value42 = value36;
    }

    float product37 = sum2 * g_terrainDataPS.atlasParams.x;
    float gradientX = ddx(product37);
    float gradientY = ddy(product37);
    float product38 = sum3 * g_terrainDataPS.atlasParams.y;
    float gradientX1 = ddx(product38);
    float gradientY1 = ddy(product38);
    float product39 = sum4 * g_terrainDataPS.atlasParams.x;
    float product40 = sum5 * g_terrainDataPS.atlasParams.y;
    float product43 = sum10 * g_terrainDataPS.atlasParams.x;
    float product44 = sum11 * g_terrainDataPS.atlasParams.y;
    float product45 = sum12 * g_terrainDataPS.atlasParams.x;
    float product46 = sum13 * g_terrainDataPS.atlasParams.y;

    if (BlockLayersCount == 2)
    {
        sum14 = (g_terrainDataPS.atlasBorderSize.z * frac(sum10 * 0.125) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset01.x;
        sum15 = (g_terrainDataPS.atlasBorderSize.w * frac(sum11 * 0.125) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset01.y;
    }

    bool condition11 = value42 == 1u;

    if (BlockLayersCount == 1)
    {
        condition12 = condition13;
    }

    bool condition15 = value42 != 0u;
    float value53;

    if (BlockLayersCount == 1)
    {
        value53 = condition11 ? sum16 : condition13 ? sum6 : sum8;
    }
    else
    {
        value53 = condition11 ? sum60 : condition12
            ? (g_terrainDataPS.atlasBorderSize.z * value50 + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.x
            : (g_terrainDataPS.atlasBorderSize.z * frac(product41) + g_terrainDataPS.atlasBorderSize.x)
            * g_terrainDataPS.atlasParams.x + tileOffset23.z;
    }

    float value54 = condition15 ? value53 : sum14;
    float value56;

    if (BlockLayersCount == 1)
    {
        value56 = condition11 ? sum17 : condition13 ? sum7 : sum9;
    }
    else
    {
        value56 = condition11 ? sum61 : condition12
            ? (g_terrainDataPS.atlasBorderSize.w * value51 + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.y
            : (g_terrainDataPS.atlasBorderSize.w * frac(product42) + g_terrainDataPS.atlasBorderSize.y)
            * g_terrainDataPS.atlasParams.y + tileOffset23.w;
    }

    float value57 = condition15 ? value56 : sum15;
    float product50 = (condition15 ? (condition11 ? ddy(product45) : condition12 ? gradientY : ddy(product39))
        : ddy(product43)) * 0.125;
    float product51 = (condition15 ? (condition11 ? ddy(product46) : condition12 ? gradientY1 : ddy(product40))
        : ddy(product44)) * 0.125;
    float product52 = (condition15 ? (condition11 ? ddx(product45) : condition12 ? gradientX : ddx(product39))
        : ddx(product43)) * 0.125;
    float value67;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value67 = product50;
    }
    else
    {
        value67 = product52;
    }

    float value68;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value68 = product52;
    }
    else
    {
        value68 = product50;
    }

    float product53 = (condition15 ? (condition11 ? ddx(product46) : condition12 ? gradientX1 : ddx(product40))
        : ddx(product44)) * 0.125;
    float value69;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value69 = product51;
    }
    else
    {
        value69 = product53;
    }

    float value70;

    if (BlockLayersCount == 1 || ReadDetail)
    {
        value70 = product53;
    }
    else
    {
        value70 = product51;
    }

    float sum66 = value68 * g_screen.x + value67 * g_screen.x;
    float sum67 = value70 * g_screen.y + value69 * g_screen.y;
    bool condition16 = 50000.0 < dot(float2(sum66, sum67), float2(sum66, sum67));
    float3 ratio12 = (product51 * ddx(input.texcoord0.xyz) - product53 * ddy(input.texcoord0.xyz))
        / (product52 * product51 - product50 * product53);
    float dotProduct7 = dot(float3(sum47, value11), ratio12.zxy);
    float3 direction3 = normalize(float3(ratio12.zx - sum47 * dotProduct7, ratio12.y - value11 * dotProduct7));
    float2 product54 = sum47 * direction3.yz;
    float2 product55 = direction3.xz * sum47.yx;
    float macroDisplacement1, value47, value49;
    float2 blended14;

    if (WriteDisplacements)
    {
        if (BlockLayersCount == 2)
        {
            macroDisplacement = g_blockDataPS[value45].macroDisplacement[value36].y;
            macroDisplacement1 = g_blockDataPS[value45].macroDisplacement[value36].w;

            if (ReadDetail)
            {
                blended14 = lerp(float2(macroDisplacement, macroDisplacement1),
                    g_blockDataPS[value45].microDisplacement[value36].yw, product17);
            }
        }
        else
        {
            value47 = g_blockDataPS[0].macroDisplacement[value32].x;
        }

        if (BlockLayersCount == 2)
        {
            value47 = g_blockDataPS[value45].macroDisplacement[value36].x;
        }
        else if (ReadDetail)
        {
            macroDisplacement = blended16.x;
        }

        if (ReadDetail)
        {
            if (BlockLayersCount == 2)
            {
                macroDisplacement = blended14.x;
            }
            else
            {
                value49 = g_blockDataPS[0].microDisplacement[value32].x;
            }

            if (BlockLayersCount == 2)
            {
                value49 = g_blockDataPS[value45].microDisplacement[value36].x;
            }
        }
    }

    float product47, value60, value59;
    float2 sum62, sum64, blended17;
    float4 normalGlossMacroAtlasSample;

    if (ReadDetail)
    {
        float value52;

        if (BlockLayersCount == 1)
        {
            value52 = condition11 ? sum45 : condition13 ? sum39 : sum41;
        }
        else
        {
            value52 = condition11 ? (g_terrainDataPS.atlasBorderSize.z * frac(sum12)
                + g_terrainDataPS.atlasBorderSize.x) * g_terrainDataPS.atlasParams.x + tileOffset01.z : condition12
                ? sum56 * g_terrainDataPS.atlasParams.x + tileOffset23.x : sum58 * g_terrainDataPS.atlasParams.x
                + tileOffset23.z;
        }

        float value55;

        if (BlockLayersCount == 1)
        {
            value55 = condition11 ? sum46 : condition13 ? sum40 : sum42;
        }
        else
        {
            value55 = condition11 ? (g_terrainDataPS.atlasBorderSize.w * frac(sum13)
                + g_terrainDataPS.atlasBorderSize.y) * g_terrainDataPS.atlasParams.y + tileOffset01.w : condition12
                ? sum57 * g_terrainDataPS.atlasParams.y + tileOffset23.y : sum59 * g_terrainDataPS.atlasParams.y
                + tileOffset23.w;
        }

        float4 normalGlossAtlasSample = g_normalGlossAtlas.SampleLevel(SS_TILES_BILINEAR_shared,
            float2(condition15 ? value52 : sum43, condition15 ? value55 : sum44), g_vtTileParams.x);

        sum62 = normalGlossAtlasSample.yw * 2.0 - 1.0;
        normalGlossMacroAtlasSample = g_normalGlossMacroAtlas.SampleLevel(SS_TILES_BILINEAR_shared,
            float2(value54, value57), max(g_vtTileParams.y - product17 * g_vtTileParams.y, g_vtTileParams.y));
        sum64 = normalGlossMacroAtlasSample.yw * 2.0 - 1.0;
        value59 = sqrt(1.0 - min(dot(sum64.yx, sum64.yx), 1.0));
        value60 = sqrt(1.0 - min(dot(sum62.yx, sum62.yx), 1.0));

        float value74;

        if (BlendMode == 0)
        {
            value74 = saturate((normalGlossMacroAtlasSample.x - value72) * value73 + normalGlossAtlasSample.x);
        }
        else
        {
            value74 = max(normalGlossMacroAtlasSample.x * value73, normalGlossAtlasSample.x);
        }

        blended17 = lerp(float2(value74, min(normalGlossMacroAtlasSample.z, normalGlossAtlasSample.z)),
            normalGlossMacroAtlasSample.xz, g_vtTileParams.w);

        if (BlendMode == 1)
        {
            if (BlockLayersCount == 2)
            {
                condition11 = value43 == 1u;
            }

            product47 = product17 * saturate((value43 == 0u ? albedoHeightAtlasSample.w : condition11
                ? albedoHeightAtlasSample1.w : condition13 ? albedoHeightAtlasSample2.w : albedoHeightAtlasW) * 3.0);

            if (BlockLayersCount == 1)
            {
                sum35 = lerp(sum55, sum54, product47);
            }
        }
    }
    else if (BlendMode == 1 && BlockLayersCount == 2)
    {
        sum35 = albedoHeightMacroAtlasSample7.xyz * ratio11
            + (albedoHeightMacroAtlasSample6.xyz * ratio10
            + (albedoHeightMacroAtlasSample5.xyz * ratio9 + (albedoHeightMacroAtlasSample4.xyz * ratio8 + sum35)));
    }

    float value58;
    float4 normalGlossMacroAtlasSample1;

    if (BlendMode == 1 && BlockLayersCount == 2 && ReadDetail)
    {
        sum35 = lerp(albedoHeightMacroAtlasSample7.xyz * blended13
            + (albedoHeightMacroAtlasSample6.xyz * blended12
            + (albedoHeightMacroAtlasSample5.xyz * blended11
            + (albedoHeightMacroAtlasSample4.xyz * blended10 + sum55))), sum54, product47);
    }
    else if (!ReadDetail)
    {
        normalGlossMacroAtlasSample1 = tex2Dlod(g_normalGlossMacroAtlasSampler,
            float4(float2(value54, value57), 0.0, g_vtTileParams.y));

        float2 sum63 = normalGlossMacroAtlasSample1.yw * 2.0 - 1.0;

        value58 = sqrt(1.0 - min(dot(sum63.yx, sum63.yx), 1.0));

        if (WriteDisplacements)
        {
            sum64 = sum63.yx;
        }
    }

    float value61;
    float2 product48, value62;
    float3 direction, direction1;

    if (WriteDisplacements)
    {
        product48 = (value47 * g_tessDisplaceDist + 1.0) * sum64;

        if (ReadDetail)
        {
            float2 product49 = sum62 * (value49 * g_tessDisplaceDist + 1.0);

            value61 = rsqrt(dot(float3(product49.yx, value60), float3(product49.yx, value60)));
            direction = normalize(float3(product49.yx, value60));
            direction1 = normalize(float3(product48.yx, value59));
            value62 = g_vtTileParams.w * (0.0 - product49 * value61) + direction.yx;
        }
    }
    else if (ReadDetail)
    {
        value62 = lerp(sum62.yx, 0.0, g_vtTileParams.w);
    }

    float value63;
    float2 sum65;
    float3 value66;

    if (ReadDetail)
    {
        if (WriteDisplacements)
        {
            value63 = g_vtTileParams.w * (1.0 - value60 * value61) + direction.z;
        }
        else
        {
            value63 = lerp(value60, 1.0, g_vtTileParams.w);
        }

        float2 value64;

        if (WriteDisplacements)
        {
            value64 = direction1.xy + -0.0;
        }
        else
        {
            value64 = normalGlossMacroAtlasSample.yw * 2.0 - 1.0;
        }

        if (WriteDisplacements)
        {
            value59 = direction1.z;
        }

        sum65 = blended15 * value64 + 0.0 + value62.yx;

        if (!WriteDisplacements)
        {
            sum65 = sum65.yx;
        }
    }
    else
    {
        float2 value65;
        float3 direction2;

        if (WriteDisplacements)
        {
            direction2 = normalize(float3(product48, value58));
            value65 = direction2.xy + -0.0;
        }
        else
        {
            value65 = normalGlossMacroAtlasSample1.wy * 2.0 - 1.0;
        }

        if (WriteDisplacements)
        {
            value58 = direction2.z;
        }

        value66 = normalize(float3(value65 + 0.0, value58 - 1.0 + 1.0));
    }

    if (ReadDetail)
    {
        value66 = normalize(float3(sum65, (blended15 * (value59 - 1.0) + 1.0) * value63));
    }

    float2 value71 = condition16 ? sum47
        : float2(dot(value66, float3(direction3.x, direction3.y * value11 - product54.y, sum47.x)),
        dot(value66, float3(direction3.y, product55.y - value11 * direction3.x, sum47.y)));
    float3 direction4 = normalize(float3(value71.y, condition16 ? value11
        : dot(value66, float3(direction3.z, product55.x - product54.x, value11)), value71.x));
    bool condition17 = dot(direction4.xz, direction4.xz) == 0.0;
    float2 direction5 = normalize(direction4.xz);

    if (BlockLayersCount == 1)
    {
        direction5 = condition17 ? 0.0 : direction5;
    }

    float2 sum68 = sqrt(saturate(0.5 - direction4.y * 0.5)) * direction5 * 0.5 + 0.5;

    if (WriteDisplacements)
    {
        output.sv_target0.w = macroDisplacement * 0.5 + 0.5;
    }
    else
    {
        output.sv_target0.w = 0.5;
    }

    if (!ReadDetail)
    {
        output.sv_target1.x = normalGlossMacroAtlasSample1.z;
    }
    else
    {
        output.sv_target1.x = blended17.y;
    }

    if (BlockLayersCount == 1)
    {
        output.sv_target1.yw = sum68.yx;
    }
    else
    {
        output.sv_target1.yw = condition17 ? 0.5 : sum68.yx;
    }

    if (BlockLayersCount == 1)
    {
        if (WriteDisplacements)
        {
            if (!ReadDetail)
            {
                output.sv_target3.z = macroDisplacement2;
            }
            else
            {
                output.sv_target3.z = blended16.y;
            }
        }
    }

    if (!WriteDisplacements)
    {
        output.sv_target3.z = 1.0;
    }
    else if (BlockLayersCount == 2)
    {
        if (!ReadDetail)
        {
            output.sv_target3.z = macroDisplacement1;
        }
        else
        {
            output.sv_target3.z = blended14.y;
        }
    }

    if (BlendMode == 0 && !ReadDetail)
    {
        output.sv_target0.xyz = sum69;
    }
    else
    {
        if (BlendMode == 1)
        {
            output.sv_target0.xyz = lerp(sum35, globalAlbedoMapSample.xyz, g_vtTileParams.z);
        }
        else
        {
            output.sv_target0.xyz = sum54 * product17 + sum69;
        }

        if (ReadDetail)
        {
            output.sv_target2.y = blended17.x;
        }
    }

    if (!ReadDetail)
    {
        output.sv_target2.y = normalGlossMacroAtlasSample1.x;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry6(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = float4(tex2Dlod(g_globalAlbedoMapSampler, float4(input.texcoord2.zw, 0.0, 0.0)).xyz, 0.5);
    output.sv_target1 = float4(0.0, 0.5, 0.0, 0.5);
    output.sv_target2 = float4(1.0, 0.0, 0.0, 0.0);
    output.sv_target3 = float4(0.5, 0.5, 0.0, 0.5);

    return output;
}

technique DisplacementInfo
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
            ColorWriteMask0 = GREEN | BLUE | ALPHA;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique FillHolesStencil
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 255;
            StencilWriteMask = 255;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_bakeShadow);
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique TerrainHeight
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
            ColorWriteMask0 = ALPHA;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique VirtualTexture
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 255;
            StencilMask = 255;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_bakeShadow);
        PixelShader = compile ps_4_0 fxo_entry5(g_bakeShadow, g_blendMode, g_blockLayersCount, g_readDetail, g_writeDisplacements);
    }
}

technique VirtualTextureWithMask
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 255;
            StencilMask = 255;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_bakeShadow);
        PixelShader = compile ps_4_0 fxo_entry5(g_bakeShadow, g_blendMode, g_blockLayersCount, g_readDetail, g_writeDisplacements);
    }
    pass GlobalLoD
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 255;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_bakeShadow);
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

