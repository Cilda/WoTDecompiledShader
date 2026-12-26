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
bool g_zoomEnabled;
float g_terrainBlendingHeight;
float g_disabledBlendHeight;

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
selection bool g_vtUseSlowAndFastCaches = true : [false, true];
selection bool g_vtSingleIndirectionTex = false : [false, true];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_isWireframe = false : [true, false];
selection int g_anisotropy = 8 : [1, 2, 4, 8];
selection int g_atlasAnisotropy = 8 : [1, 2, 4, 8];
selection uint g_cascadesMipBias = 0 : [0, 1, 2];
selection bool g_tesselationEnabled = false : [false, true];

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

sampler g_globalDirtNormalSmlSampler = sampler_state
{
    Texture = g_staticDirtNormalMap;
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

sampler g_vtAtlas0TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtAtlas0Texture;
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

sampler g_vtAtlas0TextureSmlShiftSampler = sampler_state
{
    Texture = g_vtAtlas0Texture;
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

sampler g_vtAtlas1TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtAtlas1Texture;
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

sampler g_vtAtlas1TextureSmlShiftSampler = sampler_state
{
    Texture = g_vtAtlas1Texture;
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

sampler g_vtIndirectionTexture0Sampler = sampler_state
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

sampler g_vtIndirectionTexture1Sampler = sampler_state
{
    Texture = g_vtFrustum1IndirectionTexture;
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

sampler g_vtSlowCacheAtlas0TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtSlowCacheAtlas0Texture;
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

sampler g_vtSlowCacheAtlas1TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtSlowCacheAtlas1Texture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool TesselationEnabled, uniform int VtColorPassFilter,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool2 condition = ratio.xz < g_vtSpaceSize.xy || g_vtSpaceSize.zw < ratio.xz;
    if (condition.y || condition.x)
    {
        discard;
    }
    float value = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    bool condition1 = value1 >= 64.0;
    float value2 = condition1 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
    if (value3 - float(int(value3) / 8) * 8.0 == 5.0)
    {
        discard;
    }
    float3 gradientX = ddx(ratio);
    float3 gradientY = ddy(ratio);
    float3 direction = normalize(gradientX.yzx * gradientY.zxy - gradientX.zxy * gradientY.yzx);
    float value4 = condition1 ? g_terrainBlendingHeight : g_disabledBlendHeight;
    float3 value5 = floor(min(abs(direction) / max(abs(direction.x), max(abs(direction.z), abs(direction.y))), 1.0)
        + 0.0001);
    float4 product1 = ratio.xzxy * value5.yyzz;
    float2 sum = min(max(ratio.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value6 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum * g_atlasDescHM.grid.xy), 0.0));
    float2 sum1 = sum * g_atlasDescHM.grid.xy - value6;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value6 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value7 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value8 = floor(atlasIndirectHMSample.x - value7 / g_atlasDescHM.grid.z);
    float product2 = (value8 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product3 = (value7 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum2 = value7 + 1.0;
    float sum3 = (value8 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product2, (sum3 - 0.5) * g_atlasDescHM.tex.x, sum1.x),
        lerp(product3, (sum2 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum1.y)), 0.0,
        0.0));
    float sum7 = direction.x + 0.0001;
    float value11 = rsqrt(dot(float2(sum7, direction.z), float2(sum7, direction.z + 0.0)));
    float sum9 = 1.0 - abs(direction.y) * abs(direction.y);
    float sum5, value10, atlasTilesHMX;
    if (TesselationEnabled)
    {
        float4 transformed1 = mul(float4(ratio, 1.0), g_vtHeightMapFrustum0IndirectionTexMat);
        float2 sum4 = transformed1.xy - floor(transformed1.xy);
        bool2 condition2 = saturate(transformed1.zw) == transformed1.zw;
        float4 vtHeightMapFrustum0IndirectionTextureXyzw;
        if (condition2.y && condition2.x)
        {
            vtHeightMapFrustum0IndirectionTextureXyzw = tex2Dlod(g_vtHeightMapIndirectionTexture0Sampler,
                float4(sum4, 0.0, 0.0));
        }
        else
        {
            vtHeightMapFrustum0IndirectionTextureXyzw = 0.0;
        }
        float value9;
        if (vtHeightMapFrustum0IndirectionTextureXyzw.w != 0.0)
        {
            float factor = saturate(frac((g_vtParams.x + 65536.0 - vtHeightMapFrustum0IndirectionTextureXyzw.z)
                * 0.000015259022) * g_vtParams.z * 300000.0);
            value9 = factor * (tex2Dlod(g_vtHeightMapAtlas0TextureSmlOrigSampler,
                float4(floor(abs(vtHeightMapFrustum0IndirectionTextureXyzw.w)) * g_vtHeightMapAtlas0Params.xy * sum4
                + vtHeightMapFrustum0IndirectionTextureXyzw.xy, 0.0, 0.0)).w - 0.5) + 0.5;
        }
        else
        {
            value9 = 0.5;
        }
        sum5 = lerp(value9, 0.5, saturate(length(ratio - g_cameraPos.xyz) / g_vtDisplacementFadeParams.w)) * 2.0 - 1.0;
        value10 = g_tessZoomThresholdAndScale.x < sum5
            ? lerp(g_tessZoomThresholdAndScale.x, sum5, g_tessZoomThresholdAndScale.z) : sum5;
    }
    else
    {
        atlasTilesHMX = atlasTilesHMSample.x;
    }
    if (TesselationEnabled)
    {
        atlasTilesHMX = (g_zoomEnabled
            ? (value10 < g_tessZoomThresholdAndScale.y
            ? lerp(g_tessZoomThresholdAndScale.y, value10, g_tessZoomThresholdAndScale.w) : value10) : sum5)
            + atlasTilesHMSample.x;
    }
    float factor1 = saturate((value4 + (atlasTilesHMX - ratio.y)) / value4);
    float sum6 = (factor1 - 0.5) * 2.0
        + tex2D(g_globalDirtNormalSmlSampler, (ratio.zy * value5.x + (product1.zw + product1.xy)) * 0.33).w;
    if (sum6 < 0.0001)
    {
        discard;
    }
    float sum8 = 1.0 - factor1;
    float sum10 = ratio.x - value4 * (sum8 * (value11 * sum7)) * sum9;
    float sum11 = value4 * (sum8 * -0.0) * sum9 + ratio.y;
    float sum12 = ratio.z - value4 * (sum8 * (value11 * direction.z)) * sum9;
    float product13 = (condition1 ? 1.0 : max((1.0 - abs(direction.y)) * value4, 0.7)) * sum6;
    output.sv_target1.w = product13;
    bool2 condition3;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, value13;
    float2 sum13, gradientY1, gradientX1, sum14;
    if (VtSingleIndirectionTex)
    {
        float2 transformed2 = mul(float4(float3(sum10, sum11, sum12), 1.0), g_vtFrustum0IndirectionTexMat).xy;
        sum13 = transformed2 - floor(transformed2);
        float2 product4 = transformed2 * g_vtFrustum0Params.x;
        gradientX1 = ddx(product4);
        gradientY1 = ddy(product4);
        dotProduct = dot(gradientX1, gradientX1);
        dotProduct1 = dot(gradientY1, gradientY1);
    }
    else
    {
        float4 transformed3 = mul(float4(float3(sum10, sum11, sum12), 1.0), g_vtFrustum1IndirectionTexMat);
        sum14 = transformed3.xy - floor(transformed3.xy);
        float2 product5 = transformed3.xy * g_vtFrustum1Params.x;
        gradientY1 = ddx(product5);
        gradientX1 = ddy(product5);
        dotProduct2 = dot(gradientY1, gradientY1);
        dotProduct3 = dot(gradientX1, gradientX1);
        condition3 = saturate(transformed3.zw) == transformed3.zw;
        if (VtColorPassFilter != 1)
        {
            value13 = log2(min(dotProduct2, dotProduct3));
        }
    }
    float value12;
    if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
    {
        value13 = log2(min(dotProduct1, dotProduct));
    }
    else if (!VtSingleIndirectionTex)
    {
        value12 = log2(max(dotProduct2, dotProduct3));
    }
    if (VtSingleIndirectionTex)
    {
        value12 = log2(max(dotProduct1, dotProduct));
    }
    float sum15 = max(value12 * 0.5, 0.0);
    if (VtColorPassFilter != 1)
    {
        sum15 -= min(sum15 - max(value13 * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
            : VtColorPassFilter == 8 ? 3.0 : 4.0);
    }
    float value15, value17, value18;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;
    if (!VtSingleIndirectionTex)
    {
        if (condition3.y && condition3.x && sum15 < g_vtFrustum1Params.y)
        {
            float value16 = floor(sum15);
            vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture1Sampler, float4(sum14, 0.0, value16));
        }
        else
        {
            vtFrustum1IndirectionTextureXyzw = 0.0;
        }
        if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
        {
            float2 transformed4 = mul(float4(float3(sum10, sum11, sum12), 1.0), g_vtFrustum0IndirectionTexMat).xy;
            sum14 = transformed4 - floor(transformed4);
            vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture0Sampler,
                float4(sum14, 0.0, floor(sum15 - g_vtFrustum1Params.y)));
        }
        value15 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
        if (!VtUseSlowAndFastCaches)
        {
            value18 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
        }
    }
    else
    {
        float value14 = floor(sum15);
        vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtIndirectionTexture0Sampler, float4(sum13, 0.0, value14));
        value15 = frac(abs(vtFrustum0IndirectionTextureSample.w));
        if (!VtUseSlowAndFastCaches)
        {
            value17 = floor(abs(vtFrustum0IndirectionTextureSample.w));
        }
    }
    float product6;
    float2 value21, value23, product9, product12;
    if (VtColorPassFilter != 1)
    {
        product6 = value15 * 16.0;
        if (!VtUseSlowAndFastCaches)
        {
            float value20 = exp2(-product6);
            float2 product7 = value20 * g_vtAtlas0Params.xy;
            float2 product8 = gradientY1 * product7;
            product9 = gradientX1 * product7;
            if (!VtSingleIndirectionTex)
            {
                value21 = product8;
            }
            else
            {
                value21 = product9;
                product9 = product8;
            }
            float2 product10 = value20 * g_vtAtlas1Params.xy;
            float2 product11 = gradientY1 * product10;
            product12 = gradientX1 * product10;
            if (!VtSingleIndirectionTex)
            {
                value23 = product11;
            }
            else
            {
                value23 = product12;
                product12 = product11;
            }
        }
    }
    float2 value19, value22;
    if (!VtUseSlowAndFastCaches)
    {
        if (!VtSingleIndirectionTex)
        {
            value19 = value18 * g_vtAtlas0Params.xy * sum14 + vtFrustum1IndirectionTextureXyzw.xy;
        }
        else
        {
            value19 = value17 * g_vtAtlas0Params.xy * sum13 + vtFrustum0IndirectionTextureSample.xy;
        }
        if (!VtSingleIndirectionTex)
        {
            value22 = value18 * g_vtAtlas1Params.xy * sum14 + vtFrustum1IndirectionTextureXyzw.xy;
        }
        else
        {
            value22 = value17 * g_vtAtlas1Params.xy * sum13 + vtFrustum0IndirectionTextureSample.xy;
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
    float factor2 = saturate(frac((g_vtParams.x + 65536.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
        * g_vtParams.y * g_vtParams.z);
    float value34;
    float2 vtAtlas1TextureYw;
    float3 vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1;
    if (VtUseSlowAndFastCaches)
    {
        if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value24 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value25 = min(1.0 - factor2 + max(sum15 - value15 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                    float4(value24 * g_vtSlowCacheAtlas0Params.xy * sum13 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value25)).xyz;
                vtAtlas1TextureYw = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                    float4(value24 * g_vtSlowCacheAtlas1Params.xy * sum13 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value25)).yw;
            }
            else
            {
                float value26 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum16 = value26 * g_vtAtlas0Params.xy * sum13 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum17 = value26 * g_vtAtlas1Params.xy * sum13 + vtFrustum0IndirectionTextureSample.xy;
                float value28;
                float2 product15, product16, product18, product19;
                if (VtColorPassFilter != 1)
                {
                    float value27 = exp2(-product6);
                    float2 product14 = value27 * g_vtAtlas0Params.xy;
                    product15 = gradientX1 * product14;
                    product16 = gradientY1 * product14;
                    float2 product17 = value27 * g_vtAtlas1Params.xy;
                    product18 = gradientX1 * product17;
                    product19 = gradientY1 * product17;
                }
                else
                {
                    value28 = min(1.0 - factor2 + max(sum15 - value15 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                        float4(sum16, 0.0, value28)).xyz;
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum16, product15,
                        product16).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum16, product15, product16).xyz,
                        factor2);
                }
                else
                {
                    vtAtlas1TextureYw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(sum17, 0.0, value28)).yw;
                }
                if (VtColorPassFilter != 1)
                {
                    vtAtlas1TextureYw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum17, product18,
                        product19).yw, tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum17, product18, product19).yw,
                        factor2);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
        {
            float value29 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float value30 = min(1.0 - factor2 + max(sum15 - value15 * 16.0, 0.0), 1.0);
            vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                float4(value29 * g_vtSlowCacheAtlas0Params.xy * sum14 + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value30)).xyz;
            vtAtlas1TextureYw = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                float4(value29 * g_vtSlowCacheAtlas1Params.xy * sum14 + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value30)).yw;
        }
        else
        {
            float value31 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float2 sum18 = value31 * g_vtAtlas0Params.xy * sum14 + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum19 = value31 * g_vtAtlas1Params.xy * sum14 + vtFrustum1IndirectionTextureXyzw.xy;
            float value33;
            float2 product21, product22, product24, product25;
            if (VtColorPassFilter != 1)
            {
                float value32 = exp2(-product6);
                float2 product20 = value32 * g_vtAtlas0Params.xy;
                product21 = gradientY1 * product20;
                product22 = gradientX1 * product20;
                float2 product23 = value32 * g_vtAtlas1Params.xy;
                product24 = gradientY1 * product23;
                product25 = gradientX1 * product23;
            }
            else
            {
                value33 = min(1.0 - factor2 + max(sum15 - value15 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                    float4(sum18, 0.0, value33)).xyz;
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum18, product21,
                    product22).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum18, product21, product22).xyz,
                    factor2);
            }
            else
            {
                vtAtlas1TextureYw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(sum19, 0.0, value33)).yw;
            }
            if (VtColorPassFilter != 1)
            {
                vtAtlas1TextureYw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum19, product24, product25).yw,
                    tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum19, product24, product25).yw, factor2);
            }
        }
    }
    else if (VtColorPassFilter == 1)
    {
        value34 = min(1.0 - factor2 + max(sum15 - value15 * 16.0, 0.0), 1.0);
        vtAtlas1TextureYw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(value22, 0.0, value34)).yw;
    }
    else
    {
        vtAtlas1TextureYw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, value22, value23, product12).yw,
            tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, value22, value23, product12).yw, factor2);
    }
    float2 sum20 = vtAtlas1TextureYw * 2.0 - 1.0;
    float dotProduct4 = dot(float3(sum20.yx, 1.0), float3(-sum20.yx, 1.0));
    float2 sum21 = sqrt(max(dotProduct4, 0.0001)) * sum20 * 2.0 + 0.0;
    output.sv_target0 = float4(normalize(float3(sum21.y, dotProduct4 * 2.0 - 1.0, sum21.x)) * 0.5 + 0.5, product13);
    if (!VtUseSlowAndFastCaches)
    {
        if (VtColorPassFilter == 1)
        {
            output.sv_target1.xyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler, float4(value19, 0.0, value34)).xyz;
        }
        else
        {
            output.sv_target1.xyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, value19, value21, product9).xyz,
                tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, value19, value21, product9).xyz, factor2);
        }
    }
    else if (!VtSingleIndirectionTex)
    {
        output.sv_target1.xyz = vtSlowCacheAtlas0TextureXyz1;
    }
    else
    {
        output.sv_target1.xyz = vtSlowCacheAtlas0TextureXyz;
    }
    return output;
}

technique TerrainBlendingEdge
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_tesselationEnabled, g_vtColorPassFilter, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

