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

sampler diffuseSamplerLeavesSampler = sampler_state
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

sampler normalSamplerLeavesSampler = sampler_state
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
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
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
    float4 texcoord2 : TEXCOORD2;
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
    float4 texcoord2 : TEXCOORD2;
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
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * input.position0.xz;
    float3 sum = g_cameraDir * input.position1.z
        + (product.y * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx)
        + (product.x * g_instances[0].right_lod.xyz + input.position0.y * g_instances[0].up_opacity.xyz));
    float4 product1 = ((g_instances[0].right_lod.w - floor(g_instances[0].right_lod.w)) * (input.texcoord0.z - 1.0)
        + 1.0) * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum1 = product1.yw + product1.xz;
    float dotProduct = dot(g_viewMat[0].xy, sum1);
    float dotProduct1 = dot(g_viewMat[1].xy, sum1);
    float dotProduct2 = dot(g_viewMat[2].xy, sum1);
    output.sv_position0 = mul(float4(float3((sum.x + dotProduct) * g_instances[0].scale_ndist.y + g_instances[0].pos.x,
        (sum.y + dotProduct1) * g_instances[0].scale_ndist.y + g_instances[0].pos.y, (sum.z + dotProduct2)
        * g_instances[0].scale_ndist.y + g_instances[0].pos.z), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0);
    if (diffuseMapSample.w - g_alphaThreshold < 0.0)
    {
        discard;
    }
    output.sv_target0 = float4(diffuseMapSample.xyz, 1.0);
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float value1 = sin(product.x);
    float value2 = cos(product.x);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float value3 = max(g_spaceBound.x - sum, 0.0);
    float value4 = max(g_spaceBound.y - sum1, 0.0);
    float value5 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value6 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = dot(float4(value3, value4, value5, value6), float4(value3, value4, value5, value6)) == 0.0
        && g_grassSniperModeBhvr == 2 && g_sniperMode;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value7 = max(vectorLength - g_lodProfile.x, 0.0);
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float sum2 = value7 - g_lodProfile.y;
    float ratio = value7 / g_lodProfile.y;
    float value8 = max(min(max(sum2 - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99), max(0.99 - ratio, 0.0));
    float sum3 = 0.99 - value8 * value8;
    float value9 = frac(input.texcoord3.w);
    float product1 = value9 * 10.0;
    float product2 = (input.texcoord3.w - value9) * 0.0390625;
    float value10 = g_grassCrossFade ? product1 : sum3 * product1;
    float value11 = g_grassCrossFade ? product2 : sum3 * product2;
    float value12 = 0.0 < value11 * blended.y - 0.1 ? 1.0 : 0.0;
    float value13 = condition ? value12 * (blended.y * value11) : value11;
    float2 product3 = (condition ? value12 * (blended.x * value10) : value10) / value13 * input.position0.xz;
    float2 sum4 = input.texcoord4.xy * 2.0 - 1.0;
    float value14 = sqrt(1.0 - min(dot(sum4, sum4), 1.0));
    float3 direction = normalize(float3(0.0 * sum4.y - value1 * value14, value1 * sum4.x - value2 * sum4.y, value2
        * value14 - 0.0 * sum4.x));
    float2 product4 = direction.yz * sum4.yx;
    float sum6 = value14 * direction.z - product4.x;
    float2 product5 = sum4 * direction.yx;
    float sum5 = product5.x - direction.x * value14;
    float sum7 = product5.y - product4.y;
    float3 product6 = g_cameraDir * input.position1.z;
    float4 product7 = ((value8 - floor(value8)) * (input.texcoord0.z - 1.0) + 1.0) * input.position1.xyxy
        * g_billboardCameraRotation;
    float2 sum8 = product7.yw + product7.xz;
    float sum9 = (product6.x
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum6, sum4.x, sum7 * sum4.y - value14 * sum5))
        + dot(g_viewMat[0].xy, sum8)) * value13 + sum;
    float sum10 = (product6.y
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum7, value14, sum5 * sum4.x - sum4.y * sum6))
        + dot(g_viewMat[1].xy, sum8)) * value13 + input.texcoord3.y;
    float sum11 = (product6.z
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum5, sum4.y, sum6 * value14 - sum4.x * sum7))
        + dot(g_viewMat[2].xy, sum8)) * value13 + sum1;
    float4 transformed = mul(float4(float3(sum9, sum10, sum11), 1.0), g_jitteredViewProjMat);
    float value15 = g_grassCrossFade ? value8 * value8 : saturate(value8 - 2.0);
    float2 product8 = sum4 * -g_invViewMat[2].zy;
    float2 product9 = sum4 * -g_invViewMat[2].yx;
    float3 direction1 = normalize(float3(product9.x - value14 * -g_invViewMat[2].x, value14 * -g_invViewMat[2].z
        - product8.y, product9.y - product8.x));
    float2 product10 = sum4 * direction1.zy;
    float2 product11 = direction1.xz * sum4;
    output.sv_position0 = float4(transformed.xy, 0.0 < (0.0 < g_grassDegenDisplThreshold ? 1.0 : 0.0) + value15
        - 0.9375 ? -10000.0 : transformed.z, transformed.w);
    output.texcoord0 = float4(input.texcoord0.xy,
        saturate((0.5 - max(dot(float3(sum4.x, value14, sum4.y), g_invViewMat[1].xyz), 0.0)) * 5.0) + value15,
        transformed.w);
    output.texcoord1 = float3(sum9, sum10, sum11);
    output.texcoord2 = normalize(float3(product11.y - value14 * direction1.x, product11.x - product10.y, direction1.y
        * value14 - product10.x));
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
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
    if (tex2D(depthSampler, input.texcoord0.xy).w * value - g_alphaThreshold < 0.0)
    {
        discard;
    }
    output.sv_target0 = 0.0;
    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT_1 input, uniform bool WriteGBufferVelocity)
{
    VS_OUTPUT_2 output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float value1 = sin(product.x);
    float value2 = cos(product.x);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float value3 = max(g_spaceBound.x - sum, 0.0);
    float value4 = max(g_spaceBound.y - sum1, 0.0);
    float value5 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value6 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = dot(float4(value3, value4, value5, value6), float4(value3, value4, value5, value6)) == 0.0
        && g_grassSniperModeBhvr == 2 && g_sniperMode;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value7 = max(vectorLength - g_lodProfile.x, 0.0);
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float sum2 = value7 - g_lodProfile.y;
    float ratio = value7 / g_lodProfile.y;
    float value8 = max(max(0.99 - ratio, 0.0), min(max(sum2 - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99));
    float sum3 = 0.99 - value8 * value8;
    float value9 = frac(input.texcoord3.w);
    float product1 = value9 * 10.0;
    float product2 = (input.texcoord3.w - value9) * 0.0390625;
    float value10 = g_grassCrossFade ? product1 : sum3 * product1;
    float value11 = g_grassCrossFade ? product2 : sum3 * product2;
    float value12 = 0.0 < value11 * blended.y - 0.1 ? 1.0 : 0.0;
    float value13 = condition ? blended.y * value11 * value12 : value11;
    float2 product3 = (condition ? blended.x * value10 * value12 : value10) / value13 * input.position0.xz;
    float2 sum4 = input.texcoord4.xy * 2.0 - 1.0;
    float value14 = sqrt(1.0 - min(dot(sum4, sum4), 1.0));
    float3 direction = normalize(float3(0.0 * sum4.y - value1 * value14, value1 * sum4.x - value2 * sum4.y, value2
        * value14 - 0.0 * sum4.x));
    float2 product4 = direction.yz * sum4.yx;
    float sum6 = value14 * direction.z - product4.x;
    float2 product5 = sum4 * direction.yx;
    float sum5 = product5.x - direction.x * value14;
    float sum7 = product5.y - product4.y;
    float3 product6 = g_cameraDir * input.position1.z;
    float4 product7 = ((value8 - floor(value8)) * (input.texcoord0.z - 1.0) + 1.0) * input.position1.xyxy
        * g_billboardCameraRotation;
    float2 sum8 = product7.yw + product7.xz;
    float sum9 = (product6.x
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum6, sum4.x, sum7 * sum4.y - value14 * sum5))
        + dot(g_viewMat[0].xy, sum8)) * value13 + sum;
    float sum10 = (product6.y
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum7, value14, sum5 * sum4.x - sum4.y * sum6))
        + dot(g_viewMat[1].xy, sum8)) * value13 + input.texcoord3.y;
    float sum11 = (product6.z
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum5, sum4.y, sum6 * value14 - sum4.x * sum7))
        + dot(g_viewMat[2].xy, sum8)) * value13 + sum1;
    float4 transformed = mul(float4(float3(sum9, sum10, sum11), 1.0), g_jitteredViewProjMat);
    float value15 = g_grassCrossFade ? value8 * value8 : saturate(value8 - 2.0);
    float2 product8 = sum4 * -g_invViewMat[2].zy;
    float2 product9 = sum4 * -g_invViewMat[2].yx;
    float3 direction1 = normalize(float3(value14 * -g_invViewMat[2].z - product8.y, product9.y - product8.x, product9.x
        - value14 * -g_invViewMat[2].x));
    float2 product10 = sum4 * direction1.yx;
    float2 product11 = direction1.yz * sum4.yx;
    float2 value16 = g_normalMapEnabled ? sum4 : 0.0;
    output.sv_position0 = float4(transformed.xy, 0.0 < value15 + (0.0 < g_grassDegenDisplThreshold ? 1.0 : 0.0)
        - 0.9375 ? -10000.0 : transformed.z, transformed.w);
    output.color0 = float4(g_tintMapEnabled ? sum : 1.0, g_tintMapEnabled ? input.texcoord3.y : 1.0, g_tintMapEnabled
        ? sum1 : 1.0, 1.0);
    output.texcoord0 = float3(input.texcoord0.xy, value15);
    output.texcoord1 = float4(normalize(float3(product11.x - value14 * direction1.z, product11.y - product10.y,
        direction1.x * value14 - product10.x)), 1.0);
    output.color1 = float2(g_tintMapEnabled ? input.position1.y / g_tintParams.y : 0.0, 0.0);
    output.texcoord2 = float4(sum9, sum10, sum11, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? direction1 : 0.0;
    output.texcoord4 = float3(value16.x, g_normalMapEnabled ? value14 : 0.0, value16.y);
    if (WriteGBufferVelocity)
    {
        output.texcoord5 = mul(float4(float3(sum9, sum10, sum11), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }
    output.texcoord7 = float3(sum4.x, value14, sum4.y);
    return output;
}

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT_2 input, uniform bool GrassBlendToTerrain, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);
    float value;
    float2 sum;
    if (g_normalMapEnabled)
    {
        sum = tex2D(normalSamplerLeavesSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
        value = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        value = 0.0;
        sum = 0.0;
    }
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float3 product = specularMapSample.yzw * g_materialUsage.xxw;
    float3 value1;
    if (g_tintMapEnabled)
    {
        float product1 = (1.0 - saturate(input.color1.x)) * g_tintParams.x;
        float2 sum1 = input.color0.xz * g_tintProj + 0.5;
        float3 product2 = diffuseMapSample.xyz * (tex2D(tintSampler, float2(sum1.x, 1.0 - sum1.y)).xyz + 0.5);
        float2 sum2 = input.color0.xz - g_spaceBound.xy;
        value1 = lerp(diffuseMapSample.xyz, g_tintMapType != 0
            ? tex2D(tintSampler, float2(sum2.x * g_tintProj.x, 1.0 - sum2.y * g_tintProj.y)).xyz : product2, product1);
    }
    else
    {
        value1 = diffuseMapSample.xyz * input.color0.xyz;
    }
    float3 value2 = g_normalMapEnabled ? value * input.texcoord1.xyz
        + (sum.y * input.texcoord3 + sum.x * input.texcoord4) : input.texcoord1.xyz;
    float sum3 = 1.0 - input.texcoord2.w * specularMapSample.x;
    output.sv_target0.w = 0.007843138;
    output.sv_target2 = float4(value1, g_materialUsage.w * g_materialUsage.y);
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
    float value4;
    if (GrassBlendToTerrain)
    {
        float factor = saturate(g_terrainBlendMaterial.y * 3.0 - 2.0);
        float sum4 = length(g_lodCameraPos.xyz - input.texcoord2.xyz) - g_terrainBlendParams.x;
        float value3 = frac(frac(dot(input.sv_position0.xy, float2(0.06711056, 0.00583715))) * 52.982918);
        float factor1 = saturate((sum4 - g_terrainBlendParams.z) / g_terrainBlendParams.y);
        value4 = value3 + saturate(sum4 / g_terrainBlendParams.y) >= 1.0 ? 1.0 : 0.0;
        value2 = lerp(value2, input.texcoord7, value4);
        output.sv_target0.xyz = float3(lerp(product.y, factor * 0.23, value4), value4
            * (g_terrainBlendMaterial.x - specularMapSample.y * g_materialUsage.x) + product.x, product.z
            - (value3 + factor1 >= 1.0 ? 1.0 : 0.0) * product.z);
    }
    else
    {
        output.sv_target0.xyz = product.yxz;
    }
    output.sv_target1.xyz = value2 * 0.5 + 0.5;
    if (GrassBlendToTerrain)
    {
        output.sv_target1.w = lerp(sum3, 1.0 - g_terrainBlendMaterial.y, value4);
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
    float2 product = input.texcoord6.x / input.texcoord6.y * input.position0.xz;
    float3 sum1 = product.y * sum + (product.x * input.texcoord4.zxy + input.position0.y * input.texcoord5.zxy);
    float3 sum2 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float4 product1 = ((input.texcoord4.w - floor(input.texcoord4.w)) * (input.texcoord0.z - 1.0) + 1.0)
        * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum3 = product1.yw + product1.xz;
    float3 sum4 = g_cameraDir * input.position1.z + sum1.yzx;
    if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
    {
        float3 value12;
        if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
        {
            float product2 = max(sum4.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition = product2 != 0.0;
            float power = pow(abs(product2), g_windAnimationParams.global.w);
            float sum5 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum6 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
            float sum8 = abs(sum6) * abs(sum6) * (3.0 - abs(sum6) * 2.0) - 0.5;
            float sum9 = sum8 * 2.0;
            float2 sum10 = g_windVector.xz
                * ((condition ? power : product2)
                * (g_windAnimationParams.global.y * (sum9 * sum9 + sum7 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum4.xz;
            value12 = float3(sum10.x, sum4.y, sum10.y);
        }
        else if (g_windQuality == 0)
        {
            float sum11 = frac(sum4.y + sum4.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
            float sum13 = frac(input.texcoord2.y) * 2.0 - 1.0;
            float2 sum12 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
            float3 value = frac((sum1 + input.texcoord2.y) * 30.3);
            float sum14 = value.x + (value.z + value.y);
            float sum15 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum14 + 0.5) * 2.0 - 1.0;
            float sum16 = frac(sum14 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
            float sum17 = abs(sum15) * abs(sum15) * (3.0 - abs(sum15) * 2.0) - 0.5;
            float sum18 = abs(sum16) * abs(sum16) * (3.0 - abs(sum16) * 2.0) - 0.5;
            float sum19 = sum17 * 2.0;
            float sum20 = sum18 * 2.0;
            float3 sum21 = dot((abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5).xx,
                g_windAnimationParams.leaf1Ripple.y.xx) * sum2 * input.texcoord2.x + sum4.zxy - sum1;
            float product3 = (sum19 * sum19 + sum20) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
            float value1 = sin(product3);
            float value2 = cos(product3);
            float sum22 = 1.0 - value2;
            float product4 = sum12.x * sum22;
            float product5 = sum13 * sum22;
            float2 product6 = sum12 * value1;
            float product7 = sum13 * value1;
            float product9 = product4 * sum13;
            float sum24 = product9 + product6.y;
            float2 product8 = product4 * sum12;
            float sum23 = product8.y + product7;
            float sum25 = product8.x + value2;
            float sum26 = product5 * sum13 + value2;
            float product10 = product5 * sum12.y;
            float sum27 = product10 - product6.x;
            float sum28 = product9 - product6.y;
            float sum29 = product8.y - product7;
            float sum30 = product10 + product6.x;
            float blended = lerp(value2, 1.0, sum12.y * sum12.y);
            float2 product11 = sum12 * g_windVector.zy;
            float2 product12 = sum12 * g_windVector.yx;
            float value3 = min(max(dot(g_windVector.xyz, float3(sum12.x, sum13, sum12.y)), -1.0), 1.0);
            float3 direction = normalize(float3(sum13 * g_windVector.z - product11.y, product12.x - sum13
                * g_windVector.x, value3 + (product12.y - product11.x)));
            float value4 = sqrt(1.0 - abs(value3));
            float sum31 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3) + 1.5707288;
            float sum32 = 3.1415927 - value4 * sum31 * 2.0;
            float product13 = ((sum31 * value4 + (value3 < -value3 ? sum32 : 0.0))
                * g_windAnimationParams.leaf1Tumble.w + (sum19 - sum20 * sum20) * g_windAnimationParams.leaf1Tumble.y)
                * input.texcoord2.x;
            float value5 = cos(product13);
            float2 product14 = direction.xz * (1.0 - value5);
            float3 product15 = direction * sin(product13);
            float2 product16 = product14.x * direction.yz;
            float2 sum33 = product16 + product15.zy;
            float2 sum34 = product14 * direction.xz + value5;
            float product17 = product14.y * direction.y;
            float sum35 = product17 - product15.x;
            float2 sum36 = product16 - product15.zy;
            float sum37 = product17 + product15.x;
            float blended1 = lerp(value5, 1.0, direction.y * direction.y);
            float dotProduct = dot(float3(sum25, sum28, sum23), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct1 = dot(float3(sum25, sum23, sum28), float3(sum36.y, sum37, sum34.y));
            float dotProduct2 = dot(float3(sum25, sum28, sum23), float3(sum33.x, sum35, blended1));
            float dotProduct3 = dot(float3(sum24, sum26, sum27), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct4 = dot(float3(sum24, sum27, sum26), float3(sum36.y, sum37, sum34.y));
            float dotProduct5 = dot(float3(sum24, sum26, sum27), float3(sum33.x, sum35, blended1));
            float dotProduct6 = dot(float3(sum29, sum30, blended), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct7 = dot(float3(sum29, blended, sum30), float3(sum36.y, sum37, sum34.y));
            float dotProduct8 = dot(float3(sum29, sum30, blended), float3(sum33.x, sum35, blended1));
            float3 sum38 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum21.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum21.yzx),
                dot(float3(dotProduct6, dotProduct7, dotProduct8), sum21.yzx))) * length(sum21.yzx) + sum1.yzx;
            float sum39 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
            float sum40 = sum39 + input.texcoord1.y;
            float sum41 = frac(sum40 + 0.5) * 2.0 - 1.0;
            float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum43 = frac(sum40 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
            float sum45 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
            float sum46 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
            float sum47 = sum44 * 2.0;
            float sum48 = sum45 * 2.0;
            float sum49 = sum46 * 2.0;
            float product18 = sum49 * sum48;
            bool condition1 = product18 < 0.0;
            float value6 = condition1 ? -1.0 : 1.0;
            float value7 = condition1 ? -product18 : product18;
            float product19 = lerp(value7 * (value6 - sum48 * sum49) + product18, value6, value7)
                * g_windAnimationParams.branchTwitch.x;
            float sum50 = frac(sum39 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum51 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
            float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum47 : sum51 * 2.0 * sum47 + sum47;
            float2 sum52 = value8 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.xz;
            float3 blended2 = lerp(float3(sum52.x, value8 * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.y, sum52.y), sum4, input.texcoord4.w * 0.5);
            float product20 = max(blended2.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product20 != 0.0;
            float power1 = pow(abs(product20), g_windAnimationParams.global.w);
            float sum53 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum54 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum55 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
            float sum56 = abs(sum54) * abs(sum54) * (3.0 - abs(sum54) * 2.0) - 0.5;
            float sum57 = sum56 * 2.0;
            float2 sum58 = g_windVector.xz
                * ((condition2 ? power1 : product20)
                * (g_windAnimationParams.global.y * (sum57 * sum57 + sum55 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.xz;
            value12 = length(blended2) * normalize(float3(sum58.x, blended2.y, sum58.y));
            sum2 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum2.yzx),
                dot(float3(dotProduct, dotProduct1, dotProduct2), sum2.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum2.yzx));
        }
        else
        {
            float sum59 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
            float sum60 = sum59 + input.texcoord1.y;
            float sum61 = frac(sum60 + 0.5) * 2.0 - 1.0;
            float sum62 = frac(sum59 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum63 = frac(sum60 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
            float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
            float sum66 = abs(sum63) * abs(sum63) * (3.0 - abs(sum63) * 2.0) - 0.5;
            float sum67 = sum64 * 2.0;
            float sum68 = sum65 * 2.0;
            float sum69 = sum66 * 2.0;
            float product21 = sum69 * sum68;
            bool condition3 = product21 < 0.0;
            float value9 = condition3 ? -1.0 : 1.0;
            float value10 = condition3 ? -product21 : product21;
            float product22 = lerp(value10 * (value9 - sum68 * sum69) + product21, value9, value10)
                * g_windAnimationParams.branchTwitch.x;
            float sum70 = frac(sum59 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum71 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
            float value11 = g_windBranchOscComplex ? product22 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum67 : sum71 * 2.0 * sum67 + sum67;
            float2 sum72 = value11 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum4.xz;
            float3 blended3 = lerp(float3(sum72.x, value11
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                + sum4.y, sum72.y), sum4, input.texcoord4.w * 0.5);
            float product23 = max(blended3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition4 = product23 != 0.0;
            float power2 = pow(abs(product23), g_windAnimationParams.global.w);
            float sum73 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum74 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum75 = abs(sum73) * abs(sum73) * (3.0 - abs(sum73) * 2.0) - 0.5;
            float sum76 = abs(sum74) * abs(sum74) * (3.0 - abs(sum74) * 2.0) - 0.5;
            float sum77 = sum76 * 2.0;
            float2 sum78 = g_windVector.xz
                * ((condition4 ? power2 : product23)
                * (g_windAnimationParams.global.y * (sum77 * sum77 + sum75 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.xz;
            value12 = length(blended3) * normalize(float3(sum78.x, blended3.y, sum78.y));
        }
        sum4 = lerp(sum4, value12, input.texcoord5.y * input.texcoord5.y);
    }
    float sum79 = (dot(g_viewMat[0].xy, sum3) + sum4.x) * input.texcoord6.y + input.texcoord3.x;
    float sum80 = (dot(g_viewMat[1].xy, sum3) + sum4.y) * input.texcoord6.y + input.texcoord3.y;
    float sum81 = (dot(g_viewMat[2].xy, sum3) + sum4.z) * input.texcoord6.y + input.texcoord3.z;
    float4 transformed = mul(float4(float3(sum79, sum80, sum81), 1.0), g_jitteredViewProjMat);
    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0), transformed.w);
    output.texcoord1 = float3(sum79, sum80, sum81);
    output.texcoord2 = sum2.yzx;
    return output;
}

VS_OUTPUT_2 fxo_entry7(VS_INPUT_3 input)
{
    VS_OUTPUT_2 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float2 product = input.texcoord6.x / input.texcoord6.y * input.position0.xz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float3 product1 = g_cameraDir * input.position1.z;
    float3 sum2 = product1 + (product.y * sum.yzx
        + (product.x * input.texcoord4.xyz + input.position0.y * input.texcoord5.xyz));
    float3 sum3 = input.texcoord8.xyz * input.texcoord9.yzx - input.texcoord8.yzx * input.texcoord9.xyz;
    float3 sum4 = product.y * sum3 + (product.x * input.texcoord8.zxy + input.position0.y * input.texcoord9.zxy);
    float4 product2 = ((input.texcoord4.w - floor(input.texcoord4.w)) * (input.texcoord0.z - 1.0) + 1.0)
        * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum5 = product2.yw + product2.xz;
    float3 sum6 = product1 + sum4.yzx;
    bool condition = g_windQuality >= 3 || 0.0 >= g_windVector.w;
    if (!condition)
    {
        float3 value12;
        if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
        {
            float product3 = max(sum6.y - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                * g_prevWindAnimationParams.global.z;
            bool condition1 = product3 != 0.0;
            float power = pow(abs(product3), g_prevWindAnimationParams.global.w);
            float sum7 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum8 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum9 = abs(sum7) * abs(sum7) * (3.0 - abs(sum7) * 2.0) - 0.5;
            float sum10 = abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5;
            float sum11 = sum10 * 2.0;
            float2 sum12 = g_windVector.xz
                * ((condition1 ? power : product3)
                * (g_prevWindAnimationParams.global.y * (sum11 * sum11 + sum9 * 2.0)
                + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + sum6.xz;
            value12 = float3(sum12.x, sum6.y, sum12.y);
        }
        else if (g_windQuality == 0)
        {
            float3 sum13 = input.normal0.z * sum3
                + (input.normal0.x * input.texcoord8.zxy + input.normal0.y * input.texcoord9.zxy);
            float sum14 = frac(sum6.y + sum6.x + g_prevWindAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
            float sum16 = frac(input.texcoord2.y) * 2.0 - 1.0;
            float2 sum15 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
            float3 value = frac((sum4 + input.texcoord2.y) * 30.3);
            float sum17 = value.x + (value.z + value.y);
            float sum18 = frac(g_prevWindAnimationParams.leaf1Tumble.x * 0.75 - sum17 + 0.5) * 2.0 - 1.0;
            float sum19 = frac(sum17 + g_prevWindAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
            float sum20 = abs(sum18) * abs(sum18) * (3.0 - abs(sum18) * 2.0) - 0.5;
            float sum21 = abs(sum19) * abs(sum19) * (3.0 - abs(sum19) * 2.0) - 0.5;
            float sum22 = sum20 * 2.0;
            float sum23 = sum21 * 2.0;
            float3 sum24 = dot((abs(sum14) * abs(sum14) * (3.0 - abs(sum14) * 2.0) - 0.5).xx,
                g_prevWindAnimationParams.leaf1Ripple.y.xx) * sum13 * input.texcoord2.x + sum6.zxy - sum4;
            float vectorLength = length(sum24.yzx);
            float product4 = (sum22 * sum22 + sum23) * (input.texcoord2.x * g_prevWindAnimationParams.leaf1Tumble.z);
            float value1 = sin(product4);
            float value2 = cos(product4);
            float sum25 = 1.0 - value2;
            float product5 = sum15.x * sum25;
            float product6 = sum16 * sum25;
            float2 product7 = sum15 * value1;
            float product8 = sum16 * value1;
            float product10 = product5 * sum16;
            float sum27 = product10 + product7.y;
            float2 product9 = product5 * sum15;
            float sum26 = product9.y + product8;
            float sum28 = product9.x + value2;
            float sum29 = product6 * sum16 + value2;
            float product11 = product6 * sum15.y;
            float sum30 = product11 - product7.x;
            float sum31 = product10 - product7.y;
            float sum32 = product9.y - product8;
            float sum33 = product11 + product7.x;
            float blended = lerp(value2, 1.0, sum15.y * sum15.y);
            float2 product12 = sum15 * g_windVector.zy;
            float2 product13 = sum15 * g_windVector.yx;
            float value3 = min(max(dot(g_windVector.xyz, float3(sum15.x, sum16, sum15.y)), -1.0), 1.0);
            float3 direction = normalize(float3(sum16 * g_windVector.z - product12.y, product13.x - sum16
                * g_windVector.x, value3 + (product13.y - product12.x)));
            float value4 = sqrt(1.0 - abs(value3));
            float sum34 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3) + 1.5707288;
            float sum35 = 3.1415927 - value4 * sum34 * 2.0;
            float product14 = ((sum34 * value4 + (value3 < -value3 ? sum35 : 0.0))
                * g_prevWindAnimationParams.leaf1Tumble.w + (sum22 - sum23 * sum23)
                * g_prevWindAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
            float value5 = cos(product14);
            float2 product15 = direction.xz * (1.0 - value5);
            float3 product16 = direction * sin(product14);
            float2 product17 = product15.x * direction.yz;
            float2 sum36 = product17 + product16.zy;
            float2 sum37 = product15 * direction.xz + value5;
            float product18 = product15.y * direction.y;
            float sum38 = product18 - product16.x;
            float2 sum39 = product17 - product16.zy;
            float sum40 = product18 + product16.x;
            float blended1 = lerp(value5, 1.0, direction.y * direction.y);
            float dotProduct = dot(float3(sum28, sum31, sum26), float3(sum37.x, sum36.y, sum39.x));
            float dotProduct1 = dot(float3(sum28, sum26, sum31), float3(sum39.y, sum40, sum37.y));
            float dotProduct2 = dot(float3(sum28, sum31, sum26), float3(sum36.x, sum38, blended1));
            float dotProduct3 = dot(float3(sum27, sum29, sum30), float3(sum37.x, sum36.y, sum39.x));
            float dotProduct4 = dot(float3(sum27, sum30, sum29), float3(sum39.y, sum40, sum37.y));
            float dotProduct5 = dot(float3(sum27, sum29, sum30), float3(sum36.x, sum38, blended1));
            float dotProduct6 = dot(float3(sum32, sum33, blended), float3(sum37.x, sum36.y, sum39.x));
            float3 sum41 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum24.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum24.yzx),
                dot(float3(dotProduct6, dot(float3(sum32, blended, sum33), float3(sum39.y, sum40, sum37.y)),
                dot(float3(sum32, sum33, blended), float3(sum36.x, sum38, blended1))), sum24.yzx))) * vectorLength
                + sum4.yzx;
            float sum42 = input.texcoord3.y + input.texcoord3.x + g_prevWindAnimationParams.branch.x;
            float sum43 = sum42 + input.texcoord1.y;
            float sum44 = frac(sum43 + 0.5) * 2.0 - 1.0;
            float sum45 = frac(sum42 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum46 = frac(sum43 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum47 = abs(sum44) * abs(sum44) * (3.0 - abs(sum44) * 2.0) - 0.5;
            float sum48 = abs(sum45) * abs(sum45) * (3.0 - abs(sum45) * 2.0) - 0.5;
            float sum49 = abs(sum46) * abs(sum46) * (3.0 - abs(sum46) * 2.0) - 0.5;
            float sum50 = sum47 * 2.0;
            float sum51 = sum48 * 2.0;
            float sum52 = sum49 * 2.0;
            float product19 = sum52 * sum51;
            bool condition2 = product19 < 0.0;
            float value6 = condition2 ? -1.0 : 1.0;
            float value7 = condition2 ? -product19 : product19;
            float product20 = lerp(value7 * (value6 - sum51 * sum52) + product19, value6, value7)
                * g_prevWindAnimationParams.branchTwitch.x;
            float sum53 = frac(sum42 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum54 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
            float value8 = g_windBranchOscComplex ? product20 * (1.0 - g_windVector.w)
                + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum50 : sum54 * 2.0 * sum50 + sum50;
            float2 sum55 = value8 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_prevWindAnimationParams.branch.y + sum41.xz;
            float3 blended2 = lerp(float3(sum55.x, value8 * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x)
                * g_prevWindAnimationParams.branch.y + sum41.y, sum55.y), sum6, input.texcoord4.w * 0.5);
            float product21 = max(blended2.y - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                * g_prevWindAnimationParams.global.z;
            bool condition3 = product21 != 0.0;
            float power1 = pow(abs(product21), g_prevWindAnimationParams.global.w);
            float sum56 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum57 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum58 = abs(sum56) * abs(sum56) * (3.0 - abs(sum56) * 2.0) - 0.5;
            float sum59 = abs(sum57) * abs(sum57) * (3.0 - abs(sum57) * 2.0) - 0.5;
            float sum60 = sum59 * 2.0;
            float2 sum61 = g_windVector.xz
                * ((condition3 ? power1 : product21)
                * (g_prevWindAnimationParams.global.y * (sum60 * sum60 + sum58 * 2.0)
                + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + blended2.xz;
            value12 = length(blended2) * normalize(float3(sum61.x, blended2.y, sum61.y));
        }
        else
        {
            float sum62 = input.texcoord3.y + input.texcoord3.x + g_prevWindAnimationParams.branch.x;
            float sum63 = sum62 + input.texcoord1.y;
            float sum64 = frac(sum63 + 0.5) * 2.0 - 1.0;
            float sum65 = frac(sum62 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum66 = frac(sum63 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum67 = abs(sum64) * abs(sum64) * (3.0 - abs(sum64) * 2.0) - 0.5;
            float sum68 = abs(sum65) * abs(sum65) * (3.0 - abs(sum65) * 2.0) - 0.5;
            float sum69 = abs(sum66) * abs(sum66) * (3.0 - abs(sum66) * 2.0) - 0.5;
            float sum70 = sum67 * 2.0;
            float sum71 = sum68 * 2.0;
            float sum72 = sum69 * 2.0;
            float product22 = sum72 * sum71;
            bool condition4 = product22 < 0.0;
            float value9 = condition4 ? -1.0 : 1.0;
            float value10 = condition4 ? -product22 : product22;
            float product23 = lerp(value10 * (value9 - sum71 * sum72) + product22, value9, value10)
                * g_prevWindAnimationParams.branchTwitch.x;
            float sum73 = frac(sum62 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum74 = abs(sum73) * abs(sum73) * (3.0 - abs(sum73) * 2.0) - 0.5;
            float value11 = g_windBranchOscComplex ? product23 * (1.0 - g_windVector.w)
                + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum70 : sum74 * 2.0 * sum70 + sum70;
            float2 sum75 = value11 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_prevWindAnimationParams.branch.y + sum6.xz;
            float3 blended3 = lerp(float3(sum75.x, value11
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_prevWindAnimationParams.branch.y
                + sum6.y, sum75.y), sum6, input.texcoord4.w * 0.5);
            float product24 = max(blended3.y - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                * g_prevWindAnimationParams.global.z;
            bool condition5 = product24 != 0.0;
            float power2 = pow(abs(product24), g_prevWindAnimationParams.global.w);
            float sum76 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum77 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum78 = abs(sum76) * abs(sum76) * (3.0 - abs(sum76) * 2.0) - 0.5;
            float sum79 = abs(sum77) * abs(sum77) * (3.0 - abs(sum77) * 2.0) - 0.5;
            float sum80 = sum79 * 2.0;
            float2 sum81 = g_windVector.xz
                * ((condition5 ? power2 : product24)
                * (g_prevWindAnimationParams.global.y * (sum80 * sum80 + sum78 * 2.0)
                + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + blended3.xz;
            value12 = length(blended3) * normalize(float3(sum81.x, blended3.y, sum81.y));
        }
        sum6 = lerp(sum6, value12, input.texcoord9.y * input.texcoord9.y);
    }
    float dotProduct7 = dot(g_viewMat[0].xy, sum5);
    float dotProduct8 = dot(g_viewMat[1].xy, sum5);
    float dotProduct9 = dot(g_viewMat[2].xy, sum5);
    if (!condition)
    {
        float3 value25;
        if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
        {
            float product25 = max(sum2.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition6 = product25 != 0.0;
            float power3 = pow(abs(product25), g_windAnimationParams.global.w);
            float sum82 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum83 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum84 = abs(sum82) * abs(sum82) * (3.0 - abs(sum82) * 2.0) - 0.5;
            float sum85 = abs(sum83) * abs(sum83) * (3.0 - abs(sum83) * 2.0) - 0.5;
            float sum86 = sum85 * 2.0;
            float2 sum87 = g_windVector.xz
                * ((condition6 ? power3 : product25)
                * (g_windAnimationParams.global.y * (sum86 * sum86 + sum84 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.xz;
            value25 = float3(sum87.x, sum2.y, sum87.y);
        }
        else if (g_windQuality == 0)
        {
            float sum88 = frac(sum2.y + sum2.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
            float sum90 = frac(input.texcoord2.y) * 2.0 - 1.0;
            float2 sum89 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
            float3 value13 = frac((sum4 + input.texcoord2.y) * 30.3);
            float sum91 = value13.x + (value13.z + value13.y);
            float sum92 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum91 + 0.5) * 2.0 - 1.0;
            float sum93 = frac(sum91 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
            float sum94 = abs(sum92) * abs(sum92) * (3.0 - abs(sum92) * 2.0) - 0.5;
            float sum95 = abs(sum93) * abs(sum93) * (3.0 - abs(sum93) * 2.0) - 0.5;
            float sum96 = sum94 * 2.0;
            float sum97 = sum95 * 2.0;
            float3 sum98 = dot((abs(sum88) * abs(sum88) * (3.0 - abs(sum88) * 2.0) - 0.5).xx,
                g_windAnimationParams.leaf1Ripple.y.xx) * sum1 * input.texcoord2.x + sum2.zxy - sum4;
            float product26 = (sum96 * sum96 + sum97) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
            float value14 = sin(product26);
            float value15 = cos(product26);
            float sum99 = 1.0 - value15;
            float product27 = sum89.x * sum99;
            float product28 = sum90 * sum99;
            float2 product29 = sum89 * value14;
            float product30 = sum90 * value14;
            float product32 = product27 * sum90;
            float sum101 = product32 + product29.y;
            float2 product31 = product27 * sum89;
            float sum100 = product31.y + product30;
            float sum102 = product31.x + value15;
            float sum103 = product28 * sum90 + value15;
            float product33 = product28 * sum89.y;
            float sum104 = product33 - product29.x;
            float sum105 = product32 - product29.y;
            float sum106 = product31.y - product30;
            float sum107 = product33 + product29.x;
            float blended4 = lerp(value15, 1.0, sum89.y * sum89.y);
            float2 product34 = sum89 * g_windVector.zy;
            float2 product35 = sum89 * g_windVector.yx;
            float value16 = min(max(dot(g_windVector.xyz, float3(sum89.x, sum90, sum89.y)), -1.0), 1.0);
            float3 direction1 = normalize(float3(sum90 * g_windVector.z - product34.y, product35.x - sum90
                * g_windVector.x, value16 + (product35.y - product34.x)));
            float value17 = sqrt(1.0 - abs(value16));
            float sum108 = ((0.074261 - abs(value16) * 0.0187293) * abs(value16) - 0.2121144) * abs(value16)
                + 1.5707288;
            float sum109 = 3.1415927 - value17 * sum108 * 2.0;
            float product36 = ((sum108 * value17 + (value16 < -value16 ? sum109 : 0.0))
                * g_windAnimationParams.leaf1Tumble.w + (sum96 - sum97 * sum97) * g_windAnimationParams.leaf1Tumble.y)
                * input.texcoord2.x;
            float value18 = cos(product36);
            float2 product37 = direction1.xz * (1.0 - value18);
            float3 product38 = direction1 * sin(product36);
            float2 product39 = product37.x * direction1.yz;
            float2 sum110 = product39 + product38.zy;
            float2 sum111 = product37 * direction1.xz + value18;
            float product40 = product37.y * direction1.y;
            float sum112 = product40 - product38.x;
            float2 sum113 = product39 - product38.zy;
            float sum114 = product40 + product38.x;
            float blended5 = lerp(value18, 1.0, direction1.y * direction1.y);
            float dotProduct10 = dot(float3(sum102, sum105, sum100), float3(sum111.x, sum110.y, sum113.x));
            float dotProduct11 = dot(float3(sum102, sum100, sum105), float3(sum113.y, sum114, sum111.y));
            float dotProduct12 = dot(float3(sum102, sum105, sum100), float3(sum110.x, sum112, blended5));
            float dotProduct13 = dot(float3(sum101, sum103, sum104), float3(sum111.x, sum110.y, sum113.x));
            float dotProduct14 = dot(float3(sum101, sum104, sum103), float3(sum113.y, sum114, sum111.y));
            float dotProduct15 = dot(float3(sum101, sum103, sum104), float3(sum110.x, sum112, blended5));
            float dotProduct16 = dot(float3(sum106, sum107, blended4), float3(sum111.x, sum110.y, sum113.x));
            float dotProduct17 = dot(float3(sum106, blended4, sum107), float3(sum113.y, sum114, sum111.y));
            float dotProduct18 = dot(float3(sum106, sum107, blended4), float3(sum110.x, sum112, blended5));
            float3 sum115 = normalize(float3(dot(float3(dotProduct10, dotProduct11, dotProduct12), sum98.yzx),
                dot(float3(dotProduct13, dotProduct14, dotProduct15), sum98.yzx),
                dot(float3(dotProduct16, dotProduct17, dotProduct18), sum98.yzx))) * length(sum98.yzx) + sum4.yzx;
            float sum116 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
            float sum117 = sum116 + input.texcoord1.y;
            float sum118 = frac(sum117 + 0.5) * 2.0 - 1.0;
            float sum119 = frac(sum116 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum120 = frac(sum117 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum121 = abs(sum118) * abs(sum118) * (3.0 - abs(sum118) * 2.0) - 0.5;
            float sum122 = abs(sum119) * abs(sum119) * (3.0 - abs(sum119) * 2.0) - 0.5;
            float sum123 = abs(sum120) * abs(sum120) * (3.0 - abs(sum120) * 2.0) - 0.5;
            float sum124 = sum121 * 2.0;
            float sum125 = sum122 * 2.0;
            float sum126 = sum123 * 2.0;
            float product41 = sum126 * sum125;
            bool condition7 = product41 < 0.0;
            float value19 = condition7 ? -1.0 : 1.0;
            float value20 = condition7 ? -product41 : product41;
            float product42 = lerp(value20 * (value19 - sum125 * sum126) + product41, value19, value20)
                * g_windAnimationParams.branchTwitch.x;
            float sum127 = frac(sum116 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum128 = abs(sum127) * abs(sum127) * (3.0 - abs(sum127) * 2.0) - 0.5;
            float value21 = g_windBranchOscComplex ? product42 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum124 : sum128 * 2.0 * sum124 + sum124;
            float2 sum129 = value21 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                * input.texcoord1.x) * g_windAnimationParams.branch.y + sum115.xz;
            float3 blended6 = lerp(float3(sum129.x, value21
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                + sum115.y, sum129.y), sum2, input.texcoord4.w * 0.5);
            float product43 = max(blended6.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition8 = product43 != 0.0;
            float power4 = pow(abs(product43), g_windAnimationParams.global.w);
            float sum130 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum131 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum132 = abs(sum130) * abs(sum130) * (3.0 - abs(sum130) * 2.0) - 0.5;
            float sum133 = abs(sum131) * abs(sum131) * (3.0 - abs(sum131) * 2.0) - 0.5;
            float sum134 = sum133 * 2.0;
            float2 sum135 = g_windVector.xz
                * ((condition8 ? power4 : product43)
                * (g_windAnimationParams.global.y * (sum134 * sum134 + sum132 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended6.xz;
            sum1 = float3(dot(float3(dotProduct16, dotProduct17, dotProduct18), sum1.yzx),
                dot(float3(dotProduct10, dotProduct11, dotProduct12), sum1.yzx),
                dot(float3(dotProduct13, dotProduct14, dotProduct15), sum1.yzx));
            value25 = length(blended6) * normalize(float3(sum135.x, blended6.y, sum135.y));
        }
        else
        {
            float sum136 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
            float sum137 = sum136 + input.texcoord1.y;
            float sum138 = frac(sum137 + 0.5) * 2.0 - 1.0;
            float sum139 = frac(sum136 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum140 = frac(sum137 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum141 = abs(sum138) * abs(sum138) * (3.0 - abs(sum138) * 2.0) - 0.5;
            float sum142 = abs(sum139) * abs(sum139) * (3.0 - abs(sum139) * 2.0) - 0.5;
            float sum143 = abs(sum140) * abs(sum140) * (3.0 - abs(sum140) * 2.0) - 0.5;
            float sum144 = sum141 * 2.0;
            float sum145 = sum142 * 2.0;
            float sum146 = sum143 * 2.0;
            float product44 = sum146 * sum145;
            bool condition9 = product44 < 0.0;
            float value22 = condition9 ? -1.0 : 1.0;
            float value23 = condition9 ? -product44 : product44;
            float product45 = lerp(value23 * (value22 - sum145 * sum146) + product44, value22, value23)
                * g_windAnimationParams.branchTwitch.x;
            float sum147 = frac(sum136 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum148 = abs(sum147) * abs(sum147) * (3.0 - abs(sum147) * 2.0) - 0.5;
            float value24 = g_windBranchOscComplex ? product45 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum144 : sum148 * 2.0 * sum144 + sum144;
            float2 sum149 = value24 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                * input.texcoord1.x) * g_windAnimationParams.branch.y + sum2.xz;
            float3 blended7 = lerp(float3(sum149.x, value24
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                + sum2.y, sum149.y), sum2, input.texcoord4.w * 0.5);
            float product46 = max(blended7.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition10 = product46 != 0.0;
            float power5 = pow(abs(product46), g_windAnimationParams.global.w);
            float sum150 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum151 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum152 = abs(sum150) * abs(sum150) * (3.0 - abs(sum150) * 2.0) - 0.5;
            float sum153 = abs(sum151) * abs(sum151) * (3.0 - abs(sum151) * 2.0) - 0.5;
            float sum154 = sum153 * 2.0;
            float2 sum155 = g_windVector.xz
                * ((condition10 ? power5 : product46)
                * (g_windAnimationParams.global.y * (sum154 * sum154 + sum152 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended7.xz;
            value25 = length(blended7) * normalize(float3(sum155.x, blended7.y, sum155.y));
        }
        sum2 = lerp(sum2, value25, input.texcoord5.y * input.texcoord5.y);
    }
    float sum156 = (dotProduct7 + sum2.x) * input.texcoord6.y + input.texcoord3.x;
    float sum157 = (dotProduct8 + sum2.y) * input.texcoord6.y + input.texcoord3.y;
    float sum158 = (dotProduct9 + sum2.z) * input.texcoord6.y + input.texcoord3.z;
    float3 sum159 = input.tangent0.z * sum
        + (input.tangent0.x * input.texcoord4.zxy + input.tangent0.y * input.texcoord5.zxy);
    output.sv_position0 = mul(float4(float3(sum156, sum157, sum158), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_tintMapEnabled ? input.texcoord3.xyz : input.texcoord7.xyz, input.texcoord5.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, 1.0);
    output.color1 = float2(g_tintMapEnabled ? input.position1.y / g_tintParams.y : input.texcoord7.w, 0.0);
    output.texcoord2 = float4(sum156, sum157, sum158, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum159.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum159 - sum159.zxy * sum1 : 0.0;
    output.texcoord5 = mul(float4(float3((dotProduct7 + sum6.x) * input.texcoord6.y + input.texcoord3.x,
        (dotProduct8 + sum6.y) * input.texcoord6.y + input.texcoord3.y, (dotProduct9 + sum6.z) * input.texcoord6.y
        + input.texcoord3.z), 1.0), g_reprojectionMat).xyw;
    output.texcoord7 = input.texcoord5.xyz;
    return output;
}

PS_OUTPUT_1 fxo_entry8(VS_OUTPUT_2 input, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);
    float value;
    float2 sum;
    if (g_normalMapEnabled)
    {
        sum = tex2D(normalSamplerLeavesSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
        value = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        value = 0.0;
        sum = 0.0;
    }
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float3 product = specularMapSample.yzw * g_materialUsage.xxw;
    float product1 = specularMapSample.x * input.texcoord2.w;
    output.sv_target0 = float4(product.yxz, 0.011764707);
    output.sv_target1 = float4((g_normalMapEnabled ? value * input.texcoord1.xyz
        + (sum.y * input.texcoord3 + sum.x * input.texcoord4) : input.texcoord1.xyz) * 0.5 + 0.5, 1.0
        - input.texcoord2.w * specularMapSample.x);
    output.sv_target2 = float4(lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * input.color0.xyz * 2.0,
        lerp(product1 * product1 * product.z, specularMapSample.w * g_materialUsage.w, input.color1.x)
        * input.color1.y), g_materialUsage.w * g_materialUsage.y);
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
    return output;
}

VS_OUTPUT_1 fxo_entry9(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * input.position0.xz;
    float3 sum1 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + input.position0.y * g_instances[0].up_opacity.zxy);
    float3 sum2 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float4 product1 = ((g_instances[0].right_lod.w - floor(g_instances[0].right_lod.w)) * (input.texcoord0.z - 1.0)
        + 1.0) * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum3 = product1.yw + product1.xz;
    float3 sum4 = g_cameraDir * input.position1.z + sum1.yzx;
    if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
    {
        float3 value12;
        if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
        {
            float product2 = max(sum4.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition = product2 != 0.0;
            float power = pow(abs(product2), g_windAnimationParams.global.w);
            float sum5 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum6 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
            float sum8 = abs(sum6) * abs(sum6) * (3.0 - abs(sum6) * 2.0) - 0.5;
            float sum9 = sum8 * 2.0;
            float2 sum10 = g_windVector.xz
                * ((condition ? power : product2)
                * (g_windAnimationParams.global.y * (sum9 * sum9 + sum7 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum4.xz;
            value12 = float3(sum10.x, sum4.y, sum10.y);
        }
        else if (g_windQuality == 0)
        {
            float sum11 = frac(sum4.y + sum4.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
            float sum13 = frac(input.texcoord2.y) * 2.0 - 1.0;
            float2 sum12 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
            float3 value = frac((sum1 + input.texcoord2.y) * 30.3);
            float sum14 = value.x + (value.z + value.y);
            float sum15 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum14 + 0.5) * 2.0 - 1.0;
            float sum16 = frac(sum14 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
            float sum17 = abs(sum15) * abs(sum15) * (3.0 - abs(sum15) * 2.0) - 0.5;
            float sum18 = abs(sum16) * abs(sum16) * (3.0 - abs(sum16) * 2.0) - 0.5;
            float sum19 = sum17 * 2.0;
            float sum20 = sum18 * 2.0;
            float3 sum21 = dot((abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5).xx,
                g_windAnimationParams.leaf1Ripple.y.xx) * sum2 * input.texcoord2.x + sum4.zxy - sum1;
            float product3 = (sum19 * sum19 + sum20) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
            float value1 = sin(product3);
            float value2 = cos(product3);
            float sum22 = 1.0 - value2;
            float product4 = sum12.x * sum22;
            float product5 = sum13 * sum22;
            float2 product6 = sum12 * value1;
            float product7 = sum13 * value1;
            float product9 = product4 * sum13;
            float sum24 = product9 + product6.y;
            float2 product8 = product4 * sum12;
            float sum23 = product8.y + product7;
            float sum25 = product8.x + value2;
            float sum26 = product5 * sum13 + value2;
            float product10 = product5 * sum12.y;
            float sum27 = product10 - product6.x;
            float sum28 = product9 - product6.y;
            float sum29 = product8.y - product7;
            float sum30 = product10 + product6.x;
            float blended = lerp(value2, 1.0, sum12.y * sum12.y);
            float2 product11 = sum12 * g_windVector.zy;
            float2 product12 = sum12 * g_windVector.yx;
            float value3 = min(max(dot(g_windVector.xyz, float3(sum12.x, sum13, sum12.y)), -1.0), 1.0);
            float3 direction = normalize(float3(sum13 * g_windVector.z - product11.y, product12.x - sum13
                * g_windVector.x, value3 + (product12.y - product11.x)));
            float value4 = sqrt(1.0 - abs(value3));
            float sum31 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3) + 1.5707288;
            float sum32 = 3.1415927 - value4 * sum31 * 2.0;
            float product13 = ((sum31 * value4 + (value3 < -value3 ? sum32 : 0.0))
                * g_windAnimationParams.leaf1Tumble.w + (sum19 - sum20 * sum20) * g_windAnimationParams.leaf1Tumble.y)
                * input.texcoord2.x;
            float value5 = cos(product13);
            float2 product14 = direction.xz * (1.0 - value5);
            float3 product15 = direction * sin(product13);
            float2 product16 = product14.x * direction.yz;
            float2 sum33 = product16 + product15.zy;
            float2 sum34 = product14 * direction.xz + value5;
            float product17 = product14.y * direction.y;
            float sum35 = product17 - product15.x;
            float2 sum36 = product16 - product15.zy;
            float sum37 = product17 + product15.x;
            float blended1 = lerp(value5, 1.0, direction.y * direction.y);
            float dotProduct = dot(float3(sum25, sum28, sum23), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct1 = dot(float3(sum25, sum23, sum28), float3(sum36.y, sum37, sum34.y));
            float dotProduct2 = dot(float3(sum25, sum28, sum23), float3(sum33.x, sum35, blended1));
            float dotProduct3 = dot(float3(sum24, sum26, sum27), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct4 = dot(float3(sum24, sum27, sum26), float3(sum36.y, sum37, sum34.y));
            float dotProduct5 = dot(float3(sum24, sum26, sum27), float3(sum33.x, sum35, blended1));
            float dotProduct6 = dot(float3(sum29, sum30, blended), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct7 = dot(float3(sum29, blended, sum30), float3(sum36.y, sum37, sum34.y));
            float dotProduct8 = dot(float3(sum29, sum30, blended), float3(sum33.x, sum35, blended1));
            float3 sum38 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum21.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum21.yzx),
                dot(float3(dotProduct6, dotProduct7, dotProduct8), sum21.yzx))) * length(sum21.yzx) + sum1.yzx;
            float sum39 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
            float sum40 = sum39 + input.texcoord1.y;
            float sum41 = frac(sum40 + 0.5) * 2.0 - 1.0;
            float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum43 = frac(sum40 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
            float sum45 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
            float sum46 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
            float sum47 = sum44 * 2.0;
            float sum48 = sum45 * 2.0;
            float sum49 = sum46 * 2.0;
            float product18 = sum49 * sum48;
            bool condition1 = product18 < 0.0;
            float value6 = condition1 ? -1.0 : 1.0;
            float value7 = condition1 ? -product18 : product18;
            float product19 = lerp(value7 * (value6 - sum48 * sum49) + product18, value6, value7)
                * g_windAnimationParams.branchTwitch.x;
            float sum50 = frac(sum39 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum51 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
            float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum47 : sum51 * 2.0 * sum47 + sum47;
            float2 sum52 = value8 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.xz;
            float3 blended2 = lerp(float3(sum52.x, value8 * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.y, sum52.y), sum4, g_instances[0].right_lod.w * 0.5);
            float product20 = max(blended2.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product20 != 0.0;
            float power1 = pow(abs(product20), g_windAnimationParams.global.w);
            float sum53 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum54 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum55 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
            float sum56 = abs(sum54) * abs(sum54) * (3.0 - abs(sum54) * 2.0) - 0.5;
            float sum57 = sum56 * 2.0;
            float2 sum58 = g_windVector.xz
                * ((condition2 ? power1 : product20)
                * (g_windAnimationParams.global.y * (sum57 * sum57 + sum55 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.xz;
            value12 = length(blended2) * normalize(float3(sum58.x, blended2.y, sum58.y));
            sum2 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum2.yzx),
                dot(float3(dotProduct, dotProduct1, dotProduct2), sum2.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum2.yzx));
        }
        else
        {
            float sum59 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
            float sum60 = sum59 + input.texcoord1.y;
            float sum61 = frac(sum60 + 0.5) * 2.0 - 1.0;
            float sum62 = frac(sum59 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum63 = frac(sum60 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
            float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
            float sum66 = abs(sum63) * abs(sum63) * (3.0 - abs(sum63) * 2.0) - 0.5;
            float sum67 = sum64 * 2.0;
            float sum68 = sum65 * 2.0;
            float sum69 = sum66 * 2.0;
            float product21 = sum69 * sum68;
            bool condition3 = product21 < 0.0;
            float value9 = condition3 ? -1.0 : 1.0;
            float value10 = condition3 ? -product21 : product21;
            float product22 = lerp(value10 * (value9 - sum68 * sum69) + product21, value9, value10)
                * g_windAnimationParams.branchTwitch.x;
            float sum70 = frac(sum59 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum71 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
            float value11 = g_windBranchOscComplex ? product22 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum67 : sum71 * 2.0 * sum67 + sum67;
            float2 sum72 = value11 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum4.xz;
            float3 blended3 = lerp(float3(sum72.x, value11
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                + sum4.y, sum72.y), sum4, g_instances[0].right_lod.w * 0.5);
            float product23 = max(blended3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition4 = product23 != 0.0;
            float power2 = pow(abs(product23), g_windAnimationParams.global.w);
            float sum73 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum74 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum75 = abs(sum73) * abs(sum73) * (3.0 - abs(sum73) * 2.0) - 0.5;
            float sum76 = abs(sum74) * abs(sum74) * (3.0 - abs(sum74) * 2.0) - 0.5;
            float sum77 = sum76 * 2.0;
            float2 sum78 = g_windVector.xz
                * ((condition4 ? power2 : product23)
                * (g_windAnimationParams.global.y * (sum77 * sum77 + sum75 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.xz;
            value12 = length(blended3) * normalize(float3(sum78.x, blended3.y, sum78.y));
        }
        sum4 = lerp(sum4, value12, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    float sum79 = (dot(g_viewMat[0].xy, sum3) + sum4.x) * g_instances[0].scale_ndist.y + g_instances[0].pos.x;
    float sum80 = (dot(g_viewMat[1].xy, sum3) + sum4.y) * g_instances[0].scale_ndist.y + g_instances[0].pos.y;
    float sum81 = (dot(g_viewMat[2].xy, sum3) + sum4.z) * g_instances[0].scale_ndist.y + g_instances[0].pos.z;
    float4 transformed = mul(float4(float3(sum79, sum80, sum81), 1.0), g_jitteredViewProjMat);
    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0), transformed.w);
    output.texcoord1 = float3(sum79, sum80, sum81);
    output.texcoord2 = sum2.yzx;
    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_1 input, uniform bool GbufferDepthClip)
{
    PS_OUTPUT output;
    output.sv_target0 = 0.0;
    if (GbufferDepthClip)
    {
        if (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(input.sv_position0.xy * g_screen.zw, 0.0, 1.0)).x)
            * g_farPlane.x - input.texcoord0.w < 0.0)
        {
            discard;
        }
    }
    if (tex2D(depthSampler, input.texcoord0.xy).w * (1.0 - input.texcoord0.z) - g_alphaThreshold < 0.0)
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
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * input.position0.xz;
    float3 sum1 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + input.position0.y * g_instances[0].up_opacity.zxy);
    float3 sum2 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float4 product1 = ((g_instances[0].right_lod.w - floor(g_instances[0].right_lod.w)) * (input.texcoord0.z - 1.0)
        + 1.0) * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum3 = product1.yw + product1.xz;
    float3 sum4 = g_cameraDir * input.position1.z + sum1.yzx;
    if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
    {
        float3 value12;
        if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
        {
            float product2 = max(sum4.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition = product2 != 0.0;
            float power = pow(abs(product2), g_windAnimationParams.global.w);
            float sum5 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum6 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
            float sum8 = abs(sum6) * abs(sum6) * (3.0 - abs(sum6) * 2.0) - 0.5;
            float sum9 = sum8 * 2.0;
            float2 sum10 = g_windVector.xz
                * ((condition ? power : product2)
                * (g_windAnimationParams.global.y * (sum9 * sum9 + sum7 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum4.xz;
            value12 = float3(sum10.x, sum4.y, sum10.y);
        }
        else if (g_windQuality == 0)
        {
            float sum11 = frac(sum4.y + sum4.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
            float sum13 = frac(input.texcoord2.y) * 2.0 - 1.0;
            float2 sum12 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
            float3 value = frac((sum1 + input.texcoord2.y) * 30.3);
            float sum14 = value.x + (value.z + value.y);
            float sum15 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum14 + 0.5) * 2.0 - 1.0;
            float sum16 = frac(sum14 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
            float sum17 = abs(sum15) * abs(sum15) * (3.0 - abs(sum15) * 2.0) - 0.5;
            float sum18 = abs(sum16) * abs(sum16) * (3.0 - abs(sum16) * 2.0) - 0.5;
            float sum19 = sum17 * 2.0;
            float sum20 = sum18 * 2.0;
            float3 sum21 = dot((abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5).xx,
                g_windAnimationParams.leaf1Ripple.y.xx) * sum2 * input.texcoord2.x + sum4.zxy - sum1;
            float product3 = (sum19 * sum19 + sum20) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
            float value1 = sin(product3);
            float value2 = cos(product3);
            float sum22 = 1.0 - value2;
            float product4 = sum12.x * sum22;
            float product5 = sum13 * sum22;
            float2 product6 = sum12 * value1;
            float product7 = sum13 * value1;
            float product9 = product4 * sum13;
            float sum24 = product9 + product6.y;
            float2 product8 = product4 * sum12;
            float sum23 = product8.y + product7;
            float sum25 = product8.x + value2;
            float sum26 = product5 * sum13 + value2;
            float product10 = product5 * sum12.y;
            float sum27 = product10 - product6.x;
            float sum28 = product9 - product6.y;
            float sum29 = product8.y - product7;
            float sum30 = product10 + product6.x;
            float blended = lerp(value2, 1.0, sum12.y * sum12.y);
            float2 product11 = sum12 * g_windVector.zy;
            float2 product12 = sum12 * g_windVector.yx;
            float value3 = min(max(dot(g_windVector.xyz, float3(sum12.x, sum13, sum12.y)), -1.0), 1.0);
            float3 direction = normalize(float3(sum13 * g_windVector.z - product11.y, product12.x - sum13
                * g_windVector.x, value3 + (product12.y - product11.x)));
            float value4 = sqrt(1.0 - abs(value3));
            float sum31 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3) + 1.5707288;
            float sum32 = 3.1415927 - value4 * sum31 * 2.0;
            float product13 = ((sum31 * value4 + (value3 < -value3 ? sum32 : 0.0))
                * g_windAnimationParams.leaf1Tumble.w + (sum19 - sum20 * sum20) * g_windAnimationParams.leaf1Tumble.y)
                * input.texcoord2.x;
            float value5 = cos(product13);
            float2 product14 = direction.xz * (1.0 - value5);
            float3 product15 = direction * sin(product13);
            float2 product16 = product14.x * direction.yz;
            float2 sum33 = product16 + product15.zy;
            float2 sum34 = product14 * direction.xz + value5;
            float product17 = product14.y * direction.y;
            float sum35 = product17 - product15.x;
            float2 sum36 = product16 - product15.zy;
            float sum37 = product17 + product15.x;
            float blended1 = lerp(value5, 1.0, direction.y * direction.y);
            float dotProduct = dot(float3(sum25, sum28, sum23), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct1 = dot(float3(sum25, sum23, sum28), float3(sum36.y, sum37, sum34.y));
            float dotProduct2 = dot(float3(sum25, sum28, sum23), float3(sum33.x, sum35, blended1));
            float dotProduct3 = dot(float3(sum24, sum26, sum27), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct4 = dot(float3(sum24, sum27, sum26), float3(sum36.y, sum37, sum34.y));
            float dotProduct5 = dot(float3(sum24, sum26, sum27), float3(sum33.x, sum35, blended1));
            float dotProduct6 = dot(float3(sum29, sum30, blended), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct7 = dot(float3(sum29, blended, sum30), float3(sum36.y, sum37, sum34.y));
            float dotProduct8 = dot(float3(sum29, sum30, blended), float3(sum33.x, sum35, blended1));
            float3 sum38 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum21.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum21.yzx),
                dot(float3(dotProduct6, dotProduct7, dotProduct8), sum21.yzx))) * length(sum21.yzx) + sum1.yzx;
            float sum39 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
            float sum40 = sum39 + input.texcoord1.y;
            float sum41 = frac(sum40 + 0.5) * 2.0 - 1.0;
            float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum43 = frac(sum40 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
            float sum45 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
            float sum46 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
            float sum47 = sum44 * 2.0;
            float sum48 = sum45 * 2.0;
            float sum49 = sum46 * 2.0;
            float product18 = sum49 * sum48;
            bool condition1 = product18 < 0.0;
            float value6 = condition1 ? -1.0 : 1.0;
            float value7 = condition1 ? -product18 : product18;
            float product19 = lerp(value7 * (value6 - sum48 * sum49) + product18, value6, value7)
                * g_windAnimationParams.branchTwitch.x;
            float sum50 = frac(sum39 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum51 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
            float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum47 : sum51 * 2.0 * sum47 + sum47;
            float2 sum52 = value8 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.xz;
            float3 blended2 = lerp(float3(sum52.x, value8 * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.y, sum52.y), sum4, g_instances[0].right_lod.w * 0.5);
            float product20 = max(blended2.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product20 != 0.0;
            float power1 = pow(abs(product20), g_windAnimationParams.global.w);
            float sum53 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum54 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum55 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
            float sum56 = abs(sum54) * abs(sum54) * (3.0 - abs(sum54) * 2.0) - 0.5;
            float sum57 = sum56 * 2.0;
            float2 sum58 = g_windVector.xz
                * ((condition2 ? power1 : product20)
                * (g_windAnimationParams.global.y * (sum57 * sum57 + sum55 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.xz;
            sum2 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum2.yzx),
                dot(float3(dotProduct, dotProduct1, dotProduct2), sum2.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum2.yzx));
            value12 = length(blended2) * normalize(float3(sum58.x, blended2.y, sum58.y));
        }
        else
        {
            float sum59 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
            float sum60 = sum59 + input.texcoord1.y;
            float sum61 = frac(sum60 + 0.5) * 2.0 - 1.0;
            float sum62 = frac(sum59 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum63 = frac(sum60 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
            float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
            float sum66 = abs(sum63) * abs(sum63) * (3.0 - abs(sum63) * 2.0) - 0.5;
            float sum67 = sum64 * 2.0;
            float sum68 = sum65 * 2.0;
            float sum69 = sum66 * 2.0;
            float product21 = sum69 * sum68;
            bool condition3 = product21 < 0.0;
            float value9 = condition3 ? -1.0 : 1.0;
            float value10 = condition3 ? -product21 : product21;
            float product22 = lerp(value10 * (value9 - sum68 * sum69) + product21, value9, value10)
                * g_windAnimationParams.branchTwitch.x;
            float sum70 = frac(sum59 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum71 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
            float value11 = g_windBranchOscComplex ? product22 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum67 : sum71 * 2.0 * sum67 + sum67;
            float2 sum72 = value11 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum4.xz;
            float3 blended3 = lerp(float3(sum72.x, value11
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                + sum4.y, sum72.y), sum4, g_instances[0].right_lod.w * 0.5);
            float product23 = max(blended3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition4 = product23 != 0.0;
            float power2 = pow(abs(product23), g_windAnimationParams.global.w);
            float sum73 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum74 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum75 = abs(sum73) * abs(sum73) * (3.0 - abs(sum73) * 2.0) - 0.5;
            float sum76 = abs(sum74) * abs(sum74) * (3.0 - abs(sum74) * 2.0) - 0.5;
            float sum77 = sum76 * 2.0;
            float2 sum78 = g_windVector.xz
                * ((condition4 ? power2 : product23)
                * (g_windAnimationParams.global.y * (sum77 * sum77 + sum75 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.xz;
            value12 = length(blended3) * normalize(float3(sum78.x, blended3.y, sum78.y));
        }
        sum4 = lerp(sum4, value12, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    float sum79 = (dot(g_viewMat[0].xy, sum3) + sum4.x) * g_instances[0].scale_ndist.y + g_instances[0].pos.x;
    float sum80 = (dot(g_viewMat[1].xy, sum3) + sum4.y) * g_instances[0].scale_ndist.y + g_instances[0].pos.y;
    float sum81 = (dot(g_viewMat[2].xy, sum3) + sum4.z) * g_instances[0].scale_ndist.y + g_instances[0].pos.z;
    float4 value13 = g_tintMapEnabled ? float4(g_instances[0].pos.xyz, input.position1.y / g_tintParams.y)
        : g_instances[0].tint;
    float3 sum82 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);
    float value14;
    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(float3(sum79, sum80, sum81), 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition5 = asmDistantIndexTextureSample.w != 0.0;
        float2 product24 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy;
        value14 = condition5 ? (transformed.z
            + asmDistantIndexTextureSample.z < tex2Dlod(g_asmDepthAtlasSamplerPointSampler,
            float4(product24 * transformed.xy + asmDistantIndexTextureSample.xy, 0.0, 0.0)).x ? 1.0 : 0.0) : 1.0;
    }
    else
    {
        value14 = 1.0;
    }
    output.sv_position0 = mul(float4(float3(sum79, sum80, sum81), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(value13.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1 = float4(sum2.yzx, value14);
    output.color1 = float2(value13.w, 0.0);
    output.texcoord2 = float4(sum79, sum80, sum81, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum82.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum2.zxy * sum82 - sum82.zxy * sum2 : 0.0;
    output.texcoord5 = 0.0;
    output.texcoord7 = g_instances[0].up_opacity.xyz;
    return output;
}

PS_OUTPUT fxo_entry12(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float3 value = exp2(log2(tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy).xyz) * g_gammaCorrection.x
        * g_gammaCorrection.y);
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float product = specularMapSample.x * input.texcoord2.w;
    float2 product1 = specularMapSample.yw * g_materialUsage.xw;
    float3 power = pow(lerp(value, value * input.color0.xyz * 2.0,
        lerp(product * product * product1.y, specularMapSample.w * g_materialUsage.w, input.color1.x)
        * input.color1.y), g_gammaCorrection.x);
    float sum = max(power.x, max(power.z, power.y)) + 0.00001;
    float3 ratio = power / sum;
    float3 product2 = min(sum * 1.5, 1.0) * ratio * product1.y;
    float4 product3 = input.texcoord1.yzzx * input.texcoord1.xyzz;
    float3 product4 = g_sh9[6].xyz * (input.texcoord1.x * input.texcoord1.x - input.texcoord1.y * input.texcoord1.y);
    float sum1 = product4.x + dot(g_sh9[3], product3);
    float sum2 = product4.y + dot(g_sh9[4], product3);
    float sum3 = product4.z + dot(g_sh9[5], product3);
    float dotProduct = dot(g_sh9[0].wyz, input.texcoord1.xyz);
    float dotProduct1 = dot(g_sh9[1].wyz, input.texcoord1.xyz);
    float dotProduct2 = dot(g_sh9[2].wyz, input.texcoord1.xyz);
    float sum4 = sum1 + (dotProduct + g_sh9[0].x);
    float sum5 = sum2 + (dotProduct1 + g_sh9[1].x);
    float sum6 = sum3 + (dotProduct2 + g_sh9[2].x);
    float value1 = max(sum1 + (g_sh9[0].x - dotProduct), 0.0001);
    float value2 = max(sum2 + (g_sh9[1].x - dotProduct1), 0.0001);
    float value3 = max(sum3 + (g_sh9[2].x - dotProduct2), 0.0001);
    float product5 = input.texcoord2.w * input.texcoord2.w;
    float3 direction = normalize(g_cameraPos.xyz - input.texcoord2.xyz);
    float factor = saturate(dot(direction, g_sunLight.m_dir));
    float product6 = factor * factor;
    float factor1 = saturate(tex2Dlod(g_EnvBRDFLutSampler,
        float4(float2(1.0 - product1.x * product1.x, abs(dot(direction, input.texcoord1.xyz))), 0.0, 0.0)).z);
    float sum7 = power.x * (max(sum4, 0.0001) * input.texcoord2.w * g_sunLight.m_ambientTint.x) * factor1 + product2.x
        * value1 * product5;
    float sum8 = power.y * (max(sum5, 0.0001) * input.texcoord2.w * g_sunLight.m_ambientTint.y) * factor1 + product2.y
        * value2 * product5;
    float sum9 = power.z * (max(sum6, 0.0001) * input.texcoord2.w * g_sunLight.m_ambientTint.z) * factor1 + product2.z
        * value3 * product5;
    float product7 = ratio.x * ratio.x;
    float2 product8 = ratio.yz * (ratio.yz * float2(0.8, 0.6));
    float2 product9 = product1.y * product8;
    float product10 = product7 * 0.3183099;
    float2 product11 = product8 * 0.3183099;
    float dotProduct3 = dot(input.texcoord1.xyz, -g_sunLight.m_dir);
    float factor2 = saturate(-dotProduct3);
    float factor3 = saturate(dotProduct3);
    float product12 = product6 * (product1.y * product7) * factor2 * 0.47746485;
    float product13 = sum * (factor3 * (1.0 - specularMapSample.w * g_materialUsage.w) + product1.y - factor3);
    float3 product14 = power * (factor3 * 0.3183099);
    float3 product15 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float2 product16 = (product14.yz + (product13 + product6 * product9 * factor2 * 0.47746485) * product11)
        * product15.yz * input.texcoord1.w;
    output.sv_target0 = float4((product14.x + (product13 + product12) * product10) * product15.x * input.texcoord1.w
        + sum7, product16.x + sum8, product16.y + sum9, input.color0.w);
    return output;
}

VS_OUTPUT_2 fxo_entry13(VS_INPUT input, uniform bool WriteGBufferVelocity)
{
    VS_OUTPUT_2 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * input.position0.xz;
    float3 sum1 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + input.position0.y * g_instances[0].up_opacity.zxy);
    float3 sum2 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 sum3 = g_cameraDir * input.position1.z + sum1.yzx;
    float4 product1 = ((g_instances[0].right_lod.w - floor(g_instances[0].right_lod.w)) * (input.texcoord0.z - 1.0)
        + 1.0) * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum4 = product1.yw + product1.xz;
    bool condition = g_windQuality >= 3 || 0.0 >= g_windVector.w;
    float3 value22;
    if (!condition)
    {
        float3 value21;
        if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
        {
            float product2 = max(sum3.y - 1.0
                / (WriteGBufferVelocity ? g_prevWindAnimationParams.global.z : g_windAnimationParams.global.z) * 0.25,
                0.0) * (WriteGBufferVelocity ? g_prevWindAnimationParams.global.z : g_windAnimationParams.global.z);
            bool condition1 = product2 != 0.0;
            float sum5 = frac(g_instances[0].pos.x
                + (WriteGBufferVelocity ? g_prevWindAnimationParams.global.x : g_windAnimationParams.global.x) + 0.5)
                * 2.0 - 1.0;
            float sum6 = frac((WriteGBufferVelocity ? g_prevWindAnimationParams.global.x
                : g_windAnimationParams.global.x) * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
            float sum8 = abs(sum6) * abs(sum6) * (3.0 - abs(sum6) * 2.0) - 0.5;
            float sum9 = sum8 * 2.0;
            float value;
            if (WriteGBufferVelocity)
            {
                value = g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z;
            }
            else
            {
                value = g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z;
            }
            float2 sum10 = g_windVector.xz
                * ((condition1 ? pow(abs(product2), WriteGBufferVelocity ? g_prevWindAnimationParams.global.w
                : g_windAnimationParams.global.w) : product2)
                * ((WriteGBufferVelocity ? g_prevWindAnimationParams.global.y : g_windAnimationParams.global.y)
                * (sum9 * sum9 + sum7 * 2.0) + value)) + sum3.xz;
            value21 = float3(sum10.x, sum3.y, sum10.y);
        }
        else if (g_windQuality == 0)
        {
            float sum11 = frac(sum3.y + sum3.x
                + (WriteGBufferVelocity ? g_prevWindAnimationParams.leaf1Ripple.x
                : g_windAnimationParams.leaf1Ripple.x) + 0.5) * 2.0 - 1.0;
            float sum13 = frac(input.texcoord2.y) * 2.0 - 1.0;
            float2 sum12 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
            float3 value1 = frac((sum1 + input.texcoord2.y) * 30.3);
            float sum14 = value1.x + (value1.z + value1.y);
            float sum15 = frac((WriteGBufferVelocity ? g_prevWindAnimationParams.leaf1Tumble.x
                : g_windAnimationParams.leaf1Tumble.x) * 0.75 - sum14 + 0.5) * 2.0 - 1.0;
            float sum16 = frac(sum14
                + (WriteGBufferVelocity ? g_prevWindAnimationParams.leaf1Tumble.x
                : g_windAnimationParams.leaf1Tumble.x) + 0.5) * 2.0 - 1.0;
            float sum17 = abs(sum15) * abs(sum15) * (3.0 - abs(sum15) * 2.0) - 0.5;
            float sum18 = abs(sum16) * abs(sum16) * (3.0 - abs(sum16) * 2.0) - 0.5;
            float sum19 = sum17 * 2.0;
            float sum20 = sum18 * 2.0;
            float3 sum21 = dot((abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5).xx,
                (WriteGBufferVelocity ? g_prevWindAnimationParams.leaf1Ripple.y
                : g_windAnimationParams.leaf1Ripple.y).xx) * sum2 * input.texcoord2.x + sum3.zxy - sum1;
            float product3 = (sum19 * sum19 + sum20)
                * (input.texcoord2.x * (WriteGBufferVelocity ? g_prevWindAnimationParams.leaf1Tumble.z
                : g_windAnimationParams.leaf1Tumble.z));
            float value2 = sin(product3);
            float value3 = cos(product3);
            float sum22 = 1.0 - value3;
            float product4 = sum12.x * sum22;
            float product5 = sum13 * sum22;
            float2 product6 = sum12 * value2;
            float product7 = sum13 * value2;
            float product9 = product4 * sum13;
            float sum24 = product9 + product6.y;
            float2 product8 = product4 * sum12;
            float sum23 = product8.y + product7;
            float sum25 = product8.x + value3;
            float sum26 = product5 * sum13 + value3;
            float product10 = product5 * sum12.y;
            float sum27 = product10 - product6.x;
            float sum28 = product9 - product6.y;
            float sum29 = product8.y - product7;
            float sum30 = product10 + product6.x;
            float blended = lerp(value3, 1.0, sum12.y * sum12.y);
            float2 product11 = sum12 * g_windVector.zy;
            float2 product12 = sum12 * g_windVector.yx;
            float value4 = min(max(dot(g_windVector.xyz, float3(sum12.x, sum13, sum12.y)), -1.0), 1.0);
            float3 direction = normalize(float3(sum13 * g_windVector.z - product11.y, product12.x - sum13
                * g_windVector.x, value4 + (product12.y - product11.x)));
            float value5 = sqrt(1.0 - abs(value4));
            float sum31 = ((0.074261 - abs(value4) * 0.0187293) * abs(value4) - 0.2121144) * abs(value4) + 1.5707288;
            float sum32 = 3.1415927 - value5 * sum31 * 2.0;
            float product13 = ((sum31 * value5 + (value4 < -value4 ? sum32 : 0.0))
                * (WriteGBufferVelocity ? g_prevWindAnimationParams.leaf1Tumble.w
                : g_windAnimationParams.leaf1Tumble.w) + (sum19 - sum20 * sum20)
                * (WriteGBufferVelocity ? g_prevWindAnimationParams.leaf1Tumble.y
                : g_windAnimationParams.leaf1Tumble.y)) * input.texcoord2.x;
            float value6 = cos(product13);
            float2 product14 = direction.xz * (1.0 - value6);
            float3 product15 = direction * sin(product13);
            float2 product16 = product14.x * direction.yz;
            float2 sum33 = product16 + product15.zy;
            float2 sum34 = product14 * direction.xz + value6;
            float product17 = product14.y * direction.y;
            float sum35 = product17 - product15.x;
            float2 sum36 = product16 - product15.zy;
            float sum37 = product17 + product15.x;
            float blended1 = lerp(value6, 1.0, direction.y * direction.y);
            float dotProduct = dot(float3(sum25, sum28, sum23), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct1 = dot(float3(sum25, sum23, sum28), float3(sum36.y, sum37, sum34.y));
            float dotProduct2 = dot(float3(sum25, sum28, sum23), float3(sum33.x, sum35, blended1));
            float dotProduct3 = dot(float3(sum24, sum26, sum27), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct4 = dot(float3(sum24, sum27, sum26), float3(sum36.y, sum37, sum34.y));
            float dotProduct5 = dot(float3(sum24, sum26, sum27), float3(sum33.x, sum35, blended1));
            float dotProduct6 = dot(float3(sum29, sum30, blended), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct7 = dot(float3(sum29, blended, sum30), float3(sum36.y, sum37, sum34.y));
            float dotProduct8 = dot(float3(sum29, sum30, blended), float3(sum33.x, sum35, blended1));
            float3 sum38 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum21.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum21.yzx),
                dot(float3(dotProduct6, dotProduct7, dotProduct8), sum21.yzx))) * length(sum21.yzx) + sum1.yzx;
            float sum39 = g_instances[0].pos.y + g_instances[0].pos.x
                + (WriteGBufferVelocity ? g_prevWindAnimationParams.branch.x : g_windAnimationParams.branch.x);
            float sum40 = sum39 + input.texcoord1.y;
            float sum41 = frac(sum40 + 0.5) * 2.0 - 1.0;
            float sum46 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
            float sum51 = sum46 * 2.0;
            float sum56 = frac(sum39 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum57 = abs(sum56) * abs(sum56) * (3.0 - abs(sum56) * 2.0) - 0.5;
            float sum58 = frac(g_instances[0].pos.x
                + (WriteGBufferVelocity ? g_prevWindAnimationParams.global.x : g_windAnimationParams.global.x) + 0.5)
                * 2.0 - 1.0;
            float sum59 = frac((WriteGBufferVelocity ? g_prevWindAnimationParams.global.x
                : g_windAnimationParams.global.x) * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum60 = abs(sum58) * abs(sum58) * (3.0 - abs(sum58) * 2.0) - 0.5;
            float sum61 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
            float sum62 = sum60 * 2.0;
            float sum63 = sum61 * 2.0;
            float sum52, product18, value7, value12, value8, sum53;
            if (WriteGBufferVelocity)
            {
                value12 = g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z;
            }
            else
            {
                value12 = g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z;
                float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum43 = frac(sum40 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum47 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum48 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
                sum52 = sum47 * 2.0;
                sum53 = sum48 * 2.0;
                product18 = sum53 * sum52;
                bool condition2 = product18 < 0.0;
                value7 = condition2 ? -1.0 : 1.0;
                value8 = condition2 ? -product18 : product18;
            }
            float value11;
            if (WriteGBufferVelocity)
            {
                float sum44 = frac(sum39 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum45 = frac(sum40 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum49 = abs(sum44) * abs(sum44) * (3.0 - abs(sum44) * 2.0) - 0.5;
                float sum50 = abs(sum45) * abs(sum45) * (3.0 - abs(sum45) * 2.0) - 0.5;
                float sum54 = sum49 * 2.0;
                float sum55 = sum50 * 2.0;
                float product19 = sum55 * sum54;
                bool condition3 = product19 < 0.0;
                float value9 = condition3 ? -1.0 : 1.0;
                float value10 = condition3 ? -product19 : product19;
                value11 = lerp(value10 * (value9 - sum54 * sum55) + product19, value9, value10)
                    * g_prevWindAnimationParams.branchTwitch.x;
            }
            else
            {
                value11 = lerp(value8 * (value7 - sum52 * sum53) + product18, value7, value8)
                    * g_windAnimationParams.branchTwitch.x;
            }
            float value13 = g_windBranchOscComplex ? value11 * (1.0 - g_windVector.w)
                + (1.0 - (WriteGBufferVelocity ? g_prevWindAnimationParams.branchTwitch.x
                : g_windAnimationParams.branchTwitch.x)) * sum51 : sum57 * 2.0 * sum51 + sum51;
            float2 sum64 = value13 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * (WriteGBufferVelocity ? g_prevWindAnimationParams.branch.y : g_windAnimationParams.branch.y)
                + sum38.xz;
            float3 blended2 = lerp(float3(sum64.x, value13
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x)
                * (WriteGBufferVelocity ? g_prevWindAnimationParams.branch.y : g_windAnimationParams.branch.y)
                + sum38.y, sum64.y), sum3, g_instances[0].right_lod.w * 0.5);
            float product20 = max(blended2.y - 1.0
                / (WriteGBufferVelocity ? g_prevWindAnimationParams.global.z : g_windAnimationParams.global.z) * 0.25,
                0.0) * (WriteGBufferVelocity ? g_prevWindAnimationParams.global.z : g_windAnimationParams.global.z);
            float2 sum65 = g_windVector.xz
                * ((product20 != 0.0 ? pow(abs(product20), WriteGBufferVelocity ? g_prevWindAnimationParams.global.w
                : g_windAnimationParams.global.w) : product20)
                * ((WriteGBufferVelocity ? g_prevWindAnimationParams.global.y : g_windAnimationParams.global.y)
                * (sum63 * sum63 + sum62) + value12)) + blended2.xz;
            if (!WriteGBufferVelocity)
            {
                sum2 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum2.yzx),
                    dot(float3(dotProduct, dotProduct1, dotProduct2), sum2.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum2.yzx));
            }
            value21 = length(blended2) * normalize(float3(sum65.x, blended2.y, sum65.y));
        }
        else
        {
            float sum66 = g_instances[0].pos.y + g_instances[0].pos.x
                + (WriteGBufferVelocity ? g_prevWindAnimationParams.branch.x : g_windAnimationParams.branch.x);
            float sum67 = sum66 + input.texcoord1.y;
            float sum68 = frac(sum67 + 0.5) * 2.0 - 1.0;
            float sum73 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
            float sum78 = sum73 * 2.0;
            float sum83 = frac(sum66 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum84 = abs(sum83) * abs(sum83) * (3.0 - abs(sum83) * 2.0) - 0.5;
            float sum85 = frac(g_instances[0].pos.x
                + (WriteGBufferVelocity ? g_prevWindAnimationParams.global.x : g_windAnimationParams.global.x) + 0.5)
                * 2.0 - 1.0;
            float sum86 = frac((WriteGBufferVelocity ? g_prevWindAnimationParams.global.x
                : g_windAnimationParams.global.x) * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum87 = abs(sum85) * abs(sum85) * (3.0 - abs(sum85) * 2.0) - 0.5;
            float sum88 = abs(sum86) * abs(sum86) * (3.0 - abs(sum86) * 2.0) - 0.5;
            float sum89 = sum87 * 2.0;
            float sum90 = sum88 * 2.0;
            float sum79, product21, value14, value19, value15, sum80;
            if (WriteGBufferVelocity)
            {
                value19 = g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z;
            }
            else
            {
                value19 = g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z;
                float sum69 = frac(sum66 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum70 = frac(sum67 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum74 = abs(sum69) * abs(sum69) * (3.0 - abs(sum69) * 2.0) - 0.5;
                float sum75 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                sum79 = sum74 * 2.0;
                sum80 = sum75 * 2.0;
                product21 = sum80 * sum79;
                bool condition4 = product21 < 0.0;
                value14 = condition4 ? -1.0 : 1.0;
                value15 = condition4 ? -product21 : product21;
            }
            float value18;
            if (WriteGBufferVelocity)
            {
                float sum71 = frac(sum66 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum72 = frac(sum67 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum76 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum77 = abs(sum72) * abs(sum72) * (3.0 - abs(sum72) * 2.0) - 0.5;
                float sum81 = sum76 * 2.0;
                float sum82 = sum77 * 2.0;
                float product22 = sum82 * sum81;
                bool condition5 = product22 < 0.0;
                float value16 = condition5 ? -1.0 : 1.0;
                float value17 = condition5 ? -product22 : product22;
                value18 = lerp(value17 * (value16 - sum81 * sum82) + product22, value16, value17)
                    * g_prevWindAnimationParams.branchTwitch.x;
            }
            else
            {
                value18 = lerp(value15 * (value14 - sum79 * sum80) + product21, value14, value15)
                    * g_windAnimationParams.branchTwitch.x;
            }
            float value20 = g_windBranchOscComplex ? value18 * (1.0 - g_windVector.w)
                + (1.0 - (WriteGBufferVelocity ? g_prevWindAnimationParams.branchTwitch.x
                : g_windAnimationParams.branchTwitch.x)) * sum78 : sum84 * 2.0 * sum78 + sum78;
            float2 sum91 = value20 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * (WriteGBufferVelocity ? g_prevWindAnimationParams.branch.y : g_windAnimationParams.branch.y)
                + sum3.xz;
            float3 blended3 = lerp(float3(sum91.x, value20
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x)
                * (WriteGBufferVelocity ? g_prevWindAnimationParams.branch.y : g_windAnimationParams.branch.y)
                + sum3.y, sum91.y), sum3, g_instances[0].right_lod.w * 0.5);
            float product23 = max(blended3.y - 1.0
                / (WriteGBufferVelocity ? g_prevWindAnimationParams.global.z : g_windAnimationParams.global.z) * 0.25,
                0.0) * (WriteGBufferVelocity ? g_prevWindAnimationParams.global.z : g_windAnimationParams.global.z);
            float2 sum92 = g_windVector.xz
                * ((product23 != 0.0 ? pow(abs(product23), WriteGBufferVelocity ? g_prevWindAnimationParams.global.w
                : g_windAnimationParams.global.w) : product23)
                * ((WriteGBufferVelocity ? g_prevWindAnimationParams.global.y : g_windAnimationParams.global.y)
                * (sum90 * sum90 + sum89) + value19)) + blended3.xz;
            value21 = length(blended3) * normalize(float3(sum92.x, blended3.y, sum92.y));
        }
        value22 = lerp(sum3, value21, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    else
    {
        value22 = sum3;
    }
    float dotProduct9 = dot(g_viewMat[0].xy, sum4);
    float dotProduct10 = dot(g_viewMat[1].xy, sum4);
    float dotProduct11 = dot(g_viewMat[2].xy, sum4);
    float sum93 = (value22.x + dotProduct9) * g_instances[0].scale_ndist.y + g_instances[0].pos.x;
    float sum94 = (value22.y + dotProduct10) * g_instances[0].scale_ndist.y + g_instances[0].pos.y;
    float sum95 = (value22.z + dotProduct11) * g_instances[0].scale_ndist.y + g_instances[0].pos.z;
    float4 value36 = g_tintMapEnabled ? float4(g_instances[0].pos.xyz, input.position1.y / g_tintParams.y)
        : g_instances[0].tint;
    float3 sum170 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);
    output.color0 = float4(value36.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1.w = 1.0;
    output.color1 = float2(value36.w, 0.0);
    output.texcoord2.w = input.normal0.w;
    output.texcoord3 = g_normalMapEnabled ? sum170.yzx : 0.0;
    if (WriteGBufferVelocity)
    {
        output.texcoord5 = mul(float4(float3(sum93, sum94, sum95), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }
    output.texcoord7 = g_instances[0].up_opacity.xyz;
    if (WriteGBufferVelocity)
    {
        if (!condition)
        {
            float3 value35;
            if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
            {
                float product24 = max(sum3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition6 = product24 != 0.0;
                float power = pow(abs(product24), g_windAnimationParams.global.w);
                float sum96 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum97 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum98 = abs(sum96) * abs(sum96) * (3.0 - abs(sum96) * 2.0) - 0.5;
                float sum99 = abs(sum97) * abs(sum97) * (3.0 - abs(sum97) * 2.0) - 0.5;
                float sum100 = sum99 * 2.0;
                float2 sum101 = g_windVector.xz
                    * ((condition6 ? power : product24)
                    * (g_windAnimationParams.global.y * (sum100 * sum100 + sum98 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum3.xz;
                value35 = float3(sum101.x, sum3.y, sum101.y);
            }
            else if (g_windQuality == 0)
            {
                float sum102 = frac(sum3.y + sum3.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum104 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum103 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value23 = frac((sum1 + input.texcoord2.y) * 30.3);
                float sum105 = value23.x + (value23.z + value23.y);
                float sum106 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum105 + 0.5) * 2.0 - 1.0;
                float sum107 = frac(sum105 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum108 = abs(sum106) * abs(sum106) * (3.0 - abs(sum106) * 2.0) - 0.5;
                float sum109 = abs(sum107) * abs(sum107) * (3.0 - abs(sum107) * 2.0) - 0.5;
                float sum110 = sum108 * 2.0;
                float sum111 = sum109 * 2.0;
                float3 sum112 = dot((abs(sum102) * abs(sum102) * (3.0 - abs(sum102) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * sum2 * input.texcoord2.x + sum3.zxy - sum1;
                float product25 = (sum110 * sum110 + sum111)
                    * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value24 = sin(product25);
                float value25 = cos(product25);
                float sum113 = 1.0 - value25;
                float product26 = sum103.x * sum113;
                float product27 = sum104 * sum113;
                float2 product28 = sum103 * value24;
                float product29 = sum104 * value24;
                float product31 = product26 * sum104;
                float sum115 = product31 + product28.y;
                float2 product30 = product26 * sum103;
                float sum114 = product30.y + product29;
                float sum116 = product30.x + value25;
                float sum117 = product27 * sum104 + value25;
                float product32 = product27 * sum103.y;
                float sum118 = product32 - product28.x;
                float sum119 = product31 - product28.y;
                float sum120 = product30.y - product29;
                float sum121 = product32 + product28.x;
                float blended4 = lerp(value25, 1.0, sum103.y * sum103.y);
                float2 product33 = sum103 * g_windVector.zy;
                float2 product34 = sum103 * g_windVector.yx;
                float value26 = min(max(dot(g_windVector.xyz, float3(sum103.x, sum104, sum103.y)), -1.0), 1.0);
                float3 direction1 = normalize(float3(sum104 * g_windVector.z - product33.y, product34.x - sum104
                    * g_windVector.x, value26 + (product34.y - product33.x)));
                float value27 = sqrt(1.0 - abs(value26));
                float sum122 = ((0.074261 - abs(value26) * 0.0187293) * abs(value26) - 0.2121144) * abs(value26)
                    + 1.5707288;
                float sum123 = 3.1415927 - value27 * sum122 * 2.0;
                float product35 = ((sum122 * value27 + (value26 < -value26 ? sum123 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum110 - sum111 * sum111)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value28 = cos(product35);
                float2 product36 = direction1.xz * (1.0 - value28);
                float3 product37 = direction1 * sin(product35);
                float2 product38 = product36.x * direction1.yz;
                float2 sum124 = product38 + product37.zy;
                float2 sum125 = product36 * direction1.xz + value28;
                float product39 = product36.y * direction1.y;
                float sum126 = product39 - product37.x;
                float2 sum127 = product38 - product37.zy;
                float sum128 = product39 + product37.x;
                float blended5 = lerp(value28, 1.0, direction1.y * direction1.y);
                float dotProduct12 = dot(float3(sum116, sum119, sum114), float3(sum125.x, sum124.y, sum127.x));
                float dotProduct13 = dot(float3(sum116, sum114, sum119), float3(sum127.y, sum128, sum125.y));
                float dotProduct14 = dot(float3(sum116, sum119, sum114), float3(sum124.x, sum126, blended5));
                float dotProduct15 = dot(float3(sum115, sum117, sum118), float3(sum125.x, sum124.y, sum127.x));
                float dotProduct16 = dot(float3(sum115, sum118, sum117), float3(sum127.y, sum128, sum125.y));
                float dotProduct17 = dot(float3(sum115, sum117, sum118), float3(sum124.x, sum126, blended5));
                float dotProduct18 = dot(float3(sum120, sum121, blended4), float3(sum125.x, sum124.y, sum127.x));
                float dotProduct19 = dot(float3(sum120, blended4, sum121), float3(sum127.y, sum128, sum125.y));
                float dotProduct20 = dot(float3(sum120, sum121, blended4), float3(sum124.x, sum126, blended5));
                float3 sum129 = normalize(float3(dot(float3(dotProduct12, dotProduct13, dotProduct14), sum112.yzx),
                    dot(float3(dotProduct15, dotProduct16, dotProduct17), sum112.yzx),
                    dot(float3(dotProduct18, dotProduct19, dotProduct20), sum112.yzx))) * length(sum112.yzx) + sum1.yzx;
                float sum130 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum131 = sum130 + input.texcoord1.y;
                float sum132 = frac(sum131 + 0.5) * 2.0 - 1.0;
                float sum133 = frac(sum130 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum134 = frac(sum131 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum135 = abs(sum132) * abs(sum132) * (3.0 - abs(sum132) * 2.0) - 0.5;
                float sum136 = abs(sum133) * abs(sum133) * (3.0 - abs(sum133) * 2.0) - 0.5;
                float sum137 = abs(sum134) * abs(sum134) * (3.0 - abs(sum134) * 2.0) - 0.5;
                float sum138 = sum135 * 2.0;
                float sum139 = sum136 * 2.0;
                float sum140 = sum137 * 2.0;
                float product40 = sum140 * sum139;
                bool condition7 = product40 < 0.0;
                float value29 = condition7 ? -1.0 : 1.0;
                float value30 = condition7 ? -product40 : product40;
                float product41 = lerp(value30 * (value29 - sum139 * sum140) + product40, value29, value30)
                    * g_windAnimationParams.branchTwitch.x;
                float sum141 = frac(sum130 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum142 = abs(sum141) * abs(sum141) * (3.0 - abs(sum141) * 2.0) - 0.5;
                float value31 = g_windBranchOscComplex ? product41 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum138 : sum142 * 2.0 * sum138 + sum138;
                float2 sum143 = value31 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                    * input.texcoord1.x) * g_windAnimationParams.branch.y + sum129.xz;
                float3 blended6 = lerp(float3(sum143.x, value31
                    * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum129.y, sum143.y), sum3, g_instances[0].right_lod.w * 0.5);
                float product42 = max(blended6.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition8 = product42 != 0.0;
                float power1 = pow(abs(product42), g_windAnimationParams.global.w);
                float sum144 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum145 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum146 = abs(sum144) * abs(sum144) * (3.0 - abs(sum144) * 2.0) - 0.5;
                float sum147 = abs(sum145) * abs(sum145) * (3.0 - abs(sum145) * 2.0) - 0.5;
                float sum148 = sum147 * 2.0;
                float2 sum149 = g_windVector.xz
                    * ((condition8 ? power1 : product42)
                    * (g_windAnimationParams.global.y * (sum148 * sum148 + sum146 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended6.xz;
                sum2 = float3(dot(float3(dotProduct18, dotProduct19, dotProduct20), sum2.yzx),
                    dot(float3(dotProduct12, dotProduct13, dotProduct14), sum2.yzx),
                    dot(float3(dotProduct15, dotProduct16, dotProduct17), sum2.yzx));
                value35 = length(blended6) * normalize(float3(sum149.x, blended6.y, sum149.y));
            }
            else
            {
                float sum150 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum151 = sum150 + input.texcoord1.y;
                float sum152 = frac(sum151 + 0.5) * 2.0 - 1.0;
                float sum153 = frac(sum150 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum154 = frac(sum151 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum155 = abs(sum152) * abs(sum152) * (3.0 - abs(sum152) * 2.0) - 0.5;
                float sum156 = abs(sum153) * abs(sum153) * (3.0 - abs(sum153) * 2.0) - 0.5;
                float sum157 = abs(sum154) * abs(sum154) * (3.0 - abs(sum154) * 2.0) - 0.5;
                float sum158 = sum155 * 2.0;
                float sum159 = sum156 * 2.0;
                float sum160 = sum157 * 2.0;
                float product43 = sum160 * sum159;
                bool condition9 = product43 < 0.0;
                float value32 = condition9 ? -1.0 : 1.0;
                float value33 = condition9 ? -product43 : product43;
                float product44 = lerp(value33 * (value32 - sum159 * sum160) + product43, value32, value33)
                    * g_windAnimationParams.branchTwitch.x;
                float sum161 = frac(sum150 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum162 = abs(sum161) * abs(sum161) * (3.0 - abs(sum161) * 2.0) - 0.5;
                float value34 = g_windBranchOscComplex ? product44 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum158 : sum162 * 2.0 * sum158 + sum158;
                float2 sum163 = value34 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                    * input.texcoord1.x) * g_windAnimationParams.branch.y + sum3.xz;
                float3 blended7 = lerp(float3(sum163.x, value34
                    * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum3.y, sum163.y), sum3, g_instances[0].right_lod.w * 0.5);
                float product45 = max(blended7.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition10 = product45 != 0.0;
                float power2 = pow(abs(product45), g_windAnimationParams.global.w);
                float sum164 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum165 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum166 = abs(sum164) * abs(sum164) * (3.0 - abs(sum164) * 2.0) - 0.5;
                float sum167 = abs(sum165) * abs(sum165) * (3.0 - abs(sum165) * 2.0) - 0.5;
                float sum168 = sum167 * 2.0;
                float2 sum169 = g_windVector.xz
                    * ((condition10 ? power2 : product45)
                    * (g_windAnimationParams.global.y * (sum168 * sum168 + sum166 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended7.xz;
                value35 = length(blended7) * normalize(float3(sum169.x, blended7.y, sum169.y));
            }
            sum3 = lerp(sum3, value35, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
        }
        sum93 = (dotProduct9 + sum3.x) * g_instances[0].scale_ndist.y + g_instances[0].pos.x;
        sum94 = (dotProduct10 + sum3.y) * g_instances[0].scale_ndist.y + g_instances[0].pos.y;
        sum95 = (dotProduct11 + sum3.z) * g_instances[0].scale_ndist.y + g_instances[0].pos.z;
    }
    output.sv_position0 = mul(float4(float3(sum93, sum94, sum95), 1.0), g_jitteredViewProjMat);
    output.texcoord1.xyz = sum2.yzx;
    output.texcoord2.xyz = float3(sum93, sum94, sum95);
    output.texcoord4 = g_normalMapEnabled ? sum2.zxy * sum170 - sum170.zxy * sum2 : 0.0;
    return output;
}

PS_OUTPUT_1 fxo_entry14(VS_OUTPUT_2 input, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);
    float value;
    float2 sum;
    if (g_normalMapEnabled)
    {
        sum = tex2D(normalSamplerLeavesSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
        value = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        sum = 0.0;
        value = 0.0;
    }
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float3 product = specularMapSample.yzw * g_materialUsage.xxw;
    float sum1 = 1.0 - input.texcoord0.z;
    float4 noiseMapSample = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
    float value1;
    if (sum1 < 0.9375)
    {
        value1 = floor(sum1 + noiseMapSample.y);
    }
    else
    {
        value1 = 1.0;
    }
    if (diffuseMapSample.w * value1 - g_alphaThreshold < 0.0)
    {
        discard;
    }
    float product1 = specularMapSample.x * input.texcoord2.w;
    output.sv_target0 = float4(product.yxz, 0.011764707);
    output.sv_target1 = float4((g_normalMapEnabled ? value * input.texcoord1.xyz
        + (sum.y * input.texcoord3 + sum.x * input.texcoord4) : input.texcoord1.xyz) * 0.5 + 0.5, 1.0
        - input.texcoord2.w * specularMapSample.x);
    output.sv_target2 = float4(lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * input.color0.xyz * 2.0,
        lerp(product1 * product1 * product.z, specularMapSample.w * g_materialUsage.w, input.color1.x)
        * input.color1.y), g_materialUsage.w * g_materialUsage.y);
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
    return output;
}

VS_OUTPUT_2 fxo_entry15(VS_INPUT_2 input)
{
    VS_OUTPUT_2 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float2 product = input.texcoord6.x / input.texcoord6.y * input.position0.xz;
    float3 sum1 = product.y * sum + (product.x * input.texcoord4.zxy + input.position0.y * input.texcoord5.zxy);
    float3 sum2 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float4 product1 = ((input.texcoord4.w - floor(input.texcoord4.w)) * (input.texcoord0.z - 1.0) + 1.0)
        * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum3 = product1.yw + product1.xz;
    float3 sum4 = g_cameraDir * input.position1.z + sum1.yzx;
    if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
    {
        float3 value12;
        if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
        {
            float product2 = max(sum4.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition = product2 != 0.0;
            float power = pow(abs(product2), g_windAnimationParams.global.w);
            float sum5 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum6 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
            float sum8 = abs(sum6) * abs(sum6) * (3.0 - abs(sum6) * 2.0) - 0.5;
            float sum9 = sum8 * 2.0;
            float2 sum10 = g_windVector.xz
                * ((condition ? power : product2)
                * (g_windAnimationParams.global.y * (sum9 * sum9 + sum7 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum4.xz;
            value12 = float3(sum10.x, sum4.y, sum10.y);
        }
        else if (g_windQuality == 0)
        {
            float sum11 = frac(sum4.y + sum4.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
            float sum13 = frac(input.texcoord2.y) * 2.0 - 1.0;
            float2 sum12 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
            float3 value = frac((sum1 + input.texcoord2.y) * 30.3);
            float sum14 = value.x + (value.z + value.y);
            float sum15 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum14 + 0.5) * 2.0 - 1.0;
            float sum16 = frac(sum14 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
            float sum17 = abs(sum15) * abs(sum15) * (3.0 - abs(sum15) * 2.0) - 0.5;
            float sum18 = abs(sum16) * abs(sum16) * (3.0 - abs(sum16) * 2.0) - 0.5;
            float sum19 = sum17 * 2.0;
            float sum20 = sum18 * 2.0;
            float3 sum21 = dot((abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5).xx,
                g_windAnimationParams.leaf1Ripple.y.xx) * sum2 * input.texcoord2.x + sum4.zxy - sum1;
            float product3 = (sum19 * sum19 + sum20) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
            float value1 = sin(product3);
            float value2 = cos(product3);
            float sum22 = 1.0 - value2;
            float product4 = sum12.x * sum22;
            float product5 = sum13 * sum22;
            float2 product6 = sum12 * value1;
            float product7 = sum13 * value1;
            float product9 = product4 * sum13;
            float sum24 = product9 + product6.y;
            float2 product8 = product4 * sum12;
            float sum23 = product8.y + product7;
            float sum25 = product8.x + value2;
            float sum26 = product5 * sum13 + value2;
            float product10 = product5 * sum12.y;
            float sum27 = product10 - product6.x;
            float sum28 = product9 - product6.y;
            float sum29 = product8.y - product7;
            float sum30 = product10 + product6.x;
            float blended = lerp(value2, 1.0, sum12.y * sum12.y);
            float2 product11 = sum12 * g_windVector.zy;
            float2 product12 = sum12 * g_windVector.yx;
            float value3 = min(max(dot(g_windVector.xyz, float3(sum12.x, sum13, sum12.y)), -1.0), 1.0);
            float3 direction = normalize(float3(sum13 * g_windVector.z - product11.y, product12.x - sum13
                * g_windVector.x, value3 + (product12.y - product11.x)));
            float value4 = sqrt(1.0 - abs(value3));
            float sum31 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3) + 1.5707288;
            float sum32 = 3.1415927 - value4 * sum31 * 2.0;
            float product13 = ((sum31 * value4 + (value3 < -value3 ? sum32 : 0.0))
                * g_windAnimationParams.leaf1Tumble.w + (sum19 - sum20 * sum20) * g_windAnimationParams.leaf1Tumble.y)
                * input.texcoord2.x;
            float value5 = cos(product13);
            float2 product14 = direction.xz * (1.0 - value5);
            float3 product15 = direction * sin(product13);
            float2 product16 = product14.x * direction.yz;
            float2 sum33 = product16 + product15.zy;
            float2 sum34 = product14 * direction.xz + value5;
            float product17 = product14.y * direction.y;
            float sum35 = product17 - product15.x;
            float2 sum36 = product16 - product15.zy;
            float sum37 = product17 + product15.x;
            float blended1 = lerp(value5, 1.0, direction.y * direction.y);
            float dotProduct = dot(float3(sum25, sum28, sum23), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct1 = dot(float3(sum25, sum23, sum28), float3(sum36.y, sum37, sum34.y));
            float dotProduct2 = dot(float3(sum25, sum28, sum23), float3(sum33.x, sum35, blended1));
            float dotProduct3 = dot(float3(sum24, sum26, sum27), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct4 = dot(float3(sum24, sum27, sum26), float3(sum36.y, sum37, sum34.y));
            float dotProduct5 = dot(float3(sum24, sum26, sum27), float3(sum33.x, sum35, blended1));
            float dotProduct6 = dot(float3(sum29, sum30, blended), float3(sum34.x, sum33.y, sum36.x));
            float dotProduct7 = dot(float3(sum29, blended, sum30), float3(sum36.y, sum37, sum34.y));
            float dotProduct8 = dot(float3(sum29, sum30, blended), float3(sum33.x, sum35, blended1));
            float3 sum38 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum21.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum21.yzx),
                dot(float3(dotProduct6, dotProduct7, dotProduct8), sum21.yzx))) * length(sum21.yzx) + sum1.yzx;
            float sum39 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
            float sum40 = sum39 + input.texcoord1.y;
            float sum41 = frac(sum40 + 0.5) * 2.0 - 1.0;
            float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum43 = frac(sum40 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
            float sum45 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
            float sum46 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
            float sum47 = sum44 * 2.0;
            float sum48 = sum45 * 2.0;
            float sum49 = sum46 * 2.0;
            float product18 = sum49 * sum48;
            bool condition1 = product18 < 0.0;
            float value6 = condition1 ? -1.0 : 1.0;
            float value7 = condition1 ? -product18 : product18;
            float product19 = lerp(value7 * (value6 - sum48 * sum49) + product18, value6, value7)
                * g_windAnimationParams.branchTwitch.x;
            float sum50 = frac(sum39 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum51 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
            float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum47 : sum51 * 2.0 * sum47 + sum47;
            float2 sum52 = value8 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.xz;
            float3 blended2 = lerp(float3(sum52.x, value8 * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum38.y, sum52.y), sum4, input.texcoord4.w * 0.5);
            float product20 = max(blended2.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product20 != 0.0;
            float power1 = pow(abs(product20), g_windAnimationParams.global.w);
            float sum53 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum54 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum55 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
            float sum56 = abs(sum54) * abs(sum54) * (3.0 - abs(sum54) * 2.0) - 0.5;
            float sum57 = sum56 * 2.0;
            float2 sum58 = g_windVector.xz
                * ((condition2 ? power1 : product20)
                * (g_windAnimationParams.global.y * (sum57 * sum57 + sum55 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.xz;
            sum2 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum2.yzx),
                dot(float3(dotProduct, dotProduct1, dotProduct2), sum2.yzx),
                dot(float3(dotProduct3, dotProduct4, dotProduct5), sum2.yzx));
            value12 = length(blended2) * normalize(float3(sum58.x, blended2.y, sum58.y));
        }
        else
        {
            float sum59 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
            float sum60 = sum59 + input.texcoord1.y;
            float sum61 = frac(sum60 + 0.5) * 2.0 - 1.0;
            float sum62 = frac(sum59 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum63 = frac(sum60 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
            float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
            float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
            float sum66 = abs(sum63) * abs(sum63) * (3.0 - abs(sum63) * 2.0) - 0.5;
            float sum67 = sum64 * 2.0;
            float sum68 = sum65 * 2.0;
            float sum69 = sum66 * 2.0;
            float product21 = sum69 * sum68;
            bool condition3 = product21 < 0.0;
            float value9 = condition3 ? -1.0 : 1.0;
            float value10 = condition3 ? -product21 : product21;
            float product22 = lerp(value10 * (value9 - sum68 * sum69) + product21, value9, value10)
                * g_windAnimationParams.branchTwitch.x;
            float sum70 = frac(sum59 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
            float sum71 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
            float value11 = g_windBranchOscComplex ? product22 * (1.0 - g_windVector.w)
                + (1.0 - g_windAnimationParams.branchTwitch.x) * sum67 : sum71 * 2.0 * sum67 + sum67;
            float2 sum72 = value11 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0) * input.texcoord1.x)
                * g_windAnimationParams.branch.y + sum4.xz;
            float3 blended3 = lerp(float3(sum72.x, value11
                * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                + sum4.y, sum72.y), sum4, input.texcoord4.w * 0.5);
            float product23 = max(blended3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition4 = product23 != 0.0;
            float power2 = pow(abs(product23), g_windAnimationParams.global.w);
            float sum73 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum74 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum75 = abs(sum73) * abs(sum73) * (3.0 - abs(sum73) * 2.0) - 0.5;
            float sum76 = abs(sum74) * abs(sum74) * (3.0 - abs(sum74) * 2.0) - 0.5;
            float sum77 = sum76 * 2.0;
            float2 sum78 = g_windVector.xz
                * ((condition4 ? power2 : product23)
                * (g_windAnimationParams.global.y * (sum77 * sum77 + sum75 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.xz;
            value12 = length(blended3) * normalize(float3(sum78.x, blended3.y, sum78.y));
        }
        sum4 = lerp(sum4, value12, input.texcoord5.y * input.texcoord5.y);
    }
    float sum79 = (dot(g_viewMat[0].xy, sum3) + sum4.x) * input.texcoord6.y + input.texcoord3.x;
    float sum80 = (dot(g_viewMat[1].xy, sum3) + sum4.y) * input.texcoord6.y + input.texcoord3.y;
    float sum81 = (dot(g_viewMat[2].xy, sum3) + sum4.z) * input.texcoord6.y + input.texcoord3.z;
    float3 sum82 = input.tangent0.z * sum
        + (input.tangent0.x * input.texcoord4.zxy + input.tangent0.y * input.texcoord5.zxy);
    output.sv_position0 = mul(float4(float3(sum79, sum80, sum81), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_tintMapEnabled ? input.texcoord3.xyz : input.texcoord7.xyz, input.texcoord5.w);
    output.texcoord0 = float3(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0));
    output.texcoord1 = float4(sum2.yzx, 1.0);
    output.color1 = float2(g_tintMapEnabled ? input.position1.y / g_tintParams.y : input.texcoord7.w, 0.0);
    output.texcoord2 = float4(sum79, sum80, sum81, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum82.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum2.zxy * sum82 - sum82.zxy * sum2 : 0.0;
    output.texcoord5 = 0.0;
    output.texcoord7 = input.texcoord5.xyz;
    return output;
}

VS_OUTPUT_3 fxo_entry16(VS_INPUT input)
{
    VS_OUTPUT_3 output;
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * input.position0.xz;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = g_cameraDir * input.position1.z
        + (product.y * sum.yzx + (product.x * g_instances[0].right_lod.xyz + input.position0.y
        * g_instances[0].up_opacity.xyz));
    float4 product1 = ((g_instances[0].right_lod.w - floor(g_instances[0].right_lod.w)) * (input.texcoord0.z - 1.0)
        + 1.0) * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum2 = product1.yw + product1.xz;
    float dotProduct = dot(g_viewMat[0].xy, sum2);
    float dotProduct1 = dot(g_viewMat[1].xy, sum2);
    float dotProduct2 = dot(g_viewMat[2].xy, sum2);
    float3 sum3 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 sum4 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);
    output.sv_position0 = mul(float4(float3((sum1.x + dotProduct) * g_instances[0].scale_ndist.y
        + g_instances[0].pos.x, (sum1.y + dotProduct1) * g_instances[0].scale_ndist.y + g_instances[0].pos.y,
        (sum1.z + dotProduct2) * g_instances[0].scale_ndist.y + g_instances[0].pos.z), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0.xy;
    output.texcoord1 = float4(sum3.yzx, 0.0);
    output.texcoord2 = sum4.yzx;
    output.texcoord3 = sum3.zxy * sum4 - sum3 * sum4.zxy;
    return output;
}

PS_OUTPUT fxo_entry17(VS_OUTPUT_3 input)
{
    PS_OUTPUT output;
    if (tex2D(diffuseSamplerLeavesSampler, input.texcoord0).w - g_alphaThreshold < 0.0)
    {
        discard;
    }
    float3 sum = tex2D(normalSamplerLeavesSampler, input.texcoord0).xyz * 2.0 - 1.0;
    float3 transformed = mul(sum.z * input.texcoord1.xyz + (sum.x * input.texcoord2 + sum.y * input.texcoord3),
        (float3x3)g_viewMat);
    output.sv_target0 = float4((transformed.xy + 1.0) * 0.5, (1.0 - transformed.z) * 0.5, input.texcoord1.w);
    return output;
}

VS_OUTPUT_4 fxo_entry18(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float value1 = sin(product.x);
    float value2 = cos(product.x);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float value3 = max(g_spaceBound.x - sum, 0.0);
    float value4 = max(g_spaceBound.y - sum1, 0.0);
    float value5 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value6 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = dot(float4(value3, value4, value5, value6), float4(value3, value4, value5, value6)) == 0.0
        && g_grassSniperModeBhvr == 2 && g_sniperMode;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value7 = max(vectorLength - g_lodProfile.x, 0.0);
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float sum2 = value7 - g_lodProfile.y;
    float ratio = value7 / g_lodProfile.y;
    float value8 = max(min(max(sum2 - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99), max(0.99 - ratio, 0.0));
    float sum3 = 0.99 - value8 * value8;
    float value9 = frac(input.texcoord3.w);
    float product1 = value9 * 10.0;
    float product2 = (input.texcoord3.w - value9) * 0.0390625;
    float value10 = g_grassCrossFade ? product1 : sum3 * product1;
    float value11 = g_grassCrossFade ? product2 : sum3 * product2;
    float value12 = 0.0 < value11 * blended.y - 0.1 ? 1.0 : 0.0;
    float value13 = condition ? value12 * (blended.y * value11) : value11;
    float2 product3 = (condition ? value12 * (blended.x * value10) : value10) / value13 * input.position0.xz;
    float2 sum4 = input.texcoord4.xy * 2.0 - 1.0;
    float value14 = sqrt(1.0 - min(dot(sum4, sum4), 1.0));
    float3 direction = normalize(float3(0.0 * sum4.y - value1 * value14, value1 * sum4.x - value2 * sum4.y, value2
        * value14 - 0.0 * sum4.x));
    float2 product4 = direction.yz * sum4.yx;
    float sum6 = value14 * direction.z - product4.x;
    float2 product5 = sum4 * direction.yx;
    float sum5 = product5.x - direction.x * value14;
    float sum7 = product5.y - product4.y;
    float3 product6 = g_cameraDir * (input.position1.z + input.texcoord0.w);
    float4 product7 = ((value8 - floor(value8)) * (input.texcoord0.z - 1.0) + 1.0) * input.position1.xyxy
        * g_billboardCameraRotation;
    float2 sum8 = product7.yw + product7.xz;
    float sum9 = (product6.x
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum6, sum4.x, sum7 * sum4.y - value14 * sum5))
        + dot(g_viewMat[0].xy, sum8)) * value13 + sum;
    float sum10 = (product6.y
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum7, value14, sum5 * sum4.x - sum4.y * sum6))
        + dot(g_viewMat[1].xy, sum8)) * value13 + input.texcoord3.y;
    float sum11 = (product6.z
        + dot(float3(product3.x, input.position0.y, product3.y), float3(sum5, sum4.y, sum6 * value14 - sum4.x * sum7))
        + dot(g_viewMat[2].xy, sum8)) * value13 + sum1;
    float4 transformed = mul(float4(float3(sum9, sum10, sum11), 1.0), g_viewProjMat);
    float value15 = g_grassCrossFade ? value8 * value8 : saturate(value8 - 2.0);
    float value16 = 0.0 < (0.0 < g_grassDegenDisplThreshold ? 1.0 : 0.0) + value15 - 0.9375 ? -10000.0 : transformed.z;
    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0025) * transformed.w + value16;
    }
    else
    {
        output.sv_position0.z = value16;
    }
    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = float3(input.texcoord0.xy, value15);
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum9, sum10, sum11), 1.0), g_asmIndexTexMat).xyz;
    }
    output.texcoord1.w = value16;
    return output;
}

PS_OUTPUT fxo_entry19(VS_OUTPUT_4 input, uniform int ShadowAlgo)
{
    PS_OUTPUT output;
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = 0.0;
    }
    if (ShadowAlgo <= 1)
    {
        if (tex2D(depthSampler, input.texcoord0.xy).w - g_alphaThreshold < 0.0)
        {
            discard;
        }
    }
    else
    {
        if (tex2Dlod(depthSampler, float4(input.texcoord0.xy, 0.0, 0.0)).w - g_alphaThreshold < 0.0)
        {
            discard;
        }
        if (ShadowAlgo == 3)
        {
            float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
            float2 sum = g_asmParams.xy * 0.5
                + (floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy
                + asmIndexTextureSample.xy);
            if (asmIndexTextureSample.z + input.texcoord1.z < tex2Dlod(g_asmDemSampler, float4(sum, 0.0, 0.0)).x
                + 0.004 && 0.0 < asmIndexTextureSample.w)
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
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * input.position0.xz;
    float3 sum = g_cameraDir * input.position1.z
        + (product.y * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx)
        + (product.x * g_instances[0].right_lod.xyz + input.position0.y * g_instances[0].up_opacity.xyz));
    float4 product1 = ((g_instances[0].right_lod.w - floor(g_instances[0].right_lod.w)) * (input.texcoord0.z - 1.0)
        + 1.0) * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum1 = product1.yw + product1.xz;
    float dotProduct = dot(g_viewMat[0].xy, sum1);
    float dotProduct1 = dot(g_viewMat[1].xy, sum1);
    float dotProduct2 = dot(g_viewMat[2].xy, sum1);
    output.sv_position0 = mul(float4(float3((sum.x + dotProduct) * g_instances[0].scale_ndist.y + g_instances[0].pos.x,
        (sum.y + dotProduct1) * g_instances[0].scale_ndist.y + g_instances[0].pos.y, (sum.z + dotProduct2)
        * g_instances[0].scale_ndist.y + g_instances[0].pos.z), 1.0), g_viewProjMat);
    output.texcoord0 = float3(input.texcoord0.xy, input.normal0.w);
    return output;
}

PS_OUTPUT fxo_entry21(VS_OUTPUT_5 input)
{
    PS_OUTPUT output;
    if (tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy).w - g_alphaThreshold < 0.0)
    {
        discard;
    }
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    output.sv_target0 = float4(min(specularMapSample.x, input.texcoord0.z), specularMapSample.yzw
        * g_materialUsage.xxw);
    return output;
}

VS_OUTPUT_4 fxo_entry22(VS_INPUT input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float2 product = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * input.position0.xz;
    float3 sum1 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + input.position0.y * g_instances[0].up_opacity.zxy);
    float4 product1 = ((g_instances[0].right_lod.w - floor(g_instances[0].right_lod.w)) * (input.texcoord0.z - 1.0)
        + 1.0) * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum2 = product1.yw + product1.xz;
    float3 sum3 = g_cameraDir * (input.position1.z + input.texcoord0.w) + sum1.yzx;
    output.texcoord0 = float3(input.texcoord0.xy, saturate(g_instances[0].right_lod.w - 2.0));
    if (ShadowAlgo <= 1)
    {
        if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
        {
            float3 value12;
            if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
            {
                float product2 = max(sum3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition = product2 != 0.0;
                float power = pow(abs(product2), g_windAnimationParams.global.w);
                float sum4 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum5 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
                float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
                float sum8 = sum7 * 2.0;
                float2 sum9 = g_windVector.xz
                    * ((condition ? power : product2)
                    * (g_windAnimationParams.global.y * (sum8 * sum8 + sum6 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum3.xz;
                value12 = float3(sum9.x, sum3.y, sum9.y);
            }
            else if (g_windQuality == 0)
            {
                float3 sum10 = input.normal0.z * sum
                    + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y
                    * g_instances[0].up_opacity.zxy);
                float sum11 = frac(sum3.y + sum3.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum13 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum12 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((sum1 + input.texcoord2.y) * 30.3);
                float sum14 = value.x + (value.z + value.y);
                float sum15 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum14 + 0.5) * 2.0 - 1.0;
                float sum16 = frac(sum14 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum17 = abs(sum15) * abs(sum15) * (3.0 - abs(sum15) * 2.0) - 0.5;
                float sum18 = abs(sum16) * abs(sum16) * (3.0 - abs(sum16) * 2.0) - 0.5;
                float sum19 = sum17 * 2.0;
                float sum20 = sum18 * 2.0;
                float3 sum21 = dot((abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * sum10 * input.texcoord2.x + sum3.zxy - sum1;
                float vectorLength = length(sum21.yzx);
                float product3 = (sum19 * sum19 + sum20) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product3);
                float value2 = cos(product3);
                float sum22 = 1.0 - value2;
                float product4 = sum12.x * sum22;
                float product5 = sum13 * sum22;
                float2 product6 = sum12 * value1;
                float product7 = sum13 * value1;
                float product9 = product4 * sum13;
                float sum24 = product9 + product6.y;
                float2 product8 = product4 * sum12;
                float sum23 = product8.y + product7;
                float sum25 = product8.x + value2;
                float sum26 = product5 * sum13 + value2;
                float product10 = product5 * sum12.y;
                float sum27 = product10 - product6.x;
                float sum28 = product9 - product6.y;
                float sum29 = product8.y - product7;
                float sum30 = product10 + product6.x;
                float blended = lerp(value2, 1.0, sum12.y * sum12.y);
                float2 product11 = sum12 * g_windVector.zy;
                float2 product12 = sum12 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum12.x, sum13, sum12.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum13 * g_windVector.z - product11.y, product12.x - sum13
                    * g_windVector.x, value3 + (product12.y - product11.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum31 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum32 = 3.1415927 - value4 * sum31 * 2.0;
                float product13 = ((sum31 * value4 + (value3 < -value3 ? sum32 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum19 - sum20 * sum20)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product13);
                float2 product14 = direction.xz * (1.0 - value5);
                float3 product15 = direction * sin(product13);
                float2 product16 = product14.x * direction.yz;
                float2 sum33 = product16 + product15.zy;
                float2 sum34 = product14 * direction.xz + value5;
                float product17 = product14.y * direction.y;
                float sum35 = product17 - product15.x;
                float2 sum36 = product16 - product15.zy;
                float sum37 = product17 + product15.x;
                float blended1 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum25, sum28, sum23), float3(sum34.x, sum33.y, sum36.x));
                float dotProduct1 = dot(float3(sum25, sum23, sum28), float3(sum36.y, sum37, sum34.y));
                float dotProduct2 = dot(float3(sum25, sum28, sum23), float3(sum33.x, sum35, blended1));
                float dotProduct3 = dot(float3(sum24, sum26, sum27), float3(sum34.x, sum33.y, sum36.x));
                float dotProduct4 = dot(float3(sum24, sum27, sum26), float3(sum36.y, sum37, sum34.y));
                float dotProduct5 = dot(float3(sum24, sum26, sum27), float3(sum33.x, sum35, blended1));
                float dotProduct6 = dot(float3(sum29, sum30, blended), float3(sum34.x, sum33.y, sum36.x));
                float3 sum38 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum21.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum21.yzx),
                    dot(float3(dotProduct6, dot(float3(sum29, blended, sum30), float3(sum36.y, sum37, sum34.y)),
                    dot(float3(sum29, sum30, blended), float3(sum33.x, sum35, blended1))), sum21.yzx))) * vectorLength
                    + sum1.yzx;
                float sum39 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum40 = sum39 + input.texcoord1.y;
                float sum41 = frac(sum40 + 0.5) * 2.0 - 1.0;
                float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum43 = frac(sum40 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum46 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
                float sum47 = sum44 * 2.0;
                float sum48 = sum45 * 2.0;
                float sum49 = sum46 * 2.0;
                float product18 = sum49 * sum48;
                bool condition1 = product18 < 0.0;
                float value6 = condition1 ? -1.0 : 1.0;
                float value7 = condition1 ? -product18 : product18;
                float product19 = lerp(value7 * (value6 - sum48 * sum49) + product18, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum50 = frac(sum39 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum51 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum47 : sum51 * 2.0 * sum47 + sum47;
                float2 sum52 = value8 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                    * input.texcoord1.x) * g_windAnimationParams.branch.y + sum38.xz;
                float3 blended2 = lerp(float3(sum52.x, value8
                    * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum38.y, sum52.y), sum3, g_instances[0].right_lod.w * 0.5);
                float product20 = max(blended2.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition2 = product20 != 0.0;
                float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                float sum53 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum54 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum55 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
                float sum56 = abs(sum54) * abs(sum54) * (3.0 - abs(sum54) * 2.0) - 0.5;
                float sum57 = sum56 * 2.0;
                float2 sum58 = g_windVector.xz
                    * ((condition2 ? power1 : product20)
                    * (g_windAnimationParams.global.y * (sum57 * sum57 + sum55 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.xz;
                value12 = length(blended2) * normalize(float3(sum58.x, blended2.y, sum58.y));
            }
            else
            {
                float sum59 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum60 = sum59 + input.texcoord1.y;
                float sum61 = frac(sum60 + 0.5) * 2.0 - 1.0;
                float sum62 = frac(sum59 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum63 = frac(sum60 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
                float sum66 = abs(sum63) * abs(sum63) * (3.0 - abs(sum63) * 2.0) - 0.5;
                float sum67 = sum64 * 2.0;
                float sum68 = sum65 * 2.0;
                float sum69 = sum66 * 2.0;
                float product21 = sum69 * sum68;
                bool condition3 = product21 < 0.0;
                float value9 = condition3 ? -1.0 : 1.0;
                float value10 = condition3 ? -product21 : product21;
                float product22 = lerp(value10 * (value9 - sum68 * sum69) + product21, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum70 = frac(sum59 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum71 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product22 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum67 : sum71 * 2.0 * sum67 + sum67;
                float2 sum72 = value11 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                    * input.texcoord1.x) * g_windAnimationParams.branch.y + sum3.xz;
                float3 blended3 = lerp(float3(sum72.x, value11
                    * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum3.y, sum72.y), sum3, g_instances[0].right_lod.w * 0.5);
                float product23 = max(blended3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition4 = product23 != 0.0;
                float power2 = pow(abs(product23), g_windAnimationParams.global.w);
                float sum73 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum74 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum75 = abs(sum73) * abs(sum73) * (3.0 - abs(sum73) * 2.0) - 0.5;
                float sum76 = abs(sum74) * abs(sum74) * (3.0 - abs(sum74) * 2.0) - 0.5;
                float sum77 = sum76 * 2.0;
                float2 sum78 = g_windVector.xz
                    * ((condition4 ? power2 : product23)
                    * (g_windAnimationParams.global.y * (sum77 * sum77 + sum75 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.xz;
                value12 = length(blended3) * normalize(float3(sum78.x, blended3.y, sum78.y));
            }
            sum3 = lerp(sum3, value12, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
        }
    }
    float sum79 = (dot(g_viewMat[0].xy, sum2) + sum3.x) * g_instances[0].scale_ndist.y + g_instances[0].pos.x;
    float sum80 = (dot(g_viewMat[1].xy, sum2) + sum3.y) * g_instances[0].scale_ndist.y + g_instances[0].pos.y;
    float sum81 = (dot(g_viewMat[2].xy, sum2) + sum3.z) * g_instances[0].scale_ndist.y + g_instances[0].pos.z;
    float4 transformed = mul(float4(float3(sum79, sum80, sum81), 1.0), g_viewProjMat);
    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0025) * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }
    output.sv_position0.xyw = transformed.xyw;
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum79, sum80, sum81), 1.0), g_asmIndexTexMat).xyz;
    }
    output.texcoord1.w = transformed.z;
    return output;
}

VS_OUTPUT_4 fxo_entry23(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float2 product = input.texcoord6.x / input.texcoord6.y * input.position0.xz;
    float3 sum1 = product.y * sum + (product.x * input.texcoord4.zxy + input.position0.y * input.texcoord5.zxy);
    float4 product1 = ((input.texcoord4.w - floor(input.texcoord4.w)) * (input.texcoord0.z - 1.0) + 1.0)
        * input.position1.xyxy * g_billboardCameraRotation;
    float2 sum2 = product1.yw + product1.xz;
    float3 sum3 = g_cameraDir * (input.position1.z + input.texcoord0.w) + sum1.yzx;
    output.texcoord0 = float3(input.texcoord0.xy, saturate(input.texcoord4.w - 2.0));
    if (ShadowAlgo <= 1)
    {
        if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
        {
            float3 value12;
            if (g_windQuality >= 2 || input.texcoord4.w >= 2.0)
            {
                float product2 = max(sum3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition = product2 != 0.0;
                float power = pow(abs(product2), g_windAnimationParams.global.w);
                float sum4 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum5 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
                float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
                float sum8 = sum7 * 2.0;
                float2 sum9 = g_windVector.xz
                    * ((condition ? power : product2)
                    * (g_windAnimationParams.global.y * (sum8 * sum8 + sum6 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum3.xz;
                value12 = float3(sum9.x, sum3.y, sum9.y);
            }
            else if (g_windQuality == 0)
            {
                float3 sum10 = input.normal0.z * sum
                    + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
                float sum11 = frac(sum3.y + sum3.x + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum13 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum12 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((sum1 + input.texcoord2.y) * 30.3);
                float sum14 = value.x + (value.z + value.y);
                float sum15 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum14 + 0.5) * 2.0 - 1.0;
                float sum16 = frac(sum14 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum17 = abs(sum15) * abs(sum15) * (3.0 - abs(sum15) * 2.0) - 0.5;
                float sum18 = abs(sum16) * abs(sum16) * (3.0 - abs(sum16) * 2.0) - 0.5;
                float sum19 = sum17 * 2.0;
                float sum20 = sum18 * 2.0;
                float3 sum21 = dot((abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * sum10 * input.texcoord2.x + sum3.zxy - sum1;
                float vectorLength = length(sum21.yzx);
                float product3 = (sum19 * sum19 + sum20) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product3);
                float value2 = cos(product3);
                float sum22 = 1.0 - value2;
                float product4 = sum12.x * sum22;
                float product5 = sum13 * sum22;
                float2 product6 = sum12 * value1;
                float product7 = sum13 * value1;
                float product9 = product4 * sum13;
                float sum24 = product9 + product6.y;
                float2 product8 = product4 * sum12;
                float sum23 = product8.y + product7;
                float sum25 = product8.x + value2;
                float sum26 = product5 * sum13 + value2;
                float product10 = product5 * sum12.y;
                float sum27 = product10 - product6.x;
                float sum28 = product9 - product6.y;
                float sum29 = product8.y - product7;
                float sum30 = product10 + product6.x;
                float blended = lerp(value2, 1.0, sum12.y * sum12.y);
                float2 product11 = sum12 * g_windVector.zy;
                float2 product12 = sum12 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum12.x, sum13, sum12.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum13 * g_windVector.z - product11.y, product12.x - sum13
                    * g_windVector.x, value3 + (product12.y - product11.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum31 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum32 = 3.1415927 - value4 * sum31 * 2.0;
                float product13 = ((sum31 * value4 + (value3 < -value3 ? sum32 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum19 - sum20 * sum20)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product13);
                float2 product14 = direction.xz * (1.0 - value5);
                float3 product15 = direction * sin(product13);
                float2 product16 = product14.x * direction.yz;
                float2 sum33 = product16 + product15.zy;
                float2 sum34 = product14 * direction.xz + value5;
                float product17 = product14.y * direction.y;
                float sum35 = product17 - product15.x;
                float2 sum36 = product16 - product15.zy;
                float sum37 = product17 + product15.x;
                float blended1 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum25, sum28, sum23), float3(sum34.x, sum33.y, sum36.x));
                float dotProduct1 = dot(float3(sum25, sum23, sum28), float3(sum36.y, sum37, sum34.y));
                float dotProduct2 = dot(float3(sum25, sum28, sum23), float3(sum33.x, sum35, blended1));
                float dotProduct3 = dot(float3(sum24, sum26, sum27), float3(sum34.x, sum33.y, sum36.x));
                float dotProduct4 = dot(float3(sum24, sum27, sum26), float3(sum36.y, sum37, sum34.y));
                float dotProduct5 = dot(float3(sum24, sum26, sum27), float3(sum33.x, sum35, blended1));
                float dotProduct6 = dot(float3(sum29, sum30, blended), float3(sum34.x, sum33.y, sum36.x));
                float3 sum38 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum21.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum21.yzx),
                    dot(float3(dotProduct6, dot(float3(sum29, blended, sum30), float3(sum36.y, sum37, sum34.y)),
                    dot(float3(sum29, sum30, blended), float3(sum33.x, sum35, blended1))), sum21.yzx))) * vectorLength
                    + sum1.yzx;
                float sum39 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum40 = sum39 + input.texcoord1.y;
                float sum41 = frac(sum40 + 0.5) * 2.0 - 1.0;
                float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum43 = frac(sum40 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum46 = abs(sum43) * abs(sum43) * (3.0 - abs(sum43) * 2.0) - 0.5;
                float sum47 = sum44 * 2.0;
                float sum48 = sum45 * 2.0;
                float sum49 = sum46 * 2.0;
                float product18 = sum49 * sum48;
                bool condition1 = product18 < 0.0;
                float value6 = condition1 ? -1.0 : 1.0;
                float value7 = condition1 ? -product18 : product18;
                float product19 = lerp(value7 * (value6 - sum48 * sum49) + product18, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum50 = frac(sum39 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum51 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum47 : sum51 * 2.0 * sum47 + sum47;
                float2 sum52 = value8 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                    * input.texcoord1.x) * g_windAnimationParams.branch.y + sum38.xz;
                float3 blended2 = lerp(float3(sum52.x, value8
                    * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum38.y, sum52.y), sum3, input.texcoord4.w * 0.5);
                float product20 = max(blended2.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition2 = product20 != 0.0;
                float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                float sum53 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum54 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum55 = abs(sum53) * abs(sum53) * (3.0 - abs(sum53) * 2.0) - 0.5;
                float sum56 = abs(sum54) * abs(sum54) * (3.0 - abs(sum54) * 2.0) - 0.5;
                float sum57 = sum56 * 2.0;
                float2 sum58 = g_windVector.xz
                    * ((condition2 ? power1 : product20)
                    * (g_windAnimationParams.global.y * (sum57 * sum57 + sum55 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended2.xz;
                value12 = length(blended2) * normalize(float3(sum58.x, blended2.y, sum58.y));
            }
            else
            {
                float sum59 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum60 = sum59 + input.texcoord1.y;
                float sum61 = frac(sum60 + 0.5) * 2.0 - 1.0;
                float sum62 = frac(sum59 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum63 = frac(sum60 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
                float sum66 = abs(sum63) * abs(sum63) * (3.0 - abs(sum63) * 2.0) - 0.5;
                float sum67 = sum64 * 2.0;
                float sum68 = sum65 * 2.0;
                float sum69 = sum66 * 2.0;
                float product21 = sum69 * sum68;
                bool condition3 = product21 < 0.0;
                float value9 = condition3 ? -1.0 : 1.0;
                float value10 = condition3 ? -product21 : product21;
                float product22 = lerp(value10 * (value9 - sum68 * sum69) + product21, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum70 = frac(sum59 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum71 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product22 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum67 : sum71 * 2.0 * sum67 + sum67;
                float2 sum72 = value11 * ((frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0)
                    * input.texcoord1.x) * g_windAnimationParams.branch.y + sum3.xz;
                float3 blended3 = lerp(float3(sum72.x, value11
                    * ((frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum3.y, sum72.y), sum3, input.texcoord4.w * 0.5);
                float product23 = max(blended3.y - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition4 = product23 != 0.0;
                float power2 = pow(abs(product23), g_windAnimationParams.global.w);
                float sum73 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum74 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum75 = abs(sum73) * abs(sum73) * (3.0 - abs(sum73) * 2.0) - 0.5;
                float sum76 = abs(sum74) * abs(sum74) * (3.0 - abs(sum74) * 2.0) - 0.5;
                float sum77 = sum76 * 2.0;
                float2 sum78 = g_windVector.xz
                    * ((condition4 ? power2 : product23)
                    * (g_windAnimationParams.global.y * (sum77 * sum77 + sum75 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.xz;
                value12 = length(blended3) * normalize(float3(sum78.x, blended3.y, sum78.y));
            }
            sum3 = lerp(sum3, value12, input.texcoord5.y * input.texcoord5.y);
        }
    }
    float sum79 = (dot(g_viewMat[0].xy, sum2) + sum3.x) * input.texcoord6.y + input.texcoord3.x;
    float sum80 = (dot(g_viewMat[1].xy, sum2) + sum3.y) * input.texcoord6.y + input.texcoord3.y;
    float sum81 = (dot(g_viewMat[2].xy, sum2) + sum3.z) * input.texcoord6.y + input.texcoord3.z;
    float4 transformed = mul(float4(float3(sum79, sum80, sum81), 1.0), g_viewProjMat);
    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0025) * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }
    output.sv_position0.xyw = transformed.xyw;
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum79, sum80, sum81), 1.0), g_asmIndexTexMat).xyz;
    }
    output.texcoord1.w = transformed.z;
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
        VertexShader = compile vs_4_0 fxo_entry2();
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
        VertexShader = compile vs_4_0 fxo_entry4(g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry5(g_grassBlendToTerrain, g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry20();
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
        VertexShader = compile vs_4_0 fxo_entry22(g_shadowAlgo);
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
        VertexShader = compile vs_4_0 fxo_entry23(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry19(g_shadowAlgo);
    }
}

