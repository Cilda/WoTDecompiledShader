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

sampler g_outlandTileAtlasSampler = sampler_state
{
    Texture = g_outlandTileAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (int(g_cascadesMipBias) == 0) ? 0.0 : (int(g_cascadesMipBias) == 1) ? -1.0 : -2.0;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 sum = input.texcoord0.xy * input.texcoord3.w + input.texcoord3.xz;
    float2 sum1 = input.texcoord0.zw * input.texcoord5.x
        * saturate((length(sum - g_cameraTarget.xz) - input.texcoord5.y) * input.texcoord5.z) + sum;
    bool condition = 0 < g_cascadesCount;
    float2 value = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value1 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value1.y * (value.y * (value1.x * value.x));
    bool condition1 = condition && product * product == 0.0;
    int value2 = condition1 ? 1 : 0;
    bool condition2 = value2 < g_cascadesCount && condition1;
    float2 value3 = max(sum1 - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value4 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value4.y * (value3.y * (value3.x * value4.x));
    float4 value5 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    float cascadeHM0X;
    if (!((condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value2) != 0))
    {
        float2 ratio = (sum1 - value5.xy) / (value5.zw - value5.xy);
        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value5.xy) / (value5.zw - value5.xy);
        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }
    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_viewProjMat);
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor.yw, factor.xz);
    float value7 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - cascadeHM0X * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value6.y, value6.x) : 0.0;
    float sum3 = cascadeHM0X - g_cameraPos.y;
    float2 sum2 = sum1 - g_cameraPos.xz;
    float dotProduct = dot(float3(sum2.x, sum3, sum2.y), float3(sum2.x, sum3, sum2.y));
    float value8 = rsqrt(dotProduct);
    float product2 = (0.001 < abs(sum3) ? sum3 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value8 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0),
        1.0, value7);
    float3 product3 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum4 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    bool condition3 = 0.0 != g_localFogForwardEnable.x;
    float4 value9 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value10 = max(sum1 - value9.xy, 0.0);
    float2 value11 = max(value9.zw - sum1, 0.0);
    float product4 = value11.y * (value10.y * (value11.x * value10.x));
    output.sv_position0 = float4(transformed.xy, product4 * product4 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord4 = float4(condition3 ? product3 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product3, condition3 ? sum4 * g_localFogForwardParams.w : sum4);
    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0)
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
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
    float2 sum = input.texcoord0.xz - value5.xy;
    float2 ratio = sum / (value5.zw - value5.xy);
    float sum1 = 1.0 - ratio.y;
    float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, sum1));
    float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio.x, sum1));
    bool condition3 = value6 != 0u;
    float cascadeNM0X, value7;
    float2 sum2;
    if (!condition3)
    {
        sum2 = cascadeNM0Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM0Sample.x;
        value7 = sqrt(1.0 - min(dot(sum2.yx, sum2.yx), 1.0));
    }
    else
    {
        sum2 = cascadeNM1Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM1Sample.x;
        value7 = sqrt(1.0 - min(dot(sum2.yx, sum2.yx), 1.0));
    }
    float value23, value25, value22, value24;
    int value29, value26, value27, value28;
    if (!condition3)
    {
        float product2 = ratio.x * g_cascadeTMSize.x;
        float product3 = sum1 * g_cascadeTMSize.y;
        float2 ratio1 = 1.0 / g_cascadeTMSize.xy;
        float value8 = floor(product2);
        float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
            float4(float2(ratio1.x * (value8 + 0.5), ratio1.y * (floor(product3) + 0.5)), 0.0, 0.0));
        float2 product4 = ratio1.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product5 = ratio1.y * (floor(sum1 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.x, product5.x), 0.0, 0.0));
        float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.y, product5.y), 0.0, 0.0));
        float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product4.x, product5.y), 0.0, 0.0));
        float value9 = floor(cascadeTM0Sample.x * 255.9961);
        float value10 = floor(cascadeTM0Sample1.x * 255.9961);
        float value11 = floor(cascadeTM0Sample2.x * 255.9961);
        float value12 = floor(cascadeTM0Sample3.x * 255.9961);
        float sum3 = cascadeTM0Sample.x * 65535.0 - value9 * 256.0;
        float sum4 = cascadeTM0Sample1.x * 65535.0 - value10 * 256.0;
        float sum5 = cascadeTM0Sample2.x * 65535.0 - value11 * 256.0;
        float sum6 = cascadeTM0Sample3.x * 65535.0 - value12 * 256.0;
        float value13 = frac(product2);
        float value14 = frac(product3);
        float sum7 = 1.0 - value14;
        float sum8 = 1.0 - value13;
        value23 = value10 * 0.003921569 * (value13 * sum7);
        value29 = int(sum6 - floor(sum6 * 0.0625) * 16.0);
        value25 = value12 * 0.003921569 * (value14 * value13);
        value22 = value9 * 0.003921569 * (sum7 * sum8);
        value26 = int(sum3 - floor(sum3 * 0.0625) * 16.0);
        value27 = int(sum4 - floor(sum4 * 0.0625) * 16.0);
        value28 = int(sum5 - floor(sum5 * 0.0625) * 16.0);
        value24 = value11 * 0.003921569 * (value14 * sum8);
    }
    else
    {
        float product6 = ratio.x * g_cascadeTMSize.x;
        float product7 = sum1 * g_cascadeTMSize.y;
        float2 ratio2 = 1.0 / g_cascadeTMSize.xy;
        float value15 = floor(product6);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio2.x * (value15 + 0.5), ratio2.y * (floor(product7) + 0.5)), 0.0, 0.0));
        float2 product8 = ratio2.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product9 = ratio2.y * (floor(sum1 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product8.x, product9.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product8.y, product9.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product8.x, product9.y), 0.0, 0.0));
        float value16 = floor(cascadeTM1Sample.x * 255.9961);
        float value17 = floor(cascadeTM1Sample1.x * 255.9961);
        float value18 = floor(cascadeTM1Sample2.x * 255.9961);
        float value19 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum9 = cascadeTM1Sample.x * 65535.0 - value16 * 256.0;
        float sum10 = cascadeTM1Sample1.x * 65535.0 - value17 * 256.0;
        float sum11 = cascadeTM1Sample2.x * 65535.0 - value18 * 256.0;
        float sum12 = cascadeTM1Sample3.x * 65535.0 - value19 * 256.0;
        float value20 = frac(product6);
        float value21 = frac(product7);
        float sum13 = 1.0 - value21;
        float sum14 = 1.0 - value20;
        value23 = value17 * 0.003921569 * (value20 * sum13);
        value29 = int(sum12 - floor(sum12 * 0.0625) * 16.0);
        value25 = value19 * 0.003921569 * (value21 * value20);
        value22 = value16 * 0.003921569 * (sum13 * sum14);
        value26 = int(sum9 - floor(sum9 * 0.0625) * 16.0);
        value27 = int(sum10 - floor(sum10 * 0.0625) * 16.0);
        value28 = int(sum11 - floor(sum11 * 0.0625) * 16.0);
        value24 = value18 * 0.003921569 * (value21 * sum14);
    }
    int value30 = value26 / 2;
    int value31 = value26 % 2 << 1;
    float dotProduct = dot(g_outlandTileLayout.tileOffset[value30].xz, fxo_table1_0[value31]);
    float product10 = (g_outlandTileLayout.borderSize.z * frac(sum.x / g_cascadeDesc[value6].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product11 = (g_outlandTileLayout.borderSize.w
        * frac((value5.w - input.texcoord0.z) / g_cascadeDesc[value6].tileScale.y) + g_outlandTileLayout.borderSize.y)
        * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample = tex2D(g_outlandTileAtlasSampler,
        float2(product10 + dotProduct, product11
        + dot(g_outlandTileLayout.tileOffset[value30].yw, fxo_table1_0[value31 + 1 - 1])));
    float product12 = max(outlandTileAtlasSample.w, 0.003921569) * value22;
    int value32 = value27 / 2;
    int value33 = value27 % 2 << 1;
    float dotProduct1 = dot(g_outlandTileLayout.tileOffset[value32].xz, fxo_table1_0[value33]);
    float4 outlandTileAtlasSample1 = tex2D(g_outlandTileAtlasSampler,
        float2(product10 + dotProduct1, product11
        + dot(g_outlandTileLayout.tileOffset[value32].yw, fxo_table1_0[value33 + 1 - 1])));
    float product13 = max(outlandTileAtlasSample1.w, 0.003921569) * value23;
    int value34 = value28 / 2;
    int value35 = value28 % 2 << 1;
    float dotProduct2 = dot(g_outlandTileLayout.tileOffset[value34].xz, fxo_table1_0[value35]);
    float4 outlandTileAtlasSample2 = tex2D(g_outlandTileAtlasSampler,
        float2(product10 + dotProduct2, product11
        + dot(g_outlandTileLayout.tileOffset[value34].yw, fxo_table1_0[value35 + 1 - 1])));
    float product14 = max(outlandTileAtlasSample2.w, 0.003921569) * value24;
    int value36 = value29 / 2;
    int value37 = value29 % 2 << 1;
    float dotProduct3 = dot(g_outlandTileLayout.tileOffset[value36].xz, fxo_table1_0[value37]);
    float4 outlandTileAtlasSample3 = tex2D(g_outlandTileAtlasSampler,
        float2(product10 + dotProduct3, product11
        + dot(g_outlandTileLayout.tileOffset[value36].yw, fxo_table1_0[value37 + 1 - 1])));
    float product15 = max(outlandTileAtlasSample3.w, 0.003921569) * value25;
    float dotProduct4 = dot(float4(product12, product13, product14, product15), float4(1.0, 1.0, 1.0, 1.0));
    float ratio3 = product12 / dotProduct4;
    float3 sum15 = outlandTileAtlasSample3.xyz * (product15 / dotProduct4)
        + (outlandTileAtlasSample2.xyz * (product14 / dotProduct4)
        + (outlandTileAtlasSample.xyz * ratio3 + product13 / dotProduct4 * outlandTileAtlasSample1.xyz));
    float value38 = max(dot(g_sh9[2].wzyx, float4(sum2.yx, value7, 1.0)), 0.0001);
    float3 product16 = cascadeNM0X
        * (saturate(dot(-g_sunLight.m_dir.xzy, float3(sum2.yx, value7))) * g_sunLight.m_color.xyz);
    float sum16 = product16.x + max(dot(g_sh9[0].wzyx, float4(sum2.yx, value7, 1.0)), 0.0001);
    float sum17 = product16.y + max(dot(g_sh9[1].wzyx, float4(sum2.yx, value7, 1.0)), 0.0001);
    output.sv_target0 = float4(sum15.x * sum16 * input.texcoord4.w + input.texcoord4.x, sum15.y * sum17
        * input.texcoord4.w + input.texcoord4.y, sum15.z * (product16.z + value38) * input.texcoord4.w
        + input.texcoord4.z, 1.0);
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 sum = input.texcoord0.xy * input.texcoord3.w + input.texcoord3.xz;
    float2 sum1 = input.texcoord0.zw * input.texcoord5.x
        * saturate((length(sum - g_cameraTarget.xz) - input.texcoord5.y) * input.texcoord5.z) + sum;
    bool condition = 0 < g_cascadesCount;
    float2 value = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value1 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product = value1.y * (value.y * (value1.x * value.x));
    bool condition1 = condition && product * product == 0.0;
    int value2 = condition1 ? 1 : 0;
    bool condition2 = value2 < g_cascadesCount && condition1;
    float2 sum2 = sum1 - g_cascadeDesc[1].bound.xy;
    float2 value3 = max(sum2, 0.0);
    float2 value4 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product1 = value4.y * (value3.y * (value4.x * value3.x));
    float4 value5 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    int value6 = condition2 ? (product1 * product1 == 0.0 ? 2 : 1) : value2;
    float cascadeHM0X;
    if (value6 == 0)
    {
        float2 ratio = (sum1 - value5.xy) / (value5.zw - value5.xy);
        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value5.xy) / (value5.zw - value5.xy);
        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }
    float2 sum3 = value5.zw - value5.xy;
    float product2 = min(sum3.y, sum3.x) * 0.1;
    float2 value7 = min(condition2 ? value4 : condition ? value1 : 0.0, condition2 ? value3 : condition ? value : 0.0);
    float product3 = (1.0 - min(min(value7.y, value7.x) / product2, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    if (value6 + 1 < g_cascadesCount && 0.0 < product3)
    {
        float2 ratio2 = sum2 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
        cascadeHM0X = lerp(cascadeHM0X,
            tex2Dlod(cascadeHM1Sampler, float4(float2(ratio2.x, 1.0 - ratio2.y), 0.0, 0.0)).x, product3);
    }
    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_viewProjMat);
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value8 = max(factor.yw, factor.xz);
    float value9 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - cascadeHM0X * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value8.y, value8.x) : 0.0;
    float sum5 = cascadeHM0X - g_cameraPos.y;
    float2 sum4 = sum1 - g_cameraPos.xz;
    float dotProduct = dot(float3(sum4.x, sum5, sum4.y), float3(sum4.x, sum5, sum4.y));
    float value10 = rsqrt(dotProduct);
    float product4 = (0.001 < abs(sum5) ? sum5 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio3 = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value10 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio3)), 1.0),
        1.0, value9);
    float3 product5 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum6 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    bool condition3 = 0.0 != g_localFogForwardEnable.x;
    float4 value11 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value12 = max(sum1 - value11.xy, 0.0);
    float2 value13 = max(value11.zw - sum1, 0.0);
    float product6 = value13.y * (value12.y * (value13.x * value12.x));
    output.sv_position0 = float4(transformed.xy, product6 * product6 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord4 = float4(condition3 ? product5 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product5, condition3 ? sum6 * g_localFogForwardParams.w : sum6);
    return output;
}

static const float2 fxo_table3_0[4] = {
    float2(1.0, 0.0), float2(0.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0)
};

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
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
    int value6 = int(sum5 - floor(sum5 * 0.0625) * 16.0);
    int value7 = int(sum6 - floor(sum6 * 0.0625) * 16.0);
    int value8 = int(sum7 - floor(sum7 * 0.0625) * 16.0);
    int value9 = int(sum8 - floor(sum8 * 0.0625) * 16.0);
    float value10 = frac(product);
    float value11 = frac(product1);
    float sum9 = 1.0 - value11;
    float sum10 = 1.0 - value10;
    int value12 = value6 / 2;
    int value13 = value7 / 2;
    int value14 = value8 / 2;
    int value15 = value9 / 2;
    int value16 = value6 % 2 << 1;
    int value17 = value7 % 2 << 1;
    int value18 = value8 % 2 << 1;
    int value19 = value9 % 2 << 1;
    float dotProduct = dot(g_outlandTileLayout.tileOffset[value12].xz, fxo_table3_0[value16]);
    int value20 = value17 + 1;
    int value21 = value18 + 1;
    int value22 = value19 + 1;
    float product4 = (g_outlandTileLayout.borderSize.z * frac(sum.x / g_cascadeDesc[0].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product5 = (g_outlandTileLayout.borderSize.w * frac(sum1.y / g_cascadeDesc[0].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample = tex2D(g_outlandTileAtlasSampler,
        float2(product4 + dotProduct, product5
        + dot(g_outlandTileLayout.tileOffset[value12].yw, fxo_table3_0[value16 + 1 - 1])));
    float product6 = max(outlandTileAtlasSample.w, 0.003921569) * (value2 * 0.003921569 * (sum9 * sum10));
    float4 outlandTileAtlasSample1 = tex2D(g_outlandTileAtlasSampler,
        float2(product4 + dot(g_outlandTileLayout.tileOffset[value13].xz, fxo_table3_0[value17]), product5
        + dot(g_outlandTileLayout.tileOffset[value13].yw, fxo_table3_0[value20 - 1])));
    float product7 = max(outlandTileAtlasSample1.w, 0.003921569) * (value3 * 0.003921569 * (value10 * sum9));
    float4 outlandTileAtlasSample2 = tex2D(g_outlandTileAtlasSampler,
        float2(product4 + dot(g_outlandTileLayout.tileOffset[value14].xz, fxo_table3_0[value18]), product5
        + dot(g_outlandTileLayout.tileOffset[value14].yw, fxo_table3_0[value21 - 1])));
    float product8 = max(outlandTileAtlasSample2.w, 0.003921569) * (value4 * 0.003921569 * (value11 * sum10));
    float4 outlandTileAtlasSample3 = tex2D(g_outlandTileAtlasSampler,
        float2(product4 + dot(g_outlandTileLayout.tileOffset[value15].xz, fxo_table3_0[value19]), product5
        + dot(g_outlandTileLayout.tileOffset[value15].yw, fxo_table3_0[value22 - 1])));
    float product9 = max(outlandTileAtlasSample3.w, 0.003921569) * (value5 * 0.003921569 * (value11 * value10));
    float dotProduct1 = dot(float4(product6, product7, product8, product9), float4(1.0, 1.0, 1.0, 1.0));
    float ratio2 = product6 / dotProduct1;
    float3 sum11 = outlandTileAtlasSample3.xyz * (product9 / dotProduct1)
        + (outlandTileAtlasSample2.xyz * (product8 / dotProduct1)
        + (outlandTileAtlasSample.xyz * ratio2 + product7 / dotProduct1 * outlandTileAtlasSample1.xyz));
    float product10 = min(sum2.y, sum2.x) * 0.1;
    float2 value23 = min(max(sum, 0.0), max(sum1, 0.0));
    float product11 = (1.0 - min(min(value23.y, value23.x) / product10, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float2 sum12 = input.texcoord0.xz - g_cascadeDesc[1].bound.xy;
    float2 ratio3 = sum12 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
    float sum13 = 1.0 - ratio3.y;
    float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio3.x, sum13));
    float product12 = ratio3.x * g_cascadeTMSize.x;
    float product13 = sum13 * g_cascadeTMSize.y;
    float value24 = floor(product12);
    float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
        float4(float2(ratio1.x * (value24 + 0.5), ratio1.y * (floor(product13) + 0.5)), 0.0, 0.0));
    float2 product14 = ratio1.x * (floor(ratio3.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
    float2 product15 = ratio1.y * (floor(sum13 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
    float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.x, product15.x), 0.0, 0.0));
    float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.y, product15.y), 0.0, 0.0));
    float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.x, product15.y), 0.0, 0.0));
    float value25 = floor(cascadeTM1Sample.x * 255.9961);
    float value26 = floor(cascadeTM1Sample1.x * 255.9961);
    float value27 = floor(cascadeTM1Sample2.x * 255.9961);
    float value28 = floor(cascadeTM1Sample3.x * 255.9961);
    float sum14 = cascadeTM1Sample.x * 65535.0 - value25 * 256.0;
    float sum15 = cascadeTM1Sample1.x * 65535.0 - value26 * 256.0;
    float sum16 = cascadeTM1Sample2.x * 65535.0 - value27 * 256.0;
    float sum17 = cascadeTM1Sample3.x * 65535.0 - value28 * 256.0;
    int value29 = int(sum14 - floor(sum14 * 0.0625) * 16.0);
    int value30 = int(sum15 - floor(sum15 * 0.0625) * 16.0);
    int value31 = int(sum16 - floor(sum16 * 0.0625) * 16.0);
    int value32 = int(sum17 - floor(sum17 * 0.0625) * 16.0);
    int value33 = value29 / 2;
    int value34 = value30 / 2;
    int value35 = value31 / 2;
    int value36 = value32 / 2;
    int value37 = value29 % 2 << 1;
    int value38 = value30 % 2 << 1;
    int value39 = value31 % 2 << 1;
    int value40 = value32 % 2 << 1;
    float dotProduct2 = dot(g_outlandTileLayout.tileOffset[value33].xz, fxo_table3_0[value37]);
    int value41 = value38 + 1;
    int value42 = value39 + 1;
    int value43 = value40 + 1;
    float product16 = (g_outlandTileLayout.borderSize.z * frac(sum12.x / g_cascadeDesc[1].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product17 = (g_outlandTileLayout.borderSize.w
        * frac((g_cascadeDesc[1].bound.w - input.texcoord0.z) / g_cascadeDesc[1].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample4 = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dotProduct2, product17
        + dot(g_outlandTileLayout.tileOffset[value33].yw, fxo_table3_0[value37 + 1 - 1])));
    float4 outlandTileAtlasSample5 = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dot(g_outlandTileLayout.tileOffset[value34].xz, fxo_table3_0[value38]), product17
        + dot(g_outlandTileLayout.tileOffset[value34].yw, fxo_table3_0[value41 - 1])));
    float4 outlandTileAtlasSample6 = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dot(g_outlandTileLayout.tileOffset[value35].xz, fxo_table3_0[value39]), product17
        + dot(g_outlandTileLayout.tileOffset[value35].yw, fxo_table3_0[value42 - 1])));
    float4 outlandTileAtlasSample7 = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dot(g_outlandTileLayout.tileOffset[value36].xz, fxo_table3_0[value40]), product17
        + dot(g_outlandTileLayout.tileOffset[value36].yw, fxo_table3_0[value43 - 1])));
    float cascadeNM0X;
    float3 value46;
    if (1 < g_cascadesCount && 0.0 < product11)
    {
        float2 sum18 = cascadeNM1Sample.yw * 2.0 - 1.0;
        float value44 = frac(product12);
        float value45 = frac(product13);
        float sum19 = 1.0 - value45;
        float sum20 = 1.0 - value44;
        float product18 = value25 * 0.003921569 * (sum19 * sum20) * max(outlandTileAtlasSample4.w, 0.003921569);
        float product19 = max(outlandTileAtlasSample5.w, 0.003921569) * (value26 * 0.003921569 * (sum19 * value44));
        float product20 = max(outlandTileAtlasSample6.w, 0.003921569) * (value27 * 0.003921569 * (sum20 * value45));
        float product21 = max(outlandTileAtlasSample7.w, 0.003921569) * (value28 * 0.003921569 * (value45 * value44));
        float dotProduct3 = dot(float4(product18, product19, product20, product21), float4(1.0, 1.0, 1.0, 1.0));
        float ratio4 = product18 / dotProduct3;
        float ratio5 = product19 / dotProduct3;
        sum11 = lerp(sum11, outlandTileAtlasSample7.xyz * (product21 / dotProduct3)
            + (outlandTileAtlasSample6.xyz * (product20 / dotProduct3)
            + (outlandTileAtlasSample4.xyz * ratio4 + ratio5 * outlandTileAtlasSample5.xyz)), product11);
        cascadeNM0X = lerp(cascadeNM0Sample.x, cascadeNM1Sample.x, product11);
        value46 = normalize(float3(lerp(sum4.yx, sum18.yx, product11),
            lerp(value, sqrt(1.0 - min(dot(sum18.yx, sum18.yx), 1.0)), product11)));
    }
    else
    {
        cascadeNM0X = cascadeNM0Sample.x;
        value46 = float3(sum4.yx, value);
    }
    float value47 = max(dot(g_sh9[2].wzyx, float4(value46, 1.0)), 0.0001);
    float3 product22 = cascadeNM0X * (saturate(dot(-g_sunLight.m_dir.xzy, value46)) * g_sunLight.m_color.xyz);
    float sum21 = product22.x + max(dot(g_sh9[0].wzyx, float4(value46, 1.0)), 0.0001);
    float sum22 = product22.y + max(dot(g_sh9[1].wzyx, float4(value46, 1.0)), 0.0001);
    output.sv_target0 = float4(sum11.x * sum21 * input.texcoord4.w + input.texcoord4.x, sum11.y * sum22
        * input.texcoord4.w + input.texcoord4.y, sum11.z * (product22.z + value47) * input.texcoord4.w
        + input.texcoord4.z, 1.0);
    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 sum = input.texcoord0.xy * input.texcoord3.w + input.texcoord3.xz;
    float2 sum1 = input.texcoord0.zw * input.texcoord5.x
        * saturate((length(sum - g_cameraTarget.xz) - input.texcoord5.y) * input.texcoord5.z) + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float sum4 = value1 + 1.0;
    float product = (value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum5 = (value2 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product, (sum5 - 0.5) * g_atlasDescHM.tex.x, sum3.x),
        lerp(product1, (sum4 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum3.y)), 0.0,
        0.0));
    float4 transformed = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0), g_viewProjMat);
    float4 value3 = 0 < g_cascadesCount ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value4 = max(value3.zw - sum1, 0.0);
    float2 value5 = max(sum1 - value3.xy, 0.0);
    float product2 = value4.y * (value5.y * (value4.x * value5.x));
    float sum7 = atlasTilesHMSample.x - g_cameraPos.y;
    float2 sum6 = sum1 - g_cameraPos.xz;
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor.yw, factor.xz);
    float product3 = saturate((g_fogParams.m_scatterStartEnabled.z - atlasTilesHMSample.x * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value6.y, value6.x);
    float dotProduct = dot(float3(sum6.x, sum7, sum6.y), float3(sum6.x, sum7, sum6.y));
    float product4 = (0.001 < abs(sum7) ? sum7 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
    float value7 = max(dotProduct * rsqrt(dotProduct) - g_fogParams.m_densityHeightFalloffDistance.z, 0.0);
    float blended = lerp(1.0 - min(exp2(-(value7 * ratio)), 1.0), 1.0, 0.0 != g_fogParams.m_colorEdgeFog.w ? product3
        : 0.0);
    float sum8 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product5 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;
    output.sv_position0 = float4(transformed.xy, product2 * product2 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, atlasTilesHMSample.x, sum1.y);
    output.texcoord4 = float4(condition ? product5 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product5, condition ? sum8 * g_localFogForwardParams.w : sum8);
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtSingleIndirectionTex,
    uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    bool2 condition;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, value1;
    float2 gradientY, gradientX, sum2, sum;
    if (VtSingleIndirectionTex)
    {
        float2 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
        float2 product = transformed * g_vtFrustum0Params.x;
        gradientX = ddx(product);
        gradientY = ddy(product);
        dotProduct = dot(gradientY, gradientY);
        dotProduct1 = dot(gradientX, gradientX);
        sum2 = transformed - floor(transformed);
    }
    else
    {
        float4 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);
        sum = transformed1.xy - floor(transformed1.xy);
        float2 product1 = transformed1.xy * g_vtFrustum1Params.x;
        gradientY = ddx(product1);
        gradientX = ddy(product1);
        dotProduct2 = dot(gradientY, gradientY);
        dotProduct3 = dot(gradientX, gradientX);
        condition = transformed1.zw == saturate(transformed1.zw);
        if (VtColorPassFilter != 1)
        {
            value1 = log2(min(dotProduct3, dotProduct2));
        }
    }
    float value;
    if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
    {
        value1 = log2(min(dotProduct, dotProduct1));
    }
    else if (!VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct3, dotProduct2));
    }
    if (VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct, dotProduct1));
    }
    float sum1 = max(value * 0.5 - 0.5, 0.0);
    if (VtColorPassFilter != 1)
    {
        sum1 -= min(sum1 - max(value1 * 0.5 - 0.5, 0.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
            : VtColorPassFilter == 8 ? 3.0 : 4.0);
    }
    float value3;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;
    if (!VtSingleIndirectionTex)
    {
        if (condition.y && condition.x && sum1 < g_vtFrustum1Params.y)
        {
            float value4 = floor(sum1);
            vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture1Sampler, float4(sum, 0.0, value4));
        }
        else
        {
            vtFrustum1IndirectionTextureXyzw = 0.0;
        }
        if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
        {
            float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
            sum = transformed2 - floor(transformed2);
            vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture0Sampler,
                float4(sum, 0.0, floor(sum1 - g_vtFrustum1Params.y)));
        }
        value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
    }
    else
    {
        float value2 = floor(sum1);
        vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtIndirectionTexture0Sampler, float4(sum2, 0.0, value2));
        value3 = frac(abs(vtFrustum0IndirectionTextureSample.w));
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
    float factor = saturate(frac((g_vtParams.x + 65536.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
        * g_vtParams.y * g_vtParams.z);
    float product2;
    float2 value5, product5;
    if (VtColorPassFilter != 1)
    {
        product2 = value3 * 16.0;
        if (!VtUseSlowAndFastCaches)
        {
            float2 product3 = exp2(-product2) * g_vtAtlas0Params.xy;
            float2 product4 = gradientY * product3;
            product5 = gradientX * product3;
            if (!VtSingleIndirectionTex)
            {
                value5 = product4;
            }
            else
            {
                value5 = product5;
                product5 = product4;
            }
        }
    }
    float2 value6;
    float3 vtAtlas0TextureXyz;
    if (!VtUseSlowAndFastCaches)
    {
        if (!VtSingleIndirectionTex)
        {
            value6 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum
                + vtFrustum1IndirectionTextureXyzw.xy;
        }
        else
        {
            value6 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum2
                + vtFrustum0IndirectionTextureSample.xy;
        }
    }
    else if (VtSingleIndirectionTex)
    {
        if (vtFrustum0IndirectionTextureSample.w < 0.0)
        {
            float2 sum3 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtSlowCacheAtlas0Params.xy * sum2
                + vtFrustum0IndirectionTextureSample.xy;
            vtAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                float4(sum3, 0.0, min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        else
        {
            float2 sum4 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum2
                + vtFrustum0IndirectionTextureSample.xy;
            float2 product7, product8;
            if (VtColorPassFilter != 1)
            {
                float2 product6 = exp2(-product2) * g_vtAtlas0Params.xy;
                product7 = gradientX * product6;
                product8 = gradientY * product6;
            }
            else
            {
                vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                    float4(sum4, 0.0, min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0))).xyz;
            }
            if (VtColorPassFilter != 1)
            {
                vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum4, product7, product8).xyz,
                    tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum4, product7, product8).xyz, factor);
            }
        }
    }
    else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
    {
        float2 sum5 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtSlowCacheAtlas0Params.xy * sum
            + vtFrustum1IndirectionTextureXyzw.xy;
        vtAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
            float4(sum5, 0.0, min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0))).xyz;
    }
    else
    {
        float2 sum6 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum
            + vtFrustum1IndirectionTextureXyzw.xy;
        float2 product10, product11;
        if (VtColorPassFilter != 1)
        {
            float2 product9 = exp2(-product2) * g_vtAtlas0Params.xy;
            product10 = gradientY * product9;
            product11 = gradientX * product9;
        }
        else
        {
            vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                float4(sum6, 0.0, min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        if (VtColorPassFilter != 1)
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum6, product10, product11).xyz,
                tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum6, product10, product11).xyz, factor);
        }
    }
    if (!VtUseSlowAndFastCaches)
    {
        if (VtColorPassFilter == 1)
        {
            vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                float4(value6, 0.0, min(1.0 - factor + max(sum1 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        else
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, value6, value5, product5).xyz,
                tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, value6, value5, product5).xyz, factor);
        }
    }
    output.sv_target0 = float4(vtAtlas0TextureXyz * input.texcoord4.w + input.texcoord4.xyz, 1.0);
    return output;
}

VS_OUTPUT fxo_entry6(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 sum = input.texcoord0.xy * input.texcoord3.w + input.texcoord3.xz;
    float2 sum1 = input.texcoord0.zw * input.texcoord5.x
        * saturate((length(sum - g_cameraTarget.xz) - input.texcoord5.y) * input.texcoord5.z) + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float product = (value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum4 = value1 + 1.0;
    float sum5 = (value2 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product, (sum5 - 0.5) * g_atlasDescHM.tex.x, sum3.x),
        lerp(product1, (sum4 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum3.y)), 0.0,
        0.0));
    bool condition = 0 < g_cascadesCount;
    float2 value3 = max(sum1 - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value4 = max(g_cascadeDesc[0].bound.zw - sum1, 0.0);
    float product2 = value4.y * (value3.y * (value3.x * value4.x));
    bool condition1 = condition && product2 * product2 == 0.0;
    int value5 = condition1 ? 1 : 0;
    bool condition2 = value5 < g_cascadesCount && condition1;
    float2 value6 = max(sum1 - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value7 = max(g_cascadeDesc[1].bound.zw - sum1, 0.0);
    float product3 = value7.y * (value6.y * (value7.x * value6.x));
    float4 value8 = condition2 ? g_cascadeDesc[1].bound : condition ? g_cascadeDesc[0].bound : 0.0;
    float cascadeHM0X;
    if (!((condition2 ? (product3 * product3 == 0.0 ? 2 : 1) : value5) != 0))
    {
        float2 ratio = (sum1 - value8.xy) / (value8.zw - value8.xy);
        cascadeHM0X = tex2Dlod(cascadeHM0Sampler, float4(float2(ratio.x, 1.0 - ratio.y), 0.0, 0.0)).x;
    }
    else
    {
        float2 ratio1 = (sum1 - value8.xy) / (value8.zw - value8.xy);
        cascadeHM0X = tex2Dlod(cascadeHM1Sampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0)).x;
    }
    float2 value9 = min(max(sum1 - g_atlasDescHM.bound.xy, 0.0), max(g_atlasDescHM.bound.zw - sum1, 0.0));
    float value10 = min(value9.y, value9.x);
    float blended = lerp(atlasTilesHMSample.x, cascadeHM0X, (1.0 - min(value10 / g_cascadeTransitionRange, 1.0))
        * (g_cascadesCount != 0 ? 1.0 : 0.0));
    float4 transformed = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_viewProjMat);
    float4 factor = saturate((sum1.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value11 = max(factor.yw, factor.xz);
    float value12 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - blended * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value11.y, value11.x) : 0.0;
    float sum7 = blended - g_cameraPos.y;
    float2 sum6 = sum1 - g_cameraPos.xz;
    float dotProduct = dot(float3(sum6.x, sum7, sum6.y), float3(sum6.x, sum7, sum6.y));
    float value13 = rsqrt(dotProduct);
    float product4 = (0.001 < abs(sum7) ? sum7 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
    float blended1 = lerp(1.0
        - min(exp2(-(max(dotProduct * value13 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0),
        1.0, value12);
    float3 product5 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum8 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    bool condition3 = 0.0 != g_localFogForwardEnable.x;
    float4 value14 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value15 = max(sum1 - value14.xy, 0.0);
    float2 value16 = max(value14.zw - sum1, 0.0);
    float product6 = value16.y * (value15.y * (value16.x * value15.x));
    output.sv_position0 = float4(transformed.xy, product6 * product6 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, blended, sum1.y);
    output.texcoord4 = float4(condition3 ? product5 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product5, condition3 ? sum8 * g_localFogForwardParams.w : sum8);
    return output;
}

static const float2 fxo_table7_0[4] = {
    float2(1.0, 0.0), float2(0.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0)
};

PS_OUTPUT fxo_entry7(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtSingleIndirectionTex,
    uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    bool condition1 = 0 < g_cascadesCount;
    float2 value7 = max(input.texcoord0.xz - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value8 = max(g_cascadeDesc[0].bound.zw - input.texcoord0.xz, 0.0);
    float product6 = value8.y * (value7.y * (value8.x * value7.x));
    bool condition2 = condition1 && product6 * product6 == 0.0;
    int value9 = condition2 ? 1 : 0;
    bool condition3 = value9 < g_cascadesCount && condition2;
    float2 value10 = max(input.texcoord0.xz - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value11 = max(g_cascadeDesc[1].bound.zw - input.texcoord0.xz, 0.0);
    float product7 = value11.y * (value10.y * (value10.x * value11.x));
    float4 value12 = condition3 ? g_cascadeDesc[1].bound : condition1 ? g_cascadeDesc[0].bound : 0.0;
    uint value13 = condition3 ? (product7 * product7 == 0.0 ? 2u : 1u) : uint(value9);
    float2 sum3 = input.texcoord0.xz - value12.xy;
    float2 ratio = sum3 / (value12.zw - value12.xy);
    float sum4 = 1.0 - ratio.y;
    float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, sum4));
    float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio.x, sum4));
    bool condition4 = value13 != 0u;
    float cascadeNM0X, value14;
    float2 sum5;
    if (!condition4)
    {
        sum5 = cascadeNM0Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM0Sample.x;
        value14 = sqrt(1.0 - min(dot(sum5.yx, sum5.yx), 1.0));
    }
    else
    {
        sum5 = cascadeNM1Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM1Sample.x;
        value14 = sqrt(1.0 - min(dot(sum5.yx, sum5.yx), 1.0));
    }
    float value29, value30, value32, value31;
    int value33, value34, value35, value36;
    if (!condition4)
    {
        float product8 = ratio.x * g_cascadeTMSize.x;
        float product9 = sum4 * g_cascadeTMSize.y;
        float2 ratio1 = 1.0 / g_cascadeTMSize.xy;
        float value15 = floor(product8);
        float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
            float4(float2(ratio1.x * (value15 + 0.5), ratio1.y * (floor(product9) + 0.5)), 0.0, 0.0));
        float2 product10 = ratio1.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product11 = ratio1.y * (floor(sum4 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product10.x, product11.x), 0.0, 0.0));
        float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product10.y, product11.y), 0.0, 0.0));
        float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product10.x, product11.y), 0.0, 0.0));
        float value16 = floor(cascadeTM0Sample.x * 255.9961);
        float value17 = floor(cascadeTM0Sample1.x * 255.9961);
        float value18 = floor(cascadeTM0Sample2.x * 255.9961);
        float value19 = floor(cascadeTM0Sample3.x * 255.9961);
        float sum6 = cascadeTM0Sample.x * 65535.0 - value16 * 256.0;
        float sum7 = cascadeTM0Sample1.x * 65535.0 - value17 * 256.0;
        float sum8 = cascadeTM0Sample2.x * 65535.0 - value18 * 256.0;
        float sum9 = cascadeTM0Sample3.x * 65535.0 - value19 * 256.0;
        float value20 = frac(product8);
        float value21 = frac(product9);
        float sum10 = 1.0 - value21;
        float sum11 = 1.0 - value20;
        value29 = value16 * 0.003921569 * (sum10 * sum11);
        value33 = int(sum6 - floor(sum6 * 0.0625) * 16.0);
        value30 = value17 * 0.003921569 * (value20 * sum10);
        value32 = value19 * 0.003921569 * (value21 * value20);
        value34 = int(sum7 - floor(sum7 * 0.0625) * 16.0);
        value35 = int(sum8 - floor(sum8 * 0.0625) * 16.0);
        value36 = int(sum9 - floor(sum9 * 0.0625) * 16.0);
        value31 = value18 * 0.003921569 * (value21 * sum11);
    }
    else
    {
        float product12 = ratio.x * g_cascadeTMSize.x;
        float product13 = sum4 * g_cascadeTMSize.y;
        float2 ratio2 = 1.0 / g_cascadeTMSize.xy;
        float value22 = floor(product12);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio2.x * (value22 + 0.5), ratio2.y * (floor(product13) + 0.5)), 0.0, 0.0));
        float2 product14 = ratio2.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product15 = ratio2.y * (floor(sum4 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.x, product15.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.y, product15.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product14.x, product15.y), 0.0, 0.0));
        float value23 = floor(cascadeTM1Sample.x * 255.9961);
        float value24 = floor(cascadeTM1Sample1.x * 255.9961);
        float value25 = floor(cascadeTM1Sample2.x * 255.9961);
        float value26 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum12 = cascadeTM1Sample.x * 65535.0 - value23 * 256.0;
        float sum13 = cascadeTM1Sample1.x * 65535.0 - value24 * 256.0;
        float sum14 = cascadeTM1Sample2.x * 65535.0 - value25 * 256.0;
        float sum15 = cascadeTM1Sample3.x * 65535.0 - value26 * 256.0;
        float value27 = frac(product12);
        float value28 = frac(product13);
        float sum16 = 1.0 - value28;
        float sum17 = 1.0 - value27;
        value29 = value23 * 0.003921569 * (sum16 * sum17);
        value33 = int(sum12 - floor(sum12 * 0.0625) * 16.0);
        value30 = value24 * 0.003921569 * (value27 * sum16);
        value32 = value26 * 0.003921569 * (value28 * value27);
        value34 = int(sum13 - floor(sum13 * 0.0625) * 16.0);
        value35 = int(sum14 - floor(sum14 * 0.0625) * 16.0);
        value36 = int(sum15 - floor(sum15 * 0.0625) * 16.0);
        value31 = value25 * 0.003921569 * (value28 * sum17);
    }
    int value37 = value33 / 2;
    int value38 = value33 % 2 << 1;
    float dotProduct4 = dot(g_outlandTileLayout.tileOffset[value37].xz, fxo_table7_0[value38]);
    float product16 = (g_outlandTileLayout.borderSize.z * frac(sum3.x / g_cascadeDesc[value13].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product17 = (g_outlandTileLayout.borderSize.w
        * frac((value12.w - input.texcoord0.z) / g_cascadeDesc[value13].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dotProduct4, product17
        + dot(g_outlandTileLayout.tileOffset[value37].yw, fxo_table7_0[value38 + 1 - 1])));
    float product18 = max(outlandTileAtlasSample.w, 0.003921569) * value29;
    int value39 = value34 / 2;
    int value40 = value34 % 2 << 1;
    float dotProduct5 = dot(g_outlandTileLayout.tileOffset[value39].xz, fxo_table7_0[value40]);
    float4 outlandTileAtlasSample1 = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dotProduct5, product17
        + dot(g_outlandTileLayout.tileOffset[value39].yw, fxo_table7_0[value40 + 1 - 1])));
    float product19 = max(outlandTileAtlasSample1.w, 0.003921569) * value30;
    int value41 = value35 / 2;
    int value42 = value35 % 2 << 1;
    float dotProduct6 = dot(g_outlandTileLayout.tileOffset[value41].xz, fxo_table7_0[value42]);
    float4 outlandTileAtlasSample2 = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dotProduct6, product17
        + dot(g_outlandTileLayout.tileOffset[value41].yw, fxo_table7_0[value42 + 1 - 1])));
    float product20 = max(outlandTileAtlasSample2.w, 0.003921569) * value31;
    int value43 = value36 / 2;
    int value44 = value36 % 2 << 1;
    float dotProduct7 = dot(g_outlandTileLayout.tileOffset[value43].xz, fxo_table7_0[value44]);
    float4 outlandTileAtlasSample3 = tex2D(g_outlandTileAtlasSampler,
        float2(product16 + dotProduct7, product17
        + dot(g_outlandTileLayout.tileOffset[value43].yw, fxo_table7_0[value44 + 1 - 1])));
    float product21 = max(outlandTileAtlasSample3.w, 0.003921569) * value32;
    float dotProduct8 = dot(float4(product18, product19, product20, product21), float4(1.0, 1.0, 1.0, 1.0));
    float ratio3 = product18 / dotProduct8;
    float3 sum18 = outlandTileAtlasSample3.xyz * (product21 / dotProduct8)
        + (outlandTileAtlasSample2.xyz * (product20 / dotProduct8)
        + (outlandTileAtlasSample.xyz * ratio3 + product19 / dotProduct8 * outlandTileAtlasSample1.xyz));
    float2 sum19 = g_atlasDescHM.bound.zw - g_atlasDescHM.bound.xy;
    float product22 = min(sum19.y, sum19.x) * 0.1;
    float2 value45 = min(max(g_atlasDescHM.bound.zw - input.texcoord0.xz, 0.0),
        max(input.texcoord0.xz - g_atlasDescHM.bound.xy, 0.0));
    float product23 = (1.0 - min(min(value45.y, value45.x) / product22, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float value46 = max(dot(g_sh9[2].wzyx, float4(sum5.yx, value14, 1.0)), 0.0001);
    float3 product24 = cascadeNM0X
        * (saturate(dot(-g_sunLight.m_dir.xzy, float3(sum5.yx, value14))) * g_sunLight.m_color.xyz);
    float sum20 = product24.x + max(dot(g_sh9[0].wzyx, float4(sum5.yx, value14, 1.0)), 0.0001);
    float sum21 = product24.y + max(dot(g_sh9[1].wzyx, float4(sum5.yx, value14, 1.0)), 0.0001);
    bool2 condition;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, value1;
    float2 sum, gradientY, gradientX, sum1;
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
        gradientY = ddx(product1);
        gradientX = ddy(product1);
        dotProduct2 = dot(gradientY, gradientY);
        dotProduct3 = dot(gradientX, gradientX);
        condition = transformed1.zw == saturate(transformed1.zw);
        if (VtColorPassFilter != 1)
        {
            value1 = log2(min(dotProduct3, dotProduct2));
        }
    }
    float value;
    if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
    {
        value1 = log2(min(dotProduct1, dotProduct));
    }
    else if (!VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct3, dotProduct2));
    }
    if (VtSingleIndirectionTex)
    {
        value = log2(max(dotProduct1, dotProduct));
    }
    float sum2 = max(value * 0.5 - 0.5, 0.0);
    if (VtColorPassFilter != 1)
    {
        sum2 -= min(sum2 - max(value1 * 0.5 - 0.5, 0.0), VtColorPassFilter == 6 ? 1.0 : VtColorPassFilter == 7 ? 2.0
            : VtColorPassFilter == 8 ? 3.0 : 4.0);
    }
    float value3;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;
    if (!VtSingleIndirectionTex)
    {
        if (condition.y && condition.x && sum2 < g_vtFrustum1Params.y)
        {
            float value4 = floor(sum2);
            vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture1Sampler, float4(sum1, 0.0, value4));
        }
        else
        {
            vtFrustum1IndirectionTextureXyzw = 0.0;
        }
        if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
        {
            float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
            sum1 = transformed2 - floor(transformed2);
            vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture0Sampler,
                float4(sum1, 0.0, floor(sum2 - g_vtFrustum1Params.y)));
        }
        value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
    }
    else
    {
        float value2 = floor(sum2);
        vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtIndirectionTexture0Sampler, float4(sum, 0.0, value2));
        value3 = frac(abs(vtFrustum0IndirectionTextureSample.w));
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
    float factor = saturate(frac((g_vtParams.x + 65536.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
        * g_vtParams.y * g_vtParams.z);
    float product2;
    float2 value6, product5;
    if (VtColorPassFilter != 1)
    {
        product2 = value3 * 16.0;
        if (!VtUseSlowAndFastCaches)
        {
            float2 product3 = exp2(-product2) * g_vtAtlas0Params.xy;
            float2 product4 = gradientY * product3;
            product5 = gradientX * product3;
            if (!VtSingleIndirectionTex)
            {
                value6 = product4;
            }
            else
            {
                value6 = product5;
                product5 = product4;
            }
        }
    }
    float2 value5;
    float3 vtAtlas0TextureXyz;
    if (!VtUseSlowAndFastCaches)
    {
        if (!VtSingleIndirectionTex)
        {
            value5 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum1
                + vtFrustum1IndirectionTextureXyzw.xy;
        }
        else
        {
            value5 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum
                + vtFrustum0IndirectionTextureSample.xy;
        }
    }
    else if (VtSingleIndirectionTex)
    {
        if (vtFrustum0IndirectionTextureSample.w < 0.0)
        {
            float2 sum22 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtSlowCacheAtlas0Params.xy * sum
                + vtFrustum0IndirectionTextureSample.xy;
            vtAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                float4(sum22, 0.0, min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        else
        {
            float2 sum23 = floor(abs(vtFrustum0IndirectionTextureSample.w)) * g_vtAtlas0Params.xy * sum
                + vtFrustum0IndirectionTextureSample.xy;
            float2 product26, product27;
            if (VtColorPassFilter != 1)
            {
                float2 product25 = exp2(-product2) * g_vtAtlas0Params.xy;
                product26 = gradientX * product25;
                product27 = gradientY * product25;
            }
            else
            {
                vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                    float4(sum23, 0.0, min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0))).xyz;
            }
            if (VtColorPassFilter != 1)
            {
                vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum23, product26, product27).xyz,
                    tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum23, product26, product27).xyz, factor);
            }
        }
    }
    else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
    {
        float2 sum24 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtSlowCacheAtlas0Params.xy * sum1
            + vtFrustum1IndirectionTextureXyzw.xy;
        vtAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
            float4(sum24, 0.0, min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0))).xyz;
    }
    else
    {
        float2 sum25 = floor(abs(vtFrustum1IndirectionTextureXyzw.w)) * g_vtAtlas0Params.xy * sum1
            + vtFrustum1IndirectionTextureXyzw.xy;
        float2 product29, product30;
        if (VtColorPassFilter != 1)
        {
            float2 product28 = exp2(-product2) * g_vtAtlas0Params.xy;
            product29 = gradientY * product28;
            product30 = gradientX * product28;
        }
        else
        {
            vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                float4(sum25, 0.0, min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        if (VtColorPassFilter != 1)
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum25, product29, product30).xyz,
                tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum25, product29, product30).xyz, factor);
        }
    }
    if (!VtUseSlowAndFastCaches)
    {
        if (VtColorPassFilter == 1)
        {
            vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                float4(value5, 0.0, min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0))).xyz;
        }
        else
        {
            vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, value5, value6, product5).xyz,
                tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, value5, value6, product5).xyz, factor);
        }
    }
    output.sv_target0 = float4(lerp(vtAtlas0TextureXyz.x, sum18.x * sum20, product23) * input.texcoord4.w
        + input.texcoord4.x, lerp(vtAtlas0TextureXyz.y, sum18.y * sum21, product23) * input.texcoord4.w
        + input.texcoord4.y, lerp(vtAtlas0TextureXyz.z, sum18.z * (product24.z + value46), product23)
        * input.texcoord4.w + input.texcoord4.z, 1.0);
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5(g_vtColorPassFilter, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry7(g_vtColorPassFilter, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
    }
}

