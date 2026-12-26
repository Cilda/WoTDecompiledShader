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

struct InstanceAligned
{
    float4 pos;
    float4 right_lod;
    float4 up_opacity;
    float4 scale_ndist;
    float4 tint;
};

struct WindAnimationParams
{
    float4 global;
    float4 branch;
    float4 branchTwitch;
    float4 branchAdherences;
    float4 leaf1Ripple;
    float4 leaf1Tumble;
    float4 leaf1Twitch;
    float4 leaf1Roll;
    float4 frondRipple;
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

ubuffer WindSamplingParams
{
    float4 g_worldCenter;
    float4 g_worldCorner;
    float4 g_worldBounds;
    float4 g_worldBoundsInv;
    uint4 g_windMapDimensions;
    int4 g_cameraShift;
    float g_windDeltaTime;
    float g_windGrassInfluence;
    float g_windPadding2;
    float g_windPadding3;
};

ubuffer InstancingBuffer
{
    InstanceAligned g_instances[20];
};

ubuffer WindAnimation
{
    WindAnimationParams g_windAnimationParams;
    WindAnimationParams g_prevWindAnimationParams;
    bool g_windBranchOscComplex;
    float4 g_windVector;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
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
int g_modelType;
float g_modelHeightUnscaled;
int g_lightingModel = 1;
bool g_computeFaceNormal;
bool g_mirrorFaceNormal;
bool g_normalMapEnabled;
bool g_detailMapEnabled;
bool g_tintMapEnabled;
int g_tintMapType;
int g_windQuality;
bool g_grassCrossFade = true;
bool g_sniperMode;
int g_forceFieldMode = 1;
float4 g_cameraTarget;
float4 g_spaceBound;
float4 g_spaceBorder;
float4 g_grassExtent;
float4 g_lodProfile = float4(0.0, 100.0, 400.0, 800.0);
float g_alphaThreshold = 0.25;
float4 g_materialUsage;
float2 g_floraDeform;
float2 g_tintProj;
float2 g_tintParams = float2(1.0, 1.0);
float4 g_terrainBlendParams = float4(40.0, 80.0, 20.0, 0.0);
float4 g_terrainBlendMaterial = float4(0.2, 0.2, 0.0, 0.0);
float4 g_windUV;
float4 g_windUVPrev;
float4 g_windGrass;
float2 g_windGrassOscillation;
float4 g_grassScaleParams;
float g_grassScaleDistance;
int g_grassSniperModeBhvr;
float g_displaceDistance;
float g_grassDegenDisplThreshold;
float g_billboardConvexity = 1.0;
float4 g_billboardCameraPosition = float4(0.0, 0.0, 0.0, 1.0);
float4 g_billboardCameraRotation = float4(1.0, 0.0, 0.0, 1.0);
float g_frameTimestamp;
float g_hangingGrassThreshold = 0.2;
float4x4 g_collisionBody;
int g_forceAnimationType;
float g_forceFactor = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3];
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
selection bool g_isGrass = false : [true, false];
selection bool g_physicsEnabled = false : [true, false];
selection bool g_displaceMapEnabled = false : [true, false];
selection bool g_gbufferDepthClip = false : [true, false];
selection bool g_grassBlendToTerrain = false : [true, false];
selection int g_drawMode = 0 : [0];
selection int g_sptMipLodBias = 0 : [0, 1];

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
Texture3D g_windMap;
Texture2D g_diffuseMap;
Texture2D g_normalMap;
Texture2D g_specularMap;
Texture2D g_tintMap;
Texture2D g_detailDiffuseMap;
Texture2D g_detailNormalMap;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;

SamplerState g_windMapSampler_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler g_afAtlasSampler0Sampler = sampler_state
{
    Texture = g_afAtlasTexture0;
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

sampler g_afAtlasSamplerPrevFrame0Sampler = sampler_state
{
    Texture = g_afAtlasTexturePrevFrame0;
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

sampler g_asmDemSampler = sampler_state
{
    Texture = g_asmDemTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_asmDepthAtlasSamplerPointSampler = sampler_state
{
    Texture = g_asmDepthAtlasTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_asmDistantIndexSampler = sampler_state
{
    Texture = g_asmDistantIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_asmIndexSampler = sampler_state
{
    Texture = g_asmIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler detailDiffuseSampler = sampler_state
{
    Texture = g_detailDiffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = (g_maxAnisotropy == 16) ? 8 : (g_maxAnisotropy == 8) ? 4 : (g_maxAnisotropy == 4) ? 2 : 1;
        MipLODBias = (g_sptMipLodBias == 0) ? (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0 : (g_mipMapLodBias == 0) ? -0.5 : (g_mipMapLodBias == 1) ? -0.6 : -1.5;
    };
};

sampler detailNormalSampler = sampler_state
{
    Texture = g_detailNormalMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = (g_maxAnisotropy == 16) ? 8 : (g_maxAnisotropy == 8) ? 4 : (g_maxAnisotropy == 4) ? 2 : 1;
        MipLODBias = (g_sptMipLodBias == 0) ? (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0 : (g_mipMapLodBias == 0) ? -0.5 : (g_mipMapLodBias == 1) ? -0.6 : -1.5;
    };
};

sampler diffuseSampler = sampler_state
{
    Texture = g_diffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = (g_maxAnisotropy == 16) ? 8 : (g_maxAnisotropy == 8) ? 4 : (g_maxAnisotropy == 4) ? 2 : 1;
        MipLODBias = (g_sptMipLodBias == 0) ? (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0 : (g_mipMapLodBias == 0) ? -0.5 : (g_mipMapLodBias == 1) ? -0.6 : -1.5;
    };
};

sampler depthSampler = sampler_state
{
    Texture = g_diffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = 1;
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

sampler noiseMapSampler = sampler_state
{
    Texture = g_noiseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler normalSampler = sampler_state
{
    Texture = g_normalMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = (g_maxAnisotropy == 16) ? 8 : (g_maxAnisotropy == 8) ? 4 : (g_maxAnisotropy == 4) ? 2 : 1;
        MipLODBias = (g_sptMipLodBias == 0) ? (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0 : (g_mipMapLodBias == 0) ? -0.5 : (g_mipMapLodBias == 1) ? -0.6 : -1.5;
    };
};

sampler specularSampler = sampler_state
{
    Texture = g_specularMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = (g_maxAnisotropy == 16) ? 8 : (g_maxAnisotropy == 8) ? 4 : (g_maxAnisotropy == 4) ? 2 : 1;
        MipLODBias = (g_sptMipLodBias == 0) ? (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0 : (g_mipMapLodBias == 0) ? -0.5 : (g_mipMapLodBias == 1) ? -0.6 : -1.5;
    };
};

sampler tintSampler = sampler_state
{
    Texture = g_tintMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 color0 : COLOR0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float2 color1 : COLOR1;
    float2 texcoord6 : TEXCOORD6;
    float4 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float3 texcoord7 : TEXCOORD7;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_3
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord4 : TEXCOORD4;
    float4 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
};

struct VS_OUTPUT_4
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct VS_OUTPUT_5
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    output.sv_position0 = mul(float4((product.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx)
        + (product.x * g_instances[0].right_lod.xyz + blended.y * g_instances[0].up_opacity.xyz))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0.xy;
    output.texcoord1 = input.texcoord0.zw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float3 diffuseMapXyz;
    if (g_detailMapEnabled)
    {
        if (tex2D(normalSampler, input.texcoord0).z - g_alphaThreshold < 0.0)
        {
            discard;
        }
        diffuseMapXyz = lerp(tex2D(diffuseSampler, input.texcoord0).xyz,
            tex2D(detailDiffuseSampler, input.texcoord1).xyz, tex2D(detailNormalSampler, input.texcoord1).z);
    }
    else
    {
        float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0);
        if (diffuseMapSample.w - g_alphaThreshold < 0.0)
        {
            discard;
        }
        diffuseMapXyz = diffuseMapSample.xyz;
    }
    output.sv_target0 = float4(diffuseMapXyz, 1.0);
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform bool DisplaceMapEnabled, uniform bool PhysicsEnabled)
{
    VS_OUTPUT_1 output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float value1 = frac(input.texcoord3.w);
    float product1 = value1 * 10.0;
    float product2 = (input.texcoord3.w - value1) * 0.0390625;
    float2 sum2 = input.texcoord4.xy * 2.0 - 1.0;
    float value2 = sqrt(1.0 - min(dot(sum2, sum2), 1.0));
    float value3 = sin(product.x);
    float value4 = cos(product.x);
    float3 direction = normalize(float3(0.0 * sum2.y - value2 * value3, value3 * sum2.x - sum2.y * value4, value4
        * value2 - sum2.x * 0.0));
    float2 product3 = sum2 * direction.zy;
    float sum4 = value2 * direction.z - product3.y;
    float2 product4 = sum2 * direction.yx;
    float sum3 = product4.x - value2 * direction.x;
    float sum5 = product4.y - product3.x;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value5 = max(vectorLength - g_lodProfile.x, 0.0);
    float sum6 = 0.99 - value5 / g_lodProfile.y;
    float value6 = max(min(max(value5 - g_lodProfile.y - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99), max(sum6, 0.0));
    float sum7 = 0.99 - value6 * value6;
    float value7 = g_grassCrossFade ? product1 : product1 * sum7;
    float value8 = g_grassCrossFade ? product2 : product2 * sum7;
    float value9 = max(g_spaceBound.x - sum, 0.0);
    float value10 = max(g_spaceBound.y - sum1, 0.0);
    float value11 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value12 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = g_sniperMode && g_grassSniperModeBhvr == 2
        && dot(float4(value9, value10, value11, value12), float4(value9, value10, value11, value12)) == 0.0;
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float value13 = 0.0 < value8 * blended.y - 0.1 ? 1.0 : 0.0;
    float value14 = condition ? value13 * (value8 * blended.y) : value8;
    float value15 = g_grassCrossFade ? value6 * value6 : saturate(value6 - 2.0);
    float sum8 = sum5 * sum2.y - value2 * sum3;
    float sum9 = sum3 * sum2.x - sum2.y * sum4;
    float sum10 = sum4 * value2 - sum2.x * sum5;
    float dotProduct = dot(input.normal0.xyz, float3(sum4, sum2.x, sum8));
    float dotProduct1 = dot(input.normal0.xyz, float3(sum5, value2, sum9));
    float dotProduct2 = dot(input.normal0.xyz, float3(sum3, sum2.y, sum10));
    float3 blended1 = lerp(input.position0.xyz, input.position1.xyz, value6 - floor(value6));
    float2 product5 = (condition ? value13 * (value7 * blended.x) : value7) / value14 * blended1.xz;
    float dotProduct3 = dot(float3(product5.x, blended1.y, product5.y), float3(sum4, sum2.x, sum8));
    float dotProduct4 = dot(float3(product5.x, blended1.y, product5.y), float3(sum5, value2, sum9));
    float dotProduct5 = dot(float3(product5.x, blended1.y, product5.y), float3(sum3, sum2.y, sum10));
    float product6 = value14 * dotProduct3;
    float product7 = value14 * dotProduct4;
    float product8 = value14 * dotProduct5;
    float product9 = dotProduct3 * value14;
    float sum11 = product9 + sum;
    float product10 = dotProduct4 * value14;
    float sum12 = product10 + input.texcoord3.y;
    float product11 = dotProduct5 * value14;
    float sum13 = product11 + sum1;
    float3 transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].cullMatrix).xyw;
    float2 ratio = transformed.xy / transformed.z;
    bool2 condition1 = ratio >= -1.0;
    bool2 condition2 = 1.0 >= ratio;
    bool condition3 = condition2.y && condition2.x && condition1.y && condition1.x;
    float2 transformed1 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].textureMatrix).xy;
    int value16;
    if (!condition3)
    {
        float3 transformed2 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[1].cullMatrix).xyw;
        float2 ratio1 = transformed2.xy / transformed2.z;
        bool2 condition4 = ratio1 >= -1.0;
        bool2 condition5 = 1.0 >= ratio1;
        bool condition6 = condition5.y && condition5.x && condition4.y && condition4.x;
        transformed1 = condition6 ? mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[1].textureMatrix).xy
            : transformed1;
        value16 = condition6 ? 1 : -1;
    }
    else
    {
        value16 = !condition3 ? -1 : 0;
    }
    bool condition7 = value16 >= 0;
    float afAtlasTexture0W;
    if (condition7)
    {
        afAtlasTexture0W = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).w;
    }
    else
    {
        afAtlasTexture0W = 0.0;
    }
    float value17 = condition7 ? afAtlasTexture0W : 0.0;
    float value18 = condition7 ? 1.0 : 0.0;
    bool condition8 = 0.0 != value18 * g_afElementsMask[3];
    float2 value22;
    if (g_forceFieldMode != 0)
    {
        float3 transformed6 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio4 = transformed6.xy / transformed6.z;
        bool2 condition16 = ratio4 >= -1.0;
        bool2 condition17 = 1.0 >= ratio4;
        bool condition18 = condition16.y && condition16.x && condition17.y && condition17.x;
        float2 transformed7 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascade0[0].textureMatrix).xy;
        int value20;
        if (!condition18)
        {
            float3 transformed8 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                g_afCascade0[1].cullMatrix).xyw;
            float2 ratio5 = transformed8.xy / transformed8.z;
            bool2 condition19 = ratio5 >= -1.0;
            bool2 condition20 = 1.0 >= ratio5;
            bool condition21 = condition19.y && condition19.x && condition20.y && condition20.x;
            transformed7 = condition21
                ? mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascade0[1].textureMatrix).xy
                : transformed7;
            value20 = condition21 ? 1 : -1;
        }
        else
        {
            value20 = !condition18 ? -1 : 0;
        }
        bool condition22 = value20 >= 0;
        float2 afAtlasTexture0Xy;
        if (condition22)
        {
            afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed7, 0.0, 0.0)).xy;
        }
        else
        {
            afAtlasTexture0Xy = 0.0;
        }
        float2 value21 = condition22 ? afAtlasTexture0Xy : 0.0;
        float product12 = (sum - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
        float product13 = (input.texcoord3.y - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
        float product14 = (sum1 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
        bool condition23 = 1.0 >= product14 && 1.0 >= product13 && 1.0 >= product12;
        bool condition24 = product14 >= 0.0;
        bool condition25 = product13 >= 0.0 && product12 >= 0.0;
        value22 = (condition23 && condition24 && condition25 ? 1.0 : 0.0)
            * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product12, product13, product14), 0.0).xz
            * g_windGrassInfluence + value21;
    }
    else
    {
        value22 = 0.0;
    }
    float product15, value30;
    float2 value29;
    if (DisplaceMapEnabled)
    {
        float3 transformed3 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].cullMatrix).xyw;
        float2 ratio2 = transformed3.xy / transformed3.z;
        bool2 condition9 = ratio2 >= -1.0;
        bool2 condition10 = 1.0 >= ratio2;
        bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;
        float2 transformed4 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].textureMatrix).xy;
        int value19;
        if (!condition11)
        {
            float3 transformed5 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[1].cullMatrix).xyw;
            float2 ratio3 = transformed5.xy / transformed5.z;
            bool2 condition12 = ratio3 >= -1.0;
            bool2 condition13 = 1.0 >= ratio3;
            bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
            transformed4 = condition14
                ? mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[1].textureMatrix).xy : transformed4;
            value19 = condition14 ? 1 : -1;
        }
        else
        {
            value19 = !condition11 ? -1 : 0;
        }
        bool condition15 = value19 >= 0;
        float4 afAtlasTexture1Xyzw;
        if (condition15)
        {
            afAtlasTexture1Xyzw = tex2Dlod(g_afAtlasSampler1Sampler, float4(transformed4, 0.0, 0.0));
        }
        else
        {
            afAtlasTexture1Xyzw = 0.0;
        }
        product15 = value14 * g_modelHeightUnscaled;
        if (!(g_spaceBorder.w < sum1 || sum1 < g_spaceBorder.y || g_spaceBorder.z < sum || sum < g_spaceBorder.x))
        {
            float3 sum14 = afAtlasTexture1Xyzw.yzw * 2.0 - 1.0;
            float3 value23 = condition15 ? sum14 : 0.0;
            float value24 = condition15 ? afAtlasTexture1Xyzw.x : 0.0;
            float value25 = condition15 ? 1.0 : 0.0;
            bool condition26 = 0.0 != value25 * g_afElementsMask[4];
            float product16 = value25 * g_afElementsMask[7];
            bool condition27 = g_displaceDistance >= length(float3(sum11 - g_lodCameraPos.x, sum12 - g_lodCameraPos.y,
                sum13 - g_lodCameraPos.z));
            float value26 = g_tessZoomThresholdAndScale.x < value23.z
                ? lerp(g_tessZoomThresholdAndScale.x, value23.z, g_tessZoomThresholdAndScale.z) : value23.z;
            float value27 = g_sniperMode
                ? (value26 < g_tessZoomThresholdAndScale.y
                ? lerp(g_tessZoomThresholdAndScale.y, value26, g_tessZoomThresholdAndScale.w) : value26) : value23.z;
            float value28 = condition26 ? value27 * (condition15 ? sqrt(1.0 - min(dot(sum14.xy, sum14.xy), 1.0)) : 0.0)
                : 0.0;
            value29 = condition27 ? (condition26 ? value27 * value23.xy : 0.0) : 0.0;
            value30 = condition27 ? (0.0 != product16
                ? lerp(value28, -product15 * (g_windGrass.x * g_windGrass.x != 0.0 ? 1.0 : 0.0), value24) : value28)
                : 0.0;
        }
        else
        {
            value29 = 0.0;
            value30 = 0.0;
        }
    }
    float3 value35;
    if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
    {
        float2 sum15 = (sum11 - g_spaceBound.x) / g_spaceBound.z + g_windUV.xz;
        float2 sum16 = (sum13 - g_spaceBound.y) / g_spaceBound.w + g_windUV.yw;
        float power = pow(tex2Dlod(noiseMapSampler,
            float4(float2(sum15.x * g_windGrass.z, sum16.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
        float value31 = max(power, 0.5);
        float product17 = g_windGrassOscillation.x * 2000.0;
        float sum17 = product17 * sum15.y + 0.5;
        float sum18 = product17 * sum16.y + 0.5;
        float product18 = value31 * g_windGrassOscillation.y
            * (abs(frac(sum18) * 2.0 - 1.0) * abs(frac(sum17) * 2.0 - 1.0));
        float product19 = (power * 2.0 - 1.0) * 3.1415925;
        float value32 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
        float product20 = length(power * (g_windVector.w * g_windVector.xz)) * float(0.0 < power ? 1 : 0);
        if (!DisplaceMapEnabled)
        {
            product15 = value14 * g_modelHeightUnscaled;
        }
        float dotProduct6 = dot(float3(product6, product7, product8), float3(sum2.x, value2, sum2.y));
        float factor = saturate(dotProduct6 / product15);
        float2 product21 = (0.0 != value18 * g_afElementsMask[0] ? value22 : 0.0) * 0.1;
        float vectorLength1 = length(product21);
        float2 product22 = value32 * vectorLength1 * (product21 / (vectorLength1 * value32 + 0.00001));
        float2 sum19 = g_windVector.xz
            * (value14 * (min(factor, product20 * pow(factor, g_windGrass.w)) * g_windGrass.x)) + factor * product22;
        float sum20 = product18 * cos(product19) * g_windVector.w * factor + sum19.x;
        float sum21 = product18 * sin(product19) * g_windVector.w * factor + sum19.y;
        float vectorLength2 = length(float2(sum20, sum21));
        float sum22 = vectorLength2 + 0.00001;
        float value33 = min(vectorLength2, dotProduct6);
        float dotProduct7 = dot(float2(dotProduct, dotProduct2), g_windVector.xz);
        float value34 = float((0.0 < dotProduct7 ? 1 : 0) + (dotProduct7 < 0.0 ? -1 : 0));
        float product23 = value32 * power;
        float2 blended2 = lerp(float2(dotProduct, dotProduct2), product20 * g_windVector.xz * value34, product23);
        product8 = product11 + value33 * (sum21 / sum22);
        value35 = normalize(float3(blended2.x, lerp(dotProduct1, product20 * -g_windGrass.x * value34, product23),
            blended2.y));
        product6 = product9 + value33 * (sum20 / sum22);
        product7 = product10 + sin(-value33);
    }
    else
    {
        value35 = float3(dotProduct, dotProduct1, dotProduct2);
    }
    float sum23 = (condition8 ? value17
        - (product7 + dot(float3(sum2.x, value2, sum2.y), float3(-product6, -product7, -product8)) / value2
        + input.texcoord3.y) : 0.0) + product7;
    if (DisplaceMapEnabled)
    {
        product6 += value29.x;
        sum23 += value30;
        product8 += value29.y;
    }
    float sum24 = sum + product6;
    float sum25 = input.texcoord3.y + sum23;
    float sum26 = sum1 + product8;
    float4 transformed9 = mul(float4(float3(sum24, sum25, sum26), 1.0), g_jitteredViewProjMat);
    float value36;
    if (DisplaceMapEnabled)
    {
        value36 = g_grassDegenDisplThreshold - value30;
    }
    else
    {
        value36 = g_grassDegenDisplThreshold;
    }
    output.sv_position0 = float4(transformed9.xy, 0.0 < value15 + (0.0 < value36 ? 1.0 : 0.0) - 0.9375 ? -10000.0
        : transformed9.z, transformed9.w);
    output.texcoord0 = float4(input.texcoord0.xy, value15, transformed9.w);
    output.texcoord1 = float3(sum24, sum25, sum26);
    output.texcoord2 = value35;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float normalMapZ;
    if (g_detailMapEnabled)
    {
        normalMapZ = tex2D(normalSampler, input.texcoord0.xy).z;
    }
    else
    {
        normalMapZ = tex2D(depthSampler, input.texcoord0.xy).w;
    }
    float sum = 1.0 - input.texcoord0.z;
    float4 noiseMapSample = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
    float value;
    if (sum < 0.9375)
    {
        value = floor(sum + noiseMapSample.y);
    }
    else
    {
        value = 1.0;
    }
    if (normalMapZ * value - g_alphaThreshold < 0.0)
    {
        discard;
    }
    output.sv_target0 = 0.0;
    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT_1 input, uniform bool DisplaceMapEnabled, uniform int DrawMode,
    uniform bool PhysicsEnabled, uniform bool WriteGBufferVelocity)
{
    VS_OUTPUT_2 output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float value1 = frac(input.texcoord3.w);
    float product1 = value1 * 10.0;
    float product2 = (input.texcoord3.w - value1) * 0.0390625;
    float2 sum2 = input.texcoord4.xy * 2.0 - 1.0;
    float value2 = sqrt(1.0 - min(dot(sum2, sum2), 1.0));
    float value3 = sin(product.x);
    float value4 = cos(product.x);
    float3 direction = normalize(float3(0.0 * sum2.y - value2 * value3, value3 * sum2.x - sum2.y * value4, value4
        * value2 - sum2.x * 0.0));
    float2 product3 = sum2 * direction.zy;
    float sum4 = value2 * direction.z - product3.y;
    float2 product4 = sum2 * direction.yx;
    float sum3 = product4.x - value2 * direction.x;
    float sum5 = product4.y - product3.x;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value5 = max(vectorLength - g_lodProfile.x, 0.0);
    float sum6 = 0.99 - value5 / g_lodProfile.y;
    float value6 = max(min(max(value5 - g_lodProfile.y - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99), max(sum6, 0.0));
    float sum7 = 0.99 - value6 * value6;
    float value7 = g_grassCrossFade ? product1 : product1 * sum7;
    float value8 = g_grassCrossFade ? product2 : product2 * sum7;
    float value9 = max(g_spaceBound.x - sum, 0.0);
    float value10 = max(g_spaceBound.y - sum1, 0.0);
    float value11 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value12 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = g_sniperMode && g_grassSniperModeBhvr == 2
        && dot(float4(value9, value10, value11, value12), float4(value9, value10, value11, value12)) == 0.0;
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float value13 = 0.0 < value8 * blended.y - 0.1 ? 1.0 : 0.0;
    float value14 = condition ? value13 * (value8 * blended.y) : value8;
    float value15 = g_grassCrossFade ? value6 * value6 : saturate(value6 - 2.0);
    float sum8 = sum5 * sum2.y - value2 * sum3;
    float sum9 = sum3 * sum2.x - sum2.y * sum4;
    float sum10 = sum4 * value2 - sum2.x * sum5;
    float dotProduct = dot(input.normal0.xyz, float3(sum4, sum2.x, sum8));
    float dotProduct1 = dot(input.normal0.xyz, float3(sum5, value2, sum9));
    float dotProduct2 = dot(input.normal0.xyz, float3(sum3, sum2.y, sum10));
    float3 blended1 = lerp(input.position0.xyz, input.position1.xyz, value6 - floor(value6));
    float2 product5 = (condition ? value13 * (value7 * blended.x) : value7) / value14 * blended1.xz;
    float dotProduct3 = dot(float3(product5.x, blended1.y, product5.y), float3(sum4, sum2.x, sum8));
    float dotProduct4 = dot(float3(product5.x, blended1.y, product5.y), float3(sum5, value2, sum9));
    float dotProduct5 = dot(float3(product5.x, blended1.y, product5.y), float3(sum3, sum2.y, sum10));
    float product6 = value14 * dotProduct3;
    float product7 = value14 * dotProduct4;
    float product8 = value14 * dotProduct5;
    float product9 = dotProduct3 * value14;
    float sum11 = product9 + sum;
    float product10 = dotProduct4 * value14;
    float sum12 = product10 + input.texcoord3.y;
    float product11 = dotProduct5 * value14;
    float sum13 = product11 + sum1;
    float3 transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].cullMatrix).xyw;
    float2 ratio = transformed.xy / transformed.z;
    bool2 condition1 = ratio >= -1.0;
    bool2 condition2 = 1.0 >= ratio;
    bool condition3 = condition1.y && condition1.x && condition2.y && condition2.x;
    float2 transformed1 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].textureMatrix).xy;
    int value16;
    if (!condition3)
    {
        float3 transformed2 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[1].cullMatrix).xyw;
        float2 ratio1 = transformed2.xy / transformed2.z;
        bool2 condition4 = ratio1 >= -1.0;
        bool2 condition5 = 1.0 >= ratio1;
        bool condition6 = condition4.y && condition4.x && condition5.y && condition5.x;
        transformed1 = condition6 ? mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[1].textureMatrix).xy
            : transformed1;
        value16 = condition6 ? 1 : -1;
    }
    else
    {
        value16 = !condition3 ? -1 : 0;
    }
    bool condition7 = value16 >= 0;
    float afAtlasTexture0W;
    if (condition7)
    {
        afAtlasTexture0W = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).w;
    }
    else
    {
        afAtlasTexture0W = 0.0;
    }
    float value17 = condition7 ? afAtlasTexture0W : 0.0;
    float value18 = condition7 ? 1.0 : 0.0;
    bool condition8 = 0.0 != value18 * g_afElementsMask[3];
    bool condition19 = g_forceFieldMode != 0;
    float2 value26;
    if (condition19)
    {
        float3 transformed6 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio4 = transformed6.xy / transformed6.z;
        bool2 condition20 = ratio4 >= -1.0;
        bool2 condition21 = 1.0 >= ratio4;
        bool condition22 = condition20.y && condition20.x && condition21.y && condition21.x;
        float2 transformed7 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascade0[0].textureMatrix).xy;
        int value24;
        if (!condition22)
        {
            float3 transformed8 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                g_afCascade0[1].cullMatrix).xyw;
            float2 ratio5 = transformed8.xy / transformed8.z;
            bool2 condition23 = ratio5 >= -1.0;
            bool2 condition24 = 1.0 >= ratio5;
            bool condition25 = condition23.y && condition23.x && condition24.y && condition24.x;
            transformed7 = condition25
                ? mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascade0[1].textureMatrix).xy
                : transformed7;
            value24 = condition25 ? 1 : -1;
        }
        else
        {
            value24 = !condition22 ? -1 : 0;
        }
        bool condition26 = value24 >= 0;
        float2 afAtlasTexture0Xy;
        if (condition26)
        {
            afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed7, 0.0, 0.0)).xy;
        }
        else
        {
            afAtlasTexture0Xy = 0.0;
        }
        float2 value25 = condition26 ? afAtlasTexture0Xy : 0.0;
        float product12 = (sum - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
        float product13 = (input.texcoord3.y - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
        float product14 = (sum1 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
        bool condition27 = 1.0 >= product14 && 1.0 >= product13 && 1.0 >= product12;
        bool condition28 = product14 >= 0.0;
        bool condition29 = product13 >= 0.0 && product12 >= 0.0;
        value26 = (condition27 && condition28 && condition29 ? 1.0 : 0.0)
            * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product12, product13, product14), 0.0).xz
            * g_windGrassInfluence + value25;
    }
    else
    {
        value26 = 0.0;
    }
    bool condition32 = g_windQuality >= 3 || 0.0 >= g_windVector.w;
    float dotProduct9 = dot(input.tangent0.xyz, float3(sum4, sum2.x, sum8));
    float dotProduct10 = dot(input.tangent0.xyz, float3(sum5, value2, sum9));
    float dotProduct11 = dot(input.tangent0.xyz, float3(sum3, sum2.y, sum10));
    output.color0 = float4(g_tintMapEnabled ? sum : 1.0, g_tintMapEnabled ? input.texcoord3.y : 1.0, g_tintMapEnabled
        ? sum1 : 1.0, 1.0);
    output.texcoord0 = float3(input.texcoord0.xy, value15);
    output.color1 = float2(g_tintMapEnabled ? input.position0.y / g_tintParams.y : 0.0, 0.0);
    output.texcoord6 = input.texcoord0.zw;
    output.texcoord3 = float3(g_normalMapEnabled ? dotProduct9 : 0.0, g_normalMapEnabled ? dotProduct10 : 0.0,
        g_normalMapEnabled ? dotProduct11 : 0.0);
    output.texcoord7 = float3(sum2.x, value2, sum2.y);
    bool condition9;
    float2 value45;
    if (WriteGBufferVelocity)
    {
        condition9 = 0.0 != value18 * g_afElementsMask[0];
        if (condition19)
        {
            float3 transformed10 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                g_afCascadeHistory0[0].cullMatrix).xyw;
            float2 ratio6 = transformed10.xy / transformed10.z;
            bool2 condition33 = ratio6 >= -1.0;
            bool2 condition34 = 1.0 >= ratio6;
            bool condition35 = condition33.y && condition33.x && condition34.y && condition34.x;
            float2 transformed11 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                g_afCascadeHistory0[0].textureMatrix).xy;
            int value43;
            if (!condition35)
            {
                float3 transformed12 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                    g_afCascadeHistory0[1].cullMatrix).xyw;
                float2 ratio7 = transformed12.xy / transformed12.z;
                bool2 condition36 = ratio7 >= -1.0;
                bool2 condition37 = 1.0 >= ratio7;
                bool condition38 = condition36.y && condition36.x && condition37.y && condition37.x;
                transformed11 = condition38
                    ? mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascadeHistory0[1].textureMatrix).xy
                    : transformed11;
                value43 = condition38 ? 1 : -1;
            }
            else
            {
                value43 = !condition35 ? -1 : 0;
            }
            bool condition39 = value43 >= 0;
            float2 afAtlasTexturePrevFrame0Xy;
            if (condition39)
            {
                afAtlasTexturePrevFrame0Xy = tex2Dlod(g_afAtlasSamplerPrevFrame0Sampler,
                    float4(transformed11, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexturePrevFrame0Xy = 0.0;
            }
            float2 value44 = condition39 ? afAtlasTexturePrevFrame0Xy : 0.0;
            float product25 = (sum - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
            float product26 = (input.texcoord3.y - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
            float product27 = (sum1 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
            bool condition40 = 1.0 >= product27 && 1.0 >= product26 && 1.0 >= product25;
            bool condition41 = product27 >= 0.0;
            bool condition42 = product26 >= 0.0 && product25 >= 0.0;
            value45 = (condition40 && condition41 && condition42 ? 1.0 : 0.0)
                * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product25, product26, product27), 0.0).xz
                * g_windGrassInfluence + value44;
        }
        else
        {
            value45 = value26;
        }
    }
    float product15, value32, value50;
    float2 value31, value49;
    if (DisplaceMapEnabled)
    {
        float3 transformed3 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].cullMatrix).xyw;
        float2 ratio2 = transformed3.xy / transformed3.z;
        bool2 condition10 = ratio2 >= -1.0;
        bool2 condition11 = 1.0 >= ratio2;
        bool condition12 = condition10.y && condition10.x && condition11.y && condition11.x;
        float2 transformed4 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].textureMatrix).xy;
        int value19;
        if (!condition12)
        {
            float3 transformed5 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[1].cullMatrix).xyw;
            float2 ratio3 = transformed5.xy / transformed5.z;
            bool2 condition13 = ratio3 >= -1.0;
            bool2 condition14 = 1.0 >= ratio3;
            bool condition15 = condition13.y && condition13.x && condition14.y && condition14.x;
            transformed4 = condition15
                ? mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[1].textureMatrix).xy : transformed4;
            value19 = condition15 ? 1 : -1;
        }
        else
        {
            value19 = !condition12 ? -1 : 0;
        }
        bool condition16 = value19 >= 0;
        float4 afAtlasTexture1Xyzw;
        if (condition16)
        {
            afAtlasTexture1Xyzw = tex2Dlod(g_afAtlasSampler1Sampler, float4(transformed4, 0.0, 0.0));
        }
        else
        {
            afAtlasTexture1Xyzw = 0.0;
        }
        product15 = value14 * g_modelHeightUnscaled;
        bool condition30 = g_spaceBorder.w < sum1 || sum1 < g_spaceBorder.y || g_spaceBorder.z < sum
            || sum < g_spaceBorder.x;
        bool condition17, condition18;
        float value22, value21;
        float3 value20;
        if (WriteGBufferVelocity)
        {
            float3 sum14 = afAtlasTexture1Xyzw.yzw * 2.0 - 1.0;
            value21 = condition16 ? sqrt(1.0 - min(dot(sum14.xy, sum14.xy), 1.0)) : 0.0;
            value20 = condition16 ? sum14 : 0.0;
            value22 = condition16 ? afAtlasTexture1Xyzw.x : 0.0;
            float value23 = condition16 ? 1.0 : 0.0;
            condition17 = 0.0 != value23 * g_afElementsMask[4];
            condition18 = 0.0 != value23 * g_afElementsMask[7];
            if (!condition30)
            {
                bool condition43 = g_displaceDistance >= length(float3(sum11 - g_lodCameraPos.x, sum12
                    - g_lodCameraPos.y, sum13 - g_lodCameraPos.z));
                float value46 = g_tessZoomThresholdAndScale.x < value20.z
                    ? lerp(g_tessZoomThresholdAndScale.x, value20.z, g_tessZoomThresholdAndScale.z) : value20.z;
                float value47 = g_sniperMode
                    ? (value46 < g_tessZoomThresholdAndScale.y
                    ? lerp(g_tessZoomThresholdAndScale.y, value46, g_tessZoomThresholdAndScale.w) : value46)
                    : value20.z;
                float value48 = condition17 ? value47 * value21 : 0.0;
                value49 = condition43 ? (condition17 ? value47 * value20.xy : 0.0) : 0.0;
                value50 = condition43 ? (condition18
                    ? lerp(value48, -product15 * (g_windGrass.x * g_windGrass.x != 0.0 ? 1.0 : 0.0), value22)
                    : value48) : 0.0;
            }
            else
            {
                value49 = 0.0;
                value50 = 0.0;
            }
        }
        if (!condition30)
        {
            if (!WriteGBufferVelocity)
            {
                float3 sum15 = afAtlasTexture1Xyzw.yzw * 2.0 - 1.0;
                float value27 = condition16 ? 1.0 : 0.0;
                value21 = condition16 ? sqrt(1.0 - min(dot(sum15.xy, sum15.xy), 1.0)) : 0.0;
                value20 = condition16 ? sum15 : 0.0;
                value22 = condition16 ? afAtlasTexture1Xyzw.x : 0.0;
                condition17 = 0.0 != value27 * g_afElementsMask[4];
                condition18 = 0.0 != value27 * g_afElementsMask[7];
            }
            bool condition31 = g_displaceDistance >= length(float3(sum11 - g_lodCameraPos.x, sum12 - g_lodCameraPos.y,
                sum13 - g_lodCameraPos.z));
            float value28 = g_tessZoomThresholdAndScale.x < value20.z
                ? lerp(g_tessZoomThresholdAndScale.x, value20.z, g_tessZoomThresholdAndScale.z) : value20.z;
            float value29 = g_sniperMode
                ? (value28 < g_tessZoomThresholdAndScale.y
                ? lerp(g_tessZoomThresholdAndScale.y, value28, g_tessZoomThresholdAndScale.w) : value28) : value20.z;
            float value30 = condition17 ? value21 * value29 : 0.0;
            value31 = condition31 ? (condition17 ? value20.xy * value29 : 0.0) : 0.0;
            value32 = condition31 ? (condition18
                ? lerp(value30, -product15 * (g_windGrass.x * g_windGrass.x != 0.0 ? 1.0 : 0.0), value22) : value30)
                : 0.0;
        }
        else
        {
            value31 = 0.0;
            value32 = 0.0;
        }
    }
    float value41, value40, value39;
    float3 value38;
    if (!condition32)
    {
        if (!WriteGBufferVelocity)
        {
            condition9 = 0.0 != value18 * g_afElementsMask[0];
        }
        float2 sum16 = (sum11 - g_spaceBound.x) / g_spaceBound.z + g_windUV.xz;
        float2 sum17 = (sum13 - g_spaceBound.y) / g_spaceBound.w + g_windUV.yw;
        float power = pow(tex2Dlod(noiseMapSampler,
            float4(float2(sum16.x * g_windGrass.z, sum17.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
        float value33 = max(power, 0.5);
        float product16 = g_windGrassOscillation.x * 2000.0;
        float sum18 = product16 * sum16.y + 0.5;
        float sum19 = product16 * sum17.y + 0.5;
        float product17 = value33 * g_windGrassOscillation.y
            * (abs(frac(sum19) * 2.0 - 1.0) * abs(frac(sum18) * 2.0 - 1.0));
        float product18 = (power * 2.0 - 1.0) * 3.1415925;
        float value34 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
        float product19 = float(0.0 < power ? 1 : 0) * length(power * (g_windVector.w * g_windVector.xz));
        if (!DisplaceMapEnabled)
        {
            product15 = value14 * g_modelHeightUnscaled;
        }
        float dotProduct6 = dot(float3(product6, product7, product8), float3(sum2.x, value2, sum2.y));
        float factor = saturate(dotProduct6 / product15);
        float2 product20 = (condition9 ? value26 : 0.0) * 0.1;
        float vectorLength1 = length(product20);
        float product21 = value34 * vectorLength1;
        float product22 = vectorLength1 * value34;
        float value35;
        if (WriteGBufferVelocity)
        {
            value35 = product22;
        }
        else
        {
            value35 = product21;
        }
        if (WriteGBufferVelocity)
        {
            product22 = product21;
        }
        float2 product23 = product22 * (product20 / (value35 + 0.00001));
        float2 sum20 = g_windVector.xz
            * (value14 * (min(factor, product19 * pow(factor, g_windGrass.w)) * g_windGrass.x)) + factor * product23;
        float sum21 = product17 * cos(product18) * g_windVector.w * factor + sum20.x;
        float sum22 = product17 * sin(product18) * g_windVector.w * factor + sum20.y;
        float vectorLength2 = length(float2(sum21, sum22));
        float sum23 = vectorLength2 + 0.00001;
        float value36 = min(vectorLength2, dotProduct6);
        float dotProduct7 = dot(float2(dotProduct, dotProduct2), g_windVector.xz);
        float value37 = float((0.0 < dotProduct7 ? 1 : 0) + (dotProduct7 < 0.0 ? -1 : 0));
        float product24 = power * value34;
        float2 blended2 = lerp(float2(dotProduct, dotProduct2), product19 * g_windVector.xz * value37, product24);
        value38 = normalize(float3(blended2.x, lerp(dotProduct1, product19 * -g_windGrass.x * value37, product24),
            blended2.y));
        value41 = product11 + value36 * (sum22 / sum23);
        value39 = product9 + value36 * (sum21 / sum23);
        value40 = product10 + sin(-value36);
    }
    else
    {
        value38 = float3(dotProduct, dotProduct1, dotProduct2);
        value41 = product8;
        value39 = product6;
        value40 = product7;
    }
    float sum24 = (condition8 ? value17
        - (value40 + dot(float3(sum2.x, value2, sum2.y), float3(-value39, -value40, -value41)) / value2
        + input.texcoord3.y) : 0.0) + value40;
    if (DisplaceMapEnabled)
    {
        value39 += value31.x;
        sum24 += value32;
        value41 += value31.y;
    }
    float sum25 = sum + value39;
    float sum26 = input.texcoord3.y + sum24;
    float sum27 = sum1 + value41;
    float4 transformed9 = mul(float4(float3(sum25, sum26, sum27), 1.0), g_jitteredViewProjMat);
    float value42;
    if (DisplaceMapEnabled)
    {
        value42 = g_grassDegenDisplThreshold - value32;
    }
    else
    {
        value42 = g_grassDegenDisplThreshold;
    }
    float product34 = dotProduct10 * value38.z;
    float product35 = dotProduct11 * value38.x;
    output.sv_position0 = float4(transformed9.xy, 0.0 < value15 + (0.0 < value42 ? 1.0 : 0.0) - 0.9375 ? -10000.0
        : transformed9.z, transformed9.w);
    output.texcoord1 = float4(value38, value6 * 0.5);
    output.texcoord2 = float4(sum25, sum26, sum27, input.normal0.w);
    output.texcoord4 = float3(g_normalMapEnabled ? value38.y * dotProduct11 - product34 : 0.0, g_normalMapEnabled
        ? value38.z * dotProduct9 - product35 : 0.0, g_normalMapEnabled ? value38.x * dotProduct10 - dotProduct9
        * value38.y : 0.0);
    if (WriteGBufferVelocity)
    {
        if (!condition32)
        {
            float2 sum28 = (sum11 - g_spaceBound.x) / g_spaceBound.z + g_windUVPrev.xz;
            float2 sum29 = (sum13 - g_spaceBound.y) / g_spaceBound.w + g_windUVPrev.yw;
            float power1 = pow(tex2Dlod(noiseMapSampler,
                float4(float2(sum28.x * g_windGrass.z, sum29.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
            float value51 = max(power1, 0.5);
            float product28 = g_windGrassOscillation.x * 2000.0;
            float sum30 = product28 * sum28.y + 0.5;
            float sum31 = product28 * sum29.y + 0.5;
            float product29 = value51 * g_windGrassOscillation.y
                * (abs(frac(sum31) * 2.0 - 1.0) * abs(frac(sum30) * 2.0 - 1.0));
            float product30 = (power1 * 2.0 - 1.0) * 3.1415925;
            float value52 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
            float product31 = float(0.0 < power1 ? 1 : 0) * length(power1 * (g_windVector.w * g_windVector.xz));
            if (!DisplaceMapEnabled)
            {
                product15 = value14 * g_modelHeightUnscaled;
            }
            float dotProduct8 = dot(float3(product6, product7, product8), float3(sum2.x, value2, sum2.y));
            float factor1 = saturate(dotProduct8 / product15);
            float2 product32 = (condition9 ? value45 : 0.0) * 0.1;
            float vectorLength3 = length(product32);
            float2 product33 = value52 * vectorLength3 * (product32 / (vectorLength3 * value52 + 0.00001));
            float2 sum32 = g_windVector.xz
                * (value14 * (min(factor1, product31 * pow(factor1, g_windGrass.w)) * g_windGrass.x)) + factor1
                * product33;
            float sum33 = product29 * cos(product30) * g_windVector.w * factor1 + sum32.x;
            float sum34 = product29 * sin(product30) * g_windVector.w * factor1 + sum32.y;
            float vectorLength4 = length(float2(sum33, sum34));
            float sum35 = vectorLength4 + 0.00001;
            float value53 = min(vectorLength4, dotProduct8);
            product8 = product11 + value53 * (sum34 / sum35);
            product6 = product9 + value53 * (sum33 / sum35);
            product7 = product10 + sin(-value53);
        }
        float sum36 = (condition8 ? value17
            - (product7 + dot(float3(sum2.x, value2, sum2.y), float3(-product6, -product7, -product8)) / value2
            + input.texcoord3.y) : 0.0) + product7;
        if (DisplaceMapEnabled)
        {
            product6 += value49.x;
            sum36 += value50;
            product8 += value49.y;
        }
        output.texcoord5 = mul(float4(float3(sum + product6, input.texcoord3.y + sum36, sum1 + product8), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }
    return output;
}

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT_2 input, bool input11 : SV_IsFrontFace, uniform int DrawMode,
    uniform bool GrassBlendToTerrain, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float3 value = g_mirrorFaceNormal ? (input11 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0.xy);
    float value1;
    float2 sum;
    if (g_normalMapEnabled)
    {
        sum = tex2D(normalSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
        value1 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        value1 = 0.0;
        sum = 0.0;
    }
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float3 product = specularMapSample.yzw * g_materialUsage.xxw;
    float3 value2;
    if (g_tintMapEnabled)
    {
        float product1 = (1.0 - saturate(input.color1.x)) * g_tintParams.x;
        float2 sum1 = input.color0.xz * g_tintProj + 0.5;
        float3 product2 = diffuseMapSample.xyz * (tex2D(tintSampler, float2(sum1.x, 1.0 - sum1.y)).xyz + 0.5);
        float2 sum2 = input.color0.xz - g_spaceBound.xy;
        value2 = lerp(diffuseMapSample.xyz, g_tintMapType != 0
            ? tex2D(tintSampler, float2(sum2.x * g_tintProj.x, 1.0 - sum2.y * g_tintProj.y)).xyz : product2, product1);
    }
    else
    {
        value2 = diffuseMapSample.xyz * input.color0.xyz;
    }
    float3 value3 = g_normalMapEnabled ? value1 * value + (sum.y * input.texcoord3 + sum.x * input.texcoord4) : value;
    float sum3 = 1.0 - input.texcoord2.w * specularMapSample.x;
    output.sv_target0.w = 0.007843138;
    output.sv_target2 = float4(value2, g_materialUsage.w * g_materialUsage.y);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    float value5;
    if (GrassBlendToTerrain)
    {
        float factor = saturate(g_terrainBlendMaterial.y * 3.0 - 2.0);
        float sum4 = length(g_lodCameraPos.xyz - input.texcoord2.xyz) - g_terrainBlendParams.x;
        float value4 = frac(frac(dot(input.sv_position0.xy, float2(0.06711056, 0.00583715))) * 52.982918);
        float factor1 = saturate((sum4 - g_terrainBlendParams.z) / g_terrainBlendParams.y);
        value5 = value4 + saturate(sum4 / g_terrainBlendParams.y) >= 1.0 ? 1.0 : 0.0;
        value3 = lerp(value3, input.texcoord7, value5);
        output.sv_target0.xyz = float3(lerp(product.y, factor * 0.23, value5), value5
            * (g_terrainBlendMaterial.x - specularMapSample.y * g_materialUsage.x) + product.x, product.z
            - (value4 + factor1 >= 1.0 ? 1.0 : 0.0) * product.z);
    }
    else
    {
        output.sv_target0.xyz = product.yxz;
    }
    output.sv_target1.xyz = value3 * 0.5 + 0.5;
    if (GrassBlendToTerrain)
    {
        output.sv_target1.w = lerp(sum3, 1.0 - g_terrainBlendMaterial.y, value5);
    }
    else
    {
        output.sv_target1.w = sum3;
    }
    return output;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT_2 input)
{
    VS_OUTPUT_1 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float2 product = input.texcoord6.x / input.texcoord6.y * blended.xz;
    float3 sum1 = product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);
    bool condition = g_windQuality >= 3;
    if (!(0.0 >= g_windVector.w || condition))
    {
        float3 value7;
        if (input.texcoord4.w >= 2.0 || g_windQuality >= 2)
        {
            float product1 = max(sum1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition1 = product1 != 0.0;
            float power = pow(abs(product1), g_windAnimationParams.global.w);
            float sum2 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum3 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum4 = abs(sum2) * abs(sum2) * (3.0 - abs(sum2) * 2.0) - 0.5;
            float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
            float sum6 = sum5 * 2.0;
            value7 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum6 * sum6 + sum4 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum1.yx, sum1.z);
        }
        else
        {
            float3 value6;
            if (g_windQuality == 0)
            {
                float2 sum7 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum8 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum9 = sum8 + input.texcoord1.y;
                float sum10 = frac(sum9 + 0.5) * 2.0 - 1.0;
                float sum11 = frac(sum8 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum12 = frac(sum9 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum13 = abs(sum10) * abs(sum10) * (3.0 - abs(sum10) * 2.0) - 0.5;
                float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                float sum15 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum16 = sum13 * 2.0;
                float sum17 = sum14 * 2.0;
                float sum18 = sum15 * 2.0;
                float product3 = sum18 * sum17;
                bool condition2 = product3 < 0.0;
                float value = condition2 ? -1.0 : 1.0;
                float value1 = condition2 ? -product3 : product3;
                float product4 = lerp(value1 * (value - sum17 * sum18) + product3, value, value1)
                    * g_windAnimationParams.branchTwitch.x;
                float sum19 = frac(sum8 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum20 = abs(sum19) * abs(sum19) * (3.0 - abs(sum19) * 2.0) - 0.5;
                float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum16 : sum20 * 2.0 * sum16 + sum16;
                float3 blended1 = lerp(float3(sum7.yx * input.texcoord1.x * value2 * g_windAnimationParams.branch.y
                    + sum1.xy, product2 * value2 * g_windAnimationParams.branch.y + sum1.z), sum1, input.texcoord4.w
                    * 0.5);
                float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product5 != 0.0;
                float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                float sum21 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum22 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum23 = abs(sum21) * abs(sum21) * (3.0 - abs(sum21) * 2.0) - 0.5;
                float sum24 = abs(sum22) * abs(sum22) * (3.0 - abs(sum22) * 2.0) - 0.5;
                float sum25 = sum24 * 2.0;
                float2 sum26 = g_windVector.xz
                    * ((condition3 ? power1 : product5)
                    * (g_windAnimationParams.global.y * (sum25 * sum25 + sum23 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                value6 = length(blended1.yzx) * normalize(float3(sum26.x, blended1.z, sum26.y));
            }
            else
            {
                float2 sum27 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum28 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum29 = sum28 + input.texcoord1.y;
                float sum30 = frac(sum29 + 0.5) * 2.0 - 1.0;
                float sum31 = frac(sum28 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum32 = frac(sum29 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum33 = abs(sum30) * abs(sum30) * (3.0 - abs(sum30) * 2.0) - 0.5;
                float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                float sum35 = abs(sum32) * abs(sum32) * (3.0 - abs(sum32) * 2.0) - 0.5;
                float sum36 = sum33 * 2.0;
                float sum37 = sum34 * 2.0;
                float sum38 = sum35 * 2.0;
                float product7 = sum38 * sum37;
                bool condition4 = product7 < 0.0;
                float value3 = condition4 ? -1.0 : 1.0;
                float value4 = condition4 ? -product7 : product7;
                float product8 = lerp(value4 * (value3 - sum37 * sum38) + product7, value3, value4)
                    * g_windAnimationParams.branchTwitch.x;
                float sum39 = frac(sum28 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum40 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum36 : sum40 * 2.0 * sum36 + sum36;
                float3 blended2 = lerp(float3(sum27.yx * input.texcoord1.x * value5 * g_windAnimationParams.branch.y
                    + sum1.xy, product6 * value5 * g_windAnimationParams.branch.y + sum1.z), sum1, input.texcoord4.w
                    * 0.5);
                float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product9 != 0.0;
                float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                float sum41 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum42 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum43 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum44 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum45 = sum44 * 2.0;
                float2 sum46 = g_windVector.xz
                    * ((condition5 ? power2 : product9)
                    * (g_windAnimationParams.global.y * (sum45 * sum45 + sum43 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                value6 = length(blended2.yzx) * normalize(float3(sum46.x, blended2.z, sum46.y));
            }
            value7 = value6.xzy;
        }
        sum1 = lerp(sum1, value7.yxz, input.texcoord5.y * input.texcoord5.y);
    }
    if (g_modelType != 0)
    {
        if (!(condition || g_forceFieldMode < 2))
        {
            float3 transformed = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition6 = ratio >= -1.0;
            bool2 condition7 = 1.0 >= ratio;
            bool condition8 = condition7.y && condition7.x && condition6.y && condition6.x;
            float2 transformed1 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value8;
            if (!condition8)
            {
                float3 transformed2 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio1 = transformed2.xy / transformed2.z;
                bool2 condition9 = ratio1 >= -1.0;
                bool2 condition10 = 1.0 >= ratio1;
                bool condition11 = condition10.y && condition10.x && condition9.y && condition9.x;
                transformed1 = condition11 ? mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value8 = condition11 ? 1 : -1;
            }
            else
            {
                value8 = !condition8 ? -1 : 0;
            }
            bool condition12 = value8 >= 0;
            float2 afAtlasTexture0Xy;
            if (condition12)
            {
                afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexture0Xy = 0.0;
            }
            bool condition13 = 0.0 != (condition12 ? 1.0 : 0.0) * g_afElementsMask[0];
            float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
            float vectorLength = length(product10);
            bool condition14 = 0.001 < vectorLength;
            float2 ratio2 = product10 / vectorLength;
            float value9 = min(vectorLength, 1.0);
            float value10 = sqrt(1.0 - value9 * value9);
            float product11 = ratio2.y * value9;
            float product12 = sum1.z * -(ratio2.x * -value9);
            sum1 = condition13 ? (condition14
                ? float3(sum1.x + sum1.z * product11, sum1.y + product12, 0.0 + sum1.z * value10) : sum1) : sum1;
        }
    }
    float3 product13 = sum1 * input.texcoord6.y;
    float sum47 = product13.y + input.texcoord3.x;
    float sum48 = product13.z + input.texcoord3.y;
    float sum49 = product13.x + input.texcoord3.z;
    float4 transformed3 = mul(float4(float3(sum47, sum48, sum49), 1.0), g_jitteredViewProjMat);
    output.sv_position0 = transformed3;
    output.texcoord0 = float4(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0), transformed3.w);
    output.texcoord1 = float3(sum47, sum48, sum49);
    output.texcoord2 = input.normal0.z * sum.yzx
        + (input.normal0.x * input.texcoord4.xyz + input.normal0.y * input.texcoord5.xyz);
    return output;
}

VS_OUTPUT_2 fxo_entry7(VS_INPUT_3 input)
{
    VS_OUTPUT_2 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float2 product = input.texcoord6.x / input.texcoord6.y * blended.xz;
    float3 sum2 = product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);
    bool condition = g_windQuality >= 3;
    bool condition1 = condition || 0.0 >= g_windVector.w;
    if (!condition1)
    {
        float3 value7;
        if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
        {
            float product1 = max(sum2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product1 != 0.0;
            float power = pow(abs(product1), g_windAnimationParams.global.w);
            float sum3 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum4 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
            float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
            float sum7 = sum6 * 2.0;
            value7 = float3(g_windVector.xz
                * ((condition2 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value6;
            if (g_windQuality == 0)
            {
                float2 sum8 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum9 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum10 = sum9 + input.texcoord1.y;
                float sum11 = frac(sum10 + 0.5) * 2.0 - 1.0;
                float sum12 = frac(sum9 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum10 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                float sum15 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum16 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum17 = sum14 * 2.0;
                float sum18 = sum15 * 2.0;
                float sum19 = sum16 * 2.0;
                float product3 = sum19 * sum18;
                bool condition3 = product3 < 0.0;
                float value = condition3 ? -1.0 : 1.0;
                float value1 = condition3 ? -product3 : product3;
                float product4 = lerp(value1 * (value - sum18 * sum19) + product3, value, value1)
                    * g_windAnimationParams.branchTwitch.x;
                float sum20 = frac(sum9 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum21 = abs(sum20) * abs(sum20) * (3.0 - abs(sum20) * 2.0) - 0.5;
                float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum17 : sum21 * 2.0 * sum17 + sum17;
                float3 blended1 = lerp(float3(value2 * (sum8.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value2 * product2 * g_windAnimationParams.branch.y + sum2.z), sum2, input.texcoord4.w
                    * 0.5);
                float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition4 = product5 != 0.0;
                float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                float sum22 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum23 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum24 = abs(sum22) * abs(sum22) * (3.0 - abs(sum22) * 2.0) - 0.5;
                float sum25 = abs(sum23) * abs(sum23) * (3.0 - abs(sum23) * 2.0) - 0.5;
                float sum26 = sum25 * 2.0;
                float2 sum27 = g_windVector.xz
                    * ((condition4 ? power1 : product5)
                    * (g_windAnimationParams.global.y * (sum26 * sum26 + sum24 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                value6 = length(blended1.yzx) * normalize(float3(sum27.x, blended1.z, sum27.y));
            }
            else
            {
                float2 sum28 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum29 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum30 = sum29 + input.texcoord1.y;
                float sum31 = frac(sum30 + 0.5) * 2.0 - 1.0;
                float sum32 = frac(sum29 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum33 = frac(sum30 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                float sum35 = abs(sum32) * abs(sum32) * (3.0 - abs(sum32) * 2.0) - 0.5;
                float sum36 = abs(sum33) * abs(sum33) * (3.0 - abs(sum33) * 2.0) - 0.5;
                float sum37 = sum34 * 2.0;
                float sum38 = sum35 * 2.0;
                float sum39 = sum36 * 2.0;
                float product7 = sum39 * sum38;
                bool condition5 = product7 < 0.0;
                float value3 = condition5 ? -1.0 : 1.0;
                float value4 = condition5 ? -product7 : product7;
                float product8 = lerp(value4 * (value3 - sum38 * sum39) + product7, value3, value4)
                    * g_windAnimationParams.branchTwitch.x;
                float sum40 = frac(sum29 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum37 : sum41 * 2.0 * sum37 + sum37;
                float3 blended2 = lerp(float3(value5 * (sum28.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value5 * product6 * g_windAnimationParams.branch.y + sum2.z), sum2, input.texcoord4.w
                    * 0.5);
                float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition6 = product9 != 0.0;
                float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                float sum42 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum43 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum44 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum45 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
                float sum46 = sum45 * 2.0;
                float2 sum47 = g_windVector.xz
                    * ((condition6 ? power2 : product9)
                    * (g_windAnimationParams.global.y * (sum46 * sum46 + sum44 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                value6 = length(blended2.yzx) * normalize(float3(sum47.x, blended2.z, sum47.y));
            }
            value7 = value6.xzy;
        }
        sum2 = lerp(sum2, value7.yxz, input.texcoord5.y * input.texcoord5.y);
    }
    bool condition7 = g_modelType != 0;
    if (condition7)
    {
        if (!(condition || g_forceFieldMode < 2))
        {
            float3 transformed = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition8 = ratio >= -1.0;
            bool2 condition9 = 1.0 >= ratio;
            bool condition10 = condition8.y && condition8.x && condition9.y && condition9.x;
            float2 transformed1 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value8;
            if (!condition10)
            {
                float3 transformed2 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio1 = transformed2.xy / transformed2.z;
                bool2 condition11 = ratio1 >= -1.0;
                bool2 condition12 = 1.0 >= ratio1;
                bool condition13 = condition11.y && condition11.x && condition12.y && condition12.x;
                transformed1 = condition13 ? mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value8 = condition13 ? 1 : -1;
            }
            else
            {
                value8 = !condition10 ? -1 : 0;
            }
            bool condition14 = value8 >= 0;
            float2 afAtlasTexture0Xy;
            if (condition14)
            {
                afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexture0Xy = 0.0;
            }
            bool condition15 = 0.0 != (condition14 ? 1.0 : 0.0) * g_afElementsMask[0];
            float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition14 ? afAtlasTexture0Xy : 0.0);
            float vectorLength = length(product10);
            bool condition16 = 0.001 < vectorLength;
            float2 ratio2 = product10 / vectorLength;
            float value9 = min(vectorLength, 1.0);
            float value10 = sqrt(1.0 - value9 * value9);
            float product11 = ratio2.y * value9;
            float product12 = sum2.z * -(ratio2.x * -value9);
            sum2 = condition15 ? (condition16
                ? float3(sum2.x + sum2.z * product11, sum2.y + product12, 0.0 + sum2.z * value10) : sum2) : sum2;
        }
    }
    float3 product13 = sum2 * input.texcoord6.y;
    float sum48 = product13.y + input.texcoord3.x;
    float sum49 = product13.z + input.texcoord3.y;
    float sum50 = product13.x + input.texcoord3.z;
    float3 sum51 = product.y * (input.texcoord8.xyz * input.texcoord9.yzx - input.texcoord8.yzx * input.texcoord9.xyz)
        + (product.x * input.texcoord8.zxy + blended.y * input.texcoord9.zxy);
    if (!condition1)
    {
        float3 value18;
        if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
        {
            float product14 = max(sum51.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                * g_prevWindAnimationParams.global.z;
            bool condition17 = product14 != 0.0;
            float power3 = pow(abs(product14), g_prevWindAnimationParams.global.w);
            float sum52 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum53 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum54 = abs(sum52) * abs(sum52) * (3.0 - abs(sum52) * 2.0) - 0.5;
            float sum55 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
            float sum56 = sum55 * 2.0;
            value18 = float3(g_windVector.xz
                * ((condition17 ? power3 : product14)
                * (g_prevWindAnimationParams.global.y * (sum56 * sum56 + sum54 * 2.0)
                + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + sum51.yx,
                sum51.z);
        }
        else
        {
            float3 value17;
            if (g_windQuality == 0)
            {
                float2 sum57 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product15 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum58 = input.texcoord3.y + input.texcoord3.x + g_prevWindAnimationParams.branch.x;
                float sum59 = sum58 + input.texcoord1.y;
                float sum60 = frac(sum59 + 0.5) * 2.0 - 1.0;
                float sum61 = frac(sum58 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum62 = frac(sum59 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
                float sum66 = sum63 * 2.0;
                float sum67 = sum64 * 2.0;
                float sum68 = sum65 * 2.0;
                float product16 = sum68 * sum67;
                bool condition18 = product16 < 0.0;
                float value11 = condition18 ? -1.0 : 1.0;
                float value12 = condition18 ? -product16 : product16;
                float product17 = lerp(value12 * (value11 - sum67 * sum68) + product16, value11, value12)
                    * g_prevWindAnimationParams.branchTwitch.x;
                float sum69 = frac(sum58 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum70 = abs(sum69) * abs(sum69) * (3.0 - abs(sum69) * 2.0) - 0.5;
                float value13 = g_windBranchOscComplex ? product17 * (1.0 - g_windVector.w)
                    + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum66 : sum70 * 2.0 * sum66 + sum66;
                float3 blended3 = lerp(float3(value13 * (sum57.yx * input.texcoord1.x)
                    * g_prevWindAnimationParams.branch.y + sum51.xy, value13 * product15
                    * g_prevWindAnimationParams.branch.y + sum51.z), sum51, input.texcoord4.w * 0.5);
                float product18 = max(blended3.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                    * g_prevWindAnimationParams.global.z;
                bool condition19 = product18 != 0.0;
                float power4 = pow(abs(product18), g_prevWindAnimationParams.global.w);
                float sum71 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum72 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum74 = abs(sum72) * abs(sum72) * (3.0 - abs(sum72) * 2.0) - 0.5;
                float sum75 = sum74 * 2.0;
                float2 sum76 = g_windVector.xz
                    * ((condition19 ? power4 : product18)
                    * (g_prevWindAnimationParams.global.y * (sum75 * sum75 + sum73 * 2.0)
                    + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + blended3.yx;
                value17 = length(blended3.yzx) * normalize(float3(sum76.x, blended3.z, sum76.y));
            }
            else
            {
                float2 sum77 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product19 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum78 = input.texcoord3.y + input.texcoord3.x + g_prevWindAnimationParams.branch.x;
                float sum79 = sum78 + input.texcoord1.y;
                float sum80 = frac(sum79 + 0.5) * 2.0 - 1.0;
                float sum81 = frac(sum78 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum82 = frac(sum79 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum83 = abs(sum80) * abs(sum80) * (3.0 - abs(sum80) * 2.0) - 0.5;
                float sum84 = abs(sum81) * abs(sum81) * (3.0 - abs(sum81) * 2.0) - 0.5;
                float sum85 = abs(sum82) * abs(sum82) * (3.0 - abs(sum82) * 2.0) - 0.5;
                float sum86 = sum83 * 2.0;
                float sum87 = sum84 * 2.0;
                float sum88 = sum85 * 2.0;
                float product20 = sum88 * sum87;
                bool condition20 = product20 < 0.0;
                float value14 = condition20 ? -1.0 : 1.0;
                float value15 = condition20 ? -product20 : product20;
                float product21 = lerp(value15 * (value14 - sum87 * sum88) + product20, value14, value15)
                    * g_prevWindAnimationParams.branchTwitch.x;
                float sum89 = frac(sum78 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum90 = abs(sum89) * abs(sum89) * (3.0 - abs(sum89) * 2.0) - 0.5;
                float value16 = g_windBranchOscComplex ? product21 * (1.0 - g_windVector.w)
                    + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum86 : sum90 * 2.0 * sum86 + sum86;
                float3 blended4 = lerp(float3(value16 * (sum77.yx * input.texcoord1.x)
                    * g_prevWindAnimationParams.branch.y + sum51.xy, value16 * product19
                    * g_prevWindAnimationParams.branch.y + sum51.z), sum51, input.texcoord4.w * 0.5);
                float product22 = max(blended4.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                    * g_prevWindAnimationParams.global.z;
                bool condition21 = product22 != 0.0;
                float power5 = pow(abs(product22), g_prevWindAnimationParams.global.w);
                float sum91 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum92 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum93 = abs(sum91) * abs(sum91) * (3.0 - abs(sum91) * 2.0) - 0.5;
                float sum94 = abs(sum92) * abs(sum92) * (3.0 - abs(sum92) * 2.0) - 0.5;
                float sum95 = sum94 * 2.0;
                float2 sum96 = g_windVector.xz
                    * ((condition21 ? power5 : product22)
                    * (g_prevWindAnimationParams.global.y * (sum95 * sum95 + sum93 * 2.0)
                    + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + blended4.yx;
                value17 = length(blended4.yzx) * normalize(float3(sum96.x, blended4.z, sum96.y));
            }
            value18 = value17.xzy;
        }
        sum51 = lerp(sum51, value18.yxz, input.texcoord9.y * input.texcoord9.y);
    }
    if (condition7)
    {
        if (!(condition || g_forceFieldMode < 2))
        {
            float3 transformed3 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascadeHistory0[0].cullMatrix).xyw;
            float2 ratio3 = transformed3.xy / transformed3.z;
            bool2 condition22 = ratio3 >= -1.0;
            bool2 condition23 = 1.0 >= ratio3;
            bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
            float2 transformed4 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascadeHistory0[0].textureMatrix).xy;
            int value19;
            if (!condition24)
            {
                float3 transformed5 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascadeHistory0[1].cullMatrix).xyw;
                float2 ratio4 = transformed5.xy / transformed5.z;
                bool2 condition25 = ratio4 >= -1.0;
                bool2 condition26 = 1.0 >= ratio4;
                bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
                transformed4 = condition27
                    ? mul(float4(input.texcoord3.xyz, 1.0), g_afCascadeHistory0[1].textureMatrix).xy : transformed4;
                value19 = condition27 ? 1 : -1;
            }
            else
            {
                value19 = !condition24 ? -1 : 0;
            }
            bool condition28 = value19 >= 0;
            float2 afAtlasTexturePrevFrame0Xy;
            if (condition28)
            {
                afAtlasTexturePrevFrame0Xy = tex2Dlod(g_afAtlasSamplerPrevFrame0Sampler,
                    float4(transformed4, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexturePrevFrame0Xy = 0.0;
            }
            bool condition29 = 0.0 != (condition28 ? 1.0 : 0.0) * g_afElementsMask[0];
            float2 product23 = g_forceFactor * 1.0 * 0.04 * (condition28 ? afAtlasTexturePrevFrame0Xy : 0.0);
            float vectorLength1 = length(product23);
            bool condition30 = 0.001 < vectorLength1;
            float2 ratio5 = product23 / vectorLength1;
            float value20 = min(vectorLength1, 1.0);
            float value21 = sqrt(1.0 - value20 * value20);
            float product24 = ratio5.y * value20;
            float product25 = sum51.z * -(ratio5.x * -value20);
            sum51 = condition29 ? (condition30
                ? float3(sum51.x + product24 * sum51.z, sum51.y + product25, 0.0 + sum51.z * value21) : sum51) : sum51;
        }
    }
    float3 product26 = sum51 * input.texcoord6.y;
    float sum97 = input.texcoord7.w * 5.0 - 4.0;
    float sum98 = 0.5 - input.texcoord7.w;
    float3 sum99 = input.tangent0.z * sum
        + (input.tangent0.x * input.texcoord4.zxy + input.tangent0.y * input.texcoord5.zxy);
    output.sv_position0 = mul(float4(float3(sum48, sum49, sum50), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(input.texcoord7.xyz, input.texcoord5.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, input.texcoord4.w * 0.5);
    output.color1 = float2(max(sum98 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum97) / (1.0 - sum97), 0.0));
    output.texcoord6 = input.texcoord0.zw;
    output.texcoord2 = float4(sum48, sum49, sum50, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum99.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum99 - sum99.zxy * sum1 : 0.0;
    output.texcoord5 = mul(float4(float3(product26.y + input.texcoord3.x, product26.z + input.texcoord3.y, product26.x
        + input.texcoord3.z), 1.0), g_reprojectionMat).xyw;
    output.texcoord7 = input.texcoord5.xyz;
    return output;
}

PS_OUTPUT_1 fxo_entry8(VS_OUTPUT_2 input, bool input11 : SV_IsFrontFace, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float3 value = g_mirrorFaceNormal ? (input11 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float value7, value9;
    float2 value5;
    float3 product, value6, value8;
    if (g_detailMapEnabled)
    {
        float4 detailNormalMapSample = tex2D(detailNormalSampler, input.texcoord6);
        float4 blended = lerp(tex2D(diffuseSampler, input.texcoord0.xy), tex2D(detailDiffuseSampler, input.texcoord6),
            detailNormalMapSample.z);
        float2 sum = tex2D(normalSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
        float value1 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
        float2 sum1 = detailNormalMapSample.yw * 2.0 - 1.0;
        float value2 = sqrt(1.0 - min(dot(sum1.yx, sum1.yx), 1.0));
        float2 value3 = g_normalMapEnabled ? lerp(sum, sum1, detailNormalMapSample.z) : 0.0;
        product = float3(blended.w, 0.23, 0.0);
        if (WriteGBufferVelocity)
        {
            value5 = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
        }
        value7 = 1.0 - input.texcoord2.w;
        value9 = g_materialUsage.w * g_materialUsage.y;
        value6 = (g_normalMapEnabled ? (g_normalMapEnabled ? lerp(value1, value2, detailNormalMapSample.z) : 1.0)
            * value + (value3.y * input.texcoord3 + value3.x * input.texcoord4) : value) * 0.5 + 0.5;
        value8 = blended.xyz;
    }
    else
    {
        float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0.xy);
        float value4;
        float2 sum2;
        if (g_normalMapEnabled)
        {
            sum2 = tex2D(normalSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
            value4 = sqrt(1.0 - min(dot(sum2.yx, sum2.yx), 1.0));
        }
        else
        {
            value4 = 0.0;
            sum2 = 0.0;
        }
        float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
        product = specularMapSample.yzw * g_materialUsage.xxw;
        float product1 = specularMapSample.x * input.texcoord2.w;
        if (WriteGBufferVelocity)
        {
            value5 = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
        }
        value7 = 1.0 - input.texcoord2.w * specularMapSample.x;
        value9 = g_materialUsage.w * g_materialUsage.y;
        value6 = (g_normalMapEnabled ? value4 * value + (sum2.y * input.texcoord3 + sum2.x * input.texcoord4) : value)
            * 0.5 + 0.5;
        value8 = lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * input.color0.xyz * 2.0,
            lerp(product1 * product1 * product.z, specularMapSample.w * g_materialUsage.w, input.color1.x)
            * input.color1.y);
    }
    output.sv_target0 = float4(product.yxz, 0.011764707);
    output.sv_target1 = float4(value6, value7);
    output.sv_target2 = float4(value8, value9);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = value5;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    return output;
}

VS_OUTPUT_1 fxo_entry9(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum1 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);
    bool condition = g_windQuality >= 3;
    if (!(0.0 >= g_windVector.w || condition))
    {
        float3 value7;
        if (g_instances[0].right_lod.w >= 2.0 || g_windQuality >= 2)
        {
            float product1 = max(sum1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition1 = product1 != 0.0;
            float power = pow(abs(product1), g_windAnimationParams.global.w);
            float sum2 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum3 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum4 = abs(sum2) * abs(sum2) * (3.0 - abs(sum2) * 2.0) - 0.5;
            float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
            float sum6 = sum5 * 2.0;
            value7 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum6 * sum6 + sum4 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum1.yx, sum1.z);
        }
        else
        {
            float3 value6;
            if (g_windQuality == 0)
            {
                float2 sum7 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum8 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum9 = sum8 + input.texcoord1.y;
                float sum10 = frac(sum9 + 0.5) * 2.0 - 1.0;
                float sum11 = frac(sum8 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum12 = frac(sum9 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum13 = abs(sum10) * abs(sum10) * (3.0 - abs(sum10) * 2.0) - 0.5;
                float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                float sum15 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum16 = sum13 * 2.0;
                float sum17 = sum14 * 2.0;
                float sum18 = sum15 * 2.0;
                float product3 = sum18 * sum17;
                bool condition2 = product3 < 0.0;
                float value = condition2 ? -1.0 : 1.0;
                float value1 = condition2 ? -product3 : product3;
                float product4 = lerp(value1 * (value - sum17 * sum18) + product3, value, value1)
                    * g_windAnimationParams.branchTwitch.x;
                float sum19 = frac(sum8 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum20 = abs(sum19) * abs(sum19) * (3.0 - abs(sum19) * 2.0) - 0.5;
                float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum16 : sum20 * 2.0 * sum16 + sum16;
                float3 blended1 = lerp(float3(sum7.yx * input.texcoord1.x * value2 * g_windAnimationParams.branch.y
                    + sum1.xy, product2 * value2 * g_windAnimationParams.branch.y + sum1.z), sum1,
                    g_instances[0].right_lod.w * 0.5);
                float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product5 != 0.0;
                float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                float sum21 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum22 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum23 = abs(sum21) * abs(sum21) * (3.0 - abs(sum21) * 2.0) - 0.5;
                float sum24 = abs(sum22) * abs(sum22) * (3.0 - abs(sum22) * 2.0) - 0.5;
                float sum25 = sum24 * 2.0;
                float2 sum26 = g_windVector.xz
                    * ((condition3 ? power1 : product5)
                    * (g_windAnimationParams.global.y * (sum25 * sum25 + sum23 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                value6 = length(blended1.yzx) * normalize(float3(sum26.x, blended1.z, sum26.y));
            }
            else
            {
                float2 sum27 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum28 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum29 = sum28 + input.texcoord1.y;
                float sum30 = frac(sum29 + 0.5) * 2.0 - 1.0;
                float sum31 = frac(sum28 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum32 = frac(sum29 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum33 = abs(sum30) * abs(sum30) * (3.0 - abs(sum30) * 2.0) - 0.5;
                float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                float sum35 = abs(sum32) * abs(sum32) * (3.0 - abs(sum32) * 2.0) - 0.5;
                float sum36 = sum33 * 2.0;
                float sum37 = sum34 * 2.0;
                float sum38 = sum35 * 2.0;
                float product7 = sum38 * sum37;
                bool condition4 = product7 < 0.0;
                float value3 = condition4 ? -1.0 : 1.0;
                float value4 = condition4 ? -product7 : product7;
                float product8 = lerp(value4 * (value3 - sum37 * sum38) + product7, value3, value4)
                    * g_windAnimationParams.branchTwitch.x;
                float sum39 = frac(sum28 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum40 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum36 : sum40 * 2.0 * sum36 + sum36;
                float3 blended2 = lerp(float3(sum27.yx * input.texcoord1.x * value5 * g_windAnimationParams.branch.y
                    + sum1.xy, product6 * value5 * g_windAnimationParams.branch.y + sum1.z), sum1,
                    g_instances[0].right_lod.w * 0.5);
                float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product9 != 0.0;
                float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                float sum41 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum42 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum43 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum44 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum45 = sum44 * 2.0;
                float2 sum46 = g_windVector.xz
                    * ((condition5 ? power2 : product9)
                    * (g_windAnimationParams.global.y * (sum45 * sum45 + sum43 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                value6 = length(blended2.yzx) * normalize(float3(sum46.x, blended2.z, sum46.y));
            }
            value7 = value6.xzy;
        }
        sum1 = lerp(sum1, value7.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    if (g_modelType != 0)
    {
        if (!(condition || g_forceFieldMode < 2))
        {
            float3 transformed = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition6 = ratio >= -1.0;
            bool2 condition7 = 1.0 >= ratio;
            bool condition8 = condition7.y && condition7.x && condition6.y && condition6.x;
            float2 transformed1 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value8;
            if (!condition8)
            {
                float3 transformed2 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio1 = transformed2.xy / transformed2.z;
                bool2 condition9 = ratio1 >= -1.0;
                bool2 condition10 = 1.0 >= ratio1;
                bool condition11 = condition10.y && condition10.x && condition9.y && condition9.x;
                transformed1 = condition11 ? mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value8 = condition11 ? 1 : -1;
            }
            else
            {
                value8 = !condition8 ? -1 : 0;
            }
            bool condition12 = value8 >= 0;
            float2 afAtlasTexture0Xy;
            if (condition12)
            {
                afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexture0Xy = 0.0;
            }
            bool condition13 = 0.0 != (condition12 ? 1.0 : 0.0) * g_afElementsMask[0];
            float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
            float vectorLength = length(product10);
            bool condition14 = 0.001 < vectorLength;
            float2 ratio2 = product10 / vectorLength;
            float value9 = min(vectorLength, 1.0);
            float value10 = sqrt(1.0 - value9 * value9);
            float product11 = ratio2.y * value9;
            float product12 = sum1.z * -(ratio2.x * -value9);
            sum1 = condition13 ? (condition14
                ? float3(sum1.x + sum1.z * product11, sum1.y + product12, 0.0 + sum1.z * value10) : sum1) : sum1;
        }
    }
    float3 sum47 = sum1 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float4 transformed3 = mul(float4(sum47.yzx, 1.0), g_jitteredViewProjMat);
    output.sv_position0 = transformed3;
    output.texcoord0 = float4(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0), transformed3.w);
    output.texcoord1 = sum47.yzx;
    output.texcoord2 = input.normal0.z * sum.yzx
        + (input.normal0.x * g_instances[0].right_lod.xyz + input.normal0.y * g_instances[0].up_opacity.xyz);
    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_1 input, uniform bool GbufferDepthClip)
{
    PS_OUTPUT output;
    float normalMapZ;
    if (g_detailMapEnabled)
    {
        normalMapZ = tex2D(normalSampler, input.texcoord0.xy).z;
    }
    else
    {
        normalMapZ = tex2D(depthSampler, input.texcoord0.xy).w;
    }
    output.sv_target0 = 0.0;
    if (GbufferDepthClip)
    {
        if (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(input.sv_position0.xy * g_screen.zw, 0.0, 1.0)).x)
            * g_farPlane.x - input.texcoord0.w < 0.0)
        {
            discard;
        }
    }
    if (normalMapZ * (1.0 - input.texcoord0.z) - g_alphaThreshold < 0.0)
    {
        discard;
    }
    return output;
}

VS_OUTPUT_2 fxo_entry11(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum2 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);
    bool condition = g_windQuality >= 3;
    if (!(condition || 0.0 >= g_windVector.w))
    {
        float3 value7;
        if (g_instances[0].right_lod.w >= 2.0 || g_windQuality >= 2)
        {
            float product1 = max(sum2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition1 = product1 != 0.0;
            float power = pow(abs(product1), g_windAnimationParams.global.w);
            float sum3 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum4 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
            float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
            float sum7 = sum6 * 2.0;
            value7 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value6;
            if (g_windQuality == 0)
            {
                float2 sum8 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum9 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum10 = sum9 + input.texcoord1.y;
                float sum11 = frac(sum10 + 0.5) * 2.0 - 1.0;
                float sum12 = frac(sum9 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum10 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                float sum15 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum16 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum17 = sum14 * 2.0;
                float sum18 = sum15 * 2.0;
                float sum19 = sum16 * 2.0;
                float product3 = sum19 * sum18;
                bool condition2 = product3 < 0.0;
                float value = condition2 ? -1.0 : 1.0;
                float value1 = condition2 ? -product3 : product3;
                float product4 = lerp(value1 * (value - sum18 * sum19) + product3, value, value1)
                    * g_windAnimationParams.branchTwitch.x;
                float sum20 = frac(sum9 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum21 = abs(sum20) * abs(sum20) * (3.0 - abs(sum20) * 2.0) - 0.5;
                float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum17 : sum21 * 2.0 * sum17 + sum17;
                float3 blended1 = lerp(float3(value2 * (sum8.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value2 * product2 * g_windAnimationParams.branch.y + sum2.z), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product5 != 0.0;
                float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                float sum22 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum23 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum24 = abs(sum22) * abs(sum22) * (3.0 - abs(sum22) * 2.0) - 0.5;
                float sum25 = abs(sum23) * abs(sum23) * (3.0 - abs(sum23) * 2.0) - 0.5;
                float sum26 = sum25 * 2.0;
                float2 sum27 = g_windVector.xz
                    * ((condition3 ? power1 : product5)
                    * (g_windAnimationParams.global.y * (sum26 * sum26 + sum24 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                value6 = length(blended1.yzx) * normalize(float3(sum27.x, blended1.z, sum27.y));
            }
            else
            {
                float2 sum28 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum29 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum30 = sum29 + input.texcoord1.y;
                float sum31 = frac(sum30 + 0.5) * 2.0 - 1.0;
                float sum32 = frac(sum29 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum33 = frac(sum30 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                float sum35 = abs(sum32) * abs(sum32) * (3.0 - abs(sum32) * 2.0) - 0.5;
                float sum36 = abs(sum33) * abs(sum33) * (3.0 - abs(sum33) * 2.0) - 0.5;
                float sum37 = sum34 * 2.0;
                float sum38 = sum35 * 2.0;
                float sum39 = sum36 * 2.0;
                float product7 = sum39 * sum38;
                bool condition4 = product7 < 0.0;
                float value3 = condition4 ? -1.0 : 1.0;
                float value4 = condition4 ? -product7 : product7;
                float product8 = lerp(value4 * (value3 - sum38 * sum39) + product7, value3, value4)
                    * g_windAnimationParams.branchTwitch.x;
                float sum40 = frac(sum29 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum37 : sum41 * 2.0 * sum37 + sum37;
                float3 blended2 = lerp(float3(value5 * (sum28.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value5 * product6 * g_windAnimationParams.branch.y + sum2.z), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product9 != 0.0;
                float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                float sum42 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum43 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum44 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum45 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
                float sum46 = sum45 * 2.0;
                float2 sum47 = g_windVector.xz
                    * ((condition5 ? power2 : product9)
                    * (g_windAnimationParams.global.y * (sum46 * sum46 + sum44 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                value6 = length(blended2.yzx) * normalize(float3(sum47.x, blended2.z, sum47.y));
            }
            value7 = value6.xzy;
        }
        sum2 = lerp(sum2, value7.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    if (g_modelType != 0)
    {
        if (!(condition || g_forceFieldMode < 2))
        {
            float3 transformed = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition6 = ratio >= -1.0;
            bool2 condition7 = 1.0 >= ratio;
            bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
            float2 transformed1 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value8;
            if (!condition8)
            {
                float3 transformed2 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio1 = transformed2.xy / transformed2.z;
                bool2 condition9 = ratio1 >= -1.0;
                bool2 condition10 = 1.0 >= ratio1;
                bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;
                transformed1 = condition11 ? mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value8 = condition11 ? 1 : -1;
            }
            else
            {
                value8 = !condition8 ? -1 : 0;
            }
            bool condition12 = value8 >= 0;
            float2 afAtlasTexture0Xy;
            if (condition12)
            {
                afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexture0Xy = 0.0;
            }
            bool condition13 = 0.0 != (condition12 ? 1.0 : 0.0) * g_afElementsMask[0];
            float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
            float vectorLength = length(product10);
            bool condition14 = 0.001 < vectorLength;
            float2 ratio2 = product10 / vectorLength;
            float value9 = min(vectorLength, 1.0);
            float value10 = sqrt(1.0 - value9 * value9);
            float product11 = ratio2.y * value9;
            float product12 = sum2.z * -(ratio2.x * -value9);
            sum2 = condition13 ? (condition14
                ? float3(sum2.x + sum2.z * product11, sum2.y + product12, 0.0 + sum2.z * value10) : sum2) : sum2;
        }
    }
    float3 sum48 = sum2 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float sum49 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum50 = 0.5 - g_instances[0].tint.w;
    float3 sum51 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);
    float value11;
    if (g_asmParams.x != 0.0)
    {
        float3 transformed3 = mul(float4(sum48.yzx, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed3.xy, 0.0, 0.0));
        bool condition15 = asmDistantIndexTextureSample.w != 0.0;
        float2 product13 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy;
        value11 = condition15 ? (transformed3.z
            + asmDistantIndexTextureSample.z < tex2Dlod(g_asmDepthAtlasSamplerPointSampler,
            float4(product13 * transformed3.xy + asmDistantIndexTextureSample.xy, 0.0, 0.0)).x ? 1.0 : 0.0) : 1.0;
    }
    else
    {
        value11 = 1.0;
    }
    output.sv_position0 = mul(float4(sum48.yzx, 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_instances[0].tint.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, value11);
    output.color1 = float2(max(sum50 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum49) / (1.0 - sum49), 0.0));
    output.texcoord6 = input.texcoord0.zw;
    output.texcoord2 = float4(sum48.yzx, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum51.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum51 - sum51.zxy * sum1 : 0.0;
    output.texcoord5 = 0.0;
    output.texcoord7 = g_instances[0].up_opacity.xyz;
    return output;
}

PS_OUTPUT fxo_entry12(VS_OUTPUT_2 input, bool input11 : SV_IsFrontFace)
{
    PS_OUTPUT output;
    float3 value = g_mirrorFaceNormal ? (input11 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float3 power = pow(tex2D(diffuseSampler, input.texcoord0.xy).xyz, g_gammaCorrection.x);
    float detailNormalMapZ;
    float3 value1;
    if (g_detailMapEnabled)
    {
        value1 = pow(tex2D(detailDiffuseSampler, input.texcoord6).xyz, g_gammaCorrection.x);
        detailNormalMapZ = tex2D(detailNormalSampler, input.texcoord6).z;
    }
    else
    {
        value1 = power;
        detailNormalMapZ = 0.0;
    }
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float2 product = specularMapSample.yw * g_materialUsage.xw;
    float product1 = specularMapSample.x * input.texcoord2.w;
    float3 power1 = pow(lerp(power, value1, detailNormalMapZ), g_gammaCorrection.y);
    float3 power2 = pow(lerp(power1, power1 * input.color0.xyz * 2.0,
        lerp(product1 * product1 * product.y, specularMapSample.w * g_materialUsage.w, input.color1.x)
        * input.color1.y), g_gammaCorrection.x);
    float sum = max(max(power2.z, power2.y), power2.x) + 0.00001;
    float3 ratio = power2 / sum;
    float3 product2 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction = normalize(g_cameraPos.xyz - input.texcoord2.xyz);
    float dotProduct = dot(value, -g_sunLight.m_dir);
    float factor = saturate(dotProduct);
    float dotProduct1 = dot(g_sh9[0].wyz, value);
    float dotProduct2 = dot(g_sh9[1].wyz, value);
    float dotProduct3 = dot(g_sh9[2].wyz, value);
    float4 product3 = value.yzzx * value.xyzz;
    float3 product4 = g_sh9[6].xyz * (value.x * value.x - value.y * value.y);
    float sum1 = product4.x + dot(g_sh9[3], product3);
    float sum2 = product4.y + dot(g_sh9[4], product3);
    float sum3 = product4.z + dot(g_sh9[5], product3);
    float value2 = max(sum1 + (dotProduct1 + g_sh9[0].x), 0.0001);
    float value3 = max(sum2 + (dotProduct2 + g_sh9[1].x), 0.0001);
    float value4 = max(sum3 + (dotProduct3 + g_sh9[2].x), 0.0001);
    float sum4 = sum1 + (g_sh9[0].x - dotProduct1);
    float sum5 = sum2 + (g_sh9[1].x - dotProduct2);
    float sum6 = sum3 + (g_sh9[2].x - dotProduct3);
    float factor1 = saturate(tex2Dlod(g_EnvBRDFLutSampler,
        float4(float2(1.0 - product.x * product.x, abs(dot(direction, value))), 0.0, 0.0)).z);
    float3 product5 = product.y * (min(sum * 1.5, 1.0) * ratio);
    float product6 = input.texcoord2.w * input.texcoord2.w;
    float sum7 = power2.x * (value2 * input.texcoord2.w * g_sunLight.m_ambientTint.x) * factor1 + product6
        * (max(sum4, 0.0001) * product5.x);
    float sum8 = power2.y * (value3 * input.texcoord2.w * g_sunLight.m_ambientTint.y) * factor1 + product6
        * (max(sum5, 0.0001) * product5.y);
    float sum9 = power2.z * (value4 * input.texcoord2.w * g_sunLight.m_ambientTint.z) * factor1 + product6
        * (max(sum6, 0.0001) * product5.z);
    float factor2 = saturate(dot(direction, g_sunLight.m_dir));
    float product7 = ratio.x * ratio.x;
    float2 product8 = ratio.yz * (ratio.yz * float2(0.8, 0.6));
    float product9 = factor2 * factor2;
    float2 product10 = product9 * (product.y * product8);
    float factor3 = saturate(-dotProduct);
    float product11 = factor3 * (product9 * (product.y * product7)) * 0.47746485;
    float product12 = product7 * 0.3183099;
    float product13 = sum * (factor * (1.0 - specularMapSample.w * g_materialUsage.w) + product.y - factor);
    float3 product14 = power2 * (factor * 0.3183099);
    float2 product15 = product2.yz
        * (product14.yz + product8 * 0.3183099 * (product13 + factor3 * product10 * 0.47746485)) * input.texcoord1.w;
    output.sv_target0 = float4(product2.x * (product14.x + product12 * (product13 + product11)) * input.texcoord1.w
        + sum7, product15.x + sum8, product15.y + sum9, input.color0.w);
    return output;
}

VS_OUTPUT_2 fxo_entry13(VS_INPUT input, uniform bool WriteGBufferVelocity)
{
    VS_OUTPUT_2 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum2 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);
    bool condition = g_windQuality >= 3;
    bool condition1 = condition || 0.0 >= g_windVector.w;
    float3 value8;
    if (!condition1)
    {
        float3 value7;
        if (g_instances[0].right_lod.w >= 2.0 || g_windQuality >= 2)
        {
            float product1 = max(sum2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product1 != 0.0;
            float power = pow(abs(product1), g_windAnimationParams.global.w);
            float sum3 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum4 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
            float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
            float sum7 = sum6 * 2.0;
            value7 = float3(g_windVector.xz
                * ((condition2 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value6;
            if (g_windQuality == 0)
            {
                float2 sum8 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum9 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum10 = sum9 + input.texcoord1.y;
                float sum11 = frac(sum10 + 0.5) * 2.0 - 1.0;
                float sum12 = frac(sum9 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum10 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                float sum15 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum16 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum17 = sum14 * 2.0;
                float sum18 = sum15 * 2.0;
                float sum19 = sum16 * 2.0;
                float product3 = sum19 * sum18;
                bool condition3 = product3 < 0.0;
                float value = condition3 ? -1.0 : 1.0;
                float value1 = condition3 ? -product3 : product3;
                float product4 = lerp(value1 * (value - sum18 * sum19) + product3, value, value1)
                    * g_windAnimationParams.branchTwitch.x;
                float sum20 = frac(sum9 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum21 = abs(sum20) * abs(sum20) * (3.0 - abs(sum20) * 2.0) - 0.5;
                float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum17 : sum21 * 2.0 * sum17 + sum17;
                float3 blended1 = lerp(float3(value2 * (sum8.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value2 * product2 * g_windAnimationParams.branch.y + sum2.z), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition4 = product5 != 0.0;
                float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                float sum22 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum23 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum24 = abs(sum22) * abs(sum22) * (3.0 - abs(sum22) * 2.0) - 0.5;
                float sum25 = abs(sum23) * abs(sum23) * (3.0 - abs(sum23) * 2.0) - 0.5;
                float sum26 = sum25 * 2.0;
                float2 sum27 = g_windVector.xz
                    * ((condition4 ? power1 : product5)
                    * (g_windAnimationParams.global.y * (sum26 * sum26 + sum24 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                value6 = length(blended1.yzx) * normalize(float3(sum27.x, blended1.z, sum27.y));
            }
            else
            {
                float2 sum28 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum29 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum30 = sum29 + input.texcoord1.y;
                float sum31 = frac(sum30 + 0.5) * 2.0 - 1.0;
                float sum32 = frac(sum29 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum33 = frac(sum30 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                float sum35 = abs(sum32) * abs(sum32) * (3.0 - abs(sum32) * 2.0) - 0.5;
                float sum36 = abs(sum33) * abs(sum33) * (3.0 - abs(sum33) * 2.0) - 0.5;
                float sum37 = sum34 * 2.0;
                float sum38 = sum35 * 2.0;
                float sum39 = sum36 * 2.0;
                float product7 = sum39 * sum38;
                bool condition5 = product7 < 0.0;
                float value3 = condition5 ? -1.0 : 1.0;
                float value4 = condition5 ? -product7 : product7;
                float product8 = lerp(value4 * (value3 - sum38 * sum39) + product7, value3, value4)
                    * g_windAnimationParams.branchTwitch.x;
                float sum40 = frac(sum29 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum37 : sum41 * 2.0 * sum37 + sum37;
                float3 blended2 = lerp(float3(value5 * (sum28.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value5 * product6 * g_windAnimationParams.branch.y + sum2.z), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition6 = product9 != 0.0;
                float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                float sum42 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum43 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum44 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum45 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
                float sum46 = sum45 * 2.0;
                float2 sum47 = g_windVector.xz
                    * ((condition6 ? power2 : product9)
                    * (g_windAnimationParams.global.y * (sum46 * sum46 + sum44 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                value6 = length(blended2.yzx) * normalize(float3(sum47.x, blended2.z, sum47.y));
            }
            value7 = value6.xzy;
        }
        value8 = lerp(sum2, value7.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    else
    {
        value8 = sum2;
    }
    bool condition7 = g_modelType != 0;
    if (condition7)
    {
        if (!(condition || g_forceFieldMode < 2))
        {
            float3 transformed = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition8 = ratio >= -1.0;
            bool2 condition9 = 1.0 >= ratio;
            bool condition10 = condition9.y && condition9.x && condition8.y && condition8.x;
            float2 transformed1 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value9;
            if (!condition10)
            {
                float3 transformed2 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio1 = transformed2.xy / transformed2.z;
                bool2 condition11 = ratio1 >= -1.0;
                bool2 condition12 = 1.0 >= ratio1;
                bool condition13 = condition12.y && condition12.x && condition11.y && condition11.x;
                transformed1 = condition13 ? mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value9 = condition13 ? 1 : -1;
            }
            else
            {
                value9 = !condition10 ? -1 : 0;
            }
            bool condition14 = value9 >= 0;
            float2 afAtlasTexture0Xy;
            if (condition14)
            {
                afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexture0Xy = 0.0;
            }
            bool condition15 = 0.0 != (condition14 ? 1.0 : 0.0) * g_afElementsMask[0];
            float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition14 ? afAtlasTexture0Xy : 0.0);
            float vectorLength = length(product10);
            bool condition16 = 0.001 < vectorLength;
            float2 ratio2 = product10 / vectorLength;
            float value10 = min(vectorLength, 1.0);
            float value11 = sqrt(1.0 - value10 * value10);
            float product11 = ratio2.y * value10;
            float product12 = value8.z * -(ratio2.x * -value10);
            value8 = condition15 ? (condition16
                ? float3(value8.x + value8.z * product11, value8.y + product12, 0.0 + value8.z * value11) : value8)
                : value8;
        }
    }
    float3 sum48 = value8 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float sum94 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum95 = 0.5 - g_instances[0].tint.w;
    float3 sum96 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);
    output.sv_position0 = mul(float4(sum48.yzx, 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_instances[0].tint.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, g_instances[0].right_lod.w * 0.5);
    output.color1 = float2(max(sum95 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum94) / (1.0 - sum94), 0.0));
    output.texcoord6 = input.texcoord0.zw;
    output.texcoord2 = float4(sum48.yzx, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum96.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum96 - sum96.zxy * sum1 : 0.0;
    output.texcoord7 = g_instances[0].up_opacity.xyz;
    if (WriteGBufferVelocity)
    {
        if (!condition1)
        {
            float3 value19;
            if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
            {
                float product13 = max(sum2.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                    * g_prevWindAnimationParams.global.z;
                bool condition17 = product13 != 0.0;
                float power3 = pow(abs(product13), g_prevWindAnimationParams.global.w);
                float sum49 = frac(g_instances[0].pos.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum50 = frac(g_prevWindAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum51 = abs(sum49) * abs(sum49) * (3.0 - abs(sum49) * 2.0) - 0.5;
                float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float sum53 = sum52 * 2.0;
                value19 = float3(g_windVector.xz
                    * ((condition17 ? power3 : product13)
                    * (g_prevWindAnimationParams.global.y * (sum53 * sum53 + sum51 * 2.0)
                    + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + sum2.yx,
                    sum2.z);
            }
            else
            {
                float3 value18;
                if (g_windQuality == 0)
                {
                    float2 sum54 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product14 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum55 = g_instances[0].pos.y + g_instances[0].pos.x + g_prevWindAnimationParams.branch.x;
                    float sum56 = sum55 + input.texcoord1.y;
                    float sum57 = frac(sum56 + 0.5) * 2.0 - 1.0;
                    float sum58 = frac(sum55 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5)
                        * 2.0 - 1.0;
                    float sum59 = frac(sum56 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum60 = abs(sum57) * abs(sum57) * (3.0 - abs(sum57) * 2.0) - 0.5;
                    float sum61 = abs(sum58) * abs(sum58) * (3.0 - abs(sum58) * 2.0) - 0.5;
                    float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                    float sum63 = sum60 * 2.0;
                    float sum64 = sum61 * 2.0;
                    float sum65 = sum62 * 2.0;
                    float product15 = sum65 * sum64;
                    bool condition18 = product15 < 0.0;
                    float value12 = condition18 ? -1.0 : 1.0;
                    float value13 = condition18 ? -product15 : product15;
                    float product16 = lerp(value13 * (value12 - sum64 * sum65) + product15, value12, value13)
                        * g_prevWindAnimationParams.branchTwitch.x;
                    float sum66 = frac(sum55 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum67 = abs(sum66) * abs(sum66) * (3.0 - abs(sum66) * 2.0) - 0.5;
                    float value14 = g_windBranchOscComplex ? product16 * (1.0 - g_windVector.w)
                        + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum63 : sum67 * 2.0 * sum63 + sum63;
                    float3 blended3 = lerp(float3(value14 * (sum54.yx * input.texcoord1.x)
                        * g_prevWindAnimationParams.branch.y + sum2.xy, value14 * product14
                        * g_prevWindAnimationParams.branch.y + sum2.z), sum2, g_instances[0].right_lod.w * 0.5);
                    float product17 = max(blended3.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                        * g_prevWindAnimationParams.global.z;
                    bool condition19 = product17 != 0.0;
                    float power4 = pow(abs(product17), g_prevWindAnimationParams.global.w);
                    float sum68 = frac(g_instances[0].pos.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum69 = frac(g_prevWindAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0
                        - 1.0;
                    float sum70 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                    float sum71 = abs(sum69) * abs(sum69) * (3.0 - abs(sum69) * 2.0) - 0.5;
                    float sum72 = sum71 * 2.0;
                    float2 sum73 = g_windVector.xz
                        * ((condition19 ? power4 : product17)
                        * (g_prevWindAnimationParams.global.y * (sum72 * sum72 + sum70 * 2.0)
                        + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z))
                        + blended3.yx;
                    value18 = length(blended3.yzx) * normalize(float3(sum73.x, blended3.z, sum73.y));
                }
                else
                {
                    float2 sum74 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product18 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum75 = g_instances[0].pos.y + g_instances[0].pos.x + g_prevWindAnimationParams.branch.x;
                    float sum76 = sum75 + input.texcoord1.y;
                    float sum77 = frac(sum76 + 0.5) * 2.0 - 1.0;
                    float sum78 = frac(sum75 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5)
                        * 2.0 - 1.0;
                    float sum79 = frac(sum76 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum80 = abs(sum77) * abs(sum77) * (3.0 - abs(sum77) * 2.0) - 0.5;
                    float sum81 = abs(sum78) * abs(sum78) * (3.0 - abs(sum78) * 2.0) - 0.5;
                    float sum82 = abs(sum79) * abs(sum79) * (3.0 - abs(sum79) * 2.0) - 0.5;
                    float sum83 = sum80 * 2.0;
                    float sum84 = sum81 * 2.0;
                    float sum85 = sum82 * 2.0;
                    float product19 = sum85 * sum84;
                    bool condition20 = product19 < 0.0;
                    float value15 = condition20 ? -1.0 : 1.0;
                    float value16 = condition20 ? -product19 : product19;
                    float product20 = lerp(value16 * (value15 - sum84 * sum85) + product19, value15, value16)
                        * g_prevWindAnimationParams.branchTwitch.x;
                    float sum86 = frac(sum75 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum87 = abs(sum86) * abs(sum86) * (3.0 - abs(sum86) * 2.0) - 0.5;
                    float value17 = g_windBranchOscComplex ? product20 * (1.0 - g_windVector.w)
                        + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum83 : sum87 * 2.0 * sum83 + sum83;
                    float3 blended4 = lerp(float3(value17 * (sum74.yx * input.texcoord1.x)
                        * g_prevWindAnimationParams.branch.y + sum2.xy, value17 * product18
                        * g_prevWindAnimationParams.branch.y + sum2.z), sum2, g_instances[0].right_lod.w * 0.5);
                    float product21 = max(blended4.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                        * g_prevWindAnimationParams.global.z;
                    bool condition21 = product21 != 0.0;
                    float power5 = pow(abs(product21), g_prevWindAnimationParams.global.w);
                    float sum88 = frac(g_instances[0].pos.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum89 = frac(g_prevWindAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0
                        - 1.0;
                    float sum90 = abs(sum88) * abs(sum88) * (3.0 - abs(sum88) * 2.0) - 0.5;
                    float sum91 = abs(sum89) * abs(sum89) * (3.0 - abs(sum89) * 2.0) - 0.5;
                    float sum92 = sum91 * 2.0;
                    float2 sum93 = g_windVector.xz
                        * ((condition21 ? power5 : product21)
                        * (g_prevWindAnimationParams.global.y * (sum92 * sum92 + sum90 * 2.0)
                        + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z))
                        + blended4.yx;
                    value18 = length(blended4.yzx) * normalize(float3(sum93.x, blended4.z, sum93.y));
                }
                value19 = value18.xzy;
            }
            sum2 = lerp(sum2, value19.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
        }
        if (condition7)
        {
            if (!(condition || g_forceFieldMode < 2))
            {
                float3 transformed3 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascadeHistory0[0].cullMatrix).xyw;
                float2 ratio3 = transformed3.xy / transformed3.z;
                bool2 condition22 = ratio3 >= -1.0;
                bool2 condition23 = 1.0 >= ratio3;
                bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
                float2 transformed4 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascadeHistory0[0].textureMatrix).xy;
                int value20;
                if (!condition24)
                {
                    float3 transformed5 = mul(float4(g_instances[0].pos.xyz, 1.0),
                        g_afCascadeHistory0[1].cullMatrix).xyw;
                    float2 ratio4 = transformed5.xy / transformed5.z;
                    bool2 condition25 = ratio4 >= -1.0;
                    bool2 condition26 = 1.0 >= ratio4;
                    bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
                    transformed4 = condition27
                        ? mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascadeHistory0[1].textureMatrix).xy
                        : transformed4;
                    value20 = condition27 ? 1 : -1;
                }
                else
                {
                    value20 = !condition24 ? -1 : 0;
                }
                bool condition28 = value20 >= 0;
                float2 afAtlasTexturePrevFrame0Xy;
                if (condition28)
                {
                    afAtlasTexturePrevFrame0Xy = tex2Dlod(g_afAtlasSamplerPrevFrame0Sampler,
                        float4(transformed4, 0.0, 0.0)).xy;
                }
                else
                {
                    afAtlasTexturePrevFrame0Xy = 0.0;
                }
                bool condition29 = 0.0 != (condition28 ? 1.0 : 0.0) * g_afElementsMask[0];
                float2 product22 = g_forceFactor * 1.0 * 0.04 * (condition28 ? afAtlasTexturePrevFrame0Xy : 0.0);
                float vectorLength1 = length(product22);
                bool condition30 = 0.001 < vectorLength1;
                float2 ratio5 = product22 / vectorLength1;
                float value21 = min(vectorLength1, 1.0);
                float value22 = sqrt(1.0 - value21 * value21);
                float product23 = ratio5.y * value21;
                float product24 = sum2.z * -(ratio5.x * -value21);
                sum2 = condition29 ? (condition30
                    ? float3(sum2.x + product23 * sum2.z, sum2.y + product24, 0.0 + sum2.z * value22) : sum2) : sum2;
            }
        }
        output.texcoord5 = mul(float4(sum2.yzx * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }
    return output;
}

PS_OUTPUT_1 fxo_entry14(VS_OUTPUT_2 input, bool input11 : SV_IsFrontFace, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float3 value = g_mirrorFaceNormal ? (input11 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float value9, value11;
    float2 value7;
    float3 product, value8, value10;
    if (g_detailMapEnabled)
    {
        float4 normalMapSample = tex2D(normalSampler, input.texcoord0.xy);
        float4 detailNormalMapSample = tex2D(detailNormalSampler, input.texcoord6);
        float4 blended = lerp(tex2D(diffuseSampler, input.texcoord0.xy), tex2D(detailDiffuseSampler, input.texcoord6),
            detailNormalMapSample.z);
        float2 sum = normalMapSample.yw * 2.0 - 1.0;
        float value1 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
        float2 sum1 = detailNormalMapSample.yw * 2.0 - 1.0;
        float value2 = sqrt(1.0 - min(dot(sum1.yx, sum1.yx), 1.0));
        float2 value3 = g_normalMapEnabled ? lerp(sum, sum1, detailNormalMapSample.z) : 0.0;
        float sum2 = 1.0 - input.texcoord0.z;
        float4 noiseMapSample = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
        float value4;
        if (sum2 < 0.9375)
        {
            value4 = floor(sum2 + noiseMapSample.y);
        }
        else
        {
            value4 = 1.0;
        }
        if (normalMapSample.z * value4 - g_alphaThreshold < 0.0)
        {
            discard;
        }
        product = float3(blended.w, 0.23, 0.0);
        if (WriteGBufferVelocity)
        {
            value7 = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
        }
        value9 = 1.0 - input.texcoord2.w;
        value11 = g_materialUsage.w * g_materialUsage.y;
        value8 = (g_normalMapEnabled ? (g_normalMapEnabled ? lerp(value1, value2, detailNormalMapSample.z) : 1.0)
            * value + (value3.y * input.texcoord3 + value3.x * input.texcoord4) : value) * 0.5 + 0.5;
        value10 = blended.xyz;
    }
    else
    {
        float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0.xy);
        float value5;
        float2 sum3;
        if (g_normalMapEnabled)
        {
            sum3 = tex2D(normalSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
            value5 = sqrt(1.0 - min(dot(sum3.yx, sum3.yx), 1.0));
        }
        else
        {
            value5 = 0.0;
            sum3 = 0.0;
        }
        float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
        product = specularMapSample.yzw * g_materialUsage.xxw;
        float sum4 = 1.0 - input.texcoord0.z;
        float4 noiseMapSample1 = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
        float value6;
        if (sum4 < 0.9375)
        {
            value6 = floor(sum4 + noiseMapSample1.y);
        }
        else
        {
            value6 = 1.0;
        }
        if (diffuseMapSample.w * value6 - g_alphaThreshold < 0.0)
        {
            discard;
        }
        float product1 = specularMapSample.x * input.texcoord2.w;
        if (WriteGBufferVelocity)
        {
            value7 = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
        }
        value9 = 1.0 - input.texcoord2.w * specularMapSample.x;
        value11 = g_materialUsage.w * g_materialUsage.y;
        value8 = (g_normalMapEnabled ? value5 * value + (sum3.y * input.texcoord3 + sum3.x * input.texcoord4) : value)
            * 0.5 + 0.5;
        value10 = lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * input.color0.xyz * 2.0,
            lerp(product1 * product1 * product.z, specularMapSample.w * g_materialUsage.w, input.color1.x)
            * input.color1.y);
    }
    output.sv_target0 = float4(product.yxz, 0.011764707);
    output.sv_target1 = float4(value8, value9);
    output.sv_target2 = float4(value10, value11);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = value7;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    return output;
}

VS_OUTPUT_2 fxo_entry15(VS_INPUT_2 input)
{
    VS_OUTPUT_2 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float2 product = input.texcoord6.x / input.texcoord6.y * blended.xz;
    float3 sum2 = product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);
    bool condition = g_windQuality >= 3;
    if (!(condition || 0.0 >= g_windVector.w))
    {
        float3 value7;
        if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
        {
            float product1 = max(sum2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition1 = product1 != 0.0;
            float power = pow(abs(product1), g_windAnimationParams.global.w);
            float sum3 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum4 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
            float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
            float sum7 = sum6 * 2.0;
            value7 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value6;
            if (g_windQuality == 0)
            {
                float2 sum8 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum9 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum10 = sum9 + input.texcoord1.y;
                float sum11 = frac(sum10 + 0.5) * 2.0 - 1.0;
                float sum12 = frac(sum9 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum10 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                float sum15 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum16 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum17 = sum14 * 2.0;
                float sum18 = sum15 * 2.0;
                float sum19 = sum16 * 2.0;
                float product3 = sum19 * sum18;
                bool condition2 = product3 < 0.0;
                float value = condition2 ? -1.0 : 1.0;
                float value1 = condition2 ? -product3 : product3;
                float product4 = lerp(value1 * (value - sum18 * sum19) + product3, value, value1)
                    * g_windAnimationParams.branchTwitch.x;
                float sum20 = frac(sum9 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum21 = abs(sum20) * abs(sum20) * (3.0 - abs(sum20) * 2.0) - 0.5;
                float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum17 : sum21 * 2.0 * sum17 + sum17;
                float3 blended1 = lerp(float3(value2 * (sum8.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value2 * product2 * g_windAnimationParams.branch.y + sum2.z), sum2, input.texcoord4.w
                    * 0.5);
                float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product5 != 0.0;
                float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                float sum22 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum23 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum24 = abs(sum22) * abs(sum22) * (3.0 - abs(sum22) * 2.0) - 0.5;
                float sum25 = abs(sum23) * abs(sum23) * (3.0 - abs(sum23) * 2.0) - 0.5;
                float sum26 = sum25 * 2.0;
                float2 sum27 = g_windVector.xz
                    * ((condition3 ? power1 : product5)
                    * (g_windAnimationParams.global.y * (sum26 * sum26 + sum24 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                value6 = length(blended1.yzx) * normalize(float3(sum27.x, blended1.z, sum27.y));
            }
            else
            {
                float2 sum28 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum29 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum30 = sum29 + input.texcoord1.y;
                float sum31 = frac(sum30 + 0.5) * 2.0 - 1.0;
                float sum32 = frac(sum29 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum33 = frac(sum30 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                float sum35 = abs(sum32) * abs(sum32) * (3.0 - abs(sum32) * 2.0) - 0.5;
                float sum36 = abs(sum33) * abs(sum33) * (3.0 - abs(sum33) * 2.0) - 0.5;
                float sum37 = sum34 * 2.0;
                float sum38 = sum35 * 2.0;
                float sum39 = sum36 * 2.0;
                float product7 = sum39 * sum38;
                bool condition4 = product7 < 0.0;
                float value3 = condition4 ? -1.0 : 1.0;
                float value4 = condition4 ? -product7 : product7;
                float product8 = lerp(value4 * (value3 - sum38 * sum39) + product7, value3, value4)
                    * g_windAnimationParams.branchTwitch.x;
                float sum40 = frac(sum29 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum37 : sum41 * 2.0 * sum37 + sum37;
                float3 blended2 = lerp(float3(value5 * (sum28.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value5 * product6 * g_windAnimationParams.branch.y + sum2.z), sum2, input.texcoord4.w
                    * 0.5);
                float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product9 != 0.0;
                float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                float sum42 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum43 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum44 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum45 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
                float sum46 = sum45 * 2.0;
                float2 sum47 = g_windVector.xz
                    * ((condition5 ? power2 : product9)
                    * (g_windAnimationParams.global.y * (sum46 * sum46 + sum44 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                value6 = length(blended2.yzx) * normalize(float3(sum47.x, blended2.z, sum47.y));
            }
            value7 = value6.xzy;
        }
        sum2 = lerp(sum2, value7.yxz, input.texcoord5.y * input.texcoord5.y);
    }
    if (g_modelType != 0)
    {
        if (!(condition || g_forceFieldMode < 2))
        {
            float3 transformed = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition6 = ratio >= -1.0;
            bool2 condition7 = 1.0 >= ratio;
            bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
            float2 transformed1 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value8;
            if (!condition8)
            {
                float3 transformed2 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio1 = transformed2.xy / transformed2.z;
                bool2 condition9 = ratio1 >= -1.0;
                bool2 condition10 = 1.0 >= ratio1;
                bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;
                transformed1 = condition11 ? mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value8 = condition11 ? 1 : -1;
            }
            else
            {
                value8 = !condition8 ? -1 : 0;
            }
            bool condition12 = value8 >= 0;
            float2 afAtlasTexture0Xy;
            if (condition12)
            {
                afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexture0Xy = 0.0;
            }
            bool condition13 = 0.0 != (condition12 ? 1.0 : 0.0) * g_afElementsMask[0];
            float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
            float vectorLength = length(product10);
            bool condition14 = 0.001 < vectorLength;
            float2 ratio2 = product10 / vectorLength;
            float value9 = min(vectorLength, 1.0);
            float value10 = sqrt(1.0 - value9 * value9);
            float product11 = ratio2.y * value9;
            float product12 = sum2.z * -(ratio2.x * -value9);
            sum2 = condition13 ? (condition14
                ? float3(sum2.x + product11 * sum2.z, sum2.y + product12, 0.0 + sum2.z * value10) : sum2) : sum2;
        }
    }
    float3 product13 = sum2 * input.texcoord6.y;
    float sum48 = product13.y + input.texcoord3.x;
    float sum49 = product13.z + input.texcoord3.y;
    float sum50 = product13.x + input.texcoord3.z;
    float sum51 = input.texcoord7.w * 5.0 - 4.0;
    float sum52 = 0.5 - input.texcoord7.w;
    float3 sum53 = input.tangent0.z * sum
        + (input.tangent0.x * input.texcoord4.zxy + input.tangent0.y * input.texcoord5.zxy);
    output.sv_position0 = mul(float4(float3(sum48, sum49, sum50), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(input.texcoord7.xyz, input.texcoord5.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, input.texcoord4.w * 0.5);
    output.color1 = float2(max(sum52 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum51) / (1.0 - sum51), 0.0));
    output.texcoord6 = input.texcoord0.zw;
    output.texcoord2 = float4(sum48, sum49, sum50, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum53.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum53 - sum53.zxy * sum1 : 0.0;
    output.texcoord5 = 0.0;
    output.texcoord7 = input.texcoord5.xyz;
    return output;
}

VS_OUTPUT_3 fxo_entry16(VS_INPUT input)
{
    VS_OUTPUT_3 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = (product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float3 sum2 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 sum3 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);
    output.sv_position0 = mul(float4(sum1.yzx, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0.xy;
    output.texcoord4 = input.texcoord0.zw;
    output.texcoord1 = float4(sum2.yzx,
        (min(max(dot(g_instances[0].pos.xyz - sum1.yzx, g_invViewMat[2].xyz), -10.0), 10.0) + 10.0) * 0.05);
    output.texcoord2 = sum3.yzx;
    output.texcoord3 = sum2.zxy * sum3 - sum2 * sum3.zxy;
    return output;
}

PS_OUTPUT fxo_entry17(VS_OUTPUT_3 input, bool input6 : SV_IsFrontFace)
{
    PS_OUTPUT output;
    float value1;
    float2 sum2;
    if (g_detailMapEnabled)
    {
        float4 normalMapSample = tex2D(normalSampler, input.texcoord0);
        if (normalMapSample.z - g_alphaThreshold < 0.0)
        {
            discard;
        }
        float4 detailNormalMapSample = tex2D(detailNormalSampler, input.texcoord4);
        float2 sum = normalMapSample.yw * 2.0 - 1.0;
        float value = min(dot(sum.yx, sum.yx), 1.0);
        float2 sum1 = detailNormalMapSample.yw * 2.0 - 1.0;
        sum2 = lerp(sum, sum1, detailNormalMapSample.z);
        value1 = lerp(sqrt(1.0 - value), sqrt(1.0 - min(dot(sum1.yx, sum1.yx), 1.0)), detailNormalMapSample.z);
    }
    else
    {
        if (tex2D(diffuseSampler, input.texcoord0).w - g_alphaThreshold < 0.0)
        {
            discard;
        }
        sum2 = tex2D(normalSampler, input.texcoord0).yw * 2.0 - 1.0;
        value1 = sqrt(1.0 - min(dot(sum2.yx, sum2.yx), 1.0));
    }
    float3 transformed = mul(value1
        * (g_mirrorFaceNormal ? (input6 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz)
        + (sum2.y * input.texcoord2 + sum2.x * input.texcoord3), (float3x3)g_viewMat);
    output.sv_target0 = float4((transformed.xy + 1.0) * 0.5, (1.0 - transformed.z) * 0.5, input.texcoord1.w);
    return output;
}

VS_OUTPUT_4 fxo_entry18(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float value1 = frac(input.texcoord3.w);
    float product1 = value1 * 10.0;
    float product2 = (input.texcoord3.w - value1) * 0.0390625;
    float2 sum2 = input.texcoord4.xy * 2.0 - 1.0;
    float value2 = sqrt(1.0 - min(dot(sum2, sum2), 1.0));
    float value3 = sin(product.x);
    float value4 = cos(product.x);
    float3 direction = normalize(float3(0.0 * sum2.y - value2 * value3, value3 * sum2.x - sum2.y * value4, value4
        * value2 - sum2.x * 0.0));
    float2 product3 = sum2 * direction.zy;
    float sum4 = value2 * direction.z - product3.y;
    float2 product4 = sum2 * direction.yx;
    float sum3 = product4.x - value2 * direction.x;
    float sum5 = product4.y - product3.x;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value5 = max(vectorLength - g_lodProfile.x, 0.0);
    float sum6 = 0.99 - value5 / g_lodProfile.y;
    float value6 = max(min(max(value5 - g_lodProfile.y - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99), max(sum6, 0.0));
    float sum7 = 0.99 - value6 * value6;
    float value7 = g_grassCrossFade ? product1 : product1 * sum7;
    float value8 = g_grassCrossFade ? product2 : product2 * sum7;
    float value9 = max(g_spaceBound.x - sum, 0.0);
    float value10 = max(g_spaceBound.y - sum1, 0.0);
    float value11 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value12 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = g_sniperMode && g_grassSniperModeBhvr == 2
        && dot(float4(value9, value10, value11, value12), float4(value9, value10, value11, value12)) == 0.0;
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float value13 = 0.0 < value8 * blended.y - 0.1 ? 1.0 : 0.0;
    float value14 = condition ? value13 * (value8 * blended.y) : value8;
    float value15 = g_grassCrossFade ? value6 * value6 : saturate(value6 - 2.0);
    float3 blended1 = lerp(input.position0.xyz, input.position1.xyz, value6 - floor(value6));
    float2 product5 = (condition ? value13 * (value7 * blended.x) : value7) / value14 * blended1.xz;
    float dotProduct = dot(float3(product5.x, blended1.y, product5.y),
        float3(sum4, sum2.x, sum5 * sum2.y - value2 * sum3));
    float dotProduct1 = dot(float3(product5.x, blended1.y, product5.y),
        float3(sum5, value2, sum3 * sum2.x - sum2.y * sum4));
    float dotProduct2 = dot(float3(product5.x, blended1.y, product5.y),
        float3(sum3, sum2.y, sum4 * value2 - sum2.x * sum5));
    float product6 = value14 * dotProduct;
    float product7 = value14 * dotProduct1;
    float product8 = value14 * dotProduct2;
    float product9 = dotProduct * value14;
    float sum8 = product9 + sum;
    float product10 = dotProduct1 * value14;
    float sum9 = product10 + input.texcoord3.y;
    float product11 = dotProduct2 * value14;
    float sum10 = product11 + sum1;
    float3 transformed = mul(float4(float3(sum8, sum9, sum10), 1.0), g_afCascade0[0].cullMatrix).xyw;
    float2 ratio = transformed.xy / transformed.z;
    bool2 condition1 = ratio >= -1.0;
    bool2 condition2 = 1.0 >= ratio;
    bool condition3 = condition2.y && condition2.x && condition1.y && condition1.x;
    float2 transformed1 = mul(float4(float3(sum8, sum9, sum10), 1.0), g_afCascade0[0].textureMatrix).xy;
    int value16;
    if (!condition3)
    {
        float3 transformed2 = mul(float4(float3(sum8, sum9, sum10), 1.0), g_afCascade0[1].cullMatrix).xyw;
        float2 ratio1 = transformed2.xy / transformed2.z;
        bool2 condition4 = ratio1 >= -1.0;
        bool2 condition5 = 1.0 >= ratio1;
        bool condition6 = condition5.y && condition5.x && condition4.y && condition4.x;
        transformed1 = condition6 ? mul(float4(float3(sum8, sum9, sum10), 1.0), g_afCascade0[1].textureMatrix).xy
            : transformed1;
        value16 = condition6 ? 1 : -1;
    }
    else
    {
        value16 = !condition3 ? -1 : 0;
    }
    bool condition7 = value16 >= 0;
    float afAtlasTexture0W;
    if (condition7)
    {
        afAtlasTexture0W = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).w;
    }
    else
    {
        afAtlasTexture0W = 0.0;
    }
    float value17 = condition7 ? afAtlasTexture0W : 0.0;
    float value18 = condition7 ? 1.0 : 0.0;
    bool condition8 = 0.0 != value18 * g_afElementsMask[3];
    output.texcoord0 = float3(input.texcoord0.xy, value15);
    if (ShadowAlgo <= 1)
    {
        float2 value21;
        if (g_forceFieldMode != 0)
        {
            float3 transformed3 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                g_afCascade0[0].cullMatrix).xyw;
            float2 ratio2 = transformed3.xy / transformed3.z;
            bool2 condition9 = ratio2 >= -1.0;
            bool2 condition10 = 1.0 >= ratio2;
            bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;
            float2 transformed4 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                g_afCascade0[0].textureMatrix).xy;
            int value19;
            if (!condition11)
            {
                float3 transformed5 = mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0),
                    g_afCascade0[1].cullMatrix).xyw;
                float2 ratio3 = transformed5.xy / transformed5.z;
                bool2 condition12 = ratio3 >= -1.0;
                bool2 condition13 = 1.0 >= ratio3;
                bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
                transformed4 = condition14
                    ? mul(float4(float3(sum, input.texcoord3.y, sum1), 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed4;
                value19 = condition14 ? 1 : -1;
            }
            else
            {
                value19 = !condition11 ? -1 : 0;
            }
            bool condition15 = value19 >= 0;
            float2 afAtlasTexture0Xy;
            if (condition15)
            {
                afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed4, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexture0Xy = 0.0;
            }
            float2 value20 = condition15 ? afAtlasTexture0Xy : 0.0;
            float product12 = (sum - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
            float product13 = (input.texcoord3.y - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
            float product14 = (sum1 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
            bool condition16 = 1.0 >= product14 && 1.0 >= product13 && 1.0 >= product12;
            bool condition17 = product14 >= 0.0;
            bool condition18 = product13 >= 0.0 && product12 >= 0.0;
            value21 = (condition16 && condition17 && condition18 ? 1.0 : 0.0)
                * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product12, product13, product14), 0.0).xz
                * g_windGrassInfluence + value20;
        }
        else
        {
            value21 = 0.0;
        }
        if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
        {
            float2 sum11 = (sum8 - g_spaceBound.x) / g_spaceBound.z + g_windUV.xz;
            float2 sum12 = (sum10 - g_spaceBound.y) / g_spaceBound.w + g_windUV.yw;
            float power = pow(tex2Dlod(noiseMapSampler,
                float4(float2(sum11.x * g_windGrass.z, sum12.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
            float value22 = max(power, 0.5);
            float product15 = g_windGrassOscillation.x * 2000.0;
            float sum13 = product15 * sum11.y + 0.5;
            float sum14 = product15 * sum12.y + 0.5;
            float product16 = value22 * g_windGrassOscillation.y
                * (abs(frac(sum14) * 2.0 - 1.0) * abs(frac(sum13) * 2.0 - 1.0));
            float product17 = (power * 2.0 - 1.0) * 3.1415925;
            float value23 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
            float product18 = float(0.0 < power ? 1 : 0) * length(power * (g_windVector.w * g_windVector.xz));
            float dotProduct3 = dot(float3(product6, product7, product8), float3(sum2.x, value2, sum2.y));
            float factor = saturate(dotProduct3 / (value14 * g_modelHeightUnscaled));
            float power1 = pow(factor, g_windGrass.w);
            float2 product19 = (0.0 != value18 * g_afElementsMask[0] ? value21 : 0.0) * 0.1;
            float vectorLength1 = length(product19);
            float product20 = value23 * vectorLength1;
            float2 ratio4 = product19 / (vectorLength1 * value23 + 0.00001);
            float2 sum15 = g_windVector.xz * (value14 * (min(factor, product18 * power1) * g_windGrass.x)) + factor
                * (product20 * ratio4);
            float sum16 = product16 * cos(product17) * g_windVector.w * factor + sum15.x;
            float sum17 = product16 * sin(product17) * g_windVector.w * factor + sum15.y;
            float vectorLength2 = length(float2(sum16, sum17));
            float sum18 = vectorLength2 + 0.00001;
            float value24 = min(vectorLength2, dotProduct3);
            product8 = product11 + value24 * (sum17 / sum18);
            product6 = product9 + value24 * (sum16 / sum18);
            product7 = product10 + sin(-value24);
        }
        product10 = product7;
    }
    float sum19 = sum + product6;
    float sum20 = sum1 + product8;
    float dotProduct4 = dot(float3(sum2.x, value2, sum2.y), float3(-product6, -product7, -product8));
    float sum21 = input.texcoord3.y
        + ((condition8 ? value17 - (product10 + dotProduct4 / value2 + input.texcoord3.y) : 0.0) + product10);
    float4 transformed6 = mul(float4(float3(sum19, sum21, sum20), 1.0), g_viewProjMat);
    float value25 = 0.0 < (0.0 < g_grassDegenDisplThreshold ? 1.0 : 0.0) + value15 - 0.9375 ? -10000.0 : transformed6.z;
    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed6.w + value25;
    }
    else
    {
        output.sv_position0.z = value25;
    }
    output.sv_position0.xyw = transformed6.xyw;
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum19, sum21, sum20), 1.0), g_asmIndexTexMat).xyz;
    }
    output.texcoord1.w = value25;
    return output;
}

PS_OUTPUT fxo_entry19(VS_OUTPUT_4 input, uniform int ShadowAlgo)
{
    PS_OUTPUT output;
    float normalMapZ;
    if (g_detailMapEnabled)
    {
        if (ShadowAlgo <= 1)
        {
            normalMapZ = tex2D(normalSampler, input.texcoord0.xy).z;
        }
        else
        {
            normalMapZ = tex2Dlod(normalSampler, float4(input.texcoord0.xy, 0.0, 0.0)).z;
        }
    }
    else if (ShadowAlgo <= 1)
    {
        normalMapZ = tex2D(depthSampler, input.texcoord0.xy).w;
    }
    else
    {
        normalMapZ = tex2Dlod(depthSampler, float4(input.texcoord0.xy, 0.0, 0.0)).w;
    }
    if (normalMapZ - g_alphaThreshold < 0.0)
    {
        discard;
    }
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = 0.0;
        if (ShadowAlgo == 3)
        {
            float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
            float2 sum = floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy
                + asmIndexTextureSample.xy;
            float sum1 = asmIndexTextureSample.z + input.texcoord1.z;
            if (sum1 < tex2Dlod(g_asmDemSampler, float4(g_asmParams.xy * 0.5 + sum, 0.0, 0.0)).x + 0.004
                && 0.0 < asmIndexTextureSample.w)
            {
                discard;
            }
        }
    }
    return output;
}

VS_OUTPUT_5 fxo_entry20(VS_INPUT input)
{
    VS_OUTPUT_5 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(-0.025, 0.0, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0.xy, input.normal0.w);
    output.texcoord1 = input.texcoord0.zw;
    return output;
}

PS_OUTPUT fxo_entry21(VS_OUTPUT_5 input)
{
    PS_OUTPUT output;
    float value;
    float3 value1;
    if (g_detailMapEnabled)
    {
        if (tex2D(normalSampler, input.texcoord0.xy).z - g_alphaThreshold < 0.0)
        {
            discard;
        }
        float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0.xy);
        value1 = float3(lerp(diffuseMapSample.w, tex2D(detailDiffuseSampler, input.texcoord1).w,
            tex2D(detailNormalSampler, input.texcoord1).z) * g_materialUsage.x, 0.0, 0.0);
        value = input.texcoord0.z;
    }
    else
    {
        if (tex2D(diffuseSampler, input.texcoord0.xy).w - g_alphaThreshold < 0.0)
        {
            discard;
        }
        float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
        value1 = specularMapSample.yzw * g_materialUsage.xxw;
        value = min(specularMapSample.x, input.texcoord0.z);
    }
    output.sv_target0 = float4(value, value1);
    return output;
}

VS_OUTPUT_5 fxo_entry22(VS_INPUT input)
{
    VS_OUTPUT_5 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.025, 0.0, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0.xy, input.normal0.w);
    output.texcoord1 = input.texcoord0.zw;
    return output;
}

VS_OUTPUT_5 fxo_entry23(VS_INPUT input)
{
    VS_OUTPUT_5 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.0, -0.025, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0.xy, input.normal0.w);
    output.texcoord1 = input.texcoord0.zw;
    return output;
}

VS_OUTPUT_5 fxo_entry24(VS_INPUT input)
{
    VS_OUTPUT_5 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.0, 0.025, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0.xy, input.normal0.w);
    output.texcoord1 = input.texcoord0.zw;
    return output;
}

VS_OUTPUT_5 fxo_entry25(VS_INPUT input)
{
    VS_OUTPUT_5 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    output.sv_position0 = mul(float4((product.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx)
        + (product.x * g_instances[0].right_lod.xyz + blended.y * g_instances[0].up_opacity.xyz))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat);
    output.texcoord0 = float3(input.texcoord0.xy, input.normal0.w);
    output.texcoord1 = input.texcoord0.zw;
    return output;
}

VS_OUTPUT_4 fxo_entry26(VS_INPUT input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;
    float3 sum = product.y * (g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx
        - g_instances[0].right_lod.yzx * g_instances[0].up_opacity.xyz)
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0));
    if (ShadowAlgo <= 1)
    {
        bool condition = g_windQuality >= 3;
        if (!(0.0 >= g_windVector.w || condition))
        {
            float3 value7;
            if (g_instances[0].right_lod.w >= 2.0 || g_windQuality >= 2)
            {
                float product1 = max(sum.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition1 = product1 != 0.0;
                float power = pow(abs(product1), g_windAnimationParams.global.w);
                float sum1 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum2 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum3 = abs(sum1) * abs(sum1) * (3.0 - abs(sum1) * 2.0) - 0.5;
                float sum4 = abs(sum2) * abs(sum2) * (3.0 - abs(sum2) * 2.0) - 0.5;
                float sum5 = sum4 * 2.0;
                value7 = float3(g_windVector.xz
                    * ((condition1 ? power : product1)
                    * (g_windAnimationParams.global.y * (sum5 * sum5 + sum3 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum.yx, sum.z);
            }
            else
            {
                float3 value6;
                if (g_windQuality == 0)
                {
                    float2 sum6 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum7 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                    float sum8 = sum7 + input.texcoord1.y;
                    float sum9 = frac(sum8 + 0.5) * 2.0 - 1.0;
                    float sum10 = frac(sum7 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum11 = frac(sum8 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum12 = abs(sum9) * abs(sum9) * (3.0 - abs(sum9) * 2.0) - 0.5;
                    float sum13 = abs(sum10) * abs(sum10) * (3.0 - abs(sum10) * 2.0) - 0.5;
                    float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                    float sum15 = sum12 * 2.0;
                    float sum16 = sum13 * 2.0;
                    float sum17 = sum14 * 2.0;
                    float product3 = sum17 * sum16;
                    bool condition2 = product3 < 0.0;
                    float value = condition2 ? -1.0 : 1.0;
                    float value1 = condition2 ? -product3 : product3;
                    float product4 = lerp(value1 * (value - sum16 * sum17) + product3, value, value1)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum18 = frac(sum7 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum19 = abs(sum18) * abs(sum18) * (3.0 - abs(sum18) * 2.0) - 0.5;
                    float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum15 : sum19 * 2.0 * sum15 + sum15;
                    float3 blended1 = lerp(float3(sum6.yx * input.texcoord1.x * value2 * g_windAnimationParams.branch.y
                        + sum.xy, product2 * value2 * g_windAnimationParams.branch.y + sum.z), sum,
                        g_instances[0].right_lod.w * 0.5);
                    float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition3 = product5 != 0.0;
                    float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                    float sum20 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum21 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                    float sum22 = abs(sum20) * abs(sum20) * (3.0 - abs(sum20) * 2.0) - 0.5;
                    float sum23 = abs(sum21) * abs(sum21) * (3.0 - abs(sum21) * 2.0) - 0.5;
                    float sum24 = sum23 * 2.0;
                    float2 sum25 = g_windVector.xz
                        * ((condition3 ? power1 : product5)
                        * (g_windAnimationParams.global.y * (sum24 * sum24 + sum22 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                    value6 = length(blended1.yzx) * normalize(float3(sum25.x, blended1.z, sum25.y));
                }
                else
                {
                    float2 sum26 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum27 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                    float sum28 = sum27 + input.texcoord1.y;
                    float sum29 = frac(sum28 + 0.5) * 2.0 - 1.0;
                    float sum30 = frac(sum27 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum31 = frac(sum28 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum32 = abs(sum29) * abs(sum29) * (3.0 - abs(sum29) * 2.0) - 0.5;
                    float sum33 = abs(sum30) * abs(sum30) * (3.0 - abs(sum30) * 2.0) - 0.5;
                    float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                    float sum35 = sum32 * 2.0;
                    float sum36 = sum33 * 2.0;
                    float sum37 = sum34 * 2.0;
                    float product7 = sum37 * sum36;
                    bool condition4 = product7 < 0.0;
                    float value3 = condition4 ? -1.0 : 1.0;
                    float value4 = condition4 ? -product7 : product7;
                    float product8 = lerp(value4 * (value3 - sum36 * sum37) + product7, value3, value4)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum38 = frac(sum27 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum39 = abs(sum38) * abs(sum38) * (3.0 - abs(sum38) * 2.0) - 0.5;
                    float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum35 : sum39 * 2.0 * sum35 + sum35;
                    float3 blended2 = lerp(float3(sum26.yx * input.texcoord1.x * value5
                        * g_windAnimationParams.branch.y + sum.xy, product6 * value5 * g_windAnimationParams.branch.y
                        + sum.z), sum, g_instances[0].right_lod.w * 0.5);
                    float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition5 = product9 != 0.0;
                    float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                    float sum40 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum41 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                    float sum42 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                    float sum43 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                    float sum44 = sum43 * 2.0;
                    float2 sum45 = g_windVector.xz
                        * ((condition5 ? power2 : product9)
                        * (g_windAnimationParams.global.y * (sum44 * sum44 + sum42 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                    value6 = length(blended2.yzx) * normalize(float3(sum45.x, blended2.z, sum45.y));
                }
                value7 = value6.xzy;
            }
            sum = lerp(sum, value7.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
        }
        if (g_modelType != 0)
        {
            if (!(condition || g_forceFieldMode < 2))
            {
                float3 transformed = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
                float2 ratio = transformed.xy / transformed.z;
                bool2 condition6 = ratio >= -1.0;
                bool2 condition7 = 1.0 >= ratio;
                bool condition8 = condition7.y && condition7.x && condition6.y && condition6.x;
                float2 transformed1 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
                int value8;
                if (!condition8)
                {
                    float3 transformed2 = mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                    float2 ratio1 = transformed2.xy / transformed2.z;
                    bool2 condition9 = ratio1 >= -1.0;
                    bool2 condition10 = 1.0 >= ratio1;
                    bool condition11 = condition10.y && condition10.x && condition9.y && condition9.x;
                    transformed1 = condition11
                        ? mul(float4(g_instances[0].pos.xyz, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
                    value8 = condition11 ? 1 : -1;
                }
                else
                {
                    value8 = !condition8 ? -1 : 0;
                }
                bool condition12 = value8 >= 0;
                float2 afAtlasTexture0Xy;
                if (condition12)
                {
                    afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
                }
                else
                {
                    afAtlasTexture0Xy = 0.0;
                }
                bool condition13 = 0.0 != (condition12 ? 1.0 : 0.0) * g_afElementsMask[0];
                float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
                float vectorLength = length(product10);
                bool condition14 = 0.001 < vectorLength;
                float2 ratio2 = product10 / vectorLength;
                float value9 = min(vectorLength, 1.0);
                float value10 = sqrt(1.0 - value9 * value9);
                float product11 = ratio2.y * value9;
                float product12 = sum.z * -(ratio2.x * -value9);
                sum = condition13 ? (condition14
                    ? float3(sum.x + sum.z * product11, sum.y + product12, 0.0 + sum.z * value10) : sum) : sum;
            }
        }
    }
    float3 sum46 = sum * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float4 transformed3 = mul(float4(sum46.yzx, 1.0), g_viewProjMat);
    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed3.w + transformed3.z;
    }
    else
    {
        output.sv_position0.z = transformed3.z;
    }
    output.sv_position0.xyw = transformed3.xyw;
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(sum46.yzx, 1.0), g_asmIndexTexMat).xyz;
    }
    output.texcoord1.w = transformed3.z;
    return output;
}

VS_OUTPUT_4 fxo_entry27(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float2 product = input.texcoord6.x / input.texcoord6.y * blended.xz;
    float3 sum = product.y * (input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz)
        + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0));
    if (ShadowAlgo <= 1)
    {
        bool condition = g_windQuality >= 3;
        if (!(0.0 >= g_windVector.w || condition))
        {
            float3 value7;
            if (input.texcoord4.w >= 2.0 || g_windQuality >= 2)
            {
                float product1 = max(sum.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition1 = product1 != 0.0;
                float power = pow(abs(product1), g_windAnimationParams.global.w);
                float sum1 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum2 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum3 = abs(sum1) * abs(sum1) * (3.0 - abs(sum1) * 2.0) - 0.5;
                float sum4 = abs(sum2) * abs(sum2) * (3.0 - abs(sum2) * 2.0) - 0.5;
                float sum5 = sum4 * 2.0;
                value7 = float3(g_windVector.xz
                    * ((condition1 ? power : product1)
                    * (g_windAnimationParams.global.y * (sum5 * sum5 + sum3 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum.yx, sum.z);
            }
            else
            {
                float3 value6;
                if (g_windQuality == 0)
                {
                    float2 sum6 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product2 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum7 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                    float sum8 = sum7 + input.texcoord1.y;
                    float sum9 = frac(sum8 + 0.5) * 2.0 - 1.0;
                    float sum10 = frac(sum7 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum11 = frac(sum8 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum12 = abs(sum9) * abs(sum9) * (3.0 - abs(sum9) * 2.0) - 0.5;
                    float sum13 = abs(sum10) * abs(sum10) * (3.0 - abs(sum10) * 2.0) - 0.5;
                    float sum14 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
                    float sum15 = sum12 * 2.0;
                    float sum16 = sum13 * 2.0;
                    float sum17 = sum14 * 2.0;
                    float product3 = sum17 * sum16;
                    bool condition2 = product3 < 0.0;
                    float value = condition2 ? -1.0 : 1.0;
                    float value1 = condition2 ? -product3 : product3;
                    float product4 = lerp(value1 * (value - sum16 * sum17) + product3, value, value1)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum18 = frac(sum7 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum19 = abs(sum18) * abs(sum18) * (3.0 - abs(sum18) * 2.0) - 0.5;
                    float value2 = g_windBranchOscComplex ? product4 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum15 : sum19 * 2.0 * sum15 + sum15;
                    float3 blended1 = lerp(float3(sum6.yx * input.texcoord1.x * value2 * g_windAnimationParams.branch.y
                        + sum.xy, product2 * value2 * g_windAnimationParams.branch.y + sum.z), sum, input.texcoord4.w
                        * 0.5);
                    float product5 = max(blended1.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition3 = product5 != 0.0;
                    float power1 = pow(abs(product5), g_windAnimationParams.global.w);
                    float sum20 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum21 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                    float sum22 = abs(sum20) * abs(sum20) * (3.0 - abs(sum20) * 2.0) - 0.5;
                    float sum23 = abs(sum21) * abs(sum21) * (3.0 - abs(sum21) * 2.0) - 0.5;
                    float sum24 = sum23 * 2.0;
                    float2 sum25 = g_windVector.xz
                        * ((condition3 ? power1 : product5)
                        * (g_windAnimationParams.global.y * (sum24 * sum24 + sum22 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended1.yx;
                    value6 = length(blended1.yzx) * normalize(float3(sum25.x, blended1.z, sum25.y));
                }
                else
                {
                    float2 sum26 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product6 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum27 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                    float sum28 = sum27 + input.texcoord1.y;
                    float sum29 = frac(sum28 + 0.5) * 2.0 - 1.0;
                    float sum30 = frac(sum27 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum31 = frac(sum28 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum32 = abs(sum29) * abs(sum29) * (3.0 - abs(sum29) * 2.0) - 0.5;
                    float sum33 = abs(sum30) * abs(sum30) * (3.0 - abs(sum30) * 2.0) - 0.5;
                    float sum34 = abs(sum31) * abs(sum31) * (3.0 - abs(sum31) * 2.0) - 0.5;
                    float sum35 = sum32 * 2.0;
                    float sum36 = sum33 * 2.0;
                    float sum37 = sum34 * 2.0;
                    float product7 = sum37 * sum36;
                    bool condition4 = product7 < 0.0;
                    float value3 = condition4 ? -1.0 : 1.0;
                    float value4 = condition4 ? -product7 : product7;
                    float product8 = lerp(value4 * (value3 - sum36 * sum37) + product7, value3, value4)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum38 = frac(sum27 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum39 = abs(sum38) * abs(sum38) * (3.0 - abs(sum38) * 2.0) - 0.5;
                    float value5 = g_windBranchOscComplex ? product8 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum35 : sum39 * 2.0 * sum35 + sum35;
                    float3 blended2 = lerp(float3(sum26.yx * input.texcoord1.x * value5
                        * g_windAnimationParams.branch.y + sum.xy, product6 * value5 * g_windAnimationParams.branch.y
                        + sum.z), sum, input.texcoord4.w * 0.5);
                    float product9 = max(blended2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition5 = product9 != 0.0;
                    float power2 = pow(abs(product9), g_windAnimationParams.global.w);
                    float sum40 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum41 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                    float sum42 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                    float sum43 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                    float sum44 = sum43 * 2.0;
                    float2 sum45 = g_windVector.xz
                        * ((condition5 ? power2 : product9)
                        * (g_windAnimationParams.global.y * (sum44 * sum44 + sum42 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.yx;
                    value6 = length(blended2.yzx) * normalize(float3(sum45.x, blended2.z, sum45.y));
                }
                value7 = value6.xzy;
            }
            sum = lerp(sum, value7.yxz, input.texcoord5.y * input.texcoord5.y);
        }
        if (g_modelType != 0)
        {
            if (!(condition || g_forceFieldMode < 2))
            {
                float3 transformed = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].cullMatrix).xyw;
                float2 ratio = transformed.xy / transformed.z;
                bool2 condition6 = ratio >= -1.0;
                bool2 condition7 = 1.0 >= ratio;
                bool condition8 = condition7.y && condition7.x && condition6.y && condition6.x;
                float2 transformed1 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[0].textureMatrix).xy;
                int value8;
                if (!condition8)
                {
                    float3 transformed2 = mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].cullMatrix).xyw;
                    float2 ratio1 = transformed2.xy / transformed2.z;
                    bool2 condition9 = ratio1 >= -1.0;
                    bool2 condition10 = 1.0 >= ratio1;
                    bool condition11 = condition10.y && condition10.x && condition9.y && condition9.x;
                    transformed1 = condition11
                        ? mul(float4(input.texcoord3.xyz, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
                    value8 = condition11 ? 1 : -1;
                }
                else
                {
                    value8 = !condition8 ? -1 : 0;
                }
                bool condition12 = value8 >= 0;
                float2 afAtlasTexture0Xy;
                if (condition12)
                {
                    afAtlasTexture0Xy = tex2Dlod(g_afAtlasSampler0Sampler, float4(transformed1, 0.0, 0.0)).xy;
                }
                else
                {
                    afAtlasTexture0Xy = 0.0;
                }
                bool condition13 = 0.0 != (condition12 ? 1.0 : 0.0) * g_afElementsMask[0];
                float2 product10 = g_forceFactor * 1.0 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
                float vectorLength = length(product10);
                bool condition14 = 0.001 < vectorLength;
                float2 ratio2 = product10 / vectorLength;
                float value9 = min(vectorLength, 1.0);
                float value10 = sqrt(1.0 - value9 * value9);
                float product11 = ratio2.y * value9;
                float product12 = sum.z * -(ratio2.x * -value9);
                sum = condition13 ? (condition14
                    ? float3(sum.x + sum.z * product11, sum.y + product12, 0.0 + sum.z * value10) : sum) : sum;
            }
        }
    }
    float3 product13 = sum * input.texcoord6.y;
    float sum46 = product13.y + input.texcoord3.x;
    float sum47 = product13.z + input.texcoord3.y;
    float sum48 = product13.x + input.texcoord3.z;
    float4 transformed3 = mul(float4(float3(sum46, sum47, sum48), 1.0), g_viewProjMat);
    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed3.w + transformed3.z;
    }
    else
    {
        output.sv_position0.z = transformed3.z;
    }
    output.sv_position0.xyw = transformed3.xyw;
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum46, sum47, sum48), 1.0), g_asmIndexTexMat).xyz;
    }
    output.texcoord1.w = transformed3.z;
    return output;
}

technique ALBEDO
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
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

technique COLOR_INSTANCED_GRASS < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_displaceMapEnabled, g_physicsEnabled);
        PixelShader = compile ps_4_0 fxo_entry3();
    }
    pass Pass_1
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4(g_displaceMapEnabled, g_drawMode, g_physicsEnabled, g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry5(g_drawMode, g_grassBlendToTerrain, g_writeGBufferVelocity);
    }
}

technique COLOR_INSTANCED_VELOCITY < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
    pass Pass_1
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8(g_writeGBufferVelocity);
    }
}

technique COLOR_SEMITRANSPARENT < int renderType = -1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry9();
        PixelShader = compile ps_4_0 fxo_entry10(g_gbufferDepthClip);
    }
    pass Pass_1
    {
        RenderState = RenderState
        {
            BlendEnable = (g_gbufferDepthClip) ? false : true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry11();
        PixelShader = compile ps_4_0 fxo_entry12();
    }
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry13(g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry14(g_writeGBufferVelocity);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
    pass Pass_1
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry15();
        PixelShader = compile ps_4_0 fxo_entry8(g_writeGBufferVelocity);
    }
}

technique NORMAL_DEPTH
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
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

technique SHADOW_INSTANCED_GRASS < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry18(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry19(g_shadowAlgo);
    }
}

technique SPEC_GLOSS_AO_TRANS
{
    pass Pass_MARGIN_OFS_XN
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry20();
        PixelShader = compile ps_4_0 fxo_entry21();
    }
    pass Pass_MARGIN_OFS_XP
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry22();
        PixelShader = compile ps_4_0 fxo_entry21();
    }
    pass Pass_MARGIN_OFS_YN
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry23();
        PixelShader = compile ps_4_0 fxo_entry21();
    }
    pass Pass_MARGIN_OFS_YP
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
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry24();
        PixelShader = compile ps_4_0 fxo_entry21();
    }
    pass Pass_MARGIN_NONE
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 240;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry25();
        PixelShader = compile ps_4_0 fxo_entry21();
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry26(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry19(g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Pass_0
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = (g_isGrass) ? 64 : 32;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry27(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry19(g_shadowAlgo);
    }
}

