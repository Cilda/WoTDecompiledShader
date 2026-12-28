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
selection bool g_BBCrossFade = false : [true, false];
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

sampler diffuseSamplerBBSampler = sampler_state
{
    Texture = g_diffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = -1.5;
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

sampler normalSamplerBBSampler = sampler_state
{
    Texture = g_normalMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = -1.5;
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
    float4 color0 : COLOR0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float2 color1 : COLOR1;
    float4 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float3 texcoord7 : TEXCOORD7;
    float4 texcoord6 : TEXCOORD6;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
    float4 texcoord13 : TEXCOORD13;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
    float4 texcoord13 : TEXCOORD13;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
    float4 texcoord13 : TEXCOORD13;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
    float4 texcoord13 : TEXCOORD13;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool WriteGBufferVelocity)
{
    VS_OUTPUT output;
    float ratio = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y;
    float product = ratio * input.position0.x;
    float product1 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float3 sum = input.position0.w * float3(1.0, -1.0, -1.0) + float3(0.0, 1.0, 0.0);
    bool condition = 0.0 < input.position0.w;
    float3 direction = normalize(g_instances[0].pos.xyz - g_cameraPos.xyz);
    float3 direction1 = normalize(g_instances[0].up_opacity.xyz * direction.yzx - direction
        * g_instances[0].up_opacity.yzx);
    float3 sum1 = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    float3 value1 = condition ? g_instances[0].up_opacity.xyz : g_instances[0].up_opacity.xyz;
    float3 value2 = condition ? direction1 * g_instances[0].up_opacity.xyz - direction1.yzx
        * g_instances[0].up_opacity.zxy : sum1.zxy;
    float3 value = condition ? direction1 : g_instances[0].right_lod.zxy;
    float dotProduct = dot(float3(product, input.position0.y, product1), float3(value.y, value1.x, value2.z));
    float dotProduct1 = dot(float3(product, input.position0.y, product1), float3(value.z, value1.y, value2.x));
    float dotProduct2 = dot(float3(input.position0.y, product1, product), float3(value1.z, value2.y, value.x));
    float dotProduct3 = dot(sum.yz, float2(value1.x, value2.z));
    float dotProduct4 = dot(sum.yz, float2(value1.y, value2.x));
    float dotProduct5 = dot(sum.yz, float2(value1.z, value2.y));
    bool condition1 = 0.0 >= g_windVector.w || g_windQuality >= 3;
    float product3 = g_instances[0].up_opacity.y * g_instances[0].up_opacity.y;
    float sum7 = (condition1 ? dotProduct1 : product3 * 0.0 + dotProduct1) * g_instances[0].scale_ndist.y
        + g_instances[0].pos.y;
    float product5 = max(dotProduct1 - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
        * g_windAnimationParams.global.z;
    bool condition3 = product5 != 0.0;
    float power1 = pow(abs(product5), g_windAnimationParams.global.w);
    float sum8 = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
    float sum9 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
    float sum10 = abs(sum8) * abs(sum8) * (3.0 - abs(sum8) * 2.0) - 0.5;
    float sum11 = abs(sum9) * abs(sum9) * (3.0 - abs(sum9) * 2.0) - 0.5;
    float sum12 = sum11 * 2.0;
    float2 product6 = product3
        * ((condition3 ? power1 : product5)
        * (g_windAnimationParams.global.y * (sum12 * sum12 + sum10 * 2.0) + g_windAnimationParams.branchAdherences.x
        / g_windAnimationParams.global.z) * g_windVector.xz);
    float sum13 = (condition1 ? dotProduct : product6.x + dotProduct) * g_instances[0].scale_ndist.y
        + g_instances[0].pos.x;
    float sum14 = (condition1 ? dotProduct2 : product6.y + dotProduct2) * g_instances[0].scale_ndist.y
        + g_instances[0].pos.z;
    float3 direction2 = normalize(g_instances[0].pos.xyz - g_billboardCameraPosition.xyz);
    float3 value3 = condition ? float3(dotProduct3, dotProduct4, dotProduct5) : g_instances[0].up_opacity.xyz;
    float factor = saturate(g_instances[0].right_lod.w - 2.0);
    float value13;
    float2 value11, value12;

    if (condition)
    {
        float2 direction3 = normalize(float2(dot(-direction2, g_instances[0].right_lod.xyz),
            dot(-direction2, sum1.yzx)));
        float value4 = sqrt(1.0 - abs(direction3.x));
        float sum15 = ((0.074261 - abs(direction3.x) * 0.0187293) * abs(direction3.x) - 0.2121144) * abs(direction3.x)
            + 1.5707288;
        float sum16 = sum15 * value4 + (direction3.x < -direction3.x ? 3.1415927 - value4 * sum15 * 2.0 : 0.0);
        float value5 = 0.0 < direction3.y ? sum16 : 6.283185 - sum16;
        float value6 = floor(value5 * 1.2732396);
        int value7 = int(value6);
        bool condition4 = value7 == 6;
        bool condition5 = value7 == 5;
        bool condition6 = value7 == 4;
        bool condition7 = value7 == 3;
        bool condition8 = value7 == 2;
        bool condition9 = value7 == 1;
        bool condition10 = value7 == 0;
        float2 value8 = value7 == 7 ? input.texcoord13.zw : input.texcoord10.xy;
        int value9 = value7 + 1;
        bool condition11 = value9 == 6;
        bool condition12 = value9 == 5;
        bool condition13 = value9 == 4;
        bool condition14 = value9 == 3;
        bool condition15 = value9 == 2;
        bool condition16 = value9 == 1;
        bool condition17 = value9 == 0;
        float2 value10 = value9 == 7 ? input.texcoord13.zw : input.texcoord10.xy;

        value11 = condition10 ? input.texcoord10.xy : condition9 ? input.texcoord10.zw : condition8
            ? input.texcoord11.xy : condition7 ? input.texcoord11.zw : condition6 ? input.texcoord12.xy : condition5
            ? input.texcoord12.zw : condition4 ? input.texcoord13.xy : value8;
        value13 = (value5 - value6 * 0.7853981) * 1.2732396;
        value12 = condition17 ? input.texcoord10.xy : condition16 ? input.texcoord10.zw : condition15
            ? input.texcoord11.xy : condition14 ? input.texcoord11.zw : condition13 ? input.texcoord12.xy : condition12
            ? input.texcoord12.zw : condition11 ? input.texcoord13.xy : value10;
    }
    else
    {
        value11 = input.texcoord10.xy;
        value13 = 0.0;
        value12 = input.texcoord10.xy;
    }

    float ratio1 = input.position0.y / g_tintParams.y;
    float sum17 = g_instances[0].tint.w * 5.0 - 4.0;
    float sum18 = 1.0 - sum17;
    float ratio2 = input.position0.y / g_modelHeightUnscaled;
    float sum19 = 0.5 - g_instances[0].tint.w;

    output.sv_position0 = mul(float4(float3(sum13, sum7, sum14), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_tintMapEnabled ? g_instances[0].pos.xyz : g_instances[0].tint.xyz, 1.0);
    output.texcoord0 = float3(value11,
        max(1.0 - factor, 1.0 - saturate((input.position0.w * 0.35000002 + 1.15) * abs(dot(value3, -direction2)))));
    output.texcoord1 = float4(dotProduct3, dotProduct4, dotProduct5, 1.0);
    output.color1 = float2(g_tintMapEnabled ? ratio1 : max(sum19 * 2.0, 0.0), g_tintMapEnabled ? 0.0
        : max((ratio2 - sum17) / sum18, 0.0));
    output.texcoord2 = float4(sum13, sum7, sum14, 1.0);
    output.texcoord3 = g_normalMapEnabled ? value.yzx : 0.0;
    output.texcoord4 = float3(g_normalMapEnabled ? dot(sum.xy, float2(value1.x, value2.z)) : 0.0, g_normalMapEnabled
        ? dot(sum.xy, float2(value1.y, value2.x)) : 0.0, g_normalMapEnabled ? dot(sum.xy, float2(value1.z, value2.y))
        : 0.0);
    output.texcoord7 = 0.0;
    output.texcoord6 = float4(value12, value13, input.position0.w * g_instances[0].scale_ndist.x);

    if (WriteGBufferVelocity)
    {
        float product2 = max(dotProduct1 - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
            * g_prevWindAnimationParams.global.z;
        bool condition2 = product2 != 0.0;
        float power = pow(abs(product2), g_prevWindAnimationParams.global.w);
        float sum2 = frac(g_instances[0].pos.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
        float sum3 = frac(g_prevWindAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
        float sum4 = abs(sum2) * abs(sum2) * (3.0 - abs(sum2) * 2.0) - 0.5;
        float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
        float sum6 = sum5 * 2.0;
        float2 product4 = product3
            * ((condition2 ? power : product2)
            * (g_prevWindAnimationParams.global.y * (sum6 * sum6 + sum4 * 2.0)
            + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z) * g_windVector.xz);

        output.texcoord5 = mul(float4(float3((condition1 ? dotProduct : product4.x + dotProduct)
            * g_instances[0].scale_ndist.y + g_instances[0].pos.x, sum7,
            (condition1 ? dotProduct2 : product4.y + dotProduct2) * g_instances[0].scale_ndist.y
            + g_instances[0].pos.z), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool BBCrossFade, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float4 diffuseMapSample = tex2D(diffuseSamplerBBSampler, input.texcoord0.xy);
    float sum2 = 1.0 - (1.0 - input.texcoord0.z);
    float4 noiseMapSample1 = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
    float value2;

    if (sum2 < 0.9375)
    {
        value2 = floor(sum2 + noiseMapSample1.y);
    }
    else
    {
        value2 = 1.0;
    }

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

    float value1;
    float3 blended;
    float4 diffuseMapXyzw;

    if (BBCrossFade)
    {
        float4 specularMapSample1 = tex2D(specularSampler, input.texcoord6.xy);
        float sum = 1.0 - (1.0 - input.texcoord6.z);
        float4 noiseMapSample = tex2D(noiseMapSampler, input.texcoord0.xy * 8.0);
        float value;

        if (sum < 0.9375)
        {
            value = floor(sum + noiseMapSample.y);
        }
        else
        {
            value = 1.0;
        }

        value1 = specularMapSample.w < 0.001 || specularMapSample1.w < 0.001 ? (input.texcoord6.z >= 0.5 ? 1.0 : 0.0)
            : value;
        blended = lerp(specularMapSample.xyw, specularMapSample1.xyw, value1);
        diffuseMapXyzw = lerp(diffuseMapSample, tex2D(diffuseSamplerBBSampler, input.texcoord6.xy), value1);
    }
    else
    {
        diffuseMapXyzw = diffuseMapSample;
    }

    float4 normalMapXyzw;

    if (g_normalMapEnabled)
    {
        float4 normalMapSample = tex2D(normalSamplerBBSampler, input.texcoord0.xy);

        if (BBCrossFade)
        {
            normalMapXyzw = lerp(normalMapSample, tex2D(normalSamplerBBSampler, input.texcoord6.xy), value1);
        }
        else
        {
            normalMapXyzw = normalMapSample;
        }
    }
    else
    {
        normalMapXyzw = 0.0;
    }

    float2 specularMapXw;

    if (BBCrossFade)
    {
        specularMapXw = blended.xz;
    }
    else
    {
        specularMapXw = specularMapSample.xw;
    }

    float3 sum1 = normalMapXyzw.xyz * 2.0 - 1.0;

    if (diffuseMapXyzw.w * (1.0 - value2) - g_alphaThreshold < 0.0)
    {
        discard;
    }

    float product = specularMapXw.x * input.texcoord2.w;
    float product1 = product * product;

    if (BBCrossFade)
    {
        output.sv_target0.yz = blended.yz;
    }
    else
    {
        output.sv_target0.yz = specularMapSample.yw;
    }

    output.sv_target0.xw = float2(((normalMapXyzw.w * 20.0 - 10.0) * input.texcoord6.w + 10.0) * 0.05, 0.027450982);
    output.sv_target1 = float4((g_normalMapEnabled ? sum1.z * input.texcoord1.xyz
        + (sum1.x * input.texcoord3 + sum1.y * input.texcoord4) : input.texcoord1.xyz) * 0.5 + 0.5, 1.0
        - input.texcoord2.w * specularMapXw.x);
    output.sv_target2 = float4(lerp(diffuseMapXyzw.xyz, diffuseMapXyzw.xyz * input.color0.xyz * 2.0,
        (input.color1.x * (specularMapXw.y - specularMapXw.y * product1) + product1 * specularMapXw.y)
        * input.color1.y), g_materialUsage.w * g_materialUsage.y);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float product = ratio * input.position0.x;
    float product1 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float3 sum = input.position0.w * float3(1.0, -1.0, -1.0) + float3(0.0, 1.0, 0.0);
    bool condition = 0.0 < input.position0.w;
    float3 direction = normalize(input.texcoord3.xyz - g_cameraPos.xyz);
    float3 direction1 = normalize(input.texcoord5.xyz * direction.yzx - direction * input.texcoord5.yzx);
    float3 sum1 = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float value1 = condition ? input.texcoord5.x : input.texcoord5.x;
    float value3 = condition ? input.texcoord5.y : input.texcoord5.y;
    float value4 = condition ? input.texcoord5.z : input.texcoord5.z;
    float3 value2 = condition ? direction1 * input.texcoord5.xyz - direction1.yzx * input.texcoord5.zxy : sum1.zxy;
    float3 value = condition ? direction1 : input.texcoord4.zxy;
    float dotProduct = dot(float3(product, input.position0.y, product1), float3(value.y, value1, value2.z));
    float dotProduct1 = dot(float3(product, input.position0.y, product1), float3(value.z, value3, value2.x));
    float dotProduct2 = dot(float3(input.position0.y, product1, product), float3(value4, value2.y, value.x));
    float dotProduct3 = dot(sum.yz, float2(value1, value2.z));
    float dotProduct4 = dot(sum.yz, float2(value3, value2.x));
    float dotProduct5 = dot(sum.yz, float2(value4, value2.y));
    bool condition1 = 0.0 >= g_windVector.w || g_windQuality >= 3;
    float product2 = max(dotProduct1 - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
        * g_windAnimationParams.global.z;
    bool condition2 = product2 != 0.0;
    float power = pow(abs(product2), g_windAnimationParams.global.w);
    float sum2 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
    float sum3 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
    float sum4 = abs(sum2) * abs(sum2) * (3.0 - abs(sum2) * 2.0) - 0.5;
    float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
    float sum6 = sum5 * 2.0;
    float product3 = input.texcoord5.y * input.texcoord5.y;
    float2 product4 = product3
        * ((condition2 ? power : product2)
        * (g_windAnimationParams.global.y * (sum6 * sum6 + sum4 * 2.0) + g_windAnimationParams.branchAdherences.x
        / g_windAnimationParams.global.z) * g_windVector.xz);
    float sum7 = (condition1 ? dotProduct : product4.x + dotProduct) * input.texcoord6.y + input.texcoord3.x;
    float sum8 = (condition1 ? dotProduct1 : product3 * 0.0 + dotProduct1) * input.texcoord6.y + input.texcoord3.y;
    float sum9 = (condition1 ? dotProduct2 : product4.y + dotProduct2) * input.texcoord6.y + input.texcoord3.z;
    float3 direction2 = normalize(input.texcoord3.xyz - g_billboardCameraPosition.xyz);
    float value5 = condition ? dotProduct3 : input.texcoord5.x;
    float value6 = condition ? dotProduct4 : input.texcoord5.y;
    float value7 = condition ? dotProduct5 : input.texcoord5.z;
    float factor = saturate(input.texcoord4.w - 2.0);
    float value17;
    float2 value15, value16;

    if (condition)
    {
        float2 direction3 = normalize(float2(dot(-direction2, input.texcoord4.xyz), dot(-direction2, sum1.yzx)));
        float value8 = sqrt(1.0 - abs(direction3.x));
        float sum10 = ((0.074261 - abs(direction3.x) * 0.0187293) * abs(direction3.x) - 0.2121144) * abs(direction3.x)
            + 1.5707288;
        float sum11 = sum10 * value8 + (direction3.x < -direction3.x ? 3.1415927 - value8 * sum10 * 2.0 : 0.0);
        float value9 = 0.0 < direction3.y ? sum11 : 6.283185 - sum11;
        float value10 = floor(value9 * 1.2732396);
        int value11 = int(value10);
        bool condition3 = value11 == 6;
        bool condition4 = value11 == 5;
        bool condition5 = value11 == 4;
        bool condition6 = value11 == 3;
        bool condition7 = value11 == 2;
        bool condition8 = value11 == 1;
        bool condition9 = value11 == 0;
        float2 value12 = value11 == 7 ? input.texcoord13.zw : input.texcoord10.xy;
        int value13 = value11 + 1;
        bool condition10 = value13 == 6;
        bool condition11 = value13 == 5;
        bool condition12 = value13 == 4;
        bool condition13 = value13 == 3;
        bool condition14 = value13 == 2;
        bool condition15 = value13 == 1;
        bool condition16 = value13 == 0;
        float2 value14 = value13 == 7 ? input.texcoord13.zw : input.texcoord10.xy;

        value15 = condition9 ? input.texcoord10.xy : condition8 ? input.texcoord10.zw : condition7
            ? input.texcoord11.xy : condition6 ? input.texcoord11.zw : condition5 ? input.texcoord12.xy : condition4
            ? input.texcoord12.zw : condition3 ? input.texcoord13.xy : value12;
        value17 = (value9 - value10 * 0.7853981) * 1.2732396;
        value16 = condition16 ? input.texcoord10.xy : condition15 ? input.texcoord10.zw : condition14
            ? input.texcoord11.xy : condition13 ? input.texcoord11.zw : condition12 ? input.texcoord12.xy : condition11
            ? input.texcoord12.zw : condition10 ? input.texcoord13.xy : value14;
    }
    else
    {
        value15 = input.texcoord10.xy;
        value17 = 0.0;
        value16 = input.texcoord10.xy;
    }

    float ratio1 = input.position0.y / g_tintParams.y;
    float sum12 = input.texcoord7.w * 5.0 - 4.0;
    float sum13 = 1.0 - sum12;
    float ratio2 = input.position0.y / g_modelHeightUnscaled;
    float sum14 = 0.5 - input.texcoord7.w;

    output.sv_position0 = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_tintMapEnabled ? input.texcoord3.xyz : input.texcoord7.xyz, 1.0);
    output.texcoord0 = float3(value15,
        max(1.0 - factor, 1.0 - saturate((input.position0.w * 0.35000002 + 1.15)
        * abs(dot(float3(value5, value6, value7), -direction2)))));
    output.texcoord1 = float4(dotProduct3, dotProduct4, dotProduct5, 1.0);
    output.color1 = float2(g_tintMapEnabled ? ratio1 : max(sum14 * 2.0, 0.0), g_tintMapEnabled ? 0.0
        : max((ratio2 - sum12) / sum13, 0.0));
    output.texcoord2 = float4(sum7, sum8, sum9, 1.0);
    output.texcoord3 = g_normalMapEnabled ? value.yzx : 0.0;
    output.texcoord4 = float3(g_normalMapEnabled ? dot(sum.xy, float2(value1, value2.z)) : 0.0, g_normalMapEnabled
        ? dot(sum.xy, float2(value3, value2.x)) : 0.0, g_normalMapEnabled ? dot(sum.xy, float2(value4, value2.y))
        : 0.0);
    output.texcoord5 = 0.0;
    output.texcoord7 = 0.0;
    output.texcoord6 = float4(value16, value17, input.position0.w * input.texcoord6.x);

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT_2 input)
{
    VS_OUTPUT output;
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float product = ratio * input.position0.x;
    float product1 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float3 sum = input.position0.w * float3(1.0, -1.0, -1.0) + float3(0.0, 1.0, 0.0);
    bool condition = 0.0 < input.position0.w;
    float3 direction = normalize(input.texcoord3.xyz - g_cameraPos.xyz);
    float3 direction1 = normalize(input.texcoord5.xyz * direction.yzx - direction * input.texcoord5.yzx);
    float3 sum1 = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    float value1 = condition ? input.texcoord5.x : input.texcoord5.x;
    float value3 = condition ? input.texcoord5.y : input.texcoord5.y;
    float value4 = condition ? input.texcoord5.z : input.texcoord5.z;
    float3 value2 = condition ? direction1 * input.texcoord5.xyz - direction1.yzx * input.texcoord5.zxy : sum1.zxy;
    float3 value = condition ? direction1 : input.texcoord4.zxy;
    float dotProduct = dot(float3(product, input.position0.y, product1), float3(value.y, value1, value2.z));
    float dotProduct1 = dot(float3(product, input.position0.y, product1), float3(value.z, value3, value2.x));
    float dotProduct2 = dot(float3(input.position0.y, product1, product), float3(value4, value2.y, value.x));
    float dotProduct3 = dot(sum.yz, float2(value1, value2.z));
    float dotProduct4 = dot(sum.yz, float2(value3, value2.x));
    float dotProduct5 = dot(sum.yz, float2(value4, value2.y));
    float3 direction2 = normalize(input.texcoord9.xyz * direction.yzx - direction * input.texcoord9.yzx);
    float3 value5 = condition ? direction2 : input.texcoord8.zxy;
    float3 value6 = condition ? direction2 * input.texcoord9.xyz - direction2.yzx * input.texcoord9.zxy
        : input.texcoord8.zxy * input.texcoord9.xyz - input.texcoord8.xyz * input.texcoord9.zxy;
    float dotProduct6 = dot(float3(product, input.position0.y, product1),
        float3(value5.y, condition ? input.texcoord9.x : input.texcoord9.x, value6.z));
    float dotProduct7 = dot(float3(product, input.position0.y, product1),
        float3(value5.z, condition ? input.texcoord9.y : input.texcoord9.y, value6.x));
    float dotProduct8 = dot(float3(product, input.position0.y, product1),
        float3(value5.x, condition ? input.texcoord9.z : input.texcoord9.z, value6.y));
    bool condition1 = 0.0 >= g_windVector.w || g_windQuality >= 3;
    float product2 = max(dotProduct7 - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
        * g_prevWindAnimationParams.global.z;
    bool condition2 = product2 != 0.0;
    float power = pow(abs(product2), g_prevWindAnimationParams.global.w);
    float sum2 = frac(input.texcoord3.x + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
    float sum3 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
    float sum4 = abs(sum2) * abs(sum2) * (3.0 - abs(sum2) * 2.0) - 0.5;
    float sum5 = abs(sum3) * abs(sum3) * (3.0 - abs(sum3) * 2.0) - 0.5;
    float sum6 = sum5 * 2.0;
    float product3 = input.texcoord9.y * input.texcoord9.y;
    float sum8 = product3 * 0.0 + dotProduct7;
    float2 product4 = product3
        * ((condition2 ? power : product2)
        * (g_prevWindAnimationParams.global.y * (sum6 * sum6 + sum4 * 2.0)
        + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z) * g_windVector.xz);
    float sum7 = product4.x + dotProduct6;
    float sum9 = product4.y + dotProduct8;
    float product5 = max(dotProduct1 - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
        * g_windAnimationParams.global.z;
    bool condition3 = product5 != 0.0;
    float power1 = pow(abs(product5), g_windAnimationParams.global.w);
    float sum10 = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
    float sum11 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
    float sum12 = abs(sum10) * abs(sum10) * (3.0 - abs(sum10) * 2.0) - 0.5;
    float sum13 = abs(sum11) * abs(sum11) * (3.0 - abs(sum11) * 2.0) - 0.5;
    float sum14 = sum13 * 2.0;
    float product6 = input.texcoord5.y * input.texcoord5.y;
    float2 product7 = product6
        * ((condition3 ? power1 : product5)
        * (g_windAnimationParams.global.y * (sum14 * sum14 + sum12 * 2.0) + g_windAnimationParams.branchAdherences.x
        / g_windAnimationParams.global.z) * g_windVector.xz);
    float sum15 = (condition1 ? dotProduct : product7.x + dotProduct) * input.texcoord6.y + input.texcoord3.x;
    float sum16 = (condition1 ? dotProduct1 : product6 * 0.0 + dotProduct1) * input.texcoord6.y + input.texcoord3.y;
    float sum17 = (condition1 ? dotProduct2 : product7.y + dotProduct2) * input.texcoord6.y + input.texcoord3.z;
    float3 direction3 = normalize(input.texcoord3.xyz - g_billboardCameraPosition.xyz);
    float value7 = condition ? dotProduct3 : input.texcoord5.x;
    float value8 = condition ? dotProduct4 : input.texcoord5.y;
    float value9 = condition ? dotProduct5 : input.texcoord5.z;
    float factor = saturate(input.texcoord4.w - 2.0);
    float value19;
    float2 value17, value18;

    if (condition)
    {
        float2 direction4 = normalize(float2(dot(-direction3, input.texcoord4.xyz), dot(-direction3, sum1.yzx)));
        float value10 = sqrt(1.0 - abs(direction4.x));
        float sum18 = ((0.074261 - abs(direction4.x) * 0.0187293) * abs(direction4.x) - 0.2121144) * abs(direction4.x)
            + 1.5707288;
        float sum19 = sum18 * value10 + (direction4.x < -direction4.x ? 3.1415927 - value10 * sum18 * 2.0 : 0.0);
        float value11 = 0.0 < direction4.y ? sum19 : 6.283185 - sum19;
        float value12 = floor(value11 * 1.2732396);
        int value13 = int(value12);
        bool condition4 = value13 == 6;
        bool condition5 = value13 == 5;
        bool condition6 = value13 == 4;
        bool condition7 = value13 == 3;
        bool condition8 = value13 == 2;
        bool condition9 = value13 == 1;
        bool condition10 = value13 == 0;
        float2 value14 = value13 == 7 ? input.texcoord13.zw : input.texcoord10.xy;
        int value15 = value13 + 1;
        bool condition11 = value15 == 6;
        bool condition12 = value15 == 5;
        bool condition13 = value15 == 4;
        bool condition14 = value15 == 3;
        bool condition15 = value15 == 2;
        bool condition16 = value15 == 1;
        bool condition17 = value15 == 0;
        float2 value16 = value15 == 7 ? input.texcoord13.zw : input.texcoord10.xy;

        value17 = condition10 ? input.texcoord10.xy : condition9 ? input.texcoord10.zw : condition8
            ? input.texcoord11.xy : condition7 ? input.texcoord11.zw : condition6 ? input.texcoord12.xy : condition5
            ? input.texcoord12.zw : condition4 ? input.texcoord13.xy : value14;
        value19 = (value11 - value12 * 0.7853981) * 1.2732396;
        value18 = condition17 ? input.texcoord10.xy : condition16 ? input.texcoord10.zw : condition15
            ? input.texcoord11.xy : condition14 ? input.texcoord11.zw : condition13 ? input.texcoord12.xy : condition12
            ? input.texcoord12.zw : condition11 ? input.texcoord13.xy : value16;
    }
    else
    {
        value17 = input.texcoord10.xy;
        value19 = 0.0;
        value18 = input.texcoord10.xy;
    }

    float ratio1 = input.position0.y / g_tintParams.y;
    float sum20 = input.texcoord7.w * 5.0 - 4.0;
    float sum21 = 1.0 - sum20;
    float ratio2 = input.position0.y / g_modelHeightUnscaled;
    float sum22 = 0.5 - input.texcoord7.w;

    output.sv_position0 = mul(float4(float3(sum15, sum16, sum17), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_tintMapEnabled ? input.texcoord3.xyz : input.texcoord7.xyz, 1.0);
    output.texcoord0 = float3(value17,
        max(1.0 - factor, 1.0 - saturate((input.position0.w * 0.35000002 + 1.15)
        * abs(dot(float3(value7, value8, value9), -direction3)))));
    output.texcoord1 = float4(dotProduct3, dotProduct4, dotProduct5, 1.0);
    output.color1 = float2(g_tintMapEnabled ? ratio1 : max(sum22 * 2.0, 0.0), g_tintMapEnabled ? 0.0
        : max((ratio2 - sum20) / sum21, 0.0));
    output.texcoord2 = float4(sum15, sum16, sum17, 1.0);
    output.texcoord3 = g_normalMapEnabled ? value.yzx : 0.0;
    output.texcoord4 = float3(g_normalMapEnabled ? dot(sum.xy, float2(value1, value2.z)) : 0.0, g_normalMapEnabled
        ? dot(sum.xy, float2(value3, value2.x)) : 0.0, g_normalMapEnabled ? dot(sum.xy, float2(value4, value2.y))
        : 0.0);
    output.texcoord5 = mul(float4(float3((condition1 ? dotProduct6 : sum7) * input.texcoord6.y + input.texcoord3.x,
        (condition1 ? dotProduct7 : sum8) * input.texcoord6.y + input.texcoord3.y, (condition1 ? dotProduct8 : sum9)
        * input.texcoord6.y + input.texcoord3.z), 1.0), g_reprojectionMat).xyw;
    output.texcoord7 = 0.0;
    output.texcoord6 = float4(value18, value19, input.position0.w * input.texcoord6.x);

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT_3 input, uniform bool WriteGBufferVelocity)
{
    VS_OUTPUT output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float value1 = frac(input.texcoord3.w);
    float product1 = value1 * 10.0;
    float product2 = (input.texcoord3.w - value1) * 0.0390625;
    float2 sum2 = input.texcoord4.xy * 2.0 - 1.0;
    float sum3 = 1.0 - min(dot(sum2, sum2), 1.0);
    float value2 = sqrt(sum3);
    float value3 = sin(product.x);
    float value4 = cos(product.x);
    float3 direction = normalize(float3(value3 * sum2.x - sum2.y * value4, value4 * value2 - sum2.x * 0.0, 0.0 * sum2.y
        - value2 * value3));
    float2 product3 = sum2 * direction.yx;
    float sum4 = value2 * direction.y - product3.y;
    float2 product4 = sum2 * direction.xz;
    float sum5 = product4.y - product3.x;
    float sum6 = product4.x - value2 * direction.z;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value5 = max(vectorLength - g_lodProfile.x, 0.0);
    float sum7 = 0.99 - value5 / g_lodProfile.y;
    float value6 = max(min(max(value5 - g_lodProfile.y - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99), max(sum7, 0.0));
    float sum8 = 0.99 - value6 * value6;
    float value7 = g_grassCrossFade ? product1 : product1 * sum8;
    float value8 = g_grassCrossFade ? product2 : product2 * sum8;
    float value9 = max(g_spaceBound.x - sum, 0.0);
    float value10 = max(g_spaceBound.y - sum1, 0.0);
    float value11 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value12 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = g_sniperMode && g_grassSniperModeBhvr == 2
        && dot(float4(value9, value10, value11, value12), float4(value9, value10, value11, value12)) == 0.0;
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float value13 = 0.0 < value8 * blended.y - 0.1 ? 1.0 : 0.0;
    float value14 = condition ? value13 * (value7 * blended.x) : value7;
    float value15 = condition ? value13 * (value8 * blended.y) : value8;
    float ratio = value14 / value15;
    float product5 = ratio * input.position0.x;
    float product6 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float3 sum9 = input.position0.w * float3(1.0, -1.0, -1.0) + float3(0.0, 1.0, 0.0);
    bool condition1 = 0.0 < input.position0.w;
    float3 direction1 = normalize(float3(sum - g_cameraPos.x, input.texcoord3.y - g_cameraPos.y, sum1 - g_cameraPos.z));
    float2 product7 = sum2 * direction1.zy;
    float2 product8 = sum2 * direction1.yx;
    float3 direction2 = normalize(float3(product8.x - value2 * direction1.x, value2 * direction1.z - product7.y,
        product8.y - product7.x));
    float2 product9 = sum2 * direction2.zy;
    float2 product10 = direction2.xz * sum2;
    float sum10 = sum5 * sum2.y - value2 * sum6;
    float sum11 = sum6 * sum2.x - sum2.y * sum4;
    float sum12 = sum4 * value2 - sum2.x * sum5;
    float value18 = condition1 ? product10.y - value2 * direction2.x : sum10;
    float value19 = condition1 ? value2 : value2;
    float value20 = condition1 ? product10.x - product9.y : sum11;
    float2 value17 = condition1 ? sum2 : sum2;
    float value21 = condition1 ? direction2.y * value2 - product9.x : sum12;
    float3 value16 = condition1 ? direction2 : float3(sum6, sum4, sum5);
    float dotProduct = dot(float3(product5, input.position0.y, product6), float3(value16.y, value17.x, value18));
    float dotProduct1 = dot(float3(product5, input.position0.y, product6), float3(value16.z, value19, value20));
    float dotProduct2 = dot(float3(input.position0.y, product6, product5), float3(value17.y, value21, value16.x));
    float dotProduct3 = dot(sum9.yz, float2(value17.x, value18));
    float dotProduct4 = dot(sum9.yz, float2(value19, value20));
    float dotProduct5 = dot(sum9.yz, float2(value17.y, value21));
    bool condition2 = g_windQuality >= 3 || 0.0 >= g_windVector.w;
    float sum18 = (condition2 ? dotProduct1 : sum3 * 0.0 + dotProduct1) * value15 + input.texcoord3.y;
    float product13 = max(dotProduct1 - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
        * g_windAnimationParams.global.z;
    bool condition4 = product13 != 0.0;
    float power1 = pow(abs(product13), g_windAnimationParams.global.w);
    float sum19 = frac(sum + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
    float sum20 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
    float sum21 = abs(sum19) * abs(sum19) * (3.0 - abs(sum19) * 2.0) - 0.5;
    float sum22 = abs(sum20) * abs(sum20) * (3.0 - abs(sum20) * 2.0) - 0.5;
    float sum23 = sum22 * 2.0;
    float2 product14 = sum3 * ((condition4 ? power1 : product13)
        * (g_windAnimationParams.global.y * (sum23 * sum23 + sum21 * 2.0) + g_windAnimationParams.branchAdherences.x
        / g_windAnimationParams.global.z) * g_windVector.xz);
    float sum24 = (condition2 ? dotProduct : product14.x + dotProduct) * value15 + sum;
    float sum25 = (condition2 ? dotProduct2 : product14.y + dotProduct2) * value15 + sum1;
    float3 direction3 = normalize(float3(sum - g_billboardCameraPosition.x, input.texcoord3.y
        - g_billboardCameraPosition.y, sum1 - g_billboardCameraPosition.z));
    float value23 = condition1 ? dotProduct4 : value2;
    float2 value22 = condition1 ? float2(dotProduct3, dotProduct5) : sum2;
    float value24 = max(1.0 - value6, 0.0);
    float value34;
    float2 value32, value33;

    if (condition1)
    {
        float2 direction4 = normalize(float2(dot(-direction3, float3(sum4, sum5, sum6)),
            dot(-direction3, float3(sum10, sum11, sum12))));
        float value25 = sqrt(1.0 - abs(direction4.x));
        float sum26 = ((0.074261 - abs(direction4.x) * 0.0187293) * abs(direction4.x) - 0.2121144) * abs(direction4.x)
            + 1.5707288;
        float sum27 = sum26 * value25 + (direction4.x < -direction4.x ? 3.1415927 - value25 * sum26 * 2.0 : 0.0);
        float value26 = 0.0 < direction4.y ? sum27 : 6.283185 - sum27;
        float value27 = floor(value26 * 1.2732396);
        int value28 = int(value27);
        bool condition5 = value28 == 6;
        bool condition6 = value28 == 5;
        bool condition7 = value28 == 4;
        bool condition8 = value28 == 3;
        bool condition9 = value28 == 2;
        bool condition10 = value28 == 1;
        bool condition11 = value28 == 0;
        float2 value29 = value28 == 7 ? input.texcoord13.zw : input.texcoord10.xy;
        int value30 = value28 + 1;
        bool condition12 = value30 == 6;
        bool condition13 = value30 == 5;
        bool condition14 = value30 == 4;
        bool condition15 = value30 == 3;
        bool condition16 = value30 == 2;
        bool condition17 = value30 == 1;
        bool condition18 = value30 == 0;
        float2 value31 = value30 == 7 ? input.texcoord13.zw : input.texcoord10.xy;

        value32 = condition11 ? input.texcoord10.xy : condition10 ? input.texcoord10.zw : condition9
            ? input.texcoord11.xy : condition8 ? input.texcoord11.zw : condition7 ? input.texcoord12.xy : condition6
            ? input.texcoord12.zw : condition5 ? input.texcoord13.xy : value29;
        value34 = (value26 - value27 * 0.7853981) * 1.2732396;
        value33 = condition18 ? input.texcoord10.xy : condition17 ? input.texcoord10.zw : condition16
            ? input.texcoord11.xy : condition15 ? input.texcoord11.zw : condition14 ? input.texcoord12.xy : condition13
            ? input.texcoord12.zw : condition12 ? input.texcoord13.xy : value31;
    }
    else
    {
        value32 = input.texcoord10.xy;
        value34 = 0.0;
        value33 = input.texcoord10.xy;
    }

    output.sv_position0 = mul(float4(float3(sum24, sum18, sum25), 1.0), g_jitteredViewProjMat);
    output.color0 = float4(g_tintMapEnabled ? sum : 1.0, g_tintMapEnabled ? input.texcoord3.y : 1.0, g_tintMapEnabled
        ? sum1 : 1.0, 1.0);
    output.texcoord0 = float3(value32,
        max(1.0 - saturate(abs(dot(float3(value22.x, value23, value22.y), -direction3))
        * (input.position0.w * 0.35000002 + 1.15)), 1.0 - value24));
    output.texcoord1 = float4(dotProduct3, dotProduct4, dotProduct5, 1.0);
    output.color1 = float2(g_tintMapEnabled ? input.position0.y / g_tintParams.y : 1.0, g_tintMapEnabled ? 0.0
        : max((input.position0.y / g_modelHeightUnscaled + 4.0) * 0.2, 0.0));
    output.texcoord2 = float4(sum24, sum18, sum25, 1.0);
    output.texcoord3 = g_normalMapEnabled ? value16.yzx : 0.0;
    output.texcoord4 = float3(g_normalMapEnabled ? dot(sum9.xy, float2(value17.x, value18)) : 0.0, g_normalMapEnabled
        ? dot(sum9.xy, float2(value19, value20)) : 0.0, g_normalMapEnabled ? dot(sum9.xy, float2(value17.y, value21))
        : 0.0);
    output.texcoord7 = 0.0;
    output.texcoord6 = float4(value33, value34, value14 * input.position0.w);

    if (WriteGBufferVelocity)
    {
        float product11 = max(dotProduct1 - 1.0 / g_prevWindAnimationParams.global.z * 0.25, 0.0)
            * g_prevWindAnimationParams.global.z;
        bool condition3 = product11 != 0.0;
        float power = pow(abs(product11), g_prevWindAnimationParams.global.w);
        float sum13 = frac(sum + g_prevWindAnimationParams.global.x + 0.5) * 2.0 - 1.0;
        float sum14 = frac(g_prevWindAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
        float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
        float sum16 = abs(sum14) * abs(sum14) * (3.0 - abs(sum14) * 2.0) - 0.5;
        float sum17 = sum16 * 2.0;
        float2 product12 = sum3 * ((condition3 ? power : product11)
            * (g_prevWindAnimationParams.global.y * (sum17 * sum17 + sum15 * 2.0)
            + g_prevWindAnimationParams.branchAdherences.x / g_prevWindAnimationParams.global.z) * g_windVector.xz);

        output.texcoord5 = mul(float4(float3((condition2 ? dotProduct : product12.x + dotProduct) * value15 + sum,
            sum18, (condition2 ? dotProduct2 : product12.y + dotProduct2) * value15 + sum1), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        output.texcoord5 = 0.0;
    }

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSamplerBBSampler, input.texcoord0.xy);
    float3 normalMapXyz;

    if (g_normalMapEnabled)
    {
        normalMapXyz = tex2D(normalSamplerBBSampler, input.texcoord0.xy).xyz;
    }
    else
    {
        normalMapXyz = 0.0;
    }

    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float3 sum = normalMapXyz * 2.0 - 1.0;

    if (diffuseMapSample.w * (1.0 - input.texcoord0.z) - g_alphaThreshold < 0.0)
    {
        discard;
    }

    float3 value;

    if (g_tintMapEnabled)
    {
        float product = (1.0 - saturate(input.color1.x)) * g_tintParams.x;
        float2 sum1 = input.color0.xz * g_tintProj + 0.5;
        float3 product1 = diffuseMapSample.xyz * (tex2D(tintSampler, float2(sum1.x, 1.0 - sum1.y)).xyz + 0.5);
        float2 sum2 = input.color0.xz - g_spaceBound.xy;

        value = lerp(diffuseMapSample.xyz, g_tintMapType != 0
            ? tex2D(tintSampler, float2(sum2.x * g_tintProj.x, 1.0 - sum2.y * g_tintProj.y)).xyz : product1, product);
    }
    else
    {
        value = diffuseMapSample.xyz * input.color0.xyz;
    }

    output.sv_target0 = float4(specularMapSample.zyw, 0.007843138);
    output.sv_target1 = float4((g_normalMapEnabled ? sum.z * input.texcoord1.xyz
        + (sum.x * input.texcoord3 + sum.y * input.texcoord4) : input.texcoord1.xyz) * 0.5 + 0.5, 1.0
        - input.texcoord2.w * specularMapSample.x);
    output.sv_target2 = float4(value, g_materialUsage.w * g_materialUsage.y);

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

PS_OUTPUT fxo_entry6(VS_OUTPUT input, uniform bool BBCrossFade, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 specularMapSample = tex2D(specularSampler, input.texcoord0.xy);
    float4 diffuseMapSample = tex2D(diffuseSamplerBBSampler, input.texcoord0.xy);
    float sum2 = 1.0 - (1.0 - input.texcoord0.z);
    float4 noiseMapSample1 = tex2D(noiseMapSampler, input.sv_position0.xy * 0.0078125);
    float value2;

    if (sum2 < 0.9375)
    {
        value2 = floor(sum2 + noiseMapSample1.y);
    }
    else
    {
        value2 = 1.0;
    }

    output.sv_target0.w = 0.011764707;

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

    float value1;
    float4 diffuseMapXyzw, blended;

    if (BBCrossFade)
    {
        float4 specularMapSample1 = tex2D(specularSampler, input.texcoord6.xy);
        float sum = 1.0 - (1.0 - input.texcoord6.z);
        float4 noiseMapSample = tex2D(noiseMapSampler, input.texcoord0.xy * 8.0);
        float value;

        if (sum < 0.9375)
        {
            value = floor(sum + noiseMapSample.y);
        }
        else
        {
            value = 1.0;
        }

        value1 = specularMapSample1.w < 0.001 || specularMapSample.w < 0.001 ? (input.texcoord6.z >= 0.5 ? 1.0 : 0.0)
            : value;
        blended = lerp(specularMapSample, specularMapSample1, value1);
        diffuseMapXyzw = lerp(diffuseMapSample, tex2D(diffuseSamplerBBSampler, input.texcoord6.xy), value1);
    }
    else
    {
        diffuseMapXyzw = diffuseMapSample;
    }

    float3 normalMapXyz;

    if (g_normalMapEnabled)
    {
        float4 normalMapSample = tex2D(normalSamplerBBSampler, input.texcoord0.xy);

        if (BBCrossFade)
        {
            normalMapXyz = lerp(normalMapSample.xyz, tex2D(normalSamplerBBSampler, input.texcoord6.xy).xyz, value1);
        }
        else
        {
            normalMapXyz = normalMapSample.xyz;
        }
    }
    else
    {
        normalMapXyz = 0.0;
    }

    float2 specularMapXw;

    if (BBCrossFade)
    {
        specularMapXw = blended.xw;
    }
    else
    {
        specularMapXw = specularMapSample.xw;
    }

    float3 sum1 = normalMapXyz * 2.0 - 1.0;

    if (diffuseMapXyzw.w * (1.0 - value2) - g_alphaThreshold < 0.0)
    {
        discard;
    }

    float product = specularMapXw.x * input.texcoord2.w;
    float product1 = product * product;

    if (BBCrossFade)
    {
        output.sv_target0.xyz = blended.zyw;
    }
    else
    {
        output.sv_target0.xyz = specularMapSample.zyw;
    }

    output.sv_target1 = float4((g_normalMapEnabled ? sum1.z * input.texcoord1.xyz
        + (sum1.x * input.texcoord3 + sum1.y * input.texcoord4) : input.texcoord1.xyz) * 0.5 + 0.5, 1.0
        - input.texcoord2.w * specularMapXw.x);
    output.sv_target2 = float4(lerp(diffuseMapXyzw.xyz, diffuseMapXyzw.xyz * input.color0.xyz * 2.0,
        (input.color1.x * (specularMapXw.y - specularMapXw.y * product1) + specularMapXw.y * product1)
        * input.color1.y), g_materialUsage.w * g_materialUsage.y);

    return output;
}

VS_OUTPUT_1 fxo_entry7(VS_INPUT_3 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    float2 product = input.texcoord4.zw * float2(6.283185, 15.9375);
    int value = int(product.y);
    float value1 = sin(product.x);
    float value2 = cos(product.x);
    float sum = g_grassExtent.z * trunc(input.texcoord4.w * 255.0 - float(value << 4)) * 0.0625 + g_grassExtent.x
        + input.texcoord3.x;
    float sum1 = g_grassExtent.w * trunc(product.y) * 0.0625 + g_grassExtent.y + input.texcoord3.z;
    float vectorLength = length(float3(sum - g_lodCameraPos.x, input.texcoord3.y - g_lodCameraPos.y, sum1
        - g_lodCameraPos.z));
    float value3 = max(vectorLength - g_lodProfile.x, 0.0);
    float sum2 = value3 - g_lodProfile.y;
    float ratio = value3 / g_lodProfile.y;
    float value4 = max(min(max(sum2 - g_lodProfile.z, 0.0) / g_lodProfile.w, 0.99), max(0.99 - ratio, 0.0));
    float sum3 = 0.99 - value4 * value4;
    float value5 = frac(input.texcoord3.w);
    float product1 = value5 * 10.0;
    float product2 = (input.texcoord3.w - value5) * 0.0390625;
    float value6 = g_grassCrossFade ? product1 : sum3 * product1;
    float value7 = g_grassCrossFade ? product2 : sum3 * product2;
    float2 blended = lerp(g_grassScaleParams.xy, g_grassScaleParams.zw, min(vectorLength / g_grassScaleDistance, 1.0));
    float value8 = 0.0 < value7 * blended.y - 0.1 ? 1.0 : 0.0;
    float value9 = max(g_spaceBound.x - sum, 0.0);
    float value10 = max(g_spaceBound.y - sum1, 0.0);
    float value11 = max(sum - g_spaceBound.x - g_spaceBound.z, 0.0);
    float value12 = max(sum1 - g_spaceBound.y - g_spaceBound.w, 0.0);
    bool condition = dot(float4(value9, value10, value11, value12), float4(value9, value10, value11, value12)) == 0.0
        && g_sniperMode && g_grassSniperModeBhvr == 2;
    float value13 = condition ? blended.y * value7 * value8 : value7;
    float ratio1 = (condition ? blended.x * value6 * value8 : value6) / value13;
    float product3 = ratio1 * input.position0.x;
    float product4 = ratio1 * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float2 sum4 = input.texcoord4.xy * 2.0 - 1.0;
    float sum5 = 1.0 - min(dot(sum4, sum4), 1.0);
    float sum6 = 1.0 - max(1.0 - value4, 0.0);
    float value14 = sqrt(sum5);
    float3 direction = normalize(float3(value1 * sum4.x - value2 * sum4.y, value2 * value14 - 0.0 * sum4.x, 0.0
        * sum4.y - value1 * value14));
    float2 product5 = direction.xy * sum4.yx;
    float sum7 = value14 * direction.y - product5.x;
    float2 product6 = sum4 * direction.xz;
    float sum8 = product6.y - product5.y;
    float sum9 = product6.x - direction.z * value14;
    float sum10 = sum8 * sum4.y - value14 * sum9;
    float sum11 = sum9 * sum4.x - sum4.y * sum7;
    float sum12 = sum7 * value14 - sum4.x * sum8;
    float3 direction1 = normalize(float3(sum - g_cameraPos.x, input.texcoord3.y - g_cameraPos.y, sum1 - g_cameraPos.z));
    float2 product7 = sum4 * direction1.zy;
    float2 product8 = sum4 * direction1.yx;
    float3 direction2 = normalize(float3(product8.x - value14 * direction1.x, value14 * direction1.z - product7.y,
        product8.y - product7.x));
    float2 product9 = sum4 * direction2.zy;
    float2 product10 = direction2.xz * sum4;
    bool condition1 = 0.0 < input.position0.w;
    float value16 = condition1 ? value14 : value14;
    float value17 = condition1 ? product10.x - product9.y : sum11;
    float value19 = condition1 ? product10.y - value14 * direction2.x : sum10;
    float3 value15 = condition1 ? direction2 : float3(sum9, sum7, sum8);
    float dotProduct = dot(float3(product3, input.position0.y, product4), float3(value15.z, value16, value17));
    float2 value18 = condition1 ? sum4 : sum4;
    float dotProduct1 = dot(float3(product3, input.position0.y, product4), float3(value15.y, value18.x, value19));
    float value20 = condition1 ? direction2.y * value14 - product9.x : sum12;
    float dotProduct2 = dot(float3(product3, input.position0.y, product4), float3(value15.x, value18.y, value20));
    float2 sum21 = float2(1.0, 0.0) - input.position0.w;
    float dotProduct3 = dot(sum21, float2(value16, value17));
    float2 value21 = condition1
        ? float2(dot(sum21, float2(value18.x, value19)), dot(sum21, float2(value18.y, value20))) : sum4;
    float3 direction3 = normalize(float3(sum - g_billboardCameraPosition.x, input.texcoord3.y
        - g_billboardCameraPosition.y, sum1 - g_billboardCameraPosition.z));
    float value22 = max(1.0 - saturate((input.position0.w * 0.35000002 + 1.15)
        * abs(dot(float3(value21.x, condition1 ? dotProduct3 : value14, value21.y), -direction3))), sum6);
    float2 direction4 = normalize(float2(dot(-direction3, float3(sum7, sum8, sum9)),
        dot(-direction3, float3(sum10, sum11, sum12))));
    float sum22 = ((0.074261 - abs(direction4.x) * 0.0187293) * abs(direction4.x) - 0.2121144) * abs(direction4.x)
        + 1.5707288;
    float value23 = sqrt(1.0 - abs(direction4.x));
    float sum23 = sum22 * value23 + (direction4.x < -direction4.x ? 3.1415927 - value23 * sum22 * 2.0 : 0.0);
    int value24 = int(floor((0.0 < direction4.y ? sum23 : 6.283185 - sum23) * 1.2732396));
    bool condition4 = value24 == 6;
    bool condition5 = value24 == 5;
    bool condition6 = value24 == 4;
    bool condition7 = value24 == 3;
    bool condition8 = value24 == 2;
    bool condition9 = value24 == 1;
    bool condition10 = value24 == 0;
    float2 value25 = value24 == 7 ? input.texcoord13.zw : input.texcoord10.xy;

    output.texcoord0 = float3(condition10 ? input.texcoord10.xy : condition9 ? input.texcoord10.zw : condition8
        ? input.texcoord11.xy : condition7 ? input.texcoord11.zw : condition6 ? input.texcoord12.xy : condition5
        ? input.texcoord12.zw : condition4 ? input.texcoord13.xy : value25, value22);

    if (ShadowAlgo <= 1)
    {
        float product11 = max(dotProduct - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
            * g_windAnimationParams.global.z;
        float power = pow(abs(product11), g_windAnimationParams.global.w);
        bool condition2 = product11 != 0.0;
        float sum13 = frac(sum + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
        float sum14 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
        float sum15 = abs(sum13) * abs(sum13) * (3.0 - abs(sum13) * 2.0) - 0.5;
        float sum16 = abs(sum14) * abs(sum14) * (3.0 - abs(sum14) * 2.0) - 0.5;
        float sum17 = sum16 * 2.0;
        float2 product12 = sum5 * ((condition2 ? power : product11)
            * (g_windAnimationParams.global.y * (sum17 * sum17 + sum15 * 2.0)
            + g_windAnimationParams.branchAdherences.x / g_windAnimationParams.global.z) * g_windVector.xz);
        bool condition3 = g_windQuality >= 3 || 0.0 >= g_windVector.w;

        dotProduct1 = condition3 ? dotProduct1 : product12.x + dotProduct1;
        dotProduct = condition3 ? dotProduct : sum5 * 0.0 + dotProduct;
        dotProduct2 = condition3 ? dotProduct2 : product12.y + dotProduct2;
    }

    float sum18 = dotProduct1 * value13 + sum;
    float sum19 = dotProduct * value13 + input.texcoord3.y;
    float sum20 = dotProduct2 * value13 + sum1;
    float4 transformed = mul(float4(float3(sum18, sum19, sum20), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (min(value13 * input.position0.y * 0.125, 1.0) * 0.01 + g_shadowAlgoParams.x)
            * transformed.w + transformed.z;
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
        output.texcoord1.xyz = mul(float4(float3(sum18, sum19, sum20), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

    return output;
}

PS_OUTPUT_1 fxo_entry8(VS_OUTPUT_1 input, uniform int ShadowAlgo)
{
    PS_OUTPUT_1 output;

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

VS_OUTPUT_1 fxo_entry9(VS_INPUT input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    float ratio = g_instances[0].scale_ndist.x / g_instances[0].scale_ndist.y;
    float product = ratio * input.position0.x;
    float product1 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float3 direction = normalize(g_instances[0].pos.xyz - g_cameraPos.xyz);
    float3 direction1 = normalize(g_instances[0].up_opacity.xyz * direction.yzx - direction
        * g_instances[0].up_opacity.yzx);
    float3 sum6 = g_instances[0].right_lod.xyz * g_instances[0].up_opacity.yzx - g_instances[0].right_lod.yzx
        * g_instances[0].up_opacity.xyz;
    bool condition = 0.0 < input.position0.w;
    float3 value = condition ? direction1 : g_instances[0].right_lod.zxy;
    float3 value1 = condition ? g_instances[0].up_opacity.xyz : g_instances[0].up_opacity.xyz;
    float3 value2 = condition ? direction1 * g_instances[0].up_opacity.xyz - direction1.yzx
        * g_instances[0].up_opacity.zxy : sum6.zxy;
    float dotProduct = dot(float3(product, input.position0.y, product1), float3(value.z, value1.y, value2.x));
    float dotProduct1 = dot(float3(product, input.position0.y, product1), float3(value.y, value1.x, value2.z));
    float dotProduct2 = dot(float3(product, input.position0.y, product1), float3(value.x, value1.z, value2.y));
    float2 sum10 = float2(1.0, 0.0) - input.position0.w;
    float3 direction2 = normalize(g_instances[0].pos.xyz - g_billboardCameraPosition.xyz);
    float dotProduct3 = dot(condition
        ? float3(dot(sum10, float2(value1.x, value2.z)), dot(sum10, float2(value1.y, value2.x)),
        dot(sum10, float2(value1.z, value2.y))) : g_instances[0].up_opacity.xyz, -direction2);
    float sum11 = input.position0.w * 0.35000002 + 1.15;
    float value3 = max(1.0 - saturate(sum11 * abs(dotProduct3)), 1.0 - saturate(g_instances[0].right_lod.w - 2.0));
    float2 direction3 = normalize(float2(dot(-direction2, g_instances[0].right_lod.xyz), dot(-direction2, sum6.yzx)));
    float sum12 = ((0.074261 - abs(direction3.x) * 0.0187293) * abs(direction3.x) - 0.2121144) * abs(direction3.x)
        + 1.5707288;
    float value4 = sqrt(1.0 - abs(direction3.x));
    float sum13 = sum12 * value4 + (direction3.x < -direction3.x ? 3.1415927 - value4 * sum12 * 2.0 : 0.0);
    int value5 = int(floor((0.0 < direction3.y ? sum13 : 6.283185 - sum13) * 1.2732396));
    bool condition2 = value5 == 6;
    bool condition3 = value5 == 5;
    bool condition4 = value5 == 4;
    bool condition5 = value5 == 3;
    bool condition6 = value5 == 2;
    bool condition7 = value5 == 1;
    bool condition8 = value5 == 0;
    float2 value6 = value5 == 7 ? input.texcoord13.zw : input.texcoord10.xy;

    output.texcoord0 = float3(condition8 ? input.texcoord10.xy : condition7 ? input.texcoord10.zw : condition6
        ? input.texcoord11.xy : condition5 ? input.texcoord11.zw : condition4 ? input.texcoord12.xy : condition3
        ? input.texcoord12.zw : condition2 ? input.texcoord13.xy : value6, value3);

    if (ShadowAlgo <= 1)
    {
        float sum = frac(g_instances[0].pos.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
        float sum1 = frac(g_windAnimationParams.global.x * 0.8 + g_instances[0].pos.y + 0.5) * 2.0 - 1.0;
        float sum2 = abs(sum) * abs(sum) * (3.0 - abs(sum) * 2.0) - 0.5;
        float sum3 = abs(sum1) * abs(sum1) * (3.0 - abs(sum1) * 2.0) - 0.5;
        float sum4 = sum3 * 2.0;
        float sum5 = sum4 * sum4 + sum2 * 2.0;
        float product2 = max(dotProduct - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
            * g_windAnimationParams.global.z;
        float product3 = g_instances[0].up_opacity.y * g_instances[0].up_opacity.y;
        float2 product4 = product3
            * ((product2 != 0.0 ? pow(abs(product2), g_windAnimationParams.global.w) : product2)
            * (g_windAnimationParams.global.y * sum5 + g_windAnimationParams.branchAdherences.x
            / g_windAnimationParams.global.z) * g_windVector.xz);
        bool condition1 = 0.0 >= g_windVector.w || g_windQuality >= 3;

        dotProduct1 = condition1 ? dotProduct1 : product4.x + dotProduct1;
        dotProduct = condition1 ? dotProduct : product3 * 0.0 + dotProduct;
        dotProduct2 = condition1 ? dotProduct2 : product4.y + dotProduct2;
    }

    float sum7 = dotProduct1 * g_instances[0].scale_ndist.y + g_instances[0].pos.x;
    float sum8 = dotProduct * g_instances[0].scale_ndist.y + g_instances[0].pos.y;
    float sum9 = dotProduct2 * g_instances[0].scale_ndist.y + g_instances[0].pos.z;
    float4 transformed = mul(float4(float3(sum7, sum8, sum9), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (min(input.position0.y * g_instances[0].scale_ndist.y * 0.125, 1.0) * 0.01
            + g_shadowAlgoParams.x) * transformed.w + transformed.z;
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
        output.texcoord1.xyz = mul(float4(float3(sum7, sum8, sum9), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

    return output;
}

VS_OUTPUT_1 fxo_entry10(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    float ratio = input.texcoord6.x / input.texcoord6.y;
    float product = ratio * input.position0.x;
    float product1 = ratio * lerp(input.position0.z, input.position0.z * g_billboardConvexity, input.position0.w);
    float3 direction = normalize(input.texcoord3.xyz - g_cameraPos.xyz);
    float3 direction1 = normalize(input.texcoord5.xyz * direction.yzx - direction * input.texcoord5.yzx);
    float3 sum6 = input.texcoord4.xyz * input.texcoord5.yzx - input.texcoord4.yzx * input.texcoord5.xyz;
    bool condition = 0.0 < input.position0.w;
    float value1 = condition ? input.texcoord5.y : input.texcoord5.y;
    float value3 = condition ? input.texcoord5.x : input.texcoord5.x;
    float3 value = condition ? direction1 : input.texcoord4.zxy;
    float value4 = condition ? input.texcoord5.z : input.texcoord5.z;
    float3 value2 = condition ? direction1 * input.texcoord5.xyz - direction1.yzx * input.texcoord5.zxy : sum6.zxy;
    float dotProduct = dot(float3(product, input.position0.y, product1), float3(value.z, value1, value2.x));
    float dotProduct1 = dot(float3(product, input.position0.y, product1), float3(value.y, value3, value2.z));
    float dotProduct2 = dot(float3(product, input.position0.y, product1), float3(value.x, value4, value2.y));
    float2 sum10 = float2(1.0, 0.0) - input.position0.w;
    float3 direction2 = normalize(input.texcoord3.xyz - g_billboardCameraPosition.xyz);
    float dotProduct3 = dot(float3(condition ? dot(sum10, float2(value3, value2.z)) : input.texcoord5.x, condition
        ? dot(sum10, float2(value1, value2.x)) : input.texcoord5.y, condition ? dot(sum10, float2(value4, value2.y))
        : input.texcoord5.z), -direction2);
    float sum11 = input.position0.w * 0.35000002 + 1.15;
    float value5 = max(1.0 - saturate(sum11 * abs(dotProduct3)), 1.0 - saturate(input.texcoord4.w - 2.0));
    float2 direction3 = normalize(float2(dot(-direction2, input.texcoord4.xyz), dot(-direction2, sum6.yzx)));
    float sum12 = ((0.074261 - abs(direction3.x) * 0.0187293) * abs(direction3.x) - 0.2121144) * abs(direction3.x)
        + 1.5707288;
    float value6 = sqrt(1.0 - abs(direction3.x));
    float sum13 = sum12 * value6 + (direction3.x < -direction3.x ? 3.1415927 - value6 * sum12 * 2.0 : 0.0);
    int value7 = int(floor((0.0 < direction3.y ? sum13 : 6.283185 - sum13) * 1.2732396));
    bool condition2 = value7 == 6;
    bool condition3 = value7 == 5;
    bool condition4 = value7 == 4;
    bool condition5 = value7 == 3;
    bool condition6 = value7 == 2;
    bool condition7 = value7 == 1;
    bool condition8 = value7 == 0;
    float2 value8 = value7 == 7 ? input.texcoord13.zw : input.texcoord10.xy;

    output.texcoord0 = float3(condition8 ? input.texcoord10.xy : condition7 ? input.texcoord10.zw : condition6
        ? input.texcoord11.xy : condition5 ? input.texcoord11.zw : condition4 ? input.texcoord12.xy : condition3
        ? input.texcoord12.zw : condition2 ? input.texcoord13.xy : value8, value5);

    if (ShadowAlgo <= 1)
    {
        float sum = frac(input.texcoord3.x + g_windAnimationParams.global.x + 0.5) * 2.0 - 1.0;
        float sum1 = frac(g_windAnimationParams.global.x * 0.8 + input.texcoord3.y + 0.5) * 2.0 - 1.0;
        float sum2 = abs(sum) * abs(sum) * (3.0 - abs(sum) * 2.0) - 0.5;
        float sum3 = abs(sum1) * abs(sum1) * (3.0 - abs(sum1) * 2.0) - 0.5;
        float sum4 = sum3 * 2.0;
        float sum5 = sum4 * sum4 + sum2 * 2.0;
        float product2 = max(dotProduct - 1.0 / g_windAnimationParams.global.z * 0.25, 0.0)
            * g_windAnimationParams.global.z;
        float product3 = input.texcoord5.y * input.texcoord5.y;
        float2 product4 = product3
            * ((product2 != 0.0 ? pow(abs(product2), g_windAnimationParams.global.w) : product2)
            * (g_windAnimationParams.global.y * sum5 + g_windAnimationParams.branchAdherences.x
            / g_windAnimationParams.global.z) * g_windVector.xz);
        bool condition1 = 0.0 >= g_windVector.w || g_windQuality >= 3;

        dotProduct1 = condition1 ? dotProduct1 : product4.x + dotProduct1;
        dotProduct = condition1 ? dotProduct : product3 * 0.0 + dotProduct;
        dotProduct2 = condition1 ? dotProduct2 : product4.y + dotProduct2;
    }

    float sum7 = dotProduct1 * input.texcoord6.y + input.texcoord3.x;
    float sum8 = dotProduct * input.texcoord6.y + input.texcoord3.y;
    float sum9 = dotProduct2 * input.texcoord6.y + input.texcoord3.z;
    float4 transformed = mul(float4(float3(sum7, sum8, sum9), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (min(input.position0.y * input.texcoord6.y * 0.125, 1.0) * 0.01 + g_shadowAlgoParams.x)
            * transformed.w + transformed.z;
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
        output.texcoord1.xyz = mul(float4(float3(sum7, sum8, sum9), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

    return output;
}

technique COLOR_DEPTHWRITE < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry1(g_BBCrossFade, g_writeGBufferVelocity);
    }
}

technique COLOR_DEPTHWRITE_INSTANCED < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(g_BBCrossFade, g_writeGBufferVelocity);
    }
}

technique COLOR_DEPTHWRITE_INSTANCED_VELOCITY < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1(g_BBCrossFade, g_writeGBufferVelocity);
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry4(g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry5(g_writeGBufferVelocity);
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry6(g_BBCrossFade, g_writeGBufferVelocity);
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_writeGBufferVelocity);
        PixelShader = compile ps_4_0 fxo_entry6(g_BBCrossFade, g_writeGBufferVelocity);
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry6(g_BBCrossFade, g_writeGBufferVelocity);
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry7(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry8(g_shadowAlgo);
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry9(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry8(g_shadowAlgo);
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry10(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry8(g_shadowAlgo);
    }
}

