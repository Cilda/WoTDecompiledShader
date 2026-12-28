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

#define FXO_MIPLODBIAS(x0, x1) (x0 == 0) ? (x1 == 0) ? 0.0 : (x1 == 1) ? -0.1 : -1.0 : (x1 == 0) ? -0.5 : (x1 == 1) ? -0.6 : -1.5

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
        MipLODBias = FXO_MIPLODBIAS(g_sptMipLodBias, g_mipMapLodBias);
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
        MipLODBias = FXO_MIPLODBIAS(g_sptMipLodBias, g_mipMapLodBias);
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
        MipLODBias = FXO_MIPLODBIAS(g_sptMipLodBias, g_mipMapLodBias);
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
    float4 position2 : POSITION2;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 normal0 : NORMAL0;
    float4 tangent0 : TANGENT0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float4 position1 : POSITION1;
    float4 position2 : POSITION2;
    float2 texcoord0 : TEXCOORD0;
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
    float4 position2 : POSITION2;
    float2 texcoord0 : TEXCOORD0;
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
    float4 position2 : POSITION2;
    float2 texcoord0 : TEXCOORD0;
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
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(-0.025, 0.0, 0.0, 0.0);
    output.texcoord0 = input.texcoord0;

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

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.025, 0.0, 0.0, 0.0);
    output.texcoord0 = input.texcoord0;

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.0, -0.025, 0.0, 0.0);
    output.texcoord0 = input.texcoord0;

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float3 product = blended.y * g_instances[0].up_opacity.xyz;
    float2 product1 = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y * blended.xz;

    output.sv_position0 = mul(float4((product1.y
        * (g_instances[0].right_lod.yzx * g_instances[0].up_opacity.zxy - g_instances[0].right_lod.zxy
        * g_instances[0].up_opacity.yzx) + (product1.x * g_instances[0].right_lod.xyz + product))
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(0.0, 0.025, 0.0, 0.0);
    output.texcoord0 = input.texcoord0;

    return output;
}

VS_OUTPUT fxo_entry5(VS_INPUT input)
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
    output.texcoord0 = input.texcoord0;

    return output;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT_1 input, uniform bool DisplaceMapEnabled, uniform bool PhysicsEnabled)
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
    float ratio = (condition ? value13 * (value7 * blended.x) : value7) / value14;
    float2 product5 = ratio * blended1.xz;
    float dotProduct3 = dot(float3(product5.x, blended1.y, product5.y), float3(sum4, sum2.x, sum8));
    float dotProduct4 = dot(float3(product5.x, blended1.y, product5.y), float3(sum5, value2, sum9));
    float dotProduct5 = dot(float3(product5.x, blended1.y, product5.y), float3(sum3, sum2.y, sum10));
    float2 product6 = ratio * input.position2.xz;
    float dotProduct6 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum4, sum2.x, sum8));
    float dotProduct7 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum5, value2, sum9));
    float dotProduct8 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum3, sum2.y, sum10));
    float product7 = value14 * dotProduct3;
    float product8 = value14 * dotProduct4;
    float product9 = value14 * dotProduct5;
    float product10 = value14 * dotProduct6;
    float product11 = value14 * dotProduct7;
    float product12 = value14 * dotProduct8;
    float product13 = dotProduct3 * value14;
    float sum11 = product13 + sum;
    float product14 = dotProduct4 * value14;
    float sum12 = product14 + input.texcoord3.y;
    float product15 = dotProduct5 * value14;
    float sum13 = product15 + sum1;
    float3 transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].cullMatrix).xyw;
    float2 ratio1 = transformed.xy / transformed.z;
    bool2 condition1 = ratio1 >= -1.0;
    bool2 condition2 = 1.0 >= ratio1;
    bool condition3 = condition2.y && condition2.x && condition1.y && condition1.x;
    float2 transformed1 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].textureMatrix).xy;
    int value16;

    if (!condition3)
    {
        float3 transformed2 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[1].cullMatrix).xyw;
        float2 ratio2 = transformed2.xy / transformed2.z;
        bool2 condition4 = ratio2 >= -1.0;
        bool2 condition5 = 1.0 >= ratio2;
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
        float sum14 = dotProduct6 * value14 + sum;
        float sum15 = dotProduct7 * value14 + input.texcoord3.y;
        float sum16 = dotProduct8 * value14 + sum1;
        float3 transformed6 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio5 = transformed6.xy / transformed6.z;
        bool2 condition16 = ratio5 >= -1.0;
        bool2 condition17 = 1.0 >= ratio5;
        bool condition18 = condition16.y && condition16.x && condition17.y && condition17.x;
        float2 transformed7 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[0].textureMatrix).xy;
        int value20;

        if (!condition18)
        {
            float3 transformed8 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio6 = transformed8.xy / transformed8.z;
            bool2 condition19 = ratio6 >= -1.0;
            bool2 condition20 = 1.0 >= ratio6;
            bool condition21 = condition19.y && condition19.x && condition20.y && condition20.x;

            transformed7 = condition21
                ? mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[1].textureMatrix).xy : transformed7;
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
        float product16 = (sum14 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
        float product17 = (sum15 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
        float product18 = (sum16 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
        bool condition23 = 1.0 >= product18 && 1.0 >= product17 && 1.0 >= product16;
        bool condition24 = product18 >= 0.0;
        bool condition25 = product17 >= 0.0 && product16 >= 0.0;

        value22 = (condition23 && condition24 && condition25 ? 1.0 : 0.0)
            * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product16, product17, product18), 0.0).xz
            * g_windGrassInfluence + value21;
    }
    else
    {
        value22 = 0.0;
    }

    float product19, value30;
    float2 value29;

    if (DisplaceMapEnabled)
    {
        float3 transformed3 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].cullMatrix).xyw;
        float2 ratio3 = transformed3.xy / transformed3.z;
        bool2 condition9 = ratio3 >= -1.0;
        bool2 condition10 = 1.0 >= ratio3;
        bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;
        float2 transformed4 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].textureMatrix).xy;
        int value19;

        if (!condition11)
        {
            float3 transformed5 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[1].cullMatrix).xyw;
            float2 ratio4 = transformed5.xy / transformed5.z;
            bool2 condition12 = ratio4 >= -1.0;
            bool2 condition13 = 1.0 >= ratio4;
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

        float sum17 = dotProduct6 * value14 + sum;
        float sum18 = dotProduct7 * value14 + input.texcoord3.y;
        float sum19 = dotProduct8 * value14 + sum1;

        product19 = value14 * g_modelHeightUnscaled;

        if (!(g_spaceBorder.w < sum19 || sum19 < g_spaceBorder.y || g_spaceBorder.z < sum17 || sum17 < g_spaceBorder.x))
        {
            float3 sum20 = afAtlasTexture1Xyzw.yzw * 2.0 - 1.0;
            float3 value23 = condition15 ? sum20 : 0.0;
            float value24 = condition15 ? afAtlasTexture1Xyzw.x : 0.0;
            float value25 = condition15 ? 1.0 : 0.0;
            bool condition26 = 0.0 != value25 * g_afElementsMask[4];
            float product20 = value25 * g_afElementsMask[7];
            bool condition27 = g_displaceDistance >= length(float3(sum17 - g_lodCameraPos.x, sum18 - g_lodCameraPos.y,
                sum19 - g_lodCameraPos.z));
            float value26 = g_tessZoomThresholdAndScale.x < value23.z
                ? lerp(g_tessZoomThresholdAndScale.x, value23.z, g_tessZoomThresholdAndScale.z) : value23.z;
            float value27 = g_sniperMode
                ? (value26 < g_tessZoomThresholdAndScale.y
                ? lerp(g_tessZoomThresholdAndScale.y, value26, g_tessZoomThresholdAndScale.w) : value26) : value23.z;
            float value28 = condition26 ? value27 * (condition15 ? sqrt(1.0 - min(dot(sum20.xy, sum20.xy), 1.0)) : 0.0)
                : 0.0;

            value29 = condition27 ? (condition26 ? value27 * value23.xy : 0.0) : 0.0;
            value30 = condition27 ? (0.0 != product20
                ? lerp(value28, -product19 * (g_windGrass.x * g_windGrass.x != 0.0 ? 1.0 : 0.0), value24) : value28)
                : 0.0;
        }
        else
        {
            value29 = 0.0;
            value30 = 0.0;
        }
    }

    float3 value36;

    if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
    {
        float2 sum21 = (sum11 - g_spaceBound.x) / g_spaceBound.z + g_windUV.xz;
        float2 sum22 = (sum13 - g_spaceBound.y) / g_spaceBound.w + g_windUV.yw;
        float power = pow(tex2Dlod(noiseMapSampler,
            float4(float2(sum21.x * g_windGrass.z, sum22.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
        float value31 = max(power, 0.5);
        float product21 = g_windGrassOscillation.x * 2000.0;
        float sum23 = product21 * sum21.y + 0.5;
        float sum24 = product21 * sum22.y + 0.5;
        float product22 = value31 * g_windGrassOscillation.y
            * (abs(frac(sum24) * 2.0 - 1.0) * abs(frac(sum23) * 2.0 - 1.0));
        float product23 = (power * 2.0 - 1.0) * 3.1415925;
        float value32 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
        float product24 = length(power * (g_windVector.w * g_windVector.xz)) * float(0.0 < power ? 1 : 0);

        if (!DisplaceMapEnabled)
        {
            product19 = value14 * g_modelHeightUnscaled;
        }

        float sum25 = dot(float3(product7, product8, product9), float3(sum2.x, value2, sum2.y))
            - dot(float3(product10, product11, product12), float3(sum2.x, value2, sum2.y));
        float factor = saturate(sum25 / product19);
        float2 product25 = (0.0 != value18 * g_afElementsMask[0] ? value22 : 0.0) * 0.1;
        float vectorLength1 = length(product25);
        float2 product26 = value32 * vectorLength1 * (product25 / (vectorLength1 * value32 + 0.00001));
        float2 sum26 = g_windVector.xz
            * (value14 * (min(factor, pow(factor, g_windGrass.w) * product24) * g_windGrass.x)) + factor * product26;
        float sum27 = product22 * cos(product23) * g_windVector.w * factor + sum26.x;
        float sum28 = product22 * sin(product23) * g_windVector.w * factor + sum26.y;
        float vectorLength2 = length(float2(sum27, sum28));
        float sum29 = vectorLength2 + 0.00001;
        float dotProduct9 = dot(float2(dotProduct, dotProduct2), g_windVector.xz);
        float value35 = float((0.0 < dotProduct9 ? 1 : 0) + (dotProduct9 < 0.0 ? -1 : 0));
        float product27 = value32 * power;
        float2 blended2 = lerp(float2(dotProduct, dotProduct2), product24 * g_windVector.xz * value35, product27);
        float value33;

        if (!DisplaceMapEnabled)
        {
            value33 = min(sum25, vectorLength2);
        }
        else
        {
            value33 = min(vectorLength2, sum25);
        }

        float value34 = sin(-value33);

        product9 = product15 + value33 * (sum28 / sum29);
        value36 = normalize(float3(blended2.x, lerp(dotProduct1, product24 * -g_windGrass.x * value35, product27),
            blended2.y));
        product7 = product13 + value33 * (sum27 / sum29);
        product8 = product14 + value34;
    }
    else
    {
        value36 = float3(dotProduct, dotProduct1, dotProduct2);
    }

    float sum30 = (condition8 ? value17
        - (product8 + dot(float3(sum2.x, value2, sum2.y), float3(-product7, -product8, -product9)) / value2
        + input.texcoord3.y) : 0.0) + product8;

    if (DisplaceMapEnabled)
    {
        product7 += value29.x;
        sum30 += value30;
        product9 += value29.y;
    }

    float sum31 = sum + product7;
    float sum32 = input.texcoord3.y + sum30;
    float sum33 = sum1 + product9;
    float4 transformed9 = mul(float4(float3(sum31, sum32, sum33), 1.0), g_jitteredViewProjMat);
    float value37;

    if (DisplaceMapEnabled)
    {
        value37 = g_grassDegenDisplThreshold - value30;
    }
    else
    {
        value37 = g_grassDegenDisplThreshold;
    }

    output.sv_position0 = float4(transformed9.xy, 0.0 < value15 + (0.0 < value37 ? 1.0 : 0.0) - 0.9375 ? -10000.0
        : transformed9.z, transformed9.w);
    output.texcoord0 = float4(input.texcoord0, value15, transformed9.w);
    output.texcoord1 = float3(sum31, sum32, sum33);
    output.texcoord2 = value36;

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT_1 input)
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

    if (tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy).w * value - g_alphaThreshold < 0.0)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

VS_OUTPUT_2 fxo_entry8(VS_INPUT_1 input, uniform bool DisplaceMapEnabled, uniform int DrawMode,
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
    float ratio = (condition ? value13 * (value7 * blended.x) : value7) / value14;
    float2 product5 = ratio * blended1.xz;
    float dotProduct3 = dot(float3(product5.x, blended1.y, product5.y), float3(sum4, sum2.x, sum8));
    float dotProduct4 = dot(float3(product5.x, blended1.y, product5.y), float3(sum5, value2, sum9));
    float dotProduct5 = dot(float3(product5.x, blended1.y, product5.y), float3(sum3, sum2.y, sum10));
    float2 product6 = ratio * input.position2.xz;
    float dotProduct6 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum4, sum2.x, sum8));
    float dotProduct7 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum5, value2, sum9));
    float dotProduct8 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum3, sum2.y, sum10));
    float product7 = value14 * dotProduct3;
    float product8 = value14 * dotProduct4;
    float product9 = value14 * dotProduct5;
    float product10 = value14 * dotProduct6;
    float product11 = value14 * dotProduct7;
    float product12 = value14 * dotProduct8;
    float product13 = dotProduct3 * value14;
    float sum11 = product13 + sum;
    float product14 = dotProduct4 * value14;
    float sum12 = product14 + input.texcoord3.y;
    float product15 = dotProduct5 * value14;
    float sum13 = product15 + sum1;
    float3 transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].cullMatrix).xyw;
    float2 ratio1 = transformed.xy / transformed.z;
    bool2 condition1 = ratio1 >= -1.0;
    bool2 condition2 = 1.0 >= ratio1;
    bool condition3 = condition1.y && condition1.x && condition2.y && condition2.x;
    float2 transformed1 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].textureMatrix).xy;
    int value16;

    if (!condition3)
    {
        float3 transformed2 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[1].cullMatrix).xyw;
        float2 ratio2 = transformed2.xy / transformed2.z;
        bool2 condition4 = ratio2 >= -1.0;
        bool2 condition5 = 1.0 >= ratio2;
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
        float sum15 = dotProduct6 * value14 + sum;
        float sum16 = dotProduct7 * value14 + input.texcoord3.y;
        float sum17 = dotProduct8 * value14 + sum1;
        float3 transformed6 = mul(float4(float3(sum15, sum16, sum17), 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio5 = transformed6.xy / transformed6.z;
        bool2 condition20 = ratio5 >= -1.0;
        bool2 condition21 = 1.0 >= ratio5;
        bool condition22 = condition20.y && condition20.x && condition21.y && condition21.x;
        float2 transformed7 = mul(float4(float3(sum15, sum16, sum17), 1.0), g_afCascade0[0].textureMatrix).xy;
        int value24;

        if (!condition22)
        {
            float3 transformed8 = mul(float4(float3(sum15, sum16, sum17), 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio6 = transformed8.xy / transformed8.z;
            bool2 condition23 = ratio6 >= -1.0;
            bool2 condition24 = 1.0 >= ratio6;
            bool condition25 = condition23.y && condition23.x && condition24.y && condition24.x;

            transformed7 = condition25
                ? mul(float4(float3(sum15, sum16, sum17), 1.0), g_afCascade0[1].textureMatrix).xy : transformed7;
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
        float product16 = (sum15 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
        float product17 = (sum16 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
        float product18 = (sum17 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
        bool condition27 = 1.0 >= product18 && 1.0 >= product17 && 1.0 >= product16;
        bool condition28 = product18 >= 0.0;
        bool condition29 = product17 >= 0.0 && product16 >= 0.0;

        value26 = (condition27 && condition28 && condition29 ? 1.0 : 0.0)
            * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product16, product17, product18), 0.0).xz
            * g_windGrassInfluence + value25;
    }
    else
    {
        value26 = 0.0;
    }

    bool condition32 = g_windQuality >= 3 || 0.0 >= g_windVector.w;
    float dotProduct10 = dot(input.tangent0.xyz, float3(sum4, sum2.x, sum8));
    float dotProduct11 = dot(input.tangent0.xyz, float3(sum5, value2, sum9));
    float dotProduct12 = dot(input.tangent0.xyz, float3(sum3, sum2.y, sum10));

    output.color0 = float4(g_tintMapEnabled ? sum : 1.0, g_tintMapEnabled ? input.texcoord3.y : 1.0, g_tintMapEnabled
        ? sum1 : 1.0, 1.0);
    output.texcoord0 = float3(input.texcoord0, value15);
    output.color1 = float2(g_tintMapEnabled ? input.position0.y / g_tintParams.y : 0.0, 0.0);
    output.texcoord3 = float3(g_normalMapEnabled ? dotProduct10 : 0.0, g_normalMapEnabled ? dotProduct11 : 0.0,
        g_normalMapEnabled ? dotProduct12 : 0.0);
    output.texcoord7 = float3(sum2.x, value2, sum2.y);

    bool condition9;

    if (WriteGBufferVelocity)
    {
        condition9 = 0.0 != value18 * g_afElementsMask[0];
    }

    float sum18, product19, value32, sum19, value48, sum20;
    float2 value31, value47;

    if (DisplaceMapEnabled)
    {
        float3 transformed3 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].cullMatrix).xyw;
        float2 ratio3 = transformed3.xy / transformed3.z;
        bool2 condition10 = ratio3 >= -1.0;
        bool2 condition11 = 1.0 >= ratio3;
        bool condition12 = condition10.y && condition10.x && condition11.y && condition11.x;
        float2 transformed4 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[0].textureMatrix).xy;
        int value19;

        if (!condition12)
        {
            float3 transformed5 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade1[1].cullMatrix).xyw;
            float2 ratio4 = transformed5.xy / transformed5.z;
            bool2 condition13 = ratio4 >= -1.0;
            bool2 condition14 = 1.0 >= ratio4;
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

        sum18 = dotProduct6 * value14 + sum;
        sum19 = dotProduct7 * value14 + input.texcoord3.y;
        sum20 = dotProduct8 * value14 + sum1;
        product19 = value14 * g_modelHeightUnscaled;

        bool condition30 = g_spaceBorder.w < sum20 || sum20 < g_spaceBorder.y || g_spaceBorder.z < sum18
            || sum18 < g_spaceBorder.x;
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
                bool condition48 = g_displaceDistance >= length(float3(sum18 - g_lodCameraPos.x, sum19
                    - g_lodCameraPos.y, sum20 - g_lodCameraPos.z));
                float value44 = g_tessZoomThresholdAndScale.x < value20.z
                    ? lerp(g_tessZoomThresholdAndScale.x, value20.z, g_tessZoomThresholdAndScale.z) : value20.z;
                float value45 = g_sniperMode
                    ? (value44 < g_tessZoomThresholdAndScale.y
                    ? lerp(g_tessZoomThresholdAndScale.y, value44, g_tessZoomThresholdAndScale.w) : value44)
                    : value20.z;
                float value46 = condition17 ? value45 * value21 : 0.0;

                value47 = condition48 ? (condition17 ? value45 * value20.xy : 0.0) : 0.0;
                value48 = condition48 ? (condition18
                    ? lerp(value46, -product19 * (g_windGrass.x * g_windGrass.x != 0.0 ? 1.0 : 0.0), value22)
                    : value46) : 0.0;
            }
            else
            {
                value47 = 0.0;
                value48 = 0.0;
            }
        }

        if (!condition30)
        {
            if (!WriteGBufferVelocity)
            {
                float3 sum21 = afAtlasTexture1Xyzw.yzw * 2.0 - 1.0;
                float value27 = condition16 ? 1.0 : 0.0;

                value21 = condition16 ? sqrt(1.0 - min(dot(sum21.xy, sum21.xy), 1.0)) : 0.0;
                value20 = condition16 ? sum21 : 0.0;
                value22 = condition16 ? afAtlasTexture1Xyzw.x : 0.0;
                condition17 = 0.0 != value27 * g_afElementsMask[4];
                condition18 = 0.0 != value27 * g_afElementsMask[7];
            }

            bool condition31 = g_displaceDistance >= length(float3(sum18 - g_lodCameraPos.x, sum19 - g_lodCameraPos.y,
                sum20 - g_lodCameraPos.z));
            float value28 = g_tessZoomThresholdAndScale.x < value20.z
                ? lerp(g_tessZoomThresholdAndScale.x, value20.z, g_tessZoomThresholdAndScale.z) : value20.z;
            float value29 = g_sniperMode
                ? (value28 < g_tessZoomThresholdAndScale.y
                ? lerp(g_tessZoomThresholdAndScale.y, value28, g_tessZoomThresholdAndScale.w) : value28) : value20.z;
            float value30 = condition17 ? value29 * value21 : 0.0;

            value31 = condition31 ? (condition17 ? value29 * value20.xy : 0.0) : 0.0;
            value32 = condition31 ? (condition18
                ? lerp(value30, -product19 * (g_windGrass.x * g_windGrass.x != 0.0 ? 1.0 : 0.0), value22) : value30)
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

        float2 sum22 = (sum11 - g_spaceBound.x) / g_spaceBound.z + g_windUV.xz;
        float2 sum23 = (sum13 - g_spaceBound.y) / g_spaceBound.w + g_windUV.yw;
        float power = pow(tex2Dlod(noiseMapSampler,
            float4(float2(sum22.x * g_windGrass.z, sum23.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
        float value33 = max(power, 0.5);
        float product20 = g_windGrassOscillation.x * 2000.0;
        float sum24 = product20 * sum22.y + 0.5;
        float sum25 = product20 * sum23.y + 0.5;
        float product21 = value33 * g_windGrassOscillation.y
            * (abs(frac(sum25) * 2.0 - 1.0) * abs(frac(sum24) * 2.0 - 1.0));
        float product22 = (power * 2.0 - 1.0) * 3.1415925;
        float value34 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
        float product23 = float(0.0 < power ? 1 : 0) * length(power * (g_windVector.w * g_windVector.xz));

        if (!DisplaceMapEnabled)
        {
            product19 = value14 * g_modelHeightUnscaled;
        }

        float sum26 = dot(float3(product7, product8, product9), float3(sum2.x, value2, sum2.y))
            - dot(float3(product10, product11, product12), float3(sum2.x, value2, sum2.y));
        float factor = saturate(sum26 / product19);
        float2 product24 = (condition9 ? value26 : 0.0) * 0.1;
        float vectorLength1 = length(product24);
        float product25 = value34 * vectorLength1;
        float product26 = vectorLength1 * value34;
        float value35;

        if (WriteGBufferVelocity)
        {
            value35 = product26;
        }
        else
        {
            value35 = product25;
        }

        if (WriteGBufferVelocity)
        {
            product26 = product25;
        }

        float2 product27 = product26 * (product24 / (value35 + 0.00001));
        float2 sum27 = g_windVector.xz
            * (value14 * (min(factor, pow(factor, g_windGrass.w) * product23) * g_windGrass.x)) + factor * product27;
        float sum28 = product21 * cos(product22) * g_windVector.w * factor + sum27.x;
        float sum29 = product21 * sin(product22) * g_windVector.w * factor + sum27.y;
        float vectorLength2 = length(float2(sum28, sum29));
        float sum30 = vectorLength2 + 0.00001;
        float value36 = min(vectorLength2, sum26);
        float dotProduct9 = dot(float2(dotProduct, dotProduct2), g_windVector.xz);
        float value37 = float((0.0 < dotProduct9 ? 1 : 0) + (dotProduct9 < 0.0 ? -1 : 0));
        float product28 = power * value34;
        float2 blended2 = lerp(float2(dotProduct, dotProduct2), product23 * g_windVector.xz * value37, product28);

        value38 = normalize(float3(blended2.x, lerp(dotProduct1, product23 * -g_windGrass.x * value37, product28),
            blended2.y));
        value41 = product15 + value36 * (sum29 / sum30);
        value39 = product13 + value36 * (sum28 / sum30);
        value40 = product14 + sin(-value36);
    }
    else
    {
        value38 = float3(dotProduct, dotProduct1, dotProduct2);
        value41 = product9;
        value39 = product7;
        value40 = product8;
    }

    float sum31 = (condition8 ? value17
        - (value40 + dot(float3(sum2.x, value2, sum2.y), float3(-value39, -value40, -value41)) / value2
        + input.texcoord3.y) : 0.0) + value40;

    if (DisplaceMapEnabled)
    {
        value39 += value31.x;
        sum31 += value32;
        value41 += value31.y;
    }

    float sum32 = sum + value39;
    float sum33 = input.texcoord3.y + sum31;
    float sum34 = sum1 + value41;
    float4 transformed9 = mul(float4(float3(sum32, sum33, sum34), 1.0), g_jitteredViewProjMat);
    float value42;

    if (DisplaceMapEnabled)
    {
        value42 = g_grassDegenDisplThreshold - value32;
    }
    else
    {
        value42 = g_grassDegenDisplThreshold;
    }

    float product40 = dotProduct11 * value38.z;
    float product41 = dotProduct12 * value38.x;

    output.sv_position0 = float4(transformed9.xy, 0.0 < value15 + (0.0 < value42 ? 1.0 : 0.0) - 0.9375 ? -10000.0
        : transformed9.z, transformed9.w);
    output.texcoord1 = float4(value38, value6 * 0.5);
    output.texcoord2 = float4(sum32, sum33, sum34, input.normal0.w);
    output.texcoord4 = float3(g_normalMapEnabled ? value38.y * dotProduct12 - product40 : 0.0, g_normalMapEnabled
        ? value38.z * dotProduct10 - product41 : 0.0, g_normalMapEnabled ? value38.x * dotProduct11 - dotProduct10
        * value38.y : 0.0);

    if (WriteGBufferVelocity)
    {
        if (condition19)
        {
            bool condition35;

            if (!DisplaceMapEnabled)
            {
                sum18 = dotProduct6 * value14 + sum;
                sum19 = dotProduct7 * value14 + input.texcoord3.y;
                sum20 = dotProduct8 * value14 + sum1;

                float3 transformed10 = mul(float4(float3(sum18, sum19, sum20), 1.0),
                    g_afCascadeHistory0[0].cullMatrix).xyw;
                float2 ratio7 = transformed10.xy / transformed10.z;
                bool2 condition33 = ratio7 >= -1.0;
                bool2 condition34 = 1.0 >= ratio7;

                condition35 = condition33.y && condition33.x && condition34.y && condition34.x;
            }

            float2 transformed11 = mul(float4(float3(sum18, sum19, sum20), 1.0),
                g_afCascadeHistory0[0].textureMatrix).xy;
            int value43;

            if (!DisplaceMapEnabled)
            {
                if (!condition35)
                {
                    float3 transformed12 = mul(float4(float3(sum18, sum19, sum20), 1.0),
                        g_afCascadeHistory0[1].cullMatrix).xyw;
                    float2 ratio8 = transformed12.xy / transformed12.z;
                    bool2 condition36 = ratio8 >= -1.0;
                    bool2 condition37 = 1.0 >= ratio8;
                    bool condition38 = condition36.y && condition36.x && condition37.y && condition37.x;

                    transformed11 = condition38
                        ? mul(float4(float3(sum18, sum19, sum20), 1.0), g_afCascadeHistory0[1].textureMatrix).xy
                        : transformed11;
                    value43 = condition38 ? 1 : -1;
                }
                else
                {
                    value43 = !condition35 ? -1 : 0;
                }
            }

            float product29 = (sum18 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
            float product30 = (sum19 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
            float product31 = (sum20 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
            bool condition46 = 1.0 >= product31 && 1.0 >= product30 && 1.0 >= product29;
            bool condition47 = product31 >= 0.0 && product30 >= 0.0 && product29 >= 0.0;

            if (DisplaceMapEnabled)
            {
                float3 transformed13 = mul(float4(float3(sum18, sum19, sum20), 1.0),
                    g_afCascadeHistory0[0].cullMatrix).xyw;
                float2 ratio9 = transformed13.xy / transformed13.z;
                bool2 condition39 = ratio9 >= -1.0;
                bool2 condition40 = 1.0 >= ratio9;
                bool condition41 = condition39.y && condition39.x && condition40.y && condition40.x;

                if (!condition41)
                {
                    float3 transformed14 = mul(float4(float3(sum18, sum19, sum20), 1.0),
                        g_afCascadeHistory0[1].cullMatrix).xyw;
                    float2 ratio10 = transformed14.xy / transformed14.z;
                    bool2 condition42 = ratio10 >= -1.0;
                    bool2 condition43 = 1.0 >= ratio10;
                    bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;

                    transformed11 = condition44
                        ? mul(float4(float3(sum18, sum19, sum20), 1.0), g_afCascadeHistory0[1].textureMatrix).xy
                        : transformed11;
                    value43 = condition44 ? 1 : -1;
                }
                else
                {
                    value43 = !condition41 ? -1 : 0;
                }
            }

            bool condition45 = value43 >= 0;
            float2 afAtlasTexturePrevFrame0Xy;

            if (condition45)
            {
                afAtlasTexturePrevFrame0Xy = tex2Dlod(g_afAtlasSamplerPrevFrame0Sampler,
                    float4(transformed11, 0.0, 0.0)).xy;
            }
            else
            {
                afAtlasTexturePrevFrame0Xy = 0.0;
            }

            value26 = (condition46 && condition47 ? 1.0 : 0.0)
                * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product29, product30, product31), 0.0).xz
                * g_windGrassInfluence + (condition45 ? afAtlasTexturePrevFrame0Xy : 0.0);
        }

        if (!condition32)
        {
            float2 sum35 = (sum11 - g_spaceBound.x) / g_spaceBound.z + g_windUVPrev.xz;
            float2 sum36 = (sum13 - g_spaceBound.y) / g_spaceBound.w + g_windUVPrev.yw;
            float power1 = pow(tex2Dlod(noiseMapSampler,
                float4(float2(sum35.x * g_windGrass.z, sum36.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
            float value49 = max(power1, 0.5);
            float product32 = g_windGrassOscillation.x * 2000.0;
            float sum37 = product32 * sum35.y + 0.5;
            float sum38 = product32 * sum36.y + 0.5;
            float product33 = value49 * g_windGrassOscillation.y
                * (abs(frac(sum38) * 2.0 - 1.0) * abs(frac(sum37) * 2.0 - 1.0));
            float product34 = (power1 * 2.0 - 1.0) * 3.1415925;
            float value50 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
            float product35 = float(0.0 < power1 ? 1 : 0) * length(power1 * (g_windVector.w * g_windVector.xz));

            if (!DisplaceMapEnabled)
            {
                product19 = value14 * g_modelHeightUnscaled;
            }

            float sum39 = dot(float3(product7, product8, product9), float3(sum2.x, value2, sum2.y))
                - dot(float3(product10, product11, product12), float3(sum2.x, value2, sum2.y));
            float factor1 = saturate(sum39 / product19);
            float2 product36 = (condition9 ? value26 : 0.0) * 0.1;
            float vectorLength3 = length(product36);
            float product37 = value50 * vectorLength3;
            float product38 = vectorLength3 * value50;
            float value51;

            if (DisplaceMapEnabled)
            {
                value51 = product38;
            }
            else
            {
                value51 = product37;
                product37 = product38;
            }

            float2 product39 = product37 * (product36 / (value51 + 0.00001));
            float2 sum40 = g_windVector.xz
                * (value14 * (min(factor1, product35 * pow(factor1, g_windGrass.w)) * g_windGrass.x)) + factor1
                * product39;
            float sum41 = product33 * cos(product34) * g_windVector.w * factor1 + sum40.x;
            float sum42 = product33 * sin(product34) * g_windVector.w * factor1 + sum40.y;
            float vectorLength4 = length(float2(sum41, sum42));
            float sum43 = vectorLength4 + 0.00001;
            float value52 = min(vectorLength4, sum39);

            product9 = product15 + value52 * (sum42 / sum43);
            product7 = product13 + value52 * (sum41 / sum43);
            product8 = product14 + sin(-value52);
        }

        float sum44 = (condition8 ? value17
            - (product8 + dot(float3(sum2.x, value2, sum2.y), float3(-product7, -product8, -product9)) / value2
            + input.texcoord3.y) : 0.0) + product8;

        if (DisplaceMapEnabled)
        {
            product7 += value47.x;
            sum44 += value48;
            product9 += value47.y;
        }

        output.texcoord5 = mul(float4(float3(sum + product7, input.texcoord3.y + sum44, sum1 + product9), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry9(VS_OUTPUT_2 input, bool input10 : SV_IsFrontFace, uniform int DrawMode,
    uniform bool GrassBlendToTerrain, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float3 value = g_mirrorFaceNormal ? (input10 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);
    float value1;
    float2 sum;

    if (g_normalMapEnabled)
    {
        sum = tex2D(normalSamplerLeavesSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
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

VS_OUTPUT_1 fxo_entry10(VS_INPUT_2 input)
{
    VS_OUTPUT_1 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float2 product = ratio * blended.xz;
    float3 sum2 = product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);
    bool condition = g_windQuality >= 3;

    if (!(condition || 0.0 >= g_windVector.w))
    {
        float3 value13;

        if (input.texcoord4.w >= 2.0 || g_windQuality >= 2)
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

            value13 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value12;

            if (g_windQuality == 0)
            {
                float sum8 = frac(sum2.z + sum2.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum10 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum9 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                float sum11 = value.z + (value.y + value.x);
                float sum12 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum11 + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum11 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum16 = sum14 * 2.0;
                float sum17 = sum15 * 2.0;
                float3 sum18 = sum1 * dot((abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum2 - input.position2.zxy;
                float product2 = (sum16 * sum16 + sum17) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product2);
                float value2 = cos(product2);
                float sum19 = 1.0 - value2;
                float product3 = sum9.x * sum19;
                float product4 = sum10 * sum19;
                float2 product5 = sum9 * value1;
                float product6 = sum10 * value1;
                float product8 = product3 * sum10;
                float sum21 = product8 + product5.y;
                float2 product7 = product3 * sum9;
                float sum20 = product7.y + product6;
                float sum22 = product7.x + value2;
                float sum23 = product4 * sum10 + value2;
                float product9 = product4 * sum9.y;
                float sum24 = product9 - product5.x;
                float sum25 = product8 - product5.y;
                float sum26 = product7.y - product6;
                float sum27 = product9 + product5.x;
                float blended1 = lerp(value2, 1.0, sum9.y * sum9.y);
                float2 product10 = sum9 * g_windVector.zy;
                float2 product11 = sum9 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum9.x, sum10, sum9.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum10 * g_windVector.z - product10.y, product11.x - sum10
                    * g_windVector.x, value3 + (product11.y - product10.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum28 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum29 = 3.1415927 - value4 * sum28 * 2.0;
                float product12 = ((sum28 * value4 + (value3 < -value3 ? sum29 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum16 - sum17 * sum17)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product12);
                float2 product13 = direction.xz * (1.0 - value5);
                float3 product14 = direction * sin(product12);
                float2 product15 = product13.x * direction.yz;
                float2 sum30 = product15 + product14.zy;
                float2 sum31 = product13 * direction.xz + value5;
                float product16 = product13.y * direction.y;
                float sum32 = product16 - product14.x;
                float2 sum33 = product15 - product14.zy;
                float sum34 = product16 + product14.x;
                float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum22, sum25, sum20), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct1 = dot(float3(sum22, sum20, sum25), float3(sum33.y, sum34, sum31.y));
                float dotProduct2 = dot(float3(sum22, sum25, sum20), float3(sum30.x, sum32, blended2));
                float dotProduct3 = dot(float3(sum21, sum23, sum24), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct4 = dot(float3(sum21, sum24, sum23), float3(sum33.y, sum34, sum31.y));
                float dotProduct5 = dot(float3(sum21, sum23, sum24), float3(sum30.x, sum32, blended2));
                float dotProduct6 = dot(float3(sum26, sum27, blended1), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct7 = dot(float3(sum26, blended1, sum27), float3(sum33.y, sum34, sum31.y));
                float dotProduct8 = dot(float3(sum26, sum27, blended1), float3(sum30.x, sum32, blended2));
                float3 sum35 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum18.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum18.yzx),
                    dot(float3(dotProduct6, dotProduct7, dotProduct8), sum18.yzx))) * length(sum18.yzx)
                    + input.position2.xyz;
                float2 sum36 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product17 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum37 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum38 = sum37 + input.texcoord1.y;
                float sum39 = frac(sum38 + 0.5) * 2.0 - 1.0;
                float sum40 = frac(sum37 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum42 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = sum42 * 2.0;
                float sum46 = sum43 * 2.0;
                float sum47 = sum44 * 2.0;
                float product18 = sum47 * sum46;
                bool condition2 = product18 < 0.0;
                float value6 = condition2 ? -1.0 : 1.0;
                float value7 = condition2 ? -product18 : product18;
                float product19 = lerp(value7 * (value6 - sum46 * sum47) + product18, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum48 = frac(sum37 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum49 = abs(sum48) * abs(sum48) * (3.0 - abs(sum48) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum45 : sum49 * 2.0 * sum45 + sum45;
                float3 blended3 = lerp(float3(value8 * (sum36.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum35.zx, value8 * product17 * g_windAnimationParams.branch.y + sum35.y), sum2, input.texcoord4.w
                    * 0.5);
                float product20 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product20 != 0.0;
                float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                float sum50 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum51 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                float sum54 = sum53 * 2.0;
                float2 sum55 = g_windVector.xz
                    * ((condition3 ? power1 : product20)
                    * (g_windAnimationParams.global.y * (sum54 * sum54 + sum52 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                value12 = length(blended3.yzx) * normalize(float3(sum55.x, blended3.z, sum55.y));
                sum1 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum1.yzx),
                    dot(float3(dotProduct, dotProduct1, dotProduct2), sum1.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum1.yzx));
            }
            else
            {
                float2 sum56 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product21 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum57 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum58 = sum57 + input.texcoord1.y;
                float sum59 = frac(sum58 + 0.5) * 2.0 - 1.0;
                float sum60 = frac(sum57 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = sum62 * 2.0;
                float sum66 = sum63 * 2.0;
                float sum67 = sum64 * 2.0;
                float product22 = sum67 * sum66;
                bool condition4 = product22 < 0.0;
                float value9 = condition4 ? -1.0 : 1.0;
                float value10 = condition4 ? -product22 : product22;
                float product23 = lerp(value10 * (value9 - sum66 * sum67) + product22, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum68 = frac(sum57 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum69 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product23 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum65 : sum69 * 2.0 * sum65 + sum65;
                float3 blended4 = lerp(float3(value11 * (sum56.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value11 * product21 * g_windAnimationParams.branch.y + sum2.z), sum2, input.texcoord4.w
                    * 0.5);
                float product24 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product24 != 0.0;
                float power2 = pow(abs(product24), g_windAnimationParams.global.w);
                float sum70 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum71 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum72 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum74 = sum73 * 2.0;
                float2 sum75 = g_windVector.xz
                    * ((condition5 ? power2 : product24)
                    * (g_windAnimationParams.global.y * (sum74 * sum74 + sum72 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                value12 = length(blended4.yzx) * normalize(float3(sum75.x, blended4.z, sum75.y));
            }

            value13 = value12.xzy;
        }

        sum2 = lerp(sum2, value13.yxz, input.texcoord5.y * input.texcoord5.y);
    }

    if (!(condition || g_forceFieldMode < 2))
    {
        float2 product25 = ratio * input.position2.xz;
        float value15, value14;

        if (g_modelType == 0)
        {
            value15 = 1.0 - saturate(sum2.z * input.texcoord6.y * 0.1);
            value14 = g_forceFactor * 0.2;
        }
        else
        {
            value15 = 1.0;
            value14 = g_forceFactor;
        }

        float3 sum76 = (1 < g_forceAnimationType ? 0.0 : product25.y * sum
            + (product25.x * input.texcoord4.zxy + input.position2.y * input.texcoord5.zxy)) + input.texcoord3.zxy;
        float3 transformed = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio1 = transformed.xy / transformed.z;
        bool2 condition6 = ratio1 >= -1.0;
        bool2 condition7 = 1.0 >= ratio1;
        bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
        float2 transformed1 = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
        int value16;

        if (!condition8)
        {
            float3 transformed2 = mul(float4(sum76.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio2 = transformed2.xy / transformed2.z;
            bool2 condition9 = ratio2 >= -1.0;
            bool2 condition10 = 1.0 >= ratio2;
            bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;

            transformed1 = condition11 ? mul(float4(sum76.yzx, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
            value16 = condition11 ? 1 : -1;
        }
        else
        {
            value16 = !condition8 ? -1 : 0;
        }

        bool condition12 = value16 >= 0;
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
        float2 product26 = value14 * value15 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
        float vectorLength = length(product26);
        bool condition14 = 0.001 < vectorLength;
        float2 ratio3 = product26 / vectorLength;
        float value17 = min(vectorLength, 1.0);
        float value18 = sqrt(1.0 - value17 * value17);
        float product27 = ratio3.y * value17;
        float product28 = -(ratio3.x * -value17) * sum2.z;

        sum2 = condition13 ? (condition14
            ? float3(sum2.x + product27 * sum2.z, sum2.y + product28, 0.0 + value18 * sum2.z) : sum2) : sum2;
    }

    float3 product29 = sum2 * input.texcoord6.y;
    float sum77 = product29.y + input.texcoord3.x;
    float sum78 = product29.z + input.texcoord3.y;
    float sum79 = product29.x + input.texcoord3.z;
    float4 transformed3 = mul(float4(float3(sum77, sum78, sum79), 1.0), g_jitteredViewProjMat);

    output.sv_position0 = transformed3;
    output.texcoord0 = float4(input.texcoord0, saturate(input.texcoord4.w - 2.0), transformed3.w);
    output.texcoord1 = float3(sum77, sum78, sum79);
    output.texcoord2 = sum1.yzx;

    return output;
}

VS_OUTPUT_2 fxo_entry11(VS_INPUT_3 input)
{
    VS_OUTPUT_2 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float2 product = ratio * blended.xz;
    float3 sum2 = product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);
    float2 product1 = ratio * input.position2.xz;
    bool condition = g_windQuality >= 3;
    bool condition1 = condition || 0.0 >= g_windVector.w;

    if (!condition1)
    {
        float3 value13;

        if (input.texcoord4.w >= 2.0 || g_windQuality >= 2)
        {
            float product2 = max(sum2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product2 != 0.0;
            float power = pow(abs(product2), g_windAnimationParams.global.w);
            float sum3 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum4 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
            float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
            float sum7 = sum6 * 2.0;

            value13 = float3(g_windVector.xz
                * ((condition2 ? power : product2)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value12;

            if (g_windQuality == 0)
            {
                float sum8 = frac(sum2.z + sum2.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum10 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum9 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                float sum11 = value.z + (value.y + value.x);
                float sum12 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum11 + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum11 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum16 = sum14 * 2.0;
                float sum17 = sum15 * 2.0;
                float3 sum18 = sum1 * dot((abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum2 - input.position2.zxy;
                float product3 = (sum16 * sum16 + sum17) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product3);
                float value2 = cos(product3);
                float sum19 = 1.0 - value2;
                float product4 = sum9.x * sum19;
                float product5 = sum10 * sum19;
                float2 product6 = sum9 * value1;
                float product7 = sum10 * value1;
                float product9 = product4 * sum10;
                float sum21 = product9 + product6.y;
                float2 product8 = product4 * sum9;
                float sum20 = product8.y + product7;
                float sum22 = product8.x + value2;
                float sum23 = product5 * sum10 + value2;
                float product10 = product5 * sum9.y;
                float sum24 = product10 - product6.x;
                float sum25 = product9 - product6.y;
                float sum26 = product8.y - product7;
                float sum27 = product10 + product6.x;
                float blended1 = lerp(value2, 1.0, sum9.y * sum9.y);
                float2 product11 = sum9 * g_windVector.zy;
                float2 product12 = sum9 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum9.x, sum10, sum9.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum10 * g_windVector.z - product11.y, product12.x - sum10
                    * g_windVector.x, value3 + (product12.y - product11.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum28 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum29 = 3.1415927 - value4 * sum28 * 2.0;
                float product13 = ((sum28 * value4 + (value3 < -value3 ? sum29 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum16 - sum17 * sum17)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product13);
                float2 product14 = direction.xz * (1.0 - value5);
                float3 product15 = direction * sin(product13);
                float2 product16 = product14.x * direction.yz;
                float2 sum30 = product16 + product15.zy;
                float2 sum31 = product14 * direction.xz + value5;
                float product17 = product14.y * direction.y;
                float sum32 = product17 - product15.x;
                float2 sum33 = product16 - product15.zy;
                float sum34 = product17 + product15.x;
                float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum22, sum25, sum20), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct1 = dot(float3(sum22, sum20, sum25), float3(sum33.y, sum34, sum31.y));
                float dotProduct2 = dot(float3(sum22, sum25, sum20), float3(sum30.x, sum32, blended2));
                float dotProduct3 = dot(float3(sum21, sum23, sum24), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct4 = dot(float3(sum21, sum24, sum23), float3(sum33.y, sum34, sum31.y));
                float dotProduct5 = dot(float3(sum21, sum23, sum24), float3(sum30.x, sum32, blended2));
                float dotProduct6 = dot(float3(sum26, sum27, blended1), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct7 = dot(float3(sum26, blended1, sum27), float3(sum33.y, sum34, sum31.y));
                float dotProduct8 = dot(float3(sum26, sum27, blended1), float3(sum30.x, sum32, blended2));
                float3 sum35 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum18.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum18.yzx),
                    dot(float3(dotProduct6, dotProduct7, dotProduct8), sum18.yzx))) * length(sum18.yzx)
                    + input.position2.xyz;
                float2 sum36 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product18 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum37 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum38 = sum37 + input.texcoord1.y;
                float sum39 = frac(sum38 + 0.5) * 2.0 - 1.0;
                float sum40 = frac(sum37 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum42 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = sum42 * 2.0;
                float sum46 = sum43 * 2.0;
                float sum47 = sum44 * 2.0;
                float product19 = sum47 * sum46;
                bool condition3 = product19 < 0.0;
                float value6 = condition3 ? -1.0 : 1.0;
                float value7 = condition3 ? -product19 : product19;
                float product20 = lerp(value7 * (value6 - sum46 * sum47) + product19, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum48 = frac(sum37 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum49 = abs(sum48) * abs(sum48) * (3.0 - abs(sum48) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product20 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum45 : sum49 * 2.0 * sum45 + sum45;
                float3 blended3 = lerp(float3(value8 * (sum36.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum35.zx, value8 * product18 * g_windAnimationParams.branch.y + sum35.y), sum2, input.texcoord4.w
                    * 0.5);
                float product21 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition4 = product21 != 0.0;
                float power1 = pow(abs(product21), g_windAnimationParams.global.w);
                float sum50 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum51 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                float sum54 = sum53 * 2.0;
                float2 sum55 = g_windVector.xz
                    * ((condition4 ? power1 : product21)
                    * (g_windAnimationParams.global.y * (sum54 * sum54 + sum52 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                sum1 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum1.yzx),
                    dot(float3(dotProduct, dotProduct1, dotProduct2), sum1.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum1.yzx));
                value12 = length(blended3.yzx) * normalize(float3(sum55.x, blended3.z, sum55.y));
            }
            else
            {
                float2 sum56 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product22 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum57 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum58 = sum57 + input.texcoord1.y;
                float sum59 = frac(sum58 + 0.5) * 2.0 - 1.0;
                float sum60 = frac(sum57 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = sum62 * 2.0;
                float sum66 = sum63 * 2.0;
                float sum67 = sum64 * 2.0;
                float product23 = sum67 * sum66;
                bool condition5 = product23 < 0.0;
                float value9 = condition5 ? -1.0 : 1.0;
                float value10 = condition5 ? -product23 : product23;
                float product24 = lerp(value10 * (value9 - sum66 * sum67) + product23, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum68 = frac(sum57 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum69 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product24 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum65 : sum69 * 2.0 * sum65 + sum65;
                float3 blended4 = lerp(float3(value11 * (sum56.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value11 * product22 * g_windAnimationParams.branch.y + sum2.z), sum2, input.texcoord4.w
                    * 0.5);
                float product25 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition6 = product25 != 0.0;
                float power2 = pow(abs(product25), g_windAnimationParams.global.w);
                float sum70 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum71 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum72 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum74 = sum73 * 2.0;
                float2 sum75 = g_windVector.xz
                    * ((condition6 ? power2 : product25)
                    * (g_windAnimationParams.global.y * (sum74 * sum74 + sum72 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                value12 = length(blended4.yzx) * normalize(float3(sum75.x, blended4.z, sum75.y));
            }

            value13 = value12.xzy;
        }

        sum2 = lerp(sum2, value13.yxz, input.texcoord5.y * input.texcoord5.y);
    }

    bool condition7 = condition || g_forceFieldMode < 2;

    if (!condition7)
    {
        float value15, value14;

        if (g_modelType == 0)
        {
            value15 = 1.0 - saturate(sum2.z * input.texcoord6.y * 0.1);
            value14 = g_forceFactor * 0.2;
        }
        else
        {
            value15 = 1.0;
            value14 = g_forceFactor;
        }

        float3 sum76 = (1 < g_forceAnimationType ? 0.0 : product1.y * sum
            + (product1.x * input.texcoord4.zxy + input.position2.y * input.texcoord5.zxy)) + input.texcoord3.zxy;
        float3 transformed = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio1 = transformed.xy / transformed.z;
        bool2 condition8 = ratio1 >= -1.0;
        bool2 condition9 = 1.0 >= ratio1;
        bool condition10 = condition9.y && condition9.x && condition8.y && condition8.x;
        float2 transformed1 = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
        int value16;

        if (!condition10)
        {
            float3 transformed2 = mul(float4(sum76.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio2 = transformed2.xy / transformed2.z;
            bool2 condition11 = ratio2 >= -1.0;
            bool2 condition12 = 1.0 >= ratio2;
            bool condition13 = condition12.y && condition12.x && condition11.y && condition11.x;

            transformed1 = condition13 ? mul(float4(sum76.yzx, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
            value16 = condition13 ? 1 : -1;
        }
        else
        {
            value16 = !condition10 ? -1 : 0;
        }

        bool condition14 = value16 >= 0;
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
        float2 product26 = value14 * value15 * 0.04 * (condition14 ? afAtlasTexture0Xy : 0.0);
        float vectorLength = length(product26);
        bool condition16 = 0.001 < vectorLength;
        float2 ratio3 = product26 / vectorLength;
        float value17 = min(vectorLength, 1.0);
        float value18 = sqrt(1.0 - value17 * value17);
        float product27 = ratio3.y * value17;
        float product28 = sum2.z * -(ratio3.x * -value17);

        sum2 = condition15 ? (condition16
            ? float3(sum2.x + sum2.z * product27, sum2.y + product28, 0.0 + sum2.z * value18) : sum2) : sum2;
    }

    float3 product29 = sum2 * input.texcoord6.y;
    float sum77 = product29.y + input.texcoord3.x;
    float sum78 = product29.z + input.texcoord3.y;
    float sum79 = product29.x + input.texcoord3.z;
    float3 sum80 = input.texcoord8.xyz * input.texcoord9.yzx - input.texcoord8.yzx * input.texcoord9.xyz;
    float3 sum81 = product.y * sum80 + (product.x * input.texcoord8.zxy + blended.y * input.texcoord9.zxy);

    if (!condition1)
    {
        float3 value32;

        if (input.texcoord4.w >= 2.0 || g_windQuality >= 2)
        {
            float product30 = max(sum81.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                * g_prevWindAnimationParams.global.z;
            bool condition17 = product30 != 0.0;
            float power3 = pow(abs(product30), g_prevWindAnimationParams.global.w);
            float sum82 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum83 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
            float sum84 = abs(sum82) * abs(sum82) * (3.0 - abs(sum82) * 2.0) - 0.5;
            float sum85 = abs(sum83) * abs(sum83) * (3.0 - abs(sum83) * 2.0) - 0.5;
            float sum86 = sum85 * 2.0;

            value32 = float3(g_windVector.xz
                * ((condition17 ? power3 : product30)
                * (g_prevWindAnimationParams.global.y * (sum86 * sum86 + sum84 * 2.0)
                + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + sum81.yx,
                sum81.z);
        }
        else
        {
            float3 value31;

            if (g_windQuality == 0)
            {
                float3 sum87 = input.normal0.z * sum80
                    + (input.normal0.x * input.texcoord8.zxy + input.normal0.y * input.texcoord9.zxy);
                float sum88 = frac(sum81.z + sum81.y + g_prevWindAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum90 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum89 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value19 = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                float sum91 = value19.z + (value19.y + value19.x);
                float sum92 = frac(g_prevWindAnimationParams.leaf1Tumble.x * 0.75 - sum91 + 0.5) * 2.0 - 1.0;
                float sum93 = frac(sum91 + g_prevWindAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum94 = abs(sum92) * abs(sum92) * (3.0 - abs(sum92) * 2.0) - 0.5;
                float sum95 = abs(sum93) * abs(sum93) * (3.0 - abs(sum93) * 2.0) - 0.5;
                float sum96 = sum94 * 2.0;
                float sum97 = sum95 * 2.0;
                float3 sum98 = dot((abs(sum88) * abs(sum88) * (3.0 - abs(sum88) * 2.0) - 0.5).xx,
                    g_prevWindAnimationParams.leaf1Ripple.y.xx) * sum87 * input.texcoord2.x + sum81
                    - input.position2.zxy;
                float vectorLength1 = length(sum98.yzx);
                float product31 = (sum96 * sum96 + sum97)
                    * (input.texcoord2.x * g_prevWindAnimationParams.leaf1Tumble.z);
                float value20 = sin(product31);
                float value21 = cos(product31);
                float sum99 = 1.0 - value21;
                float product32 = sum89.x * sum99;
                float product33 = sum90 * sum99;
                float2 product34 = sum89 * value20;
                float product35 = sum90 * value20;
                float product37 = product32 * sum90;
                float sum101 = product37 + product34.y;
                float2 product36 = product32 * sum89;
                float sum100 = product36.y + product35;
                float sum102 = product36.x + value21;
                float sum103 = product33 * sum90 + value21;
                float product38 = product33 * sum89.y;
                float sum104 = product38 - product34.x;
                float sum105 = product37 - product34.y;
                float sum106 = product36.y - product35;
                float sum107 = product38 + product34.x;
                float blended5 = lerp(value21, 1.0, sum89.y * sum89.y);
                float2 product39 = sum89 * g_windVector.zy;
                float2 product40 = sum89 * g_windVector.yx;
                float value22 = min(max(dot(g_windVector.xyz, float3(sum89.x, sum90, sum89.y)), -1.0), 1.0);
                float3 direction1 = normalize(float3(sum90 * g_windVector.z - product39.y, product40.x - sum90
                    * g_windVector.x, value22 + (product40.y - product39.x)));
                float value23 = sqrt(1.0 - abs(value22));
                float sum108 = ((0.074261 - abs(value22) * 0.0187293) * abs(value22) - 0.2121144) * abs(value22)
                    + 1.5707288;
                float sum109 = 3.1415927 - value23 * sum108 * 2.0;
                float product41 = ((sum108 * value23 + (value22 < -value22 ? sum109 : 0.0))
                    * g_prevWindAnimationParams.leaf1Tumble.w + (sum96 - sum97 * sum97)
                    * g_prevWindAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value24 = cos(product41);
                float2 product42 = direction1.xz * (1.0 - value24);
                float3 product43 = direction1 * sin(product41);
                float2 product44 = product42.x * direction1.yz;
                float2 sum110 = product44 + product43.zy;
                float2 sum111 = product42 * direction1.xz + value24;
                float product45 = product42.y * direction1.y;
                float sum112 = product45 - product43.x;
                float2 sum113 = product44 - product43.zy;
                float sum114 = product45 + product43.x;
                float blended6 = lerp(value24, 1.0, direction1.y * direction1.y);
                float dotProduct9 = dot(float3(sum102, sum105, sum100), float3(sum111.x, sum110.y, sum113.x));
                float dotProduct10 = dot(float3(sum102, sum100, sum105), float3(sum113.y, sum114, sum111.y));
                float dotProduct11 = dot(float3(sum102, sum105, sum100), float3(sum110.x, sum112, blended6));
                float dotProduct12 = dot(float3(sum101, sum103, sum104), float3(sum111.x, sum110.y, sum113.x));
                float dotProduct13 = dot(float3(sum101, sum104, sum103), float3(sum113.y, sum114, sum111.y));
                float dotProduct14 = dot(float3(sum101, sum103, sum104), float3(sum110.x, sum112, blended6));
                float dotProduct15 = dot(float3(sum106, sum107, blended5), float3(sum111.x, sum110.y, sum113.x));
                float3 sum115 = normalize(float3(dot(float3(dotProduct9, dotProduct10, dotProduct11), sum98.yzx),
                    dot(float3(dotProduct12, dotProduct13, dotProduct14), sum98.yzx),
                    dot(float3(dotProduct15, dot(float3(sum106, blended5, sum107), float3(sum113.y, sum114, sum111.y)),
                    dot(float3(sum106, sum107, blended5), float3(sum110.x, sum112, blended6))), sum98.yzx)))
                    * vectorLength1 + input.position2.xyz;
                float2 sum116 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product46 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum117 = input.texcoord3.y + input.texcoord3.x + g_prevWindAnimationParams.branch.x;
                float sum118 = sum117 + input.texcoord1.y;
                float sum119 = frac(sum118 + 0.5) * 2.0 - 1.0;
                float sum120 = frac(sum117 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum121 = frac(sum118 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum122 = abs(sum119) * abs(sum119) * (3.0 - abs(sum119) * 2.0) - 0.5;
                float sum123 = abs(sum120) * abs(sum120) * (3.0 - abs(sum120) * 2.0) - 0.5;
                float sum124 = abs(sum121) * abs(sum121) * (3.0 - abs(sum121) * 2.0) - 0.5;
                float sum125 = sum122 * 2.0;
                float sum126 = sum123 * 2.0;
                float sum127 = sum124 * 2.0;
                float product47 = sum127 * sum126;
                bool condition18 = product47 < 0.0;
                float value25 = condition18 ? -1.0 : 1.0;
                float value26 = condition18 ? -product47 : product47;
                float product48 = lerp(value26 * (value25 - sum126 * sum127) + product47, value25, value26)
                    * g_prevWindAnimationParams.branchTwitch.x;
                float sum128 = frac(sum117 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum129 = abs(sum128) * abs(sum128) * (3.0 - abs(sum128) * 2.0) - 0.5;
                float value27 = g_windBranchOscComplex ? product48 * (1.0 - g_windVector.w)
                    + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum125 : sum129 * 2.0 * sum125 + sum125;
                float3 blended7 = lerp(float3(value27 * (sum116.yx * input.texcoord1.x)
                    * g_prevWindAnimationParams.branch.y + sum115.zx, value27 * product46
                    * g_prevWindAnimationParams.branch.y + sum115.y), sum81, input.texcoord4.w * 0.5);
                float product49 = max(blended7.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                    * g_prevWindAnimationParams.global.z;
                bool condition19 = product49 != 0.0;
                float power4 = pow(abs(product49), g_prevWindAnimationParams.global.w);
                float sum130 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum131 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum132 = abs(sum130) * abs(sum130) * (3.0 - abs(sum130) * 2.0) - 0.5;
                float sum133 = abs(sum131) * abs(sum131) * (3.0 - abs(sum131) * 2.0) - 0.5;
                float sum134 = sum133 * 2.0;
                float2 sum135 = g_windVector.xz
                    * ((condition19 ? power4 : product49)
                    * (g_prevWindAnimationParams.global.y * (sum134 * sum134 + sum132 * 2.0)
                    + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + blended7.yx;

                value31 = length(blended7.yzx) * normalize(float3(sum135.x, blended7.z, sum135.y));
            }
            else
            {
                float2 sum136 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product50 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum137 = input.texcoord3.y + input.texcoord3.x + g_prevWindAnimationParams.branch.x;
                float sum138 = sum137 + input.texcoord1.y;
                float sum139 = frac(sum138 + 0.5) * 2.0 - 1.0;
                float sum140 = frac(sum137 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                    - 1.0;
                float sum141 = frac(sum138 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum142 = abs(sum139) * abs(sum139) * (3.0 - abs(sum139) * 2.0) - 0.5;
                float sum143 = abs(sum140) * abs(sum140) * (3.0 - abs(sum140) * 2.0) - 0.5;
                float sum144 = abs(sum141) * abs(sum141) * (3.0 - abs(sum141) * 2.0) - 0.5;
                float sum145 = sum142 * 2.0;
                float sum146 = sum143 * 2.0;
                float sum147 = sum144 * 2.0;
                float product51 = sum147 * sum146;
                bool condition20 = product51 < 0.0;
                float value28 = condition20 ? -1.0 : 1.0;
                float value29 = condition20 ? -product51 : product51;
                float product52 = lerp(value29 * (value28 - sum146 * sum147) + product51, value28, value29)
                    * g_prevWindAnimationParams.branchTwitch.x;
                float sum148 = frac(sum137 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum149 = abs(sum148) * abs(sum148) * (3.0 - abs(sum148) * 2.0) - 0.5;
                float value30 = g_windBranchOscComplex ? product52 * (1.0 - g_windVector.w)
                    + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum145 : sum149 * 2.0 * sum145 + sum145;
                float3 blended8 = lerp(float3(value30 * (sum136.yx * input.texcoord1.x)
                    * g_prevWindAnimationParams.branch.y + sum81.xy, value30 * product50
                    * g_prevWindAnimationParams.branch.y + sum81.z), sum81, input.texcoord4.w * 0.5);
                float product53 = max(blended8.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                    * g_prevWindAnimationParams.global.z;
                bool condition21 = product53 != 0.0;
                float power5 = pow(abs(product53), g_prevWindAnimationParams.global.w);
                float sum150 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum151 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum152 = abs(sum150) * abs(sum150) * (3.0 - abs(sum150) * 2.0) - 0.5;
                float sum153 = abs(sum151) * abs(sum151) * (3.0 - abs(sum151) * 2.0) - 0.5;
                float sum154 = sum153 * 2.0;
                float2 sum155 = g_windVector.xz
                    * ((condition21 ? power5 : product53)
                    * (g_prevWindAnimationParams.global.y * (sum154 * sum154 + sum152 * 2.0)
                    + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + blended8.yx;

                value31 = length(blended8.yzx) * normalize(float3(sum155.x, blended8.z, sum155.y));
            }

            value32 = value31.xzy;
        }

        sum81 = lerp(sum81, value32.yxz, input.texcoord9.y * input.texcoord9.y);
    }

    if (!condition7)
    {
        float value34, value33;

        if (g_modelType == 0)
        {
            value34 = 1.0 - saturate(sum81.z * input.texcoord6.y * 0.1);
            value33 = g_forceFactor * 0.2;
        }
        else
        {
            value34 = 1.0;
            value33 = g_forceFactor;
        }

        float3 sum156 = (1 < g_forceAnimationType ? 0.0 : product1.y * sum80
            + (product1.x * input.texcoord8.zxy + input.position2.y * input.texcoord9.zxy)) + input.texcoord3.zxy;
        float3 transformed3 = mul(float4(sum156.yzx, 1.0), g_afCascadeHistory0[0].cullMatrix).xyw;
        float2 ratio4 = transformed3.xy / transformed3.z;
        bool2 condition22 = ratio4 >= -1.0;
        bool2 condition23 = 1.0 >= ratio4;
        bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
        float2 transformed4 = mul(float4(sum156.yzx, 1.0), g_afCascadeHistory0[0].textureMatrix).xy;
        int value35;

        if (!condition24)
        {
            float3 transformed5 = mul(float4(sum156.yzx, 1.0), g_afCascadeHistory0[1].cullMatrix).xyw;
            float2 ratio5 = transformed5.xy / transformed5.z;
            bool2 condition25 = ratio5 >= -1.0;
            bool2 condition26 = 1.0 >= ratio5;
            bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;

            transformed4 = condition27 ? mul(float4(sum156.yzx, 1.0), g_afCascadeHistory0[1].textureMatrix).xy
                : transformed4;
            value35 = condition27 ? 1 : -1;
        }
        else
        {
            value35 = !condition24 ? -1 : 0;
        }

        bool condition28 = value35 >= 0;
        float2 afAtlasTexturePrevFrame0Xy;

        if (condition28)
        {
            afAtlasTexturePrevFrame0Xy = tex2Dlod(g_afAtlasSamplerPrevFrame0Sampler, float4(transformed4, 0.0, 0.0)).xy;
        }
        else
        {
            afAtlasTexturePrevFrame0Xy = 0.0;
        }

        bool condition29 = 0.0 != (condition28 ? 1.0 : 0.0) * g_afElementsMask[0];
        float2 product54 = value33 * value34 * 0.04 * (condition28 ? afAtlasTexturePrevFrame0Xy : 0.0);
        float vectorLength2 = length(product54);
        bool condition30 = 0.001 < vectorLength2;
        float2 ratio6 = product54 / vectorLength2;
        float value36 = min(vectorLength2, 1.0);
        float value37 = sqrt(1.0 - value36 * value36);
        float product55 = ratio6.y * value36;
        float product56 = -(ratio6.x * -value36) * sum81.z;

        sum81 = condition29 ? (condition30
            ? float3(sum81.x + product55 * sum81.z, sum81.y + product56, 0.0 + value37 * sum81.z) : sum81) : sum81;
    }

    float3 product57 = sum81 * input.texcoord6.y;
    float sum157 = input.texcoord7.w * 5.0 - 4.0;
    float sum158 = 0.5 - input.texcoord7.w;
    float3 sum159 = input.tangent0.z * sum
        + (input.tangent0.x * input.texcoord4.zxy + input.tangent0.y * input.texcoord5.zxy);

    output.sv_position0 = mul(float4(float3(sum77, sum78, sum79), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(input.texcoord7.xyz, input.texcoord5.w);
    output.texcoord0 = float3(input.texcoord0, saturate(input.texcoord4.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, input.texcoord4.w * 0.5);
    output.color1 = float2(max(sum158 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum157) / (1.0 - sum157), 0.0));
    output.texcoord2 = float4(sum77, sum78, sum79, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum159.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum159 - sum159.zxy * sum1 : 0.0;
    output.texcoord5 = mul(float4(float3(product57.y + input.texcoord3.x, product57.z + input.texcoord3.y, product57.x
        + input.texcoord3.z), 1.0), g_reprojectionMat).xyw;
    output.texcoord7 = input.texcoord5.xyz;

    return output;
}

PS_OUTPUT_1 fxo_entry12(VS_OUTPUT_2 input, bool input10 : SV_IsFrontFace, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float3 value = g_mirrorFaceNormal ? (input10 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);
    float value1;
    float2 sum;

    if (g_normalMapEnabled)
    {
        sum = tex2D(normalSamplerLeavesSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
        value1 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        value1 = 0.0;
        sum = 0.0;
    }

    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float3 product = specularMapSample.yzw * g_materialUsage.xxw;
    float product1 = specularMapSample.x * input.texcoord2.w;

    output.sv_target0 = float4(product.yxz, 0.011764707);
    output.sv_target1 = float4((g_normalMapEnabled ? value1 * value
        + (sum.y * input.texcoord3 + sum.x * input.texcoord4) : value) * 0.5 + 0.5, 1.0 - input.texcoord2.w
        * specularMapSample.x);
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

VS_OUTPUT_1 fxo_entry13(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float ratio = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y;
    float2 product = ratio * blended.xz;
    float3 sum2 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);
    bool condition = g_windQuality >= 3;

    if (!(condition || 0.0 >= g_windVector.w))
    {
        float3 value13;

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

            value13 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value12;

            if (g_windQuality == 0)
            {
                float sum8 = frac(sum2.z + sum2.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum10 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum9 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                float sum11 = value.z + (value.y + value.x);
                float sum12 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum11 + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum11 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum16 = sum14 * 2.0;
                float sum17 = sum15 * 2.0;
                float3 sum18 = sum1 * dot((abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum2 - input.position2.zxy;
                float product2 = (sum16 * sum16 + sum17) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product2);
                float value2 = cos(product2);
                float sum19 = 1.0 - value2;
                float product3 = sum9.x * sum19;
                float product4 = sum10 * sum19;
                float2 product5 = sum9 * value1;
                float product6 = sum10 * value1;
                float product8 = product3 * sum10;
                float sum21 = product8 + product5.y;
                float2 product7 = product3 * sum9;
                float sum20 = product7.y + product6;
                float sum22 = product7.x + value2;
                float sum23 = product4 * sum10 + value2;
                float product9 = product4 * sum9.y;
                float sum24 = product9 - product5.x;
                float sum25 = product8 - product5.y;
                float sum26 = product7.y - product6;
                float sum27 = product9 + product5.x;
                float blended1 = lerp(value2, 1.0, sum9.y * sum9.y);
                float2 product10 = sum9 * g_windVector.zy;
                float2 product11 = sum9 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum9.x, sum10, sum9.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum10 * g_windVector.z - product10.y, product11.x - sum10
                    * g_windVector.x, value3 + (product11.y - product10.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum28 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum29 = 3.1415927 - value4 * sum28 * 2.0;
                float product12 = ((sum28 * value4 + (value3 < -value3 ? sum29 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum16 - sum17 * sum17)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product12);
                float2 product13 = direction.xz * (1.0 - value5);
                float3 product14 = direction * sin(product12);
                float2 product15 = product13.x * direction.yz;
                float2 sum30 = product15 + product14.zy;
                float2 sum31 = product13 * direction.xz + value5;
                float product16 = product13.y * direction.y;
                float sum32 = product16 - product14.x;
                float2 sum33 = product15 - product14.zy;
                float sum34 = product16 + product14.x;
                float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum22, sum25, sum20), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct1 = dot(float3(sum22, sum20, sum25), float3(sum33.y, sum34, sum31.y));
                float dotProduct2 = dot(float3(sum22, sum25, sum20), float3(sum30.x, sum32, blended2));
                float dotProduct3 = dot(float3(sum21, sum23, sum24), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct4 = dot(float3(sum21, sum24, sum23), float3(sum33.y, sum34, sum31.y));
                float dotProduct5 = dot(float3(sum21, sum23, sum24), float3(sum30.x, sum32, blended2));
                float dotProduct6 = dot(float3(sum26, sum27, blended1), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct7 = dot(float3(sum26, blended1, sum27), float3(sum33.y, sum34, sum31.y));
                float dotProduct8 = dot(float3(sum26, sum27, blended1), float3(sum30.x, sum32, blended2));
                float3 sum35 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum18.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum18.yzx),
                    dot(float3(dotProduct6, dotProduct7, dotProduct8), sum18.yzx))) * length(sum18.yzx)
                    + input.position2.xyz;
                float2 sum36 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product17 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum37 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum38 = sum37 + input.texcoord1.y;
                float sum39 = frac(sum38 + 0.5) * 2.0 - 1.0;
                float sum40 = frac(sum37 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum42 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = sum42 * 2.0;
                float sum46 = sum43 * 2.0;
                float sum47 = sum44 * 2.0;
                float product18 = sum47 * sum46;
                bool condition2 = product18 < 0.0;
                float value6 = condition2 ? -1.0 : 1.0;
                float value7 = condition2 ? -product18 : product18;
                float product19 = lerp(value7 * (value6 - sum46 * sum47) + product18, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum48 = frac(sum37 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum49 = abs(sum48) * abs(sum48) * (3.0 - abs(sum48) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum45 : sum49 * 2.0 * sum45 + sum45;
                float3 blended3 = lerp(float3(value8 * (sum36.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum35.zx, value8 * product17 * g_windAnimationParams.branch.y + sum35.y), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product20 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product20 != 0.0;
                float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                float sum50 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum51 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                float sum54 = sum53 * 2.0;
                float2 sum55 = g_windVector.xz
                    * ((condition3 ? power1 : product20)
                    * (g_windAnimationParams.global.y * (sum54 * sum54 + sum52 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                value12 = length(blended3.yzx) * normalize(float3(sum55.x, blended3.z, sum55.y));
                sum1 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum1.yzx),
                    dot(float3(dotProduct, dotProduct1, dotProduct2), sum1.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum1.yzx));
            }
            else
            {
                float2 sum56 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product21 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum57 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum58 = sum57 + input.texcoord1.y;
                float sum59 = frac(sum58 + 0.5) * 2.0 - 1.0;
                float sum60 = frac(sum57 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = sum62 * 2.0;
                float sum66 = sum63 * 2.0;
                float sum67 = sum64 * 2.0;
                float product22 = sum67 * sum66;
                bool condition4 = product22 < 0.0;
                float value9 = condition4 ? -1.0 : 1.0;
                float value10 = condition4 ? -product22 : product22;
                float product23 = lerp(value10 * (value9 - sum66 * sum67) + product22, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum68 = frac(sum57 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum69 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product23 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum65 : sum69 * 2.0 * sum65 + sum65;
                float3 blended4 = lerp(float3(value11 * (sum56.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value11 * product21 * g_windAnimationParams.branch.y + sum2.z), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product24 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product24 != 0.0;
                float power2 = pow(abs(product24), g_windAnimationParams.global.w);
                float sum70 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum71 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum72 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum74 = sum73 * 2.0;
                float2 sum75 = g_windVector.xz
                    * ((condition5 ? power2 : product24)
                    * (g_windAnimationParams.global.y * (sum74 * sum74 + sum72 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                value12 = length(blended4.yzx) * normalize(float3(sum75.x, blended4.z, sum75.y));
            }

            value13 = value12.xzy;
        }

        sum2 = lerp(sum2, value13.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }

    if (!(condition || g_forceFieldMode < 2))
    {
        float2 product25 = ratio * input.position2.xz;
        float value15, value14;

        if (g_modelType == 0)
        {
            value15 = 1.0 - saturate(sum2.z * g_instances[0].scale_ndist.y * 0.1);
            value14 = g_forceFactor * 0.2;
        }
        else
        {
            value15 = 1.0;
            value14 = g_forceFactor;
        }

        float3 sum76 = (1 < g_forceAnimationType ? 0.0 : product25.y * sum
            + (product25.x * g_instances[0].right_lod.zxy + input.position2.y * g_instances[0].up_opacity.zxy))
            + g_instances[0].pos.zxy;
        float3 transformed = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio1 = transformed.xy / transformed.z;
        bool2 condition6 = ratio1 >= -1.0;
        bool2 condition7 = 1.0 >= ratio1;
        bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
        float2 transformed1 = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
        int value16;

        if (!condition8)
        {
            float3 transformed2 = mul(float4(sum76.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio2 = transformed2.xy / transformed2.z;
            bool2 condition9 = ratio2 >= -1.0;
            bool2 condition10 = 1.0 >= ratio2;
            bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;

            transformed1 = condition11 ? mul(float4(sum76.yzx, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
            value16 = condition11 ? 1 : -1;
        }
        else
        {
            value16 = !condition8 ? -1 : 0;
        }

        bool condition12 = value16 >= 0;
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
        float2 product26 = value14 * value15 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
        float vectorLength = length(product26);
        bool condition14 = 0.001 < vectorLength;
        float2 ratio3 = product26 / vectorLength;
        float value17 = min(vectorLength, 1.0);
        float value18 = sqrt(1.0 - value17 * value17);
        float product27 = ratio3.y * value17;
        float product28 = -(ratio3.x * -value17) * sum2.z;

        sum2 = condition13 ? (condition14
            ? float3(sum2.x + product27 * sum2.z, sum2.y + product28, 0.0 + value18 * sum2.z) : sum2) : sum2;
    }

    float3 sum77 = sum2 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float4 transformed3 = mul(float4(sum77.yzx, 1.0), g_jitteredViewProjMat);

    output.sv_position0 = transformed3;
    output.texcoord0 = float4(input.texcoord0, saturate(g_instances[0].right_lod.w - 2.0), transformed3.w);
    output.texcoord1 = sum77.yzx;
    output.texcoord2 = sum1.yzx;

    return output;
}

PS_OUTPUT fxo_entry14(VS_OUTPUT_1 input, uniform bool GbufferDepthClip)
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

    if (tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy).w * (1.0 - input.texcoord0.z) - g_alphaThreshold < 0.0)
    {
        discard;
    }

    return output;
}

VS_OUTPUT_2 fxo_entry15(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float ratio = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y;
    float2 product = ratio * blended.xz;
    float3 sum2 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);
    bool condition = g_windQuality >= 3;
    float3 value14;

    if (!(condition || 0.0 >= g_windVector.w))
    {
        float3 value13;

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

            value13 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value12;

            if (g_windQuality == 0)
            {
                float sum8 = frac(sum2.z + sum2.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum10 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum9 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                float sum11 = value.z + (value.y + value.x);
                float sum12 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum11 + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum11 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum16 = sum14 * 2.0;
                float sum17 = sum15 * 2.0;
                float3 sum18 = sum1 * dot((abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum2 - input.position2.zxy;
                float product2 = (sum16 * sum16 + sum17) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product2);
                float value2 = cos(product2);
                float sum19 = 1.0 - value2;
                float product3 = sum9.x * sum19;
                float product4 = sum10 * sum19;
                float2 product5 = sum9 * value1;
                float product6 = sum10 * value1;
                float product8 = product3 * sum10;
                float sum21 = product8 + product5.y;
                float2 product7 = product3 * sum9;
                float sum20 = product7.y + product6;
                float sum22 = product7.x + value2;
                float sum23 = product4 * sum10 + value2;
                float product9 = product4 * sum9.y;
                float sum24 = product9 - product5.x;
                float sum25 = product8 - product5.y;
                float sum26 = product7.y - product6;
                float sum27 = product9 + product5.x;
                float blended1 = lerp(value2, 1.0, sum9.y * sum9.y);
                float2 product10 = sum9 * g_windVector.zy;
                float2 product11 = sum9 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum9.x, sum10, sum9.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum10 * g_windVector.z - product10.y, product11.x - sum10
                    * g_windVector.x, value3 + (product11.y - product10.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum28 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum29 = 3.1415927 - value4 * sum28 * 2.0;
                float product12 = ((sum28 * value4 + (value3 < -value3 ? sum29 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum16 - sum17 * sum17)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product12);
                float2 product13 = direction.xz * (1.0 - value5);
                float3 product14 = direction * sin(product12);
                float2 product15 = product13.x * direction.yz;
                float2 sum30 = product15 + product14.zy;
                float2 sum31 = product13 * direction.xz + value5;
                float product16 = product13.y * direction.y;
                float sum32 = product16 - product14.x;
                float2 sum33 = product15 - product14.zy;
                float sum34 = product16 + product14.x;
                float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum22, sum25, sum20), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct1 = dot(float3(sum22, sum20, sum25), float3(sum33.y, sum34, sum31.y));
                float dotProduct2 = dot(float3(sum22, sum25, sum20), float3(sum30.x, sum32, blended2));
                float dotProduct3 = dot(float3(sum21, sum23, sum24), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct4 = dot(float3(sum21, sum24, sum23), float3(sum33.y, sum34, sum31.y));
                float dotProduct5 = dot(float3(sum21, sum23, sum24), float3(sum30.x, sum32, blended2));
                float dotProduct6 = dot(float3(sum26, sum27, blended1), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct7 = dot(float3(sum26, blended1, sum27), float3(sum33.y, sum34, sum31.y));
                float dotProduct8 = dot(float3(sum26, sum27, blended1), float3(sum30.x, sum32, blended2));
                float3 sum35 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum18.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum18.yzx),
                    dot(float3(dotProduct6, dotProduct7, dotProduct8), sum18.yzx))) * length(sum18.yzx)
                    + input.position2.xyz;
                float2 sum36 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product17 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum37 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum38 = sum37 + input.texcoord1.y;
                float sum39 = frac(sum38 + 0.5) * 2.0 - 1.0;
                float sum40 = frac(sum37 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum42 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = sum42 * 2.0;
                float sum46 = sum43 * 2.0;
                float sum47 = sum44 * 2.0;
                float product18 = sum47 * sum46;
                bool condition2 = product18 < 0.0;
                float value6 = condition2 ? -1.0 : 1.0;
                float value7 = condition2 ? -product18 : product18;
                float product19 = lerp(value7 * (value6 - sum46 * sum47) + product18, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum48 = frac(sum37 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum49 = abs(sum48) * abs(sum48) * (3.0 - abs(sum48) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum45 : sum49 * 2.0 * sum45 + sum45;
                float3 blended3 = lerp(float3(value8 * (sum36.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum35.zx, value8 * product17 * g_windAnimationParams.branch.y + sum35.y), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product20 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product20 != 0.0;
                float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                float sum50 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum51 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                float sum54 = sum53 * 2.0;
                float2 sum55 = g_windVector.xz
                    * ((condition3 ? power1 : product20)
                    * (g_windAnimationParams.global.y * (sum54 * sum54 + sum52 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                sum1 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum1.yzx),
                    dot(float3(dotProduct, dotProduct1, dotProduct2), sum1.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum1.yzx));
                value12 = length(blended3.yzx) * normalize(float3(sum55.x, blended3.z, sum55.y));
            }
            else
            {
                float2 sum56 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product21 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum57 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum58 = sum57 + input.texcoord1.y;
                float sum59 = frac(sum58 + 0.5) * 2.0 - 1.0;
                float sum60 = frac(sum57 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = sum62 * 2.0;
                float sum66 = sum63 * 2.0;
                float sum67 = sum64 * 2.0;
                float product22 = sum67 * sum66;
                bool condition4 = product22 < 0.0;
                float value9 = condition4 ? -1.0 : 1.0;
                float value10 = condition4 ? -product22 : product22;
                float product23 = lerp(value10 * (value9 - sum66 * sum67) + product22, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum68 = frac(sum57 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum69 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product23 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum65 : sum69 * 2.0 * sum65 + sum65;
                float3 blended4 = lerp(float3(value11 * (sum56.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value11 * product21 * g_windAnimationParams.branch.y + sum2.z), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product24 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product24 != 0.0;
                float power2 = pow(abs(product24), g_windAnimationParams.global.w);
                float sum70 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum71 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum72 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum74 = sum73 * 2.0;
                float2 sum75 = g_windVector.xz
                    * ((condition5 ? power2 : product24)
                    * (g_windAnimationParams.global.y * (sum74 * sum74 + sum72 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                value12 = length(blended4.yzx) * normalize(float3(sum75.x, blended4.z, sum75.y));
            }

            value13 = value12.xzy;
        }

        value14 = lerp(sum2, value13.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    else
    {
        value14 = sum2;
    }

    if (!(condition || g_forceFieldMode < 2))
    {
        float2 product25 = ratio * input.position2.xz;
        float value16, value15;

        if (g_modelType == 0)
        {
            value16 = 1.0 - saturate(value14.z * g_instances[0].scale_ndist.y * 0.1);
            value15 = g_forceFactor * 0.2;
        }
        else
        {
            value16 = 1.0;
            value15 = g_forceFactor;
        }

        float3 sum76 = (1 < g_forceAnimationType ? 0.0 : product25.y * sum
            + (product25.x * g_instances[0].right_lod.zxy + input.position2.y * g_instances[0].up_opacity.zxy))
            + g_instances[0].pos.zxy;
        float3 transformed = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio1 = transformed.xy / transformed.z;
        bool2 condition6 = ratio1 >= -1.0;
        bool2 condition7 = 1.0 >= ratio1;
        bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
        float2 transformed1 = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
        int value17;

        if (!condition8)
        {
            float3 transformed2 = mul(float4(sum76.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio2 = transformed2.xy / transformed2.z;
            bool2 condition9 = ratio2 >= -1.0;
            bool2 condition10 = 1.0 >= ratio2;
            bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;

            transformed1 = condition11 ? mul(float4(sum76.yzx, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
            value17 = condition11 ? 1 : -1;
        }
        else
        {
            value17 = !condition8 ? -1 : 0;
        }

        bool condition12 = value17 >= 0;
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
        float2 product26 = value15 * value16 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
        float vectorLength = length(product26);
        bool condition14 = 0.001 < vectorLength;
        float2 ratio3 = product26 / vectorLength;
        float value18 = min(vectorLength, 1.0);
        float value19 = sqrt(1.0 - value18 * value18);
        float product27 = ratio3.y * value18;
        float product28 = value14.z * -(ratio3.x * -value18);

        value14 = condition13 ? (condition14
            ? float3(value14.x + product27 * value14.z, value14.y + product28, 0.0 + value14.z * value19) : value14)
            : value14;
    }

    float3 sum77 = value14 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float3 sum78 = sum2 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float sum79 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum80 = 0.5 - g_instances[0].tint.w;
    float3 sum81 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);
    float value20;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed3 = mul(float4(sum78.yzx, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed3.xy, 0.0, 0.0));
        bool condition15 = asmDistantIndexTextureSample.w != 0.0;
        float2 product29 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy;

        value20 = condition15 ? (transformed3.z
            + asmDistantIndexTextureSample.z < tex2Dlod(g_asmDepthAtlasSamplerPointSampler,
            float4(product29 * transformed3.xy + asmDistantIndexTextureSample.xy, 0.0, 0.0)).x ? 1.0 : 0.0) : 1.0;
    }
    else
    {
        value20 = 1.0;
    }

    output.sv_position0 = mul(float4(sum77.yzx, 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_instances[0].tint.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, value20);
    output.color1 = float2(max(sum80 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum79) / (1.0 - sum79), 0.0));
    output.texcoord2 = float4(sum77.yzx, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum81.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum81 - sum81.zxy * sum1 : 0.0;
    output.texcoord5 = sum78.yzx;
    output.texcoord7 = g_instances[0].up_opacity.xyz;

    return output;
}

PS_OUTPUT fxo_entry16(VS_OUTPUT_2 input, bool input10 : SV_IsFrontFace)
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
    float3 value1 = g_mirrorFaceNormal ? (input10 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float4 product3 = value1.yzzx * value1.xyzz;
    float3 product4 = g_sh9[6].xyz * (value1.x * value1.x - value1.y * value1.y);
    float sum1 = product4.x + dot(g_sh9[3], product3);
    float sum2 = product4.y + dot(g_sh9[4], product3);
    float sum3 = product4.z + dot(g_sh9[5], product3);
    float dotProduct = dot(g_sh9[0].wyz, value1);
    float dotProduct1 = dot(g_sh9[1].wyz, value1);
    float dotProduct2 = dot(g_sh9[2].wyz, value1);
    float sum4 = sum1 + (dotProduct + g_sh9[0].x);
    float sum5 = sum2 + (dotProduct1 + g_sh9[1].x);
    float sum6 = sum3 + (dotProduct2 + g_sh9[2].x);
    float value2 = max(sum1 + (g_sh9[0].x - dotProduct), 0.0001);
    float value3 = max(sum2 + (g_sh9[1].x - dotProduct1), 0.0001);
    float value4 = max(sum3 + (g_sh9[2].x - dotProduct2), 0.0001);
    float product5 = input.texcoord2.w * input.texcoord2.w;
    float3 direction = normalize(g_cameraPos.xyz - input.texcoord2.xyz);
    float factor = saturate(dot(direction, g_sunLight.m_dir));
    float product6 = factor * factor;
    float dotProduct3 = dot(value1, -g_sunLight.m_dir);
    float factor1 = saturate(tex2Dlod(g_EnvBRDFLutSampler,
        float4(float2(1.0 - product1.x * product1.x, abs(dot(direction, value1))), 0.0, 0.0)).z);
    float sum7 = power.x * (max(sum4, 0.0001) * input.texcoord2.w * g_sunLight.m_ambientTint.x) * factor1 + product2.x
        * value2 * product5;
    float sum8 = power.y * (max(sum5, 0.0001) * input.texcoord2.w * g_sunLight.m_ambientTint.y) * factor1 + product2.y
        * value3 * product5;
    float sum9 = power.z * (max(sum6, 0.0001) * input.texcoord2.w * g_sunLight.m_ambientTint.z) * factor1 + product2.z
        * value4 * product5;
    float product7 = ratio.x * ratio.x;
    float2 product8 = ratio.yz * (ratio.yz * float2(0.8, 0.6));
    float2 product9 = product1.y * product8;
    float product10 = product7 * 0.3183099;
    float2 product11 = product8 * 0.3183099;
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

VS_OUTPUT_2 fxo_entry17(VS_INPUT input, uniform bool WriteGBufferVelocity)
{
    VS_OUTPUT_2 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y * g_instances[0].up_opacity.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float ratio = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y;
    float2 product = ratio * blended.xz;
    float3 sum2 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);
    bool condition = g_windQuality >= 3;
    bool condition1 = condition || 0.0 >= g_windVector.w;
    float3 value13, value15;

    if (!condition1)
    {
        float3 value14;

        if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
        {
            float product2 = max(sum2.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                * g_windAnimationParams.global.z;
            bool condition2 = product2 != 0.0;
            float power = pow(abs(product2), g_windAnimationParams.global.w);
            float sum4 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
            float sum5 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
            float sum6 = abs(sum4) * abs(sum4) * (3.0 - abs(sum4) * 2.0) - 0.5;
            float sum7 = abs(sum5) * abs(sum5) * (3.0 - abs(sum5) * 2.0) - 0.5;
            float sum8 = sum7 * 2.0;

            value13 = sum1;
            value14 = float3(g_windVector.xz
                * ((condition2 ? power : product2)
                * (g_windAnimationParams.global.y * (sum8 * sum8 + sum6 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value12;

            if (g_windQuality == 0)
            {
                float sum9 = frac(sum2.z + sum2.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum11 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum10 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                float sum12 = value.z + (value.y + value.x);
                float sum13 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum12 + 0.5) * 2.0 - 1.0;
                float sum14 = frac(sum12 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum16 = abs(sum14) * abs(sum14) * (3.0 - abs(sum14) * 2.0) - 0.5;
                float sum17 = sum15 * 2.0;
                float sum18 = sum16 * 2.0;
                float3 sum19 = sum1 * dot((abs(sum9) * abs(sum9) * (3.0 - abs(sum9) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum2 - input.position2.zxy;
                float product3 = (sum17 * sum17 + sum18) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product3);
                float value2 = cos(product3);
                float sum20 = 1.0 - value2;
                float product4 = sum10.x * sum20;
                float product5 = sum11 * sum20;
                float2 product6 = sum10 * value1;
                float product7 = sum11 * value1;
                float product9 = product4 * sum11;
                float sum22 = product9 + product6.y;
                float2 product8 = product4 * sum10;
                float sum21 = product8.y + product7;
                float sum23 = product8.x + value2;
                float sum24 = product5 * sum11 + value2;
                float product10 = product5 * sum10.y;
                float sum25 = product10 - product6.x;
                float sum26 = product9 - product6.y;
                float sum27 = product8.y - product7;
                float sum28 = product10 + product6.x;
                float blended1 = lerp(value2, 1.0, sum10.y * sum10.y);
                float2 product11 = sum10 * g_windVector.zy;
                float2 product12 = sum10 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum10.x, sum11, sum10.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum11 * g_windVector.z - product11.y, product12.x - sum11
                    * g_windVector.x, value3 + (product12.y - product11.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum29 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum30 = 3.1415927 - value4 * sum29 * 2.0;
                float product13 = ((sum29 * value4 + (value3 < -value3 ? sum30 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum17 - sum18 * sum18)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product13);
                float2 product14 = direction.xz * (1.0 - value5);
                float3 product15 = direction * sin(product13);
                float2 product16 = product14.x * direction.yz;
                float2 sum31 = product16 + product15.zy;
                float2 sum32 = product14 * direction.xz + value5;
                float product17 = product14.y * direction.y;
                float sum33 = product17 - product15.x;
                float2 sum34 = product16 - product15.zy;
                float sum35 = product17 + product15.x;
                float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum23, sum26, sum21), float3(sum32.x, sum31.y, sum34.x));
                float dotProduct1 = dot(float3(sum23, sum21, sum26), float3(sum34.y, sum35, sum32.y));
                float dotProduct2 = dot(float3(sum23, sum26, sum21), float3(sum31.x, sum33, blended2));
                float dotProduct3 = dot(float3(sum22, sum24, sum25), float3(sum32.x, sum31.y, sum34.x));
                float dotProduct4 = dot(float3(sum22, sum25, sum24), float3(sum34.y, sum35, sum32.y));
                float dotProduct5 = dot(float3(sum22, sum24, sum25), float3(sum31.x, sum33, blended2));
                float dotProduct6 = dot(float3(sum27, sum28, blended1), float3(sum32.x, sum31.y, sum34.x));
                float dotProduct7 = dot(float3(sum27, blended1, sum28), float3(sum34.y, sum35, sum32.y));
                float dotProduct8 = dot(float3(sum27, sum28, blended1), float3(sum31.x, sum33, blended2));
                float3 sum36 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum19.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum19.yzx),
                    dot(float3(dotProduct6, dotProduct7, dotProduct8), sum19.yzx))) * length(sum19.yzx)
                    + input.position2.xyz;
                float2 sum37 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product18 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum38 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum39 = sum38 + input.texcoord1.y;
                float sum40 = frac(sum39 + 0.5) * 2.0 - 1.0;
                float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum42 = frac(sum39 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = abs(sum42) * abs(sum42) * (3.0 - abs(sum42) * 2.0) - 0.5;
                float sum46 = sum43 * 2.0;
                float sum47 = sum44 * 2.0;
                float sum48 = sum45 * 2.0;
                float product19 = sum48 * sum47;
                bool condition3 = product19 < 0.0;
                float value6 = condition3 ? -1.0 : 1.0;
                float value7 = condition3 ? -product19 : product19;
                float product20 = lerp(value7 * (value6 - sum47 * sum48) + product19, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum49 = frac(sum38 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum50 = abs(sum49) * abs(sum49) * (3.0 - abs(sum49) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product20 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum46 : sum50 * 2.0 * sum46 + sum46;
                float3 blended3 = lerp(float3(value8 * (sum37.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum36.zx, value8 * product18 * g_windAnimationParams.branch.y + sum36.y), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product21 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition4 = product21 != 0.0;
                float power1 = pow(abs(product21), g_windAnimationParams.global.w);
                float sum51 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum52 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                float sum54 = abs(sum52) * abs(sum52) * (3.0 - abs(sum52) * 2.0) - 0.5;
                float sum55 = sum54 * 2.0;
                float2 sum56 = g_windVector.xz
                    * ((condition4 ? power1 : product21)
                    * (g_windAnimationParams.global.y * (sum55 * sum55 + sum53 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                value12 = length(blended3.yzx) * normalize(float3(sum56.x, blended3.z, sum56.y));
                value13 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum1.yzx),
                    dot(float3(dotProduct, dotProduct1, dotProduct2), sum1.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum1.yzx));
            }
            else
            {
                float2 sum57 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product22 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum58 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                float sum59 = sum58 + input.texcoord1.y;
                float sum60 = frac(sum59 + 0.5) * 2.0 - 1.0;
                float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum62 = frac(sum59 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = abs(sum62) * abs(sum62) * (3.0 - abs(sum62) * 2.0) - 0.5;
                float sum66 = sum63 * 2.0;
                float sum67 = sum64 * 2.0;
                float sum68 = sum65 * 2.0;
                float product23 = sum68 * sum67;
                bool condition5 = product23 < 0.0;
                float value9 = condition5 ? -1.0 : 1.0;
                float value10 = condition5 ? -product23 : product23;
                float product24 = lerp(value10 * (value9 - sum67 * sum68) + product23, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum69 = frac(sum58 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum70 = abs(sum69) * abs(sum69) * (3.0 - abs(sum69) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product24 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum66 : sum70 * 2.0 * sum66 + sum66;
                float3 blended4 = lerp(float3(value11 * (sum57.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum2.xy, value11 * product22 * g_windAnimationParams.branch.y + sum2.z), sum2,
                    g_instances[0].right_lod.w * 0.5);
                float product25 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition6 = product25 != 0.0;
                float power2 = pow(abs(product25), g_windAnimationParams.global.w);
                float sum71 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum72 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum74 = abs(sum72) * abs(sum72) * (3.0 - abs(sum72) * 2.0) - 0.5;
                float sum75 = sum74 * 2.0;
                float2 sum76 = g_windVector.xz
                    * ((condition6 ? power2 : product25)
                    * (g_windAnimationParams.global.y * (sum75 * sum75 + sum73 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                value12 = length(blended4.yzx) * normalize(float3(sum76.x, blended4.z, sum76.y));
                value13 = sum1;
            }

            value14 = value12.xzy;
        }

        value15 = lerp(sum2, value14.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
    }
    else
    {
        value13 = sum1;
        value15 = sum2;
    }

    bool condition7 = condition || g_forceFieldMode < 2;
    float sum153 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum154 = 0.5 - g_instances[0].tint.w;
    float3 sum155 = input.tangent0.z * sum
        + (input.tangent0.x * g_instances[0].right_lod.zxy + input.tangent0.y * g_instances[0].up_opacity.zxy);

    output.color0 = float4(g_instances[0].tint.xyz, g_instances[0].up_opacity.w);
    output.texcoord0 = float3(input.texcoord0, saturate(g_instances[0].right_lod.w - 2.0));
    output.texcoord1 = float4(value13.yzx, g_instances[0].right_lod.w * 0.5);
    output.color1 = float2(max(sum154 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum153) / (1.0 - sum153), 0.0));
    output.texcoord3 = g_normalMapEnabled ? sum155.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? value13.zxy * sum155 - sum155.zxy * value13 : 0.0;
    output.texcoord7 = g_instances[0].up_opacity.xyz;

    float3 sum3;

    if (WriteGBufferVelocity)
    {
        float2 product1 = ratio * input.position2.xz;

        sum3 = product1.y * sum + (product1.x * g_instances[0].right_lod.zxy + input.position2.y
            * g_instances[0].up_opacity.zxy);

        if (!condition1)
        {
            float3 value34;

            if (g_windQuality >= 2 || g_instances[0].right_lod.w >= 2.0)
            {
                float product30 = max(sum2.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                    * g_prevWindAnimationParams.global.z;
                bool condition17 = product30 != 0.0;
                float power3 = pow(abs(product30), g_prevWindAnimationParams.global.w);
                float sum79 = frac(g_instances[0].pos.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum80 = frac(g_prevWindAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                float sum81 = abs(sum79) * abs(sum79) * (3.0 - abs(sum79) * 2.0) - 0.5;
                float sum82 = abs(sum80) * abs(sum80) * (3.0 - abs(sum80) * 2.0) - 0.5;
                float sum83 = sum82 * 2.0;

                value34 = float3(g_windVector.xz
                    * ((condition17 ? power3 : product30)
                    * (g_prevWindAnimationParams.global.y * (sum83 * sum83 + sum81 * 2.0)
                    + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z)) + sum2.yx,
                    sum2.z);
            }
            else
            {
                float3 value33;

                if (g_windQuality == 0)
                {
                    float sum84 = frac(sum2.z + sum2.y + g_prevWindAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                    float sum86 = frac(input.texcoord2.y) * 2.0 - 1.0;
                    float2 sum85 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float3 value21 = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                    float sum87 = value21.z + (value21.y + value21.x);
                    float sum88 = frac(g_prevWindAnimationParams.leaf1Tumble.x * 0.75 - sum87 + 0.5) * 2.0 - 1.0;
                    float sum89 = frac(sum87 + g_prevWindAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                    float sum90 = abs(sum88) * abs(sum88) * (3.0 - abs(sum88) * 2.0) - 0.5;
                    float sum91 = abs(sum89) * abs(sum89) * (3.0 - abs(sum89) * 2.0) - 0.5;
                    float sum92 = sum90 * 2.0;
                    float sum93 = sum91 * 2.0;
                    float3 sum94 = dot((abs(sum84) * abs(sum84) * (3.0 - abs(sum84) * 2.0) - 0.5).xx,
                        g_prevWindAnimationParams.leaf1Ripple.y.xx) * sum1 * input.texcoord2.x + sum2
                        - input.position2.zxy;
                    float vectorLength1 = length(sum94.yzx);
                    float product31 = (sum92 * sum92 + sum93)
                        * (input.texcoord2.x * g_prevWindAnimationParams.leaf1Tumble.z);
                    float value22 = sin(product31);
                    float value23 = cos(product31);
                    float sum95 = 1.0 - value23;
                    float product32 = sum85.x * sum95;
                    float product33 = sum86 * sum95;
                    float2 product34 = sum85 * value22;
                    float product35 = sum86 * value22;
                    float product37 = product32 * sum86;
                    float sum97 = product37 + product34.y;
                    float2 product36 = product32 * sum85;
                    float sum96 = product36.y + product35;
                    float sum98 = product36.x + value23;
                    float sum99 = product33 * sum86 + value23;
                    float product38 = product33 * sum85.y;
                    float sum100 = product38 - product34.x;
                    float sum101 = product37 - product34.y;
                    float sum102 = product36.y - product35;
                    float sum103 = product38 + product34.x;
                    float blended5 = lerp(value23, 1.0, sum85.y * sum85.y);
                    float2 product39 = sum85 * g_windVector.zy;
                    float2 product40 = sum85 * g_windVector.yx;
                    float value24 = min(max(dot(g_windVector.xyz, float3(sum85.x, sum86, sum85.y)), -1.0), 1.0);
                    float3 direction1 = normalize(float3(sum86 * g_windVector.z - product39.y, product40.x - sum86
                        * g_windVector.x, value24 + (product40.y - product39.x)));
                    float value25 = sqrt(1.0 - abs(value24));
                    float sum104 = ((0.074261 - abs(value24) * 0.0187293) * abs(value24) - 0.2121144) * abs(value24)
                        + 1.5707288;
                    float sum105 = 3.1415927 - value25 * sum104 * 2.0;
                    float product41 = ((sum104 * value25 + (value24 < -value24 ? sum105 : 0.0))
                        * g_prevWindAnimationParams.leaf1Tumble.w + (sum92 - sum93 * sum93)
                        * g_prevWindAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                    float value26 = cos(product41);
                    float2 product42 = direction1.xz * (1.0 - value26);
                    float3 product43 = direction1 * sin(product41);
                    float2 product44 = product42.x * direction1.yz;
                    float2 sum106 = product44 + product43.zy;
                    float2 sum107 = product42 * direction1.xz + value26;
                    float product45 = product42.y * direction1.y;
                    float sum108 = product45 - product43.x;
                    float2 sum109 = product44 - product43.zy;
                    float sum110 = product45 + product43.x;
                    float blended6 = lerp(value26, 1.0, direction1.y * direction1.y);
                    float dotProduct9 = dot(float3(sum98, sum101, sum96), float3(sum107.x, sum106.y, sum109.x));
                    float dotProduct10 = dot(float3(sum98, sum96, sum101), float3(sum109.y, sum110, sum107.y));
                    float dotProduct11 = dot(float3(sum98, sum101, sum96), float3(sum106.x, sum108, blended6));
                    float dotProduct12 = dot(float3(sum97, sum99, sum100), float3(sum107.x, sum106.y, sum109.x));
                    float dotProduct13 = dot(float3(sum97, sum100, sum99), float3(sum109.y, sum110, sum107.y));
                    float dotProduct14 = dot(float3(sum97, sum99, sum100), float3(sum106.x, sum108, blended6));
                    float dotProduct15 = dot(float3(sum102, sum103, blended5), float3(sum107.x, sum106.y, sum109.x));
                    float3 sum111 = normalize(float3(dot(float3(dotProduct9, dotProduct10, dotProduct11), sum94.yzx),
                        dot(float3(dotProduct12, dotProduct13, dotProduct14), sum94.yzx),
                        dot(float3(dotProduct15,
                        dot(float3(sum102, blended5, sum103), float3(sum109.y, sum110, sum107.y)),
                        dot(float3(sum102, sum103, blended5), float3(sum106.x, sum108, blended6))), sum94.yzx)))
                        * vectorLength1 + input.position2.xyz;
                    float2 sum112 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product46 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum113 = g_instances[0].pos.y + g_instances[0].pos.x + g_prevWindAnimationParams.branch.x;
                    float sum114 = sum113 + input.texcoord1.y;
                    float sum115 = frac(sum114 + 0.5) * 2.0 - 1.0;
                    float sum116 = frac(sum113 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5)
                        * 2.0 - 1.0;
                    float sum117 = frac(sum114 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum118 = abs(sum115) * abs(sum115) * (3.0 - abs(sum115) * 2.0) - 0.5;
                    float sum119 = abs(sum116) * abs(sum116) * (3.0 - abs(sum116) * 2.0) - 0.5;
                    float sum120 = abs(sum117) * abs(sum117) * (3.0 - abs(sum117) * 2.0) - 0.5;
                    float sum121 = sum118 * 2.0;
                    float sum122 = sum119 * 2.0;
                    float sum123 = sum120 * 2.0;
                    float product47 = sum123 * sum122;
                    bool condition18 = product47 < 0.0;
                    float value27 = condition18 ? -1.0 : 1.0;
                    float value28 = condition18 ? -product47 : product47;
                    float product48 = lerp(value28 * (value27 - sum122 * sum123) + product47, value27, value28)
                        * g_prevWindAnimationParams.branchTwitch.x;
                    float sum124 = frac(sum113 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum125 = abs(sum124) * abs(sum124) * (3.0 - abs(sum124) * 2.0) - 0.5;
                    float value29 = g_windBranchOscComplex ? product48 * (1.0 - g_windVector.w)
                        + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum121 : sum125 * 2.0 * sum121 + sum121;
                    float3 blended7 = lerp(float3(value29 * (sum112.yx * input.texcoord1.x)
                        * g_prevWindAnimationParams.branch.y + sum111.zx, value29 * product46
                        * g_prevWindAnimationParams.branch.y + sum111.y), sum2, g_instances[0].right_lod.w * 0.5);
                    float product49 = max(blended7.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                        * g_prevWindAnimationParams.global.z;
                    bool condition19 = product49 != 0.0;
                    float power4 = pow(abs(product49), g_prevWindAnimationParams.global.w);
                    float sum126 = frac(g_instances[0].pos.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum127 = frac(g_prevWindAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0
                        - 1.0;
                    float sum128 = abs(sum126) * abs(sum126) * (3.0 - abs(sum126) * 2.0) - 0.5;
                    float sum129 = abs(sum127) * abs(sum127) * (3.0 - abs(sum127) * 2.0) - 0.5;
                    float sum130 = sum129 * 2.0;
                    float2 sum131 = g_windVector.xz
                        * ((condition19 ? power4 : product49)
                        * (g_prevWindAnimationParams.global.y * (sum130 * sum130 + sum128 * 2.0)
                        + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z))
                        + blended7.yx;

                    value33 = length(blended7.yzx) * normalize(float3(sum131.x, blended7.z, sum131.y));
                }
                else
                {
                    float2 sum132 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product50 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum133 = g_instances[0].pos.y + g_instances[0].pos.x + g_prevWindAnimationParams.branch.x;
                    float sum134 = sum133 + input.texcoord1.y;
                    float sum135 = frac(sum134 + 0.5) * 2.0 - 1.0;
                    float sum136 = frac(sum133 * g_prevWindAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5)
                        * 2.0 - 1.0;
                    float sum137 = frac(sum134 * g_prevWindAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum138 = abs(sum135) * abs(sum135) * (3.0 - abs(sum135) * 2.0) - 0.5;
                    float sum139 = abs(sum136) * abs(sum136) * (3.0 - abs(sum136) * 2.0) - 0.5;
                    float sum140 = abs(sum137) * abs(sum137) * (3.0 - abs(sum137) * 2.0) - 0.5;
                    float sum141 = sum138 * 2.0;
                    float sum142 = sum139 * 2.0;
                    float sum143 = sum140 * 2.0;
                    float product51 = sum143 * sum142;
                    bool condition20 = product51 < 0.0;
                    float value30 = condition20 ? -1.0 : 1.0;
                    float value31 = condition20 ? -product51 : product51;
                    float product52 = lerp(value31 * (value30 - sum142 * sum143) + product51, value30, value31)
                        * g_prevWindAnimationParams.branchTwitch.x;
                    float sum144 = frac(sum133 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum145 = abs(sum144) * abs(sum144) * (3.0 - abs(sum144) * 2.0) - 0.5;
                    float value32 = g_windBranchOscComplex ? product52 * (1.0 - g_windVector.w)
                        + (1.0 - g_prevWindAnimationParams.branchTwitch.x) * sum141 : sum145 * 2.0 * sum141 + sum141;
                    float3 blended8 = lerp(float3(value32 * (sum132.yx * input.texcoord1.x)
                        * g_prevWindAnimationParams.branch.y + sum2.xy, value32 * product50
                        * g_prevWindAnimationParams.branch.y + sum2.z), sum2, g_instances[0].right_lod.w * 0.5);
                    float product53 = max(blended8.z - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
                        * g_prevWindAnimationParams.global.z;
                    bool condition21 = product53 != 0.0;
                    float power5 = pow(abs(product53), g_prevWindAnimationParams.global.w);
                    float sum146 = frac(g_instances[0].pos.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum147 = frac(g_prevWindAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0
                        - 1.0;
                    float sum148 = abs(sum146) * abs(sum146) * (3.0 - abs(sum146) * 2.0) - 0.5;
                    float sum149 = abs(sum147) * abs(sum147) * (3.0 - abs(sum147) * 2.0) - 0.5;
                    float sum150 = sum149 * 2.0;
                    float2 sum151 = g_windVector.xz
                        * ((condition21 ? power5 : product53)
                        * (g_prevWindAnimationParams.global.y * (sum150 * sum150 + sum148 * 2.0)
                        + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z))
                        + blended8.yx;

                    value33 = length(blended8.yzx) * normalize(float3(sum151.x, blended8.z, sum151.y));
                }

                value34 = value33.xzy;
            }

            sum2 = lerp(sum2, value34.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
        }

        if (!condition7)
        {
            float value36, value35;

            if (g_modelType == 0)
            {
                value36 = 1.0 - saturate(sum2.z * g_instances[0].scale_ndist.y * 0.1);
                value35 = g_forceFactor * 0.2;
            }
            else
            {
                value36 = 1.0;
                value35 = g_forceFactor;
            }

            float3 sum152 = (1 < g_forceAnimationType ? 0.0 : sum3) + g_instances[0].pos.zxy;
            float3 transformed3 = mul(float4(sum152.yzx, 1.0), g_afCascadeHistory0[0].cullMatrix).xyw;
            float2 ratio4 = transformed3.xy / transformed3.z;
            bool2 condition22 = ratio4 >= -1.0;
            bool2 condition23 = 1.0 >= ratio4;
            bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
            float2 transformed4 = mul(float4(sum152.yzx, 1.0), g_afCascadeHistory0[0].textureMatrix).xy;
            int value37;

            if (!condition24)
            {
                float3 transformed5 = mul(float4(sum152.yzx, 1.0), g_afCascadeHistory0[1].cullMatrix).xyw;
                float2 ratio5 = transformed5.xy / transformed5.z;
                bool2 condition25 = ratio5 >= -1.0;
                bool2 condition26 = 1.0 >= ratio5;
                bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;

                transformed4 = condition27 ? mul(float4(sum152.yzx, 1.0), g_afCascadeHistory0[1].textureMatrix).xy
                    : transformed4;
                value37 = condition27 ? 1 : -1;
            }
            else
            {
                value37 = !condition24 ? -1 : 0;
            }

            bool condition28 = value37 >= 0;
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
            float2 product54 = value35 * value36 * 0.04 * (condition28 ? afAtlasTexturePrevFrame0Xy : 0.0);
            float vectorLength2 = length(product54);
            bool condition30 = 0.001 < vectorLength2;
            float2 ratio6 = product54 / vectorLength2;
            float value38 = min(vectorLength2, 1.0);
            float value39 = sqrt(1.0 - value38 * value38);
            float product55 = ratio6.y * value38;
            float product56 = -(ratio6.x * -value38) * sum2.z;

            sum2 = condition29 ? (condition30
                ? float3(sum2.x + product55 * sum2.z, sum2.y + product56, 0.0 + sum2.z * value39) : sum2) : sum2;
        }
    }

    if (!condition7)
    {
        float value17, value16;

        if (g_modelType == 0)
        {
            value17 = 1.0 - saturate(value15.z * g_instances[0].scale_ndist.y * 0.1);
            value16 = g_forceFactor * 0.2;
        }
        else
        {
            value17 = 1.0;
            value16 = g_forceFactor;
        }

        if (!WriteGBufferVelocity)
        {
            float2 product26 = ratio * input.position2.xz;

            sum3 = product26.y * sum
                + (product26.x * g_instances[0].right_lod.zxy + input.position2.y * g_instances[0].up_opacity.zxy);
        }

        float3 sum77 = (1 < g_forceAnimationType ? 0.0 : sum3) + g_instances[0].pos.zxy;
        float3 transformed = mul(float4(sum77.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio1 = transformed.xy / transformed.z;
        bool2 condition8 = ratio1 >= -1.0;
        bool2 condition9 = 1.0 >= ratio1;
        bool condition10 = condition8.y && condition8.x && condition9.y && condition9.x;
        float2 transformed1 = mul(float4(sum77.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
        int value18;

        if (!condition10)
        {
            float3 transformed2 = mul(float4(sum77.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio2 = transformed2.xy / transformed2.z;
            bool2 condition11 = ratio2 >= -1.0;
            bool2 condition12 = 1.0 >= ratio2;
            bool condition13 = condition11.y && condition11.x && condition12.y && condition12.x;

            transformed1 = condition13 ? mul(float4(sum77.yzx, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
            value18 = condition13 ? 1 : -1;
        }
        else
        {
            value18 = !condition10 ? -1 : 0;
        }

        bool condition14 = value18 >= 0;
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
        float2 product27 = value16 * value17 * 0.04 * (condition14 ? afAtlasTexture0Xy : 0.0);
        float vectorLength = length(product27);
        bool condition16 = 0.001 < vectorLength;
        float2 ratio3 = product27 / vectorLength;
        float value19 = min(vectorLength, 1.0);
        float value20 = sqrt(1.0 - value19 * value19);
        float product28 = ratio3.y * value19;
        float product29 = value15.z * -(ratio3.x * -value19);

        value15 = condition15 ? (condition16
            ? float3(value15.x + value15.z * product28, value15.y + product29, 0.0 + value15.z * value20) : value15)
            : value15;
    }

    float3 sum78 = value15 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;

    output.sv_position0 = mul(float4(sum78.yzx, 1.0), g_jitteredViewProjMat);
    output.texcoord2 = float4(sum78.yzx, input.normal0.w);

    if (WriteGBufferVelocity)
    {
        output.texcoord5 = mul(float4(sum2.yzx * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry18(VS_OUTPUT_2 input, bool input10 : SV_IsFrontFace, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_1 output;
    float3 value = g_mirrorFaceNormal ? (input10 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float4 diffuseMapSample = tex2D(diffuseSamplerLeavesSampler, input.texcoord0.xy);
    float value1;
    float2 sum;

    if (g_normalMapEnabled)
    {
        sum = tex2D(normalSamplerLeavesSampler, input.texcoord0.xy).yw * 2.0 - 1.0;
        value1 = sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0));
    }
    else
    {
        value1 = 0.0;
        sum = 0.0;
    }

    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float3 product = specularMapSample.yzw * g_materialUsage.xxw;
    float sum1 = 1.0 - input.texcoord0.z;
    float4 noiseMapSample = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
    float value2;

    if (sum1 < 0.9375)
    {
        value2 = floor(sum1 + noiseMapSample.y);
    }
    else
    {
        value2 = 1.0;
    }

    if (diffuseMapSample.w * value2 - g_alphaThreshold < 0.0)
    {
        discard;
    }

    float product1 = specularMapSample.x * input.texcoord2.w;

    output.sv_target0 = float4(product.yxz, 0.011764707);
    output.sv_target1 = float4((g_normalMapEnabled ? value1 * value
        + (sum.y * input.texcoord3 + sum.x * input.texcoord4) : value) * 0.5 + 0.5, 1.0 - input.texcoord2.w
        * specularMapSample.x);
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

VS_OUTPUT_2 fxo_entry19(VS_INPUT_2 input)
{
    VS_OUTPUT_2 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 sum1 = input.normal0.z * sum
        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float2 product = ratio * blended.xz;
    float3 sum2 = product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);
    bool condition = g_windQuality >= 3;

    if (!(0.0 >= g_windVector.w || condition))
    {
        float3 value13;

        if (input.texcoord4.w >= 2.0 || g_windQuality >= 2)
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

            value13 = float3(g_windVector.xz
                * ((condition1 ? power : product1)
                * (g_windAnimationParams.global.y * (sum7 * sum7 + sum5 * 2.0)
                + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum2.yx, sum2.z);
        }
        else
        {
            float3 value12;

            if (g_windQuality == 0)
            {
                float sum8 = frac(sum2.z + sum2.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                float sum10 = frac(input.texcoord2.y) * 2.0 - 1.0;
                float2 sum9 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                float sum11 = value.z + (value.y + value.x);
                float sum12 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum11 + 0.5) * 2.0 - 1.0;
                float sum13 = frac(sum11 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                float sum14 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                float sum16 = sum14 * 2.0;
                float sum17 = sum15 * 2.0;
                float3 sum18 = sum1 * dot((abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5).xx,
                    g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum2 - input.position2.zxy;
                float product2 = (sum16 * sum16 + sum17) * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                float value1 = sin(product2);
                float value2 = cos(product2);
                float sum19 = 1.0 - value2;
                float product3 = sum9.x * sum19;
                float product4 = sum10 * sum19;
                float2 product5 = sum9 * value1;
                float product6 = sum10 * value1;
                float product8 = product3 * sum10;
                float sum21 = product8 + product5.y;
                float2 product7 = product3 * sum9;
                float sum20 = product7.y + product6;
                float sum22 = product7.x + value2;
                float sum23 = product4 * sum10 + value2;
                float product9 = product4 * sum9.y;
                float sum24 = product9 - product5.x;
                float sum25 = product8 - product5.y;
                float sum26 = product7.y - product6;
                float sum27 = product9 + product5.x;
                float blended1 = lerp(value2, 1.0, sum9.y * sum9.y);
                float2 product10 = sum9 * g_windVector.zy;
                float2 product11 = sum9 * g_windVector.yx;
                float value3 = min(max(dot(g_windVector.xyz, float3(sum9.x, sum10, sum9.y)), -1.0), 1.0);
                float3 direction = normalize(float3(sum10 * g_windVector.z - product10.y, product11.x - sum10
                    * g_windVector.x, value3 + (product11.y - product10.x)));
                float value4 = sqrt(1.0 - abs(value3));
                float sum28 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                    + 1.5707288;
                float sum29 = 3.1415927 - value4 * sum28 * 2.0;
                float product12 = ((sum28 * value4 + (value3 < -value3 ? sum29 : 0.0))
                    * g_windAnimationParams.leaf1Tumble.w + (sum16 - sum17 * sum17)
                    * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                float value5 = cos(product12);
                float2 product13 = direction.xz * (1.0 - value5);
                float3 product14 = direction * sin(product12);
                float2 product15 = product13.x * direction.yz;
                float2 sum30 = product15 + product14.zy;
                float2 sum31 = product13 * direction.xz + value5;
                float product16 = product13.y * direction.y;
                float sum32 = product16 - product14.x;
                float2 sum33 = product15 - product14.zy;
                float sum34 = product16 + product14.x;
                float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                float dotProduct = dot(float3(sum22, sum25, sum20), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct1 = dot(float3(sum22, sum20, sum25), float3(sum33.y, sum34, sum31.y));
                float dotProduct2 = dot(float3(sum22, sum25, sum20), float3(sum30.x, sum32, blended2));
                float dotProduct3 = dot(float3(sum21, sum23, sum24), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct4 = dot(float3(sum21, sum24, sum23), float3(sum33.y, sum34, sum31.y));
                float dotProduct5 = dot(float3(sum21, sum23, sum24), float3(sum30.x, sum32, blended2));
                float dotProduct6 = dot(float3(sum26, sum27, blended1), float3(sum31.x, sum30.y, sum33.x));
                float dotProduct7 = dot(float3(sum26, blended1, sum27), float3(sum33.y, sum34, sum31.y));
                float dotProduct8 = dot(float3(sum26, sum27, blended1), float3(sum30.x, sum32, blended2));
                float3 sum35 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum18.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum18.yzx),
                    dot(float3(dotProduct6, dotProduct7, dotProduct8), sum18.yzx))) * length(sum18.yzx)
                    + input.position2.xyz;
                float2 sum36 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product17 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum37 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum38 = sum37 + input.texcoord1.y;
                float sum39 = frac(sum38 + 0.5) * 2.0 - 1.0;
                float sum40 = frac(sum37 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum42 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                float sum45 = sum42 * 2.0;
                float sum46 = sum43 * 2.0;
                float sum47 = sum44 * 2.0;
                float product18 = sum47 * sum46;
                bool condition2 = product18 < 0.0;
                float value6 = condition2 ? -1.0 : 1.0;
                float value7 = condition2 ? -product18 : product18;
                float product19 = lerp(value7 * (value6 - sum46 * sum47) + product18, value6, value7)
                    * g_windAnimationParams.branchTwitch.x;
                float sum48 = frac(sum37 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum49 = abs(sum48) * abs(sum48) * (3.0 - abs(sum48) * 2.0) - 0.5;
                float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum45 : sum49 * 2.0 * sum45 + sum45;
                float3 blended3 = lerp(float3(value8 * (sum36.yx * input.texcoord1.x) * g_windAnimationParams.branch.y
                    + sum35.zx, value8 * product17 * g_windAnimationParams.branch.y + sum35.y), sum2, input.texcoord4.w
                    * 0.5);
                float product20 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition3 = product20 != 0.0;
                float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                float sum50 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum51 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                float sum54 = sum53 * 2.0;
                float2 sum55 = g_windVector.xz
                    * ((condition3 ? power1 : product20)
                    * (g_windAnimationParams.global.y * (sum54 * sum54 + sum52 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                sum1 = float3(dot(float3(dotProduct6, dotProduct7, dotProduct8), sum1.yzx),
                    dot(float3(dotProduct, dotProduct1, dotProduct2), sum1.yzx),
                    dot(float3(dotProduct3, dotProduct4, dotProduct5), sum1.yzx));
                value12 = length(blended3.yzx) * normalize(float3(sum55.x, blended3.z, sum55.y));
            }
            else
            {
                float2 sum56 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                float product21 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                float sum57 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                float sum58 = sum57 + input.texcoord1.y;
                float sum59 = frac(sum58 + 0.5) * 2.0 - 1.0;
                float sum60 = frac(sum57 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                float sum65 = sum62 * 2.0;
                float sum66 = sum63 * 2.0;
                float sum67 = sum64 * 2.0;
                float product22 = sum67 * sum66;
                bool condition4 = product22 < 0.0;
                float value9 = condition4 ? -1.0 : 1.0;
                float value10 = condition4 ? -product22 : product22;
                float product23 = lerp(value10 * (value9 - sum66 * sum67) + product22, value9, value10)
                    * g_windAnimationParams.branchTwitch.x;
                float sum68 = frac(sum57 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                float sum69 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                float value11 = g_windBranchOscComplex ? product23 * (1.0 - g_windVector.w)
                    + (1.0 - g_windAnimationParams.branchTwitch.x) * sum65 : sum69 * 2.0 * sum65 + sum65;
                float3 blended4 = lerp(float3(sum56.yx * input.texcoord1.x * value11 * g_windAnimationParams.branch.y
                    + sum2.xy, product21 * value11 * g_windAnimationParams.branch.y + sum2.z), sum2, input.texcoord4.w
                    * 0.5);
                float product24 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                    * g_windAnimationParams.global.z;
                bool condition5 = product24 != 0.0;
                float power2 = pow(abs(product24), g_windAnimationParams.global.w);
                float sum70 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                float sum71 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                float sum72 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                float sum74 = sum73 * 2.0;
                float2 sum75 = g_windVector.xz
                    * ((condition5 ? power2 : product24)
                    * (g_windAnimationParams.global.y * (sum74 * sum74 + sum72 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                value12 = length(blended4.yzx) * normalize(float3(sum75.x, blended4.z, sum75.y));
            }

            value13 = value12.xzy;
        }

        sum2 = lerp(sum2, value13.yxz, input.texcoord5.y * input.texcoord5.y);
    }

    if (!(condition || g_forceFieldMode < 2))
    {
        float2 product25 = ratio * input.position2.xz;
        float value15, value14;

        if (g_modelType == 0)
        {
            value15 = 1.0 - saturate(sum2.z * input.texcoord6.y * 0.1);
            value14 = g_forceFactor * 0.2;
        }
        else
        {
            value15 = 1.0;
            value14 = g_forceFactor;
        }

        float3 sum76 = (1 < g_forceAnimationType ? 0.0 : product25.y * sum
            + (product25.x * input.texcoord4.zxy + input.position2.y * input.texcoord5.zxy)) + input.texcoord3.zxy;
        float3 transformed = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
        float2 ratio1 = transformed.xy / transformed.z;
        bool2 condition6 = ratio1 >= -1.0;
        bool2 condition7 = 1.0 >= ratio1;
        bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
        float2 transformed1 = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
        int value16;

        if (!condition8)
        {
            float3 transformed2 = mul(float4(sum76.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
            float2 ratio2 = transformed2.xy / transformed2.z;
            bool2 condition9 = ratio2 >= -1.0;
            bool2 condition10 = 1.0 >= ratio2;
            bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;

            transformed1 = condition11 ? mul(float4(sum76.yzx, 1.0), g_afCascade0[1].textureMatrix).xy : transformed1;
            value16 = condition11 ? 1 : -1;
        }
        else
        {
            value16 = !condition8 ? -1 : 0;
        }

        bool condition12 = value16 >= 0;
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
        float2 product26 = value14 * value15 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
        float vectorLength = length(product26);
        bool condition14 = 0.001 < vectorLength;
        float2 ratio3 = product26 / vectorLength;
        float value17 = min(vectorLength, 1.0);
        float value18 = sqrt(1.0 - value17 * value17);
        float product27 = ratio3.y * value17;
        float product28 = sum2.z * -(ratio3.x * -value17);

        sum2 = condition13 ? (condition14
            ? float3(sum2.x + sum2.z * product27, sum2.y + product28, 0.0 + sum2.z * value18) : sum2) : sum2;
    }

    float3 product29 = sum2 * input.texcoord6.y;
    float sum77 = product29.y + input.texcoord3.x;
    float sum78 = product29.z + input.texcoord3.y;
    float sum79 = product29.x + input.texcoord3.z;
    float sum80 = input.texcoord7.w * 5.0 - 4.0;
    float sum81 = 0.5 - input.texcoord7.w;
    float3 sum82 = input.tangent0.z * sum
        + (input.tangent0.x * input.texcoord4.zxy + input.tangent0.y * input.texcoord5.zxy);

    output.sv_position0 = mul(float4(float3(sum77, sum78, sum79), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(input.texcoord7.xyz, input.texcoord5.w);
    output.texcoord0 = float3(input.texcoord0, saturate(input.texcoord4.w - 2.0));
    output.texcoord1 = float4(sum1.yzx, input.texcoord4.w * 0.5);
    output.color1 = float2(max(sum81 * 2.0, 0.0),
        max((input.position0.y / g_modelHeightUnscaled - sum80) / (1.0 - sum80), 0.0));
    output.texcoord2 = float4(sum77, sum78, sum79, input.normal0.w);
    output.texcoord3 = g_normalMapEnabled ? sum82.yzx : 0.0;
    output.texcoord4 = g_normalMapEnabled ? sum1.zxy * sum82 - sum82.zxy * sum1 : 0.0;
    output.texcoord5 = 0.0;
    output.texcoord7 = input.texcoord5.xyz;

    return output;
}

VS_OUTPUT_3 fxo_entry20(VS_INPUT input)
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
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = float4(sum2.yzx,
        (min(max(dot(g_instances[0].pos.xyz - sum1.yzx, g_invViewMat[2].xyz), -10.0), 10.0) + 10.0) * 0.05);
    output.texcoord2 = sum3.yzx;
    output.texcoord3 = sum2.zxy * sum3 - sum2 * sum3.zxy;

    return output;
}

PS_OUTPUT fxo_entry21(VS_OUTPUT_3 input, bool input5 : SV_IsFrontFace)
{
    PS_OUTPUT output;

    if (tex2D(diffuseSamplerLeavesSampler, input.texcoord0).w - g_alphaThreshold < 0.0)
    {
        discard;
    }

    float3 value = g_mirrorFaceNormal ? (input5 ? -1.0 : 1.0) * input.texcoord1.xyz : input.texcoord1.xyz;
    float2 sum = tex2D(normalSamplerLeavesSampler, input.texcoord0).yw * 2.0 - 1.0;
    float3 product = sum.x * input.texcoord3;
    float3 transformed = mul(sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0)) * value + (sum.y * input.texcoord2 + product),
        (float3x3)g_viewMat);

    output.sv_target0 = float4((transformed.xy + 1.0) * 0.5, (1.0 - transformed.z) * 0.5, input.texcoord1.w);

    return output;
}

VS_OUTPUT_4 fxo_entry22(VS_INPUT_1 input, uniform int ShadowAlgo)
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
    float sum8 = sum5 * sum2.y - value2 * sum3;
    float sum9 = sum3 * sum2.x - sum2.y * sum4;
    float sum10 = sum4 * value2 - sum2.x * sum5;
    float3 blended1 = lerp(input.position0.xyz, input.position1.xyz, value6 - floor(value6));
    float ratio = (condition ? value13 * (value7 * blended.x) : value7) / value14;
    float2 product5 = ratio * blended1.xz;
    float dotProduct = dot(float3(product5.x, blended1.y, product5.y), float3(sum4, sum2.x, sum8));
    float dotProduct1 = dot(float3(product5.x, blended1.y, product5.y), float3(sum5, value2, sum9));
    float dotProduct2 = dot(float3(product5.x, blended1.y, product5.y), float3(sum3, sum2.y, sum10));
    float product7 = value14 * dotProduct;
    float product8 = value14 * dotProduct1;
    float product9 = value14 * dotProduct2;
    float product13 = dotProduct * value14;
    float sum11 = product13 + sum;
    float product14 = dotProduct1 * value14;
    float sum12 = product14 + input.texcoord3.y;
    float product15 = dotProduct2 * value14;
    float sum13 = product15 + sum1;
    float3 transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].cullMatrix).xyw;
    float2 ratio1 = transformed.xy / transformed.z;
    bool2 condition1 = ratio1 >= -1.0;
    bool2 condition2 = 1.0 >= ratio1;
    bool condition3 = condition2.y && condition2.x && condition1.y && condition1.x;
    float2 transformed1 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[0].textureMatrix).xy;
    int value16;

    if (!condition3)
    {
        float3 transformed2 = mul(float4(float3(sum11, sum12, sum13), 1.0), g_afCascade0[1].cullMatrix).xyw;
        float2 ratio2 = transformed2.xy / transformed2.z;
        bool2 condition4 = ratio2 >= -1.0;
        bool2 condition5 = 1.0 >= ratio2;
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

    output.texcoord0 = float3(input.texcoord0, value15);

    if (ShadowAlgo <= 1)
    {
        float2 product6 = ratio * input.position2.xz;
        float dotProduct3 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum4, sum2.x, sum8));
        float dotProduct4 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum5, value2, sum9));
        float dotProduct5 = dot(float3(product6.x, input.position2.y, product6.y), float3(sum3, sum2.y, sum10));
        float product10 = value14 * dotProduct3;
        float product11 = value14 * dotProduct4;
        float product12 = value14 * dotProduct5;
        float2 value21;

        if (g_forceFieldMode != 0)
        {
            float sum14 = dotProduct3 * value14 + sum;
            float sum15 = dotProduct4 * value14 + input.texcoord3.y;
            float sum16 = dotProduct5 * value14 + sum1;
            float3 transformed3 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio3 = transformed3.xy / transformed3.z;
            bool2 condition9 = ratio3 >= -1.0;
            bool2 condition10 = 1.0 >= ratio3;
            bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;
            float2 transformed4 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[0].textureMatrix).xy;
            int value19;

            if (!condition11)
            {
                float3 transformed5 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio4 = transformed5.xy / transformed5.z;
                bool2 condition12 = ratio4 >= -1.0;
                bool2 condition13 = 1.0 >= ratio4;
                bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;

                transformed4 = condition14
                    ? mul(float4(float3(sum14, sum15, sum16), 1.0), g_afCascade0[1].textureMatrix).xy : transformed4;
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
            float product16 = (sum14 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
            float product17 = (sum15 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
            float product18 = (sum16 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
            bool condition16 = 1.0 >= product18 && 1.0 >= product17 && 1.0 >= product16;
            bool condition17 = product18 >= 0.0;
            bool condition18 = product17 >= 0.0 && product16 >= 0.0;

            value21 = (condition16 && condition17 && condition18 ? 1.0 : 0.0)
                * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product16, product17, product18), 0.0).xz
                * g_windGrassInfluence + value20;
        }
        else
        {
            value21 = 0.0;
        }

        if (!(g_windQuality >= 3 || 0.0 >= g_windVector.w))
        {
            float2 sum17 = (sum11 - g_spaceBound.x) / g_spaceBound.z + g_windUV.xz;
            float2 sum18 = (sum13 - g_spaceBound.y) / g_spaceBound.w + g_windUV.yw;
            float power = pow(tex2Dlod(noiseMapSampler,
                float4(float2(sum17.x * g_windGrass.z, sum18.x * g_windGrass.z), 0.0, 0.0)).y, g_windGrass.y);
            float value22 = max(power, 0.5);
            float product19 = g_windGrassOscillation.x * 2000.0;
            float sum19 = product19 * sum17.y + 0.5;
            float sum20 = product19 * sum18.y + 0.5;
            float product20 = value22 * g_windGrassOscillation.y
                * (abs(frac(sum20) * 2.0 - 1.0) * abs(frac(sum19) * 2.0 - 1.0));
            float product21 = (power * 2.0 - 1.0) * 3.1415925;
            float value23 = float((0.0 < g_windGrass.x ? 1 : 0) + (g_windGrass.x < 0.0 ? -1 : 0));
            float product22 = float(0.0 < power ? 1 : 0) * length(power * (g_windVector.w * g_windVector.xz));
            float sum21 = dot(float3(product7, product8, product9), float3(sum2.x, value2, sum2.y))
                - dot(float3(product10, product11, product12), float3(sum2.x, value2, sum2.y));
            float factor = saturate(sum21 / (value14 * g_modelHeightUnscaled));
            float power1 = pow(factor, g_windGrass.w);
            float2 product23 = (0.0 != value18 * g_afElementsMask[0] ? value21 : 0.0) * 0.1;
            float vectorLength1 = length(product23);
            float product24 = value23 * vectorLength1;
            float2 ratio5 = product23 / (vectorLength1 * value23 + 0.00001);
            float2 sum22 = g_windVector.xz * (value14 * (min(factor, product22 * power1) * g_windGrass.x)) + factor
                * (product24 * ratio5);
            float sum23 = product20 * cos(product21) * g_windVector.w * factor + sum22.x;
            float sum24 = product20 * sin(product21) * g_windVector.w * factor + sum22.y;
            float vectorLength2 = length(float2(sum23, sum24));
            float sum25 = vectorLength2 + 0.00001;
            float value24 = min(vectorLength2, sum21);

            product9 = product15 + value24 * (sum24 / sum25);
            product7 = product13 + value24 * (sum23 / sum25);
            product8 = product14 + sin(-value24);
        }

        product14 = product8;
    }

    float sum26 = sum + product7;
    float sum27 = sum1 + product9;
    float dotProduct6 = dot(float3(sum2.x, value2, sum2.y), float3(-product7, -product8, -product9));
    float sum28 = input.texcoord3.y
        + ((condition8 ? value17 - (product14 + dotProduct6 / value2 + input.texcoord3.y) : 0.0) + product14);
    float4 transformed6 = mul(float4(float3(sum26, sum28, sum27), 1.0), g_viewProjMat);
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
        output.texcoord1.xyz = mul(float4(float3(sum26, sum28, sum27), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = value25;

    return output;
}

PS_OUTPUT fxo_entry23(VS_OUTPUT_4 input, uniform int ShadowAlgo)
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
        * g_instances[0].scale_ndist.y + g_instances[0].pos.xyz, 1.0), g_viewProjMat) + float4(-0.025, 0.0, 0.0, 0.0);
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

PS_OUTPUT fxo_entry25(VS_OUTPUT_5 input)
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

VS_OUTPUT_5 fxo_entry26(VS_INPUT input)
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
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT_5 fxo_entry27(VS_INPUT input)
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
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT_5 fxo_entry28(VS_INPUT input)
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
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT_5 fxo_entry29(VS_INPUT input)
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
    output.texcoord0 = float3(input.texcoord0, input.normal0.w);

    return output;
}

VS_OUTPUT_4 fxo_entry30(VS_INPUT input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float3 sum = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, g_instances[0].right_lod.w
        - floor(g_instances[0].right_lod.w));
    float ratio = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y;
    float2 product = ratio * blended.xz;
    float3 sum1 = product.y * sum
        + (product.x * g_instances[0].right_lod.zxy + blended.y * g_instances[0].up_opacity.zxy);

    output.texcoord0 = float3(input.texcoord0, saturate(g_instances[0].right_lod.w - 2.0));

    if (ShadowAlgo <= 1)
    {
        bool condition = g_windQuality >= 3;

        if (!(0.0 >= g_windVector.w || condition))
        {
            float3 value13;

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

                value13 = float3(g_windVector.xz
                    * ((condition1 ? power : product1)
                    * (g_windAnimationParams.global.y * (sum6 * sum6 + sum4 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum1.yx, sum1.z);
            }
            else
            {
                float3 value12;

                if (g_windQuality == 0)
                {
                    float3 sum7 = input.normal0.z * sum
                        + (input.normal0.x * g_instances[0].right_lod.zxy + input.normal0.y
                        * g_instances[0].up_opacity.zxy);
                    float sum8 = frac(sum1.z + sum1.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                    float sum10 = frac(input.texcoord2.y) * 2.0 - 1.0;
                    float2 sum9 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                    float sum11 = value.z + (value.y + value.x);
                    float sum12 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum11 + 0.5) * 2.0 - 1.0;
                    float sum13 = frac(sum11 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                    float sum14 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                    float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                    float sum16 = sum14 * 2.0;
                    float sum17 = sum15 * 2.0;
                    float3 sum18 = sum7 * dot((abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5).xx,
                        g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum1 - input.position2.zxy;
                    float vectorLength = length(sum18.yzx);
                    float product2 = (sum16 * sum16 + sum17)
                        * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                    float value1 = sin(product2);
                    float value2 = cos(product2);
                    float sum19 = 1.0 - value2;
                    float product3 = sum9.x * sum19;
                    float product4 = sum10 * sum19;
                    float2 product5 = sum9 * value1;
                    float product6 = sum10 * value1;
                    float product8 = product3 * sum10;
                    float sum21 = product8 + product5.y;
                    float2 product7 = product3 * sum9;
                    float sum20 = product7.y + product6;
                    float sum22 = product7.x + value2;
                    float sum23 = product4 * sum10 + value2;
                    float product9 = product4 * sum9.y;
                    float sum24 = product9 - product5.x;
                    float sum25 = product8 - product5.y;
                    float sum26 = product7.y - product6;
                    float sum27 = product9 + product5.x;
                    float blended1 = lerp(value2, 1.0, sum9.y * sum9.y);
                    float2 product10 = sum9 * g_windVector.zy;
                    float2 product11 = sum9 * g_windVector.yx;
                    float value3 = min(max(dot(g_windVector.xyz, float3(sum9.x, sum10, sum9.y)), -1.0), 1.0);
                    float3 direction = normalize(float3(sum10 * g_windVector.z - product10.y, product11.x - sum10
                        * g_windVector.x, value3 + (product11.y - product10.x)));
                    float value4 = sqrt(1.0 - abs(value3));
                    float sum28 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                        + 1.5707288;
                    float sum29 = 3.1415927 - value4 * sum28 * 2.0;
                    float product12 = ((sum28 * value4 + (value3 < -value3 ? sum29 : 0.0))
                        * g_windAnimationParams.leaf1Tumble.w + (sum16 - sum17 * sum17)
                        * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                    float value5 = cos(product12);
                    float2 product13 = direction.xz * (1.0 - value5);
                    float3 product14 = direction * sin(product12);
                    float2 product15 = product13.x * direction.yz;
                    float2 sum30 = product15 + product14.zy;
                    float2 sum31 = product13 * direction.xz + value5;
                    float product16 = product13.y * direction.y;
                    float sum32 = product16 - product14.x;
                    float2 sum33 = product15 - product14.zy;
                    float sum34 = product16 + product14.x;
                    float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                    float dotProduct = dot(float3(sum22, sum25, sum20), float3(sum31.x, sum30.y, sum33.x));
                    float dotProduct1 = dot(float3(sum22, sum20, sum25), float3(sum33.y, sum34, sum31.y));
                    float dotProduct2 = dot(float3(sum22, sum25, sum20), float3(sum30.x, sum32, blended2));
                    float dotProduct3 = dot(float3(sum21, sum23, sum24), float3(sum31.x, sum30.y, sum33.x));
                    float dotProduct4 = dot(float3(sum21, sum24, sum23), float3(sum33.y, sum34, sum31.y));
                    float dotProduct5 = dot(float3(sum21, sum23, sum24), float3(sum30.x, sum32, blended2));
                    float dotProduct6 = dot(float3(sum26, sum27, blended1), float3(sum31.x, sum30.y, sum33.x));
                    float3 sum35 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum18.yzx),
                        dot(float3(dotProduct3, dotProduct4, dotProduct5), sum18.yzx),
                        dot(float3(dotProduct6, dot(float3(sum26, blended1, sum27), float3(sum33.y, sum34, sum31.y)),
                        dot(float3(sum26, sum27, blended1), float3(sum30.x, sum32, blended2))), sum18.yzx)))
                        * vectorLength + input.position2.xyz;
                    float2 sum36 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product17 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum37 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                    float sum38 = sum37 + input.texcoord1.y;
                    float sum39 = frac(sum38 + 0.5) * 2.0 - 1.0;
                    float sum40 = frac(sum37 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum42 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                    float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                    float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                    float sum45 = sum42 * 2.0;
                    float sum46 = sum43 * 2.0;
                    float sum47 = sum44 * 2.0;
                    float product18 = sum47 * sum46;
                    bool condition2 = product18 < 0.0;
                    float value6 = condition2 ? -1.0 : 1.0;
                    float value7 = condition2 ? -product18 : product18;
                    float product19 = lerp(value7 * (value6 - sum46 * sum47) + product18, value6, value7)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum48 = frac(sum37 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum49 = abs(sum48) * abs(sum48) * (3.0 - abs(sum48) * 2.0) - 0.5;
                    float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum45 : sum49 * 2.0 * sum45 + sum45;
                    float3 blended3 = lerp(float3(value8 * (sum36.yx * input.texcoord1.x)
                        * g_windAnimationParams.branch.y + sum35.zx, value8 * product17
                        * g_windAnimationParams.branch.y + sum35.y), sum1, g_instances[0].right_lod.w * 0.5);
                    float product20 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition3 = product20 != 0.0;
                    float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                    float sum50 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum51 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                    float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                    float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                    float sum54 = sum53 * 2.0;
                    float2 sum55 = g_windVector.xz
                        * ((condition3 ? power1 : product20)
                        * (g_windAnimationParams.global.y * (sum54 * sum54 + sum52 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                    value12 = length(blended3.yzx) * normalize(float3(sum55.x, blended3.z, sum55.y));
                }
                else
                {
                    float2 sum56 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product21 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum57 = g_instances[0].pos.y + g_instances[0].pos.x + g_windAnimationParams.branch.x;
                    float sum58 = sum57 + input.texcoord1.y;
                    float sum59 = frac(sum58 + 0.5) * 2.0 - 1.0;
                    float sum60 = frac(sum57 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                    float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                    float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                    float sum65 = sum62 * 2.0;
                    float sum66 = sum63 * 2.0;
                    float sum67 = sum64 * 2.0;
                    float product22 = sum67 * sum66;
                    bool condition4 = product22 < 0.0;
                    float value9 = condition4 ? -1.0 : 1.0;
                    float value10 = condition4 ? -product22 : product22;
                    float product23 = lerp(value10 * (value9 - sum66 * sum67) + product22, value9, value10)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum68 = frac(sum57 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum69 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                    float value11 = g_windBranchOscComplex ? product23 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum65 : sum69 * 2.0 * sum65 + sum65;
                    float3 blended4 = lerp(float3(sum56.yx * input.texcoord1.x * value11
                        * g_windAnimationParams.branch.y + sum1.xy, product21 * value11
                        * g_windAnimationParams.branch.y + sum1.z), sum1, g_instances[0].right_lod.w * 0.5);
                    float product24 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition5 = product24 != 0.0;
                    float power2 = pow(abs(product24), g_windAnimationParams.global.w);
                    float sum70 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum71 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
                    float sum72 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                    float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                    float sum74 = sum73 * 2.0;
                    float2 sum75 = g_windVector.xz
                        * ((condition5 ? power2 : product24)
                        * (g_windAnimationParams.global.y * (sum74 * sum74 + sum72 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                    value12 = length(blended4.yzx) * normalize(float3(sum75.x, blended4.z, sum75.y));
                }

                value13 = value12.xzy;
            }

            sum1 = lerp(sum1, value13.yxz, g_instances[0].up_opacity.y * g_instances[0].up_opacity.y);
        }

        if (!(condition || g_forceFieldMode < 2))
        {
            float2 product25 = ratio * input.position2.xz;
            float value15, value14;

            if (g_modelType == 0)
            {
                value15 = 1.0 - saturate(sum1.z * g_instances[0].scale_ndist.y * 0.1);
                value14 = g_forceFactor * 0.2;
            }
            else
            {
                value15 = 1.0;
                value14 = g_forceFactor;
            }

            float3 sum76 = (1 < g_forceAnimationType ? 0.0 : product25.y * sum
                + (product25.x * g_instances[0].right_lod.zxy + input.position2.y * g_instances[0].up_opacity.zxy))
                + g_instances[0].pos.zxy;
            float3 transformed = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio1 = transformed.xy / transformed.z;
            bool2 condition6 = ratio1 >= -1.0;
            bool2 condition7 = 1.0 >= ratio1;
            bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
            float2 transformed1 = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value16;

            if (!condition8)
            {
                float3 transformed2 = mul(float4(sum76.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio2 = transformed2.xy / transformed2.z;
                bool2 condition9 = ratio2 >= -1.0;
                bool2 condition10 = 1.0 >= ratio2;
                bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;

                transformed1 = condition11 ? mul(float4(sum76.yzx, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value16 = condition11 ? 1 : -1;
            }
            else
            {
                value16 = !condition8 ? -1 : 0;
            }

            bool condition12 = value16 >= 0;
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
            float2 product26 = value14 * value15 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
            float vectorLength1 = length(product26);
            bool condition14 = 0.001 < vectorLength1;
            float2 ratio3 = product26 / vectorLength1;
            float value17 = min(vectorLength1, 1.0);
            float value18 = sqrt(1.0 - value17 * value17);
            float product27 = ratio3.y * value17;
            float product28 = -(ratio3.x * -value17) * sum1.z;

            sum1 = condition13 ? (condition14
                ? float3(sum1.x + product27 * sum1.z, sum1.y + product28, 0.0 + sum1.z * value18) : sum1) : sum1;
        }
    }

    float3 sum77 = sum1 * g_instances[0].scale_ndist.y + g_instances[0].pos.zxy;
    float4 transformed3 = mul(float4(sum77.yzx, 1.0), g_viewProjMat);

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
        output.texcoord1.xyz = mul(float4(sum77.yzx, 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed3.z;

    return output;
}

VS_OUTPUT_4 fxo_entry31(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_4 output;
    float3 sum = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float3 blended = lerp(input.position0.xyz, input.position1.xyz, input.texcoord4.w - floor(input.texcoord4.w));
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float2 product = ratio * blended.xz;
    float3 sum1 = product.y * sum + (product.x * input.texcoord4.zxy + blended.y * input.texcoord5.zxy);

    output.texcoord0 = float3(input.texcoord0, saturate(input.texcoord4.w - 2.0));

    if (ShadowAlgo <= 1)
    {
        bool condition = g_windQuality >= 3;

        if (!(0.0 >= g_windVector.w || condition))
        {
            float3 value13;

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

                value13 = float3(g_windVector.xz
                    * ((condition1 ? power : product1)
                    * (g_windAnimationParams.global.y * (sum6 * sum6 + sum4 * 2.0)
                    + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + sum1.yx, sum1.z);
            }
            else
            {
                float3 value12;

                if (g_windQuality == 0)
                {
                    float3 sum7 = input.normal0.z * sum
                        + (input.normal0.x * input.texcoord4.zxy + input.normal0.y * input.texcoord5.zxy);
                    float sum8 = frac(sum1.z + sum1.y + g_windAnimationParams.leaf1Ripple.x + 0.5) * 2.0 - 1.0;
                    float sum10 = frac(input.texcoord2.y) * 2.0 - 1.0;
                    float2 sum9 = frac(input.texcoord2.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float3 value = frac((input.position2.xyz + input.texcoord2.y) * 30.3);
                    float sum11 = value.z + (value.y + value.x);
                    float sum12 = frac(g_windAnimationParams.leaf1Tumble.x * 0.75 - sum11 + 0.5) * 2.0 - 1.0;
                    float sum13 = frac(sum11 + g_windAnimationParams.leaf1Tumble.x + 0.5) * 2.0 - 1.0;
                    float sum14 = abs(sum12) * abs(sum12) * (3.0 - abs(sum12) * 2.0) - 0.5;
                    float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
                    float sum16 = sum14 * 2.0;
                    float sum17 = sum15 * 2.0;
                    float3 sum18 = sum7 * dot((abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5).xx,
                        g_windAnimationParams.leaf1Ripple.y.xx) * input.texcoord2.x + sum1 - input.position2.zxy;
                    float vectorLength = length(sum18.yzx);
                    float product2 = (sum16 * sum16 + sum17)
                        * (input.texcoord2.x * g_windAnimationParams.leaf1Tumble.z);
                    float value1 = sin(product2);
                    float value2 = cos(product2);
                    float sum19 = 1.0 - value2;
                    float product3 = sum9.x * sum19;
                    float product4 = sum10 * sum19;
                    float2 product5 = sum9 * value1;
                    float product6 = sum10 * value1;
                    float product8 = product3 * sum10;
                    float sum21 = product8 + product5.y;
                    float2 product7 = product3 * sum9;
                    float sum20 = product7.y + product6;
                    float sum22 = product7.x + value2;
                    float sum23 = product4 * sum10 + value2;
                    float product9 = product4 * sum9.y;
                    float sum24 = product9 - product5.x;
                    float sum25 = product8 - product5.y;
                    float sum26 = product7.y - product6;
                    float sum27 = product9 + product5.x;
                    float blended1 = lerp(value2, 1.0, sum9.y * sum9.y);
                    float2 product10 = sum9 * g_windVector.zy;
                    float2 product11 = sum9 * g_windVector.yx;
                    float value3 = min(max(dot(g_windVector.xyz, float3(sum9.x, sum10, sum9.y)), -1.0), 1.0);
                    float3 direction = normalize(float3(sum10 * g_windVector.z - product10.y, product11.x - sum10
                        * g_windVector.x, value3 + (product11.y - product10.x)));
                    float value4 = sqrt(1.0 - abs(value3));
                    float sum28 = ((0.074261 - abs(value3) * 0.0187293) * abs(value3) - 0.2121144) * abs(value3)
                        + 1.5707288;
                    float sum29 = 3.1415927 - value4 * sum28 * 2.0;
                    float product12 = ((sum28 * value4 + (value3 < -value3 ? sum29 : 0.0))
                        * g_windAnimationParams.leaf1Tumble.w + (sum16 - sum17 * sum17)
                        * g_windAnimationParams.leaf1Tumble.y) * input.texcoord2.x;
                    float value5 = cos(product12);
                    float2 product13 = direction.xz * (1.0 - value5);
                    float3 product14 = direction * sin(product12);
                    float2 product15 = product13.x * direction.yz;
                    float2 sum30 = product15 + product14.zy;
                    float2 sum31 = product13 * direction.xz + value5;
                    float product16 = product13.y * direction.y;
                    float sum32 = product16 - product14.x;
                    float2 sum33 = product15 - product14.zy;
                    float sum34 = product16 + product14.x;
                    float blended2 = lerp(value5, 1.0, direction.y * direction.y);
                    float dotProduct = dot(float3(sum22, sum25, sum20), float3(sum31.x, sum30.y, sum33.x));
                    float dotProduct1 = dot(float3(sum22, sum20, sum25), float3(sum33.y, sum34, sum31.y));
                    float dotProduct2 = dot(float3(sum22, sum25, sum20), float3(sum30.x, sum32, blended2));
                    float dotProduct3 = dot(float3(sum21, sum23, sum24), float3(sum31.x, sum30.y, sum33.x));
                    float dotProduct4 = dot(float3(sum21, sum24, sum23), float3(sum33.y, sum34, sum31.y));
                    float dotProduct5 = dot(float3(sum21, sum23, sum24), float3(sum30.x, sum32, blended2));
                    float dotProduct6 = dot(float3(sum26, sum27, blended1), float3(sum31.x, sum30.y, sum33.x));
                    float3 sum35 = normalize(float3(dot(float3(dotProduct, dotProduct1, dotProduct2), sum18.yzx),
                        dot(float3(dotProduct3, dotProduct4, dotProduct5), sum18.yzx),
                        dot(float3(dotProduct6, dot(float3(sum26, blended1, sum27), float3(sum33.y, sum34, sum31.y)),
                        dot(float3(sum26, sum27, blended1), float3(sum30.x, sum32, blended2))), sum18.yzx)))
                        * vectorLength + input.position2.xyz;
                    float2 sum36 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product17 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum37 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                    float sum38 = sum37 + input.texcoord1.y;
                    float sum39 = frac(sum38 + 0.5) * 2.0 - 1.0;
                    float sum40 = frac(sum37 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum41 = frac(sum38 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum42 = abs(sum39) * abs(sum39) * (3.0 - abs(sum39) * 2.0) - 0.5;
                    float sum43 = abs(sum40) * abs(sum40) * (3.0 - abs(sum40) * 2.0) - 0.5;
                    float sum44 = abs(sum41) * abs(sum41) * (3.0 - abs(sum41) * 2.0) - 0.5;
                    float sum45 = sum42 * 2.0;
                    float sum46 = sum43 * 2.0;
                    float sum47 = sum44 * 2.0;
                    float product18 = sum47 * sum46;
                    bool condition2 = product18 < 0.0;
                    float value6 = condition2 ? -1.0 : 1.0;
                    float value7 = condition2 ? -product18 : product18;
                    float product19 = lerp(value7 * (value6 - sum46 * sum47) + product18, value6, value7)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum48 = frac(sum37 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum49 = abs(sum48) * abs(sum48) * (3.0 - abs(sum48) * 2.0) - 0.5;
                    float value8 = g_windBranchOscComplex ? product19 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum45 : sum49 * 2.0 * sum45 + sum45;
                    float3 blended3 = lerp(float3(value8 * (sum36.yx * input.texcoord1.x)
                        * g_windAnimationParams.branch.y + sum35.zx, value8 * product17
                        * g_windAnimationParams.branch.y + sum35.y), sum1, input.texcoord4.w * 0.5);
                    float product20 = max(blended3.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition3 = product20 != 0.0;
                    float power1 = pow(abs(product20), g_windAnimationParams.global.w);
                    float sum50 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum51 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                    float sum52 = abs(sum50) * abs(sum50) * (3.0 - abs(sum50) * 2.0) - 0.5;
                    float sum53 = abs(sum51) * abs(sum51) * (3.0 - abs(sum51) * 2.0) - 0.5;
                    float sum54 = sum53 * 2.0;
                    float2 sum55 = g_windVector.xz
                        * ((condition3 ? power1 : product20)
                        * (g_windAnimationParams.global.y * (sum54 * sum54 + sum52 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended3.yx;

                    value12 = length(blended3.yzx) * normalize(float3(sum55.x, blended3.z, sum55.y));
                }
                else
                {
                    float2 sum56 = frac(input.texcoord1.y * float2(0.0625, 16.0)) * 2.0 - 1.0;
                    float product21 = (frac(input.texcoord1.y) * 2.0 - 1.0) * input.texcoord1.x;
                    float sum57 = input.texcoord3.y + input.texcoord3.x + g_windAnimationParams.branch.x;
                    float sum58 = sum57 + input.texcoord1.y;
                    float sum59 = frac(sum58 + 0.5) * 2.0 - 1.0;
                    float sum60 = frac(sum57 * g_windAnimationParams.branchTwitch.y + input.texcoord1.y + 0.5) * 2.0
                        - 1.0;
                    float sum61 = frac(sum58 * g_windAnimationParams.branchTwitch.y * 0.5 + 0.5) * 2.0 - 1.0;
                    float sum62 = abs(sum59) * abs(sum59) * (3.0 - abs(sum59) * 2.0) - 0.5;
                    float sum63 = abs(sum60) * abs(sum60) * (3.0 - abs(sum60) * 2.0) - 0.5;
                    float sum64 = abs(sum61) * abs(sum61) * (3.0 - abs(sum61) * 2.0) - 0.5;
                    float sum65 = sum62 * 2.0;
                    float sum66 = sum63 * 2.0;
                    float sum67 = sum64 * 2.0;
                    float product22 = sum67 * sum66;
                    bool condition4 = product22 < 0.0;
                    float value9 = condition4 ? -1.0 : 1.0;
                    float value10 = condition4 ? -product22 : product22;
                    float product23 = lerp(value10 * (value9 - sum66 * sum67) + product22, value9, value10)
                        * g_windAnimationParams.branchTwitch.x;
                    float sum68 = frac(sum57 * 0.689 + input.texcoord1.y + 0.5) * 2.0 - 1.0;
                    float sum69 = abs(sum68) * abs(sum68) * (3.0 - abs(sum68) * 2.0) - 0.5;
                    float value11 = g_windBranchOscComplex ? product23 * (1.0 - g_windVector.w)
                        + (1.0 - g_windAnimationParams.branchTwitch.x) * sum65 : sum69 * 2.0 * sum65 + sum65;
                    float3 blended4 = lerp(float3(sum56.yx * input.texcoord1.x * value11
                        * g_windAnimationParams.branch.y + sum1.xy, product21 * value11
                        * g_windAnimationParams.branch.y + sum1.z), sum1, input.texcoord4.w * 0.5);
                    float product24 = max(blended4.z - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
                        * g_windAnimationParams.global.z;
                    bool condition5 = product24 != 0.0;
                    float power2 = pow(abs(product24), g_windAnimationParams.global.w);
                    float sum70 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
                    float sum71 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
                    float sum72 = abs(sum70) * abs(sum70) * (3.0 - abs(sum70) * 2.0) - 0.5;
                    float sum73 = abs(sum71) * abs(sum71) * (3.0 - abs(sum71) * 2.0) - 0.5;
                    float sum74 = sum73 * 2.0;
                    float2 sum75 = g_windVector.xz
                        * ((condition5 ? power2 : product24)
                        * (g_windAnimationParams.global.y * (sum74 * sum74 + sum72 * 2.0)
                        + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z)) + blended4.yx;

                    value12 = length(blended4.yzx) * normalize(float3(sum75.x, blended4.z, sum75.y));
                }

                value13 = value12.xzy;
            }

            sum1 = lerp(sum1, value13.yxz, input.texcoord5.y * input.texcoord5.y);
        }

        if (!(condition || g_forceFieldMode < 2))
        {
            float2 product25 = ratio * input.position2.xz;
            float value15, value14;

            if (g_modelType == 0)
            {
                value15 = 1.0 - saturate(sum1.z * input.texcoord6.y * 0.1);
                value14 = g_forceFactor * 0.2;
            }
            else
            {
                value15 = 1.0;
                value14 = g_forceFactor;
            }

            float3 sum76 = (1 < g_forceAnimationType ? 0.0 : product25.y * sum
                + (product25.x * input.texcoord4.zxy + input.position2.y * input.texcoord5.zxy)) + input.texcoord3.zxy;
            float3 transformed = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].cullMatrix).xyw;
            float2 ratio1 = transformed.xy / transformed.z;
            bool2 condition6 = ratio1 >= -1.0;
            bool2 condition7 = 1.0 >= ratio1;
            bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
            float2 transformed1 = mul(float4(sum76.yzx, 1.0), g_afCascade0[0].textureMatrix).xy;
            int value16;

            if (!condition8)
            {
                float3 transformed2 = mul(float4(sum76.yzx, 1.0), g_afCascade0[1].cullMatrix).xyw;
                float2 ratio2 = transformed2.xy / transformed2.z;
                bool2 condition9 = ratio2 >= -1.0;
                bool2 condition10 = 1.0 >= ratio2;
                bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;

                transformed1 = condition11 ? mul(float4(sum76.yzx, 1.0), g_afCascade0[1].textureMatrix).xy
                    : transformed1;
                value16 = condition11 ? 1 : -1;
            }
            else
            {
                value16 = !condition8 ? -1 : 0;
            }

            bool condition12 = value16 >= 0;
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
            float2 product26 = value14 * value15 * 0.04 * (condition12 ? afAtlasTexture0Xy : 0.0);
            float vectorLength1 = length(product26);
            bool condition14 = 0.001 < vectorLength1;
            float2 ratio3 = product26 / vectorLength1;
            float value17 = min(vectorLength1, 1.0);
            float value18 = sqrt(1.0 - value17 * value17);
            float product27 = ratio3.y * value17;
            float product28 = -(ratio3.x * -value17) * sum1.z;

            sum1 = condition13 ? (condition14
                ? float3(sum1.x + product27 * sum1.z, sum1.y + product28, 0.0 + sum1.z * value18) : sum1) : sum1;
        }
    }

    float3 product29 = sum1 * input.texcoord6.y;
    float sum77 = product29.y + input.texcoord3.x;
    float sum78 = product29.z + input.texcoord3.y;
    float sum79 = product29.x + input.texcoord3.z;
    float4 transformed3 = mul(float4(float3(sum77, sum78, sum79), 1.0), g_viewProjMat);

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
        output.texcoord1.xyz = mul(float4(float3(sum77, sum78, sum79), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed3.z;

    return output;
}

technique ALBEDO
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
            ColorWriteMask0 = RED | GREEN | BLUE;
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1();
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1();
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry1();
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
        VertexShader = compile vs_4_0 fxo_entry5();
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
        VertexShader = compile vs_4_0 fxo_entry6(g_displaceMapEnabled, g_physicsEnabled);
        PixelShader = compile ps_4_0 fxo_entry7();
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
        VertexShader = compile vs_4_0 fxo_entry8(g_displaceMapEnabled, g_drawMode, g_physicsEnabled, g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry9(g_drawMode, g_grassBlendToTerrain, g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry10();
        PixelShader = compile ps_4_0 fxo_entry7();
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
        VertexShader = compile vs_4_0 fxo_entry11();
        PixelShader = compile ps_4_0 fxo_entry12(g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry13();
        PixelShader = compile ps_4_0 fxo_entry14(g_gbufferDepthClip);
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
        VertexShader = compile vs_4_0 fxo_entry15();
        PixelShader = compile ps_4_0 fxo_entry16();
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
        VertexShader = compile vs_4_0 fxo_entry17(g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry18(g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry10();
        PixelShader = compile ps_4_0 fxo_entry7();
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
        VertexShader = compile vs_4_0 fxo_entry19();
        PixelShader = compile ps_4_0 fxo_entry12(g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry20();
        PixelShader = compile ps_4_0 fxo_entry21();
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
        VertexShader = compile vs_4_0 fxo_entry22(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry23(g_shadowAlgo);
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
        VertexShader = compile vs_4_0 fxo_entry24();
        PixelShader = compile ps_4_0 fxo_entry25();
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
        VertexShader = compile vs_4_0 fxo_entry26();
        PixelShader = compile ps_4_0 fxo_entry25();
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
        VertexShader = compile vs_4_0 fxo_entry27();
        PixelShader = compile ps_4_0 fxo_entry25();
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
        VertexShader = compile vs_4_0 fxo_entry28();
        PixelShader = compile ps_4_0 fxo_entry25();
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
        VertexShader = compile vs_4_0 fxo_entry29();
        PixelShader = compile ps_4_0 fxo_entry25();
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
        VertexShader = compile vs_4_0 fxo_entry30(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry23(g_shadowAlgo);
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
        VertexShader = compile vs_4_0 fxo_entry31(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry23(g_shadowAlgo);
    }
}

