// Decompiled by fxopack.

static const uint4 fxo_icb_1[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
static const uint4 fxo_icb_3[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
static const uint4 fxo_icb_5[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
static const uint4 fxo_icb_7[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
static const uint4 fxo_icb_9[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
static const uint4 fxo_icb_11[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
static const uint4 fxo_icb_13[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
static const uint4 fxo_icb_15[4] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 3212836864u, 1065353216u, 0u),
        uint4(3212836864u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 3212836864u, 0u)
    };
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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float4 angleFalloffParams < bool exposed = true; string GroupName = "Shading Settings.Alpha Settings"; string xName = "Range Min"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Range Max"; string yControl = "Slider"; float4 yRange = {0, 1, 0.01, 2}; string zName = "Falloff"; string zControl = "Slider"; float4 zRange = {0, 5, 1, 2}; > = float4(1.0, 1.0, 1.0, 0.0);
float g_deferredMult < bool exposed = true; string groupName = "Shading Settings.Color Settings"; string Name = "Deferred Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; > = 1.0;
float g_forwardMult < bool exposed = true; string groupName = "Shading Settings.Color Settings"; string Name = "Forward Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; > = 1.0;
float g_chromaOffsetGreen < bool exposed = true; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; string Name = "G Chroma Offset"; string Control = "Slider"; float4 Range = {-1, 1, 0.01, 2}; >;
float g_chromaOffsetBlue < bool exposed = true; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; string Name = "B Chroma Offset"; string Control = "Slider"; float4 Range = {-1, 1, 0.01, 2}; >;
float g_zeroPhaseLum < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Zero Phase Luminance"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; > = 1.0;
float g_contrast < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Contrast"; string Control = "Slider"; float4 Range = {1, 5, 1, 2}; > = 1.0;
float g_offsetBlack < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Black Offset Deferred"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; >;
float g_offsetBlackFwd < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string Name = "Black Offset Forward"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; >;
int patternNumber < bool exposed = true; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; string name = "Pattern's Number"; string desc = "Change in case of deliberate use of pattern texture with a height of more than one texel"; > = 1;
float waveLen < bool exposed = true; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; string name = "Wave Length"; string control = "Slider"; float4 range = {0, 5, 0.01, 2}; > = 2.0;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_tint < bool exposed = true; string xyzName = "Tint"; string groupName = "Shading Settings.Color Settings"; string alphaMode = "Alpha"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float speed < bool exposed = true; string groupName = "Shading Settings.Animation Settings"; string name = "Animation Speed"; string control = "Slider"; float4 range = {-5, 5, 0.01, 2}; > = 1.0;
float g_visibilityTunnelCompensation < bool exposed = true; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Shading Settings"; > = 1.0;
bool g_enableEnvMultiplier < bool exposed = true; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;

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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection int animationMode < bool exposed = true; string name = "Animation Mode"; string groupName = "Shading Settings.Animation Settings"; string control = "ComboBox"; string values = "('Pattern', 1);
('Pulse', 2)"; > = 2 : [1, 2];
selection int patternFilteringMode < bool exposed = true; string name = "Pattern Filtering Mode"; string desc = "Filtering mode for pattern texture sampling"; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; string control = "ComboBox"; string values = "('Point', 1);
('Linear', 2);"; > = 2 : [1, 2];
selection bool useVersicolorMode < bool exposed = true; string name = "Apply Versicolor Mode"; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; > = false : [true, false];
selection bool usePhaseMap < bool exposed = true; string name = "Use Control Map"; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; > = false : [true, false];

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
Texture2D pattern < bool exposed = true; string name = "Pattern"; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; >;
Texture2D phaseMap < bool exposed = true; string name = "Control Map"; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; >;
Texture2D emissionMap < bool exposed = true; string name = "Emission Color Map"; string desc = "Emission color map for the material"; string groupName = "Shading Settings"; >;

#define FXO_BLEND(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_COLOR : (x0 < 5) ? INV_SRC_COLOR : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_COLOR : (x0 < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT
#define FXO_BLENDALPHA(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_ALPHA : (x0 < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_ALPHA : (x0 < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT

SamplerState SS_FILTER_LINEAR_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_LINEAR_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler emissionMapSampler = sampler_state
{
    Texture = emissionMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_visTunnelObjectsSampler = sampler_state
{
    Texture = g_visTunnelObjectsTex;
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

sampler patternSampler = sampler_state
{
    Texture = pattern;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler patternSampler_1 = sampler_state
{
    Texture = pattern;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler phaseMapSampler = sampler_state
{
    Texture = phaseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

float4 fxo_size_pattern(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    pattern.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world, input.position0) * input.blendweight0.x + dot(world3, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world1, input.position0) * input.blendweight0.x + dot(world4, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world2, input.position0) * input.blendweight0.x + dot(world5, input.position0) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat);
    float sum4 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum7 = dot(world.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum8 = dot(world1.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum9 = dot(world2.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float3 direction = normalize(float3(dot(world6.xyz, float3(sum4, sum5, sum6)) * sum + sum7,
        dot(world7.xyz, float3(sum4, sum5, sum6)) * sum + sum8, dot(world8.xyz, float3(sum4, sum5, sum6)) * sum
        + sum9));
    float sum10 = g_cameraPos.x - sum1;
    float sum11 = g_cameraPos.y - sum2;
    float blended = lerp(angleFalloffParams.x, angleFalloffParams.y,
        pow(1.0 - abs(dot(normalize(float3(sum10, sum11, g_cameraPos.z - sum3)), direction)),
        trunc(angleFalloffParams.z)));
    float2 value3 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value3.y, value3.x) : 0.0;
    float sum12 = sum1 - g_cameraPos.x;
    float sum13 = sum2 - g_cameraPos.y;
    float sum14 = sum3 - g_cameraPos.z;
    float dotProduct = dot(float3(sum12, sum13, sum14), float3(sum12, sum13, sum14));
    float product = (0.001 < abs(sum13) ? sum13 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float product1 = dotProduct * rsqrt(dotProduct);
    float3 product2 = pow(saturate(dot(normalize(float3(sum12, sum13, sum14)), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended1 = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value4);
    float3 product4 = (g_fogParams.m_colorEdgeFog.xyz * blended1 + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value4)
        * product2) * g_fogParams.m_scatterStartEnabled.y;
    float sum15 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float2 factor = saturate(transformed.xy / transformed.w * float2(0.5, -0.5) + 0.5);
        float value5 = float(g_volumetricFogParams.fogTextureDepth);
        float sum16 = value5 * (length(float3(sum12, sum13, sum14)) / g_volumetricFogParams.fogDistance)
            / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor, saturate(log2(sum16) * g_volumetricFogParams.curvePConst * 1.0000002 / value5)), 0.0);

        product4 = product4 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum15 *= volumetricFogTextureSample.w;
    }

    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0, 0.0, 0.0);
    output.texcoord2 = float4((blended * g_deferredMult).xxx, blended);
    output.texcoord3 = float4(condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product4, condition ? sum15 * g_localFogForwardParams.w : sum15);
    output.texcoord4 = float3(sum1, sum2, sum3);

    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int AnimationMode, uniform int PatternFilteringMode,
    uniform bool UsePhaseMap, uniform bool UseVersicolorMode)
{
    PS_OUTPUT output;
    float4 emissionMapSample = tex2D(emissionMapSampler, input.texcoord0.xy);
    float product = emissionMapSample.w * input.texcoord2.w;

    if (g_enableVisTunnel && g_visTunnelObjectsParams.enabled != 0)
    {
        float factor = saturate(length(input.texcoord4 - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
        float sum1 = ratio.y + 0.5;
        float value = max(factor,
            max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
            min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w, g_visTunnelObjectsParams.screenSpaceFactor),
            1.0)));
        float product1 = g_time.z * g_TAAParams2.y;
        uint value1 = uint(product1) & 3u;
        float2 tableValue = fxo_table1_0[value1];
        float dotProduct = dot(tableValue, input.sv_position0.xy);
        float dotProduct1 = dot(float2(fxo_table1_1[value1], tableValue.x), input.sv_position0.xy);

        if (!(pow(value - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403)),
            g_visibilityTunnelCompensation) >= 0.0001))
        {
            discard;
        }
    }

    float value7 = g_enableEnvMultiplier ? g_envLumMultipliers.x : 1.0;
    float4 phaseMapSample;

    if (AnimationMode == 1 && PatternFilteringMode == 2 && UsePhaseMap && UseVersicolorMode)
    {
        phaseMapSample = phaseMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord0.xy);
    }

    float phaseMapX, product3, sum6, value3, power;
    float4 phaseMapSample1;

    if (AnimationMode == 2 || UseVersicolorMode)
    {
        product3 = g_time.x * speed;
        sum6 = 1.0 - g_offsetBlack;
        value3 = trunc(g_contrast);

        if (UsePhaseMap)
        {
            if (AnimationMode == 2 || PatternFilteringMode == 1)
            {
                phaseMapSample1 = tex2D(phaseMapSampler, input.texcoord0.xy);
                phaseMapX = phaseMapSample1.x;
            }
            else
            {
                phaseMapX = phaseMapSample.x;
            }
        }
        else
        {
            phaseMapX = 1.0;
        }

        float sum5 = product3 + phaseMapX;

        power = pow((sin(sum5 * waveLen * 1.5707963) + 1.0) * sum6 * 0.5 + g_offsetBlack, value3);

        if (UsePhaseMap)
        {
            power = phaseMapX != 0.0 ? power : g_zeroPhaseLum;
        }
    }

    float value2;

    if (AnimationMode == 1)
    {
        if (speed >= 0.0001)
        {
            float phaseMapX1;

            if (PatternFilteringMode == 2)
            {
                if (UsePhaseMap)
                {
                    if (UseVersicolorMode)
                    {
                        phaseMapX1 = phaseMapSample.x;
                    }
                    else
                    {
                        phaseMapX1 = phaseMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord0.xy).x;
                    }
                }
            }

            float ratio1 = (float(patternNumber) - 0.5) / fxo_size_pattern(0u).y;
            float product2 = g_time.x * speed;
            float phaseMapX2;

            if (PatternFilteringMode == 1 && UsePhaseMap && UseVersicolorMode)
            {
                phaseMapX2 = phaseMapSample1.x;
            }
            else if (!UsePhaseMap)
            {
                phaseMapX2 = 1.0;
            }
            else if (PatternFilteringMode == 1)
            {
                phaseMapX2 = tex2D(phaseMapSampler, input.texcoord0.xy).x;
            }

            float sum2, sum4;

            if (PatternFilteringMode == 1 || !UsePhaseMap)
            {
                float sum3 = product2 + phaseMapX2;

                sum4 = sum3 - trunc(sum3);
            }
            else
            {
                sum2 = product2 + phaseMapX1;
            }

            float patternX;

            if (PatternFilteringMode == 1)
            {
                patternX = tex2Dlod(patternSampler, float4(float2(sum4, ratio1), 0.0, 0.0)).x;
            }
            else if (UsePhaseMap)
            {
                patternX = pattern.SampleLevel(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
                    float2(sum2 - trunc(sum2), ratio1), 0.0).x;
            }
            else
            {
                patternX = tex2Dlod(patternSampler_1, float4(float2(sum4, ratio1), 0.0, 0.0)).x;
            }

            value2 = pow(lerp(g_offsetBlack, 1.0, patternX), trunc(g_contrast));
        }
        else
        {
            value2 = 1.0;
        }
    }
    else
    {
        value2 = power;
    }

    float3 product4 = value2 * (pow(emissionMapSample.xyz, g_gammaCorrection.x) * input.texcoord2.xyz);
    bool condition1, condition;
    float product6, value4, product5;

    if (UseVersicolorMode)
    {
        float sum7 = phaseMapX + g_chromaOffsetGreen;
        float sum8 = phaseMapX + g_chromaOffsetBlue;

        condition = sum7 != 0.0;
        condition1 = sum8 != 0.0;
        product5 = (product3 + sum7) * waveLen * 1.5707963;
        product6 = (product3 + sum8) * waveLen * 1.5707963;
        value4 = power * g_tint.x;
    }
    else
    {
        value4 = g_tint.x;
    }

    float value5;

    if (UseVersicolorMode)
    {
        value5 = (condition ? pow((sin(product5) + 1.0) * sum6 * 0.5 + g_offsetBlack, value3) : g_zeroPhaseLum)
            * g_tint.y;
    }
    else
    {
        value5 = g_tint.y;
    }

    float value6;

    if (UseVersicolorMode)
    {
        value6 = (condition1 ? pow((sin(product6) + 1.0) * sum6 * 0.5 + g_offsetBlack, value3) : g_zeroPhaseLum)
            * g_tint.z;
    }
    else
    {
        value6 = g_tint.z;
    }

    output.sv_target0 = float4(value7 * (product4.x * value4), value7 * (product4.y * value5), value7
        * (product4.z * value6), saturate(product));

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y;
    float sum1 = dot(g_world[value1.x], input.position0) * input.blendweight0.x
        + dot(g_world[value1.z], input.position0) * input.blendweight0.y;
    float sum2 = dot(g_world[value1.y], input.position0) * input.blendweight0.x
        + dot(g_world[value1.w], input.position0) * input.blendweight0.y;
    float sum3 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);

    output.sv_position0 = mul(float4(float3(dot(g_world[value.z], input.position0) * sum3 + sum,
        dot(g_world[value2.x], input.position0) * sum3 + sum1, dot(g_world[value2.y], input.position0) * sum3 + sum2),
        1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = true; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = FXO_BLEND(srcBlend);
            DestBlend = FXO_BLEND(destBlend);
            BlendOp = ADD;
            SrcBlendAlpha = FXO_BLENDALPHA(srcBlend);
            DestBlendAlpha = FXO_BLENDALPHA(destBlend);
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(animationMode, patternFilteringMode, usePhaseMap, useVersicolorMode);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_edgeDrawerMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_useBias) ? (g_reverseDepthEnable) ? 0.002 : -0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? GREATER : LEQUAL : (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? LESS : GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = (g_edgeDrawerMode == 0) ? ALWAYS : (g_edgeDrawerMode == 1) ? NOTEQUAL : (g_edgeDrawerMode == 2) ? DISABLE : EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = (g_edgeDrawerMode == 0) ? REPLACE : KEEP;
            StencilRef = (g_edgeDrawerMode == 4) ? 8 : 0;
            StencilMask = (g_stencilUsageTerrain) ? (g_edgeDrawerMode == 4) ? 15 : 176 : (g_edgeDrawerMode == 4) ? 15 : 160;
            StencilWriteMask = (g_edgeDrawerMode == 0) ? 255 : 0;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

