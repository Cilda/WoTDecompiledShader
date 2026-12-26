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
bool g_enableLocalAdaptiveDetalization;
float4 g_hizTextureDRRParams;
float4 g_hizParams;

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
selection bool g_vtIsReady = false : [true, false];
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
Texture2D g_hizTexture;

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

sampler g_vtAtlas0TextureSmlOrigSampler_1 = sampler_state
{
    Texture = g_globalAlbedoMap;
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

sampler g_vtAtlas2TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtAtlas2Texture;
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

sampler g_vtAtlas2TextureSmlShiftSampler = sampler_state
{
    Texture = g_vtAtlas2Texture;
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

sampler g_vtSlowCacheAtlas2TextureSmlOrigSampler = sampler_state
{
    Texture = g_vtSlowCacheAtlas2Texture;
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
    uint4 r5 = 0u;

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

    uint4 fxo_ssa_108_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_117 = (asfloat(uint4(fxo_ssa_108_0.x, fxo_ssa_108_0.x, fxo_ssa_108_0.x, fxo_ssa_108_0.x)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_117_0 = asuint((fxo_precise_117));
    uint fxo_expr_0 = asuint(fxo_ssa_117_0).x;
    precise float4 fxo_precise_125 = (asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_125_0 = asuint((fxo_precise_125));
    uint fxo_expr_1 = asuint(fxo_ssa_125_0).x;
    uint4 fxo_ssa_140_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_149 = (asfloat(uint4(fxo_ssa_140_0.y, fxo_ssa_140_0.y, fxo_ssa_140_0.y, fxo_ssa_140_0.y)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
    uint4 fxo_ssa_149_0 = asuint((fxo_precise_149));
    uint fxo_expr_2 = asuint(fxo_ssa_149_0).y;
    precise float4 fxo_precise_157 = (asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_157_0 = asuint((fxo_precise_157));
    uint fxo_expr_3 = asuint(fxo_ssa_157_0).y;
    uint4 fxo_expr_4 = uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1);
    bool4 fxo_expr_5 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_172_0 = ((uint4(asuint(fxo_expr_6).x, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3)))) ? 0xffffffffu : 0u)).y, asuint(fxo_expr_6).x, asuint(fxo_expr_6).x) & uint4(1u, 1u, 0u, 0u)));
    uint4 fxo_ssa_189_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_198 = (asfloat(uint4(fxo_ssa_189_0.y, fxo_ssa_189_0.y, fxo_ssa_189_0.y, fxo_ssa_189_0.y)) + float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]).wwww);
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
    bool4 fxo_expr_26 = (asfloat(fxo_expr_25) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_27 = asfloat((fxo_expr_26) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_247_0 = ((uint4)(~asuint(uint4(asuint(fxo_expr_27).x, asuint(fxo_expr_27).x, asuint(fxo_expr_27).x, asuint(fxo_expr_27).x))));
    uint4 fxo_ssa_252_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_261 = (asfloat(uint4(fxo_ssa_252_0.z, fxo_ssa_252_0.z, fxo_ssa_252_0.z, fxo_ssa_252_0.z)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_261_0 = asuint((fxo_precise_261));
    precise float4 fxo_precise_269 = (asfloat(uint4(asuint(fxo_ssa_261_0).z, asuint(fxo_ssa_261_0).z, asuint(fxo_ssa_261_0).z, asuint(fxo_ssa_261_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_269_0 = asuint((fxo_precise_269));
    uint4 fxo_ssa_284_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_293 = (asfloat(uint4(fxo_ssa_284_0.w, fxo_ssa_284_0.w, fxo_ssa_284_0.w, fxo_ssa_284_0.w)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
    uint4 fxo_ssa_293_0 = asuint((fxo_precise_293));
    precise float4 fxo_precise_301 = (asfloat(uint4(asuint(fxo_ssa_293_0).w, asuint(fxo_ssa_293_0).w, asuint(fxo_ssa_293_0).w, asuint(fxo_ssa_293_0).w)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_301_0 = asuint((fxo_precise_301));
    uint4 fxo_expr_28 = asuint(fxo_ssa_269_0);
    uint4 fxo_expr_29 = uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z);
    bool4 fxo_expr_30 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_316_0 = ((uint4(asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w)))) ? 0xffffffffu : 0u)).w) & uint4(0u, 0u, 1u, 1u)));
    uint4 fxo_ssa_333_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_342 = (asfloat(uint4(fxo_ssa_333_0.w, fxo_ssa_333_0.w, fxo_ssa_333_0.w, fxo_ssa_333_0.w)) + float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]).wwww);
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
    bool4 fxo_expr_50 = (asfloat(fxo_expr_49) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_51 = asfloat((fxo_expr_50) ? 0xffffffffu : 0u);
    uint fxo_expr_52 = fxo_ssa_235_0.x;
    uint4 fxo_expr_53 = uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52);
    bool4 fxo_expr_54 = (asfloat(fxo_expr_53) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_55 = asfloat((fxo_expr_54) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_391_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_51).z, asuint(fxo_expr_51).z, asuint(fxo_expr_51).z, asuint(fxo_expr_51).z)) | asuint(uint4(asuint(fxo_expr_55).x, asuint(fxo_expr_55).x, asuint(fxo_expr_55).x, asuint(fxo_expr_55).x)))));
    uint fxo_expr_56 = fxo_ssa_235_0.x;
    uint4 fxo_expr_57 = uint4(fxo_expr_56, fxo_expr_56, fxo_expr_56, fxo_expr_56);
    bool4 fxo_expr_58 = (asfloat(fxo_expr_57) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_59 = asfloat((fxo_expr_58) ? 0xffffffffu : 0u);
    uint fxo_expr_60 = fxo_ssa_391_0.z;
    uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
    uint fxo_expr_62 = fxo_ssa_247_0.y;
    uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
    uint4 fxo_expr_64 = (fxo_expr_61 & fxo_expr_63);
    uint4 fxo_ssa_405_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_59).x, asuint(fxo_expr_59).x, asuint(fxo_expr_59).x, asuint(fxo_expr_59).x)) | asuint(uint4(fxo_expr_64.y, fxo_expr_64.y, fxo_expr_64.y, fxo_expr_64.y)))));
    uint4 fxo_ssa_412_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_421 = (asfloat(uint4(fxo_ssa_412_0.y, fxo_ssa_412_0.y, fxo_ssa_412_0.y, fxo_ssa_412_0.y)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_421_0 = asuint((fxo_precise_421));
    precise float4 fxo_precise_429 = (asfloat(uint4(asuint(fxo_ssa_421_0).y, asuint(fxo_ssa_421_0).y, asuint(fxo_ssa_421_0).y, asuint(fxo_ssa_421_0).y)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_429_0 = asuint((fxo_precise_429));
    uint4 fxo_ssa_444_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_453 = (asfloat(uint4(fxo_ssa_444_0.z, fxo_ssa_444_0.z, fxo_ssa_444_0.z, fxo_ssa_444_0.z)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_453_0 = asuint((fxo_precise_453));
    precise float4 fxo_precise_461 = (asfloat(uint4(asuint(fxo_ssa_453_0).z, asuint(fxo_ssa_453_0).z, asuint(fxo_ssa_453_0).z, asuint(fxo_ssa_453_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_461_0 = asuint((fxo_precise_461));
    uint4 fxo_expr_65 = asuint(fxo_ssa_429_0);
    uint4 fxo_expr_66 = uint4(fxo_expr_65.y, fxo_expr_65.y, fxo_expr_65.y, fxo_expr_65.y);
    bool4 fxo_expr_67 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_66));
    float4 fxo_expr_68 = asfloat((fxo_expr_67) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_476_0 = ((uint4(asuint(fxo_expr_68).y, asuint(fxo_expr_68).y, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_461_0).z, asuint(fxo_ssa_461_0).z, asuint(fxo_ssa_461_0).z, asuint(fxo_ssa_461_0).z)))) ? 0xffffffffu : 0u)).z, asuint(fxo_expr_68).y) & uint4(0u, 1u, 1u, 0u)));
    uint4 fxo_ssa_493_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_502 = (asfloat(uint4(fxo_ssa_493_0.z, fxo_ssa_493_0.z, fxo_ssa_493_0.z, fxo_ssa_493_0.z)) + float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]).wwww);
    uint4 fxo_ssa_502_0 = asuint((fxo_precise_502));
    precise float4 fxo_precise_510 = (asfloat(uint4(asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z, asuint(fxo_ssa_502_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_510_0 = asuint((fxo_precise_510));
    uint4 fxo_expr_69 = asuint(fxo_ssa_510_0);
    uint4 fxo_expr_70 = uint4(fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z);
    bool4 fxo_expr_71 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_70));
    float4 fxo_expr_72 = asfloat((fxo_expr_71) ? 0xffffffffu : 0u);
    uint4 fxo_expr_73 = asuint(fxo_expr_72);
    uint4 fxo_expr_74 = uint4(fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z);
    uint4 fxo_expr_75 = (fxo_expr_74 & (1u).xxxx);
    uint fxo_expr_76 = fxo_ssa_476_0.z;
    uint4 fxo_expr_77 = uint4(fxo_expr_76, fxo_expr_76, fxo_expr_76, fxo_expr_76);
    uint fxo_expr_78 = fxo_ssa_476_0.y;
    uint4 fxo_expr_79 = uint4(fxo_expr_78, fxo_expr_78, fxo_expr_78, fxo_expr_78);
    uint4 fxo_expr_80 = (fxo_expr_77 + fxo_expr_79);
    uint4 fxo_expr_81 = uint4(fxo_expr_75.z, fxo_expr_75.z, fxo_expr_75.z, fxo_expr_75.z);
    int4 fxo_expr_82 = asint(fxo_expr_80);
    uint4 fxo_expr_83 = uint4(fxo_expr_82.y, fxo_expr_82.y, fxo_expr_82.y, fxo_expr_82.y);
    uint4 fxo_expr_84 = (fxo_expr_81 + fxo_expr_83);
    uint4 fxo_ssa_539_0 = asuint((float4(asint(uint4(asint(fxo_expr_84).y, asint(fxo_expr_84).y, asint(fxo_expr_84).y, asint(fxo_expr_84).y)))));
    uint fxo_expr_85 = fxo_ssa_539_0.y;
    uint4 fxo_expr_86 = uint4(fxo_expr_85, fxo_expr_85, fxo_expr_85, fxo_expr_85);
    bool4 fxo_expr_87 = (asfloat(fxo_expr_86) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_88 = asfloat((fxo_expr_87) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_551_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_88).y, asuint(fxo_expr_88).y, asuint(fxo_expr_88).y, asuint(fxo_expr_88).y)) | asuint(uint4(fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x)))));
    uint4 fxo_ssa_558_0 = asuint((dot(v0[0].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_567 = (asfloat(uint4(fxo_ssa_558_0.y, fxo_ssa_558_0.y, fxo_ssa_558_0.y, fxo_ssa_558_0.y)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_567_0 = asuint((fxo_precise_567));
    precise float4 fxo_precise_575 = (asfloat(uint4(asuint(fxo_ssa_567_0).y, asuint(fxo_ssa_567_0).y, asuint(fxo_ssa_567_0).y, asuint(fxo_ssa_567_0).y)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_575_0 = asuint((fxo_precise_575));
    uint4 fxo_ssa_590_0 = asuint((dot(v0[1].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_599 = (asfloat(uint4(fxo_ssa_590_0.z, fxo_ssa_590_0.z, fxo_ssa_590_0.z, fxo_ssa_590_0.z)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_599_0 = asuint((fxo_precise_599));
    precise float4 fxo_precise_607 = (asfloat(uint4(asuint(fxo_ssa_599_0).z, asuint(fxo_ssa_599_0).z, asuint(fxo_ssa_599_0).z, asuint(fxo_ssa_599_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_607_0 = asuint((fxo_precise_607));
    uint4 fxo_expr_89 = asuint(fxo_ssa_575_0);
    uint4 fxo_expr_90 = uint4(fxo_expr_89.y, fxo_expr_89.y, fxo_expr_89.y, fxo_expr_89.y);
    bool4 fxo_expr_91 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_90));
    float4 fxo_expr_92 = asfloat((fxo_expr_91) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_622_0 = ((uint4(asuint(fxo_expr_92).y, asuint(fxo_expr_92).y, asuint(asfloat((((asfloat(0u)).xxxx < asfloat(uint4(asuint(fxo_ssa_607_0).z, asuint(fxo_ssa_607_0).z, asuint(fxo_ssa_607_0).z, asuint(fxo_ssa_607_0).z)))) ? 0xffffffffu : 0u)).z, asuint(fxo_expr_92).y) & uint4(0u, 1u, 1u, 0u)));
    uint4 fxo_ssa_639_0 = asuint((dot(v0[2].xyzx.xyz, float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).xyzx.xyz).xxxx));
    precise float4 fxo_precise_648 = (asfloat(uint4(fxo_ssa_639_0.z, fxo_ssa_639_0.z, fxo_ssa_639_0.z, fxo_ssa_639_0.z)) + float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]).wwww);
    uint4 fxo_ssa_648_0 = asuint((fxo_precise_648));
    precise float4 fxo_precise_656 = (asfloat(uint4(asuint(fxo_ssa_648_0).z, asuint(fxo_ssa_648_0).z, asuint(fxo_ssa_648_0).z, asuint(fxo_ssa_648_0).z)) + float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_ssa_656_0 = asuint((fxo_precise_656));
    uint4 fxo_expr_93 = asuint(fxo_ssa_656_0);
    uint4 fxo_expr_94 = uint4(fxo_expr_93.z, fxo_expr_93.z, fxo_expr_93.z, fxo_expr_93.z);
    bool4 fxo_expr_95 = ((asfloat(0u)).xxxx < asfloat(fxo_expr_94));
    float4 fxo_expr_96 = asfloat((fxo_expr_95) ? 0xffffffffu : 0u);
    uint4 fxo_expr_97 = asuint(fxo_expr_96);
    uint4 fxo_expr_98 = uint4(fxo_expr_97.z, fxo_expr_97.z, fxo_expr_97.z, fxo_expr_97.z);
    uint4 fxo_expr_99 = (fxo_expr_98 & (1u).xxxx);
    uint fxo_expr_100 = fxo_ssa_622_0.z;
    uint4 fxo_expr_101 = uint4(fxo_expr_100, fxo_expr_100, fxo_expr_100, fxo_expr_100);
    uint fxo_expr_102 = fxo_ssa_622_0.y;
    uint4 fxo_expr_103 = uint4(fxo_expr_102, fxo_expr_102, fxo_expr_102, fxo_expr_102);
    uint4 fxo_expr_104 = (fxo_expr_101 + fxo_expr_103);
    uint4 fxo_expr_105 = uint4(fxo_expr_99.z, fxo_expr_99.z, fxo_expr_99.z, fxo_expr_99.z);
    int4 fxo_expr_106 = asint(fxo_expr_104);
    uint4 fxo_expr_107 = uint4(fxo_expr_106.y, fxo_expr_106.y, fxo_expr_106.y, fxo_expr_106.y);
    uint4 fxo_expr_108 = (fxo_expr_105 + fxo_expr_107);
    uint4 fxo_ssa_685_0 = asuint((float4(asint(uint4(asint(fxo_expr_108).y, asint(fxo_expr_108).y, asint(fxo_expr_108).y, asint(fxo_expr_108).y)))));
    uint fxo_expr_109 = fxo_ssa_685_0.y;
    uint4 fxo_expr_110 = uint4(fxo_expr_109, fxo_expr_109, fxo_expr_109, fxo_expr_109);
    bool4 fxo_expr_111 = (asfloat(fxo_expr_110) < (asfloat(1065353216u)).xxxx);
    float4 fxo_expr_112 = asfloat((fxo_expr_111) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_697_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_112).y, asuint(fxo_expr_112).y, asuint(fxo_expr_112).y, asuint(fxo_expr_112).y)) | asuint(uint4(fxo_ssa_551_0.x, fxo_ssa_551_0.x, fxo_ssa_551_0.x, fxo_ssa_551_0.x)))));
    o0.x = ((asfloat(0u)).xxxx).x;
    o1.x = ((asfloat(0u)).xxxx).x;
    o2.x = ((asfloat(0u)).xxxx).x;
    o3.x = ((asfloat(0u)).xxxx).x;
    r0.x = fxo_ssa_697_0.x;
    r0.y = asuint(asfloat(((asfloat(uint4(fxo_ssa_685_0.y, fxo_ssa_685_0.y, fxo_ssa_685_0.y, fxo_ssa_685_0.y)) < (asfloat(1065353216u)).xxxx)) ? 0xffffffffu : 0u)).y;
    r0.z = (uint4(asuint(fxo_expr_96).z, asuint(fxo_expr_96).z, asuint(fxo_expr_96).z, asuint(fxo_expr_96).z) & (1u).xxxx).z;
    r0.w = (uint4(asuint(fxo_expr_35).w, asuint(fxo_expr_35).w, asuint(fxo_expr_35).w, asuint(fxo_expr_35).w) & (1u).xxxx).w;
    if (asuint((r0.xxxx).x) != 0u) {
        patchResult.SV_TessFactor[0] = o0.x;
        patchResult.SV_TessFactor[1] = o1.x;
        patchResult.SV_TessFactor[2] = o2.x;
        patchResult.SV_InsideTessFactor[0] = o3.x;
        return patchResult;
    }
    precise float4 fxo_precise_727 = (v0[2].wwww + v0[1].wwww);
    uint4 fxo_ssa_727_0 = asuint((fxo_precise_727));
    precise float4 fxo_precise_736 = (asfloat(uint4(asuint(fxo_ssa_727_0).x, asuint(fxo_ssa_727_0).x, asuint(fxo_ssa_727_0).x, asuint(fxo_ssa_727_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_736_0 = asuint((fxo_precise_736));
    precise float4 fxo_precise_744 = (asfloat(uint4(asuint(fxo_ssa_736_0).x, asuint(fxo_ssa_736_0).x, asuint(fxo_ssa_736_0).x, asuint(fxo_ssa_736_0).x)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_744_0 = asuint((fxo_precise_744));
    precise float4 fxo_precise_751 = (v0[0].wwww + v0[2].wwww);
    uint4 fxo_ssa_751_0 = asuint((fxo_precise_751));
    precise float4 fxo_precise_760 = (asfloat(uint4(asuint(fxo_ssa_751_0).x, asuint(fxo_ssa_751_0).x, asuint(fxo_ssa_751_0).x, asuint(fxo_ssa_751_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_760_0 = asuint((fxo_precise_760));
    precise float4 fxo_precise_768 = (asfloat(uint4(asuint(fxo_ssa_760_0).x, asuint(fxo_ssa_760_0).x, asuint(fxo_ssa_760_0).x, asuint(fxo_ssa_760_0).x)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_768_0 = asuint((fxo_precise_768));
    precise float4 fxo_precise_775 = (v0[1].wwww + v0[0].wwww);
    uint4 fxo_ssa_775_0 = asuint((fxo_precise_775));
    precise float4 fxo_precise_784 = (asfloat(uint4(asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_784_0 = asuint((fxo_precise_784));
    precise float4 fxo_precise_792 = (asfloat(uint4(asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).x)) + v0[2].wwww);
    uint4 fxo_ssa_792_0 = asuint((fxo_precise_792));
    precise float4 fxo_precise_800 = (asfloat(uint4(asuint(fxo_ssa_792_0).x, asuint(fxo_ssa_792_0).x, asuint(fxo_ssa_792_0).x, asuint(fxo_ssa_792_0).x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_800_0 = asuint((fxo_precise_800));
    precise float4 fxo_precise_808 = (asfloat(uint4(asuint(fxo_ssa_784_0).y, asuint(fxo_ssa_784_0).y, asuint(fxo_ssa_784_0).y, asuint(fxo_ssa_800_0).x)) * float4(asfloat(0u), asfloat(0u), asfloat(1056964608u), asfloat(1051260355u)));
    uint4 fxo_ssa_808_0 = asuint((fxo_precise_808));
    precise float4 fxo_precise_818 = saturate(((asfloat(1092616192u)).xxxx * v3[0].yyyy));
    uint4 fxo_ssa_818_0 = asuint((fxo_precise_818));
    precise float4 fxo_precise_826 = mad(asfloat(uint4(asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x)), (asfloat(3221225472u)).xxxx, (asfloat(1077936128u)).xxxx);
    uint4 fxo_ssa_826_0 = asuint((fxo_precise_826));
    uint4 fxo_expr_113 = asuint(fxo_ssa_818_0);
    uint4 fxo_expr_114 = uint4(fxo_expr_113.x, fxo_expr_113.x, fxo_expr_113.x, fxo_expr_113.x);
    precise float4 fxo_precise_835 = (asfloat(fxo_expr_114) * asfloat(fxo_expr_114));
    uint4 fxo_ssa_835_0 = asuint((fxo_precise_835));
    precise float4 fxo_precise_842 = (asfloat(uint4(asuint(fxo_ssa_835_0).x, asuint(fxo_ssa_835_0).x, asuint(fxo_ssa_835_0).x, asuint(fxo_ssa_835_0).x)) * asfloat(uint4(asuint(fxo_ssa_826_0).y, asuint(fxo_ssa_826_0).y, asuint(fxo_ssa_826_0).y, asuint(fxo_ssa_826_0).y)));
    uint4 fxo_ssa_842_0 = asuint((fxo_precise_842));
    precise float4 fxo_precise_849 = saturate(((asfloat(1092616192u)).xxxx * v3[1].yyyy));
    uint4 fxo_ssa_849_0 = asuint((fxo_precise_849));
    precise float4 fxo_precise_857 = mad(asfloat(uint4(asuint(fxo_ssa_849_0).y, asuint(fxo_ssa_849_0).y, asuint(fxo_ssa_849_0).y, asuint(fxo_ssa_849_0).y)), (asfloat(3221225472u)).xxxx, (asfloat(1077936128u)).xxxx);
    uint4 fxo_ssa_857_0 = asuint((fxo_precise_857));
    precise float4 fxo_precise_866 = saturate(((asfloat(1092616192u)).xxxx * v3[2].yyyy));
    uint4 fxo_ssa_866_0 = asuint((fxo_precise_866));
    precise float4 fxo_precise_874 = mad(asfloat(uint4(asuint(fxo_ssa_866_0).w, asuint(fxo_ssa_866_0).w, asuint(fxo_ssa_866_0).w, asuint(fxo_ssa_866_0).w)), (asfloat(3221225472u)).xxxx, (asfloat(1077936128u)).xxxx);
    uint4 fxo_ssa_874_0 = asuint((fxo_precise_874));
    uint4 fxo_expr_115 = asuint(fxo_ssa_849_0);
    uint4 fxo_expr_116 = uint4(fxo_expr_115.y, fxo_expr_115.y, fxo_expr_115.y, asuint(fxo_ssa_866_0).w);
    precise float4 fxo_precise_883 = (asfloat(fxo_expr_116) * asfloat(fxo_expr_116));
    uint4 fxo_ssa_883_0 = asuint((fxo_precise_883));
    precise float4 fxo_precise_890 = (asfloat(uint4(asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w)) * asfloat(uint4(asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x)));
    uint4 fxo_ssa_890_0 = asuint((fxo_precise_890));
    precise float4 fxo_precise_897 = mad(asfloat(uint4(asuint(fxo_ssa_857_0).z, asuint(fxo_ssa_857_0).z, asuint(fxo_ssa_857_0).z, asuint(fxo_ssa_857_0).z)), asfloat(uint4(asuint(fxo_ssa_883_0).y, asuint(fxo_ssa_883_0).y, asuint(fxo_ssa_883_0).y, asuint(fxo_ssa_883_0).y)), asfloat(uint4(asuint(fxo_ssa_890_0).y, asuint(fxo_ssa_890_0).y, asuint(fxo_ssa_890_0).y, asuint(fxo_ssa_890_0).y)));
    uint4 fxo_ssa_897_0 = asuint((fxo_precise_897));
    precise float4 fxo_precise_906 = mad(asfloat(uint4(asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x)), asfloat(uint4(asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w)), asfloat(uint4(asuint(fxo_ssa_842_0).x, asuint(fxo_ssa_842_0).x, asuint(fxo_ssa_842_0).x, asuint(fxo_ssa_842_0).x)));
    uint4 fxo_ssa_906_0 = asuint((fxo_precise_906));
    precise float4 fxo_precise_915 = (asfloat(uint4(asuint(fxo_ssa_897_0).y, asuint(fxo_ssa_897_0).y, asuint(fxo_ssa_906_0).z, asuint(fxo_ssa_897_0).y)) * float4(asfloat(0u), asfloat(1056964608u), asfloat(1056964608u), asfloat(0u)));
    uint4 fxo_ssa_915_0 = asuint((fxo_precise_915));
    precise float4 fxo_precise_925 = mad(asfloat(uint4(asuint(fxo_ssa_857_0).z, asuint(fxo_ssa_857_0).z, asuint(fxo_ssa_857_0).z, asuint(fxo_ssa_857_0).z)), asfloat(uint4(asuint(fxo_ssa_883_0).y, asuint(fxo_ssa_883_0).y, asuint(fxo_ssa_883_0).y, asuint(fxo_ssa_883_0).y)), asfloat(uint4(asuint(fxo_ssa_842_0).x, asuint(fxo_ssa_842_0).x, asuint(fxo_ssa_842_0).x, asuint(fxo_ssa_842_0).x)));
    uint4 fxo_ssa_925_0 = asuint((fxo_precise_925));
    precise float4 fxo_precise_934 = (asfloat(uint4(asuint(fxo_ssa_925_0).x, asuint(fxo_ssa_925_0).x, asuint(fxo_ssa_925_0).x, asuint(fxo_ssa_925_0).x)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_934_0 = asuint((fxo_precise_934));
    precise float4 fxo_precise_941 = mad(asfloat(uint4(asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x, asuint(fxo_ssa_874_0).x)), asfloat(uint4(asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w, asuint(fxo_ssa_883_0).w)), asfloat(uint4(asuint(fxo_ssa_925_0).x, asuint(fxo_ssa_925_0).x, asuint(fxo_ssa_925_0).x, asuint(fxo_ssa_925_0).x)));
    uint4 fxo_ssa_941_0 = asuint((fxo_precise_941));
    precise float4 fxo_precise_950 = (asfloat(uint4(asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).x)) * (asfloat(1051372203u)).xxxx);
    uint4 fxo_ssa_950_0 = asuint((fxo_precise_950));
    precise float4 fxo_precise_957 = (v3[2].xxxx + v3[1].xxxx);
    uint4 fxo_ssa_957_0 = asuint((fxo_precise_957));
    precise float4 fxo_precise_966 = (asfloat(uint4(asuint(fxo_ssa_957_0).z, asuint(fxo_ssa_957_0).z, asuint(fxo_ssa_957_0).z, asuint(fxo_ssa_957_0).z)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_966_0 = asuint((fxo_precise_966));
    precise float4 fxo_precise_973 = (v3[0].xxxx + v3[2].xxxx);
    uint4 fxo_ssa_973_0 = asuint((fxo_precise_973));
    precise float4 fxo_precise_982 = (asfloat(uint4(asuint(fxo_ssa_973_0).z, asuint(fxo_ssa_973_0).z, asuint(fxo_ssa_973_0).z, asuint(fxo_ssa_973_0).z)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_982_0 = asuint((fxo_precise_982));
    precise float4 fxo_precise_989 = (v3[1].xxxx + v3[0].xxxx);
    uint4 fxo_ssa_989_0 = asuint((fxo_precise_989));
    precise float4 fxo_precise_998 = (asfloat(uint4(asuint(fxo_ssa_989_0).z, asuint(fxo_ssa_989_0).z, asuint(fxo_ssa_989_0).z, asuint(fxo_ssa_989_0).z)) * (asfloat(1056964608u)).xxxx);
    uint4 fxo_ssa_998_0 = asuint((fxo_precise_998));
    precise float4 fxo_precise_1005 = (asfloat(uint4(asuint(fxo_ssa_989_0).z, asuint(fxo_ssa_989_0).z, asuint(fxo_ssa_989_0).z, asuint(fxo_ssa_989_0).z)) + v3[2].xxxx);
    uint4 fxo_ssa_1005_0 = asuint((fxo_precise_1005));
    precise float4 fxo_precise_1013 = (asfloat(uint4(asuint(fxo_ssa_1005_0).z, asuint(fxo_ssa_1005_0).z, asuint(fxo_ssa_1005_0).z, asuint(fxo_ssa_1005_0).z)) * (asfloat(1051372203u)).xxxx);
    uint4 fxo_ssa_1013_0 = asuint((fxo_precise_1013));
    uint4 fxo_ssa_1020_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_ssa_966_0).x, asuint(fxo_ssa_982_0).y, asuint(fxo_ssa_998_0).z, asuint(fxo_ssa_1013_0).w))) < float4(asfloat(981668463u), asfloat(981668463u), asfloat(981668463u), asfloat(981668463u)))) ? 0xffffffffu : 0u)));
    precise float4 fxo_precise_1041 = mad(asfloat((fxo_ssa_1020_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xxxx), (-asfloat(uint4(asuint(fxo_ssa_915_0).y, asuint(fxo_ssa_915_0).y, asuint(fxo_ssa_915_0).y, asuint(fxo_ssa_915_0).y))), asfloat(uint4(asuint(fxo_ssa_915_0).y, asuint(fxo_ssa_915_0).y, asuint(fxo_ssa_915_0).y, asuint(fxo_ssa_915_0).y)));
    uint4 fxo_ssa_1041_0 = asuint((fxo_precise_1041));
    precise float4 fxo_precise_1051 = mad(asfloat((fxo_ssa_1020_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).yyyy), (-asfloat(uint4(asuint(fxo_ssa_915_0).z, asuint(fxo_ssa_915_0).z, asuint(fxo_ssa_915_0).z, asuint(fxo_ssa_915_0).z))), asfloat(uint4(asuint(fxo_ssa_915_0).z, asuint(fxo_ssa_915_0).z, asuint(fxo_ssa_915_0).z, asuint(fxo_ssa_915_0).z)));
    uint4 fxo_ssa_1051_0 = asuint((fxo_precise_1051));
    precise float4 fxo_precise_1061 = mad(asfloat((fxo_ssa_1020_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).zzzz), (-asfloat(uint4(asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).y))), asfloat(uint4(asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).y)));
    uint4 fxo_ssa_1061_0 = asuint((fxo_precise_1061));
    precise float4 fxo_precise_1071 = mad(asfloat((fxo_ssa_1020_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).wwww), (-asfloat(uint4(asuint(fxo_ssa_950_0).x, asuint(fxo_ssa_950_0).x, asuint(fxo_ssa_950_0).x, asuint(fxo_ssa_950_0).x))), asfloat(uint4(asuint(fxo_ssa_950_0).x, asuint(fxo_ssa_950_0).x, asuint(fxo_ssa_950_0).x, asuint(fxo_ssa_950_0).x)));
    uint4 fxo_ssa_1071_0 = asuint((fxo_precise_1071));
    precise float4 fxo_precise_1081 = saturate((asfloat(uint4(asuint(fxo_ssa_966_0).x, asuint(fxo_ssa_982_0).y, asuint(fxo_ssa_998_0).z, asuint(fxo_ssa_1013_0).w)) + asfloat(uint4(asuint(fxo_ssa_1041_0).x, asuint(fxo_ssa_1051_0).y, asuint(fxo_ssa_1061_0).z, asuint(fxo_ssa_1071_0).w))));
    precise float4 fxo_precise_1088 = (fxo_precise_1081 * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_1096_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_744_0).x, asuint(fxo_ssa_768_0).y, asuint(fxo_ssa_808_0).z, asuint(fxo_ssa_808_0).w)), fxo_precise_1088)));
    precise float4 fxo_precise_1103 = (asfloat(uint4(asuint(fxo_ssa_966_0).x, asuint(fxo_ssa_982_0).y, asuint(fxo_ssa_998_0).z, asuint(fxo_ssa_1013_0).w)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
    uint4 fxo_ssa_1111_0 = asuint((min(asfloat(uint4(asuint(fxo_ssa_744_0).x, asuint(fxo_ssa_768_0).y, asuint(fxo_ssa_808_0).z, asuint(fxo_ssa_808_0).w)), fxo_precise_1103)));
    uint4 fxo_ssa_1118_0 = asuint((asuint(float4(asfloat((g_enableLocalAdaptiveDetalization) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(fxo_ssa_1096_0) : asfloat(fxo_ssa_1111_0)));
    uint4 fxo_ssa_1128_0 = asuint((max(asfloat(fxo_ssa_1118_0), float4(asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u)))));
    uint4 fxo_ssa_1138_0 = asuint((min(asfloat(fxo_ssa_1128_0), float4(asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u), asfloat(1107558400u)))));
    r0.xyzw = fxo_ssa_1138_0.xyzw;
    r1.xyzw = fxo_ssa_1096_0.xyzw;
    r2.xyzw = asuint(fxo_precise_1103).xyzw;
    r3.x = asuint(fxo_ssa_966_0).x;
    r3.y = asuint(fxo_ssa_982_0).y;
    r3.z = asuint(fxo_ssa_998_0).z;
    r3.w = asuint(fxo_ssa_1013_0).w;
    r4.xyzw = (fxo_ssa_1020_0 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xyzw;
    r5.x = asuint(fxo_ssa_1041_0).x;
    r5.y = asuint(fxo_ssa_1051_0).y;
    r5.z = asuint(fxo_ssa_1061_0).z;
    r5.w = asuint(fxo_ssa_1071_0).w;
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
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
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

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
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
    float product1 = value4.y * (value3.y * (value4.x * value3.x));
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
    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum2 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value6 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value7 = max(sum1 - value6.xy, 0.0);
    float2 value8 = max(value6.zw - sum1, 0.0);
    float product2 = value8.y * (value7.y * (value8.x * value7.x));
    output.sv_position0 = float4(transformed.xy, product2 * product2 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord1 = float2(sum2.x, 1.0 - sum2.y);
    output.texcoord2 = float4(sum1.x, cascadeHM0X, sum1.y, 0.0);
    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0)
};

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
    float value32, value43, value33, value30, value45, value42, value31, value44;
    int value37, value38, value34, value35, value36, value39, value40, value41;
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
        float value13 = floor(sum3 * 0.0625);
        float value14 = floor(sum4 * 0.0625);
        float value15 = floor(sum5 * 0.0625);
        float value16 = floor(sum6 * 0.0625);
        float value17 = frac(product2);
        float value18 = frac(product3);
        float sum7 = 1.0 - value18;
        float sum8 = 1.0 - value17;
        float product6 = sum7 * sum8;
        float product7 = value17 * sum7;
        float product8 = value18 * sum8;
        float product9 = value18 * value17;
        value32 = (1.0 - value11 * 0.003921569) * product8;
        value37 = int(sum6 - value16 * 16.0);
        value38 = int(value13);
        value43 = value10 * 0.003921569 * product7;
        value33 = (1.0 - value12 * 0.003921569) * product9;
        value30 = (1.0 - value9 * 0.003921569) * product6;
        value45 = value12 * 0.003921569 * product9;
        value42 = value9 * 0.003921569 * product6;
        value34 = int(sum3 - value13 * 16.0);
        value35 = int(sum4 - value14 * 16.0);
        value36 = int(sum5 - value15 * 16.0);
        value31 = (1.0 - value10 * 0.003921569) * product7;
        value39 = int(value14);
        value40 = int(value15);
        value41 = int(value16);
        value44 = value11 * 0.003921569 * product8;
    }
    else
    {
        float product10 = ratio.x * g_cascadeTMSize.x;
        float product11 = sum1 * g_cascadeTMSize.y;
        float2 ratio2 = 1.0 / g_cascadeTMSize.xy;
        float value19 = floor(product10);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio2.x * (value19 + 0.5), ratio2.y * (floor(product11) + 0.5)), 0.0, 0.0));
        float2 product12 = ratio2.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product13 = ratio2.y * (floor(sum1 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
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
    int value46 = value34 / 2;
    int value47 = value34 % 2 << 1;
    float dotProduct = dot(g_outlandTileLayout.tileOffset[value46].xz, fxo_table1_0[value47]);
    float product18 = (g_outlandTileLayout.borderSize.z * frac(sum.x / g_cascadeDesc[value6].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product19 = (g_outlandTileLayout.borderSize.w
        * frac((value5.w - input.texcoord0.z) / g_cascadeDesc[value6].tileScale.y) + g_outlandTileLayout.borderSize.y)
        * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct, product19
        + dot(g_outlandTileLayout.tileOffset[value46].yw, fxo_table1_0[value47 + 1 - 1])));
    float product20 = max(outlandTileAtlasSample.w, 0.003921569) * value42;
    int value48 = value35 / 2;
    int value49 = value35 % 2 << 1;
    float dotProduct1 = dot(g_outlandTileLayout.tileOffset[value48].xz, fxo_table1_0[value49]);
    float4 outlandTileAtlasSample1 = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct1, product19
        + dot(g_outlandTileLayout.tileOffset[value48].yw, fxo_table1_0[value49 + 1 - 1])));
    float product21 = max(outlandTileAtlasSample1.w, 0.003921569) * value43;
    int value50 = value36 / 2;
    int value51 = value36 % 2 << 1;
    float dotProduct2 = dot(g_outlandTileLayout.tileOffset[value50].xz, fxo_table1_0[value51]);
    float4 outlandTileAtlasSample2 = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct2, product19
        + dot(g_outlandTileLayout.tileOffset[value50].yw, fxo_table1_0[value51 + 1 - 1])));
    float product22 = max(outlandTileAtlasSample2.w, 0.003921569) * value44;
    int value52 = value37 / 2;
    int value53 = value37 % 2 << 1;
    float dotProduct3 = dot(g_outlandTileLayout.tileOffset[value52].xz, fxo_table1_0[value53]);
    float4 outlandTileAtlasSample3 = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct3, product19
        + dot(g_outlandTileLayout.tileOffset[value52].yw, fxo_table1_0[value53 + 1 - 1])));
    float product23 = max(outlandTileAtlasSample3.w, 0.003921569) * value45;
    int value54 = value38 / 2;
    int value55 = value38 % 2 << 1;
    float dotProduct4 = dot(g_outlandTileLayout.tileOffset[value54].xz, fxo_table1_0[value55]);
    float4 outlandTileAtlasSample4 = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct4, product19
        + dot(g_outlandTileLayout.tileOffset[value54].yw, fxo_table1_0[value55 + 1 - 1])));
    float product24 = max(outlandTileAtlasSample4.w, 0.003921569) * value30;
    int value56 = value39 / 2;
    int value57 = value39 % 2 << 1;
    float dotProduct5 = dot(g_outlandTileLayout.tileOffset[value56].xz, fxo_table1_0[value57]);
    float4 outlandTileAtlasSample5 = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct5, product19
        + dot(g_outlandTileLayout.tileOffset[value56].yw, fxo_table1_0[value57 + 1 - 1])));
    float product25 = max(outlandTileAtlasSample5.w, 0.003921569) * value31;
    int value58 = value40 / 2;
    int value59 = value40 % 2 << 1;
    float dotProduct6 = dot(g_outlandTileLayout.tileOffset[value58].xz, fxo_table1_0[value59]);
    float4 outlandTileAtlasSample6 = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct6, product19
        + dot(g_outlandTileLayout.tileOffset[value58].yw, fxo_table1_0[value59 + 1 - 1])));
    float product26 = max(outlandTileAtlasSample6.w, 0.003921569) * value32;
    int value60 = value41 / 2;
    int value61 = value41 % 2 << 1;
    float dotProduct7 = dot(g_outlandTileLayout.tileOffset[value60].xz, fxo_table1_0[value61]);
    float4 outlandTileAtlasSample7 = tex2D(g_outlandTileAtlasSampler,
        float2(product18 + dotProduct7, product19
        + dot(g_outlandTileLayout.tileOffset[value60].yw, fxo_table1_0[value61 + 1 - 1])));
    float product27 = max(outlandTileAtlasSample7.w, 0.003921569) * value33;
    float sum15 = dot(float4(product20, product21, product22, product23), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product24, product25, product26, product27), float4(1.0, 1.0, 1.0, 1.0));
    float ratio3 = product20 / sum15;
    float3 sum16 = outlandTileAtlasSample3.xyz * (product23 / sum15)
        + (outlandTileAtlasSample2.xyz * (product22 / sum15)
        + (outlandTileAtlasSample.xyz * ratio3 + product21 / sum15 * outlandTileAtlasSample1.xyz));
    float ratio4 = product24 / sum15;
    float ratio5 = product25 / sum15;
    float ratio6 = product26 / sum15;
    float2 sum17 = sum2 * 0.5 + 0.5;
    output.sv_target0 = float4(0.23137255, 0.09803922, 0.0, 0.06666667);
    output.sv_target1 = float4(sum17.y, value7 * 0.5 + 0.5, sum17.x, 0.0);
    output.sv_target2 = float4(outlandTileAtlasSample7.xyz * (product27 / sum15)
        + (outlandTileAtlasSample6.xyz * ratio6
        + (outlandTileAtlasSample5.xyz * ratio5 + (outlandTileAtlasSample4.xyz * ratio4 + sum16))), cascadeNM0X - 1.0
        + 1.0);
    output.sv_target4 = 0.0;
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
    float product3 = (g_cascadesCount != 0 ? 1.0 : 0.0) * (1.0 - min(min(value7.y, value7.x) / product2, 1.0));
    if (value6 + 1 < g_cascadesCount && 0.0 < product3)
    {
        float2 ratio2 = sum2 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
        cascadeHM0X = lerp(cascadeHM0X,
            tex2Dlod(cascadeHM1Sampler, float4(float2(ratio2.x, 1.0 - ratio2.y), 0.0, 0.0)).x, product3);
    }
    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum4 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value8 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value9 = max(sum1 - value8.xy, 0.0);
    float2 value10 = max(value8.zw - sum1, 0.0);
    float product4 = value10.y * (value9.y * (value10.x * value9.x));
    output.sv_position0 = float4(transformed.xy, product4 * product4 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord1 = float2(sum4.x, 1.0 - sum4.y);
    output.texcoord2 = float4(sum1.x, cascadeHM0X, sum1.y, 0.0);
    return output;
}

static const float2 fxo_table3_0[4] = {
    float2(1.0, 0.0), float2(0.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0)
};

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
    int value10 = int(sum5 - value6 * 16.0);
    int value11 = int(sum6 - value7 * 16.0);
    int value12 = int(sum7 - value8 * 16.0);
    int value13 = int(sum8 - value9 * 16.0);
    int value14 = int(value6);
    int value15 = int(value7);
    int value16 = int(value8);
    int value17 = int(value9);
    float value18 = frac(product);
    float value19 = frac(product1);
    float sum9 = 1.0 - value19;
    float sum10 = 1.0 - value18;
    float product4 = sum9 * sum10;
    float product5 = value18 * sum9;
    float product6 = value19 * sum10;
    float product7 = value19 * value18;
    int value20 = value10 / 2;
    int value21 = value11 / 2;
    int value22 = value12 / 2;
    int value23 = value13 / 2;
    int value24 = value10 % 2 << 1;
    int value25 = value11 % 2 << 1;
    int value26 = value12 % 2 << 1;
    int value27 = value13 % 2 << 1;
    float dotProduct = dot(g_outlandTileLayout.tileOffset[value20].xz, fxo_table3_0[value24]);
    int value28 = value25 + 1;
    int value29 = value26 + 1;
    int value30 = value27 + 1;
    float product8 = (g_outlandTileLayout.borderSize.z * frac(sum.x / g_cascadeDesc[0].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product9 = (g_outlandTileLayout.borderSize.w * frac(sum1.y / g_cascadeDesc[0].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dotProduct, product9
        + dot(g_outlandTileLayout.tileOffset[value20].yw, fxo_table3_0[value24 + 1 - 1])));
    float product10 = max(outlandTileAtlasSample.w, 0.003921569) * (value2 * 0.003921569 * product4);
    float4 outlandTileAtlasSample1 = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dot(g_outlandTileLayout.tileOffset[value21].xz, fxo_table3_0[value25]), product9
        + dot(g_outlandTileLayout.tileOffset[value21].yw, fxo_table3_0[value28 - 1])));
    float product11 = max(outlandTileAtlasSample1.w, 0.003921569) * (value3 * 0.003921569 * product5);
    float4 outlandTileAtlasSample2 = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dot(g_outlandTileLayout.tileOffset[value22].xz, fxo_table3_0[value26]), product9
        + dot(g_outlandTileLayout.tileOffset[value22].yw, fxo_table3_0[value29 - 1])));
    float product12 = max(outlandTileAtlasSample2.w, 0.003921569) * (value4 * 0.003921569 * product6);
    float4 outlandTileAtlasSample3 = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dot(g_outlandTileLayout.tileOffset[value23].xz, fxo_table3_0[value27]), product9
        + dot(g_outlandTileLayout.tileOffset[value23].yw, fxo_table3_0[value30 - 1])));
    float product13 = max(outlandTileAtlasSample3.w, 0.003921569) * (value5 * 0.003921569 * product7);
    int value31 = value14 / 2;
    int value32 = value15 / 2;
    int value33 = value16 / 2;
    int value34 = value17 / 2;
    int value35 = value14 % 2 << 1;
    int value36 = value15 % 2 << 1;
    int value37 = value16 % 2 << 1;
    int value38 = value17 % 2 << 1;
    float dotProduct1 = dot(g_outlandTileLayout.tileOffset[value31].xz, fxo_table3_0[value35]);
    int value39 = value36 + 1;
    int value40 = value37 + 1;
    int value41 = value38 + 1;
    float4 outlandTileAtlasSample4 = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dotProduct1, product9
        + dot(g_outlandTileLayout.tileOffset[value31].yw, fxo_table3_0[value35 + 1 - 1])));
    float product14 = max(outlandTileAtlasSample4.w, 0.003921569) * ((1.0 - value2 * 0.003921569) * product4);
    float4 outlandTileAtlasSample5 = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dot(g_outlandTileLayout.tileOffset[value32].xz, fxo_table3_0[value36]), product9
        + dot(g_outlandTileLayout.tileOffset[value32].yw, fxo_table3_0[value39 - 1])));
    float product15 = max(outlandTileAtlasSample5.w, 0.003921569) * ((1.0 - value3 * 0.003921569) * product5);
    float4 outlandTileAtlasSample6 = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dot(g_outlandTileLayout.tileOffset[value33].xz, fxo_table3_0[value37]), product9
        + dot(g_outlandTileLayout.tileOffset[value33].yw, fxo_table3_0[value40 - 1])));
    float product16 = max(outlandTileAtlasSample6.w, 0.003921569) * ((1.0 - value4 * 0.003921569) * product6);
    float4 outlandTileAtlasSample7 = tex2D(g_outlandTileAtlasSampler,
        float2(product8 + dot(g_outlandTileLayout.tileOffset[value34].xz, fxo_table3_0[value38]), product9
        + dot(g_outlandTileLayout.tileOffset[value34].yw, fxo_table3_0[value41 - 1])));
    float product17 = max(outlandTileAtlasSample7.w, 0.003921569) * ((1.0 - value5 * 0.003921569) * product7);
    float sum11 = dot(float4(product10, product11, product12, product13), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product14, product15, product16, product17), float4(1.0, 1.0, 1.0, 1.0));
    float ratio2 = product10 / sum11;
    float3 sum12 = outlandTileAtlasSample3.xyz * (product13 / sum11)
        + (outlandTileAtlasSample2.xyz * (product12 / sum11)
        + (outlandTileAtlasSample.xyz * ratio2 + product11 / sum11 * outlandTileAtlasSample1.xyz));
    float ratio3 = product14 / sum11;
    float3 sum13 = outlandTileAtlasSample7.xyz * (product17 / sum11)
        + (outlandTileAtlasSample6.xyz * (product16 / sum11)
        + (outlandTileAtlasSample5.xyz * (product15 / sum11) + (outlandTileAtlasSample4.xyz * ratio3 + sum12)));
    float product18 = min(sum2.y, sum2.x) * 0.1;
    float2 value42 = min(max(sum, 0.0), max(sum1, 0.0));
    float product19 = (1.0 - min(min(value42.y, value42.x) / product18, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float2 sum14 = input.texcoord0.xz - g_cascadeDesc[1].bound.xy;
    float2 ratio4 = sum14 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
    float sum15 = 1.0 - ratio4.y;
    float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio4.x, sum15));
    float product20 = ratio4.x * g_cascadeTMSize.x;
    float product21 = sum15 * g_cascadeTMSize.y;
    float value43 = floor(product20);
    float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
        float4(float2(ratio1.x * (value43 + 0.5), ratio1.y * (floor(product21) + 0.5)), 0.0, 0.0));
    float2 product22 = ratio1.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
    float2 product23 = ratio1.y * (floor(sum15 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
    float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product22.x, product23.x), 0.0, 0.0));
    float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product22.y, product23.y), 0.0, 0.0));
    float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product22.x, product23.y), 0.0, 0.0));
    float value44 = floor(cascadeTM1Sample.x * 255.9961);
    float value45 = floor(cascadeTM1Sample1.x * 255.9961);
    float value46 = floor(cascadeTM1Sample2.x * 255.9961);
    float value47 = floor(cascadeTM1Sample3.x * 255.9961);
    float sum16 = cascadeTM1Sample.x * 65535.0 - value44 * 256.0;
    float sum17 = cascadeTM1Sample1.x * 65535.0 - value45 * 256.0;
    float sum18 = cascadeTM1Sample2.x * 65535.0 - value46 * 256.0;
    float sum19 = cascadeTM1Sample3.x * 65535.0 - value47 * 256.0;
    float value48 = floor(sum16 * 0.0625);
    float value49 = floor(sum17 * 0.0625);
    float value50 = floor(sum18 * 0.0625);
    float value51 = floor(sum19 * 0.0625);
    int value52 = int(sum16 - value48 * 16.0);
    int value53 = int(sum17 - value49 * 16.0);
    int value54 = int(sum18 - value50 * 16.0);
    int value55 = int(sum19 - value51 * 16.0);
    int value56 = int(value48);
    int value57 = int(value49);
    int value58 = int(value50);
    int value59 = int(value51);
    int value60 = value52 / 2;
    int value61 = value53 / 2;
    int value62 = value54 / 2;
    int value63 = value55 / 2;
    int value64 = value52 % 2 << 1;
    int value65 = value53 % 2 << 1;
    int value66 = value54 % 2 << 1;
    int value67 = value55 % 2 << 1;
    float dotProduct2 = dot(g_outlandTileLayout.tileOffset[value60].xz, fxo_table3_0[value64]);
    int value68 = value65 + 1;
    int value69 = value66 + 1;
    int value70 = value67 + 1;
    float product24 = (g_outlandTileLayout.borderSize.z * frac(sum14.x / g_cascadeDesc[1].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product25 = (g_outlandTileLayout.borderSize.w
        * frac((g_cascadeDesc[1].bound.w - input.texcoord0.z) / g_cascadeDesc[1].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample8 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dotProduct2, product25
        + dot(g_outlandTileLayout.tileOffset[value60].yw, fxo_table3_0[value64 + 1 - 1])));
    float4 outlandTileAtlasSample9 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dot(g_outlandTileLayout.tileOffset[value61].xz, fxo_table3_0[value65]), product25
        + dot(g_outlandTileLayout.tileOffset[value61].yw, fxo_table3_0[value68 - 1])));
    float4 outlandTileAtlasSample10 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dot(g_outlandTileLayout.tileOffset[value62].xz, fxo_table3_0[value66]), product25
        + dot(g_outlandTileLayout.tileOffset[value62].yw, fxo_table3_0[value69 - 1])));
    float4 outlandTileAtlasSample11 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dot(g_outlandTileLayout.tileOffset[value63].xz, fxo_table3_0[value67]), product25
        + dot(g_outlandTileLayout.tileOffset[value63].yw, fxo_table3_0[value70 - 1])));
    int value71 = value56 / 2;
    int value72 = value57 / 2;
    int value73 = value58 / 2;
    int value74 = value59 / 2;
    int value75 = value56 % 2 << 1;
    int value76 = value57 % 2 << 1;
    int value77 = value58 % 2 << 1;
    int value78 = value59 % 2 << 1;
    float dotProduct3 = dot(g_outlandTileLayout.tileOffset[value71].xz, fxo_table3_0[value75]);
    int value79 = value76 + 1;
    int value80 = value77 + 1;
    int value81 = value78 + 1;
    float4 outlandTileAtlasSample12 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dotProduct3, product25
        + dot(g_outlandTileLayout.tileOffset[value71].yw, fxo_table3_0[value75 + 1 - 1])));
    float4 outlandTileAtlasSample13 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dot(g_outlandTileLayout.tileOffset[value72].xz, fxo_table3_0[value76]), product25
        + dot(g_outlandTileLayout.tileOffset[value72].yw, fxo_table3_0[value79 - 1])));
    float4 outlandTileAtlasSample14 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dot(g_outlandTileLayout.tileOffset[value73].xz, fxo_table3_0[value77]), product25
        + dot(g_outlandTileLayout.tileOffset[value73].yw, fxo_table3_0[value80 - 1])));
    float4 outlandTileAtlasSample15 = tex2D(g_outlandTileAtlasSampler,
        float2(product24 + dot(g_outlandTileLayout.tileOffset[value74].xz, fxo_table3_0[value78]), product25
        + dot(g_outlandTileLayout.tileOffset[value74].yw, fxo_table3_0[value81 - 1])));
    float cascadeNM0X;
    float3 value84;
    if (1 < g_cascadesCount && 0.0 < product19)
    {
        float2 sum20 = cascadeNM1Sample.yw * 2.0 - 1.0;
        float value82 = frac(product20);
        float value83 = frac(product21);
        float sum21 = 1.0 - value83;
        float sum22 = 1.0 - value82;
        float product26 = sum21 * sum22;
        float product27 = sum21 * value82;
        float product28 = sum22 * value83;
        float product29 = value83 * value82;
        float product30 = value44 * 0.003921569 * product26 * max(outlandTileAtlasSample8.w, 0.003921569);
        float product31 = max(outlandTileAtlasSample9.w, 0.003921569) * (value45 * 0.003921569 * product27);
        float product32 = max(outlandTileAtlasSample10.w, 0.003921569) * (value46 * 0.003921569 * product28);
        float product33 = max(outlandTileAtlasSample11.w, 0.003921569) * (value47 * 0.003921569 * product29);
        float product34 = max(outlandTileAtlasSample12.w, 0.003921569) * ((1.0 - value44 * 0.003921569) * product26);
        float product35 = max(outlandTileAtlasSample13.w, 0.003921569) * ((1.0 - value45 * 0.003921569) * product27);
        float product36 = max(outlandTileAtlasSample14.w, 0.003921569) * ((1.0 - value46 * 0.003921569) * product28);
        float product37 = max(outlandTileAtlasSample15.w, 0.003921569) * ((1.0 - value47 * 0.003921569) * product29);
        float sum23 = dot(float4(product34, product35, product36, product37), float4(1.0, 1.0, 1.0, 1.0))
            + dot(float4(product30, product31, product32, product33), float4(1.0, 1.0, 1.0, 1.0));
        float ratio5 = product30 / sum23;
        float3 sum24 = outlandTileAtlasSample11.xyz * (product33 / sum23)
            + (outlandTileAtlasSample10.xyz * (product32 / sum23)
            + (outlandTileAtlasSample8.xyz * ratio5 + outlandTileAtlasSample9.xyz * (product31 / sum23)));
        float ratio6 = product34 / sum23;
        float ratio7 = product35 / sum23;
        cascadeNM0X = lerp(cascadeNM0Sample.x, cascadeNM1Sample.x, product19);
        sum13 = lerp(sum13, outlandTileAtlasSample15.xyz * (product37 / sum23)
            + (outlandTileAtlasSample14.xyz * (product36 / sum23)
            + (outlandTileAtlasSample13.xyz * ratio7 + (outlandTileAtlasSample12.xyz * ratio6 + sum24))), product19);
        value84 = normalize(float3(lerp(sum4.yx, sum20.yx, product19),
            lerp(value, sqrt(1.0 - min(dot(sum20.yx, sum20.yx), 1.0)), product19)));
    }
    else
    {
        cascadeNM0X = cascadeNM0Sample.x;
        value84 = float3(sum4.yx, value);
    }
    output.sv_target0 = float4(0.23137255, 0.09803922, 0.0, 0.06666667);
    output.sv_target1 = float4(value84.xzy * 0.5 + 0.5, 0.0);
    output.sv_target2 = float4(sum13, cascadeNM0X - 1.0 + 1.0);
    output.sv_target4 = 0.0;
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
    float product = (value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product1 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum4 = value1 + 1.0;
    float sum5 = (value2 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product, (sum5 - 0.5) * g_atlasDescHM.tex.x, sum3.x),
        lerp(product1, (sum4 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum3.y)), 0.0,
        0.0));
    float4 sum6 = g_terrainBorder.offset - sum1.xyxy * g_terrainBorder.scale;
    float2 value3 = min(sum6.yw, sum6.xz);
    float sum7 = 1.0 - saturate(min(value3.y, value3.x));
    float value4 = sum7 * sum7 != 0.0 ? 1.0 : 0.0;
    float sum9 = atlasTilesHMSample.x - g_cameraTarget.y;
    float2 sum8 = sum1 - g_cameraTarget.xz;
    float4 transformed = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_vtHeightMapFrustum0IndirectionTexMat);
    float2 sum10 = transformed.xy - floor(transformed.xy);
    bool2 condition = transformed.zw == saturate(transformed.zw);
    float4 vtHeightMapFrustum0IndirectionTextureXyzw;
    if (condition.y && condition.x)
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = tex2Dlod(g_vtHeightMapIndirectionTexture0Sampler,
            float4(sum10, 0.0, 0.0));
    }
    else
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = 0.0;
    }
    float3 value5;
    if (vtHeightMapFrustum0IndirectionTextureXyzw.w != 0.0)
    {
        float factor = saturate(frac((g_vtParams.x + 65536.0 - vtHeightMapFrustum0IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);
        value5 = factor * (tex2Dlod(g_vtHeightMapAtlas0TextureSmlOrigSampler,
            float4(floor(abs(vtHeightMapFrustum0IndirectionTextureXyzw.w)) * g_vtHeightMapAtlas0Params.xy * sum10
            + vtHeightMapFrustum0IndirectionTextureXyzw.xy, 0.0, 0.0)).xyw - 0.5) + 0.5;
    }
    else
    {
        value5 = 0.5;
    }
    float3 sum11 = value5 * 2.0 - 1.0;
    float product2 = (1.0 - saturate(value4 + length(float3(sum8.x, sum9, sum8.y)) / g_vtDisplacementFadeParams.w))
        * (sum11.z * g_tessDisplaceDist);
    float sum13 = sqrt(1.0 - min(dot(sum11.xy, sum11.xy), 1.0)) * product2 + atlasTilesHMSample.x;
    float2 sum12 = sum11.xy * product2 + sum1;
    float4 transformed1 = mul(float4(float3(sum12.x, sum13, sum12.y), 1.0), g_jitteredViewProjMat);
    float2 sum14 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value6 = 0 < g_cascadesCount ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value7 = max(sum1 - value6.xy, 0.0);
    float2 value8 = max(value6.zw - sum1, 0.0);
    float product3 = value8.y * (value7.y * (value8.x * value7.x));
    output.sv_position0 = float4(transformed1.xy, product3 * product3 == 0.0 ? -10000.0 : transformed1.z,
        transformed1.w);
    output.texcoord0 = float3(sum1.x, atlasTilesHMSample.x, sum1.y);
    output.texcoord1 = float2(sum14.x, 1.0 - sum14.y);
    output.texcoord2 = float4(sum12.x, sum13, sum12.y, 0.0);
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    output.sv_target0.w = 0.06666667;
    output.sv_target4 = 0.0;
    float factor, value22, vtAtlas2TextureX, dotProduct4;
    float2 product4, product5, value10, blended, vtSlowCacheAtlas2TextureXy, vtSlowCacheAtlas2TextureXy1, sum10;
    float3 vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1, vtAtlas1TextureXyw;
    float4 vtSlowCacheAtlas1TextureXyzw, vtSlowCacheAtlas1TextureXyzw1, blended1, vtAtlas2TextureSample,
        vtAtlas1TextureSample;
    if (VtIsReady)
    {
        float sum2, value4, value3;
        float2 sum1, gradientX, gradientY, gradientY1, sum;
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
                float value2 = floor(sum2);
                vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture1Sampler, float4(sum, 0.0, value2));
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
                    float4(sum, 0.0, floor(sum2 - g_vtFrustum1Params.y)));
            }
            value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
            if (!VtUseSlowAndFastCaches)
            {
                value4 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            }
        }
        else
        {
            float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
            sum1 = transformed1 - floor(transformed1);
            float2 product1 = transformed1 * g_vtFrustum0Params.x;
            gradientX = ddx(product1);
            gradientY1 = ddy(product1);
            float dotProduct2 = dot(gradientY1, gradientY1);
            float dotProduct3 = dot(gradientX, gradientX);
            sum2 = max(log2(max(dotProduct2, dotProduct3)) * 0.5, 0.0);
            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct2, dotProduct3)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }
            float value1 = floor(sum2);
            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtIndirectionTexture0Sampler, float4(sum1, 0.0, value1));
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
        factor = saturate(frac((g_vtParams.x + 65536.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);
        float2 value;
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
            {
                gradientY = gradientX;
            }
            else if (VtColorPassFilter != 1)
            {
                gradientY1 = gradientY;
                value = gradientX;
            }
            if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
            {
                value = gradientY1;
            }
            else if (VtColorPassFilter == 1)
            {
                value22 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
            }
        }
        float product2;
        float2 value7, value9, product8, product11;
        if (VtColorPassFilter != 1)
        {
            product2 = value3 * 16.0;
            if (!VtUseSlowAndFastCaches)
            {
                float value5 = exp2(-product2);
                float2 product3 = value5 * g_vtAtlas0Params.xy;
                product4 = gradientX * product3;
                product5 = gradientY1 * product3;
                float2 product6 = value5 * g_vtAtlas1Params.xy;
                float2 product7 = value * product6;
                product8 = gradientY * product6;
                if (!VtSingleIndirectionTex)
                {
                    value7 = product7;
                }
                else
                {
                    value7 = product8;
                    product8 = product7;
                }
                float2 product9 = value5 * g_vtAtlas2Params.xy;
                float2 product10 = value * product9;
                product11 = gradientY * product9;
                if (!VtSingleIndirectionTex)
                {
                    value9 = product10;
                }
                else
                {
                    value9 = product11;
                    product11 = product10;
                }
            }
        }
        float2 value8, value11;
        if (!VtUseSlowAndFastCaches)
        {
            float value6;
            if (VtSingleIndirectionTex)
            {
                value6 = floor(abs(vtFrustum0IndirectionTextureSample.w));
            }
            else
            {
                value8 = value4 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value8 = value6 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value10 = value4 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value10 = value6 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value11 = value4 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value11 = value6 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            if (VtColorPassFilter != 1)
            {
                blended = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, value8, value9, product11).xy,
                    tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, value8, value9, product11).xy, factor);
                blended1 = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, value11, value7, product8),
                    tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, value11, value7, product8), factor);
            }
        }
        else if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value12 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value13 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13));
                vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13)).xyz;
                vtSlowCacheAtlas2TextureXy = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13)).xy;
            }
            else
            {
                float value14 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum3 = value14 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum4 = value14 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum5 = value14 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float value16;
                float2 product13, product14, product16, product17, product19, product20;
                if (VtColorPassFilter != 1)
                {
                    float value15 = exp2(-product2);
                    float2 product12 = value15 * g_vtAtlas0Params.xy;
                    product13 = gradientX * product12;
                    product14 = gradientY1 * product12;
                    float2 product15 = value15 * g_vtAtlas1Params.xy;
                    product16 = gradientX * product15;
                    product17 = gradientY1 * product15;
                    float2 product18 = value15 * g_vtAtlas2Params.xy;
                    product19 = gradientX * product18;
                    product20 = gradientY1 * product18;
                }
                else
                {
                    value16 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas1TextureXyzw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler,
                        float4(sum4, 0.0, value16));
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas1TextureXyzw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum4, product16,
                        product17), tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum4, product16, product17), factor);
                }
                else
                {
                    vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                        float4(sum3, 0.0, value16)).xyz;
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum3, product13,
                        product14).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum3, product13, product14).xyz,
                        factor);
                }
                else
                {
                    vtSlowCacheAtlas2TextureXy = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler,
                        float4(sum5, 0.0, value16)).xy;
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas2TextureXy = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum5, product19,
                        product20).xy, tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum5, product19, product20).xy,
                        factor);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
        {
            float value17 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float value18 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
            vtSlowCacheAtlas1TextureXyzw1 = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18));
            vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18)).xyz;
            vtSlowCacheAtlas2TextureXy1 = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18)).xy;
        }
        else
        {
            float value19 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float2 sum6 = value19 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum7 = value19 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum8 = value19 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float value21;
            float2 product22, product23, product25, product26, product28, product29;
            if (VtColorPassFilter != 1)
            {
                float value20 = exp2(-product2);
                float2 product21 = value20 * g_vtAtlas0Params.xy;
                product22 = gradientX * product21;
                product23 = gradientY * product21;
                float2 product24 = value20 * g_vtAtlas1Params.xy;
                product25 = gradientX * product24;
                product26 = gradientY * product24;
                float2 product27 = value20 * g_vtAtlas2Params.xy;
                product28 = gradientX * product27;
                product29 = gradientY * product27;
            }
            else
            {
                value21 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw1 = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(sum7, 0.0, value21));
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas1TextureXyzw1 = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum7, product25,
                    product26), tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum7, product25, product26), factor);
            }
            else
            {
                vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                    float4(sum6, 0.0, value21)).xyz;
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum6, product22,
                    product23).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum6, product22, product23).xyz,
                    factor);
            }
            else
            {
                vtSlowCacheAtlas2TextureXy1 = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(sum8, 0.0, value21)).xy;
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas2TextureXy1 = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum8, product28,
                    product29).xy, tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum8, product28, product29).xy, factor);
            }
        }
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureSample = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(value8, 0.0, value22));
                vtAtlas1TextureSample = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(value11, 0.0, value22));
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
        float2 sum9 = vtAtlas1TextureXyw.yz * 2.0 - 1.0;
        dotProduct4 = dot(float3(sum9.yx, 1.0), float3(-sum9.yx, 1.0));
        sum10 = sqrt(max(dotProduct4, 0.0001)) * sum9 * 2.0 + 0.0;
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
                output.sv_target2.xyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler, float4(value10, 0.0, value22)).xyz;
            }
            else
            {
                output.sv_target2.xyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, value10, product4,
                    product5).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, value10, product4, product5).xyz,
                    factor);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz1;
        }
    }
    else
    {
        output.sv_target2.xyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
        output.sv_target2.w = 1.0;
    }
    if (VtIsReady)
    {
        output.sv_target2.w = g_simplifiedDeferredParams.terrainBakedShadowFactor * (vtAtlas2TextureX - 1.0) + 1.0;
        output.sv_target1 = float4(normalize(float3(sum10.y, dotProduct4 * 2.0 - 1.0, sum10.x)) * 0.5 + 0.5, 1.0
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
    float4 transformed = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0), g_jitteredViewProjMat);
    float4 value3 = 0 < g_cascadesCount ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value4 = max(sum1 - value3.xy, 0.0);
    float2 value5 = max(value3.zw - sum1, 0.0);
    float product2 = value5.y * (value4.y * (value5.x * value4.x));
    float2 sum6 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    output.sv_position0 = float4(transformed.xy, product2 * product2 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, atlasTilesHMSample.x, sum1.y);
    output.texcoord1 = float2(sum6.x, 1.0 - sum6.y);
    output.texcoord2 = float4(sum1.x, atlasTilesHMSample.x, sum1.y, 0.0);
    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    output.sv_target0.w = 0.06666667;
    output.sv_target4 = 0.0;
    float factor, value22, vtAtlas2TextureX, dotProduct4;
    float2 product4, product5, value10, blended, vtSlowCacheAtlas2TextureXy, vtSlowCacheAtlas2TextureXy1, sum10;
    float3 vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1, vtAtlas1TextureXyw;
    float4 vtSlowCacheAtlas1TextureXyzw, vtSlowCacheAtlas1TextureXyzw1, blended1, vtAtlas2TextureSample,
        vtAtlas1TextureSample;
    if (VtIsReady)
    {
        float sum2, value4, value3;
        float2 sum1, gradientX, gradientY, gradientY1, sum;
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
                float value2 = floor(sum2);
                vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture1Sampler, float4(sum, 0.0, value2));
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
                    float4(sum, 0.0, floor(sum2 - g_vtFrustum1Params.y)));
            }
            value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
            if (!VtUseSlowAndFastCaches)
            {
                value4 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            }
        }
        else
        {
            float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
            sum1 = transformed1 - floor(transformed1);
            float2 product1 = transformed1 * g_vtFrustum0Params.x;
            gradientX = ddx(product1);
            gradientY1 = ddy(product1);
            float dotProduct2 = dot(gradientY1, gradientY1);
            float dotProduct3 = dot(gradientX, gradientX);
            sum2 = max(log2(max(dotProduct2, dotProduct3)) * 0.5, 0.0);
            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct2, dotProduct3)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }
            float value1 = floor(sum2);
            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtIndirectionTexture0Sampler, float4(sum1, 0.0, value1));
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
        factor = saturate(frac((g_vtParams.x + 65536.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);
        float2 value;
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
            {
                gradientY = gradientX;
            }
            else if (VtColorPassFilter != 1)
            {
                gradientY1 = gradientY;
                value = gradientX;
            }
            if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
            {
                value = gradientY1;
            }
            else if (VtColorPassFilter == 1)
            {
                value22 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
            }
        }
        float product2;
        float2 value7, value9, product8, product11;
        if (VtColorPassFilter != 1)
        {
            product2 = value3 * 16.0;
            if (!VtUseSlowAndFastCaches)
            {
                float value5 = exp2(-product2);
                float2 product3 = value5 * g_vtAtlas0Params.xy;
                product4 = gradientX * product3;
                product5 = gradientY1 * product3;
                float2 product6 = value5 * g_vtAtlas1Params.xy;
                float2 product7 = value * product6;
                product8 = gradientY * product6;
                if (!VtSingleIndirectionTex)
                {
                    value7 = product7;
                }
                else
                {
                    value7 = product8;
                    product8 = product7;
                }
                float2 product9 = value5 * g_vtAtlas2Params.xy;
                float2 product10 = value * product9;
                product11 = gradientY * product9;
                if (!VtSingleIndirectionTex)
                {
                    value9 = product10;
                }
                else
                {
                    value9 = product11;
                    product11 = product10;
                }
            }
        }
        float2 value8, value11;
        if (!VtUseSlowAndFastCaches)
        {
            float value6;
            if (VtSingleIndirectionTex)
            {
                value6 = floor(abs(vtFrustum0IndirectionTextureSample.w));
            }
            else
            {
                value8 = value4 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value8 = value6 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value10 = value4 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value10 = value6 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value11 = value4 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value11 = value6 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            if (VtColorPassFilter != 1)
            {
                blended = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, value8, value9, product11).xy,
                    tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, value8, value9, product11).xy, factor);
                blended1 = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, value11, value7, product8),
                    tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, value11, value7, product8), factor);
            }
        }
        else if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value12 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value13 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13));
                vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13)).xyz;
                vtSlowCacheAtlas2TextureXy = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13)).xy;
            }
            else
            {
                float value14 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum3 = value14 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum4 = value14 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum5 = value14 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float value16;
                float2 product13, product14, product16, product17, product19, product20;
                if (VtColorPassFilter != 1)
                {
                    float value15 = exp2(-product2);
                    float2 product12 = value15 * g_vtAtlas0Params.xy;
                    product13 = gradientX * product12;
                    product14 = gradientY1 * product12;
                    float2 product15 = value15 * g_vtAtlas1Params.xy;
                    product16 = gradientX * product15;
                    product17 = gradientY1 * product15;
                    float2 product18 = value15 * g_vtAtlas2Params.xy;
                    product19 = gradientX * product18;
                    product20 = gradientY1 * product18;
                }
                else
                {
                    value16 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas1TextureXyzw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler,
                        float4(sum4, 0.0, value16));
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas1TextureXyzw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum4, product16,
                        product17), tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum4, product16, product17), factor);
                }
                else
                {
                    vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                        float4(sum3, 0.0, value16)).xyz;
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum3, product13,
                        product14).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum3, product13, product14).xyz,
                        factor);
                }
                else
                {
                    vtSlowCacheAtlas2TextureXy = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler,
                        float4(sum5, 0.0, value16)).xy;
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas2TextureXy = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum5, product19,
                        product20).xy, tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum5, product19, product20).xy,
                        factor);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
        {
            float value17 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float value18 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
            vtSlowCacheAtlas1TextureXyzw1 = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18));
            vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18)).xyz;
            vtSlowCacheAtlas2TextureXy1 = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18)).xy;
        }
        else
        {
            float value19 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float2 sum6 = value19 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum7 = value19 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum8 = value19 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float value21;
            float2 product22, product23, product25, product26, product28, product29;
            if (VtColorPassFilter != 1)
            {
                float value20 = exp2(-product2);
                float2 product21 = value20 * g_vtAtlas0Params.xy;
                product22 = gradientX * product21;
                product23 = gradientY * product21;
                float2 product24 = value20 * g_vtAtlas1Params.xy;
                product25 = gradientX * product24;
                product26 = gradientY * product24;
                float2 product27 = value20 * g_vtAtlas2Params.xy;
                product28 = gradientX * product27;
                product29 = gradientY * product27;
            }
            else
            {
                value21 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw1 = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(sum7, 0.0, value21));
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas1TextureXyzw1 = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum7, product25,
                    product26), tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum7, product25, product26), factor);
            }
            else
            {
                vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                    float4(sum6, 0.0, value21)).xyz;
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum6, product22,
                    product23).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum6, product22, product23).xyz,
                    factor);
            }
            else
            {
                vtSlowCacheAtlas2TextureXy1 = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(sum8, 0.0, value21)).xy;
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas2TextureXy1 = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum8, product28,
                    product29).xy, tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum8, product28, product29).xy, factor);
            }
        }
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureSample = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(value8, 0.0, value22));
                vtAtlas1TextureSample = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(value11, 0.0, value22));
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
        float2 sum9 = vtAtlas1TextureXyw.yz * 2.0 - 1.0;
        dotProduct4 = dot(float3(sum9.yx, 1.0), float3(-sum9.yx, 1.0));
        sum10 = sqrt(max(dotProduct4, 0.0001)) * sum9 * 2.0 + 0.0;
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
                output.sv_target2.xyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler, float4(value10, 0.0, value22)).xyz;
            }
            else
            {
                output.sv_target2.xyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, value10, product4,
                    product5).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, value10, product4, product5).xyz,
                    factor);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz1;
        }
    }
    else
    {
        output.sv_target2.xyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
        output.sv_target2.w = 1.0;
    }
    if (VtIsReady)
    {
        output.sv_target2.w = g_simplifiedDeferredParams.terrainBakedShadowFactor * (vtAtlas2TextureX - 1.0) + 1.0;
        output.sv_target1 = float4(normalize(float3(sum10.y, dotProduct4 * 2.0 - 1.0, sum10.x)) * 0.5 + 0.5, 1.0
            - vtAtlas1TextureXyw.x);
    }
    else
    {
        output.sv_target1 = float4(0.5, 1.0, 0.5, 0.0);
    }
    return output;
}

VS_OUTPUT fxo_entry8(VS_INPUT input)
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
    float4 transformed = mul(float4(float3(sum1.x, blended, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum6 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value11 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value12 = max(sum1 - value11.xy, 0.0);
    float2 value13 = max(value11.zw - sum1, 0.0);
    float product4 = value13.y * (value12.y * (value13.x * value12.x));
    output.sv_position0 = float4(transformed.xy, product4 * product4 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, blended, sum1.y);
    output.texcoord1 = float2(sum6.x, 1.0 - sum6.y);
    output.texcoord2 = float4(sum1.x, blended, sum1.y, 0.0);
    return output;
}

static const float2 fxo_table9_0[4] = {
    float2(1.0, 0.0), float2(0.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0)
};

PS_OUTPUT fxo_entry9(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    bool condition1 = 0 < g_cascadesCount;
    float2 value12 = max(input.texcoord0.xz - g_cascadeDesc[0].bound.xy, 0.0);
    float2 value13 = max(g_cascadeDesc[0].bound.zw - input.texcoord0.xz, 0.0);
    float product12 = value13.y * (value12.y * (value12.x * value13.x));
    bool condition2 = condition1 && product12 * product12 == 0.0;
    int value14 = condition2 ? 1 : 0;
    bool condition3 = value14 < g_cascadesCount && condition2;
    float2 value15 = max(input.texcoord0.xz - g_cascadeDesc[1].bound.xy, 0.0);
    float2 value16 = max(g_cascadeDesc[1].bound.zw - input.texcoord0.xz, 0.0);
    float product13 = value16.y * (value15.y * (value15.x * value16.x));
    float4 value17 = condition3 ? g_cascadeDesc[1].bound : condition1 ? g_cascadeDesc[0].bound : 0.0;
    uint value18 = condition3 ? (product13 * product13 == 0.0 ? 2u : 1u) : uint(value14);
    float2 sum3 = input.texcoord0.xz - value17.xy;
    float2 ratio = sum3 / (value17.zw - value17.xy);
    float sum4 = 1.0 - ratio.y;
    float4 cascadeNM0Sample = tex2D(cascadeNM0Sampler, float2(ratio.x, sum4));
    float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio.x, sum4));
    bool condition4 = value18 != 0u;
    float cascadeNM0X, value19;
    float2 sum5;
    if (!condition4)
    {
        sum5 = cascadeNM0Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM0Sample.x;
        value19 = sqrt(1.0 - min(dot(sum5.yx, sum5.yx), 1.0));
    }
    else
    {
        sum5 = cascadeNM1Sample.yw * 2.0 - 1.0;
        cascadeNM0X = cascadeNM1Sample.x;
        value19 = sqrt(1.0 - min(dot(sum5.yx, sum5.yx), 1.0));
    }
    float value42, value54, value43, value45, value55, value57, value44, value56;
    int value46, value50, value47, value48, value49, value51, value52, value53;
    if (!condition4)
    {
        float product14 = ratio.x * g_cascadeTMSize.x;
        float product15 = sum4 * g_cascadeTMSize.y;
        float2 ratio1 = 1.0 / g_cascadeTMSize.xy;
        float value20 = floor(product14);
        float4 cascadeTM0Sample = tex2Dlod(cascadeTM0Sampler,
            float4(float2(ratio1.x * (value20 + 0.5), ratio1.y * (floor(product15) + 0.5)), 0.0, 0.0));
        float2 product16 = ratio1.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product17 = ratio1.y * (floor(sum4 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM0Sample1 = tex2Dlod(cascadeTM0Sampler, float4(float2(product16.x, product17.x), 0.0, 0.0));
        float4 cascadeTM0Sample2 = tex2Dlod(cascadeTM0Sampler, float4(float2(product16.y, product17.y), 0.0, 0.0));
        float4 cascadeTM0Sample3 = tex2Dlod(cascadeTM0Sampler, float4(float2(product16.x, product17.y), 0.0, 0.0));
        float value21 = floor(cascadeTM0Sample.x * 255.9961);
        float value22 = floor(cascadeTM0Sample1.x * 255.9961);
        float value23 = floor(cascadeTM0Sample2.x * 255.9961);
        float value24 = floor(cascadeTM0Sample3.x * 255.9961);
        float sum6 = cascadeTM0Sample.x * 65535.0 - value21 * 256.0;
        float sum7 = cascadeTM0Sample1.x * 65535.0 - value22 * 256.0;
        float sum8 = cascadeTM0Sample2.x * 65535.0 - value23 * 256.0;
        float sum9 = cascadeTM0Sample3.x * 65535.0 - value24 * 256.0;
        float value25 = floor(sum6 * 0.0625);
        float value26 = floor(sum7 * 0.0625);
        float value27 = floor(sum8 * 0.0625);
        float value28 = floor(sum9 * 0.0625);
        float value29 = frac(product14);
        float value30 = frac(product15);
        float sum10 = 1.0 - value30;
        float sum11 = 1.0 - value29;
        float product18 = sum10 * sum11;
        float product19 = value29 * sum10;
        float product20 = value30 * sum11;
        float product21 = value30 * value29;
        value42 = (1.0 - value21 * 0.003921569) * product18;
        value46 = int(sum6 - value25 * 16.0);
        value50 = int(value25);
        value54 = value21 * 0.003921569 * product18;
        value43 = (1.0 - value22 * 0.003921569) * product19;
        value45 = (1.0 - value24 * 0.003921569) * product21;
        value55 = value22 * 0.003921569 * product19;
        value57 = value24 * 0.003921569 * product21;
        value47 = int(sum7 - value26 * 16.0);
        value48 = int(sum8 - value27 * 16.0);
        value49 = int(sum9 - value28 * 16.0);
        value51 = int(value26);
        value52 = int(value27);
        value53 = int(value28);
        value44 = (1.0 - value23 * 0.003921569) * product20;
        value56 = value23 * 0.003921569 * product20;
    }
    else
    {
        float product22 = ratio.x * g_cascadeTMSize.x;
        float product23 = sum4 * g_cascadeTMSize.y;
        float2 ratio2 = 1.0 / g_cascadeTMSize.xy;
        float value31 = floor(product22);
        float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
            float4(float2(ratio2.x * (value31 + 0.5), ratio2.y * (floor(product23) + 0.5)), 0.0, 0.0));
        float2 product24 = ratio2.x * (floor(ratio.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
        float2 product25 = ratio2.y * (floor(sum4 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
        float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product24.x, product25.x), 0.0, 0.0));
        float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product24.y, product25.y), 0.0, 0.0));
        float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product24.x, product25.y), 0.0, 0.0));
        float value32 = floor(cascadeTM1Sample.x * 255.9961);
        float value33 = floor(cascadeTM1Sample1.x * 255.9961);
        float value34 = floor(cascadeTM1Sample2.x * 255.9961);
        float value35 = floor(cascadeTM1Sample3.x * 255.9961);
        float sum12 = cascadeTM1Sample.x * 65535.0 - value32 * 256.0;
        float sum13 = cascadeTM1Sample1.x * 65535.0 - value33 * 256.0;
        float sum14 = cascadeTM1Sample2.x * 65535.0 - value34 * 256.0;
        float sum15 = cascadeTM1Sample3.x * 65535.0 - value35 * 256.0;
        float value36 = floor(sum12 * 0.0625);
        float value37 = floor(sum13 * 0.0625);
        float value38 = floor(sum14 * 0.0625);
        float value39 = floor(sum15 * 0.0625);
        float value40 = frac(product22);
        float value41 = frac(product23);
        float sum16 = 1.0 - value41;
        float sum17 = 1.0 - value40;
        float product26 = sum16 * sum17;
        float product27 = value40 * sum16;
        float product28 = value41 * sum17;
        float product29 = value41 * value40;
        value42 = (1.0 - value32 * 0.003921569) * product26;
        value46 = int(sum12 - value36 * 16.0);
        value50 = int(value36);
        value54 = product26 * (value32 * 0.003921569);
        value43 = (1.0 - value33 * 0.003921569) * product27;
        value45 = (1.0 - value35 * 0.003921569) * product29;
        value55 = product27 * (value33 * 0.003921569);
        value57 = product29 * (value35 * 0.003921569);
        value47 = int(sum13 - value37 * 16.0);
        value48 = int(sum14 - value38 * 16.0);
        value49 = int(sum15 - value39 * 16.0);
        value51 = int(value37);
        value52 = int(value38);
        value53 = int(value39);
        value44 = (1.0 - value34 * 0.003921569) * product28;
        value56 = product28 * (value34 * 0.003921569);
    }
    int value58 = value46 / 2;
    int value59 = value46 % 2 << 1;
    float dotProduct4 = dot(g_outlandTileLayout.tileOffset[value58].xz, fxo_table9_0[value59]);
    float product30 = (g_outlandTileLayout.borderSize.z * frac(sum3.x / g_cascadeDesc[value18].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product31 = (g_outlandTileLayout.borderSize.w
        * frac((value17.w - input.texcoord0.z) / g_cascadeDesc[value18].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct4, product31
        + dot(g_outlandTileLayout.tileOffset[value58].yw, fxo_table9_0[value59 + 1 - 1])));
    float product32 = max(outlandTileAtlasSample.w, 0.003921569) * value54;
    int value60 = value47 / 2;
    int value61 = value47 % 2 << 1;
    float dotProduct5 = dot(g_outlandTileLayout.tileOffset[value60].xz, fxo_table9_0[value61]);
    float4 outlandTileAtlasSample1 = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct5, product31
        + dot(g_outlandTileLayout.tileOffset[value60].yw, fxo_table9_0[value61 + 1 - 1])));
    float product33 = max(outlandTileAtlasSample1.w, 0.003921569) * value55;
    int value62 = value48 / 2;
    int value63 = value48 % 2 << 1;
    float dotProduct6 = dot(g_outlandTileLayout.tileOffset[value62].xz, fxo_table9_0[value63]);
    float4 outlandTileAtlasSample2 = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct6, product31
        + dot(g_outlandTileLayout.tileOffset[value62].yw, fxo_table9_0[value63 + 1 - 1])));
    float product34 = max(outlandTileAtlasSample2.w, 0.003921569) * value56;
    int value64 = value49 / 2;
    int value65 = value49 % 2 << 1;
    float dotProduct7 = dot(g_outlandTileLayout.tileOffset[value64].xz, fxo_table9_0[value65]);
    float4 outlandTileAtlasSample3 = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct7, product31
        + dot(g_outlandTileLayout.tileOffset[value64].yw, fxo_table9_0[value65 + 1 - 1])));
    float product35 = max(outlandTileAtlasSample3.w, 0.003921569) * value57;
    int value66 = value50 / 2;
    int value67 = value50 % 2 << 1;
    float dotProduct8 = dot(g_outlandTileLayout.tileOffset[value66].xz, fxo_table9_0[value67]);
    float4 outlandTileAtlasSample4 = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct8, product31
        + dot(g_outlandTileLayout.tileOffset[value66].yw, fxo_table9_0[value67 + 1 - 1])));
    float product36 = max(outlandTileAtlasSample4.w, 0.003921569) * value42;
    int value68 = value51 / 2;
    int value69 = value51 % 2 << 1;
    float dotProduct9 = dot(g_outlandTileLayout.tileOffset[value68].xz, fxo_table9_0[value69]);
    float4 outlandTileAtlasSample5 = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct9, product31
        + dot(g_outlandTileLayout.tileOffset[value68].yw, fxo_table9_0[value69 + 1 - 1])));
    float product37 = max(outlandTileAtlasSample5.w, 0.003921569) * value43;
    int value70 = value52 / 2;
    int value71 = value52 % 2 << 1;
    float dotProduct10 = dot(g_outlandTileLayout.tileOffset[value70].xz, fxo_table9_0[value71]);
    float4 outlandTileAtlasSample6 = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct10, product31
        + dot(g_outlandTileLayout.tileOffset[value70].yw, fxo_table9_0[value71 + 1 - 1])));
    float product38 = max(outlandTileAtlasSample6.w, 0.003921569) * value44;
    int value72 = value53 / 2;
    int value73 = value53 % 2 << 1;
    float dotProduct11 = dot(g_outlandTileLayout.tileOffset[value72].xz, fxo_table9_0[value73]);
    float4 outlandTileAtlasSample7 = tex2D(g_outlandTileAtlasSampler,
        float2(product30 + dotProduct11, product31
        + dot(g_outlandTileLayout.tileOffset[value72].yw, fxo_table9_0[value73 + 1 - 1])));
    float product39 = max(outlandTileAtlasSample7.w, 0.003921569) * value45;
    float sum18 = dot(float4(product32, product33, product34, product35), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product36, product37, product38, product39), float4(1.0, 1.0, 1.0, 1.0));
    float ratio3 = product32 / sum18;
    float3 sum19 = outlandTileAtlasSample3.xyz * (product35 / sum18)
        + (outlandTileAtlasSample2.xyz * (product34 / sum18)
        + (outlandTileAtlasSample.xyz * ratio3 + product33 / sum18 * outlandTileAtlasSample1.xyz));
    float ratio4 = product36 / sum18;
    float ratio5 = product37 / sum18;
    float ratio6 = product38 / sum18;
    float ratio7 = product39 / sum18;
    float2 value74 = max(input.texcoord0.xz - g_atlasDescHM.bound.xy, 0.0);
    float2 value75 = max(g_atlasDescHM.bound.zw - input.texcoord0.xz, 0.0);
    output.sv_target0.w = 0.06666667;
    output.sv_target4 = 0.0;
    float sum1, value1, product2, factor, value89;
    float2 sum, gradientY, gradientX, sum2;
    float4 vtFrustum0IndirectionTextureSample, vtFrustum1IndirectionTextureXyzw;
    if (VtIsReady)
    {
        if (VtSingleIndirectionTex)
        {
            float2 transformed = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
            sum = transformed - floor(transformed);
            float2 product = transformed * g_vtFrustum0Params.x;
            gradientX = ddx(product);
            gradientY = ddy(product);
            float dotProduct = dot(gradientX, gradientX);
            float dotProduct1 = dot(gradientY, gradientY);
            sum1 = max(log2(max(dotProduct1, dotProduct)) * 0.5, 0.0);
            if (VtColorPassFilter != 1)
            {
                sum1 -= min(sum1 - max(log2(min(dotProduct1, dotProduct)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }
            float value = floor(sum1);
            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtIndirectionTexture0Sampler, float4(sum, 0.0, value));
            value1 = frac(abs(vtFrustum0IndirectionTextureSample.w));
        }
        else
        {
            float4 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum1IndirectionTexMat);
            sum2 = transformed1.xy - floor(transformed1.xy);
            float2 product1 = transformed1.xy * g_vtFrustum1Params.x;
            gradientY = ddx(product1);
            gradientX = ddy(product1);
            float dotProduct2 = dot(gradientY, gradientY);
            float dotProduct3 = dot(gradientX, gradientX);
            sum1 = max(log2(max(dotProduct3, dotProduct2)) * 0.5, 0.0);
            bool2 condition = transformed1.zw == saturate(transformed1.zw);
            if (VtColorPassFilter != 1)
            {
                sum1 -= min(sum1 - max(log2(min(dotProduct3, dotProduct2)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }
            if (condition.y && condition.x && sum1 < g_vtFrustum1Params.y)
            {
                float value2 = floor(sum1);
                vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture1Sampler, float4(sum2, 0.0, value2));
            }
            else
            {
                vtFrustum1IndirectionTextureXyzw = 0.0;
            }
            if (vtFrustum1IndirectionTextureXyzw.w == 0.0)
            {
                float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
                sum2 = transformed2 - floor(transformed2);
                vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture0Sampler,
                    float4(sum2, 0.0, floor(sum1 - g_vtFrustum1Params.y)));
            }
            value1 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
        }
        if (VtColorPassFilter != 1)
        {
            product2 = value1 * 16.0;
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
        factor = saturate(frac((g_vtParams.x + 65536.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);
        if (VtColorPassFilter == 1 && !VtUseSlowAndFastCaches)
        {
            value89 = min(1.0 - factor + max(sum1 - value1 * 16.0, 0.0), 1.0);
        }
    }
    float value3;
    float2 value77;
    if (!VtUseSlowAndFastCaches && (VtColorPassFilter == 1 || VtSingleIndirectionTex) || VtColorPassFilter == 1
        && VtSingleIndirectionTex || !VtIsReady)
    {
        value77 = min(value75, value74);
        if (VtIsReady && VtSingleIndirectionTex && !VtUseSlowAndFastCaches)
        {
            value3 = floor(abs(vtFrustum0IndirectionTextureSample.w));
        }
    }
    float vtAtlas2TextureY;
    float2 value5, value7, value8, value9, value10, value11, value76, product5, product8, product11;
    float3 vtAtlas0TextureXyz;
    float4 vtAtlas1TextureXyzw;
    if (VtIsReady)
    {
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter != 1)
            {
                float value6 = exp2(-product2);
                float2 product3 = value6 * g_vtAtlas0Params.xy;
                float2 product4 = gradientY * product3;
                product5 = gradientX * product3;
                if (!VtSingleIndirectionTex)
                {
                    value7 = product4;
                }
                else
                {
                    value7 = product5;
                    product5 = product4;
                }
                float2 product6 = value6 * g_vtAtlas1Params.xy;
                float2 product7 = gradientY * product6;
                product8 = gradientX * product6;
                if (!VtSingleIndirectionTex)
                {
                    value9 = product7;
                }
                else
                {
                    value9 = product8;
                    product8 = product7;
                }
                float2 product9 = value6 * g_vtAtlas2Params.xy;
                float2 product10 = gradientY * product9;
                product11 = gradientX * product9;
                if (!VtSingleIndirectionTex)
                {
                    value11 = product10;
                }
                else
                {
                    value11 = product11;
                    product11 = product10;
                }
            }
            float value4;
            if (!VtSingleIndirectionTex)
            {
                value4 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
                value5 = value4 * g_vtAtlas0Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy;
            }
            else
            {
                value5 = value3 * g_vtAtlas0Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
            }
            if (!VtSingleIndirectionTex)
            {
                value8 = value4 * g_vtAtlas1Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy;
            }
            else
            {
                value8 = value3 * g_vtAtlas1Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
            }
            if (!VtSingleIndirectionTex)
            {
                value10 = value4 * g_vtAtlas2Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy;
            }
            else
            {
                value10 = value3 * g_vtAtlas2Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
            }
        }
        if (!VtSingleIndirectionTex && (VtColorPassFilter != 1 || VtUseSlowAndFastCaches) || VtColorPassFilter != 1
            && VtUseSlowAndFastCaches)
        {
            value76 = min(value74, value75);
            if (!VtSingleIndirectionTex && VtUseSlowAndFastCaches)
            {
                if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
                {
                    float value84 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
                    float value85 = min(1.0 - factor + max(sum1 - value1 * 16.0, 0.0), 1.0);
                    vtAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                        float4(value84 * g_vtSlowCacheAtlas0Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy,
                        0.0, value85)).xyz;
                    vtAtlas1TextureXyzw = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                        float4(value84 * g_vtSlowCacheAtlas1Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy,
                        0.0, value85));
                    vtAtlas2TextureY = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                        float4(value84 * g_vtSlowCacheAtlas2Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy,
                        0.0, value85)).y;
                }
                else
                {
                    float value86 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
                    float2 sum23 = value86 * g_vtAtlas0Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy;
                    float2 sum24 = value86 * g_vtAtlas1Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy;
                    float2 sum25 = value86 * g_vtAtlas2Params.xy * sum2 + vtFrustum1IndirectionTextureXyzw.xy;
                    float value88;
                    float2 product51, product52, product54, product55, product57, product58;
                    if (VtColorPassFilter != 1)
                    {
                        float value87 = exp2(-product2);
                        float2 product50 = value87 * g_vtAtlas0Params.xy;
                        product51 = gradientY * product50;
                        product52 = gradientX * product50;
                        float2 product53 = value87 * g_vtAtlas1Params.xy;
                        product54 = gradientY * product53;
                        product55 = gradientX * product53;
                        float2 product56 = value87 * g_vtAtlas2Params.xy;
                        product57 = gradientY * product56;
                        product58 = gradientX * product56;
                    }
                    else
                    {
                        value88 = min(1.0 - factor + max(sum1 - value1 * 16.0, 0.0), 1.0);
                        vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler, float4(sum23, 0.0, value88)).xyz;
                    }
                    if (VtColorPassFilter != 1)
                    {
                        vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum23, product51,
                            product52).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum23, product51,
                            product52).xyz, factor);
                    }
                    else
                    {
                        vtAtlas1TextureXyzw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(sum24, 0.0, value88));
                    }
                    if (VtColorPassFilter != 1)
                    {
                        vtAtlas1TextureXyzw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum24, product54,
                            product55), tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum24, product54, product55),
                            factor);
                    }
                    else
                    {
                        vtAtlas2TextureY = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(sum25, 0.0, value88)).y;
                    }
                    if (VtColorPassFilter != 1)
                    {
                        vtAtlas2TextureY = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum25, product57,
                            product58).y, tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum25, product57, product58).y,
                            factor);
                    }
                }
            }
        }
    }
    float value78;
    if (!VtUseSlowAndFastCaches && (VtColorPassFilter == 1 || VtSingleIndirectionTex) || VtColorPassFilter == 1
        && VtSingleIndirectionTex || !VtIsReady)
    {
        value78 = min(value77.y, value77.x);
    }
    else
    {
        value78 = min(value76.y, value76.x);
    }
    float product40 = (1.0 - min(value78 / g_cascadeTransitionRange, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float sum28, value90, factor1, sum30;
    float2 sum27;
    if (VtIsReady)
    {
        if (VtSingleIndirectionTex && VtUseSlowAndFastCaches)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value79 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value80 = min(1.0 - factor + max(sum1 - value1 * 16.0, 0.0), 1.0);
                vtAtlas2TextureY = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                    float4(value79 * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value80)).y;
                vtAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                    float4(value79 * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value80)).xyz;
                vtAtlas1TextureXyzw = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                    float4(value79 * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value80));
            }
            else
            {
                float value81 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum20 = value81 * g_vtAtlas0Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
                float2 sum21 = value81 * g_vtAtlas1Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
                float2 sum22 = value81 * g_vtAtlas2Params.xy * sum + vtFrustum0IndirectionTextureSample.xy;
                float value83;
                float2 product42, product43, product45, product46, product48, product49;
                if (VtColorPassFilter != 1)
                {
                    float value82 = exp2(-product2);
                    float2 product41 = value82 * g_vtAtlas0Params.xy;
                    product42 = gradientX * product41;
                    product43 = gradientY * product41;
                    float2 product44 = value82 * g_vtAtlas1Params.xy;
                    product45 = gradientX * product44;
                    product46 = gradientY * product44;
                    float2 product47 = value82 * g_vtAtlas2Params.xy;
                    product48 = gradientX * product47;
                    product49 = gradientY * product47;
                }
                else
                {
                    value83 = min(1.0 - factor + max(sum1 - value1 * 16.0, 0.0), 1.0);
                    vtAtlas2TextureY = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(sum22, 0.0, value83)).y;
                }
                if (VtColorPassFilter != 1)
                {
                    vtAtlas2TextureY = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum22, product48, product49).y,
                        tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum22, product48, product49).y, factor);
                }
                else
                {
                    vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler, float4(sum20, 0.0, value83)).xyz;
                }
                if (VtColorPassFilter != 1)
                {
                    vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum20, product42,
                        product43).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum20, product42, product43).xyz,
                        factor);
                }
                else
                {
                    vtAtlas1TextureXyzw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(sum21, 0.0, value83));
                }
                if (VtColorPassFilter != 1)
                {
                    vtAtlas1TextureXyzw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum21, product45, product46),
                        tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum21, product45, product46), factor);
                }
            }
        }
        else if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas1TextureXyzw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(value8, 0.0, value89));
            }
            else
            {
                vtAtlas1TextureXyzw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, value8, value9, product8),
                    tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, value8, value9, product8), factor);
            }
            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureY = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(value10, 0.0, value89)).y;
            }
            else
            {
                vtAtlas2TextureY = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, value10, value11, product11).y,
                    tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, value10, value11, product11).y, factor);
            }
        }
        float2 sum26 = vtAtlas1TextureXyzw.yw * 2.0 - 1.0;
        float dotProduct12 = dot(float3(sum26.yx, 1.0), float3(-sum26.yx, 1.0));
        sum28 = dotProduct12 * 2.0 - 1.0;
        sum27 = sqrt(max(dotProduct12, 0.0001)) * sum26 * 2.0 + 0.0;
        value90 = rsqrt(dot(float3(sum27.y, sum28, sum27.x), float3(sum27.y, sum28, sum27.x)));
        factor1 = saturate(vtAtlas1TextureXyzw.x * 3.0 - 2.0);
        sum30 = 1.0 - vtAtlas1TextureXyzw.x;
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler, float4(value5, 0.0, value89)).xyz;
            }
            else
            {
                vtAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, value5, value7, product5).xyz,
                    tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, value5, value7, product5).xyz, factor);
            }
        }
    }
    else
    {
        vtAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
    }
    float3 value91;
    if (VtIsReady)
    {
        value91 = normalize(float3(sum27.y, sum28, sum27.x));
    }
    else
    {
        value91 = float3(0.0, 1.0, 0.0);
    }
    float value93;
    if (VtIsReady)
    {
        value93 = -sum28 * value90;
    }
    else
    {
        value93 = -1.0;
    }
    float2 value92;
    if (VtIsReady)
    {
        value92 = -sum27 * value90;
    }
    else
    {
        value92 = -0.0;
    }
    float2 sum29 = (product40 * (value92 + sum5) + value91.zx) * 0.5 + 0.5;
    output.sv_target1.xyz = float3(sum29.y, (product40 * (value93 + value19) + value91.y) * 0.5 + 0.5, sum29.x);
    output.sv_target2 = float4(lerp(vtAtlas0TextureXyz, outlandTileAtlasSample7.xyz * ratio7
        + (outlandTileAtlasSample6.xyz * ratio6
        + (outlandTileAtlasSample5.xyz * ratio5 + (outlandTileAtlasSample4.xyz * ratio4 + sum19))), product40),
        product40 * (cascadeNM0X - 1.0) + 1.0);
    if (VtIsReady)
    {
        output.sv_target1.w = sum30 - product40 * sum30;
    }
    else
    {
        output.sv_target1.w = 0.0;
        output.sv_target0.xyz = float3(product40 * float2(0.23137255, 0.09803922), 0.0);
    }
    if (VtIsReady)
    {
        output.sv_target0.xyz = float3(product40 * (0.23137255 - factor1 * 0.23137255) + factor1 * 0.23137255,
            lerp(vtAtlas2TextureY, 0.09803922, product40), vtAtlas1TextureXyzw.z - product40 * vtAtlas1TextureXyzw.z);
    }
    return output;
}

VS_OUTPUT fxo_entry10(VS_INPUT input)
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
    float product3 = (g_cascadesCount != 0 ? 1.0 : 0.0) * (1.0 - min(min(value7.y, value7.x) / product2, 1.0));
    if (value6 + 1 < g_cascadesCount && 0.0 < product3)
    {
        float2 ratio2 = sum2 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
        cascadeHM0X = lerp(cascadeHM0X,
            tex2Dlod(cascadeHM1Sampler, float4(float2(ratio2.x, 1.0 - ratio2.y), 0.0, 0.0)).x, product3);
    }
    float4 transformed = mul(float4(float3(sum1.x, cascadeHM0X, sum1.y), 1.0), g_jitteredViewProjMat);
    float2 sum4 = sum1 * g_terrainDataVS.terrainBoundsSlopeOffset.xy + g_terrainDataVS.terrainBoundsSlopeOffset.zw;
    float4 value8 = condition ? g_cascadeDesc[g_cascadesCount + 2147483647].bound : g_atlasDescHM.bound;
    float2 value9 = max(sum1 - value8.xy, 0.0);
    float2 value10 = max(value8.zw - sum1, 0.0);
    float product4 = value10.y * (value9.y * (value10.x * value9.x));
    output.sv_position0 = float4(transformed.xy, product4 * product4 == 0.0 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float3(sum1.x, cascadeHM0X, sum1.y);
    output.texcoord1 = float2(sum4.x, 1.0 - sum4.y);
    output.texcoord2 = float4(sum1.x, cascadeHM0X, sum1.y, 0.0);
    return output;
}

static const float2 fxo_table11_0[4] = {
    float2(1.0, 0.0), float2(0.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0)
};

PS_OUTPUT fxo_entry11(VS_OUTPUT input, uniform bool VtIsReady)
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
    int value12 = int(sum5 - value8 * 16.0);
    int value13 = int(sum6 - value9 * 16.0);
    int value14 = int(sum7 - value10 * 16.0);
    int value15 = int(sum8 - value11 * 16.0);
    int value16 = int(value8);
    int value17 = int(value9);
    int value18 = int(value10);
    int value19 = int(value11);
    float value20 = frac(product1);
    float value21 = frac(product2);
    float sum9 = 1.0 - value21;
    float sum10 = 1.0 - value20;
    float product5 = sum9 * sum10;
    float product6 = value20 * sum9;
    float product7 = value21 * sum10;
    float product8 = value21 * value20;
    int value22 = value12 / 2;
    int value23 = value13 / 2;
    int value24 = value14 / 2;
    int value25 = value15 / 2;
    int value26 = value12 % 2 << 1;
    int value27 = value13 % 2 << 1;
    int value28 = value14 % 2 << 1;
    int value29 = value15 % 2 << 1;
    float dotProduct = dot(g_outlandTileLayout.tileOffset[value22].xz, fxo_table11_0[value26]);
    int value30 = value27 + 1;
    int value31 = value28 + 1;
    int value32 = value29 + 1;
    float product9 = (g_outlandTileLayout.borderSize.z * frac(sum.x / g_cascadeDesc[0].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product10 = (g_outlandTileLayout.borderSize.w * frac(sum1.y / g_cascadeDesc[0].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dotProduct, product10
        + dot(g_outlandTileLayout.tileOffset[value22].yw, fxo_table11_0[value26 + 1 - 1])));
    float product11 = max(outlandTileAtlasSample.w, 0.003921569) * (value4 * 0.003921569 * product5);
    float4 outlandTileAtlasSample1 = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dot(g_outlandTileLayout.tileOffset[value23].xz, fxo_table11_0[value27]), product10
        + dot(g_outlandTileLayout.tileOffset[value23].yw, fxo_table11_0[value30 - 1])));
    float product12 = max(outlandTileAtlasSample1.w, 0.003921569) * (value5 * 0.003921569 * product6);
    float4 outlandTileAtlasSample2 = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dot(g_outlandTileLayout.tileOffset[value24].xz, fxo_table11_0[value28]), product10
        + dot(g_outlandTileLayout.tileOffset[value24].yw, fxo_table11_0[value31 - 1])));
    float product13 = max(outlandTileAtlasSample2.w, 0.003921569) * (value6 * 0.003921569 * product7);
    float4 outlandTileAtlasSample3 = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dot(g_outlandTileLayout.tileOffset[value25].xz, fxo_table11_0[value29]), product10
        + dot(g_outlandTileLayout.tileOffset[value25].yw, fxo_table11_0[value32 - 1])));
    float product14 = max(outlandTileAtlasSample3.w, 0.003921569) * (value7 * 0.003921569 * product8);
    int value33 = value16 / 2;
    int value34 = value17 / 2;
    int value35 = value18 / 2;
    int value36 = value19 / 2;
    int value37 = value16 % 2 << 1;
    int value38 = value17 % 2 << 1;
    int value39 = value18 % 2 << 1;
    int value40 = value19 % 2 << 1;
    float dotProduct1 = dot(g_outlandTileLayout.tileOffset[value33].xz, fxo_table11_0[value37]);
    int value41 = value38 + 1;
    int value42 = value39 + 1;
    int value43 = value40 + 1;
    float4 outlandTileAtlasSample4 = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dotProduct1, product10
        + dot(g_outlandTileLayout.tileOffset[value33].yw, fxo_table11_0[value37 + 1 - 1])));
    float product15 = max(outlandTileAtlasSample4.w, 0.003921569) * ((1.0 - value4 * 0.003921569) * product5);
    float4 outlandTileAtlasSample5 = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dot(g_outlandTileLayout.tileOffset[value34].xz, fxo_table11_0[value38]), product10
        + dot(g_outlandTileLayout.tileOffset[value34].yw, fxo_table11_0[value41 - 1])));
    float product16 = max(outlandTileAtlasSample5.w, 0.003921569) * ((1.0 - value5 * 0.003921569) * product6);
    float4 outlandTileAtlasSample6 = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dot(g_outlandTileLayout.tileOffset[value35].xz, fxo_table11_0[value39]), product10
        + dot(g_outlandTileLayout.tileOffset[value35].yw, fxo_table11_0[value42 - 1])));
    float product17 = max(outlandTileAtlasSample6.w, 0.003921569) * ((1.0 - value6 * 0.003921569) * product7);
    float4 outlandTileAtlasSample7 = tex2D(g_outlandTileAtlasSampler,
        float2(product9 + dot(g_outlandTileLayout.tileOffset[value36].xz, fxo_table11_0[value40]), product10
        + dot(g_outlandTileLayout.tileOffset[value36].yw, fxo_table11_0[value43 - 1])));
    float product18 = max(outlandTileAtlasSample7.w, 0.003921569) * ((1.0 - value7 * 0.003921569) * product8);
    float sum11 = dot(float4(product11, product12, product13, product14), float4(1.0, 1.0, 1.0, 1.0))
        + dot(float4(product15, product16, product17, product18), float4(1.0, 1.0, 1.0, 1.0));
    float ratio2 = product11 / sum11;
    float3 sum12 = outlandTileAtlasSample3.xyz * (product14 / sum11)
        + (outlandTileAtlasSample2.xyz * (product13 / sum11)
        + (outlandTileAtlasSample.xyz * ratio2 + product12 / sum11 * outlandTileAtlasSample1.xyz));
    float ratio3 = product15 / sum11;
    float3 sum13 = outlandTileAtlasSample7.xyz * (product18 / sum11)
        + (outlandTileAtlasSample6.xyz * (product17 / sum11)
        + (outlandTileAtlasSample5.xyz * (product16 / sum11) + (outlandTileAtlasSample4.xyz * ratio3 + sum12)));
    float product19 = min(sum2.y, sum2.x) * 0.1;
    float2 value44 = min(max(sum, 0.0), max(sum1, 0.0));
    float product20 = (1.0 - min(min(value44.y, value44.x) / product19, 1.0)) * (g_cascadesCount != 0 ? 1.0 : 0.0);
    float2 sum14 = input.texcoord0.xz - g_cascadeDesc[1].bound.xy;
    float2 ratio4 = sum14 / (g_cascadeDesc[1].bound.zw - g_cascadeDesc[1].bound.xy);
    float sum15 = 1.0 - ratio4.y;
    float4 cascadeNM1Sample = tex2D(cascadeNM1Sampler, float2(ratio4.x, sum15));
    float product21 = ratio4.x * g_cascadeTMSize.x;
    float product22 = sum15 * g_cascadeTMSize.y;
    float value45 = floor(product21);
    float4 cascadeTM1Sample = tex2Dlod(cascadeTM1Sampler,
        float4(float2(ratio1.x * (value45 + 0.5), ratio1.y * (floor(product22) + 0.5)), 0.0, 0.0));
    float2 product23 = ratio1.x * (floor(ratio4.x * g_cascadeTMSize.x + float2(1.0, 0.0)) + 0.5);
    float2 product24 = ratio1.y * (floor(sum15 * g_cascadeTMSize.y + float2(0.0, 1.0)) + 0.5);
    float4 cascadeTM1Sample1 = tex2Dlod(cascadeTM1Sampler, float4(float2(product23.x, product24.x), 0.0, 0.0));
    float4 cascadeTM1Sample2 = tex2Dlod(cascadeTM1Sampler, float4(float2(product23.y, product24.y), 0.0, 0.0));
    float4 cascadeTM1Sample3 = tex2Dlod(cascadeTM1Sampler, float4(float2(product23.x, product24.y), 0.0, 0.0));
    float value46 = floor(cascadeTM1Sample.x * 255.9961);
    float value47 = floor(cascadeTM1Sample1.x * 255.9961);
    float value48 = floor(cascadeTM1Sample2.x * 255.9961);
    float value49 = floor(cascadeTM1Sample3.x * 255.9961);
    float sum16 = cascadeTM1Sample.x * 65535.0 - value46 * 256.0;
    float sum17 = cascadeTM1Sample1.x * 65535.0 - value47 * 256.0;
    float sum18 = cascadeTM1Sample2.x * 65535.0 - value48 * 256.0;
    float sum19 = cascadeTM1Sample3.x * 65535.0 - value49 * 256.0;
    float value50 = floor(sum16 * 0.0625);
    float value51 = floor(sum17 * 0.0625);
    float value52 = floor(sum18 * 0.0625);
    float value53 = floor(sum19 * 0.0625);
    int value54 = int(sum16 - value50 * 16.0);
    int value55 = int(sum17 - value51 * 16.0);
    int value56 = int(sum18 - value52 * 16.0);
    int value57 = int(sum19 - value53 * 16.0);
    int value58 = int(value50);
    int value59 = int(value51);
    int value60 = int(value52);
    int value61 = int(value53);
    int value62 = value54 / 2;
    int value63 = value55 / 2;
    int value64 = value56 / 2;
    int value65 = value57 / 2;
    int value66 = value54 % 2 << 1;
    int value67 = value55 % 2 << 1;
    int value68 = value56 % 2 << 1;
    int value69 = value57 % 2 << 1;
    float dotProduct2 = dot(g_outlandTileLayout.tileOffset[value62].xz, fxo_table11_0[value66]);
    int value70 = value67 + 1;
    int value71 = value68 + 1;
    int value72 = value69 + 1;
    float product25 = (g_outlandTileLayout.borderSize.z * frac(sum14.x / g_cascadeDesc[1].tileScale.x)
        + g_outlandTileLayout.borderSize.x) * g_outlandTileLayout.tileScale.x;
    float product26 = (g_outlandTileLayout.borderSize.w
        * frac((g_cascadeDesc[1].bound.w - input.texcoord0.z) / g_cascadeDesc[1].tileScale.y)
        + g_outlandTileLayout.borderSize.y) * g_outlandTileLayout.tileScale.y;
    float4 outlandTileAtlasSample8 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dotProduct2, product26
        + dot(g_outlandTileLayout.tileOffset[value62].yw, fxo_table11_0[value66 + 1 - 1])));
    float4 outlandTileAtlasSample9 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dot(g_outlandTileLayout.tileOffset[value63].xz, fxo_table11_0[value67]), product26
        + dot(g_outlandTileLayout.tileOffset[value63].yw, fxo_table11_0[value70 - 1])));
    float4 outlandTileAtlasSample10 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dot(g_outlandTileLayout.tileOffset[value64].xz, fxo_table11_0[value68]), product26
        + dot(g_outlandTileLayout.tileOffset[value64].yw, fxo_table11_0[value71 - 1])));
    float4 outlandTileAtlasSample11 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dot(g_outlandTileLayout.tileOffset[value65].xz, fxo_table11_0[value69]), product26
        + dot(g_outlandTileLayout.tileOffset[value65].yw, fxo_table11_0[value72 - 1])));
    int value73 = value58 / 2;
    int value74 = value59 / 2;
    int value75 = value60 / 2;
    int value76 = value61 / 2;
    int value77 = value58 % 2 << 1;
    int value78 = value59 % 2 << 1;
    int value79 = value60 % 2 << 1;
    int value80 = value61 % 2 << 1;
    float dotProduct3 = dot(g_outlandTileLayout.tileOffset[value73].xz, fxo_table11_0[value77]);
    int value81 = value78 + 1;
    int value82 = value79 + 1;
    int value83 = value80 + 1;
    float4 outlandTileAtlasSample12 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dotProduct3, product26
        + dot(g_outlandTileLayout.tileOffset[value73].yw, fxo_table11_0[value77 + 1 - 1])));
    float4 outlandTileAtlasSample13 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dot(g_outlandTileLayout.tileOffset[value74].xz, fxo_table11_0[value78]), product26
        + dot(g_outlandTileLayout.tileOffset[value74].yw, fxo_table11_0[value81 - 1])));
    float4 outlandTileAtlasSample14 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dot(g_outlandTileLayout.tileOffset[value75].xz, fxo_table11_0[value79]), product26
        + dot(g_outlandTileLayout.tileOffset[value75].yw, fxo_table11_0[value82 - 1])));
    float4 outlandTileAtlasSample15 = tex2D(g_outlandTileAtlasSampler,
        float2(product25 + dot(g_outlandTileLayout.tileOffset[value76].xz, fxo_table11_0[value80]), product26
        + dot(g_outlandTileLayout.tileOffset[value76].yw, fxo_table11_0[value83 - 1])));
    float cascadeNM0X;
    float3 value86;
    if (1 < g_cascadesCount && 0.0 < product20)
    {
        float2 sum20 = cascadeNM1Sample.yw * 2.0 - 1.0;
        float value84 = frac(product21);
        float value85 = frac(product22);
        float sum21 = 1.0 - value85;
        float sum22 = 1.0 - value84;
        float product27 = sum21 * sum22;
        float product28 = sum21 * value84;
        float product29 = sum22 * value85;
        float product30 = value85 * value84;
        float product31 = value46 * 0.003921569 * product27 * max(outlandTileAtlasSample8.w, 0.003921569);
        float product32 = max(outlandTileAtlasSample9.w, 0.003921569) * (value47 * 0.003921569 * product28);
        float product33 = max(outlandTileAtlasSample10.w, 0.003921569) * (value48 * 0.003921569 * product29);
        float product34 = max(outlandTileAtlasSample11.w, 0.003921569) * (value49 * 0.003921569 * product30);
        float product35 = max(outlandTileAtlasSample12.w, 0.003921569) * ((1.0 - value46 * 0.003921569) * product27);
        float product36 = max(outlandTileAtlasSample13.w, 0.003921569) * ((1.0 - value47 * 0.003921569) * product28);
        float product37 = max(outlandTileAtlasSample14.w, 0.003921569) * ((1.0 - value48 * 0.003921569) * product29);
        float product38 = max(outlandTileAtlasSample15.w, 0.003921569) * ((1.0 - value49 * 0.003921569) * product30);
        float sum23 = dot(float4(product35, product36, product37, product38), float4(1.0, 1.0, 1.0, 1.0))
            + dot(float4(product31, product32, product33, product34), float4(1.0, 1.0, 1.0, 1.0));
        float ratio5 = product31 / sum23;
        float3 sum24 = outlandTileAtlasSample11.xyz * (product34 / sum23)
            + (outlandTileAtlasSample10.xyz * (product33 / sum23)
            + (outlandTileAtlasSample8.xyz * ratio5 + outlandTileAtlasSample9.xyz * (product32 / sum23)));
        float ratio6 = product35 / sum23;
        float ratio7 = product36 / sum23;
        cascadeNM0X = lerp(cascadeNM0Sample.x, cascadeNM1Sample.x, product20);
        value86 = normalize(float3(lerp(sum4.yx, sum20.yx, product20),
            lerp(value2, sqrt(1.0 - min(dot(sum20.yx, sum20.yx), 1.0)), product20)));
        sum13 = lerp(sum13, outlandTileAtlasSample15.xyz * (product38 / sum23)
            + (outlandTileAtlasSample14.xyz * (product37 / sum23)
            + (outlandTileAtlasSample13.xyz * ratio7 + (outlandTileAtlasSample12.xyz * ratio6 + sum24))), product20);
    }
    else
    {
        cascadeNM0X = cascadeNM0Sample.x;
        value86 = float3(sum4.yx, value2);
    }
    output.sv_target0 = float4(0.23137255, 0.09803922, 0.0, 0.06666667);
    output.sv_target1 = float4(value86.xzy * 0.5 + 0.5, 0.0);
    output.sv_target2 = float4(sum13, cascadeNM0X - 1.0 + 1.0);
    output.sv_target4 = 0.0;
    return output;
}

VS_OUTPUT_1 fxo_entry12(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float2 sum = input.texcoord0.xy * input.texcoord3.w + input.texcoord3.xz;
    float factor = saturate((length(sum - g_cameraTarget.xz) - input.texcoord5.y) * input.texcoord5.z);
    float2 product = input.texcoord0.zw * input.texcoord5.x;
    float2 sum1 = product * factor + sum;
    float2 sum2 = min(max(sum1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
    float2 value = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum2 * g_atlasDescHM.grid.xy), 0.0));
    float2 sum3 = sum2 * g_atlasDescHM.grid.xy - value;
    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
        float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
    float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
    float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
    float product1 = (value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
    float product2 = (value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
    float sum4 = value1 + 1.0;
    float sum5 = (value2 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
    float4 atlasTilesHMSample = tex2Dlod(atlasTilesHMSampler,
        float4(float2(lerp(product1, (sum5 - 0.5) * g_atlasDescHM.tex.x, sum3.x),
        lerp(product2, (sum4 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y, sum3.y)), 0.0,
        0.0));
    float4 sum6 = g_terrainBorder.offset - sum1.xyxy * g_terrainBorder.scale;
    float2 value3 = min(sum6.yw, sum6.xz);
    float sum7 = 1.0 - saturate(min(value3.y, value3.x));
    float value4 = sum7 * sum7 != 0.0 ? 1.0 : 0.0;
    float2 sum8 = sum1 - g_cameraTarget.xz;
    float vectorLength = length(float3(sum8.x, atlasTilesHMSample.x - g_cameraTarget.y, sum8.y));
    float ratio = vectorLength / g_vtDisplacementFadeParams.w;
    float4 transformed = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_vtHeightMapFrustum0IndirectionTexMat);
    float2 sum9 = transformed.xy - floor(transformed.xy);
    bool2 condition = saturate(transformed.zw) == transformed.zw;
    float4 vtHeightMapFrustum0IndirectionTextureXyzw;
    if (condition.y && condition.x)
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = tex2Dlod(g_vtHeightMapIndirectionTexture0Sampler,
            float4(sum9, 0.0, 2.0));
    }
    else
    {
        vtHeightMapFrustum0IndirectionTextureXyzw = 0.0;
    }
    float2 value5;
    if (vtHeightMapFrustum0IndirectionTextureXyzw.w != 0.0)
    {
        float factor1 = saturate(frac((g_vtParams.x + 65536.0 - vtHeightMapFrustum0IndirectionTextureXyzw.z)
            * 0.000015259022) * g_vtParams.z * 300000.0);
        value5 = factor1 * (tex2Dlod(g_vtHeightMapAtlas0TextureSmlOrigSampler,
            float4(floor(abs(vtHeightMapFrustum0IndirectionTextureXyzw.w)) * g_vtHeightMapAtlas0Params.xy * sum9
            + vtHeightMapFrustum0IndirectionTextureXyzw.xy, 0.0, 0.0)).xy - 0.5) + 0.5;
    }
    else
    {
        value5 = 0.5;
    }
    float2 sum10 = value5 * 2.0 - 1.0;
    float3 transformed1 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_afCascade1[0].cullMatrix).xyw;
    float2 ratio1 = transformed1.xy / transformed1.z;
    bool2 condition1 = ratio1 >= -1.0;
    bool2 condition2 = 1.0 >= ratio1;
    bool condition3 = condition2.y && condition2.x && condition1.y && condition1.x;
    float2 transformed2 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_afCascade1[0].textureMatrix).xy;
    float3 transformed3 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_afCascade1[1].cullMatrix).xyw;
    float2 ratio2 = transformed3.xy / transformed3.z;
    bool2 condition4 = ratio2 >= -1.0;
    bool2 condition5 = 1.0 >= ratio2;
    bool condition6 = condition5.y && condition5.x && condition4.y && condition4.x;
    float value6;
    float2 value7;
    if (condition6)
    {
        float2 factor2 = saturate((abs(ratio1) - 0.4) * 1.6666666);
        value6 = max(factor2.y, factor2.x);
        float3 transformed4 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade1[0].cullMatrix).xyw;
        if (0.0 < dot(normalize(transformed4.xy / transformed4.z), normalize(ratio1)))
        {
            value6 = 0.0;
        }
        value7 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0), g_afCascade1[1].textureMatrix).xy;
    }
    else
    {
        value6 = 0.0;
        value7 = transformed2;
    }
    float2 value8 = condition3 ? transformed2 : 0.0;
    float2 value9 = condition3 ? value7 : 0.0;
    float value10 = condition3 ? value6 : 0.0;
    if (!condition3)
    {
        float2 transformed5 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
            g_afCascade1[1].textureMatrix).xy;
        value8 = condition6 ? transformed5 : value8;
        condition3 = condition6 ? true : false;
        value9 = condition6 ? transformed5 : value9;
    }
    float2 afAtlasTexture1Xw;
    if (condition3)
    {
        float4 afAtlasTexture1Sample = tex2Dlod(g_afAtlasSampler1Sampler, float4(value8, 0.0, 0.0));
        if (0.001 < value10)
        {
            afAtlasTexture1Xw = lerp(afAtlasTexture1Sample.xw,
                tex2Dlod(g_afAtlasSampler1Sampler, float4(value9, 0.0, 0.0)).xw, value10);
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
    float value11 = condition3 ? afAtlasTexture1Xw.y * 2.0 - 1.0 : 0.0;
    float value12 = condition3 ? afAtlasTexture1Xw.x : 0.0;
    float3 transformed6 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_afCascade2[0].cullMatrix).xyw;
    float2 ratio3 = transformed6.xy / transformed6.z;
    bool2 condition7 = ratio3 >= -1.0;
    bool2 condition8 = 1.0 >= ratio3;
    bool condition9 = condition7.y && condition7.x && condition8.y && condition8.x;
    float2 transformed7 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_afCascade2[0].textureMatrix).xy;
    float3 transformed8 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
        g_afCascade2[1].cullMatrix).xyw;
    float2 ratio4 = transformed8.xy / transformed8.z;
    bool2 condition10 = ratio4 >= -1.0;
    bool2 condition11 = 1.0 >= ratio4;
    bool condition12 = condition10.y && condition10.x && condition11.y && condition11.x;
    float value13;
    float2 value14;
    if (condition12)
    {
        float2 factor3 = saturate((abs(ratio3) - 0.4) * 1.6666666);
        value13 = max(factor3.y, factor3.x);
        float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade2[0].cullMatrix).xyw;
        if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio3)))
        {
            value13 = 0.0;
        }
        value14 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0), g_afCascade2[1].textureMatrix).xy;
    }
    else
    {
        value13 = 0.0;
        value14 = transformed7;
    }
    float2 value15 = condition9 ? transformed7 : 0.0;
    float2 value16 = condition9 ? value14 : 0.0;
    float value17 = condition9 ? value13 : 0.0;
    if (!condition9)
    {
        float2 transformed10 = mul(float4(float3(sum1.x, atlasTilesHMSample.x, sum1.y), 1.0),
            g_afCascade2[1].textureMatrix).xy;
        value15 = condition12 ? transformed10 : value15;
        condition9 = condition12 ? true : false;
        value16 = condition12 ? transformed10 : value16;
    }
    float afAtlasTexture2W;
    if (condition9)
    {
        float4 afAtlasTexture2Sample = tex2Dlod(g_afAtlasSampler2Sampler, float4(value15, 0.0, 0.0));
        if (0.001 < value17)
        {
            afAtlasTexture2W = lerp(afAtlasTexture2Sample.w,
                tex2Dlod(g_afAtlasSampler2Sampler, float4(value16, 0.0, 0.0)).w, value17);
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
    float product3 = factor4 * factor4 * (3.0 - factor4 * 2.0) * (17.0 / g_tessFactorMax);
    float value18 = g_tessZoomMode ? 15.0 / (g_tessDistZoomDependency * (g_lodCameraPos.w - 1.0) + 1.0) : 15.0;
    output.sv_position0 = float4(sum1.x, atlasTilesHMSample.x, sum1.y, 1.0
        - min(saturate(vectorLength * g_tessDistanceRcp + value4), 1.0 - 1.0 / g_tessFactorMax));
    output.texcoord0 = product / input.texcoord3.w * factor + input.texcoord0.xy;
    output.texcoord1 = float4(sum10.x, sqrt(1.0 - min(dot(sum10, sum10), 1.0)), sum10.y, 1.0
        - saturate(value4 + ratio));
    output.texcoord2 = float3(product3, 1.0 - saturate(vectorLength / value18), (1.0 - saturate(value12 * 1.25))
        * value11);
    return output;
}

PS_OUTPUT fxo_entry13(VS_OUTPUT input, uniform int VtColorPassFilter, uniform bool VtIsReady,
    uniform bool VtSingleIndirectionTex, uniform bool VtUseSlowAndFastCaches)
{
    PS_OUTPUT output;
    output.sv_target0.w = 0.06666667;
    output.sv_target4 = 0.0;
    float factor, value22, vtAtlas2TextureX, dotProduct4;
    float2 product4, product5, value10, blended, vtSlowCacheAtlas2TextureXy, vtSlowCacheAtlas2TextureXy1, sum10;
    float3 gradientX1, gradientY2, product12, vtSlowCacheAtlas0TextureXyz, vtSlowCacheAtlas0TextureXyz1,
        vtAtlas1TextureXyw;
    float4 vtSlowCacheAtlas1TextureXyzw, vtSlowCacheAtlas1TextureXyzw1, blended1, vtAtlas2TextureSample,
        vtAtlas1TextureSample;
    if (VtIsReady)
    {
        float sum2, value4, value3;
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
                float value2 = floor(sum2);
                vtFrustum1IndirectionTextureXyzw = tex2Dlod(g_vtIndirectionTexture1Sampler, float4(sum, 0.0, value2));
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
                    float4(sum, 0.0, floor(sum2 - g_vtFrustum1Params.y)));
            }
            value3 = frac(abs(vtFrustum1IndirectionTextureXyzw.w));
            if (!VtUseSlowAndFastCaches)
            {
                value4 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            }
        }
        gradientX1 = ddx(input.texcoord2.xyz);
        gradientY2 = ddy(input.texcoord2.xyz);
        product12 = gradientX1 * gradientY2.zxy;
        float vtFrustum0IndirectionTextureZ;
        float2 sum1, gradientY1;
        float4 vtFrustum0IndirectionTextureSample;
        if (VtSingleIndirectionTex)
        {
            float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_vtFrustum0IndirectionTexMat).xy;
            sum1 = transformed1 - floor(transformed1);
            float2 product1 = transformed1 * g_vtFrustum0Params.x;
            gradientX = ddx(product1);
            gradientY1 = ddy(product1);
            float dotProduct2 = dot(gradientY1, gradientY1);
            float dotProduct3 = dot(gradientX, gradientX);
            sum2 = max(log2(max(dotProduct2, dotProduct3)) * 0.5, 0.0);
            if (VtColorPassFilter != 1)
            {
                sum2 -= min(sum2 - max(log2(min(dotProduct2, dotProduct3)) * 0.5, 0.0), VtColorPassFilter == 6 ? 1.0
                    : VtColorPassFilter == 7 ? 2.0 : VtColorPassFilter == 8 ? 3.0 : 4.0);
            }
            float value1 = floor(sum2);
            vtFrustum0IndirectionTextureSample = tex2Dlod(g_vtIndirectionTexture0Sampler, float4(sum1, 0.0, value1));
            value3 = frac(abs(vtFrustum0IndirectionTextureSample.w));
        }
        else
        {
            vtFrustum0IndirectionTextureZ = vtFrustum1IndirectionTextureXyzw.z;
        }
        if (VtSingleIndirectionTex)
        {
            vtFrustum0IndirectionTextureZ = vtFrustum0IndirectionTextureSample.z;
        }
        factor = saturate(frac((g_vtParams.x + 65536.0 - vtFrustum0IndirectionTextureZ) * 0.000015259022)
            * g_vtParams.y * g_vtParams.z);
        float2 value;
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
            {
                gradientY = gradientX;
            }
            else if (VtColorPassFilter != 1)
            {
                gradientY1 = gradientY;
                value = gradientX;
            }
            if (VtColorPassFilter != 1 && VtSingleIndirectionTex)
            {
                value = gradientY1;
            }
            else if (VtColorPassFilter == 1)
            {
                value22 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
            }
        }
        float product2;
        float2 value7, value9, product8, product11;
        if (VtColorPassFilter != 1)
        {
            product2 = value3 * 16.0;
            if (!VtUseSlowAndFastCaches)
            {
                float value5 = exp2(-product2);
                float2 product3 = value5 * g_vtAtlas0Params.xy;
                product4 = gradientX * product3;
                product5 = gradientY1 * product3;
                float2 product6 = value5 * g_vtAtlas1Params.xy;
                float2 product7 = value * product6;
                product8 = gradientY * product6;
                if (!VtSingleIndirectionTex)
                {
                    value7 = product7;
                }
                else
                {
                    value7 = product8;
                    product8 = product7;
                }
                float2 product9 = value5 * g_vtAtlas2Params.xy;
                float2 product10 = value * product9;
                product11 = gradientY * product9;
                if (!VtSingleIndirectionTex)
                {
                    value9 = product10;
                }
                else
                {
                    value9 = product11;
                    product11 = product10;
                }
            }
        }
        float2 value8, value11;
        if (!VtUseSlowAndFastCaches)
        {
            float value6;
            if (VtSingleIndirectionTex)
            {
                value6 = floor(abs(vtFrustum0IndirectionTextureSample.w));
            }
            else
            {
                value8 = value4 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value8 = value6 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value10 = value4 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value10 = value6 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            else
            {
                value11 = value4 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            }
            if (VtSingleIndirectionTex)
            {
                value11 = value6 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
            }
            if (VtColorPassFilter != 1)
            {
                blended = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, value8, value9, product11).xy,
                    tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, value8, value9, product11).xy, factor);
                blended1 = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, value11, value7, product8),
                    tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, value11, value7, product8), factor);
            }
        }
        else if (VtSingleIndirectionTex)
        {
            if (vtFrustum0IndirectionTextureSample.w < 0.0)
            {
                float value12 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float value13 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13));
                vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13)).xyz;
                vtSlowCacheAtlas2TextureXy = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                    float4(value12 * g_vtSlowCacheAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy, 0.0,
                    value13)).xy;
            }
            else
            {
                float value14 = floor(abs(vtFrustum0IndirectionTextureSample.w));
                float2 sum3 = value14 * g_vtAtlas0Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum4 = value14 * g_vtAtlas1Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float2 sum5 = value14 * g_vtAtlas2Params.xy * sum1 + vtFrustum0IndirectionTextureSample.xy;
                float value16;
                float2 product14, product15, product17, product18, product20, product21;
                if (VtColorPassFilter != 1)
                {
                    float value15 = exp2(-product2);
                    float2 product13 = value15 * g_vtAtlas0Params.xy;
                    product14 = gradientX * product13;
                    product15 = gradientY1 * product13;
                    float2 product16 = value15 * g_vtAtlas1Params.xy;
                    product17 = gradientX * product16;
                    product18 = gradientY1 * product16;
                    float2 product19 = value15 * g_vtAtlas2Params.xy;
                    product20 = gradientX * product19;
                    product21 = gradientY1 * product19;
                }
                else
                {
                    value16 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                    vtSlowCacheAtlas1TextureXyzw = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler,
                        float4(sum4, 0.0, value16));
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas1TextureXyzw = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum4, product17,
                        product18), tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum4, product17, product18), factor);
                }
                else
                {
                    vtSlowCacheAtlas0TextureXyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                        float4(sum3, 0.0, value16)).xyz;
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas0TextureXyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum3, product14,
                        product15).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum3, product14, product15).xyz,
                        factor);
                }
                else
                {
                    vtSlowCacheAtlas2TextureXy = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler,
                        float4(sum5, 0.0, value16)).xy;
                }
                if (VtColorPassFilter != 1)
                {
                    vtSlowCacheAtlas2TextureXy = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum5, product20,
                        product21).xy, tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum5, product20, product21).xy,
                        factor);
                }
            }
        }
        else if (vtFrustum1IndirectionTextureXyzw.w < 0.0)
        {
            float value17 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float value18 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
            vtSlowCacheAtlas1TextureXyzw1 = tex2Dlod(g_vtSlowCacheAtlas1TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18));
            vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtSlowCacheAtlas0TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18)).xyz;
            vtSlowCacheAtlas2TextureXy1 = tex2Dlod(g_vtSlowCacheAtlas2TextureSmlOrigSampler,
                float4(value17 * g_vtSlowCacheAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy, 0.0,
                value18)).xy;
        }
        else
        {
            float value19 = floor(abs(vtFrustum1IndirectionTextureXyzw.w));
            float2 sum6 = value19 * g_vtAtlas0Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum7 = value19 * g_vtAtlas1Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float2 sum8 = value19 * g_vtAtlas2Params.xy * sum + vtFrustum1IndirectionTextureXyzw.xy;
            float value21;
            float2 product23, product24, product26, product27, product29, product30;
            if (VtColorPassFilter != 1)
            {
                float value20 = exp2(-product2);
                float2 product22 = value20 * g_vtAtlas0Params.xy;
                product23 = gradientX * product22;
                product24 = gradientY * product22;
                float2 product25 = value20 * g_vtAtlas1Params.xy;
                product26 = gradientX * product25;
                product27 = gradientY * product25;
                float2 product28 = value20 * g_vtAtlas2Params.xy;
                product29 = gradientX * product28;
                product30 = gradientY * product28;
            }
            else
            {
                value21 = min(1.0 - factor + max(sum2 - value3 * 16.0, 0.0), 1.0);
                vtSlowCacheAtlas1TextureXyzw1 = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(sum7, 0.0, value21));
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas1TextureXyzw1 = lerp(tex2Dgrad(g_vtAtlas1TextureSmlOrigSampler, sum7, product26,
                    product27), tex2Dgrad(g_vtAtlas1TextureSmlShiftSampler, sum7, product26, product27), factor);
            }
            else
            {
                vtSlowCacheAtlas0TextureXyz1 = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler,
                    float4(sum6, 0.0, value21)).xyz;
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas0TextureXyz1 = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, sum6, product23,
                    product24).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, sum6, product23, product24).xyz,
                    factor);
            }
            else
            {
                vtSlowCacheAtlas2TextureXy1 = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(sum8, 0.0, value21)).xy;
            }
            if (VtColorPassFilter != 1)
            {
                vtSlowCacheAtlas2TextureXy1 = lerp(tex2Dgrad(g_vtAtlas2TextureSmlOrigSampler, sum8, product29,
                    product30).xy, tex2Dgrad(g_vtAtlas2TextureSmlShiftSampler, sum8, product29, product30).xy, factor);
            }
        }
        if (!VtUseSlowAndFastCaches)
        {
            if (VtColorPassFilter == 1)
            {
                vtAtlas2TextureSample = tex2Dlod(g_vtAtlas2TextureSmlOrigSampler, float4(value8, 0.0, value22));
                vtAtlas1TextureSample = tex2Dlod(g_vtAtlas1TextureSmlOrigSampler, float4(value11, 0.0, value22));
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
        float2 sum9 = vtAtlas1TextureXyw.yz * 2.0 - 1.0;
        dotProduct4 = dot(float3(sum9.yx, 1.0), float3(-sum9.yx, 1.0));
        sum10 = sqrt(max(dotProduct4, 0.0001)) * sum9 * 2.0 + 0.0;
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
                output.sv_target2.xyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler, float4(value10, 0.0, value22)).xyz;
            }
            else
            {
                output.sv_target2.xyz = lerp(tex2Dgrad(g_vtAtlas0TextureSmlOrigSampler, value10, product4,
                    product5).xyz, tex2Dgrad(g_vtAtlas0TextureSmlShiftSampler, value10, product4, product5).xyz,
                    factor);
            }
        }
        else if (!VtSingleIndirectionTex)
        {
            output.sv_target2.xyz = vtSlowCacheAtlas0TextureXyz1;
        }
    }
    else
    {
        output.sv_target2.xyz = tex2Dlod(g_vtAtlas0TextureSmlOrigSampler_1, float4(input.texcoord1, 0.0, 0.0)).xyz;
        output.sv_target2.w = 1.0;
    }
    if (VtIsReady)
    {
        output.sv_target2.w = g_simplifiedDeferredParams.terrainBakedShadowFactor * (vtAtlas2TextureX - 1.0) + 1.0;
        output.sv_target1 = float4(lerp(normalize(float3(sum10.y, dotProduct4 * 2.0 - 1.0, sum10.x)),
            normalize(gradientX1.yzx * gradientY2.zxy - product12.zxy), input.texcoord2.w) * 0.5 + 0.5, 1.0
            - vtAtlas1TextureXyw.x);
    }
    else
    {
        output.sv_target1 = float4(0.5, 1.0, 0.5, 0.0);
    }
    return output;
}


[domain("tri")]
fxo_tess_output_2 fxo_entry14(fxo_tess_patch_2 patchConstants, float3 domainLocation : SV_DomainLocation, const OutputPatch<fxo_tess_input_2, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    fxo_tess_output_2 stageVertex;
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
    float4 fxo_cb_0[129];
    fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_cb_0[1] = float4(g_afAtlasTexture0DRRParams.x, g_afAtlasTexture0DRRParams.y, g_afAtlasTexture0DRRParams.z, g_afAtlasTexture0DRRParams.w);
    fxo_cb_0[2] = float4(g_afAtlasTexture1DRRParams.x, g_afAtlasTexture1DRRParams.y, g_afAtlasTexture1DRRParams.z, g_afAtlasTexture1DRRParams.w);
    fxo_cb_0[3] = float4(g_afAtlasTexture2DRRParams.x, g_afAtlasTexture2DRRParams.y, g_afAtlasTexture2DRRParams.z, g_afAtlasTexture2DRRParams.w);
    fxo_cb_0[4] = float4(g_afAtlasTexture3DRRParams.x, g_afAtlasTexture3DRRParams.y, g_afAtlasTexture3DRRParams.z, g_afAtlasTexture3DRRParams.w);
    fxo_cb_0[5] = float4(g_afAtlasTexturePrevFrame0DRRParams.x, g_afAtlasTexturePrevFrame0DRRParams.y, g_afAtlasTexturePrevFrame0DRRParams.z, g_afAtlasTexturePrevFrame0DRRParams.w);
    fxo_cb_0[6] = float4(g_afAtlasTexturePrevFrame1DRRParams.x, g_afAtlasTexturePrevFrame1DRRParams.y, g_afAtlasTexturePrevFrame1DRRParams.z, g_afAtlasTexturePrevFrame1DRRParams.w);
    fxo_cb_0[7] = float4(g_afAtlasTexturePrevFrame2DRRParams.x, g_afAtlasTexturePrevFrame2DRRParams.y, g_afAtlasTexturePrevFrame2DRRParams.z, g_afAtlasTexturePrevFrame2DRRParams.w);
    fxo_cb_0[8] = float4(g_afAtlasTexturePrevFrame3DRRParams.x, g_afAtlasTexturePrevFrame3DRRParams.y, g_afAtlasTexturePrevFrame3DRRParams.z, g_afAtlasTexturePrevFrame3DRRParams.w);
    fxo_cb_0[9] = float4(g_vtHeightMapFrustum0IndirectionTexMat[0][0], g_vtHeightMapFrustum0IndirectionTexMat[0][1], g_vtHeightMapFrustum0IndirectionTexMat[0][2], g_vtHeightMapFrustum0IndirectionTexMat[0][3]);
    fxo_cb_0[10] = float4(g_vtHeightMapFrustum0IndirectionTexMat[1][0], g_vtHeightMapFrustum0IndirectionTexMat[1][1], g_vtHeightMapFrustum0IndirectionTexMat[1][2], g_vtHeightMapFrustum0IndirectionTexMat[1][3]);
    fxo_cb_0[11] = float4(g_vtHeightMapFrustum0IndirectionTexMat[2][0], g_vtHeightMapFrustum0IndirectionTexMat[2][1], g_vtHeightMapFrustum0IndirectionTexMat[2][2], g_vtHeightMapFrustum0IndirectionTexMat[2][3]);
    fxo_cb_0[12] = float4(g_vtHeightMapFrustum0IndirectionTexMat[3][0], g_vtHeightMapFrustum0IndirectionTexMat[3][1], g_vtHeightMapFrustum0IndirectionTexMat[3][2], g_vtHeightMapFrustum0IndirectionTexMat[3][3]);
    fxo_cb_0[13] = float4(g_vtHeightMapFrustum0Params.x, g_vtHeightMapFrustum0Params.y, g_vtHeightMapFrustum0Params.z, g_vtHeightMapFrustum0Params.w);
    fxo_cb_0[14] = float4(g_vtHeightMapAtlas0Params.x, g_vtHeightMapAtlas0Params.y, g_vtHeightMapAtlas0Params.z, g_vtHeightMapAtlas0Params.w);
    fxo_cb_0[15] = float4(g_vtDisplacementFadeParams.x, g_vtDisplacementFadeParams.y, g_vtDisplacementFadeParams.z, g_vtDisplacementFadeParams.w);
    fxo_cb_0[16] = float4(g_vtHeightMapFrustum0IndirectionTextureDRRParams.x, g_vtHeightMapFrustum0IndirectionTextureDRRParams.y, g_vtHeightMapFrustum0IndirectionTextureDRRParams.z, g_vtHeightMapFrustum0IndirectionTextureDRRParams.w);
    fxo_cb_0[17] = float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w);
    fxo_cb_0[18] = float4(asfloat((g_hasHoles) ? 0xffffffffu : 0u), g_cameraTarget.x, g_cameraTarget.y, g_cameraTarget.z);
    fxo_cb_0[19] = float4(g_terrainScale, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[20] = float4(g_terrainDataVS.terrainBounds.x, g_terrainDataVS.terrainBounds.y, g_terrainDataVS.terrainBounds.z, g_terrainDataVS.terrainBounds.w);
    fxo_cb_0[21] = float4(g_terrainDataVS.terrainBoundsSlopeOffset.x, g_terrainDataVS.terrainBoundsSlopeOffset.y, g_terrainDataVS.terrainBoundsSlopeOffset.z, g_terrainDataVS.terrainBoundsSlopeOffset.w);
    fxo_cb_0[22] = float4(g_terrainDataVS.texLodDists.x, g_terrainDataVS.texLodDists.y, g_terrainDataVS.texLodDists.z, g_terrainDataVS.texLodDists.w);
    fxo_cb_0[23] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[24] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[25] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[26] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[27] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[28] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[29] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[30] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[31] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[32] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[33] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[34] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[35] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[36] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[37] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[38] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[39] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[40] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[41] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[42] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[43] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[44] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[45] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[46] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[47] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[48] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[49] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[50] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[51] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[52] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[53] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[54] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[55] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[56] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[57] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[58] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[59] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[60] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[61] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[62] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[63] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[64] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[65] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[66] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[67] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[68] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[69] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[70] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[71] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[72] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[73] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[74] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[75] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[76] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[77] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[78] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[79] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[80] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[81] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[82] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[83] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[84] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[85] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[86] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[87] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[88] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[89] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[90] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[91] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[92] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[93] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[94] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[95] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[96] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[97] = float4(g_blockResolution, g_blockAtlasIdx, 0.0f, 0.0f);
    fxo_cb_0[98] = float4(g_blockLodParams.x, g_blockLodParams.y, g_blockLodParams.z, g_blockLodParams.w);
    fxo_cb_0[99] = float4(g_lodBias, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[100] = float4(g_albedoGlossAvg.x, g_albedoGlossAvg.y, g_albedoGlossAvg.z, g_albedoGlossAvg.w);
    fxo_cb_0[101] = float4(g_albedoGlossMacroAvg.x, g_albedoGlossMacroAvg.y, g_albedoGlossMacroAvg.z, g_albedoGlossMacroAvg.w);
    fxo_cb_0[102] = float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist);
    fxo_cb_0[103] = float4(asfloat((g_tessZoomMode) ? 0xffffffffu : 0u), g_tessDistZoomDependency, 0.0f, 0.0f);
    fxo_cb_0[104] = float4(g_tessFrustum[0][0], g_tessFrustum[0][1], g_tessFrustum[0][2], g_tessFrustum[0][3]);
    fxo_cb_0[105] = float4(g_tessFrustum[1][0], g_tessFrustum[1][1], g_tessFrustum[1][2], g_tessFrustum[1][3]);
    fxo_cb_0[106] = float4(g_tessFrustum[2][0], g_tessFrustum[2][1], g_tessFrustum[2][2], g_tessFrustum[2][3]);
    fxo_cb_0[107] = float4(g_tessFrustum[3][0], g_tessFrustum[3][1], g_tessFrustum[3][2], g_tessFrustum[3][3]);
    fxo_cb_0[108] = float4(g_fakeShadowsParams.x, g_fakeShadowsParams.y, g_fakeShadowsParams.z, g_fakeShadowsParams.w);
    fxo_cb_0[109] = float4(g_cascadeTransitionRange, asfloat((g_dxt1FormatGlobalAM) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_cb_0[110] = float4(g_cascadeDesc[0].bound.x, g_cascadeDesc[0].bound.y, g_cascadeDesc[0].bound.z, g_cascadeDesc[0].bound.w);
    fxo_cb_0[111] = float4(g_cascadeDesc[0].tileScale.x, g_cascadeDesc[0].tileScale.y, g_cascadeDesc[0].tileScale.z, g_cascadeDesc[0].tileScale.w);
    fxo_cb_0[112] = float4(g_cascadeDesc[1].bound.x, g_cascadeDesc[1].bound.y, g_cascadeDesc[1].bound.z, g_cascadeDesc[1].bound.w);
    fxo_cb_0[113] = float4(g_cascadeDesc[1].tileScale.x, g_cascadeDesc[1].tileScale.y, g_cascadeDesc[1].tileScale.z, g_cascadeDesc[1].tileScale.w);
    fxo_cb_0[114] = float4(asfloat(g_cascadesCount), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[115] = float4(g_cascadeTMSize.x, g_cascadeTMSize.y, g_cascadeTMSize.z, g_cascadeTMSize.w);
    fxo_cb_0[116] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[117] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[118] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[119] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[120] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[121] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[122] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[123] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[124] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[125] = float4(0.0f, 0.0f, 0.0f, 0.0f);
    fxo_cb_0[126] = float4(asfloat((g_enableLocalAdaptiveDetalization) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[127] = float4(g_hizTextureDRRParams.x, g_hizTextureDRRParams.y, g_hizTextureDRRParams.z, g_hizTextureDRRParams.w);
    fxo_cb_0[128] = float4(g_hizParams.x, g_hizParams.y, g_hizParams.z, g_hizParams.w);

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

    precise float4 fxo_tmp_precise_s1 = (domainPoint.xxxx * v1[0].xyzx);
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    precise float4 fxo_tmp_precise_s3 = (domainPoint.yyyy * v1[1].xyzx);
    uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
    precise float4 fxo_tmp_precise_s5 = (asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    precise float4 fxo_tmp_precise_s7 = (domainPoint.zzzz * v1[2].xyzx);
    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
    precise float4 fxo_tmp_precise_s9 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).z, asuint(fxo_tmp_ssa_s8).x)));
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    uint fxo_tmp_expr_s11 = asuint(fxo_tmp_ssa_s10).y;
    precise float4 fxo_tmp_precise_s12 = (asfloat(uint4(fxo_tmp_expr_s11, fxo_tmp_expr_s11, fxo_tmp_expr_s11, fxo_tmp_expr_s11)) * float4(g_vtHeightMapFrustum0IndirectionTexMat[1][0], g_vtHeightMapFrustum0IndirectionTexMat[1][1], g_vtHeightMapFrustum0IndirectionTexMat[1][2], g_vtHeightMapFrustum0IndirectionTexMat[1][3]));
    uint fxo_tmp_expr_s13 = asuint(fxo_tmp_ssa_s10).x;
    precise float4 fxo_tmp_precise_s14 = mad(asfloat(uint4(fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13)), float4(g_vtHeightMapFrustum0IndirectionTexMat[0][0], g_vtHeightMapFrustum0IndirectionTexMat[0][1], g_vtHeightMapFrustum0IndirectionTexMat[0][2], g_vtHeightMapFrustum0IndirectionTexMat[0][3]), fxo_tmp_precise_s12);
    uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s10).z;
    precise float4 fxo_tmp_precise_s16 = mad(asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)), float4(g_vtHeightMapFrustum0IndirectionTexMat[2][0], g_vtHeightMapFrustum0IndirectionTexMat[2][1], g_vtHeightMapFrustum0IndirectionTexMat[2][2], g_vtHeightMapFrustum0IndirectionTexMat[2][3]), fxo_tmp_precise_s14);
    precise float4 fxo_tmp_precise_s17 = (fxo_tmp_precise_s16 + float4(g_vtHeightMapFrustum0IndirectionTexMat[3][0], g_vtHeightMapFrustum0IndirectionTexMat[3][1], g_vtHeightMapFrustum0IndirectionTexMat[3][2], g_vtHeightMapFrustum0IndirectionTexMat[3][3]));
    uint4 fxo_tmp_ssa_s18 = asuint((floor(fxo_tmp_precise_s17.xyxx)));
    precise float4 fxo_tmp_precise_s19 = (fxo_tmp_precise_s17.xyxx + (-asfloat(uint4(fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.x))));
    uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
    r0.xyz = asuint(fxo_tmp_ssa_s10).xyz;
    r1.xy = asuint(fxo_tmp_ssa_s20).xy;
    r1.zw = asuint(fxo_tmp_precise_s17).zw;
    r2.xy = fxo_tmp_ssa_s18.xy;
    r2.xy = asuint((saturate(asfloat(r1.zwzz)))).xy;
    float4 fxo_tmp_expr_s21 = asfloat(r1.zzzw);
    float4 fxo_tmp_expr_s22 = asfloat(r2.xxxy);
    bool4 fxo_tmp_expr_s23 = (fxo_tmp_expr_s21 == fxo_tmp_expr_s22);
    float4 fxo_tmp_expr_s24 = asfloat((fxo_tmp_expr_s23) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_expr_s24);
    uint4 fxo_tmp_ssa_s26 = asuint(asfloat(((asfloat(r1.zzzw) == asfloat(r2.xxxy))) ? 0xffffffffu : 0u));
    r0.w = (uint4(fxo_tmp_expr_s25.w, fxo_tmp_expr_s25.w, fxo_tmp_expr_s25.w, fxo_tmp_expr_s25.w) & uint4(fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z)).w;
    r1.zw = fxo_tmp_ssa_s26.zw;
    if (asuint((r0.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s156 = (domainPoint.yyyy * v3[1].xxxx);
        uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
        r0.w = fxo_tmp_ssa_s157.w;
        precise float4 fxo_tmp_precise_s158 = mad(v3[0].xxxx, domainPoint.xxxx, asfloat(r0.wwww));
        uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
        r0.w = fxo_tmp_ssa_s159.w;
        precise float4 fxo_tmp_precise_s160 = mad(v3[2].xxxx, domainPoint.zzzz, asfloat(r0.wwww));
        uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
        r0.w = fxo_tmp_ssa_s161.w;
        precise float4 fxo_tmp_precise_s162 = ((17.0f).xxxx / float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).zzzz);
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        r1.z = fxo_tmp_ssa_s163.z;
        precise float4 fxo_tmp_precise_s164 = (asfloat(r0.wwww) / asfloat(r1.zzzz));
        uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
        r0.w = fxo_tmp_ssa_s165.w;
        precise float4 fxo_tmp_precise_s166 = (asfloat(r0.wwww) * asfloat(r0.wwww));
        uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
        r0.w = fxo_tmp_ssa_s167.w;
        precise float4 fxo_tmp_precise_s168 = mad(asfloat(r0.wwww), (-3.0f).xxxx, (3.0f).xxxx);
        uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
        r0.w = fxo_tmp_ssa_s169.w;
        r0.w = asuint((asuint(float4(asfloat((g_enableLocalAdaptiveDetalization) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).w;
        r2.xyzw = asuint((tex2Dlod(g_vtHeightMapIndirectionTexture0Sampler, float4(asfloat(r1.xyxx).xy, 0.0f, asfloat(r0.wwww).x)).xyzw)).xyzw;
    }
    else {
        r2.xyzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
    }
    r0.w = asuint(asfloat(((asfloat(r2.wwww) != (0.0f).xxxx)) ? 0xffffffffu : 0u)).w;
    if (asuint((r0.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s170 = (float4(g_vtParams.x, g_vtParams.y, g_vtParams.z, g_vtParams.w).xxxx + (65536.0f).xxxx);
        uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
        r0.w = fxo_tmp_ssa_s171.w;
        precise float4 fxo_tmp_precise_s172 = ((-asfloat(r2.zzzz)) + asfloat(r0.wwww));
        uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
        r0.w = fxo_tmp_ssa_s173.w;
        precise float4 fxo_tmp_precise_s174 = (asfloat(r0.wwww) * (1.5259022e-05f).xxxx);
        uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
        r0.w = fxo_tmp_ssa_s175.w;
        r0.w = asuint((frac(asfloat(r0.wwww)))).w;
        precise float4 fxo_tmp_precise_s176 = (asfloat(r0.wwww) * float4(g_vtParams.x, g_vtParams.y, g_vtParams.z, g_vtParams.w).zzzz);
        uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
        r0.w = fxo_tmp_ssa_s177.w;
        precise float4 fxo_tmp_precise_s178 = saturate((asfloat(r0.wwww) * (3e+05f).xxxx));
        uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
        r0.w = fxo_tmp_ssa_s179.w;
        r1.z = asuint((floor(abs(asfloat(r2.wwww))))).z;
        precise float4 fxo_tmp_precise_s180 = (asfloat(r1.zzzz) * float4(g_vtHeightMapAtlas0Params.x, g_vtHeightMapAtlas0Params.y, g_vtHeightMapAtlas0Params.z, g_vtHeightMapAtlas0Params.w).xxxy);
        uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
        r1.zw = fxo_tmp_ssa_s181.zw;
        precise float4 fxo_tmp_precise_s182 = mad(asfloat(r1.zwzz), asfloat(r1.xyxx), asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
        r1.xy = fxo_tmp_ssa_s183.xy;
        r1.xyz = asuint((tex2Dlod(g_vtHeightMapAtlas0TextureSmlOrigSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xywz)).xyz;
        precise float4 fxo_tmp_precise_s184 = (asfloat(r1.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
        r1.xyz = fxo_tmp_ssa_s185.xyz;
        precise float4 fxo_tmp_precise_s186 = mad(asfloat(r0.wwww), asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
        r1.xyz = fxo_tmp_ssa_s187.xyz;
    }
    else {
        r1.xyz = asuint((float4(0.5f, 0.5f, 0.5f, 0.0f))).xyz;
    }
    precise float4 fxo_tmp_precise_s27 = mad(asfloat(r1.xxyx), float4(2.0f, 0.0f, 2.0f, 0.0f), float4(-1.0f, 0.0f, -1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
    uint4 fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28);
    uint4 fxo_tmp_expr_s30 = uint4(fxo_tmp_expr_s29.x, fxo_tmp_expr_s29.z, fxo_tmp_expr_s29.x, fxo_tmp_expr_s29.x);
    float4 fxo_tmp_expr_s31 = asfloat(fxo_tmp_expr_s30);
    float4 fxo_tmp_expr_s32 = dot(fxo_tmp_expr_s31.xy, fxo_tmp_expr_s31.xy).xxxx;
    uint4 fxo_tmp_ssa_s33 = asuint((min(asfloat(uint4(asuint(fxo_tmp_expr_s32).w, asuint(fxo_tmp_expr_s32).w, asuint(fxo_tmp_expr_s32).w, asuint(fxo_tmp_expr_s32).w)), (1.0f).xxxx)));
    precise float4 fxo_tmp_precise_s34 = ((-asfloat(uint4(fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w, fxo_tmp_ssa_s33.w))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
    uint4 fxo_tmp_ssa_s36 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_ssa_s35).w, asuint(fxo_tmp_ssa_s35).w, asuint(fxo_tmp_ssa_s35).w, asuint(fxo_tmp_ssa_s35).w)))));
    precise float4 fxo_tmp_precise_s37 = mad(asfloat(r1.zzzz), (2.0f).xxxx, (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    precise float4 fxo_tmp_precise_s39 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) * float4(g_afCascade1[0].cullMatrix[1][0], g_afCascade1[0].cullMatrix[1][1], g_afCascade1[0].cullMatrix[1][2], g_afCascade1[0].cullMatrix[1][3]).xywx);
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    precise float4 fxo_tmp_precise_s41 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_afCascade1[0].cullMatrix[0][0], g_afCascade1[0].cullMatrix[0][1], g_afCascade1[0].cullMatrix[0][2], g_afCascade1[0].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).x)));
    uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
    precise float4 fxo_tmp_precise_s43 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_afCascade1[0].cullMatrix[2][0], g_afCascade1[0].cullMatrix[2][1], g_afCascade1[0].cullMatrix[2][2], g_afCascade1[0].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).x)));
    uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
    precise float4 fxo_tmp_precise_s45 = (asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).z, asuint(fxo_tmp_ssa_s44).x)) + float4(g_afCascade1[0].cullMatrix[3][0], g_afCascade1[0].cullMatrix[3][1], g_afCascade1[0].cullMatrix[3][2], g_afCascade1[0].cullMatrix[3][3]).xywx);
    uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
    uint4 fxo_tmp_expr_s47 = asuint(fxo_tmp_ssa_s46);
    precise float4 fxo_tmp_precise_s48 = (asfloat(uint4(fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.x, fxo_tmp_expr_s47.y)) / asfloat(uint4(fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.z, fxo_tmp_expr_s47.z)));
    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
    uint4 fxo_expr_13 = asuint(fxo_tmp_ssa_s49);
    uint fxo_expr_14 = fxo_expr_13.z;
    uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_13.w, fxo_expr_14, fxo_expr_14);
    float4 fxo_expr_16 = asfloat(fxo_expr_15);
    bool4 fxo_expr_17 = (fxo_expr_16 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
    float4 fxo_expr_18 = asfloat((fxo_expr_17) ? 0xffffffffu : 0u);
    uint4 fxo_expr_19 = asuint(fxo_expr_18);
    uint4 fxo_expr_20 = asuint(fxo_tmp_ssa_s49);
    uint fxo_expr_21 = fxo_expr_20.z;
    uint4 fxo_expr_22 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_20.w);
    float4 fxo_expr_23 = asfloat(fxo_expr_22);
    bool4 fxo_expr_24 = (float4(0.0f, 0.0f, 1.0f, 1.0f) >= fxo_expr_23);
    float4 fxo_expr_25 = asfloat((fxo_expr_24) ? 0xffffffffu : 0u);
    uint4 fxo_expr_26 = asuint(fxo_expr_25);
    uint4 fxo_expr_27 = uint4(fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y);
    uint4 fxo_expr_28 = uint4(fxo_expr_19.x, fxo_expr_19.x, fxo_expr_19.x, fxo_expr_19.x);
    uint4 fxo_expr_29 = (fxo_expr_27 & fxo_expr_28);
    uint4 fxo_expr_30 = uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w);
    uint4 fxo_expr_31 = uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z);
    uint4 fxo_expr_32 = (fxo_expr_30 & fxo_expr_31);
    precise float4 fxo_tmp_precise_s68 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) * float4(g_afCascade1[0].textureMatrix[1][0], g_afCascade1[0].textureMatrix[1][1], g_afCascade1[0].textureMatrix[1][2], g_afCascade1[0].textureMatrix[1][3]).xxxy);
    uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
    precise float4 fxo_tmp_precise_s70 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_afCascade1[0].textureMatrix[0][0], g_afCascade1[0].textureMatrix[0][1], g_afCascade1[0].textureMatrix[0][2], g_afCascade1[0].textureMatrix[0][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s69).z, asuint(fxo_tmp_ssa_s69).z, asuint(fxo_tmp_ssa_s69).z, asuint(fxo_tmp_ssa_s69).w)));
    uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
    precise float4 fxo_tmp_precise_s72 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_afCascade1[0].textureMatrix[2][0], g_afCascade1[0].textureMatrix[2][1], g_afCascade1[0].textureMatrix[2][2], g_afCascade1[0].textureMatrix[2][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s71).z, asuint(fxo_tmp_ssa_s71).z, asuint(fxo_tmp_ssa_s71).z, asuint(fxo_tmp_ssa_s71).w)));
    uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
    precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(asuint(fxo_tmp_ssa_s73).z, asuint(fxo_tmp_ssa_s73).w, asuint(fxo_tmp_ssa_s73).z, asuint(fxo_tmp_ssa_s73).z)) + float4(g_afCascade1[0].textureMatrix[3][0], g_afCascade1[0].textureMatrix[3][1], g_afCascade1[0].textureMatrix[3][2], g_afCascade1[0].textureMatrix[3][3]).xyxx);
    uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
    uint4 fxo_expr_33 = uint4(fxo_expr_29.w, fxo_expr_29.w, fxo_expr_29.w, fxo_expr_29.w);
    uint4 fxo_expr_34 = uint4(fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z);
    uint4 fxo_expr_35 = (fxo_expr_33 & fxo_expr_34);
    uint4 fxo_ssa_562_0 = ((uint4)(~asuint(uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w))));
    r0.w = (uint4(fxo_expr_29.w, fxo_expr_29.w, fxo_expr_29.w, fxo_expr_29.w) & uint4(fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z)).w;
    r1.x = asuint(fxo_tmp_ssa_s38).x;
    r1.zw = asuint(fxo_tmp_ssa_s73).zw;
    r2.x = asuint(fxo_tmp_ssa_s28).x;
    r2.y = fxo_tmp_ssa_s36.y;
    r2.z = asuint(fxo_tmp_ssa_s28).z;
    r3.xy = asuint(fxo_tmp_ssa_s75).xy;
    r3.z = fxo_ssa_562_0.z;
    if (asuint((r0.wwww).x) == 0u) {
        precise float4 fxo_tmp_precise_s188 = (asfloat(r0.yyyy) * float4(g_afCascade1[1].cullMatrix[1][0], g_afCascade1[1].cullMatrix[1][1], g_afCascade1[1].cullMatrix[1][2], g_afCascade1[1].cullMatrix[1][3]).xywx);
        uint4 fxo_tmp_ssa_s189 = asuint((fxo_tmp_precise_s188));
        r4.xyz = fxo_tmp_ssa_s189.xyz;
        precise float4 fxo_tmp_precise_s190 = mad(asfloat(r0.xxxx), float4(g_afCascade1[1].cullMatrix[0][0], g_afCascade1[1].cullMatrix[0][1], g_afCascade1[1].cullMatrix[0][2], g_afCascade1[1].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
        r4.xyz = fxo_tmp_ssa_s191.xyz;
        precise float4 fxo_tmp_precise_s192 = mad(asfloat(r0.zzzz), float4(g_afCascade1[1].cullMatrix[2][0], g_afCascade1[1].cullMatrix[2][1], g_afCascade1[1].cullMatrix[2][2], g_afCascade1[1].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
        r4.xyz = fxo_tmp_ssa_s193.xyz;
        precise float4 fxo_tmp_precise_s194 = (asfloat(r4.xyzx) + float4(g_afCascade1[1].cullMatrix[3][0], g_afCascade1[1].cullMatrix[3][1], g_afCascade1[1].cullMatrix[3][2], g_afCascade1[1].cullMatrix[3][3]).xywx);
        uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
        r4.xyz = fxo_tmp_ssa_s195.xyz;
        precise float4 fxo_tmp_precise_s196 = (asfloat(r4.xxxy) / asfloat(r4.zzzz));
        uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
        r1.zw = fxo_tmp_ssa_s197.zw;
        r4.xy = asuint((asfloat(((asfloat(r1.zwzz) >= float4(-1.0f, -1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
        r0.w = ((r4.yyyy & r4.xxxx)).w;
        r1.zw = asuint((asfloat(((float4(0.0f, 0.0f, 1.0f, 1.0f) >= asfloat(r1.zzzw))) ? 0xffffffffu : 0u))).zw;
        r1.z = ((r1.wwww & r1.zzzz)).z;
        r0.w = ((r0.wwww & r1.zzzz)).w;
        precise float4 fxo_tmp_precise_s198 = (asfloat(r0.yyyy) * float4(g_afCascade1[1].textureMatrix[1][0], g_afCascade1[1].textureMatrix[1][1], g_afCascade1[1].textureMatrix[1][2], g_afCascade1[1].textureMatrix[1][3]).xxxy);
        uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
        r1.zw = fxo_tmp_ssa_s199.zw;
        precise float4 fxo_tmp_precise_s200 = mad(asfloat(r0.xxxx), float4(g_afCascade1[1].textureMatrix[0][0], g_afCascade1[1].textureMatrix[0][1], g_afCascade1[1].textureMatrix[0][2], g_afCascade1[1].textureMatrix[0][3]).xxxy, asfloat(r1.zzzw));
        uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
        r1.zw = fxo_tmp_ssa_s201.zw;
        precise float4 fxo_tmp_precise_s202 = mad(asfloat(r0.zzzz), float4(g_afCascade1[1].textureMatrix[2][0], g_afCascade1[1].textureMatrix[2][1], g_afCascade1[1].textureMatrix[2][2], g_afCascade1[1].textureMatrix[2][3]).xxxy, asfloat(r1.zzzw));
        uint4 fxo_tmp_ssa_s203 = asuint((fxo_tmp_precise_s202));
        r1.zw = fxo_tmp_ssa_s203.zw;
        precise float4 fxo_tmp_precise_s204 = (asfloat(r1.zwzz) + float4(g_afCascade1[1].textureMatrix[3][0], g_afCascade1[1].textureMatrix[3][1], g_afCascade1[1].textureMatrix[3][2], g_afCascade1[1].textureMatrix[3][3]).xyxx);
        uint4 fxo_tmp_ssa_s205 = asuint((fxo_tmp_precise_s204));
        r4.xy = fxo_tmp_ssa_s205.xy;
        r4.z = asuint(((asfloat(1u)).xxxx)).z;
        r3.z = asuint(((asfloat(4294967295u)).xxxx)).z;
        r3.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzx) : asfloat(r3.xyzx))).xyz;
    }
    r0.w = asuint(asfloat(((asint(r3.zzzz) >= asint((0u).xxxx))) ? 0xffffffffu : 0u)).w;
    if (asuint((r0.wwww).x) != 0u) {
        r1.z = asuint((tex2Dlod(g_afAtlasSampler1Sampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yzxw)).z;
    }
    uint4 fxo_tmp_expr_s80 = (r0.wwww & (1065353216u).xxxx);
    precise float4 fxo_tmp_precise_s81 = (asfloat(uint4(fxo_tmp_expr_s80.w, fxo_tmp_expr_s80.w, fxo_tmp_expr_s80.w, fxo_tmp_expr_s80.w)) * float4(g_afElementsMask[7], 0.0f, 0.0f, 0.0f).xxxx);
    uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
    precise float4 fxo_tmp_precise_s83 = saturate((asfloat(uint4((r0.wwww & r1.zzzz).z, (r0.wwww & r1.zzzz).z, (r0.wwww & r1.zzzz).z, (r0.wwww & r1.zzzz).z)) * (1.25f).xxxx));
    uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
    precise float4 fxo_tmp_precise_s85 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).y))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
    precise float4 fxo_tmp_precise_s87 = (asfloat(uint4(asuint(fxo_tmp_ssa_s86).w, asuint(fxo_tmp_ssa_s86).w, asuint(fxo_tmp_ssa_s86).w, asuint(fxo_tmp_ssa_s86).w)) * asfloat(uint4(r1.x, r1.x, r1.x, r1.x)));
    uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
    uint4 fxo_tmp_expr_s89 = uint4(r1.x, r1.x, r1.x, r1.x);
    bool4 fxo_tmp_expr_s90 = ((0.0f).xxxx < asfloat(fxo_tmp_expr_s89));
    float4 fxo_tmp_expr_s91 = asfloat((fxo_tmp_expr_s90) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s92 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s91).z, asuint(fxo_tmp_expr_s91).z, asuint(fxo_tmp_expr_s91).z, asuint(fxo_tmp_expr_s91).z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s88).w, asuint(fxo_tmp_ssa_s88).w, asuint(fxo_tmp_ssa_s88).w, asuint(fxo_tmp_ssa_s88).w)) : asfloat(uint4(r1.x, r1.x, r1.x, r1.x))));
    uint4 fxo_tmp_ssa_s93 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_expr_s94 = asuint(fxo_tmp_ssa_s82);
    uint4 fxo_tmp_expr_s95 = uint4(fxo_tmp_expr_s94.w, fxo_tmp_expr_s94.w, fxo_tmp_expr_s94.w, fxo_tmp_expr_s94.w);
    bool4 fxo_tmp_expr_s96 = (float4(0.0f, 0.0f, 0.0f, 0.0f) != asfloat(fxo_tmp_expr_s95));
    float4 fxo_tmp_expr_s97 = asfloat((fxo_tmp_expr_s96) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s98 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s97).w, asuint(fxo_tmp_expr_s97).w, asuint(fxo_tmp_expr_s97).w, asuint(fxo_tmp_expr_s97).w))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s92.x, asuint(fxo_tmp_ssa_s84).y, fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x)) : asfloat(uint4(r1.x, fxo_tmp_ssa_s93.y, r1.x, r1.x))));
    precise float4 fxo_tmp_precise_s99 = (asfloat(uint4(fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x)) * float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww);
    uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
    uint4 fxo_tmp_ssa_s101 = asuint((asfloat(((float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).xxxx < asfloat(uint4(asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w)))) ? 0xffffffffu : 0u)));
    precise float4 fxo_tmp_precise_s102 = mad(asfloat(uint4(fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x)), float4(g_tessDistanceRcp, g_tessScreenSize, g_tessFactorMax, g_tessDisplaceDist).wwww, (-float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).xxxx));
    uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
    precise float4 fxo_tmp_precise_s104 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).x)), float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).zzzz, float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).xxxx);
    uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
    uint4 fxo_tmp_ssa_s106 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s101.z, fxo_tmp_ssa_s101.z, fxo_tmp_ssa_s101.z, fxo_tmp_ssa_s101.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w))));
    uint4 fxo_tmp_ssa_s107 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x)) < float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).yyyy)) ? 0xffffffffu : 0u)));
    precise float4 fxo_tmp_precise_s108 = (asfloat(uint4(fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x)) + (-float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).yyyy));
    uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
    precise float4 fxo_tmp_precise_s110 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s109).w, asuint(fxo_tmp_ssa_s109).w, asuint(fxo_tmp_ssa_s109).w, asuint(fxo_tmp_ssa_s109).w)), float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).wwww, float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w).yyyy);
    uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
    uint4 fxo_tmp_ssa_s112 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s107.z, fxo_tmp_ssa_s107.z, fxo_tmp_ssa_s107.z, fxo_tmp_ssa_s107.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s111).w, asuint(fxo_tmp_ssa_s111).w, asuint(fxo_tmp_ssa_s111).w, asuint(fxo_tmp_ssa_s111).w)) : asfloat(uint4(fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x, fxo_tmp_ssa_s106.x))));
    uint4 fxo_tmp_ssa_s113 = asuint((asuint(float4(asfloat((g_tessZoomMode) ? 0xffffffffu : 0u), g_tessDistZoomDependency, 0.0f, 0.0f).xxxx) != 0u ? asfloat(uint4(fxo_tmp_ssa_s112.x, fxo_tmp_ssa_s112.x, fxo_tmp_ssa_s112.x, fxo_tmp_ssa_s112.x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w, asuint(fxo_tmp_ssa_s100).w))));
    precise float4 fxo_tmp_precise_s114 = (domainPoint.yyyy * v2[1].wwww);
    uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
    precise float4 fxo_tmp_precise_s116 = mad(v2[0].wwww, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).x)));
    uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
    precise float4 fxo_tmp_precise_s118 = mad(v2[2].wwww, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s117).x, asuint(fxo_tmp_ssa_s117).x, asuint(fxo_tmp_ssa_s117).x, asuint(fxo_tmp_ssa_s117).x)));
    uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
    precise float4 fxo_tmp_precise_s120 = (asfloat(uint4(fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s119).x, asuint(fxo_tmp_ssa_s119).x, asuint(fxo_tmp_ssa_s119).x, asuint(fxo_tmp_ssa_s119).x)));
    uint4 fxo_tmp_ssa_s121 = asuint((fxo_tmp_precise_s120));
    precise float4 fxo_tmp_precise_s122 = mad(asfloat(r2.xxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s121).w, asuint(fxo_tmp_ssa_s121).w, asuint(fxo_tmp_ssa_s121).w, asuint(fxo_tmp_ssa_s121).w)), asfloat(uint4(r0.x, r0.x, r0.y, r0.z)));
    uint4 fxo_tmp_ssa_s123 = asuint((fxo_tmp_precise_s122));
    precise float4 fxo_tmp_precise_s124 = (asfloat(uint4(asuint(fxo_tmp_ssa_s123).z, asuint(fxo_tmp_ssa_s123).z, asuint(fxo_tmp_ssa_s123).z, asuint(fxo_tmp_ssa_s123).z)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
    precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s123).x, asuint(fxo_tmp_ssa_s123).x, asuint(fxo_tmp_ssa_s123).x, asuint(fxo_tmp_ssa_s123).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s124);
    precise float4 fxo_tmp_precise_s126 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s123).w, asuint(fxo_tmp_ssa_s123).w, asuint(fxo_tmp_ssa_s123).w, asuint(fxo_tmp_ssa_s123).w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s125);
    precise float4 fxo_tmp_precise_s127 = (fxo_tmp_precise_s126 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
    precise float4 fxo_tmp_precise_s128 = mad(asfloat(uint4(r0.x, r0.z, r0.x, r0.x)), float4(g_terrainDataVS.terrainBoundsSlopeOffset.x, g_terrainDataVS.terrainBoundsSlopeOffset.y, g_terrainDataVS.terrainBoundsSlopeOffset.z, g_terrainDataVS.terrainBoundsSlopeOffset.w).xyxx, float4(g_terrainDataVS.terrainBoundsSlopeOffset.x, g_terrainDataVS.terrainBoundsSlopeOffset.y, g_terrainDataVS.terrainBoundsSlopeOffset.z, g_terrainDataVS.terrainBoundsSlopeOffset.w).zwzz);
    uint4 fxo_tmp_ssa_s129 = asuint((fxo_tmp_precise_s128));
    uint4 fxo_tmp_ssa_s130 = asuint((asfloat(((asint((0u).xxxx) < asint(asuint(float4(asfloat(g_cascadesCount), 0.0f, 0.0f, 0.0f).xxxx)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s131 = (asuint(float4(asfloat(g_cascadesCount), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u));
    uint4 fxo_tmp_ssa_s132 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s130.w, fxo_tmp_ssa_s130.w, fxo_tmp_ssa_s130.w, fxo_tmp_ssa_s130.w))) != 0u ? fxo_cb_0[(110 + asuint((asfloat(uint4(asint((uint4(fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w) + (4294967294u).xxxx)).w, asint((uint4(fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w) + (4294967294u).xxxx)).w, asint((uint4(fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w) + (4294967294u).xxxx)).w, asint((uint4(fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w) + (4294967294u).xxxx)).w))).x))] : float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w)));
    precise float4 fxo_tmp_precise_s133 = (asfloat(uint4(r0.x, r0.z, r0.x, r0.x)) + (-asfloat(fxo_tmp_ssa_s132.xyxx)));
    uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
    precise float4 fxo_tmp_precise_s135 = ((-asfloat(uint4(r0.x, r0.x, r0.x, r0.z))) + asfloat(uint4(fxo_tmp_ssa_s132.z, fxo_tmp_ssa_s132.z, fxo_tmp_ssa_s132.z, fxo_tmp_ssa_s132.w)));
    uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
    uint4 fxo_tmp_ssa_s137 = asuint((max(asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s136).z, asuint(fxo_tmp_ssa_s136).w)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
    precise float4 fxo_tmp_precise_s138 = (asfloat(fxo_tmp_ssa_s137.zzzz) * asfloat(fxo_tmp_ssa_s137.xxxx));
    uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
    uint fxo_tmp_expr_s140 = asuint(fxo_tmp_ssa_s139).w;
    precise float4 fxo_tmp_precise_s141 = (asfloat(fxo_tmp_ssa_s137.yyyy) * asfloat(uint4(fxo_tmp_expr_s140, fxo_tmp_expr_s140, fxo_tmp_expr_s140, fxo_tmp_expr_s140)));
    uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
    uint fxo_tmp_expr_s143 = asuint(fxo_tmp_ssa_s142).w;
    precise float4 fxo_tmp_precise_s144 = (asfloat(fxo_tmp_ssa_s137.wwww) * asfloat(uint4(fxo_tmp_expr_s143, fxo_tmp_expr_s143, fxo_tmp_expr_s143, fxo_tmp_expr_s143)));
    uint4 fxo_tmp_ssa_s145 = asuint((fxo_tmp_precise_s144));
    uint4 fxo_tmp_expr_s146 = asuint(fxo_tmp_ssa_s145);
    uint4 fxo_tmp_expr_s147 = uint4(fxo_tmp_expr_s146.w, fxo_tmp_expr_s146.w, fxo_tmp_expr_s146.w, fxo_tmp_expr_s146.w);
    precise float4 fxo_tmp_precise_s148 = (asfloat(fxo_tmp_expr_s147) * asfloat(fxo_tmp_expr_s147));
    uint4 fxo_tmp_ssa_s149 = asuint((fxo_tmp_precise_s148));
    uint fxo_tmp_expr_s150 = asuint(fxo_tmp_ssa_s149).w;
    uint4 fxo_tmp_expr_s151 = uint4(fxo_tmp_expr_s150, fxo_tmp_expr_s150, fxo_tmp_expr_s150, fxo_tmp_expr_s150);
    bool4 fxo_tmp_expr_s152 = (asfloat(fxo_tmp_expr_s151) == (0.0f).xxxx);
    float4 fxo_tmp_expr_s153 = asfloat((fxo_tmp_expr_s152) ? 0xffffffffu : 0u);
    o0.z = (asuint(asfloat(uint4(asuint(fxo_tmp_expr_s153).w, asuint(fxo_tmp_expr_s153).w, asuint(fxo_tmp_expr_s153).w, asuint(fxo_tmp_expr_s153).w))) != 0u ? (-10000.0f).xxxx : fxo_tmp_precise_s127.zzzz).z;
    r0.w = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s150, fxo_tmp_expr_s150, fxo_tmp_expr_s150, fxo_tmp_expr_s150)) == (0.0f).xxxx)) ? 0xffffffffu : 0u)).w;
    r1.x = asuint(fxo_tmp_ssa_s123).x;
    r1.y = fxo_tmp_ssa_s98.y;
    r1.zw = asuint(fxo_tmp_ssa_s123).zw;
    r2.xyzw = asuint(fxo_tmp_precise_s127).xyzw;
    r3.xy = asuint(fxo_tmp_ssa_s129).xy;
    r3.w = asuint(asint((uint4(fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w, fxo_tmp_ssa_s131.w) + (4294967294u).xxxx))).w;
    r4.xyzw = fxo_tmp_ssa_s137.xyzw;
    o0.xyw = (asfloat(r2.xyxw)).xyw;
    o3.xyzw = (asfloat(r1.xzwy)).xyzw;
    o1.xyz = (asfloat(r0.xyzx)).xyz;
    precise float4 fxo_tmp_precise_s154 = ((-asfloat(r3.yyyy)) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
    r3.z = asuint(fxo_tmp_ssa_s155).z;
    o2.xy = (asfloat(r3.xzxx)).xy;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xy;
    stageVertex.field3 = o3.xyzw;
    return stageVertex;
}


[domain("tri")]
[partitioning("fractional_odd")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_1")]
[maxtessfactor(33.000000)]
fxo_tess_output_1 fxo_entry15(InputPatch<fxo_tess_input_1, 3> vertices, uint controlPointID : SV_OutputControlPointID)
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

VS_OUTPUT_2 fxo_entry16(VS_INPUT_1 input)
{
    VS_OUTPUT_2 output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;
    return output;
}

PS_OUTPUT_1 fxo_entry17(VS_OUTPUT_2 input)
{
    PS_OUTPUT_1 output;
    float3 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).x)),
        1.0), g_worldReconstructionMat).xzw;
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry7(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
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
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry8();
        PixelShader = compile ps_4_0 fxo_entry9(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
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
        VertexShader = compile vs_4_0 fxo_entry10();
        PixelShader = compile ps_4_0 fxo_entry11(g_vtIsReady);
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
        VertexShader = compile vs_4_0 fxo_entry12();
        PixelShader = compile ps_4_0 fxo_entry13(g_vtColorPassFilter, g_vtIsReady, g_vtSingleIndirectionTex, g_vtUseSlowAndFastCaches);
        HullShader = compile hs_5_0 fxo_entry15();
        DomainShader = compile ds_5_0 fxo_entry14();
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry16();
        PixelShader = compile ps_4_0 fxo_entry17();
    }
}

