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
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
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
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float g_edgeDrawerData < int exposedRuntime = 1; >;
float4 angleFalloffParams < int exposed = 1; string GroupName = "Shading Settings.Alpha Settings"; string xName = "Range Min"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Range Max"; string yControl = "Slider"; float4 yRange = {0, 1, 0.01, 2}; string zName = "Falloff"; string zControl = "Slider"; float4 zRange = {0, 5, 1, 2}; >;
float g_deferredMult < int exposed = 1; string groupName = "Shading Settings.Color Settings"; string Name = "Deferred Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; >;
float g_forwardMult < int exposed = 1; string groupName = "Shading Settings.Color Settings"; string Name = "Forward Multiplier"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; >;
float g_chromaOffsetGreen < int exposed = 1; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; string Name = "G Chroma Offset"; string Control = "Slider"; float4 Range = {-1, 1, 0.01, 2}; >;
float g_chromaOffsetBlue < int exposed = 1; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; string Name = "B Chroma Offset"; string Control = "Slider"; float4 Range = {-1, 1, 0.01, 2}; >;
float g_zeroPhaseLum < int exposed = 1; string groupName = "Shading Settings.Animation Settings"; string Name = "Zero Phase Luminance"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; >;
float g_contrast < int exposed = 1; string groupName = "Shading Settings.Animation Settings"; string Name = "Contrast"; string Control = "Slider"; float4 Range = {1, 5, 1, 2}; >;
float g_offsetBlack < int exposed = 1; string groupName = "Shading Settings.Animation Settings"; string Name = "Black Offset Deferred"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; >;
float g_offsetBlackFwd < int exposed = 1; string groupName = "Shading Settings.Animation Settings"; string Name = "Black Offset Forward"; string Control = "Slider"; float4 Range = {0, 1, 0.01, 2}; >;
int patternNumber < int exposed = 1; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; string name = "Pattern's Number"; string desc = "Change in case of deliberate use of pattern texture with a height of more than one texel"; >;
float waveLen < int exposed = 1; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; string name = "Wave Length"; string control = "Slider"; float4 range = {0, 5, 0.01, 2}; >;
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
bool g_enableVisTunnel < int exposed = 0; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_tint < int exposed = 1; string xyzName = "Tint"; string groupName = "Shading Settings.Color Settings"; string alphaMode = "Alpha"; string xyzControl = "ColorPicker"; >;
float speed < int exposed = 1; string groupName = "Shading Settings.Animation Settings"; string name = "Animation Speed"; string control = "Slider"; float4 range = {-5, 5, 0.01, 2}; >;
float g_visibilityTunnelCompensation < int exposed = 1; string name = "Vis. Tunnel compensation"; string desc = "Amplifies the effect of the visibility tunnel. The higher the value, the more aggressively the tunnel reduces object transparency."; string groupName = "Shading Settings"; >;
bool g_enableEnvMultiplier < int exposed = 1; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection int g_edgeDrawerMode < int exposedRuntime = 1; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < int exposed = 1; > = false : [true, false];
selection int animationMode < int exposed = 1; string name = "Animation Mode"; string groupName = "Shading Settings.Animation Settings"; string control = "ComboBox"; string values = "('Pattern', 1);
('Pulse', 2)"; > = 2 : [1, 2];
selection int patternFilteringMode < int exposed = 1; string name = "Pattern Filtering Mode"; string desc = "Filtering mode for pattern texture sampling"; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; string control = "ComboBox"; string values = "('Point', 1);
('Linear', 2);"; > = 2 : [1, 2];
selection bool useVersicolorMode < int exposed = 1; string name = "Apply Versicolor Mode"; string groupName = "Shading Settings.Color Settings.Versicolor Mode"; > = false : [true, false];
selection bool usePhaseMap < int exposed = 1; string name = "Use Control Map"; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; > = false : [true, false];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D pattern < int exposed = 1; string name = "Pattern"; string groupName = "Shading Settings.Animation Settings.Pattern Settings"; >;
Texture2D phaseMap < int exposed = 1; string name = "Control Map"; string groupName = "Shading Settings.Animation Settings.Pulse Settings"; >;
Texture2D emissionMap < int exposed = 1; string name = "Emission Color Map"; string desc = "Emission color map for the material"; string groupName = "Shading Settings"; >;

SamplerState SS_FILTER_LINEAR_ADDRESS_AUTO_shared {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    float4 fxo_shader_fxo_cb_3[768];
    fxo_shader_fxo_cb_3[0] = float4(g_world[0].x, g_world[0].y, g_world[0].z, g_world[0].w);
    fxo_shader_fxo_cb_3[1] = float4(g_world[1].x, g_world[1].y, g_world[1].z, g_world[1].w);
    fxo_shader_fxo_cb_3[2] = float4(g_world[2].x, g_world[2].y, g_world[2].z, g_world[2].w);
    fxo_shader_fxo_cb_3[3] = float4(g_world[3].x, g_world[3].y, g_world[3].z, g_world[3].w);
    fxo_shader_fxo_cb_3[4] = float4(g_world[4].x, g_world[4].y, g_world[4].z, g_world[4].w);
    fxo_shader_fxo_cb_3[5] = float4(g_world[5].x, g_world[5].y, g_world[5].z, g_world[5].w);
    fxo_shader_fxo_cb_3[6] = float4(g_world[6].x, g_world[6].y, g_world[6].z, g_world[6].w);
    fxo_shader_fxo_cb_3[7] = float4(g_world[7].x, g_world[7].y, g_world[7].z, g_world[7].w);
    fxo_shader_fxo_cb_3[8] = float4(g_world[8].x, g_world[8].y, g_world[8].z, g_world[8].w);
    fxo_shader_fxo_cb_3[9] = float4(g_world[9].x, g_world[9].y, g_world[9].z, g_world[9].w);
    fxo_shader_fxo_cb_3[10] = float4(g_world[10].x, g_world[10].y, g_world[10].z, g_world[10].w);
    fxo_shader_fxo_cb_3[11] = float4(g_world[11].x, g_world[11].y, g_world[11].z, g_world[11].w);
    fxo_shader_fxo_cb_3[12] = float4(g_world[12].x, g_world[12].y, g_world[12].z, g_world[12].w);
    fxo_shader_fxo_cb_3[13] = float4(g_world[13].x, g_world[13].y, g_world[13].z, g_world[13].w);
    fxo_shader_fxo_cb_3[14] = float4(g_world[14].x, g_world[14].y, g_world[14].z, g_world[14].w);
    fxo_shader_fxo_cb_3[15] = float4(g_world[15].x, g_world[15].y, g_world[15].z, g_world[15].w);
    fxo_shader_fxo_cb_3[16] = float4(g_world[16].x, g_world[16].y, g_world[16].z, g_world[16].w);
    fxo_shader_fxo_cb_3[17] = float4(g_world[17].x, g_world[17].y, g_world[17].z, g_world[17].w);
    fxo_shader_fxo_cb_3[18] = float4(g_world[18].x, g_world[18].y, g_world[18].z, g_world[18].w);
    fxo_shader_fxo_cb_3[19] = float4(g_world[19].x, g_world[19].y, g_world[19].z, g_world[19].w);
    fxo_shader_fxo_cb_3[20] = float4(g_world[20].x, g_world[20].y, g_world[20].z, g_world[20].w);
    fxo_shader_fxo_cb_3[21] = float4(g_world[21].x, g_world[21].y, g_world[21].z, g_world[21].w);
    fxo_shader_fxo_cb_3[22] = float4(g_world[22].x, g_world[22].y, g_world[22].z, g_world[22].w);
    fxo_shader_fxo_cb_3[23] = float4(g_world[23].x, g_world[23].y, g_world[23].z, g_world[23].w);
    fxo_shader_fxo_cb_3[24] = float4(g_world[24].x, g_world[24].y, g_world[24].z, g_world[24].w);
    fxo_shader_fxo_cb_3[25] = float4(g_world[25].x, g_world[25].y, g_world[25].z, g_world[25].w);
    fxo_shader_fxo_cb_3[26] = float4(g_world[26].x, g_world[26].y, g_world[26].z, g_world[26].w);
    fxo_shader_fxo_cb_3[27] = float4(g_world[27].x, g_world[27].y, g_world[27].z, g_world[27].w);
    fxo_shader_fxo_cb_3[28] = float4(g_world[28].x, g_world[28].y, g_world[28].z, g_world[28].w);
    fxo_shader_fxo_cb_3[29] = float4(g_world[29].x, g_world[29].y, g_world[29].z, g_world[29].w);
    fxo_shader_fxo_cb_3[30] = float4(g_world[30].x, g_world[30].y, g_world[30].z, g_world[30].w);
    fxo_shader_fxo_cb_3[31] = float4(g_world[31].x, g_world[31].y, g_world[31].z, g_world[31].w);
    fxo_shader_fxo_cb_3[32] = float4(g_world[32].x, g_world[32].y, g_world[32].z, g_world[32].w);
    fxo_shader_fxo_cb_3[33] = float4(g_world[33].x, g_world[33].y, g_world[33].z, g_world[33].w);
    fxo_shader_fxo_cb_3[34] = float4(g_world[34].x, g_world[34].y, g_world[34].z, g_world[34].w);
    fxo_shader_fxo_cb_3[35] = float4(g_world[35].x, g_world[35].y, g_world[35].z, g_world[35].w);
    fxo_shader_fxo_cb_3[36] = float4(g_world[36].x, g_world[36].y, g_world[36].z, g_world[36].w);
    fxo_shader_fxo_cb_3[37] = float4(g_world[37].x, g_world[37].y, g_world[37].z, g_world[37].w);
    fxo_shader_fxo_cb_3[38] = float4(g_world[38].x, g_world[38].y, g_world[38].z, g_world[38].w);
    fxo_shader_fxo_cb_3[39] = float4(g_world[39].x, g_world[39].y, g_world[39].z, g_world[39].w);
    fxo_shader_fxo_cb_3[40] = float4(g_world[40].x, g_world[40].y, g_world[40].z, g_world[40].w);
    fxo_shader_fxo_cb_3[41] = float4(g_world[41].x, g_world[41].y, g_world[41].z, g_world[41].w);
    fxo_shader_fxo_cb_3[42] = float4(g_world[42].x, g_world[42].y, g_world[42].z, g_world[42].w);
    fxo_shader_fxo_cb_3[43] = float4(g_world[43].x, g_world[43].y, g_world[43].z, g_world[43].w);
    fxo_shader_fxo_cb_3[44] = float4(g_world[44].x, g_world[44].y, g_world[44].z, g_world[44].w);
    fxo_shader_fxo_cb_3[45] = float4(g_world[45].x, g_world[45].y, g_world[45].z, g_world[45].w);
    fxo_shader_fxo_cb_3[46] = float4(g_world[46].x, g_world[46].y, g_world[46].z, g_world[46].w);
    fxo_shader_fxo_cb_3[47] = float4(g_world[47].x, g_world[47].y, g_world[47].z, g_world[47].w);
    fxo_shader_fxo_cb_3[48] = float4(g_world[48].x, g_world[48].y, g_world[48].z, g_world[48].w);
    fxo_shader_fxo_cb_3[49] = float4(g_world[49].x, g_world[49].y, g_world[49].z, g_world[49].w);
    fxo_shader_fxo_cb_3[50] = float4(g_world[50].x, g_world[50].y, g_world[50].z, g_world[50].w);
    fxo_shader_fxo_cb_3[51] = float4(g_world[51].x, g_world[51].y, g_world[51].z, g_world[51].w);
    fxo_shader_fxo_cb_3[52] = float4(g_world[52].x, g_world[52].y, g_world[52].z, g_world[52].w);
    fxo_shader_fxo_cb_3[53] = float4(g_world[53].x, g_world[53].y, g_world[53].z, g_world[53].w);
    fxo_shader_fxo_cb_3[54] = float4(g_world[54].x, g_world[54].y, g_world[54].z, g_world[54].w);
    fxo_shader_fxo_cb_3[55] = float4(g_world[55].x, g_world[55].y, g_world[55].z, g_world[55].w);
    fxo_shader_fxo_cb_3[56] = float4(g_world[56].x, g_world[56].y, g_world[56].z, g_world[56].w);
    fxo_shader_fxo_cb_3[57] = float4(g_world[57].x, g_world[57].y, g_world[57].z, g_world[57].w);
    fxo_shader_fxo_cb_3[58] = float4(g_world[58].x, g_world[58].y, g_world[58].z, g_world[58].w);
    fxo_shader_fxo_cb_3[59] = float4(g_world[59].x, g_world[59].y, g_world[59].z, g_world[59].w);
    fxo_shader_fxo_cb_3[60] = float4(g_world[60].x, g_world[60].y, g_world[60].z, g_world[60].w);
    fxo_shader_fxo_cb_3[61] = float4(g_world[61].x, g_world[61].y, g_world[61].z, g_world[61].w);
    fxo_shader_fxo_cb_3[62] = float4(g_world[62].x, g_world[62].y, g_world[62].z, g_world[62].w);
    fxo_shader_fxo_cb_3[63] = float4(g_world[63].x, g_world[63].y, g_world[63].z, g_world[63].w);
    fxo_shader_fxo_cb_3[64] = float4(g_world[64].x, g_world[64].y, g_world[64].z, g_world[64].w);
    fxo_shader_fxo_cb_3[65] = float4(g_world[65].x, g_world[65].y, g_world[65].z, g_world[65].w);
    fxo_shader_fxo_cb_3[66] = float4(g_world[66].x, g_world[66].y, g_world[66].z, g_world[66].w);
    fxo_shader_fxo_cb_3[67] = float4(g_world[67].x, g_world[67].y, g_world[67].z, g_world[67].w);
    fxo_shader_fxo_cb_3[68] = float4(g_world[68].x, g_world[68].y, g_world[68].z, g_world[68].w);
    fxo_shader_fxo_cb_3[69] = float4(g_world[69].x, g_world[69].y, g_world[69].z, g_world[69].w);
    fxo_shader_fxo_cb_3[70] = float4(g_world[70].x, g_world[70].y, g_world[70].z, g_world[70].w);
    fxo_shader_fxo_cb_3[71] = float4(g_world[71].x, g_world[71].y, g_world[71].z, g_world[71].w);
    fxo_shader_fxo_cb_3[72] = float4(g_world[72].x, g_world[72].y, g_world[72].z, g_world[72].w);
    fxo_shader_fxo_cb_3[73] = float4(g_world[73].x, g_world[73].y, g_world[73].z, g_world[73].w);
    fxo_shader_fxo_cb_3[74] = float4(g_world[74].x, g_world[74].y, g_world[74].z, g_world[74].w);
    fxo_shader_fxo_cb_3[75] = float4(g_world[75].x, g_world[75].y, g_world[75].z, g_world[75].w);
    fxo_shader_fxo_cb_3[76] = float4(g_world[76].x, g_world[76].y, g_world[76].z, g_world[76].w);
    fxo_shader_fxo_cb_3[77] = float4(g_world[77].x, g_world[77].y, g_world[77].z, g_world[77].w);
    fxo_shader_fxo_cb_3[78] = float4(g_world[78].x, g_world[78].y, g_world[78].z, g_world[78].w);
    fxo_shader_fxo_cb_3[79] = float4(g_world[79].x, g_world[79].y, g_world[79].z, g_world[79].w);
    fxo_shader_fxo_cb_3[80] = float4(g_world[80].x, g_world[80].y, g_world[80].z, g_world[80].w);
    fxo_shader_fxo_cb_3[81] = float4(g_world[81].x, g_world[81].y, g_world[81].z, g_world[81].w);
    fxo_shader_fxo_cb_3[82] = float4(g_world[82].x, g_world[82].y, g_world[82].z, g_world[82].w);
    fxo_shader_fxo_cb_3[83] = float4(g_world[83].x, g_world[83].y, g_world[83].z, g_world[83].w);
    fxo_shader_fxo_cb_3[84] = float4(g_world[84].x, g_world[84].y, g_world[84].z, g_world[84].w);
    fxo_shader_fxo_cb_3[85] = float4(g_world[85].x, g_world[85].y, g_world[85].z, g_world[85].w);
    fxo_shader_fxo_cb_3[86] = float4(g_world[86].x, g_world[86].y, g_world[86].z, g_world[86].w);
    fxo_shader_fxo_cb_3[87] = float4(g_world[87].x, g_world[87].y, g_world[87].z, g_world[87].w);
    fxo_shader_fxo_cb_3[88] = float4(g_world[88].x, g_world[88].y, g_world[88].z, g_world[88].w);
    fxo_shader_fxo_cb_3[89] = float4(g_world[89].x, g_world[89].y, g_world[89].z, g_world[89].w);
    fxo_shader_fxo_cb_3[90] = float4(g_world[90].x, g_world[90].y, g_world[90].z, g_world[90].w);
    fxo_shader_fxo_cb_3[91] = float4(g_world[91].x, g_world[91].y, g_world[91].z, g_world[91].w);
    fxo_shader_fxo_cb_3[92] = float4(g_world[92].x, g_world[92].y, g_world[92].z, g_world[92].w);
    fxo_shader_fxo_cb_3[93] = float4(g_world[93].x, g_world[93].y, g_world[93].z, g_world[93].w);
    fxo_shader_fxo_cb_3[94] = float4(g_world[94].x, g_world[94].y, g_world[94].z, g_world[94].w);
    fxo_shader_fxo_cb_3[95] = float4(g_world[95].x, g_world[95].y, g_world[95].z, g_world[95].w);
    fxo_shader_fxo_cb_3[96] = float4(g_world[96].x, g_world[96].y, g_world[96].z, g_world[96].w);
    fxo_shader_fxo_cb_3[97] = float4(g_world[97].x, g_world[97].y, g_world[97].z, g_world[97].w);
    fxo_shader_fxo_cb_3[98] = float4(g_world[98].x, g_world[98].y, g_world[98].z, g_world[98].w);
    fxo_shader_fxo_cb_3[99] = float4(g_world[99].x, g_world[99].y, g_world[99].z, g_world[99].w);
    fxo_shader_fxo_cb_3[100] = float4(g_world[100].x, g_world[100].y, g_world[100].z, g_world[100].w);
    fxo_shader_fxo_cb_3[101] = float4(g_world[101].x, g_world[101].y, g_world[101].z, g_world[101].w);
    fxo_shader_fxo_cb_3[102] = float4(g_world[102].x, g_world[102].y, g_world[102].z, g_world[102].w);
    fxo_shader_fxo_cb_3[103] = float4(g_world[103].x, g_world[103].y, g_world[103].z, g_world[103].w);
    fxo_shader_fxo_cb_3[104] = float4(g_world[104].x, g_world[104].y, g_world[104].z, g_world[104].w);
    fxo_shader_fxo_cb_3[105] = float4(g_world[105].x, g_world[105].y, g_world[105].z, g_world[105].w);
    fxo_shader_fxo_cb_3[106] = float4(g_world[106].x, g_world[106].y, g_world[106].z, g_world[106].w);
    fxo_shader_fxo_cb_3[107] = float4(g_world[107].x, g_world[107].y, g_world[107].z, g_world[107].w);
    fxo_shader_fxo_cb_3[108] = float4(g_world[108].x, g_world[108].y, g_world[108].z, g_world[108].w);
    fxo_shader_fxo_cb_3[109] = float4(g_world[109].x, g_world[109].y, g_world[109].z, g_world[109].w);
    fxo_shader_fxo_cb_3[110] = float4(g_world[110].x, g_world[110].y, g_world[110].z, g_world[110].w);
    fxo_shader_fxo_cb_3[111] = float4(g_world[111].x, g_world[111].y, g_world[111].z, g_world[111].w);
    fxo_shader_fxo_cb_3[112] = float4(g_world[112].x, g_world[112].y, g_world[112].z, g_world[112].w);
    fxo_shader_fxo_cb_3[113] = float4(g_world[113].x, g_world[113].y, g_world[113].z, g_world[113].w);
    fxo_shader_fxo_cb_3[114] = float4(g_world[114].x, g_world[114].y, g_world[114].z, g_world[114].w);
    fxo_shader_fxo_cb_3[115] = float4(g_world[115].x, g_world[115].y, g_world[115].z, g_world[115].w);
    fxo_shader_fxo_cb_3[116] = float4(g_world[116].x, g_world[116].y, g_world[116].z, g_world[116].w);
    fxo_shader_fxo_cb_3[117] = float4(g_world[117].x, g_world[117].y, g_world[117].z, g_world[117].w);
    fxo_shader_fxo_cb_3[118] = float4(g_world[118].x, g_world[118].y, g_world[118].z, g_world[118].w);
    fxo_shader_fxo_cb_3[119] = float4(g_world[119].x, g_world[119].y, g_world[119].z, g_world[119].w);
    fxo_shader_fxo_cb_3[120] = float4(g_world[120].x, g_world[120].y, g_world[120].z, g_world[120].w);
    fxo_shader_fxo_cb_3[121] = float4(g_world[121].x, g_world[121].y, g_world[121].z, g_world[121].w);
    fxo_shader_fxo_cb_3[122] = float4(g_world[122].x, g_world[122].y, g_world[122].z, g_world[122].w);
    fxo_shader_fxo_cb_3[123] = float4(g_world[123].x, g_world[123].y, g_world[123].z, g_world[123].w);
    fxo_shader_fxo_cb_3[124] = float4(g_world[124].x, g_world[124].y, g_world[124].z, g_world[124].w);
    fxo_shader_fxo_cb_3[125] = float4(g_world[125].x, g_world[125].y, g_world[125].z, g_world[125].w);
    fxo_shader_fxo_cb_3[126] = float4(g_world[126].x, g_world[126].y, g_world[126].z, g_world[126].w);
    fxo_shader_fxo_cb_3[127] = float4(g_world[127].x, g_world[127].y, g_world[127].z, g_world[127].w);
    fxo_shader_fxo_cb_3[128] = float4(g_world[128].x, g_world[128].y, g_world[128].z, g_world[128].w);
    fxo_shader_fxo_cb_3[129] = float4(g_world[129].x, g_world[129].y, g_world[129].z, g_world[129].w);
    fxo_shader_fxo_cb_3[130] = float4(g_world[130].x, g_world[130].y, g_world[130].z, g_world[130].w);
    fxo_shader_fxo_cb_3[131] = float4(g_world[131].x, g_world[131].y, g_world[131].z, g_world[131].w);
    fxo_shader_fxo_cb_3[132] = float4(g_world[132].x, g_world[132].y, g_world[132].z, g_world[132].w);
    fxo_shader_fxo_cb_3[133] = float4(g_world[133].x, g_world[133].y, g_world[133].z, g_world[133].w);
    fxo_shader_fxo_cb_3[134] = float4(g_world[134].x, g_world[134].y, g_world[134].z, g_world[134].w);
    fxo_shader_fxo_cb_3[135] = float4(g_world[135].x, g_world[135].y, g_world[135].z, g_world[135].w);
    fxo_shader_fxo_cb_3[136] = float4(g_world[136].x, g_world[136].y, g_world[136].z, g_world[136].w);
    fxo_shader_fxo_cb_3[137] = float4(g_world[137].x, g_world[137].y, g_world[137].z, g_world[137].w);
    fxo_shader_fxo_cb_3[138] = float4(g_world[138].x, g_world[138].y, g_world[138].z, g_world[138].w);
    fxo_shader_fxo_cb_3[139] = float4(g_world[139].x, g_world[139].y, g_world[139].z, g_world[139].w);
    fxo_shader_fxo_cb_3[140] = float4(g_world[140].x, g_world[140].y, g_world[140].z, g_world[140].w);
    fxo_shader_fxo_cb_3[141] = float4(g_world[141].x, g_world[141].y, g_world[141].z, g_world[141].w);
    fxo_shader_fxo_cb_3[142] = float4(g_world[142].x, g_world[142].y, g_world[142].z, g_world[142].w);
    fxo_shader_fxo_cb_3[143] = float4(g_world[143].x, g_world[143].y, g_world[143].z, g_world[143].w);
    fxo_shader_fxo_cb_3[144] = float4(g_world[144].x, g_world[144].y, g_world[144].z, g_world[144].w);
    fxo_shader_fxo_cb_3[145] = float4(g_world[145].x, g_world[145].y, g_world[145].z, g_world[145].w);
    fxo_shader_fxo_cb_3[146] = float4(g_world[146].x, g_world[146].y, g_world[146].z, g_world[146].w);
    fxo_shader_fxo_cb_3[147] = float4(g_world[147].x, g_world[147].y, g_world[147].z, g_world[147].w);
    fxo_shader_fxo_cb_3[148] = float4(g_world[148].x, g_world[148].y, g_world[148].z, g_world[148].w);
    fxo_shader_fxo_cb_3[149] = float4(g_world[149].x, g_world[149].y, g_world[149].z, g_world[149].w);
    fxo_shader_fxo_cb_3[150] = float4(g_world[150].x, g_world[150].y, g_world[150].z, g_world[150].w);
    fxo_shader_fxo_cb_3[151] = float4(g_world[151].x, g_world[151].y, g_world[151].z, g_world[151].w);
    fxo_shader_fxo_cb_3[152] = float4(g_world[152].x, g_world[152].y, g_world[152].z, g_world[152].w);
    fxo_shader_fxo_cb_3[153] = float4(g_world[153].x, g_world[153].y, g_world[153].z, g_world[153].w);
    fxo_shader_fxo_cb_3[154] = float4(g_world[154].x, g_world[154].y, g_world[154].z, g_world[154].w);
    fxo_shader_fxo_cb_3[155] = float4(g_world[155].x, g_world[155].y, g_world[155].z, g_world[155].w);
    fxo_shader_fxo_cb_3[156] = float4(g_world[156].x, g_world[156].y, g_world[156].z, g_world[156].w);
    fxo_shader_fxo_cb_3[157] = float4(g_world[157].x, g_world[157].y, g_world[157].z, g_world[157].w);
    fxo_shader_fxo_cb_3[158] = float4(g_world[158].x, g_world[158].y, g_world[158].z, g_world[158].w);
    fxo_shader_fxo_cb_3[159] = float4(g_world[159].x, g_world[159].y, g_world[159].z, g_world[159].w);
    fxo_shader_fxo_cb_3[160] = float4(g_world[160].x, g_world[160].y, g_world[160].z, g_world[160].w);
    fxo_shader_fxo_cb_3[161] = float4(g_world[161].x, g_world[161].y, g_world[161].z, g_world[161].w);
    fxo_shader_fxo_cb_3[162] = float4(g_world[162].x, g_world[162].y, g_world[162].z, g_world[162].w);
    fxo_shader_fxo_cb_3[163] = float4(g_world[163].x, g_world[163].y, g_world[163].z, g_world[163].w);
    fxo_shader_fxo_cb_3[164] = float4(g_world[164].x, g_world[164].y, g_world[164].z, g_world[164].w);
    fxo_shader_fxo_cb_3[165] = float4(g_world[165].x, g_world[165].y, g_world[165].z, g_world[165].w);
    fxo_shader_fxo_cb_3[166] = float4(g_world[166].x, g_world[166].y, g_world[166].z, g_world[166].w);
    fxo_shader_fxo_cb_3[167] = float4(g_world[167].x, g_world[167].y, g_world[167].z, g_world[167].w);
    fxo_shader_fxo_cb_3[168] = float4(g_world[168].x, g_world[168].y, g_world[168].z, g_world[168].w);
    fxo_shader_fxo_cb_3[169] = float4(g_world[169].x, g_world[169].y, g_world[169].z, g_world[169].w);
    fxo_shader_fxo_cb_3[170] = float4(g_world[170].x, g_world[170].y, g_world[170].z, g_world[170].w);
    fxo_shader_fxo_cb_3[171] = float4(g_world[171].x, g_world[171].y, g_world[171].z, g_world[171].w);
    fxo_shader_fxo_cb_3[172] = float4(g_world[172].x, g_world[172].y, g_world[172].z, g_world[172].w);
    fxo_shader_fxo_cb_3[173] = float4(g_world[173].x, g_world[173].y, g_world[173].z, g_world[173].w);
    fxo_shader_fxo_cb_3[174] = float4(g_world[174].x, g_world[174].y, g_world[174].z, g_world[174].w);
    fxo_shader_fxo_cb_3[175] = float4(g_world[175].x, g_world[175].y, g_world[175].z, g_world[175].w);
    fxo_shader_fxo_cb_3[176] = float4(g_world[176].x, g_world[176].y, g_world[176].z, g_world[176].w);
    fxo_shader_fxo_cb_3[177] = float4(g_world[177].x, g_world[177].y, g_world[177].z, g_world[177].w);
    fxo_shader_fxo_cb_3[178] = float4(g_world[178].x, g_world[178].y, g_world[178].z, g_world[178].w);
    fxo_shader_fxo_cb_3[179] = float4(g_world[179].x, g_world[179].y, g_world[179].z, g_world[179].w);
    fxo_shader_fxo_cb_3[180] = float4(g_world[180].x, g_world[180].y, g_world[180].z, g_world[180].w);
    fxo_shader_fxo_cb_3[181] = float4(g_world[181].x, g_world[181].y, g_world[181].z, g_world[181].w);
    fxo_shader_fxo_cb_3[182] = float4(g_world[182].x, g_world[182].y, g_world[182].z, g_world[182].w);
    fxo_shader_fxo_cb_3[183] = float4(g_world[183].x, g_world[183].y, g_world[183].z, g_world[183].w);
    fxo_shader_fxo_cb_3[184] = float4(g_world[184].x, g_world[184].y, g_world[184].z, g_world[184].w);
    fxo_shader_fxo_cb_3[185] = float4(g_world[185].x, g_world[185].y, g_world[185].z, g_world[185].w);
    fxo_shader_fxo_cb_3[186] = float4(g_world[186].x, g_world[186].y, g_world[186].z, g_world[186].w);
    fxo_shader_fxo_cb_3[187] = float4(g_world[187].x, g_world[187].y, g_world[187].z, g_world[187].w);
    fxo_shader_fxo_cb_3[188] = float4(g_world[188].x, g_world[188].y, g_world[188].z, g_world[188].w);
    fxo_shader_fxo_cb_3[189] = float4(g_world[189].x, g_world[189].y, g_world[189].z, g_world[189].w);
    fxo_shader_fxo_cb_3[190] = float4(g_world[190].x, g_world[190].y, g_world[190].z, g_world[190].w);
    fxo_shader_fxo_cb_3[191] = float4(g_world[191].x, g_world[191].y, g_world[191].z, g_world[191].w);
    fxo_shader_fxo_cb_3[192] = float4(g_world[192].x, g_world[192].y, g_world[192].z, g_world[192].w);
    fxo_shader_fxo_cb_3[193] = float4(g_world[193].x, g_world[193].y, g_world[193].z, g_world[193].w);
    fxo_shader_fxo_cb_3[194] = float4(g_world[194].x, g_world[194].y, g_world[194].z, g_world[194].w);
    fxo_shader_fxo_cb_3[195] = float4(g_world[195].x, g_world[195].y, g_world[195].z, g_world[195].w);
    fxo_shader_fxo_cb_3[196] = float4(g_world[196].x, g_world[196].y, g_world[196].z, g_world[196].w);
    fxo_shader_fxo_cb_3[197] = float4(g_world[197].x, g_world[197].y, g_world[197].z, g_world[197].w);
    fxo_shader_fxo_cb_3[198] = float4(g_world[198].x, g_world[198].y, g_world[198].z, g_world[198].w);
    fxo_shader_fxo_cb_3[199] = float4(g_world[199].x, g_world[199].y, g_world[199].z, g_world[199].w);
    fxo_shader_fxo_cb_3[200] = float4(g_world[200].x, g_world[200].y, g_world[200].z, g_world[200].w);
    fxo_shader_fxo_cb_3[201] = float4(g_world[201].x, g_world[201].y, g_world[201].z, g_world[201].w);
    fxo_shader_fxo_cb_3[202] = float4(g_world[202].x, g_world[202].y, g_world[202].z, g_world[202].w);
    fxo_shader_fxo_cb_3[203] = float4(g_world[203].x, g_world[203].y, g_world[203].z, g_world[203].w);
    fxo_shader_fxo_cb_3[204] = float4(g_world[204].x, g_world[204].y, g_world[204].z, g_world[204].w);
    fxo_shader_fxo_cb_3[205] = float4(g_world[205].x, g_world[205].y, g_world[205].z, g_world[205].w);
    fxo_shader_fxo_cb_3[206] = float4(g_world[206].x, g_world[206].y, g_world[206].z, g_world[206].w);
    fxo_shader_fxo_cb_3[207] = float4(g_world[207].x, g_world[207].y, g_world[207].z, g_world[207].w);
    fxo_shader_fxo_cb_3[208] = float4(g_world[208].x, g_world[208].y, g_world[208].z, g_world[208].w);
    fxo_shader_fxo_cb_3[209] = float4(g_world[209].x, g_world[209].y, g_world[209].z, g_world[209].w);
    fxo_shader_fxo_cb_3[210] = float4(g_world[210].x, g_world[210].y, g_world[210].z, g_world[210].w);
    fxo_shader_fxo_cb_3[211] = float4(g_world[211].x, g_world[211].y, g_world[211].z, g_world[211].w);
    fxo_shader_fxo_cb_3[212] = float4(g_world[212].x, g_world[212].y, g_world[212].z, g_world[212].w);
    fxo_shader_fxo_cb_3[213] = float4(g_world[213].x, g_world[213].y, g_world[213].z, g_world[213].w);
    fxo_shader_fxo_cb_3[214] = float4(g_world[214].x, g_world[214].y, g_world[214].z, g_world[214].w);
    fxo_shader_fxo_cb_3[215] = float4(g_world[215].x, g_world[215].y, g_world[215].z, g_world[215].w);
    fxo_shader_fxo_cb_3[216] = float4(g_world[216].x, g_world[216].y, g_world[216].z, g_world[216].w);
    fxo_shader_fxo_cb_3[217] = float4(g_world[217].x, g_world[217].y, g_world[217].z, g_world[217].w);
    fxo_shader_fxo_cb_3[218] = float4(g_world[218].x, g_world[218].y, g_world[218].z, g_world[218].w);
    fxo_shader_fxo_cb_3[219] = float4(g_world[219].x, g_world[219].y, g_world[219].z, g_world[219].w);
    fxo_shader_fxo_cb_3[220] = float4(g_world[220].x, g_world[220].y, g_world[220].z, g_world[220].w);
    fxo_shader_fxo_cb_3[221] = float4(g_world[221].x, g_world[221].y, g_world[221].z, g_world[221].w);
    fxo_shader_fxo_cb_3[222] = float4(g_world[222].x, g_world[222].y, g_world[222].z, g_world[222].w);
    fxo_shader_fxo_cb_3[223] = float4(g_world[223].x, g_world[223].y, g_world[223].z, g_world[223].w);
    fxo_shader_fxo_cb_3[224] = float4(g_world[224].x, g_world[224].y, g_world[224].z, g_world[224].w);
    fxo_shader_fxo_cb_3[225] = float4(g_world[225].x, g_world[225].y, g_world[225].z, g_world[225].w);
    fxo_shader_fxo_cb_3[226] = float4(g_world[226].x, g_world[226].y, g_world[226].z, g_world[226].w);
    fxo_shader_fxo_cb_3[227] = float4(g_world[227].x, g_world[227].y, g_world[227].z, g_world[227].w);
    fxo_shader_fxo_cb_3[228] = float4(g_world[228].x, g_world[228].y, g_world[228].z, g_world[228].w);
    fxo_shader_fxo_cb_3[229] = float4(g_world[229].x, g_world[229].y, g_world[229].z, g_world[229].w);
    fxo_shader_fxo_cb_3[230] = float4(g_world[230].x, g_world[230].y, g_world[230].z, g_world[230].w);
    fxo_shader_fxo_cb_3[231] = float4(g_world[231].x, g_world[231].y, g_world[231].z, g_world[231].w);
    fxo_shader_fxo_cb_3[232] = float4(g_world[232].x, g_world[232].y, g_world[232].z, g_world[232].w);
    fxo_shader_fxo_cb_3[233] = float4(g_world[233].x, g_world[233].y, g_world[233].z, g_world[233].w);
    fxo_shader_fxo_cb_3[234] = float4(g_world[234].x, g_world[234].y, g_world[234].z, g_world[234].w);
    fxo_shader_fxo_cb_3[235] = float4(g_world[235].x, g_world[235].y, g_world[235].z, g_world[235].w);
    fxo_shader_fxo_cb_3[236] = float4(g_world[236].x, g_world[236].y, g_world[236].z, g_world[236].w);
    fxo_shader_fxo_cb_3[237] = float4(g_world[237].x, g_world[237].y, g_world[237].z, g_world[237].w);
    fxo_shader_fxo_cb_3[238] = float4(g_world[238].x, g_world[238].y, g_world[238].z, g_world[238].w);
    fxo_shader_fxo_cb_3[239] = float4(g_world[239].x, g_world[239].y, g_world[239].z, g_world[239].w);
    fxo_shader_fxo_cb_3[240] = float4(g_world[240].x, g_world[240].y, g_world[240].z, g_world[240].w);
    fxo_shader_fxo_cb_3[241] = float4(g_world[241].x, g_world[241].y, g_world[241].z, g_world[241].w);
    fxo_shader_fxo_cb_3[242] = float4(g_world[242].x, g_world[242].y, g_world[242].z, g_world[242].w);
    fxo_shader_fxo_cb_3[243] = float4(g_world[243].x, g_world[243].y, g_world[243].z, g_world[243].w);
    fxo_shader_fxo_cb_3[244] = float4(g_world[244].x, g_world[244].y, g_world[244].z, g_world[244].w);
    fxo_shader_fxo_cb_3[245] = float4(g_world[245].x, g_world[245].y, g_world[245].z, g_world[245].w);
    fxo_shader_fxo_cb_3[246] = float4(g_world[246].x, g_world[246].y, g_world[246].z, g_world[246].w);
    fxo_shader_fxo_cb_3[247] = float4(g_world[247].x, g_world[247].y, g_world[247].z, g_world[247].w);
    fxo_shader_fxo_cb_3[248] = float4(g_world[248].x, g_world[248].y, g_world[248].z, g_world[248].w);
    fxo_shader_fxo_cb_3[249] = float4(g_world[249].x, g_world[249].y, g_world[249].z, g_world[249].w);
    fxo_shader_fxo_cb_3[250] = float4(g_world[250].x, g_world[250].y, g_world[250].z, g_world[250].w);
    fxo_shader_fxo_cb_3[251] = float4(g_world[251].x, g_world[251].y, g_world[251].z, g_world[251].w);
    fxo_shader_fxo_cb_3[252] = float4(g_world[252].x, g_world[252].y, g_world[252].z, g_world[252].w);
    fxo_shader_fxo_cb_3[253] = float4(g_world[253].x, g_world[253].y, g_world[253].z, g_world[253].w);
    fxo_shader_fxo_cb_3[254] = float4(g_world[254].x, g_world[254].y, g_world[254].z, g_world[254].w);
    fxo_shader_fxo_cb_3[255] = float4(g_world[255].x, g_world[255].y, g_world[255].z, g_world[255].w);
    fxo_shader_fxo_cb_3[256] = float4(g_world[256].x, g_world[256].y, g_world[256].z, g_world[256].w);
    fxo_shader_fxo_cb_3[257] = float4(g_world[257].x, g_world[257].y, g_world[257].z, g_world[257].w);
    fxo_shader_fxo_cb_3[258] = float4(g_world[258].x, g_world[258].y, g_world[258].z, g_world[258].w);
    fxo_shader_fxo_cb_3[259] = float4(g_world[259].x, g_world[259].y, g_world[259].z, g_world[259].w);
    fxo_shader_fxo_cb_3[260] = float4(g_world[260].x, g_world[260].y, g_world[260].z, g_world[260].w);
    fxo_shader_fxo_cb_3[261] = float4(g_world[261].x, g_world[261].y, g_world[261].z, g_world[261].w);
    fxo_shader_fxo_cb_3[262] = float4(g_world[262].x, g_world[262].y, g_world[262].z, g_world[262].w);
    fxo_shader_fxo_cb_3[263] = float4(g_world[263].x, g_world[263].y, g_world[263].z, g_world[263].w);
    fxo_shader_fxo_cb_3[264] = float4(g_world[264].x, g_world[264].y, g_world[264].z, g_world[264].w);
    fxo_shader_fxo_cb_3[265] = float4(g_world[265].x, g_world[265].y, g_world[265].z, g_world[265].w);
    fxo_shader_fxo_cb_3[266] = float4(g_world[266].x, g_world[266].y, g_world[266].z, g_world[266].w);
    fxo_shader_fxo_cb_3[267] = float4(g_world[267].x, g_world[267].y, g_world[267].z, g_world[267].w);
    fxo_shader_fxo_cb_3[268] = float4(g_world[268].x, g_world[268].y, g_world[268].z, g_world[268].w);
    fxo_shader_fxo_cb_3[269] = float4(g_world[269].x, g_world[269].y, g_world[269].z, g_world[269].w);
    fxo_shader_fxo_cb_3[270] = float4(g_world[270].x, g_world[270].y, g_world[270].z, g_world[270].w);
    fxo_shader_fxo_cb_3[271] = float4(g_world[271].x, g_world[271].y, g_world[271].z, g_world[271].w);
    fxo_shader_fxo_cb_3[272] = float4(g_world[272].x, g_world[272].y, g_world[272].z, g_world[272].w);
    fxo_shader_fxo_cb_3[273] = float4(g_world[273].x, g_world[273].y, g_world[273].z, g_world[273].w);
    fxo_shader_fxo_cb_3[274] = float4(g_world[274].x, g_world[274].y, g_world[274].z, g_world[274].w);
    fxo_shader_fxo_cb_3[275] = float4(g_world[275].x, g_world[275].y, g_world[275].z, g_world[275].w);
    fxo_shader_fxo_cb_3[276] = float4(g_world[276].x, g_world[276].y, g_world[276].z, g_world[276].w);
    fxo_shader_fxo_cb_3[277] = float4(g_world[277].x, g_world[277].y, g_world[277].z, g_world[277].w);
    fxo_shader_fxo_cb_3[278] = float4(g_world[278].x, g_world[278].y, g_world[278].z, g_world[278].w);
    fxo_shader_fxo_cb_3[279] = float4(g_world[279].x, g_world[279].y, g_world[279].z, g_world[279].w);
    fxo_shader_fxo_cb_3[280] = float4(g_world[280].x, g_world[280].y, g_world[280].z, g_world[280].w);
    fxo_shader_fxo_cb_3[281] = float4(g_world[281].x, g_world[281].y, g_world[281].z, g_world[281].w);
    fxo_shader_fxo_cb_3[282] = float4(g_world[282].x, g_world[282].y, g_world[282].z, g_world[282].w);
    fxo_shader_fxo_cb_3[283] = float4(g_world[283].x, g_world[283].y, g_world[283].z, g_world[283].w);
    fxo_shader_fxo_cb_3[284] = float4(g_world[284].x, g_world[284].y, g_world[284].z, g_world[284].w);
    fxo_shader_fxo_cb_3[285] = float4(g_world[285].x, g_world[285].y, g_world[285].z, g_world[285].w);
    fxo_shader_fxo_cb_3[286] = float4(g_world[286].x, g_world[286].y, g_world[286].z, g_world[286].w);
    fxo_shader_fxo_cb_3[287] = float4(g_world[287].x, g_world[287].y, g_world[287].z, g_world[287].w);
    fxo_shader_fxo_cb_3[288] = float4(g_world[288].x, g_world[288].y, g_world[288].z, g_world[288].w);
    fxo_shader_fxo_cb_3[289] = float4(g_world[289].x, g_world[289].y, g_world[289].z, g_world[289].w);
    fxo_shader_fxo_cb_3[290] = float4(g_world[290].x, g_world[290].y, g_world[290].z, g_world[290].w);
    fxo_shader_fxo_cb_3[291] = float4(g_world[291].x, g_world[291].y, g_world[291].z, g_world[291].w);
    fxo_shader_fxo_cb_3[292] = float4(g_world[292].x, g_world[292].y, g_world[292].z, g_world[292].w);
    fxo_shader_fxo_cb_3[293] = float4(g_world[293].x, g_world[293].y, g_world[293].z, g_world[293].w);
    fxo_shader_fxo_cb_3[294] = float4(g_world[294].x, g_world[294].y, g_world[294].z, g_world[294].w);
    fxo_shader_fxo_cb_3[295] = float4(g_world[295].x, g_world[295].y, g_world[295].z, g_world[295].w);
    fxo_shader_fxo_cb_3[296] = float4(g_world[296].x, g_world[296].y, g_world[296].z, g_world[296].w);
    fxo_shader_fxo_cb_3[297] = float4(g_world[297].x, g_world[297].y, g_world[297].z, g_world[297].w);
    fxo_shader_fxo_cb_3[298] = float4(g_world[298].x, g_world[298].y, g_world[298].z, g_world[298].w);
    fxo_shader_fxo_cb_3[299] = float4(g_world[299].x, g_world[299].y, g_world[299].z, g_world[299].w);
    fxo_shader_fxo_cb_3[300] = float4(g_world[300].x, g_world[300].y, g_world[300].z, g_world[300].w);
    fxo_shader_fxo_cb_3[301] = float4(g_world[301].x, g_world[301].y, g_world[301].z, g_world[301].w);
    fxo_shader_fxo_cb_3[302] = float4(g_world[302].x, g_world[302].y, g_world[302].z, g_world[302].w);
    fxo_shader_fxo_cb_3[303] = float4(g_world[303].x, g_world[303].y, g_world[303].z, g_world[303].w);
    fxo_shader_fxo_cb_3[304] = float4(g_world[304].x, g_world[304].y, g_world[304].z, g_world[304].w);
    fxo_shader_fxo_cb_3[305] = float4(g_world[305].x, g_world[305].y, g_world[305].z, g_world[305].w);
    fxo_shader_fxo_cb_3[306] = float4(g_world[306].x, g_world[306].y, g_world[306].z, g_world[306].w);
    fxo_shader_fxo_cb_3[307] = float4(g_world[307].x, g_world[307].y, g_world[307].z, g_world[307].w);
    fxo_shader_fxo_cb_3[308] = float4(g_world[308].x, g_world[308].y, g_world[308].z, g_world[308].w);
    fxo_shader_fxo_cb_3[309] = float4(g_world[309].x, g_world[309].y, g_world[309].z, g_world[309].w);
    fxo_shader_fxo_cb_3[310] = float4(g_world[310].x, g_world[310].y, g_world[310].z, g_world[310].w);
    fxo_shader_fxo_cb_3[311] = float4(g_world[311].x, g_world[311].y, g_world[311].z, g_world[311].w);
    fxo_shader_fxo_cb_3[312] = float4(g_world[312].x, g_world[312].y, g_world[312].z, g_world[312].w);
    fxo_shader_fxo_cb_3[313] = float4(g_world[313].x, g_world[313].y, g_world[313].z, g_world[313].w);
    fxo_shader_fxo_cb_3[314] = float4(g_world[314].x, g_world[314].y, g_world[314].z, g_world[314].w);
    fxo_shader_fxo_cb_3[315] = float4(g_world[315].x, g_world[315].y, g_world[315].z, g_world[315].w);
    fxo_shader_fxo_cb_3[316] = float4(g_world[316].x, g_world[316].y, g_world[316].z, g_world[316].w);
    fxo_shader_fxo_cb_3[317] = float4(g_world[317].x, g_world[317].y, g_world[317].z, g_world[317].w);
    fxo_shader_fxo_cb_3[318] = float4(g_world[318].x, g_world[318].y, g_world[318].z, g_world[318].w);
    fxo_shader_fxo_cb_3[319] = float4(g_world[319].x, g_world[319].y, g_world[319].z, g_world[319].w);
    fxo_shader_fxo_cb_3[320] = float4(g_world[320].x, g_world[320].y, g_world[320].z, g_world[320].w);
    fxo_shader_fxo_cb_3[321] = float4(g_world[321].x, g_world[321].y, g_world[321].z, g_world[321].w);
    fxo_shader_fxo_cb_3[322] = float4(g_world[322].x, g_world[322].y, g_world[322].z, g_world[322].w);
    fxo_shader_fxo_cb_3[323] = float4(g_world[323].x, g_world[323].y, g_world[323].z, g_world[323].w);
    fxo_shader_fxo_cb_3[324] = float4(g_world[324].x, g_world[324].y, g_world[324].z, g_world[324].w);
    fxo_shader_fxo_cb_3[325] = float4(g_world[325].x, g_world[325].y, g_world[325].z, g_world[325].w);
    fxo_shader_fxo_cb_3[326] = float4(g_world[326].x, g_world[326].y, g_world[326].z, g_world[326].w);
    fxo_shader_fxo_cb_3[327] = float4(g_world[327].x, g_world[327].y, g_world[327].z, g_world[327].w);
    fxo_shader_fxo_cb_3[328] = float4(g_world[328].x, g_world[328].y, g_world[328].z, g_world[328].w);
    fxo_shader_fxo_cb_3[329] = float4(g_world[329].x, g_world[329].y, g_world[329].z, g_world[329].w);
    fxo_shader_fxo_cb_3[330] = float4(g_world[330].x, g_world[330].y, g_world[330].z, g_world[330].w);
    fxo_shader_fxo_cb_3[331] = float4(g_world[331].x, g_world[331].y, g_world[331].z, g_world[331].w);
    fxo_shader_fxo_cb_3[332] = float4(g_world[332].x, g_world[332].y, g_world[332].z, g_world[332].w);
    fxo_shader_fxo_cb_3[333] = float4(g_world[333].x, g_world[333].y, g_world[333].z, g_world[333].w);
    fxo_shader_fxo_cb_3[334] = float4(g_world[334].x, g_world[334].y, g_world[334].z, g_world[334].w);
    fxo_shader_fxo_cb_3[335] = float4(g_world[335].x, g_world[335].y, g_world[335].z, g_world[335].w);
    fxo_shader_fxo_cb_3[336] = float4(g_world[336].x, g_world[336].y, g_world[336].z, g_world[336].w);
    fxo_shader_fxo_cb_3[337] = float4(g_world[337].x, g_world[337].y, g_world[337].z, g_world[337].w);
    fxo_shader_fxo_cb_3[338] = float4(g_world[338].x, g_world[338].y, g_world[338].z, g_world[338].w);
    fxo_shader_fxo_cb_3[339] = float4(g_world[339].x, g_world[339].y, g_world[339].z, g_world[339].w);
    fxo_shader_fxo_cb_3[340] = float4(g_world[340].x, g_world[340].y, g_world[340].z, g_world[340].w);
    fxo_shader_fxo_cb_3[341] = float4(g_world[341].x, g_world[341].y, g_world[341].z, g_world[341].w);
    fxo_shader_fxo_cb_3[342] = float4(g_world[342].x, g_world[342].y, g_world[342].z, g_world[342].w);
    fxo_shader_fxo_cb_3[343] = float4(g_world[343].x, g_world[343].y, g_world[343].z, g_world[343].w);
    fxo_shader_fxo_cb_3[344] = float4(g_world[344].x, g_world[344].y, g_world[344].z, g_world[344].w);
    fxo_shader_fxo_cb_3[345] = float4(g_world[345].x, g_world[345].y, g_world[345].z, g_world[345].w);
    fxo_shader_fxo_cb_3[346] = float4(g_world[346].x, g_world[346].y, g_world[346].z, g_world[346].w);
    fxo_shader_fxo_cb_3[347] = float4(g_world[347].x, g_world[347].y, g_world[347].z, g_world[347].w);
    fxo_shader_fxo_cb_3[348] = float4(g_world[348].x, g_world[348].y, g_world[348].z, g_world[348].w);
    fxo_shader_fxo_cb_3[349] = float4(g_world[349].x, g_world[349].y, g_world[349].z, g_world[349].w);
    fxo_shader_fxo_cb_3[350] = float4(g_world[350].x, g_world[350].y, g_world[350].z, g_world[350].w);
    fxo_shader_fxo_cb_3[351] = float4(g_world[351].x, g_world[351].y, g_world[351].z, g_world[351].w);
    fxo_shader_fxo_cb_3[352] = float4(g_world[352].x, g_world[352].y, g_world[352].z, g_world[352].w);
    fxo_shader_fxo_cb_3[353] = float4(g_world[353].x, g_world[353].y, g_world[353].z, g_world[353].w);
    fxo_shader_fxo_cb_3[354] = float4(g_world[354].x, g_world[354].y, g_world[354].z, g_world[354].w);
    fxo_shader_fxo_cb_3[355] = float4(g_world[355].x, g_world[355].y, g_world[355].z, g_world[355].w);
    fxo_shader_fxo_cb_3[356] = float4(g_world[356].x, g_world[356].y, g_world[356].z, g_world[356].w);
    fxo_shader_fxo_cb_3[357] = float4(g_world[357].x, g_world[357].y, g_world[357].z, g_world[357].w);
    fxo_shader_fxo_cb_3[358] = float4(g_world[358].x, g_world[358].y, g_world[358].z, g_world[358].w);
    fxo_shader_fxo_cb_3[359] = float4(g_world[359].x, g_world[359].y, g_world[359].z, g_world[359].w);
    fxo_shader_fxo_cb_3[360] = float4(g_world[360].x, g_world[360].y, g_world[360].z, g_world[360].w);
    fxo_shader_fxo_cb_3[361] = float4(g_world[361].x, g_world[361].y, g_world[361].z, g_world[361].w);
    fxo_shader_fxo_cb_3[362] = float4(g_world[362].x, g_world[362].y, g_world[362].z, g_world[362].w);
    fxo_shader_fxo_cb_3[363] = float4(g_world[363].x, g_world[363].y, g_world[363].z, g_world[363].w);
    fxo_shader_fxo_cb_3[364] = float4(g_world[364].x, g_world[364].y, g_world[364].z, g_world[364].w);
    fxo_shader_fxo_cb_3[365] = float4(g_world[365].x, g_world[365].y, g_world[365].z, g_world[365].w);
    fxo_shader_fxo_cb_3[366] = float4(g_world[366].x, g_world[366].y, g_world[366].z, g_world[366].w);
    fxo_shader_fxo_cb_3[367] = float4(g_world[367].x, g_world[367].y, g_world[367].z, g_world[367].w);
    fxo_shader_fxo_cb_3[368] = float4(g_world[368].x, g_world[368].y, g_world[368].z, g_world[368].w);
    fxo_shader_fxo_cb_3[369] = float4(g_world[369].x, g_world[369].y, g_world[369].z, g_world[369].w);
    fxo_shader_fxo_cb_3[370] = float4(g_world[370].x, g_world[370].y, g_world[370].z, g_world[370].w);
    fxo_shader_fxo_cb_3[371] = float4(g_world[371].x, g_world[371].y, g_world[371].z, g_world[371].w);
    fxo_shader_fxo_cb_3[372] = float4(g_world[372].x, g_world[372].y, g_world[372].z, g_world[372].w);
    fxo_shader_fxo_cb_3[373] = float4(g_world[373].x, g_world[373].y, g_world[373].z, g_world[373].w);
    fxo_shader_fxo_cb_3[374] = float4(g_world[374].x, g_world[374].y, g_world[374].z, g_world[374].w);
    fxo_shader_fxo_cb_3[375] = float4(g_world[375].x, g_world[375].y, g_world[375].z, g_world[375].w);
    fxo_shader_fxo_cb_3[376] = float4(g_world[376].x, g_world[376].y, g_world[376].z, g_world[376].w);
    fxo_shader_fxo_cb_3[377] = float4(g_world[377].x, g_world[377].y, g_world[377].z, g_world[377].w);
    fxo_shader_fxo_cb_3[378] = float4(g_world[378].x, g_world[378].y, g_world[378].z, g_world[378].w);
    fxo_shader_fxo_cb_3[379] = float4(g_world[379].x, g_world[379].y, g_world[379].z, g_world[379].w);
    fxo_shader_fxo_cb_3[380] = float4(g_world[380].x, g_world[380].y, g_world[380].z, g_world[380].w);
    fxo_shader_fxo_cb_3[381] = float4(g_world[381].x, g_world[381].y, g_world[381].z, g_world[381].w);
    fxo_shader_fxo_cb_3[382] = float4(g_world[382].x, g_world[382].y, g_world[382].z, g_world[382].w);
    fxo_shader_fxo_cb_3[383] = float4(g_world[383].x, g_world[383].y, g_world[383].z, g_world[383].w);
    fxo_shader_fxo_cb_3[384] = float4(g_world[384].x, g_world[384].y, g_world[384].z, g_world[384].w);
    fxo_shader_fxo_cb_3[385] = float4(g_world[385].x, g_world[385].y, g_world[385].z, g_world[385].w);
    fxo_shader_fxo_cb_3[386] = float4(g_world[386].x, g_world[386].y, g_world[386].z, g_world[386].w);
    fxo_shader_fxo_cb_3[387] = float4(g_world[387].x, g_world[387].y, g_world[387].z, g_world[387].w);
    fxo_shader_fxo_cb_3[388] = float4(g_world[388].x, g_world[388].y, g_world[388].z, g_world[388].w);
    fxo_shader_fxo_cb_3[389] = float4(g_world[389].x, g_world[389].y, g_world[389].z, g_world[389].w);
    fxo_shader_fxo_cb_3[390] = float4(g_world[390].x, g_world[390].y, g_world[390].z, g_world[390].w);
    fxo_shader_fxo_cb_3[391] = float4(g_world[391].x, g_world[391].y, g_world[391].z, g_world[391].w);
    fxo_shader_fxo_cb_3[392] = float4(g_world[392].x, g_world[392].y, g_world[392].z, g_world[392].w);
    fxo_shader_fxo_cb_3[393] = float4(g_world[393].x, g_world[393].y, g_world[393].z, g_world[393].w);
    fxo_shader_fxo_cb_3[394] = float4(g_world[394].x, g_world[394].y, g_world[394].z, g_world[394].w);
    fxo_shader_fxo_cb_3[395] = float4(g_world[395].x, g_world[395].y, g_world[395].z, g_world[395].w);
    fxo_shader_fxo_cb_3[396] = float4(g_world[396].x, g_world[396].y, g_world[396].z, g_world[396].w);
    fxo_shader_fxo_cb_3[397] = float4(g_world[397].x, g_world[397].y, g_world[397].z, g_world[397].w);
    fxo_shader_fxo_cb_3[398] = float4(g_world[398].x, g_world[398].y, g_world[398].z, g_world[398].w);
    fxo_shader_fxo_cb_3[399] = float4(g_world[399].x, g_world[399].y, g_world[399].z, g_world[399].w);
    fxo_shader_fxo_cb_3[400] = float4(g_world[400].x, g_world[400].y, g_world[400].z, g_world[400].w);
    fxo_shader_fxo_cb_3[401] = float4(g_world[401].x, g_world[401].y, g_world[401].z, g_world[401].w);
    fxo_shader_fxo_cb_3[402] = float4(g_world[402].x, g_world[402].y, g_world[402].z, g_world[402].w);
    fxo_shader_fxo_cb_3[403] = float4(g_world[403].x, g_world[403].y, g_world[403].z, g_world[403].w);
    fxo_shader_fxo_cb_3[404] = float4(g_world[404].x, g_world[404].y, g_world[404].z, g_world[404].w);
    fxo_shader_fxo_cb_3[405] = float4(g_world[405].x, g_world[405].y, g_world[405].z, g_world[405].w);
    fxo_shader_fxo_cb_3[406] = float4(g_world[406].x, g_world[406].y, g_world[406].z, g_world[406].w);
    fxo_shader_fxo_cb_3[407] = float4(g_world[407].x, g_world[407].y, g_world[407].z, g_world[407].w);
    fxo_shader_fxo_cb_3[408] = float4(g_world[408].x, g_world[408].y, g_world[408].z, g_world[408].w);
    fxo_shader_fxo_cb_3[409] = float4(g_world[409].x, g_world[409].y, g_world[409].z, g_world[409].w);
    fxo_shader_fxo_cb_3[410] = float4(g_world[410].x, g_world[410].y, g_world[410].z, g_world[410].w);
    fxo_shader_fxo_cb_3[411] = float4(g_world[411].x, g_world[411].y, g_world[411].z, g_world[411].w);
    fxo_shader_fxo_cb_3[412] = float4(g_world[412].x, g_world[412].y, g_world[412].z, g_world[412].w);
    fxo_shader_fxo_cb_3[413] = float4(g_world[413].x, g_world[413].y, g_world[413].z, g_world[413].w);
    fxo_shader_fxo_cb_3[414] = float4(g_world[414].x, g_world[414].y, g_world[414].z, g_world[414].w);
    fxo_shader_fxo_cb_3[415] = float4(g_world[415].x, g_world[415].y, g_world[415].z, g_world[415].w);
    fxo_shader_fxo_cb_3[416] = float4(g_world[416].x, g_world[416].y, g_world[416].z, g_world[416].w);
    fxo_shader_fxo_cb_3[417] = float4(g_world[417].x, g_world[417].y, g_world[417].z, g_world[417].w);
    fxo_shader_fxo_cb_3[418] = float4(g_world[418].x, g_world[418].y, g_world[418].z, g_world[418].w);
    fxo_shader_fxo_cb_3[419] = float4(g_world[419].x, g_world[419].y, g_world[419].z, g_world[419].w);
    fxo_shader_fxo_cb_3[420] = float4(g_world[420].x, g_world[420].y, g_world[420].z, g_world[420].w);
    fxo_shader_fxo_cb_3[421] = float4(g_world[421].x, g_world[421].y, g_world[421].z, g_world[421].w);
    fxo_shader_fxo_cb_3[422] = float4(g_world[422].x, g_world[422].y, g_world[422].z, g_world[422].w);
    fxo_shader_fxo_cb_3[423] = float4(g_world[423].x, g_world[423].y, g_world[423].z, g_world[423].w);
    fxo_shader_fxo_cb_3[424] = float4(g_world[424].x, g_world[424].y, g_world[424].z, g_world[424].w);
    fxo_shader_fxo_cb_3[425] = float4(g_world[425].x, g_world[425].y, g_world[425].z, g_world[425].w);
    fxo_shader_fxo_cb_3[426] = float4(g_world[426].x, g_world[426].y, g_world[426].z, g_world[426].w);
    fxo_shader_fxo_cb_3[427] = float4(g_world[427].x, g_world[427].y, g_world[427].z, g_world[427].w);
    fxo_shader_fxo_cb_3[428] = float4(g_world[428].x, g_world[428].y, g_world[428].z, g_world[428].w);
    fxo_shader_fxo_cb_3[429] = float4(g_world[429].x, g_world[429].y, g_world[429].z, g_world[429].w);
    fxo_shader_fxo_cb_3[430] = float4(g_world[430].x, g_world[430].y, g_world[430].z, g_world[430].w);
    fxo_shader_fxo_cb_3[431] = float4(g_world[431].x, g_world[431].y, g_world[431].z, g_world[431].w);
    fxo_shader_fxo_cb_3[432] = float4(g_world[432].x, g_world[432].y, g_world[432].z, g_world[432].w);
    fxo_shader_fxo_cb_3[433] = float4(g_world[433].x, g_world[433].y, g_world[433].z, g_world[433].w);
    fxo_shader_fxo_cb_3[434] = float4(g_world[434].x, g_world[434].y, g_world[434].z, g_world[434].w);
    fxo_shader_fxo_cb_3[435] = float4(g_world[435].x, g_world[435].y, g_world[435].z, g_world[435].w);
    fxo_shader_fxo_cb_3[436] = float4(g_world[436].x, g_world[436].y, g_world[436].z, g_world[436].w);
    fxo_shader_fxo_cb_3[437] = float4(g_world[437].x, g_world[437].y, g_world[437].z, g_world[437].w);
    fxo_shader_fxo_cb_3[438] = float4(g_world[438].x, g_world[438].y, g_world[438].z, g_world[438].w);
    fxo_shader_fxo_cb_3[439] = float4(g_world[439].x, g_world[439].y, g_world[439].z, g_world[439].w);
    fxo_shader_fxo_cb_3[440] = float4(g_world[440].x, g_world[440].y, g_world[440].z, g_world[440].w);
    fxo_shader_fxo_cb_3[441] = float4(g_world[441].x, g_world[441].y, g_world[441].z, g_world[441].w);
    fxo_shader_fxo_cb_3[442] = float4(g_world[442].x, g_world[442].y, g_world[442].z, g_world[442].w);
    fxo_shader_fxo_cb_3[443] = float4(g_world[443].x, g_world[443].y, g_world[443].z, g_world[443].w);
    fxo_shader_fxo_cb_3[444] = float4(g_world[444].x, g_world[444].y, g_world[444].z, g_world[444].w);
    fxo_shader_fxo_cb_3[445] = float4(g_world[445].x, g_world[445].y, g_world[445].z, g_world[445].w);
    fxo_shader_fxo_cb_3[446] = float4(g_world[446].x, g_world[446].y, g_world[446].z, g_world[446].w);
    fxo_shader_fxo_cb_3[447] = float4(g_world[447].x, g_world[447].y, g_world[447].z, g_world[447].w);
    fxo_shader_fxo_cb_3[448] = float4(g_world[448].x, g_world[448].y, g_world[448].z, g_world[448].w);
    fxo_shader_fxo_cb_3[449] = float4(g_world[449].x, g_world[449].y, g_world[449].z, g_world[449].w);
    fxo_shader_fxo_cb_3[450] = float4(g_world[450].x, g_world[450].y, g_world[450].z, g_world[450].w);
    fxo_shader_fxo_cb_3[451] = float4(g_world[451].x, g_world[451].y, g_world[451].z, g_world[451].w);
    fxo_shader_fxo_cb_3[452] = float4(g_world[452].x, g_world[452].y, g_world[452].z, g_world[452].w);
    fxo_shader_fxo_cb_3[453] = float4(g_world[453].x, g_world[453].y, g_world[453].z, g_world[453].w);
    fxo_shader_fxo_cb_3[454] = float4(g_world[454].x, g_world[454].y, g_world[454].z, g_world[454].w);
    fxo_shader_fxo_cb_3[455] = float4(g_world[455].x, g_world[455].y, g_world[455].z, g_world[455].w);
    fxo_shader_fxo_cb_3[456] = float4(g_world[456].x, g_world[456].y, g_world[456].z, g_world[456].w);
    fxo_shader_fxo_cb_3[457] = float4(g_world[457].x, g_world[457].y, g_world[457].z, g_world[457].w);
    fxo_shader_fxo_cb_3[458] = float4(g_world[458].x, g_world[458].y, g_world[458].z, g_world[458].w);
    fxo_shader_fxo_cb_3[459] = float4(g_world[459].x, g_world[459].y, g_world[459].z, g_world[459].w);
    fxo_shader_fxo_cb_3[460] = float4(g_world[460].x, g_world[460].y, g_world[460].z, g_world[460].w);
    fxo_shader_fxo_cb_3[461] = float4(g_world[461].x, g_world[461].y, g_world[461].z, g_world[461].w);
    fxo_shader_fxo_cb_3[462] = float4(g_world[462].x, g_world[462].y, g_world[462].z, g_world[462].w);
    fxo_shader_fxo_cb_3[463] = float4(g_world[463].x, g_world[463].y, g_world[463].z, g_world[463].w);
    fxo_shader_fxo_cb_3[464] = float4(g_world[464].x, g_world[464].y, g_world[464].z, g_world[464].w);
    fxo_shader_fxo_cb_3[465] = float4(g_world[465].x, g_world[465].y, g_world[465].z, g_world[465].w);
    fxo_shader_fxo_cb_3[466] = float4(g_world[466].x, g_world[466].y, g_world[466].z, g_world[466].w);
    fxo_shader_fxo_cb_3[467] = float4(g_world[467].x, g_world[467].y, g_world[467].z, g_world[467].w);
    fxo_shader_fxo_cb_3[468] = float4(g_world[468].x, g_world[468].y, g_world[468].z, g_world[468].w);
    fxo_shader_fxo_cb_3[469] = float4(g_world[469].x, g_world[469].y, g_world[469].z, g_world[469].w);
    fxo_shader_fxo_cb_3[470] = float4(g_world[470].x, g_world[470].y, g_world[470].z, g_world[470].w);
    fxo_shader_fxo_cb_3[471] = float4(g_world[471].x, g_world[471].y, g_world[471].z, g_world[471].w);
    fxo_shader_fxo_cb_3[472] = float4(g_world[472].x, g_world[472].y, g_world[472].z, g_world[472].w);
    fxo_shader_fxo_cb_3[473] = float4(g_world[473].x, g_world[473].y, g_world[473].z, g_world[473].w);
    fxo_shader_fxo_cb_3[474] = float4(g_world[474].x, g_world[474].y, g_world[474].z, g_world[474].w);
    fxo_shader_fxo_cb_3[475] = float4(g_world[475].x, g_world[475].y, g_world[475].z, g_world[475].w);
    fxo_shader_fxo_cb_3[476] = float4(g_world[476].x, g_world[476].y, g_world[476].z, g_world[476].w);
    fxo_shader_fxo_cb_3[477] = float4(g_world[477].x, g_world[477].y, g_world[477].z, g_world[477].w);
    fxo_shader_fxo_cb_3[478] = float4(g_world[478].x, g_world[478].y, g_world[478].z, g_world[478].w);
    fxo_shader_fxo_cb_3[479] = float4(g_world[479].x, g_world[479].y, g_world[479].z, g_world[479].w);
    fxo_shader_fxo_cb_3[480] = float4(g_world[480].x, g_world[480].y, g_world[480].z, g_world[480].w);
    fxo_shader_fxo_cb_3[481] = float4(g_world[481].x, g_world[481].y, g_world[481].z, g_world[481].w);
    fxo_shader_fxo_cb_3[482] = float4(g_world[482].x, g_world[482].y, g_world[482].z, g_world[482].w);
    fxo_shader_fxo_cb_3[483] = float4(g_world[483].x, g_world[483].y, g_world[483].z, g_world[483].w);
    fxo_shader_fxo_cb_3[484] = float4(g_world[484].x, g_world[484].y, g_world[484].z, g_world[484].w);
    fxo_shader_fxo_cb_3[485] = float4(g_world[485].x, g_world[485].y, g_world[485].z, g_world[485].w);
    fxo_shader_fxo_cb_3[486] = float4(g_world[486].x, g_world[486].y, g_world[486].z, g_world[486].w);
    fxo_shader_fxo_cb_3[487] = float4(g_world[487].x, g_world[487].y, g_world[487].z, g_world[487].w);
    fxo_shader_fxo_cb_3[488] = float4(g_world[488].x, g_world[488].y, g_world[488].z, g_world[488].w);
    fxo_shader_fxo_cb_3[489] = float4(g_world[489].x, g_world[489].y, g_world[489].z, g_world[489].w);
    fxo_shader_fxo_cb_3[490] = float4(g_world[490].x, g_world[490].y, g_world[490].z, g_world[490].w);
    fxo_shader_fxo_cb_3[491] = float4(g_world[491].x, g_world[491].y, g_world[491].z, g_world[491].w);
    fxo_shader_fxo_cb_3[492] = float4(g_world[492].x, g_world[492].y, g_world[492].z, g_world[492].w);
    fxo_shader_fxo_cb_3[493] = float4(g_world[493].x, g_world[493].y, g_world[493].z, g_world[493].w);
    fxo_shader_fxo_cb_3[494] = float4(g_world[494].x, g_world[494].y, g_world[494].z, g_world[494].w);
    fxo_shader_fxo_cb_3[495] = float4(g_world[495].x, g_world[495].y, g_world[495].z, g_world[495].w);
    fxo_shader_fxo_cb_3[496] = float4(g_world[496].x, g_world[496].y, g_world[496].z, g_world[496].w);
    fxo_shader_fxo_cb_3[497] = float4(g_world[497].x, g_world[497].y, g_world[497].z, g_world[497].w);
    fxo_shader_fxo_cb_3[498] = float4(g_world[498].x, g_world[498].y, g_world[498].z, g_world[498].w);
    fxo_shader_fxo_cb_3[499] = float4(g_world[499].x, g_world[499].y, g_world[499].z, g_world[499].w);
    fxo_shader_fxo_cb_3[500] = float4(g_world[500].x, g_world[500].y, g_world[500].z, g_world[500].w);
    fxo_shader_fxo_cb_3[501] = float4(g_world[501].x, g_world[501].y, g_world[501].z, g_world[501].w);
    fxo_shader_fxo_cb_3[502] = float4(g_world[502].x, g_world[502].y, g_world[502].z, g_world[502].w);
    fxo_shader_fxo_cb_3[503] = float4(g_world[503].x, g_world[503].y, g_world[503].z, g_world[503].w);
    fxo_shader_fxo_cb_3[504] = float4(g_world[504].x, g_world[504].y, g_world[504].z, g_world[504].w);
    fxo_shader_fxo_cb_3[505] = float4(g_world[505].x, g_world[505].y, g_world[505].z, g_world[505].w);
    fxo_shader_fxo_cb_3[506] = float4(g_world[506].x, g_world[506].y, g_world[506].z, g_world[506].w);
    fxo_shader_fxo_cb_3[507] = float4(g_world[507].x, g_world[507].y, g_world[507].z, g_world[507].w);
    fxo_shader_fxo_cb_3[508] = float4(g_world[508].x, g_world[508].y, g_world[508].z, g_world[508].w);
    fxo_shader_fxo_cb_3[509] = float4(g_world[509].x, g_world[509].y, g_world[509].z, g_world[509].w);
    fxo_shader_fxo_cb_3[510] = float4(g_world[510].x, g_world[510].y, g_world[510].z, g_world[510].w);
    fxo_shader_fxo_cb_3[511] = float4(g_world[511].x, g_world[511].y, g_world[511].z, g_world[511].w);
    fxo_shader_fxo_cb_3[512] = float4(g_world[512].x, g_world[512].y, g_world[512].z, g_world[512].w);
    fxo_shader_fxo_cb_3[513] = float4(g_world[513].x, g_world[513].y, g_world[513].z, g_world[513].w);
    fxo_shader_fxo_cb_3[514] = float4(g_world[514].x, g_world[514].y, g_world[514].z, g_world[514].w);
    fxo_shader_fxo_cb_3[515] = float4(g_world[515].x, g_world[515].y, g_world[515].z, g_world[515].w);
    fxo_shader_fxo_cb_3[516] = float4(g_world[516].x, g_world[516].y, g_world[516].z, g_world[516].w);
    fxo_shader_fxo_cb_3[517] = float4(g_world[517].x, g_world[517].y, g_world[517].z, g_world[517].w);
    fxo_shader_fxo_cb_3[518] = float4(g_world[518].x, g_world[518].y, g_world[518].z, g_world[518].w);
    fxo_shader_fxo_cb_3[519] = float4(g_world[519].x, g_world[519].y, g_world[519].z, g_world[519].w);
    fxo_shader_fxo_cb_3[520] = float4(g_world[520].x, g_world[520].y, g_world[520].z, g_world[520].w);
    fxo_shader_fxo_cb_3[521] = float4(g_world[521].x, g_world[521].y, g_world[521].z, g_world[521].w);
    fxo_shader_fxo_cb_3[522] = float4(g_world[522].x, g_world[522].y, g_world[522].z, g_world[522].w);
    fxo_shader_fxo_cb_3[523] = float4(g_world[523].x, g_world[523].y, g_world[523].z, g_world[523].w);
    fxo_shader_fxo_cb_3[524] = float4(g_world[524].x, g_world[524].y, g_world[524].z, g_world[524].w);
    fxo_shader_fxo_cb_3[525] = float4(g_world[525].x, g_world[525].y, g_world[525].z, g_world[525].w);
    fxo_shader_fxo_cb_3[526] = float4(g_world[526].x, g_world[526].y, g_world[526].z, g_world[526].w);
    fxo_shader_fxo_cb_3[527] = float4(g_world[527].x, g_world[527].y, g_world[527].z, g_world[527].w);
    fxo_shader_fxo_cb_3[528] = float4(g_world[528].x, g_world[528].y, g_world[528].z, g_world[528].w);
    fxo_shader_fxo_cb_3[529] = float4(g_world[529].x, g_world[529].y, g_world[529].z, g_world[529].w);
    fxo_shader_fxo_cb_3[530] = float4(g_world[530].x, g_world[530].y, g_world[530].z, g_world[530].w);
    fxo_shader_fxo_cb_3[531] = float4(g_world[531].x, g_world[531].y, g_world[531].z, g_world[531].w);
    fxo_shader_fxo_cb_3[532] = float4(g_world[532].x, g_world[532].y, g_world[532].z, g_world[532].w);
    fxo_shader_fxo_cb_3[533] = float4(g_world[533].x, g_world[533].y, g_world[533].z, g_world[533].w);
    fxo_shader_fxo_cb_3[534] = float4(g_world[534].x, g_world[534].y, g_world[534].z, g_world[534].w);
    fxo_shader_fxo_cb_3[535] = float4(g_world[535].x, g_world[535].y, g_world[535].z, g_world[535].w);
    fxo_shader_fxo_cb_3[536] = float4(g_world[536].x, g_world[536].y, g_world[536].z, g_world[536].w);
    fxo_shader_fxo_cb_3[537] = float4(g_world[537].x, g_world[537].y, g_world[537].z, g_world[537].w);
    fxo_shader_fxo_cb_3[538] = float4(g_world[538].x, g_world[538].y, g_world[538].z, g_world[538].w);
    fxo_shader_fxo_cb_3[539] = float4(g_world[539].x, g_world[539].y, g_world[539].z, g_world[539].w);
    fxo_shader_fxo_cb_3[540] = float4(g_world[540].x, g_world[540].y, g_world[540].z, g_world[540].w);
    fxo_shader_fxo_cb_3[541] = float4(g_world[541].x, g_world[541].y, g_world[541].z, g_world[541].w);
    fxo_shader_fxo_cb_3[542] = float4(g_world[542].x, g_world[542].y, g_world[542].z, g_world[542].w);
    fxo_shader_fxo_cb_3[543] = float4(g_world[543].x, g_world[543].y, g_world[543].z, g_world[543].w);
    fxo_shader_fxo_cb_3[544] = float4(g_world[544].x, g_world[544].y, g_world[544].z, g_world[544].w);
    fxo_shader_fxo_cb_3[545] = float4(g_world[545].x, g_world[545].y, g_world[545].z, g_world[545].w);
    fxo_shader_fxo_cb_3[546] = float4(g_world[546].x, g_world[546].y, g_world[546].z, g_world[546].w);
    fxo_shader_fxo_cb_3[547] = float4(g_world[547].x, g_world[547].y, g_world[547].z, g_world[547].w);
    fxo_shader_fxo_cb_3[548] = float4(g_world[548].x, g_world[548].y, g_world[548].z, g_world[548].w);
    fxo_shader_fxo_cb_3[549] = float4(g_world[549].x, g_world[549].y, g_world[549].z, g_world[549].w);
    fxo_shader_fxo_cb_3[550] = float4(g_world[550].x, g_world[550].y, g_world[550].z, g_world[550].w);
    fxo_shader_fxo_cb_3[551] = float4(g_world[551].x, g_world[551].y, g_world[551].z, g_world[551].w);
    fxo_shader_fxo_cb_3[552] = float4(g_world[552].x, g_world[552].y, g_world[552].z, g_world[552].w);
    fxo_shader_fxo_cb_3[553] = float4(g_world[553].x, g_world[553].y, g_world[553].z, g_world[553].w);
    fxo_shader_fxo_cb_3[554] = float4(g_world[554].x, g_world[554].y, g_world[554].z, g_world[554].w);
    fxo_shader_fxo_cb_3[555] = float4(g_world[555].x, g_world[555].y, g_world[555].z, g_world[555].w);
    fxo_shader_fxo_cb_3[556] = float4(g_world[556].x, g_world[556].y, g_world[556].z, g_world[556].w);
    fxo_shader_fxo_cb_3[557] = float4(g_world[557].x, g_world[557].y, g_world[557].z, g_world[557].w);
    fxo_shader_fxo_cb_3[558] = float4(g_world[558].x, g_world[558].y, g_world[558].z, g_world[558].w);
    fxo_shader_fxo_cb_3[559] = float4(g_world[559].x, g_world[559].y, g_world[559].z, g_world[559].w);
    fxo_shader_fxo_cb_3[560] = float4(g_world[560].x, g_world[560].y, g_world[560].z, g_world[560].w);
    fxo_shader_fxo_cb_3[561] = float4(g_world[561].x, g_world[561].y, g_world[561].z, g_world[561].w);
    fxo_shader_fxo_cb_3[562] = float4(g_world[562].x, g_world[562].y, g_world[562].z, g_world[562].w);
    fxo_shader_fxo_cb_3[563] = float4(g_world[563].x, g_world[563].y, g_world[563].z, g_world[563].w);
    fxo_shader_fxo_cb_3[564] = float4(g_world[564].x, g_world[564].y, g_world[564].z, g_world[564].w);
    fxo_shader_fxo_cb_3[565] = float4(g_world[565].x, g_world[565].y, g_world[565].z, g_world[565].w);
    fxo_shader_fxo_cb_3[566] = float4(g_world[566].x, g_world[566].y, g_world[566].z, g_world[566].w);
    fxo_shader_fxo_cb_3[567] = float4(g_world[567].x, g_world[567].y, g_world[567].z, g_world[567].w);
    fxo_shader_fxo_cb_3[568] = float4(g_world[568].x, g_world[568].y, g_world[568].z, g_world[568].w);
    fxo_shader_fxo_cb_3[569] = float4(g_world[569].x, g_world[569].y, g_world[569].z, g_world[569].w);
    fxo_shader_fxo_cb_3[570] = float4(g_world[570].x, g_world[570].y, g_world[570].z, g_world[570].w);
    fxo_shader_fxo_cb_3[571] = float4(g_world[571].x, g_world[571].y, g_world[571].z, g_world[571].w);
    fxo_shader_fxo_cb_3[572] = float4(g_world[572].x, g_world[572].y, g_world[572].z, g_world[572].w);
    fxo_shader_fxo_cb_3[573] = float4(g_world[573].x, g_world[573].y, g_world[573].z, g_world[573].w);
    fxo_shader_fxo_cb_3[574] = float4(g_world[574].x, g_world[574].y, g_world[574].z, g_world[574].w);
    fxo_shader_fxo_cb_3[575] = float4(g_world[575].x, g_world[575].y, g_world[575].z, g_world[575].w);
    fxo_shader_fxo_cb_3[576] = float4(g_world[576].x, g_world[576].y, g_world[576].z, g_world[576].w);
    fxo_shader_fxo_cb_3[577] = float4(g_world[577].x, g_world[577].y, g_world[577].z, g_world[577].w);
    fxo_shader_fxo_cb_3[578] = float4(g_world[578].x, g_world[578].y, g_world[578].z, g_world[578].w);
    fxo_shader_fxo_cb_3[579] = float4(g_world[579].x, g_world[579].y, g_world[579].z, g_world[579].w);
    fxo_shader_fxo_cb_3[580] = float4(g_world[580].x, g_world[580].y, g_world[580].z, g_world[580].w);
    fxo_shader_fxo_cb_3[581] = float4(g_world[581].x, g_world[581].y, g_world[581].z, g_world[581].w);
    fxo_shader_fxo_cb_3[582] = float4(g_world[582].x, g_world[582].y, g_world[582].z, g_world[582].w);
    fxo_shader_fxo_cb_3[583] = float4(g_world[583].x, g_world[583].y, g_world[583].z, g_world[583].w);
    fxo_shader_fxo_cb_3[584] = float4(g_world[584].x, g_world[584].y, g_world[584].z, g_world[584].w);
    fxo_shader_fxo_cb_3[585] = float4(g_world[585].x, g_world[585].y, g_world[585].z, g_world[585].w);
    fxo_shader_fxo_cb_3[586] = float4(g_world[586].x, g_world[586].y, g_world[586].z, g_world[586].w);
    fxo_shader_fxo_cb_3[587] = float4(g_world[587].x, g_world[587].y, g_world[587].z, g_world[587].w);
    fxo_shader_fxo_cb_3[588] = float4(g_world[588].x, g_world[588].y, g_world[588].z, g_world[588].w);
    fxo_shader_fxo_cb_3[589] = float4(g_world[589].x, g_world[589].y, g_world[589].z, g_world[589].w);
    fxo_shader_fxo_cb_3[590] = float4(g_world[590].x, g_world[590].y, g_world[590].z, g_world[590].w);
    fxo_shader_fxo_cb_3[591] = float4(g_world[591].x, g_world[591].y, g_world[591].z, g_world[591].w);
    fxo_shader_fxo_cb_3[592] = float4(g_world[592].x, g_world[592].y, g_world[592].z, g_world[592].w);
    fxo_shader_fxo_cb_3[593] = float4(g_world[593].x, g_world[593].y, g_world[593].z, g_world[593].w);
    fxo_shader_fxo_cb_3[594] = float4(g_world[594].x, g_world[594].y, g_world[594].z, g_world[594].w);
    fxo_shader_fxo_cb_3[595] = float4(g_world[595].x, g_world[595].y, g_world[595].z, g_world[595].w);
    fxo_shader_fxo_cb_3[596] = float4(g_world[596].x, g_world[596].y, g_world[596].z, g_world[596].w);
    fxo_shader_fxo_cb_3[597] = float4(g_world[597].x, g_world[597].y, g_world[597].z, g_world[597].w);
    fxo_shader_fxo_cb_3[598] = float4(g_world[598].x, g_world[598].y, g_world[598].z, g_world[598].w);
    fxo_shader_fxo_cb_3[599] = float4(g_world[599].x, g_world[599].y, g_world[599].z, g_world[599].w);
    fxo_shader_fxo_cb_3[600] = float4(g_world[600].x, g_world[600].y, g_world[600].z, g_world[600].w);
    fxo_shader_fxo_cb_3[601] = float4(g_world[601].x, g_world[601].y, g_world[601].z, g_world[601].w);
    fxo_shader_fxo_cb_3[602] = float4(g_world[602].x, g_world[602].y, g_world[602].z, g_world[602].w);
    fxo_shader_fxo_cb_3[603] = float4(g_world[603].x, g_world[603].y, g_world[603].z, g_world[603].w);
    fxo_shader_fxo_cb_3[604] = float4(g_world[604].x, g_world[604].y, g_world[604].z, g_world[604].w);
    fxo_shader_fxo_cb_3[605] = float4(g_world[605].x, g_world[605].y, g_world[605].z, g_world[605].w);
    fxo_shader_fxo_cb_3[606] = float4(g_world[606].x, g_world[606].y, g_world[606].z, g_world[606].w);
    fxo_shader_fxo_cb_3[607] = float4(g_world[607].x, g_world[607].y, g_world[607].z, g_world[607].w);
    fxo_shader_fxo_cb_3[608] = float4(g_world[608].x, g_world[608].y, g_world[608].z, g_world[608].w);
    fxo_shader_fxo_cb_3[609] = float4(g_world[609].x, g_world[609].y, g_world[609].z, g_world[609].w);
    fxo_shader_fxo_cb_3[610] = float4(g_world[610].x, g_world[610].y, g_world[610].z, g_world[610].w);
    fxo_shader_fxo_cb_3[611] = float4(g_world[611].x, g_world[611].y, g_world[611].z, g_world[611].w);
    fxo_shader_fxo_cb_3[612] = float4(g_world[612].x, g_world[612].y, g_world[612].z, g_world[612].w);
    fxo_shader_fxo_cb_3[613] = float4(g_world[613].x, g_world[613].y, g_world[613].z, g_world[613].w);
    fxo_shader_fxo_cb_3[614] = float4(g_world[614].x, g_world[614].y, g_world[614].z, g_world[614].w);
    fxo_shader_fxo_cb_3[615] = float4(g_world[615].x, g_world[615].y, g_world[615].z, g_world[615].w);
    fxo_shader_fxo_cb_3[616] = float4(g_world[616].x, g_world[616].y, g_world[616].z, g_world[616].w);
    fxo_shader_fxo_cb_3[617] = float4(g_world[617].x, g_world[617].y, g_world[617].z, g_world[617].w);
    fxo_shader_fxo_cb_3[618] = float4(g_world[618].x, g_world[618].y, g_world[618].z, g_world[618].w);
    fxo_shader_fxo_cb_3[619] = float4(g_world[619].x, g_world[619].y, g_world[619].z, g_world[619].w);
    fxo_shader_fxo_cb_3[620] = float4(g_world[620].x, g_world[620].y, g_world[620].z, g_world[620].w);
    fxo_shader_fxo_cb_3[621] = float4(g_world[621].x, g_world[621].y, g_world[621].z, g_world[621].w);
    fxo_shader_fxo_cb_3[622] = float4(g_world[622].x, g_world[622].y, g_world[622].z, g_world[622].w);
    fxo_shader_fxo_cb_3[623] = float4(g_world[623].x, g_world[623].y, g_world[623].z, g_world[623].w);
    fxo_shader_fxo_cb_3[624] = float4(g_world[624].x, g_world[624].y, g_world[624].z, g_world[624].w);
    fxo_shader_fxo_cb_3[625] = float4(g_world[625].x, g_world[625].y, g_world[625].z, g_world[625].w);
    fxo_shader_fxo_cb_3[626] = float4(g_world[626].x, g_world[626].y, g_world[626].z, g_world[626].w);
    fxo_shader_fxo_cb_3[627] = float4(g_world[627].x, g_world[627].y, g_world[627].z, g_world[627].w);
    fxo_shader_fxo_cb_3[628] = float4(g_world[628].x, g_world[628].y, g_world[628].z, g_world[628].w);
    fxo_shader_fxo_cb_3[629] = float4(g_world[629].x, g_world[629].y, g_world[629].z, g_world[629].w);
    fxo_shader_fxo_cb_3[630] = float4(g_world[630].x, g_world[630].y, g_world[630].z, g_world[630].w);
    fxo_shader_fxo_cb_3[631] = float4(g_world[631].x, g_world[631].y, g_world[631].z, g_world[631].w);
    fxo_shader_fxo_cb_3[632] = float4(g_world[632].x, g_world[632].y, g_world[632].z, g_world[632].w);
    fxo_shader_fxo_cb_3[633] = float4(g_world[633].x, g_world[633].y, g_world[633].z, g_world[633].w);
    fxo_shader_fxo_cb_3[634] = float4(g_world[634].x, g_world[634].y, g_world[634].z, g_world[634].w);
    fxo_shader_fxo_cb_3[635] = float4(g_world[635].x, g_world[635].y, g_world[635].z, g_world[635].w);
    fxo_shader_fxo_cb_3[636] = float4(g_world[636].x, g_world[636].y, g_world[636].z, g_world[636].w);
    fxo_shader_fxo_cb_3[637] = float4(g_world[637].x, g_world[637].y, g_world[637].z, g_world[637].w);
    fxo_shader_fxo_cb_3[638] = float4(g_world[638].x, g_world[638].y, g_world[638].z, g_world[638].w);
    fxo_shader_fxo_cb_3[639] = float4(g_world[639].x, g_world[639].y, g_world[639].z, g_world[639].w);
    fxo_shader_fxo_cb_3[640] = float4(g_world[640].x, g_world[640].y, g_world[640].z, g_world[640].w);
    fxo_shader_fxo_cb_3[641] = float4(g_world[641].x, g_world[641].y, g_world[641].z, g_world[641].w);
    fxo_shader_fxo_cb_3[642] = float4(g_world[642].x, g_world[642].y, g_world[642].z, g_world[642].w);
    fxo_shader_fxo_cb_3[643] = float4(g_world[643].x, g_world[643].y, g_world[643].z, g_world[643].w);
    fxo_shader_fxo_cb_3[644] = float4(g_world[644].x, g_world[644].y, g_world[644].z, g_world[644].w);
    fxo_shader_fxo_cb_3[645] = float4(g_world[645].x, g_world[645].y, g_world[645].z, g_world[645].w);
    fxo_shader_fxo_cb_3[646] = float4(g_world[646].x, g_world[646].y, g_world[646].z, g_world[646].w);
    fxo_shader_fxo_cb_3[647] = float4(g_world[647].x, g_world[647].y, g_world[647].z, g_world[647].w);
    fxo_shader_fxo_cb_3[648] = float4(g_world[648].x, g_world[648].y, g_world[648].z, g_world[648].w);
    fxo_shader_fxo_cb_3[649] = float4(g_world[649].x, g_world[649].y, g_world[649].z, g_world[649].w);
    fxo_shader_fxo_cb_3[650] = float4(g_world[650].x, g_world[650].y, g_world[650].z, g_world[650].w);
    fxo_shader_fxo_cb_3[651] = float4(g_world[651].x, g_world[651].y, g_world[651].z, g_world[651].w);
    fxo_shader_fxo_cb_3[652] = float4(g_world[652].x, g_world[652].y, g_world[652].z, g_world[652].w);
    fxo_shader_fxo_cb_3[653] = float4(g_world[653].x, g_world[653].y, g_world[653].z, g_world[653].w);
    fxo_shader_fxo_cb_3[654] = float4(g_world[654].x, g_world[654].y, g_world[654].z, g_world[654].w);
    fxo_shader_fxo_cb_3[655] = float4(g_world[655].x, g_world[655].y, g_world[655].z, g_world[655].w);
    fxo_shader_fxo_cb_3[656] = float4(g_world[656].x, g_world[656].y, g_world[656].z, g_world[656].w);
    fxo_shader_fxo_cb_3[657] = float4(g_world[657].x, g_world[657].y, g_world[657].z, g_world[657].w);
    fxo_shader_fxo_cb_3[658] = float4(g_world[658].x, g_world[658].y, g_world[658].z, g_world[658].w);
    fxo_shader_fxo_cb_3[659] = float4(g_world[659].x, g_world[659].y, g_world[659].z, g_world[659].w);
    fxo_shader_fxo_cb_3[660] = float4(g_world[660].x, g_world[660].y, g_world[660].z, g_world[660].w);
    fxo_shader_fxo_cb_3[661] = float4(g_world[661].x, g_world[661].y, g_world[661].z, g_world[661].w);
    fxo_shader_fxo_cb_3[662] = float4(g_world[662].x, g_world[662].y, g_world[662].z, g_world[662].w);
    fxo_shader_fxo_cb_3[663] = float4(g_world[663].x, g_world[663].y, g_world[663].z, g_world[663].w);
    fxo_shader_fxo_cb_3[664] = float4(g_world[664].x, g_world[664].y, g_world[664].z, g_world[664].w);
    fxo_shader_fxo_cb_3[665] = float4(g_world[665].x, g_world[665].y, g_world[665].z, g_world[665].w);
    fxo_shader_fxo_cb_3[666] = float4(g_world[666].x, g_world[666].y, g_world[666].z, g_world[666].w);
    fxo_shader_fxo_cb_3[667] = float4(g_world[667].x, g_world[667].y, g_world[667].z, g_world[667].w);
    fxo_shader_fxo_cb_3[668] = float4(g_world[668].x, g_world[668].y, g_world[668].z, g_world[668].w);
    fxo_shader_fxo_cb_3[669] = float4(g_world[669].x, g_world[669].y, g_world[669].z, g_world[669].w);
    fxo_shader_fxo_cb_3[670] = float4(g_world[670].x, g_world[670].y, g_world[670].z, g_world[670].w);
    fxo_shader_fxo_cb_3[671] = float4(g_world[671].x, g_world[671].y, g_world[671].z, g_world[671].w);
    fxo_shader_fxo_cb_3[672] = float4(g_world[672].x, g_world[672].y, g_world[672].z, g_world[672].w);
    fxo_shader_fxo_cb_3[673] = float4(g_world[673].x, g_world[673].y, g_world[673].z, g_world[673].w);
    fxo_shader_fxo_cb_3[674] = float4(g_world[674].x, g_world[674].y, g_world[674].z, g_world[674].w);
    fxo_shader_fxo_cb_3[675] = float4(g_world[675].x, g_world[675].y, g_world[675].z, g_world[675].w);
    fxo_shader_fxo_cb_3[676] = float4(g_world[676].x, g_world[676].y, g_world[676].z, g_world[676].w);
    fxo_shader_fxo_cb_3[677] = float4(g_world[677].x, g_world[677].y, g_world[677].z, g_world[677].w);
    fxo_shader_fxo_cb_3[678] = float4(g_world[678].x, g_world[678].y, g_world[678].z, g_world[678].w);
    fxo_shader_fxo_cb_3[679] = float4(g_world[679].x, g_world[679].y, g_world[679].z, g_world[679].w);
    fxo_shader_fxo_cb_3[680] = float4(g_world[680].x, g_world[680].y, g_world[680].z, g_world[680].w);
    fxo_shader_fxo_cb_3[681] = float4(g_world[681].x, g_world[681].y, g_world[681].z, g_world[681].w);
    fxo_shader_fxo_cb_3[682] = float4(g_world[682].x, g_world[682].y, g_world[682].z, g_world[682].w);
    fxo_shader_fxo_cb_3[683] = float4(g_world[683].x, g_world[683].y, g_world[683].z, g_world[683].w);
    fxo_shader_fxo_cb_3[684] = float4(g_world[684].x, g_world[684].y, g_world[684].z, g_world[684].w);
    fxo_shader_fxo_cb_3[685] = float4(g_world[685].x, g_world[685].y, g_world[685].z, g_world[685].w);
    fxo_shader_fxo_cb_3[686] = float4(g_world[686].x, g_world[686].y, g_world[686].z, g_world[686].w);
    fxo_shader_fxo_cb_3[687] = float4(g_world[687].x, g_world[687].y, g_world[687].z, g_world[687].w);
    fxo_shader_fxo_cb_3[688] = float4(g_world[688].x, g_world[688].y, g_world[688].z, g_world[688].w);
    fxo_shader_fxo_cb_3[689] = float4(g_world[689].x, g_world[689].y, g_world[689].z, g_world[689].w);
    fxo_shader_fxo_cb_3[690] = float4(g_world[690].x, g_world[690].y, g_world[690].z, g_world[690].w);
    fxo_shader_fxo_cb_3[691] = float4(g_world[691].x, g_world[691].y, g_world[691].z, g_world[691].w);
    fxo_shader_fxo_cb_3[692] = float4(g_world[692].x, g_world[692].y, g_world[692].z, g_world[692].w);
    fxo_shader_fxo_cb_3[693] = float4(g_world[693].x, g_world[693].y, g_world[693].z, g_world[693].w);
    fxo_shader_fxo_cb_3[694] = float4(g_world[694].x, g_world[694].y, g_world[694].z, g_world[694].w);
    fxo_shader_fxo_cb_3[695] = float4(g_world[695].x, g_world[695].y, g_world[695].z, g_world[695].w);
    fxo_shader_fxo_cb_3[696] = float4(g_world[696].x, g_world[696].y, g_world[696].z, g_world[696].w);
    fxo_shader_fxo_cb_3[697] = float4(g_world[697].x, g_world[697].y, g_world[697].z, g_world[697].w);
    fxo_shader_fxo_cb_3[698] = float4(g_world[698].x, g_world[698].y, g_world[698].z, g_world[698].w);
    fxo_shader_fxo_cb_3[699] = float4(g_world[699].x, g_world[699].y, g_world[699].z, g_world[699].w);
    fxo_shader_fxo_cb_3[700] = float4(g_world[700].x, g_world[700].y, g_world[700].z, g_world[700].w);
    fxo_shader_fxo_cb_3[701] = float4(g_world[701].x, g_world[701].y, g_world[701].z, g_world[701].w);
    fxo_shader_fxo_cb_3[702] = float4(g_world[702].x, g_world[702].y, g_world[702].z, g_world[702].w);
    fxo_shader_fxo_cb_3[703] = float4(g_world[703].x, g_world[703].y, g_world[703].z, g_world[703].w);
    fxo_shader_fxo_cb_3[704] = float4(g_world[704].x, g_world[704].y, g_world[704].z, g_world[704].w);
    fxo_shader_fxo_cb_3[705] = float4(g_world[705].x, g_world[705].y, g_world[705].z, g_world[705].w);
    fxo_shader_fxo_cb_3[706] = float4(g_world[706].x, g_world[706].y, g_world[706].z, g_world[706].w);
    fxo_shader_fxo_cb_3[707] = float4(g_world[707].x, g_world[707].y, g_world[707].z, g_world[707].w);
    fxo_shader_fxo_cb_3[708] = float4(g_world[708].x, g_world[708].y, g_world[708].z, g_world[708].w);
    fxo_shader_fxo_cb_3[709] = float4(g_world[709].x, g_world[709].y, g_world[709].z, g_world[709].w);
    fxo_shader_fxo_cb_3[710] = float4(g_world[710].x, g_world[710].y, g_world[710].z, g_world[710].w);
    fxo_shader_fxo_cb_3[711] = float4(g_world[711].x, g_world[711].y, g_world[711].z, g_world[711].w);
    fxo_shader_fxo_cb_3[712] = float4(g_world[712].x, g_world[712].y, g_world[712].z, g_world[712].w);
    fxo_shader_fxo_cb_3[713] = float4(g_world[713].x, g_world[713].y, g_world[713].z, g_world[713].w);
    fxo_shader_fxo_cb_3[714] = float4(g_world[714].x, g_world[714].y, g_world[714].z, g_world[714].w);
    fxo_shader_fxo_cb_3[715] = float4(g_world[715].x, g_world[715].y, g_world[715].z, g_world[715].w);
    fxo_shader_fxo_cb_3[716] = float4(g_world[716].x, g_world[716].y, g_world[716].z, g_world[716].w);
    fxo_shader_fxo_cb_3[717] = float4(g_world[717].x, g_world[717].y, g_world[717].z, g_world[717].w);
    fxo_shader_fxo_cb_3[718] = float4(g_world[718].x, g_world[718].y, g_world[718].z, g_world[718].w);
    fxo_shader_fxo_cb_3[719] = float4(g_world[719].x, g_world[719].y, g_world[719].z, g_world[719].w);
    fxo_shader_fxo_cb_3[720] = float4(g_world[720].x, g_world[720].y, g_world[720].z, g_world[720].w);
    fxo_shader_fxo_cb_3[721] = float4(g_world[721].x, g_world[721].y, g_world[721].z, g_world[721].w);
    fxo_shader_fxo_cb_3[722] = float4(g_world[722].x, g_world[722].y, g_world[722].z, g_world[722].w);
    fxo_shader_fxo_cb_3[723] = float4(g_world[723].x, g_world[723].y, g_world[723].z, g_world[723].w);
    fxo_shader_fxo_cb_3[724] = float4(g_world[724].x, g_world[724].y, g_world[724].z, g_world[724].w);
    fxo_shader_fxo_cb_3[725] = float4(g_world[725].x, g_world[725].y, g_world[725].z, g_world[725].w);
    fxo_shader_fxo_cb_3[726] = float4(g_world[726].x, g_world[726].y, g_world[726].z, g_world[726].w);
    fxo_shader_fxo_cb_3[727] = float4(g_world[727].x, g_world[727].y, g_world[727].z, g_world[727].w);
    fxo_shader_fxo_cb_3[728] = float4(g_world[728].x, g_world[728].y, g_world[728].z, g_world[728].w);
    fxo_shader_fxo_cb_3[729] = float4(g_world[729].x, g_world[729].y, g_world[729].z, g_world[729].w);
    fxo_shader_fxo_cb_3[730] = float4(g_world[730].x, g_world[730].y, g_world[730].z, g_world[730].w);
    fxo_shader_fxo_cb_3[731] = float4(g_world[731].x, g_world[731].y, g_world[731].z, g_world[731].w);
    fxo_shader_fxo_cb_3[732] = float4(g_world[732].x, g_world[732].y, g_world[732].z, g_world[732].w);
    fxo_shader_fxo_cb_3[733] = float4(g_world[733].x, g_world[733].y, g_world[733].z, g_world[733].w);
    fxo_shader_fxo_cb_3[734] = float4(g_world[734].x, g_world[734].y, g_world[734].z, g_world[734].w);
    fxo_shader_fxo_cb_3[735] = float4(g_world[735].x, g_world[735].y, g_world[735].z, g_world[735].w);
    fxo_shader_fxo_cb_3[736] = float4(g_world[736].x, g_world[736].y, g_world[736].z, g_world[736].w);
    fxo_shader_fxo_cb_3[737] = float4(g_world[737].x, g_world[737].y, g_world[737].z, g_world[737].w);
    fxo_shader_fxo_cb_3[738] = float4(g_world[738].x, g_world[738].y, g_world[738].z, g_world[738].w);
    fxo_shader_fxo_cb_3[739] = float4(g_world[739].x, g_world[739].y, g_world[739].z, g_world[739].w);
    fxo_shader_fxo_cb_3[740] = float4(g_world[740].x, g_world[740].y, g_world[740].z, g_world[740].w);
    fxo_shader_fxo_cb_3[741] = float4(g_world[741].x, g_world[741].y, g_world[741].z, g_world[741].w);
    fxo_shader_fxo_cb_3[742] = float4(g_world[742].x, g_world[742].y, g_world[742].z, g_world[742].w);
    fxo_shader_fxo_cb_3[743] = float4(g_world[743].x, g_world[743].y, g_world[743].z, g_world[743].w);
    fxo_shader_fxo_cb_3[744] = float4(g_world[744].x, g_world[744].y, g_world[744].z, g_world[744].w);
    fxo_shader_fxo_cb_3[745] = float4(g_world[745].x, g_world[745].y, g_world[745].z, g_world[745].w);
    fxo_shader_fxo_cb_3[746] = float4(g_world[746].x, g_world[746].y, g_world[746].z, g_world[746].w);
    fxo_shader_fxo_cb_3[747] = float4(g_world[747].x, g_world[747].y, g_world[747].z, g_world[747].w);
    fxo_shader_fxo_cb_3[748] = float4(g_world[748].x, g_world[748].y, g_world[748].z, g_world[748].w);
    fxo_shader_fxo_cb_3[749] = float4(g_world[749].x, g_world[749].y, g_world[749].z, g_world[749].w);
    fxo_shader_fxo_cb_3[750] = float4(g_world[750].x, g_world[750].y, g_world[750].z, g_world[750].w);
    fxo_shader_fxo_cb_3[751] = float4(g_world[751].x, g_world[751].y, g_world[751].z, g_world[751].w);
    fxo_shader_fxo_cb_3[752] = float4(g_world[752].x, g_world[752].y, g_world[752].z, g_world[752].w);
    fxo_shader_fxo_cb_3[753] = float4(g_world[753].x, g_world[753].y, g_world[753].z, g_world[753].w);
    fxo_shader_fxo_cb_3[754] = float4(g_world[754].x, g_world[754].y, g_world[754].z, g_world[754].w);
    fxo_shader_fxo_cb_3[755] = float4(g_world[755].x, g_world[755].y, g_world[755].z, g_world[755].w);
    fxo_shader_fxo_cb_3[756] = float4(g_world[756].x, g_world[756].y, g_world[756].z, g_world[756].w);
    fxo_shader_fxo_cb_3[757] = float4(g_world[757].x, g_world[757].y, g_world[757].z, g_world[757].w);
    fxo_shader_fxo_cb_3[758] = float4(g_world[758].x, g_world[758].y, g_world[758].z, g_world[758].w);
    fxo_shader_fxo_cb_3[759] = float4(g_world[759].x, g_world[759].y, g_world[759].z, g_world[759].w);
    fxo_shader_fxo_cb_3[760] = float4(g_world[760].x, g_world[760].y, g_world[760].z, g_world[760].w);
    fxo_shader_fxo_cb_3[761] = float4(g_world[761].x, g_world[761].y, g_world[761].z, g_world[761].w);
    fxo_shader_fxo_cb_3[762] = float4(g_world[762].x, g_world[762].y, g_world[762].z, g_world[762].w);
    fxo_shader_fxo_cb_3[763] = float4(g_world[763].x, g_world[763].y, g_world[763].z, g_world[763].w);
    fxo_shader_fxo_cb_3[764] = float4(g_world[764].x, g_world[764].y, g_world[764].z, g_world[764].w);
    fxo_shader_fxo_cb_3[765] = float4(g_world[765].x, g_world[765].y, g_world[765].z, g_world[765].w);
    fxo_shader_fxo_cb_3[766] = float4(g_world[766].x, g_world[766].y, g_world[766].z, g_world[766].w);
    fxo_shader_fxo_cb_3[767] = float4(g_world[767].x, g_world[767].y, g_world[767].z, g_world[767].w);

    v0.xyzw = input.position0;
    v1.xyz = input.blendindices0;
    v2.xy = input.blendweight0;
    v3.x = asfloat(input.normal0);
    v4.xy = input.texcoord0;

    precise float4 fxo_shader_fxo_precise_0 = (-v2.yyyy) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
    precise float4 fxo_shader_fxo_precise_100 = asfloat(r0.xxxx) + (-v2.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_100)).x;
    precise float4 fxo_shader_fxo_precise_210 = v1.xxyz * float4(0.0f, 255.0f, 255.0f, 255.0f);
    r0.yzw = asuint((fxo_shader_fxo_precise_210)).yzw;
    r0.yzw = asuint((asfloat(int4(asfloat(r0.yyzw))))).yzw;
    r1.xyzw = (r0.yyzz + uint4(1u, 2u, 1u, 2u)).xyzw;
    r2.xy = (r0.wwww + uint4(1u, 2u, 0u, 0u)).xy;
    r3.x = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r0.yyyy)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.xxxx)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.yyyy)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).z;
    r4.x = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r0.zzzz)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    r4.y = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.zzzz)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).y;
    r4.z = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.wwww)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_1083 = asfloat(r4.xyzx) * v2.yyyy;
    r4.xyz = asuint((fxo_shader_fxo_precise_1083)).xyz;
    precise float4 fxo_shader_fxo_precise_1196 = mad(asfloat(r3.xyzx), v2.xxxx, asfloat(r4.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_1196)).xyz;
    r4.x = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r0.wwww)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    r4.y = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r2.xxxx)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).y;
    r4.z = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r2.yyyy)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_1625 = mad(asfloat(r4.xyzx), asfloat(r0.xxxx), asfloat(r3.xyzx));
    r3.xyz = asuint((fxo_shader_fxo_precise_1625)).xyz;
    precise float4 fxo_shader_fxo_precise_1769 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r4.xyzw = asuint((fxo_shader_fxo_precise_1769)).xyzw;
    precise float4 fxo_shader_fxo_precise_2004 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r4.xyzw));
    r4.xyzw = asuint((fxo_shader_fxo_precise_2004)).xyzw;
    precise float4 fxo_shader_fxo_precise_2261 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r4.xyzw));
    r4.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
    precise float4 fxo_shader_fxo_precise_2518 = asfloat(r4.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_2518).xyzw;
    r4.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r4.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r2.zw = (r4.yyyz & uint4(0u, 0u, 255u, 255u)).zw;
    r4.yz = asuint((float4(r2.zzwz))).yz;
    r2.z = (asuint(v3.xxxx) & (255u).xxxx).z;
    r4.x = asuint((float4(r2.zzzz))).x;
    precise float4 fxo_shader_fxo_precise_3034 = mad(asfloat(r4.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r4.xyz = asuint((fxo_shader_fxo_precise_3034)).xyz;
    r5.x = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r0.yyyy)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
    r5.y = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.xxxx)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).y;
    r5.z = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.yyyy)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
    r6.x = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r0.zzzz)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
    r6.y = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.zzzz)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).y;
    r6.z = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r1.wwww)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_3831 = asfloat(r6.xyzx) * v2.yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_3831)).xyz;
    precise float4 fxo_shader_fxo_precise_3944 = mad(asfloat(r5.xyzx), v2.xxxx, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_3944)).xyz;
    r5.x = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r0.wwww)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
    r5.y = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r2.xxxx)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).y;
    r5.z = asuint((dot(fxo_shader_fxo_cb_3[asuint((asfloat(r2.yyyy)).x)].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_4394 = mad(asfloat(r5.xyzx), asfloat(r0.xxxx), asfloat(r1.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_4394)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_4663 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_4663)).xyz;
    precise float4 fxo_shader_fxo_precise_4785 = (-asfloat(r3.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_4785)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5090 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_5090)).xyz;
    r0.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_5289 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_5289)).x;
    r0.y = asuint((trunc(float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).zzzz))).y;
    r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5588 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_5588)).x;
    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5753 = (-float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).xxxx) + float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).yyyy;
    r0.y = asuint((fxo_shader_fxo_precise_5753)).y;
    precise float4 fxo_shader_fxo_precise_6040 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_6040)).x;
    precise float4 fxo_shader_fxo_precise_6263 = asfloat(r0.xxxx) * float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).xxxx;
    o2.xyz = (fxo_shader_fxo_precise_6263).xyz;
    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_6664 = asfloat(r3.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_6664)).xyzw;
    precise float4 fxo_shader_fxo_precise_6886 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_6886)).xyzw;
    r0.zw = asuint((max(asfloat(r1.yyyw), asfloat(r1.xxxz)))).zw;
    r0.z = asuint((max(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_7245 = mad((-asfloat(r3.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r0.w = asuint((fxo_shader_fxo_precise_7245)).w;
    precise float4 fxo_shader_fxo_precise_7526 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r0.w = asuint((fxo_shader_fxo_precise_7526)).w;
    precise float4 fxo_shader_fxo_precise_7797 = asfloat(r0.wwww) * asfloat(r0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_7797)).z;
    r0.y = (r0.zzzz & r0.yyyy).y;
    r0.z = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_8147 = asfloat(r3.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_8147)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r1.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_8452 = asfloat(r1.wwww) * asfloat(r1.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_8452)).xyz;
    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.yyyy) : (0.001f).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_8752 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r1.x = asuint((fxo_shader_fxo_precise_8752)).x;
    r1.y = asuint((exp2((-asfloat(r1.xxxx))))).y;
    precise float4 fxo_shader_fxo_precise_9099 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_9099)).y;
    precise float4 fxo_shader_fxo_precise_9215 = asfloat(r1.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_9215)).y;
    precise float4 fxo_shader_fxo_precise_9404 = asfloat(r1.yyyy) / asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_9404)).x;
    precise float4 fxo_shader_fxo_precise_9522 = mad(asfloat(r0.wwww), asfloat(r1.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r1.y = asuint((fxo_shader_fxo_precise_9522)).y;
    r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_9903 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_9903)).y;
    r1.z = asuint((saturate(dot(asfloat(r2.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
    r1.z = asuint((log2(asfloat(r1.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_10219 = asfloat(r0.zzzz) * asfloat(r1.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_10219)).z;
    r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_10386 = asfloat(r0.zzzz) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_10386)).xyz;
    precise float4 fxo_shader_fxo_precise_10649 = mad(asfloat(r0.wwww), asfloat(r1.wwww), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r0.z = asuint((fxo_shader_fxo_precise_10649)).z;
    r0.z = asuint((max(asfloat(r0.zzzz), (0.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_10996 = asfloat(r0.zzzz) * asfloat(r1.xxxx);
    r0.z = asuint((fxo_shader_fxo_precise_10996)).z;
    r0.z = asuint((exp2((-asfloat(r0.zzzz))))).z;
    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_11225 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_11225)).z;
    precise float4 fxo_shader_fxo_precise_11343 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_11343)).x;
    precise float4 fxo_shader_fxo_precise_11461 = mad(asfloat(r0.yyyy), asfloat(r1.xxxx), asfloat(r0.zzzz));
    r0.z = asuint((fxo_shader_fxo_precise_11461)).z;
    precise float4 fxo_shader_fxo_precise_11603 = asfloat(r0.zzzz) * asfloat(r2.xxyz);
    r1.xzw = asuint((fxo_shader_fxo_precise_11603)).xzw;
    r0.z = asuint((exp2((-asfloat(r1.yyyy))))).z;
    r0.z = asuint((min(asfloat(r0.zzzz), (1.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_11836 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_11836)).z;
    precise float4 fxo_shader_fxo_precise_11954 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_11954)).y;
    precise float4 fxo_shader_fxo_precise_12072 = mad(asfloat(r0.yyyy), asfloat(r1.yyyy), asfloat(r0.zzzz));
    r0.y = asuint((fxo_shader_fxo_precise_12072)).y;
    precise float4 fxo_shader_fxo_precise_12214 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.yyyy), asfloat(r1.xzwx));
    r1.xyz = asuint((fxo_shader_fxo_precise_12214)).xyz;
    precise float4 fxo_shader_fxo_precise_12475 = asfloat(r1.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_12475)).xyz;
    precise float4 fxo_shader_fxo_precise_12742 = mad((-asfloat(r0.yyyy)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_12742)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r0.y = asuint((sqrt(asfloat(r0.wwww)))).y;
        precise float4 fxo_shader_fxo_precise_13275 = asfloat(r0.yyyy) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r0.y = asuint((fxo_shader_fxo_precise_13275)).y;
        precise float4 fxo_shader_fxo_precise_13556 = asfloat(r3.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
        r2.xyz = asuint((fxo_shader_fxo_precise_13556)).xyz;
        precise float4 fxo_shader_fxo_precise_13799 = mad(asfloat(r3.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_13799)).xyz;
        precise float4 fxo_shader_fxo_precise_14064 = mad(asfloat(r3.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_14064)).xyz;
        precise float4 fxo_shader_fxo_precise_14329 = asfloat(r2.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
        r2.xyz = asuint((fxo_shader_fxo_precise_14329)).xyz;
        precise float4 fxo_shader_fxo_precise_14572 = asfloat(r2.xxxy) / asfloat(r2.zzzz);
        r0.zw = asuint((fxo_shader_fxo_precise_14572)).zw;
        precise float4 fxo_shader_fxo_precise_14702 = saturate(mad(asfloat(r0.zwzz), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r2.xy = asuint((fxo_shader_fxo_precise_14702)).xy;
        r0.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_15106 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_15106)).y;
        precise float4 fxo_shader_fxo_precise_15234 = asfloat(r0.yyyy) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_15234)).y;
        precise float4 fxo_shader_fxo_precise_15439 = asfloat(r0.yyyy) + (1.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_15439)).y;
        r0.y = asuint((log2(asfloat(r0.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_15613 = asfloat(r0.yyyy) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r0.y = asuint((fxo_shader_fxo_precise_15613)).y;
        precise float4 fxo_shader_fxo_precise_15818 = asfloat(r0.yyyy) * (1.0000002f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_15818)).y;
        precise float4 fxo_shader_fxo_precise_15941 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
        r2.z = asuint((fxo_shader_fxo_precise_15941)).z;
        r2.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_16229 = mad(asfloat(r1.xyzx), asfloat(r2.wwww), asfloat(r2.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_16229)).xyz;
        precise float4 fxo_shader_fxo_precise_16383 = asfloat(r1.wwww) * asfloat(r2.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_16383)).w;
    }
    r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_16725 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_16725)).xyz;
    precise float4 fxo_shader_fxo_precise_17077 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r2.w = asuint((fxo_shader_fxo_precise_17077)).w;
    o3.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xyzw) : asfloat(r1.xyzw)).xyzw;
    o1.xy = (v4.xyxx).xy;
    o1.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
    o2.w = (asfloat(r0.xxxx)).w;
    o4.xyz = (asfloat(r3.xyzx)).xyz;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord2 = o2.xyzw;
    output.texcoord3 = o3.xyzw;
    output.texcoord4 = o4.xyz;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int fxo_selection0, uniform int fxo_selection1, uniform bool fxo_selection2, uniform bool fxo_selection3)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_1[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_1[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_1[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    r1.xyzw = asuint((tex2D(phaseMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        uint fxo_shader_fxo_width_7025, fxo_shader_fxo_height_7025, fxo_shader_fxo_depth_7025, fxo_shader_fxo_elements_7025, fxo_shader_fxo_levels_7025, fxo_shader_fxo_samples_7025;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_7025, fxo_shader_fxo_height_7025, fxo_shader_fxo_levels_7025);
                        fxo_shader_fxo_depth_7025 = 1u;
                        r2.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_7025, fxo_shader_fxo_height_7025, fxo_shader_fxo_depth_7025, fxo_shader_fxo_levels_7025)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7545 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7545)).w;
                        precise float4 fxo_shader_fxo_precise_7666 = asfloat(r0.wwww) / asfloat(r2.yyyy);
                        r2.y = asuint((fxo_shader_fxo_precise_7666)).y;
                        precise float4 fxo_shader_fxo_precise_7792 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_7792)).w;
                        r1.y = asuint((trunc(asfloat(r0.wwww)))).y;
                        precise float4 fxo_shader_fxo_precise_8120 = asfloat(r0.wwww) + (-asfloat(r1.yyyy));
                        r2.x = asuint((fxo_shader_fxo_precise_8120)).x;
                        r2.xyzw = asuint((tex2Dlod(patternSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8363 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8363)).w;
                        precise float4 fxo_shader_fxo_precise_8543 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8543)).w;
                        r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8906 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                        r0.w = asuint((fxo_shader_fxo_precise_8906)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9146 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9146)).xyz;
                    r0.w = asuint((asfloat((asfloat(r1.xxxx) != (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_9354 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                    r1.y = asuint((fxo_shader_fxo_precise_9354)).y;
                    precise float4 fxo_shader_fxo_precise_9622 = asfloat(r1.yyyy) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_9622)).y;
                    precise float4 fxo_shader_fxo_precise_9832 = asfloat(r1.yyyy) * (1.5707963f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_9832)).y;
                    r1.y = asuint((sin(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_9991 = asfloat(r1.yyyy) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_9991)).y;
                    precise float4 fxo_shader_fxo_precise_10104 = asfloat(r1.yyyy) * (0.5f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_10104)).y;
                    precise float4 fxo_shader_fxo_precise_10219 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_10219)).z;
                    precise float4 fxo_shader_fxo_precise_10393 = mad(asfloat(r1.zzzz), asfloat(r1.yyyy), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_10393)).y;
                    r1.w = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).w;
                    r1.y = asuint((log2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10742 = asfloat(r1.yyyy) * asfloat(r1.wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_10742)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    r2.x = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_11058 = asfloat(r1.xxxx) + float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_11058)).xy;
                    r3.xy = asuint((asfloat((asfloat(r1.xyxx) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_11354 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xyxx));
                    r1.xy = asuint((fxo_shader_fxo_precise_11354)).xy;
                    precise float4 fxo_shader_fxo_precise_11626 = asfloat(r1.xyxx) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.xy = asuint((fxo_shader_fxo_precise_11626)).xy;
                    precise float4 fxo_shader_fxo_precise_11840 = asfloat(r1.xyxx) * float4(1.5707963f, 1.5707963f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_11840)).xy;
                    r1.xy = asuint((sin(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_12024 = asfloat(r1.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_12024)).xy;
                    precise float4 fxo_shader_fxo_precise_12160 = asfloat(r1.xyxx) * asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_12160)).xy;
                    precise float4 fxo_shader_fxo_precise_12282 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_12282)).xy;
                    r1.xy = asuint((log2(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_12545 = asfloat(r1.xyxx) * asfloat(r1.wwww);
                    r1.xy = asuint((fxo_shader_fxo_precise_12545)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
                else {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_2[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_2[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_2[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    r1.xyzw = asuint((tex2D(phaseMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.w = asuint((asfloat((asfloat(r1.xxxx) != (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_6886 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                    r1.y = asuint((fxo_shader_fxo_precise_6886)).y;
                    precise float4 fxo_shader_fxo_precise_7154 = asfloat(r1.yyyy) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_7154)).y;
                    precise float4 fxo_shader_fxo_precise_7364 = asfloat(r1.yyyy) * (1.5707963f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7364)).y;
                    r1.y = asuint((sin(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7523 = asfloat(r1.yyyy) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7523)).y;
                    precise float4 fxo_shader_fxo_precise_7636 = asfloat(r1.yyyy) * (0.5f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7636)).y;
                    precise float4 fxo_shader_fxo_precise_7749 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_7749)).z;
                    precise float4 fxo_shader_fxo_precise_7921 = mad(asfloat(r1.zzzz), asfloat(r1.yyyy), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_7921)).y;
                    r1.w = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).w;
                    r1.y = asuint((log2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8268 = asfloat(r1.yyyy) * asfloat(r1.wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_8268)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    r2.x = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8582 = asfloat(r0.xyzx) * asfloat(r2.xxxx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8582)).xyz;
                    precise float4 fxo_shader_fxo_precise_8704 = asfloat(r1.xxxx) + float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_8704)).xy;
                    r3.xy = asuint((asfloat((asfloat(r1.xyxx) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_8998 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xyxx));
                    r1.xy = asuint((fxo_shader_fxo_precise_8998)).xy;
                    precise float4 fxo_shader_fxo_precise_9268 = asfloat(r1.xyxx) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.xy = asuint((fxo_shader_fxo_precise_9268)).xy;
                    precise float4 fxo_shader_fxo_precise_9480 = asfloat(r1.xyxx) * float4(1.5707963f, 1.5707963f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_9480)).xy;
                    r1.xy = asuint((sin(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_9662 = asfloat(r1.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_9662)).xy;
                    precise float4 fxo_shader_fxo_precise_9796 = asfloat(r1.xyxx) * asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_9796)).xy;
                    precise float4 fxo_shader_fxo_precise_9916 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_9916)).xy;
                    r1.xy = asuint((log2(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_10177 = asfloat(r1.xyxx) * asfloat(r1.wwww);
                    r1.xy = asuint((fxo_shader_fxo_precise_10177)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_3[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_3[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_3[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, v1.xyxx.xy).xyzw)).xyzw;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        uint fxo_shader_fxo_width_7056, fxo_shader_fxo_height_7056, fxo_shader_fxo_depth_7056, fxo_shader_fxo_elements_7056, fxo_shader_fxo_levels_7056, fxo_shader_fxo_samples_7056;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_7056, fxo_shader_fxo_height_7056, fxo_shader_fxo_levels_7056);
                        fxo_shader_fxo_depth_7056 = 1u;
                        r2.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_7056, fxo_shader_fxo_height_7056, fxo_shader_fxo_depth_7056, fxo_shader_fxo_levels_7056)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7576 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7576)).w;
                        precise float4 fxo_shader_fxo_precise_7697 = asfloat(r0.wwww) / asfloat(r2.yyyy);
                        r2.y = asuint((fxo_shader_fxo_precise_7697)).y;
                        precise float4 fxo_shader_fxo_precise_7823 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_7823)).w;
                        r1.y = asuint((trunc(asfloat(r0.wwww)))).y;
                        precise float4 fxo_shader_fxo_precise_8151 = asfloat(r0.wwww) + (-asfloat(r1.yyyy));
                        r2.x = asuint((fxo_shader_fxo_precise_8151)).x;
                        r2.xyzw = asuint((pattern.SampleLevel(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8413 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8413)).w;
                        precise float4 fxo_shader_fxo_precise_8593 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8593)).w;
                        r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8956 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                        r0.w = asuint((fxo_shader_fxo_precise_8956)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9196 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9196)).xyz;
                    r0.w = asuint((asfloat((asfloat(r1.xxxx) != (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_9404 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                    r1.y = asuint((fxo_shader_fxo_precise_9404)).y;
                    precise float4 fxo_shader_fxo_precise_9672 = asfloat(r1.yyyy) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_9672)).y;
                    precise float4 fxo_shader_fxo_precise_9882 = asfloat(r1.yyyy) * (1.5707963f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_9882)).y;
                    r1.y = asuint((sin(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10041 = asfloat(r1.yyyy) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_10041)).y;
                    precise float4 fxo_shader_fxo_precise_10156 = asfloat(r1.yyyy) * (0.5f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_10156)).y;
                    precise float4 fxo_shader_fxo_precise_10271 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_10271)).z;
                    precise float4 fxo_shader_fxo_precise_10445 = mad(asfloat(r1.zzzz), asfloat(r1.yyyy), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_10445)).y;
                    r1.w = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).w;
                    r1.y = asuint((log2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_10794 = asfloat(r1.yyyy) * asfloat(r1.wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_10794)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    r2.x = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_11110 = asfloat(r1.xxxx) + float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_11110)).xy;
                    r3.xy = asuint((asfloat((asfloat(r1.xyxx) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_11406 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xyxx));
                    r1.xy = asuint((fxo_shader_fxo_precise_11406)).xy;
                    precise float4 fxo_shader_fxo_precise_11678 = asfloat(r1.xyxx) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.xy = asuint((fxo_shader_fxo_precise_11678)).xy;
                    precise float4 fxo_shader_fxo_precise_11892 = asfloat(r1.xyxx) * float4(1.5707963f, 1.5707963f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_11892)).xy;
                    r1.xy = asuint((sin(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_12076 = asfloat(r1.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_12076)).xy;
                    precise float4 fxo_shader_fxo_precise_12212 = asfloat(r1.xyxx) * asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_12212)).xy;
                    precise float4 fxo_shader_fxo_precise_12334 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_12334)).xy;
                    r1.xy = asuint((log2(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_12597 = asfloat(r1.xyxx) * asfloat(r1.wwww);
                    r1.xy = asuint((fxo_shader_fxo_precise_12597)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
                else {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_4[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_4[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_4[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    r1.xyzw = asuint((tex2D(phaseMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.w = asuint((asfloat((asfloat(r1.xxxx) != (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_6886 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                    r1.y = asuint((fxo_shader_fxo_precise_6886)).y;
                    precise float4 fxo_shader_fxo_precise_7154 = asfloat(r1.yyyy) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.y = asuint((fxo_shader_fxo_precise_7154)).y;
                    precise float4 fxo_shader_fxo_precise_7364 = asfloat(r1.yyyy) * (1.5707963f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7364)).y;
                    r1.y = asuint((sin(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_7523 = asfloat(r1.yyyy) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7523)).y;
                    precise float4 fxo_shader_fxo_precise_7636 = asfloat(r1.yyyy) * (0.5f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7636)).y;
                    precise float4 fxo_shader_fxo_precise_7749 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_7749)).z;
                    precise float4 fxo_shader_fxo_precise_7921 = mad(asfloat(r1.zzzz), asfloat(r1.yyyy), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.y = asuint((fxo_shader_fxo_precise_7921)).y;
                    r1.w = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).w;
                    r1.y = asuint((log2(asfloat(r1.yyyy)))).y;
                    precise float4 fxo_shader_fxo_precise_8268 = asfloat(r1.yyyy) * asfloat(r1.wwww);
                    r1.y = asuint((fxo_shader_fxo_precise_8268)).y;
                    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
                    r2.x = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_8582 = asfloat(r0.xyzx) * asfloat(r2.xxxx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8582)).xyz;
                    precise float4 fxo_shader_fxo_precise_8704 = asfloat(r1.xxxx) + float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zwzz;
                    r1.xy = asuint((fxo_shader_fxo_precise_8704)).xy;
                    r3.xy = asuint((asfloat((asfloat(r1.xyxx) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_8998 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xyxx));
                    r1.xy = asuint((fxo_shader_fxo_precise_8998)).xy;
                    precise float4 fxo_shader_fxo_precise_9268 = asfloat(r1.xyxx) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.xy = asuint((fxo_shader_fxo_precise_9268)).xy;
                    precise float4 fxo_shader_fxo_precise_9480 = asfloat(r1.xyxx) * float4(1.5707963f, 1.5707963f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_9480)).xy;
                    r1.xy = asuint((sin(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_9662 = asfloat(r1.xyxx) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r1.xy = asuint((fxo_shader_fxo_precise_9662)).xy;
                    precise float4 fxo_shader_fxo_precise_9796 = asfloat(r1.xyxx) * asfloat(r1.zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_9796)).xy;
                    precise float4 fxo_shader_fxo_precise_9916 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xy = asuint((fxo_shader_fxo_precise_9916)).xy;
                    r1.xy = asuint((log2(asfloat(r1.xyxx)))).xy;
                    precise float4 fxo_shader_fxo_precise_10177 = asfloat(r1.xyxx) * asfloat(r1.wwww);
                    r1.xy = asuint((fxo_shader_fxo_precise_10177)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
            }
        }
        else {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_5[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_5[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_5[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        uint fxo_shader_fxo_width_6955, fxo_shader_fxo_height_6955, fxo_shader_fxo_depth_6955, fxo_shader_fxo_elements_6955, fxo_shader_fxo_levels_6955, fxo_shader_fxo_samples_6955;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_6955, fxo_shader_fxo_height_6955, fxo_shader_fxo_levels_6955);
                        fxo_shader_fxo_depth_6955 = 1u;
                        r1.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_6955, fxo_shader_fxo_height_6955, fxo_shader_fxo_depth_6955, fxo_shader_fxo_levels_6955)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7475 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7475)).w;
                        precise float4 fxo_shader_fxo_precise_7596 = asfloat(r0.wwww) / asfloat(r1.yyyy);
                        r1.y = asuint((fxo_shader_fxo_precise_7596)).y;
                        precise float4 fxo_shader_fxo_precise_7722 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_7722)).w;
                        r1.z = asuint((trunc(asfloat(r0.wwww)))).z;
                        precise float4 fxo_shader_fxo_precise_8045 = asfloat(r0.wwww) + (-asfloat(r1.zzzz));
                        r1.x = asuint((fxo_shader_fxo_precise_8045)).x;
                        r1.xyzw = asuint((tex2Dlod(patternSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8288 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8288)).w;
                        precise float4 fxo_shader_fxo_precise_8468 = mad(asfloat(r0.wwww), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8468)).w;
                        r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8831 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_8831)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9071 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9071)).xyz;
                    precise float4 fxo_shader_fxo_precise_9193 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_9193)).w;
                    precise float4 fxo_shader_fxo_precise_9456 = asfloat(r0.wwww) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_9456)).w;
                    precise float4 fxo_shader_fxo_precise_9666 = asfloat(r0.wwww) * (1.5707963f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9666)).w;
                    r0.w = asuint((sin(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_9825 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9825)).w;
                    precise float4 fxo_shader_fxo_precise_9938 = asfloat(r0.wwww) * (0.5f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9938)).w;
                    precise float4 fxo_shader_fxo_precise_10051 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_10051)).x;
                    precise float4 fxo_shader_fxo_precise_10225 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_10225)).w;
                    r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_10574 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                    r0.w = asuint((fxo_shader_fxo_precise_10574)).w;
                    r2.x = asuint((exp2(asfloat(r0.wwww)))).x;
                    precise float4 fxo_shader_fxo_precise_10741 = float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zzzw + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_10741)).zw;
                    r3.xy = asuint((asfloat((asfloat(r1.zwzz) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_11051 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.zzzw));
                    r1.zw = asuint((fxo_shader_fxo_precise_11051)).zw;
                    precise float4 fxo_shader_fxo_precise_11323 = asfloat(r1.zzzw) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.zw = asuint((fxo_shader_fxo_precise_11323)).zw;
                    precise float4 fxo_shader_fxo_precise_11537 = asfloat(r1.zzzw) * float4(0.0f, 0.0f, 1.5707963f, 1.5707963f);
                    r1.zw = asuint((fxo_shader_fxo_precise_11537)).zw;
                    r1.zw = asuint((sin(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_11721 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_11721)).zw;
                    precise float4 fxo_shader_fxo_precise_11857 = asfloat(r1.zzwz) * asfloat(r1.xxxx);
                    r1.xz = asuint((fxo_shader_fxo_precise_11857)).xz;
                    precise float4 fxo_shader_fxo_precise_11979 = mad(asfloat(r1.xxzx), float4(0.5f, 0.0f, 0.5f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xz = asuint((fxo_shader_fxo_precise_11979)).xz;
                    r1.xz = asuint((log2(asfloat(r1.xxzx)))).xz;
                    precise float4 fxo_shader_fxo_precise_12242 = asfloat(r1.xzxx) * asfloat(r1.yyyy);
                    r1.xy = asuint((fxo_shader_fxo_precise_12242)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
                else {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_6[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_6[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_6[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    precise float4 fxo_shader_fxo_precise_6730 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_6730)).w;
                    precise float4 fxo_shader_fxo_precise_6993 = asfloat(r0.wwww) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6993)).w;
                    precise float4 fxo_shader_fxo_precise_7203 = asfloat(r0.wwww) * (1.5707963f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7203)).w;
                    r0.w = asuint((sin(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7362 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7362)).w;
                    precise float4 fxo_shader_fxo_precise_7475 = asfloat(r0.wwww) * (0.5f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7475)).w;
                    precise float4 fxo_shader_fxo_precise_7588 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7588)).x;
                    precise float4 fxo_shader_fxo_precise_7760 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_7760)).w;
                    r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8107 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                    r0.w = asuint((fxo_shader_fxo_precise_8107)).w;
                    r2.x = asuint((exp2(asfloat(r0.wwww)))).x;
                    precise float4 fxo_shader_fxo_precise_8272 = asfloat(r0.xyzx) * asfloat(r2.xxxx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8272)).xyz;
                    precise float4 fxo_shader_fxo_precise_8394 = float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zzzw + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_8394)).zw;
                    r3.xy = asuint((asfloat((asfloat(r1.zwzz) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_8702 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.zzzw));
                    r1.zw = asuint((fxo_shader_fxo_precise_8702)).zw;
                    precise float4 fxo_shader_fxo_precise_8972 = asfloat(r1.zzzw) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.zw = asuint((fxo_shader_fxo_precise_8972)).zw;
                    precise float4 fxo_shader_fxo_precise_9184 = asfloat(r1.zzzw) * float4(0.0f, 0.0f, 1.5707963f, 1.5707963f);
                    r1.zw = asuint((fxo_shader_fxo_precise_9184)).zw;
                    r1.zw = asuint((sin(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_9366 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_9366)).zw;
                    precise float4 fxo_shader_fxo_precise_9500 = asfloat(r1.zzwz) * asfloat(r1.xxxx);
                    r1.xz = asuint((fxo_shader_fxo_precise_9500)).xz;
                    precise float4 fxo_shader_fxo_precise_9620 = mad(asfloat(r1.xxzx), float4(0.5f, 0.0f, 0.5f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xz = asuint((fxo_shader_fxo_precise_9620)).xz;
                    r1.xz = asuint((log2(asfloat(r1.xxzx)))).xz;
                    precise float4 fxo_shader_fxo_precise_9881 = asfloat(r1.xzxx) * asfloat(r1.yyyy);
                    r1.xy = asuint((fxo_shader_fxo_precise_9881)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_7[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_7[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_7[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        uint fxo_shader_fxo_width_6955, fxo_shader_fxo_height_6955, fxo_shader_fxo_depth_6955, fxo_shader_fxo_elements_6955, fxo_shader_fxo_levels_6955, fxo_shader_fxo_samples_6955;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_6955, fxo_shader_fxo_height_6955, fxo_shader_fxo_levels_6955);
                        fxo_shader_fxo_depth_6955 = 1u;
                        r1.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_6955, fxo_shader_fxo_height_6955, fxo_shader_fxo_depth_6955, fxo_shader_fxo_levels_6955)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7475 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7475)).w;
                        precise float4 fxo_shader_fxo_precise_7596 = asfloat(r0.wwww) / asfloat(r1.yyyy);
                        r1.y = asuint((fxo_shader_fxo_precise_7596)).y;
                        precise float4 fxo_shader_fxo_precise_7722 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_7722)).w;
                        r1.z = asuint((trunc(asfloat(r0.wwww)))).z;
                        precise float4 fxo_shader_fxo_precise_8045 = asfloat(r0.wwww) + (-asfloat(r1.zzzz));
                        r1.x = asuint((fxo_shader_fxo_precise_8045)).x;
                        r1.xyzw = asuint((tex2Dlod(patternSampler_1, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8290 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8290)).w;
                        precise float4 fxo_shader_fxo_precise_8470 = mad(asfloat(r0.wwww), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8470)).w;
                        r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8833 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_8833)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9073 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9073)).xyz;
                    precise float4 fxo_shader_fxo_precise_9195 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_9195)).w;
                    precise float4 fxo_shader_fxo_precise_9458 = asfloat(r0.wwww) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_9458)).w;
                    precise float4 fxo_shader_fxo_precise_9668 = asfloat(r0.wwww) * (1.5707963f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9668)).w;
                    r0.w = asuint((sin(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_9827 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9827)).w;
                    precise float4 fxo_shader_fxo_precise_9940 = asfloat(r0.wwww) * (0.5f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_9940)).w;
                    precise float4 fxo_shader_fxo_precise_10053 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_10053)).x;
                    precise float4 fxo_shader_fxo_precise_10227 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_10227)).w;
                    r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_10576 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                    r0.w = asuint((fxo_shader_fxo_precise_10576)).w;
                    r2.x = asuint((exp2(asfloat(r0.wwww)))).x;
                    precise float4 fxo_shader_fxo_precise_10743 = float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zzzw + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_10743)).zw;
                    r3.xy = asuint((asfloat((asfloat(r1.zwzz) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_11053 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.zzzw));
                    r1.zw = asuint((fxo_shader_fxo_precise_11053)).zw;
                    precise float4 fxo_shader_fxo_precise_11325 = asfloat(r1.zzzw) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.zw = asuint((fxo_shader_fxo_precise_11325)).zw;
                    precise float4 fxo_shader_fxo_precise_11539 = asfloat(r1.zzzw) * float4(0.0f, 0.0f, 1.5707963f, 1.5707963f);
                    r1.zw = asuint((fxo_shader_fxo_precise_11539)).zw;
                    r1.zw = asuint((sin(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_11723 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_11723)).zw;
                    precise float4 fxo_shader_fxo_precise_11859 = asfloat(r1.zzwz) * asfloat(r1.xxxx);
                    r1.xz = asuint((fxo_shader_fxo_precise_11859)).xz;
                    precise float4 fxo_shader_fxo_precise_11981 = mad(asfloat(r1.xxzx), float4(0.5f, 0.0f, 0.5f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xz = asuint((fxo_shader_fxo_precise_11981)).xz;
                    r1.xz = asuint((log2(asfloat(r1.xxzx)))).xz;
                    precise float4 fxo_shader_fxo_precise_12244 = asfloat(r1.xzxx) * asfloat(r1.yyyy);
                    r1.xy = asuint((fxo_shader_fxo_precise_12244)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
                else {
                    uint4 r3 = 0u;
                    static const float4 fxo_icb_8[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_8[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_8[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    precise float4 fxo_shader_fxo_precise_6730 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_6730)).w;
                    precise float4 fxo_shader_fxo_precise_6993 = asfloat(r0.wwww) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6993)).w;
                    precise float4 fxo_shader_fxo_precise_7203 = asfloat(r0.wwww) * (1.5707963f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7203)).w;
                    r0.w = asuint((sin(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7362 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7362)).w;
                    precise float4 fxo_shader_fxo_precise_7475 = asfloat(r0.wwww) * (0.5f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7475)).w;
                    precise float4 fxo_shader_fxo_precise_7588 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7588)).x;
                    precise float4 fxo_shader_fxo_precise_7760 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_7760)).w;
                    r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8107 = asfloat(r0.wwww) * asfloat(r1.yyyy);
                    r0.w = asuint((fxo_shader_fxo_precise_8107)).w;
                    r2.x = asuint((exp2(asfloat(r0.wwww)))).x;
                    precise float4 fxo_shader_fxo_precise_8272 = asfloat(r0.xyzx) * asfloat(r2.xxxx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8272)).xyz;
                    precise float4 fxo_shader_fxo_precise_8394 = float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).zzzw + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_8394)).zw;
                    r3.xy = asuint((asfloat((asfloat(r1.zwzz) != float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xy;
                    precise float4 fxo_shader_fxo_precise_8702 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.zzzw));
                    r1.zw = asuint((fxo_shader_fxo_precise_8702)).zw;
                    precise float4 fxo_shader_fxo_precise_8972 = asfloat(r1.zzzw) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.zw = asuint((fxo_shader_fxo_precise_8972)).zw;
                    precise float4 fxo_shader_fxo_precise_9184 = asfloat(r1.zzzw) * float4(0.0f, 0.0f, 1.5707963f, 1.5707963f);
                    r1.zw = asuint((fxo_shader_fxo_precise_9184)).zw;
                    r1.zw = asuint((sin(asfloat(r1.zzzw)))).zw;
                    precise float4 fxo_shader_fxo_precise_9366 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, 1.0f, 1.0f);
                    r1.zw = asuint((fxo_shader_fxo_precise_9366)).zw;
                    precise float4 fxo_shader_fxo_precise_9500 = asfloat(r1.zzwz) * asfloat(r1.xxxx);
                    r1.xz = asuint((fxo_shader_fxo_precise_9500)).xz;
                    precise float4 fxo_shader_fxo_precise_9620 = mad(asfloat(r1.xxzx), float4(0.5f, 0.0f, 0.5f, 0.0f), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.xz = asuint((fxo_shader_fxo_precise_9620)).xz;
                    r1.xz = asuint((log2(asfloat(r1.xxzx)))).xz;
                    precise float4 fxo_shader_fxo_precise_9881 = asfloat(r1.xzxx) * asfloat(r1.yyyy);
                    r1.xy = asuint((fxo_shader_fxo_precise_9881)).xy;
                    r1.xy = asuint((exp2(asfloat(r1.xyxx)))).xy;
                    r2.yz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r1.xxyx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).yz;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    static const float4 fxo_icb_9[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
                else {
                    static const float4 fxo_icb_10[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    static const float4 fxo_icb_11[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
                else {
                    static const float4 fxo_icb_12[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
            }
        }
        else {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    static const float4 fxo_icb_13[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
                else {
                    static const float4 fxo_icb_14[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    static const float4 fxo_icb_15[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
                else {
                    static const float4 fxo_icb_16[4] =
                    {
                        asfloat(uint4(1065353216u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 3212836864u, 1065353216u, 0u)),
                        asfloat(uint4(3212836864u, 0u, 0u, 0u)),
                        asfloat(uint4(0u, 1065353216u, 3212836864u, 0u))
                    };
                }
            }
        }
    }
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_12867 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_12867)).xyz;
                    precise float4 fxo_shader_fxo_precise_13026 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_13026)).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_10499 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10499)).xyz;
                    precise float4 fxo_shader_fxo_precise_10658 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10658)).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_12919 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_12919)).xyz;
                    precise float4 fxo_shader_fxo_precise_13078 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_13078)).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_10499 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10499)).xyz;
                    precise float4 fxo_shader_fxo_precise_10658 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10658)).xyz;
                }
            }
        }
        else {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_12564 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_12564)).xyz;
                    precise float4 fxo_shader_fxo_precise_12723 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12723)).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_10201 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10201)).xyz;
                    precise float4 fxo_shader_fxo_precise_10360 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10360)).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_12566 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_12566)).xyz;
                    precise float4 fxo_shader_fxo_precise_12725 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12725)).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_10201 = asfloat(r2.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r1.xyz = asuint((fxo_shader_fxo_precise_10201)).xyz;
                    precise float4 fxo_shader_fxo_precise_10360 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_10360)).xyz;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_9[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_9[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5532 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5532)).y;
                        precise float4 fxo_shader_fxo_precise_5653 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5653)).y;
                        precise float4 fxo_shader_fxo_precise_5796 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5796)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5990 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5990)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6170 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6170)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6617 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        r1.xyzw = asuint((tex2D(phaseMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                        uint fxo_shader_fxo_width_7029, fxo_shader_fxo_height_7029, fxo_shader_fxo_depth_7029, fxo_shader_fxo_elements_7029, fxo_shader_fxo_levels_7029, fxo_shader_fxo_samples_7029;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_7029, fxo_shader_fxo_height_7029, fxo_shader_fxo_levels_7029);
                        fxo_shader_fxo_depth_7029 = 1u;
                        r2.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_7029, fxo_shader_fxo_height_7029, fxo_shader_fxo_depth_7029, fxo_shader_fxo_levels_7029)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7549 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7549)).w;
                        precise float4 fxo_shader_fxo_precise_7670 = asfloat(r0.wwww) / asfloat(r2.yyyy);
                        r2.y = asuint((fxo_shader_fxo_precise_7670)).y;
                        precise float4 fxo_shader_fxo_precise_7796 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_7796)).w;
                        r1.x = asuint((trunc(asfloat(r0.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_8124 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r2.x = asuint((fxo_shader_fxo_precise_8124)).x;
                        r1.xyzw = asuint((tex2Dlod(patternSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8367 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8367)).w;
                        precise float4 fxo_shader_fxo_precise_8547 = mad(asfloat(r0.wwww), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8547)).w;
                        r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8910 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_8910)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9150 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9150)).xyz;
                    precise float4 fxo_shader_fxo_precise_9272 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9272)).xyz;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_10[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_10[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5534)).y;
                        precise float4 fxo_shader_fxo_precise_5655 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5655)).y;
                        precise float4 fxo_shader_fxo_precise_5798 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5798)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5992 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5992)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6172 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6172)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6619)).xyz;
                    r1.xyzw = asuint((tex2D(phaseMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.w = asuint((asfloat((asfloat(r1.xxxx) != (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_6888 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_6888)).x;
                    precise float4 fxo_shader_fxo_precise_7156 = asfloat(r1.xxxx) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_7156)).x;
                    precise float4 fxo_shader_fxo_precise_7366 = asfloat(r1.xxxx) * (1.5707963f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7366)).x;
                    r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7525 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7525)).x;
                    precise float4 fxo_shader_fxo_precise_7638 = asfloat(r1.xxxx) * (0.5f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7638)).x;
                    precise float4 fxo_shader_fxo_precise_7751 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7751)).y;
                    precise float4 fxo_shader_fxo_precise_7923 = mad(asfloat(r1.yyyy), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.x = asuint((fxo_shader_fxo_precise_7923)).x;
                    r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8270 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_8270)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_8584 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8584)).xyz;
                    precise float4 fxo_shader_fxo_precise_8706 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_8706)).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_11[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_11[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5534)).y;
                        precise float4 fxo_shader_fxo_precise_5655 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5655)).y;
                        precise float4 fxo_shader_fxo_precise_5798 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5798)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5992 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5992)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6172 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6172)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6619)).xyz;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        r1.xyzw = asuint((phaseMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, v1.xyxx.xy).xyzw)).xyzw;
                        uint fxo_shader_fxo_width_7062, fxo_shader_fxo_height_7062, fxo_shader_fxo_depth_7062, fxo_shader_fxo_elements_7062, fxo_shader_fxo_levels_7062, fxo_shader_fxo_samples_7062;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_7062, fxo_shader_fxo_height_7062, fxo_shader_fxo_levels_7062);
                        fxo_shader_fxo_depth_7062 = 1u;
                        r2.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_7062, fxo_shader_fxo_height_7062, fxo_shader_fxo_depth_7062, fxo_shader_fxo_levels_7062)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7582 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7582)).w;
                        precise float4 fxo_shader_fxo_precise_7703 = asfloat(r0.wwww) / asfloat(r2.yyyy);
                        r2.y = asuint((fxo_shader_fxo_precise_7703)).y;
                        precise float4 fxo_shader_fxo_precise_7829 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_7829)).w;
                        r1.x = asuint((trunc(asfloat(r0.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_8157 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r2.x = asuint((fxo_shader_fxo_precise_8157)).x;
                        r1.xyzw = asuint((pattern.SampleLevel(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8419 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8419)).w;
                        precise float4 fxo_shader_fxo_precise_8599 = mad(asfloat(r0.wwww), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8599)).w;
                        r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8962 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_8962)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9202 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9202)).xyz;
                    precise float4 fxo_shader_fxo_precise_9324 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9324)).xyz;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_12[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_12[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5534)).y;
                        precise float4 fxo_shader_fxo_precise_5655 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5655)).y;
                        precise float4 fxo_shader_fxo_precise_5798 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5798)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5992 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5992)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6172 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6172)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6619)).xyz;
                    r1.xyzw = asuint((tex2D(phaseMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.w = asuint((asfloat((asfloat(r1.xxxx) != (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_6888 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, asfloat(r1.xxxx));
                    r1.x = asuint((fxo_shader_fxo_precise_6888)).x;
                    precise float4 fxo_shader_fxo_precise_7156 = asfloat(r1.xxxx) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r1.x = asuint((fxo_shader_fxo_precise_7156)).x;
                    precise float4 fxo_shader_fxo_precise_7366 = asfloat(r1.xxxx) * (1.5707963f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7366)).x;
                    r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_7525 = asfloat(r1.xxxx) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7525)).x;
                    precise float4 fxo_shader_fxo_precise_7638 = asfloat(r1.xxxx) * (0.5f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7638)).x;
                    precise float4 fxo_shader_fxo_precise_7751 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.y = asuint((fxo_shader_fxo_precise_7751)).y;
                    precise float4 fxo_shader_fxo_precise_7923 = mad(asfloat(r1.yyyy), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r1.x = asuint((fxo_shader_fxo_precise_7923)).x;
                    r1.y = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).y;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_8270 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
                    r1.x = asuint((fxo_shader_fxo_precise_8270)).x;
                    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                    r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_8584 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8584)).xyz;
                    precise float4 fxo_shader_fxo_precise_8706 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_8706)).xyz;
                }
            }
        }
        else {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_13[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_13[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5534)).y;
                        precise float4 fxo_shader_fxo_precise_5655 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5655)).y;
                        precise float4 fxo_shader_fxo_precise_5798 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5798)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5992 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5992)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6172 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6172)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6619)).xyz;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        uint fxo_shader_fxo_width_6957, fxo_shader_fxo_height_6957, fxo_shader_fxo_depth_6957, fxo_shader_fxo_elements_6957, fxo_shader_fxo_levels_6957, fxo_shader_fxo_samples_6957;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_6957, fxo_shader_fxo_height_6957, fxo_shader_fxo_levels_6957);
                        fxo_shader_fxo_depth_6957 = 1u;
                        r1.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_6957, fxo_shader_fxo_height_6957, fxo_shader_fxo_depth_6957, fxo_shader_fxo_levels_6957)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7477 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7477)).w;
                        precise float4 fxo_shader_fxo_precise_7598 = asfloat(r0.wwww) / asfloat(r1.yyyy);
                        r1.y = asuint((fxo_shader_fxo_precise_7598)).y;
                        precise float4 fxo_shader_fxo_precise_7724 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_7724)).w;
                        r1.z = asuint((trunc(asfloat(r0.wwww)))).z;
                        precise float4 fxo_shader_fxo_precise_8047 = asfloat(r0.wwww) + (-asfloat(r1.zzzz));
                        r1.x = asuint((fxo_shader_fxo_precise_8047)).x;
                        r1.xyzw = asuint((tex2Dlod(patternSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8290 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8290)).w;
                        precise float4 fxo_shader_fxo_precise_8470 = mad(asfloat(r0.wwww), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8470)).w;
                        r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8833 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_8833)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9073 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9073)).xyz;
                    precise float4 fxo_shader_fxo_precise_9195 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9195)).xyz;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_14[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_14[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5534)).y;
                        precise float4 fxo_shader_fxo_precise_5655 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5655)).y;
                        precise float4 fxo_shader_fxo_precise_5798 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5798)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5992 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5992)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6172 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6172)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6619)).xyz;
                    precise float4 fxo_shader_fxo_precise_6732 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_6732)).w;
                    precise float4 fxo_shader_fxo_precise_6995 = asfloat(r0.wwww) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6995)).w;
                    precise float4 fxo_shader_fxo_precise_7205 = asfloat(r0.wwww) * (1.5707963f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7205)).w;
                    r0.w = asuint((sin(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7364 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7364)).w;
                    precise float4 fxo_shader_fxo_precise_7477 = asfloat(r0.wwww) * (0.5f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7477)).w;
                    precise float4 fxo_shader_fxo_precise_7590 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7590)).x;
                    precise float4 fxo_shader_fxo_precise_7762 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_7762)).w;
                    r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8109 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_8109)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8274 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8274)).xyz;
                    precise float4 fxo_shader_fxo_precise_8396 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_8396)).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_15[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_15[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5534)).y;
                        precise float4 fxo_shader_fxo_precise_5655 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5655)).y;
                        precise float4 fxo_shader_fxo_precise_5798 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5798)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5992 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5992)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6172 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6172)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6619)).xyz;
                    r0.w = asuint((asfloat((float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        uint fxo_shader_fxo_width_6957, fxo_shader_fxo_height_6957, fxo_shader_fxo_depth_6957, fxo_shader_fxo_elements_6957, fxo_shader_fxo_levels_6957, fxo_shader_fxo_samples_6957;
                        pattern.GetDimensions(asint(((0.0f).xxxx).x), fxo_shader_fxo_width_6957, fxo_shader_fxo_height_6957, fxo_shader_fxo_levels_6957);
                        fxo_shader_fxo_depth_6957 = 1u;
                        r1.xyzw = asuint((asfloat(uint4(fxo_shader_fxo_width_6957, fxo_shader_fxo_height_6957, fxo_shader_fxo_depth_6957, fxo_shader_fxo_levels_6957)).xyzw)).xyzw;
                        r0.w = asuint((float4(asint(asuint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).xxxx))))).w;
                        precise float4 fxo_shader_fxo_precise_7477 = asfloat(r0.wwww) + (-0.5f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_7477)).w;
                        precise float4 fxo_shader_fxo_precise_7598 = asfloat(r0.wwww) / asfloat(r1.yyyy);
                        r1.y = asuint((fxo_shader_fxo_precise_7598)).y;
                        precise float4 fxo_shader_fxo_precise_7724 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_7724)).w;
                        r1.z = asuint((trunc(asfloat(r0.wwww)))).z;
                        precise float4 fxo_shader_fxo_precise_8047 = asfloat(r0.wwww) + (-asfloat(r1.zzzz));
                        r1.x = asuint((fxo_shader_fxo_precise_8047)).x;
                        r1.xyzw = asuint((tex2Dlod(patternSampler_1, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                        precise float4 fxo_shader_fxo_precise_8292 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                        r0.w = asuint((fxo_shader_fxo_precise_8292)).w;
                        precise float4 fxo_shader_fxo_precise_8472 = mad(asfloat(r0.wwww), asfloat(r1.xxxx), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                        r0.w = asuint((fxo_shader_fxo_precise_8472)).w;
                        r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_8835 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_8835)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    }
                    else {
                        r0.w = asuint(((1.0f).xxxx)).w;
                    }
                    precise float4 fxo_shader_fxo_precise_9075 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_9075)).xyz;
                    precise float4 fxo_shader_fxo_precise_9197 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_9197)).xyz;
                }
                else {

                    v0.xyzw = input.sv_position0;
                    v1.xyzw = input.texcoord0;
                    v2.xyzw = input.texcoord2;
                    v3.xyzw = input.texcoord3;
                    v4.xyz = input.texcoord4;

                    r0.xyzw = asuint((tex2D(emissionMapSampler, v1.xyxx.xy).xyzw)).xyzw;
                    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_124 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_124)).xyz;
                    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
                    precise float4 fxo_shader_fxo_precise_374 = saturate(asfloat(r0.wwww) * v2.wwww);
                    o0.w = (fxo_shader_fxo_precise_374).w;
                    r0.w = asuint((asfloat((asint(float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asfloat((asint(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    r0.w = (r0.wwww & r1.xxxx).w;
                    if (asuint((asfloat(r0.wwww)).x) != 0u) {
                        precise float4 fxo_shader_fxo_precise_1009 = v4.xyzx + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx);
                        r1.xyz = asuint((fxo_shader_fxo_precise_1009)).xyz;
                        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
                        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_1332 = asfloat(r0.wwww) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
                        r0.w = asuint((fxo_shader_fxo_precise_1332)).w;
                        precise float4 fxo_shader_fxo_precise_1525 = saturate(asfloat(r0.wwww) / float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).xxxx);
                        r0.w = asuint((fxo_shader_fxo_precise_1525)).w;
                        precise float4 fxo_shader_fxo_precise_1823 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
                        r1.x = asuint((fxo_shader_fxo_precise_1823)).x;
                        precise float4 fxo_shader_fxo_precise_2035 = v0.xxyx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz;
                        r1.yz = asuint((fxo_shader_fxo_precise_2035)).yz;
                        precise float4 fxo_shader_fxo_precise_2197 = asfloat(r1.yyzy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
                        r1.yz = asuint((fxo_shader_fxo_precise_2197)).yz;
                        precise float4 fxo_shader_fxo_precise_2380 = asfloat(r1.yyzy) + float4(0.0f, -0.5f, -0.5f, 0.0f);
                        r1.yz = asuint((fxo_shader_fxo_precise_2380)).yz;
                        precise float4 fxo_shader_fxo_precise_2518 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2518)).w;
                        r1.w = asuint((log2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_2692 = asfloat(r1.wwww) * float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).xxxx;
                        r1.w = asuint((fxo_shader_fxo_precise_2692)).w;
                        r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_3025 = mad(asfloat(r1.wwww), float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).zzzz, float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).wwww);
                        r1.w = asuint((fxo_shader_fxo_precise_3025)).w;
                        precise float4 fxo_shader_fxo_precise_3497 = asfloat(r1.yyzy) / asfloat(r1.wwww);
                        r2.yz = asuint((fxo_shader_fxo_precise_3497)).yz;
                        r1.x = asuint((min(asfloat(r1.xxxx), float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).yyyy))).x;
                        precise float4 fxo_shader_fxo_precise_3849 = asfloat(r1.xxxx) * asfloat(r2.yyyy);
                        r2.x = asuint((fxo_shader_fxo_precise_3849)).x;
                        precise float4 fxo_shader_fxo_precise_3975 = asfloat(r2.xzxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                        r1.xy = asuint((fxo_shader_fxo_precise_3975)).xy;
                        r1.xyzw = asuint((tex2D(g_visTunnelObjectsSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((log2(asfloat(r1.wwww)))).x;
                        precise float4 fxo_shader_fxo_precise_4258 = asfloat(r1.xxxx) * float4(g_visTunnelObjectsParams.workingDistance, g_visTunnelObjectsParams.screenSpaceFactor, g_visTunnelObjectsParams.nearConeRadius, g_visTunnelObjectsParams.farConeRadius).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_4258)).x;
                        r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
                        r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
                        r1.y = asuint((max(float4(g_visTunnelObjectsParams.opacityPower, g_visTunnelObjectsParams.maxAspectRatio, g_visTunnelObjectsParams.minimumFade, asfloat(g_visTunnelObjectsParams.enabled)).zzzz, (0.1f).xxxx))).y;
                        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
                        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
                        precise float4 fxo_shader_fxo_precise_5015 = float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz * float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy;
                        r1.x = asuint((fxo_shader_fxo_precise_5015)).x;
                        r1.y = asuint((asfloat(uint4(asfloat(r1.xxxx))))).y;
                        r1.y = (r1.yyyy & (3u).xxxx).y;
                        r1.z = asuint((dot(fxo_icb_16[asuint((asfloat(r1.yyyy)).x)].xyxx.xy, v0.xyxx.xy).xxxx)).z;
                        r1.y = asuint((dot(fxo_icb_16[asuint((asfloat(r1.yyyy)).x)].zxzz.xy, v0.xyxx.xy).xxxx)).y;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r1.yyyy) * (0.5698403f).xxxx;
                        r1.y = asuint((fxo_shader_fxo_precise_5534)).y;
                        precise float4 fxo_shader_fxo_precise_5655 = mad(asfloat(r1.zzzz), (0.7548777f).xxxx, asfloat(r1.yyyy));
                        r1.y = asuint((fxo_shader_fxo_precise_5655)).y;
                        precise float4 fxo_shader_fxo_precise_5798 = mad(asfloat(r1.xxxx), (0.41421357f).xxxx, asfloat(r1.yyyy));
                        r1.x = asuint((fxo_shader_fxo_precise_5798)).x;
                        r1.x = asuint((frac(asfloat(r1.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_5992 = asfloat(r0.wwww) + (-asfloat(r1.xxxx));
                        r0.w = asuint((fxo_shader_fxo_precise_5992)).w;
                        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_6172 = asfloat(r0.wwww) * float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).yyyy;
                        r0.w = asuint((fxo_shader_fxo_precise_6172)).w;
                        r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                        r0.w = asuint((asfloat((asfloat(r0.wwww) >= (1e-04f).xxxx) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r0.wwww)).x) == 0u) {
                            discard;
                        }
                    }
                    precise float4 fxo_shader_fxo_precise_6619 = asfloat(r0.xyzx) * v2.xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_6619)).xyz;
                    precise float4 fxo_shader_fxo_precise_6732 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_6732)).w;
                    precise float4 fxo_shader_fxo_precise_6995 = asfloat(r0.wwww) * float4(asfloat(patternNumber), waveLen, g_ditherCoeff, asfloat((g_enableVisTunnel) ? 0xffffffffu : 0u)).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_6995)).w;
                    precise float4 fxo_shader_fxo_precise_7205 = asfloat(r0.wwww) * (1.5707963f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7205)).w;
                    r0.w = asuint((sin(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_7364 = asfloat(r0.wwww) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7364)).w;
                    precise float4 fxo_shader_fxo_precise_7477 = asfloat(r0.wwww) * (0.5f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_7477)).w;
                    precise float4 fxo_shader_fxo_precise_7590 = (-float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz) + (1.0f).xxxx;
                    r1.x = asuint((fxo_shader_fxo_precise_7590)).x;
                    precise float4 fxo_shader_fxo_precise_7762 = mad(asfloat(r1.xxxx), asfloat(r0.wwww), float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_7762)).w;
                    r1.x = asuint((trunc(float4(g_zeroPhaseLum, g_contrast, g_offsetBlack, g_offsetBlackFwd).yyyy))).x;
                    r0.w = asuint((log2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8109 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_8109)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_8274 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_8274)).xyz;
                    precise float4 fxo_shader_fxo_precise_8396 = asfloat(r0.xyzx) * float4(g_tint.x, g_tint.y, g_tint.z, g_tint.w).xyzx;
                    r0.xyz = asuint((fxo_shader_fxo_precise_8396)).xyz;
                }
            }
        }
    }
    r0.w = asuint((asuint(float4(speed, g_visibilityTunnelCompensation, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_13418 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_13418).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_11050 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_11050).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_13470 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_13470).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_11050 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_11050).xyz;
                }
            }
        }
        else {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_13115 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_13115).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_10752 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_10752).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_13117 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_13117).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_10752 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_10752).xyz;
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_9697 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_9697).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_9131 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_9131).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_9749 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_9749).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_9131 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_9131).xyz;
                }
            }
        }
        else {
            if (fxo_selection1 == 1) {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_9620 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_9620).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_8821 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_8821).xyz;
                }
            }
            else {
                if (fxo_selection0 == 1) {
                    precise float4 fxo_shader_fxo_precise_9622 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_9622).xyz;
                }
                else {
                    precise float4 fxo_shader_fxo_precise_8821 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    o0.xyz = (fxo_shader_fxo_precise_8821).xyz;
                }
            }
        }
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    float4 fxo_shader_fxo_cb_1[768];
    fxo_shader_fxo_cb_1[0] = float4(g_world[0].x, g_world[0].y, g_world[0].z, g_world[0].w);
    fxo_shader_fxo_cb_1[1] = float4(g_world[1].x, g_world[1].y, g_world[1].z, g_world[1].w);
    fxo_shader_fxo_cb_1[2] = float4(g_world[2].x, g_world[2].y, g_world[2].z, g_world[2].w);
    fxo_shader_fxo_cb_1[3] = float4(g_world[3].x, g_world[3].y, g_world[3].z, g_world[3].w);
    fxo_shader_fxo_cb_1[4] = float4(g_world[4].x, g_world[4].y, g_world[4].z, g_world[4].w);
    fxo_shader_fxo_cb_1[5] = float4(g_world[5].x, g_world[5].y, g_world[5].z, g_world[5].w);
    fxo_shader_fxo_cb_1[6] = float4(g_world[6].x, g_world[6].y, g_world[6].z, g_world[6].w);
    fxo_shader_fxo_cb_1[7] = float4(g_world[7].x, g_world[7].y, g_world[7].z, g_world[7].w);
    fxo_shader_fxo_cb_1[8] = float4(g_world[8].x, g_world[8].y, g_world[8].z, g_world[8].w);
    fxo_shader_fxo_cb_1[9] = float4(g_world[9].x, g_world[9].y, g_world[9].z, g_world[9].w);
    fxo_shader_fxo_cb_1[10] = float4(g_world[10].x, g_world[10].y, g_world[10].z, g_world[10].w);
    fxo_shader_fxo_cb_1[11] = float4(g_world[11].x, g_world[11].y, g_world[11].z, g_world[11].w);
    fxo_shader_fxo_cb_1[12] = float4(g_world[12].x, g_world[12].y, g_world[12].z, g_world[12].w);
    fxo_shader_fxo_cb_1[13] = float4(g_world[13].x, g_world[13].y, g_world[13].z, g_world[13].w);
    fxo_shader_fxo_cb_1[14] = float4(g_world[14].x, g_world[14].y, g_world[14].z, g_world[14].w);
    fxo_shader_fxo_cb_1[15] = float4(g_world[15].x, g_world[15].y, g_world[15].z, g_world[15].w);
    fxo_shader_fxo_cb_1[16] = float4(g_world[16].x, g_world[16].y, g_world[16].z, g_world[16].w);
    fxo_shader_fxo_cb_1[17] = float4(g_world[17].x, g_world[17].y, g_world[17].z, g_world[17].w);
    fxo_shader_fxo_cb_1[18] = float4(g_world[18].x, g_world[18].y, g_world[18].z, g_world[18].w);
    fxo_shader_fxo_cb_1[19] = float4(g_world[19].x, g_world[19].y, g_world[19].z, g_world[19].w);
    fxo_shader_fxo_cb_1[20] = float4(g_world[20].x, g_world[20].y, g_world[20].z, g_world[20].w);
    fxo_shader_fxo_cb_1[21] = float4(g_world[21].x, g_world[21].y, g_world[21].z, g_world[21].w);
    fxo_shader_fxo_cb_1[22] = float4(g_world[22].x, g_world[22].y, g_world[22].z, g_world[22].w);
    fxo_shader_fxo_cb_1[23] = float4(g_world[23].x, g_world[23].y, g_world[23].z, g_world[23].w);
    fxo_shader_fxo_cb_1[24] = float4(g_world[24].x, g_world[24].y, g_world[24].z, g_world[24].w);
    fxo_shader_fxo_cb_1[25] = float4(g_world[25].x, g_world[25].y, g_world[25].z, g_world[25].w);
    fxo_shader_fxo_cb_1[26] = float4(g_world[26].x, g_world[26].y, g_world[26].z, g_world[26].w);
    fxo_shader_fxo_cb_1[27] = float4(g_world[27].x, g_world[27].y, g_world[27].z, g_world[27].w);
    fxo_shader_fxo_cb_1[28] = float4(g_world[28].x, g_world[28].y, g_world[28].z, g_world[28].w);
    fxo_shader_fxo_cb_1[29] = float4(g_world[29].x, g_world[29].y, g_world[29].z, g_world[29].w);
    fxo_shader_fxo_cb_1[30] = float4(g_world[30].x, g_world[30].y, g_world[30].z, g_world[30].w);
    fxo_shader_fxo_cb_1[31] = float4(g_world[31].x, g_world[31].y, g_world[31].z, g_world[31].w);
    fxo_shader_fxo_cb_1[32] = float4(g_world[32].x, g_world[32].y, g_world[32].z, g_world[32].w);
    fxo_shader_fxo_cb_1[33] = float4(g_world[33].x, g_world[33].y, g_world[33].z, g_world[33].w);
    fxo_shader_fxo_cb_1[34] = float4(g_world[34].x, g_world[34].y, g_world[34].z, g_world[34].w);
    fxo_shader_fxo_cb_1[35] = float4(g_world[35].x, g_world[35].y, g_world[35].z, g_world[35].w);
    fxo_shader_fxo_cb_1[36] = float4(g_world[36].x, g_world[36].y, g_world[36].z, g_world[36].w);
    fxo_shader_fxo_cb_1[37] = float4(g_world[37].x, g_world[37].y, g_world[37].z, g_world[37].w);
    fxo_shader_fxo_cb_1[38] = float4(g_world[38].x, g_world[38].y, g_world[38].z, g_world[38].w);
    fxo_shader_fxo_cb_1[39] = float4(g_world[39].x, g_world[39].y, g_world[39].z, g_world[39].w);
    fxo_shader_fxo_cb_1[40] = float4(g_world[40].x, g_world[40].y, g_world[40].z, g_world[40].w);
    fxo_shader_fxo_cb_1[41] = float4(g_world[41].x, g_world[41].y, g_world[41].z, g_world[41].w);
    fxo_shader_fxo_cb_1[42] = float4(g_world[42].x, g_world[42].y, g_world[42].z, g_world[42].w);
    fxo_shader_fxo_cb_1[43] = float4(g_world[43].x, g_world[43].y, g_world[43].z, g_world[43].w);
    fxo_shader_fxo_cb_1[44] = float4(g_world[44].x, g_world[44].y, g_world[44].z, g_world[44].w);
    fxo_shader_fxo_cb_1[45] = float4(g_world[45].x, g_world[45].y, g_world[45].z, g_world[45].w);
    fxo_shader_fxo_cb_1[46] = float4(g_world[46].x, g_world[46].y, g_world[46].z, g_world[46].w);
    fxo_shader_fxo_cb_1[47] = float4(g_world[47].x, g_world[47].y, g_world[47].z, g_world[47].w);
    fxo_shader_fxo_cb_1[48] = float4(g_world[48].x, g_world[48].y, g_world[48].z, g_world[48].w);
    fxo_shader_fxo_cb_1[49] = float4(g_world[49].x, g_world[49].y, g_world[49].z, g_world[49].w);
    fxo_shader_fxo_cb_1[50] = float4(g_world[50].x, g_world[50].y, g_world[50].z, g_world[50].w);
    fxo_shader_fxo_cb_1[51] = float4(g_world[51].x, g_world[51].y, g_world[51].z, g_world[51].w);
    fxo_shader_fxo_cb_1[52] = float4(g_world[52].x, g_world[52].y, g_world[52].z, g_world[52].w);
    fxo_shader_fxo_cb_1[53] = float4(g_world[53].x, g_world[53].y, g_world[53].z, g_world[53].w);
    fxo_shader_fxo_cb_1[54] = float4(g_world[54].x, g_world[54].y, g_world[54].z, g_world[54].w);
    fxo_shader_fxo_cb_1[55] = float4(g_world[55].x, g_world[55].y, g_world[55].z, g_world[55].w);
    fxo_shader_fxo_cb_1[56] = float4(g_world[56].x, g_world[56].y, g_world[56].z, g_world[56].w);
    fxo_shader_fxo_cb_1[57] = float4(g_world[57].x, g_world[57].y, g_world[57].z, g_world[57].w);
    fxo_shader_fxo_cb_1[58] = float4(g_world[58].x, g_world[58].y, g_world[58].z, g_world[58].w);
    fxo_shader_fxo_cb_1[59] = float4(g_world[59].x, g_world[59].y, g_world[59].z, g_world[59].w);
    fxo_shader_fxo_cb_1[60] = float4(g_world[60].x, g_world[60].y, g_world[60].z, g_world[60].w);
    fxo_shader_fxo_cb_1[61] = float4(g_world[61].x, g_world[61].y, g_world[61].z, g_world[61].w);
    fxo_shader_fxo_cb_1[62] = float4(g_world[62].x, g_world[62].y, g_world[62].z, g_world[62].w);
    fxo_shader_fxo_cb_1[63] = float4(g_world[63].x, g_world[63].y, g_world[63].z, g_world[63].w);
    fxo_shader_fxo_cb_1[64] = float4(g_world[64].x, g_world[64].y, g_world[64].z, g_world[64].w);
    fxo_shader_fxo_cb_1[65] = float4(g_world[65].x, g_world[65].y, g_world[65].z, g_world[65].w);
    fxo_shader_fxo_cb_1[66] = float4(g_world[66].x, g_world[66].y, g_world[66].z, g_world[66].w);
    fxo_shader_fxo_cb_1[67] = float4(g_world[67].x, g_world[67].y, g_world[67].z, g_world[67].w);
    fxo_shader_fxo_cb_1[68] = float4(g_world[68].x, g_world[68].y, g_world[68].z, g_world[68].w);
    fxo_shader_fxo_cb_1[69] = float4(g_world[69].x, g_world[69].y, g_world[69].z, g_world[69].w);
    fxo_shader_fxo_cb_1[70] = float4(g_world[70].x, g_world[70].y, g_world[70].z, g_world[70].w);
    fxo_shader_fxo_cb_1[71] = float4(g_world[71].x, g_world[71].y, g_world[71].z, g_world[71].w);
    fxo_shader_fxo_cb_1[72] = float4(g_world[72].x, g_world[72].y, g_world[72].z, g_world[72].w);
    fxo_shader_fxo_cb_1[73] = float4(g_world[73].x, g_world[73].y, g_world[73].z, g_world[73].w);
    fxo_shader_fxo_cb_1[74] = float4(g_world[74].x, g_world[74].y, g_world[74].z, g_world[74].w);
    fxo_shader_fxo_cb_1[75] = float4(g_world[75].x, g_world[75].y, g_world[75].z, g_world[75].w);
    fxo_shader_fxo_cb_1[76] = float4(g_world[76].x, g_world[76].y, g_world[76].z, g_world[76].w);
    fxo_shader_fxo_cb_1[77] = float4(g_world[77].x, g_world[77].y, g_world[77].z, g_world[77].w);
    fxo_shader_fxo_cb_1[78] = float4(g_world[78].x, g_world[78].y, g_world[78].z, g_world[78].w);
    fxo_shader_fxo_cb_1[79] = float4(g_world[79].x, g_world[79].y, g_world[79].z, g_world[79].w);
    fxo_shader_fxo_cb_1[80] = float4(g_world[80].x, g_world[80].y, g_world[80].z, g_world[80].w);
    fxo_shader_fxo_cb_1[81] = float4(g_world[81].x, g_world[81].y, g_world[81].z, g_world[81].w);
    fxo_shader_fxo_cb_1[82] = float4(g_world[82].x, g_world[82].y, g_world[82].z, g_world[82].w);
    fxo_shader_fxo_cb_1[83] = float4(g_world[83].x, g_world[83].y, g_world[83].z, g_world[83].w);
    fxo_shader_fxo_cb_1[84] = float4(g_world[84].x, g_world[84].y, g_world[84].z, g_world[84].w);
    fxo_shader_fxo_cb_1[85] = float4(g_world[85].x, g_world[85].y, g_world[85].z, g_world[85].w);
    fxo_shader_fxo_cb_1[86] = float4(g_world[86].x, g_world[86].y, g_world[86].z, g_world[86].w);
    fxo_shader_fxo_cb_1[87] = float4(g_world[87].x, g_world[87].y, g_world[87].z, g_world[87].w);
    fxo_shader_fxo_cb_1[88] = float4(g_world[88].x, g_world[88].y, g_world[88].z, g_world[88].w);
    fxo_shader_fxo_cb_1[89] = float4(g_world[89].x, g_world[89].y, g_world[89].z, g_world[89].w);
    fxo_shader_fxo_cb_1[90] = float4(g_world[90].x, g_world[90].y, g_world[90].z, g_world[90].w);
    fxo_shader_fxo_cb_1[91] = float4(g_world[91].x, g_world[91].y, g_world[91].z, g_world[91].w);
    fxo_shader_fxo_cb_1[92] = float4(g_world[92].x, g_world[92].y, g_world[92].z, g_world[92].w);
    fxo_shader_fxo_cb_1[93] = float4(g_world[93].x, g_world[93].y, g_world[93].z, g_world[93].w);
    fxo_shader_fxo_cb_1[94] = float4(g_world[94].x, g_world[94].y, g_world[94].z, g_world[94].w);
    fxo_shader_fxo_cb_1[95] = float4(g_world[95].x, g_world[95].y, g_world[95].z, g_world[95].w);
    fxo_shader_fxo_cb_1[96] = float4(g_world[96].x, g_world[96].y, g_world[96].z, g_world[96].w);
    fxo_shader_fxo_cb_1[97] = float4(g_world[97].x, g_world[97].y, g_world[97].z, g_world[97].w);
    fxo_shader_fxo_cb_1[98] = float4(g_world[98].x, g_world[98].y, g_world[98].z, g_world[98].w);
    fxo_shader_fxo_cb_1[99] = float4(g_world[99].x, g_world[99].y, g_world[99].z, g_world[99].w);
    fxo_shader_fxo_cb_1[100] = float4(g_world[100].x, g_world[100].y, g_world[100].z, g_world[100].w);
    fxo_shader_fxo_cb_1[101] = float4(g_world[101].x, g_world[101].y, g_world[101].z, g_world[101].w);
    fxo_shader_fxo_cb_1[102] = float4(g_world[102].x, g_world[102].y, g_world[102].z, g_world[102].w);
    fxo_shader_fxo_cb_1[103] = float4(g_world[103].x, g_world[103].y, g_world[103].z, g_world[103].w);
    fxo_shader_fxo_cb_1[104] = float4(g_world[104].x, g_world[104].y, g_world[104].z, g_world[104].w);
    fxo_shader_fxo_cb_1[105] = float4(g_world[105].x, g_world[105].y, g_world[105].z, g_world[105].w);
    fxo_shader_fxo_cb_1[106] = float4(g_world[106].x, g_world[106].y, g_world[106].z, g_world[106].w);
    fxo_shader_fxo_cb_1[107] = float4(g_world[107].x, g_world[107].y, g_world[107].z, g_world[107].w);
    fxo_shader_fxo_cb_1[108] = float4(g_world[108].x, g_world[108].y, g_world[108].z, g_world[108].w);
    fxo_shader_fxo_cb_1[109] = float4(g_world[109].x, g_world[109].y, g_world[109].z, g_world[109].w);
    fxo_shader_fxo_cb_1[110] = float4(g_world[110].x, g_world[110].y, g_world[110].z, g_world[110].w);
    fxo_shader_fxo_cb_1[111] = float4(g_world[111].x, g_world[111].y, g_world[111].z, g_world[111].w);
    fxo_shader_fxo_cb_1[112] = float4(g_world[112].x, g_world[112].y, g_world[112].z, g_world[112].w);
    fxo_shader_fxo_cb_1[113] = float4(g_world[113].x, g_world[113].y, g_world[113].z, g_world[113].w);
    fxo_shader_fxo_cb_1[114] = float4(g_world[114].x, g_world[114].y, g_world[114].z, g_world[114].w);
    fxo_shader_fxo_cb_1[115] = float4(g_world[115].x, g_world[115].y, g_world[115].z, g_world[115].w);
    fxo_shader_fxo_cb_1[116] = float4(g_world[116].x, g_world[116].y, g_world[116].z, g_world[116].w);
    fxo_shader_fxo_cb_1[117] = float4(g_world[117].x, g_world[117].y, g_world[117].z, g_world[117].w);
    fxo_shader_fxo_cb_1[118] = float4(g_world[118].x, g_world[118].y, g_world[118].z, g_world[118].w);
    fxo_shader_fxo_cb_1[119] = float4(g_world[119].x, g_world[119].y, g_world[119].z, g_world[119].w);
    fxo_shader_fxo_cb_1[120] = float4(g_world[120].x, g_world[120].y, g_world[120].z, g_world[120].w);
    fxo_shader_fxo_cb_1[121] = float4(g_world[121].x, g_world[121].y, g_world[121].z, g_world[121].w);
    fxo_shader_fxo_cb_1[122] = float4(g_world[122].x, g_world[122].y, g_world[122].z, g_world[122].w);
    fxo_shader_fxo_cb_1[123] = float4(g_world[123].x, g_world[123].y, g_world[123].z, g_world[123].w);
    fxo_shader_fxo_cb_1[124] = float4(g_world[124].x, g_world[124].y, g_world[124].z, g_world[124].w);
    fxo_shader_fxo_cb_1[125] = float4(g_world[125].x, g_world[125].y, g_world[125].z, g_world[125].w);
    fxo_shader_fxo_cb_1[126] = float4(g_world[126].x, g_world[126].y, g_world[126].z, g_world[126].w);
    fxo_shader_fxo_cb_1[127] = float4(g_world[127].x, g_world[127].y, g_world[127].z, g_world[127].w);
    fxo_shader_fxo_cb_1[128] = float4(g_world[128].x, g_world[128].y, g_world[128].z, g_world[128].w);
    fxo_shader_fxo_cb_1[129] = float4(g_world[129].x, g_world[129].y, g_world[129].z, g_world[129].w);
    fxo_shader_fxo_cb_1[130] = float4(g_world[130].x, g_world[130].y, g_world[130].z, g_world[130].w);
    fxo_shader_fxo_cb_1[131] = float4(g_world[131].x, g_world[131].y, g_world[131].z, g_world[131].w);
    fxo_shader_fxo_cb_1[132] = float4(g_world[132].x, g_world[132].y, g_world[132].z, g_world[132].w);
    fxo_shader_fxo_cb_1[133] = float4(g_world[133].x, g_world[133].y, g_world[133].z, g_world[133].w);
    fxo_shader_fxo_cb_1[134] = float4(g_world[134].x, g_world[134].y, g_world[134].z, g_world[134].w);
    fxo_shader_fxo_cb_1[135] = float4(g_world[135].x, g_world[135].y, g_world[135].z, g_world[135].w);
    fxo_shader_fxo_cb_1[136] = float4(g_world[136].x, g_world[136].y, g_world[136].z, g_world[136].w);
    fxo_shader_fxo_cb_1[137] = float4(g_world[137].x, g_world[137].y, g_world[137].z, g_world[137].w);
    fxo_shader_fxo_cb_1[138] = float4(g_world[138].x, g_world[138].y, g_world[138].z, g_world[138].w);
    fxo_shader_fxo_cb_1[139] = float4(g_world[139].x, g_world[139].y, g_world[139].z, g_world[139].w);
    fxo_shader_fxo_cb_1[140] = float4(g_world[140].x, g_world[140].y, g_world[140].z, g_world[140].w);
    fxo_shader_fxo_cb_1[141] = float4(g_world[141].x, g_world[141].y, g_world[141].z, g_world[141].w);
    fxo_shader_fxo_cb_1[142] = float4(g_world[142].x, g_world[142].y, g_world[142].z, g_world[142].w);
    fxo_shader_fxo_cb_1[143] = float4(g_world[143].x, g_world[143].y, g_world[143].z, g_world[143].w);
    fxo_shader_fxo_cb_1[144] = float4(g_world[144].x, g_world[144].y, g_world[144].z, g_world[144].w);
    fxo_shader_fxo_cb_1[145] = float4(g_world[145].x, g_world[145].y, g_world[145].z, g_world[145].w);
    fxo_shader_fxo_cb_1[146] = float4(g_world[146].x, g_world[146].y, g_world[146].z, g_world[146].w);
    fxo_shader_fxo_cb_1[147] = float4(g_world[147].x, g_world[147].y, g_world[147].z, g_world[147].w);
    fxo_shader_fxo_cb_1[148] = float4(g_world[148].x, g_world[148].y, g_world[148].z, g_world[148].w);
    fxo_shader_fxo_cb_1[149] = float4(g_world[149].x, g_world[149].y, g_world[149].z, g_world[149].w);
    fxo_shader_fxo_cb_1[150] = float4(g_world[150].x, g_world[150].y, g_world[150].z, g_world[150].w);
    fxo_shader_fxo_cb_1[151] = float4(g_world[151].x, g_world[151].y, g_world[151].z, g_world[151].w);
    fxo_shader_fxo_cb_1[152] = float4(g_world[152].x, g_world[152].y, g_world[152].z, g_world[152].w);
    fxo_shader_fxo_cb_1[153] = float4(g_world[153].x, g_world[153].y, g_world[153].z, g_world[153].w);
    fxo_shader_fxo_cb_1[154] = float4(g_world[154].x, g_world[154].y, g_world[154].z, g_world[154].w);
    fxo_shader_fxo_cb_1[155] = float4(g_world[155].x, g_world[155].y, g_world[155].z, g_world[155].w);
    fxo_shader_fxo_cb_1[156] = float4(g_world[156].x, g_world[156].y, g_world[156].z, g_world[156].w);
    fxo_shader_fxo_cb_1[157] = float4(g_world[157].x, g_world[157].y, g_world[157].z, g_world[157].w);
    fxo_shader_fxo_cb_1[158] = float4(g_world[158].x, g_world[158].y, g_world[158].z, g_world[158].w);
    fxo_shader_fxo_cb_1[159] = float4(g_world[159].x, g_world[159].y, g_world[159].z, g_world[159].w);
    fxo_shader_fxo_cb_1[160] = float4(g_world[160].x, g_world[160].y, g_world[160].z, g_world[160].w);
    fxo_shader_fxo_cb_1[161] = float4(g_world[161].x, g_world[161].y, g_world[161].z, g_world[161].w);
    fxo_shader_fxo_cb_1[162] = float4(g_world[162].x, g_world[162].y, g_world[162].z, g_world[162].w);
    fxo_shader_fxo_cb_1[163] = float4(g_world[163].x, g_world[163].y, g_world[163].z, g_world[163].w);
    fxo_shader_fxo_cb_1[164] = float4(g_world[164].x, g_world[164].y, g_world[164].z, g_world[164].w);
    fxo_shader_fxo_cb_1[165] = float4(g_world[165].x, g_world[165].y, g_world[165].z, g_world[165].w);
    fxo_shader_fxo_cb_1[166] = float4(g_world[166].x, g_world[166].y, g_world[166].z, g_world[166].w);
    fxo_shader_fxo_cb_1[167] = float4(g_world[167].x, g_world[167].y, g_world[167].z, g_world[167].w);
    fxo_shader_fxo_cb_1[168] = float4(g_world[168].x, g_world[168].y, g_world[168].z, g_world[168].w);
    fxo_shader_fxo_cb_1[169] = float4(g_world[169].x, g_world[169].y, g_world[169].z, g_world[169].w);
    fxo_shader_fxo_cb_1[170] = float4(g_world[170].x, g_world[170].y, g_world[170].z, g_world[170].w);
    fxo_shader_fxo_cb_1[171] = float4(g_world[171].x, g_world[171].y, g_world[171].z, g_world[171].w);
    fxo_shader_fxo_cb_1[172] = float4(g_world[172].x, g_world[172].y, g_world[172].z, g_world[172].w);
    fxo_shader_fxo_cb_1[173] = float4(g_world[173].x, g_world[173].y, g_world[173].z, g_world[173].w);
    fxo_shader_fxo_cb_1[174] = float4(g_world[174].x, g_world[174].y, g_world[174].z, g_world[174].w);
    fxo_shader_fxo_cb_1[175] = float4(g_world[175].x, g_world[175].y, g_world[175].z, g_world[175].w);
    fxo_shader_fxo_cb_1[176] = float4(g_world[176].x, g_world[176].y, g_world[176].z, g_world[176].w);
    fxo_shader_fxo_cb_1[177] = float4(g_world[177].x, g_world[177].y, g_world[177].z, g_world[177].w);
    fxo_shader_fxo_cb_1[178] = float4(g_world[178].x, g_world[178].y, g_world[178].z, g_world[178].w);
    fxo_shader_fxo_cb_1[179] = float4(g_world[179].x, g_world[179].y, g_world[179].z, g_world[179].w);
    fxo_shader_fxo_cb_1[180] = float4(g_world[180].x, g_world[180].y, g_world[180].z, g_world[180].w);
    fxo_shader_fxo_cb_1[181] = float4(g_world[181].x, g_world[181].y, g_world[181].z, g_world[181].w);
    fxo_shader_fxo_cb_1[182] = float4(g_world[182].x, g_world[182].y, g_world[182].z, g_world[182].w);
    fxo_shader_fxo_cb_1[183] = float4(g_world[183].x, g_world[183].y, g_world[183].z, g_world[183].w);
    fxo_shader_fxo_cb_1[184] = float4(g_world[184].x, g_world[184].y, g_world[184].z, g_world[184].w);
    fxo_shader_fxo_cb_1[185] = float4(g_world[185].x, g_world[185].y, g_world[185].z, g_world[185].w);
    fxo_shader_fxo_cb_1[186] = float4(g_world[186].x, g_world[186].y, g_world[186].z, g_world[186].w);
    fxo_shader_fxo_cb_1[187] = float4(g_world[187].x, g_world[187].y, g_world[187].z, g_world[187].w);
    fxo_shader_fxo_cb_1[188] = float4(g_world[188].x, g_world[188].y, g_world[188].z, g_world[188].w);
    fxo_shader_fxo_cb_1[189] = float4(g_world[189].x, g_world[189].y, g_world[189].z, g_world[189].w);
    fxo_shader_fxo_cb_1[190] = float4(g_world[190].x, g_world[190].y, g_world[190].z, g_world[190].w);
    fxo_shader_fxo_cb_1[191] = float4(g_world[191].x, g_world[191].y, g_world[191].z, g_world[191].w);
    fxo_shader_fxo_cb_1[192] = float4(g_world[192].x, g_world[192].y, g_world[192].z, g_world[192].w);
    fxo_shader_fxo_cb_1[193] = float4(g_world[193].x, g_world[193].y, g_world[193].z, g_world[193].w);
    fxo_shader_fxo_cb_1[194] = float4(g_world[194].x, g_world[194].y, g_world[194].z, g_world[194].w);
    fxo_shader_fxo_cb_1[195] = float4(g_world[195].x, g_world[195].y, g_world[195].z, g_world[195].w);
    fxo_shader_fxo_cb_1[196] = float4(g_world[196].x, g_world[196].y, g_world[196].z, g_world[196].w);
    fxo_shader_fxo_cb_1[197] = float4(g_world[197].x, g_world[197].y, g_world[197].z, g_world[197].w);
    fxo_shader_fxo_cb_1[198] = float4(g_world[198].x, g_world[198].y, g_world[198].z, g_world[198].w);
    fxo_shader_fxo_cb_1[199] = float4(g_world[199].x, g_world[199].y, g_world[199].z, g_world[199].w);
    fxo_shader_fxo_cb_1[200] = float4(g_world[200].x, g_world[200].y, g_world[200].z, g_world[200].w);
    fxo_shader_fxo_cb_1[201] = float4(g_world[201].x, g_world[201].y, g_world[201].z, g_world[201].w);
    fxo_shader_fxo_cb_1[202] = float4(g_world[202].x, g_world[202].y, g_world[202].z, g_world[202].w);
    fxo_shader_fxo_cb_1[203] = float4(g_world[203].x, g_world[203].y, g_world[203].z, g_world[203].w);
    fxo_shader_fxo_cb_1[204] = float4(g_world[204].x, g_world[204].y, g_world[204].z, g_world[204].w);
    fxo_shader_fxo_cb_1[205] = float4(g_world[205].x, g_world[205].y, g_world[205].z, g_world[205].w);
    fxo_shader_fxo_cb_1[206] = float4(g_world[206].x, g_world[206].y, g_world[206].z, g_world[206].w);
    fxo_shader_fxo_cb_1[207] = float4(g_world[207].x, g_world[207].y, g_world[207].z, g_world[207].w);
    fxo_shader_fxo_cb_1[208] = float4(g_world[208].x, g_world[208].y, g_world[208].z, g_world[208].w);
    fxo_shader_fxo_cb_1[209] = float4(g_world[209].x, g_world[209].y, g_world[209].z, g_world[209].w);
    fxo_shader_fxo_cb_1[210] = float4(g_world[210].x, g_world[210].y, g_world[210].z, g_world[210].w);
    fxo_shader_fxo_cb_1[211] = float4(g_world[211].x, g_world[211].y, g_world[211].z, g_world[211].w);
    fxo_shader_fxo_cb_1[212] = float4(g_world[212].x, g_world[212].y, g_world[212].z, g_world[212].w);
    fxo_shader_fxo_cb_1[213] = float4(g_world[213].x, g_world[213].y, g_world[213].z, g_world[213].w);
    fxo_shader_fxo_cb_1[214] = float4(g_world[214].x, g_world[214].y, g_world[214].z, g_world[214].w);
    fxo_shader_fxo_cb_1[215] = float4(g_world[215].x, g_world[215].y, g_world[215].z, g_world[215].w);
    fxo_shader_fxo_cb_1[216] = float4(g_world[216].x, g_world[216].y, g_world[216].z, g_world[216].w);
    fxo_shader_fxo_cb_1[217] = float4(g_world[217].x, g_world[217].y, g_world[217].z, g_world[217].w);
    fxo_shader_fxo_cb_1[218] = float4(g_world[218].x, g_world[218].y, g_world[218].z, g_world[218].w);
    fxo_shader_fxo_cb_1[219] = float4(g_world[219].x, g_world[219].y, g_world[219].z, g_world[219].w);
    fxo_shader_fxo_cb_1[220] = float4(g_world[220].x, g_world[220].y, g_world[220].z, g_world[220].w);
    fxo_shader_fxo_cb_1[221] = float4(g_world[221].x, g_world[221].y, g_world[221].z, g_world[221].w);
    fxo_shader_fxo_cb_1[222] = float4(g_world[222].x, g_world[222].y, g_world[222].z, g_world[222].w);
    fxo_shader_fxo_cb_1[223] = float4(g_world[223].x, g_world[223].y, g_world[223].z, g_world[223].w);
    fxo_shader_fxo_cb_1[224] = float4(g_world[224].x, g_world[224].y, g_world[224].z, g_world[224].w);
    fxo_shader_fxo_cb_1[225] = float4(g_world[225].x, g_world[225].y, g_world[225].z, g_world[225].w);
    fxo_shader_fxo_cb_1[226] = float4(g_world[226].x, g_world[226].y, g_world[226].z, g_world[226].w);
    fxo_shader_fxo_cb_1[227] = float4(g_world[227].x, g_world[227].y, g_world[227].z, g_world[227].w);
    fxo_shader_fxo_cb_1[228] = float4(g_world[228].x, g_world[228].y, g_world[228].z, g_world[228].w);
    fxo_shader_fxo_cb_1[229] = float4(g_world[229].x, g_world[229].y, g_world[229].z, g_world[229].w);
    fxo_shader_fxo_cb_1[230] = float4(g_world[230].x, g_world[230].y, g_world[230].z, g_world[230].w);
    fxo_shader_fxo_cb_1[231] = float4(g_world[231].x, g_world[231].y, g_world[231].z, g_world[231].w);
    fxo_shader_fxo_cb_1[232] = float4(g_world[232].x, g_world[232].y, g_world[232].z, g_world[232].w);
    fxo_shader_fxo_cb_1[233] = float4(g_world[233].x, g_world[233].y, g_world[233].z, g_world[233].w);
    fxo_shader_fxo_cb_1[234] = float4(g_world[234].x, g_world[234].y, g_world[234].z, g_world[234].w);
    fxo_shader_fxo_cb_1[235] = float4(g_world[235].x, g_world[235].y, g_world[235].z, g_world[235].w);
    fxo_shader_fxo_cb_1[236] = float4(g_world[236].x, g_world[236].y, g_world[236].z, g_world[236].w);
    fxo_shader_fxo_cb_1[237] = float4(g_world[237].x, g_world[237].y, g_world[237].z, g_world[237].w);
    fxo_shader_fxo_cb_1[238] = float4(g_world[238].x, g_world[238].y, g_world[238].z, g_world[238].w);
    fxo_shader_fxo_cb_1[239] = float4(g_world[239].x, g_world[239].y, g_world[239].z, g_world[239].w);
    fxo_shader_fxo_cb_1[240] = float4(g_world[240].x, g_world[240].y, g_world[240].z, g_world[240].w);
    fxo_shader_fxo_cb_1[241] = float4(g_world[241].x, g_world[241].y, g_world[241].z, g_world[241].w);
    fxo_shader_fxo_cb_1[242] = float4(g_world[242].x, g_world[242].y, g_world[242].z, g_world[242].w);
    fxo_shader_fxo_cb_1[243] = float4(g_world[243].x, g_world[243].y, g_world[243].z, g_world[243].w);
    fxo_shader_fxo_cb_1[244] = float4(g_world[244].x, g_world[244].y, g_world[244].z, g_world[244].w);
    fxo_shader_fxo_cb_1[245] = float4(g_world[245].x, g_world[245].y, g_world[245].z, g_world[245].w);
    fxo_shader_fxo_cb_1[246] = float4(g_world[246].x, g_world[246].y, g_world[246].z, g_world[246].w);
    fxo_shader_fxo_cb_1[247] = float4(g_world[247].x, g_world[247].y, g_world[247].z, g_world[247].w);
    fxo_shader_fxo_cb_1[248] = float4(g_world[248].x, g_world[248].y, g_world[248].z, g_world[248].w);
    fxo_shader_fxo_cb_1[249] = float4(g_world[249].x, g_world[249].y, g_world[249].z, g_world[249].w);
    fxo_shader_fxo_cb_1[250] = float4(g_world[250].x, g_world[250].y, g_world[250].z, g_world[250].w);
    fxo_shader_fxo_cb_1[251] = float4(g_world[251].x, g_world[251].y, g_world[251].z, g_world[251].w);
    fxo_shader_fxo_cb_1[252] = float4(g_world[252].x, g_world[252].y, g_world[252].z, g_world[252].w);
    fxo_shader_fxo_cb_1[253] = float4(g_world[253].x, g_world[253].y, g_world[253].z, g_world[253].w);
    fxo_shader_fxo_cb_1[254] = float4(g_world[254].x, g_world[254].y, g_world[254].z, g_world[254].w);
    fxo_shader_fxo_cb_1[255] = float4(g_world[255].x, g_world[255].y, g_world[255].z, g_world[255].w);
    fxo_shader_fxo_cb_1[256] = float4(g_world[256].x, g_world[256].y, g_world[256].z, g_world[256].w);
    fxo_shader_fxo_cb_1[257] = float4(g_world[257].x, g_world[257].y, g_world[257].z, g_world[257].w);
    fxo_shader_fxo_cb_1[258] = float4(g_world[258].x, g_world[258].y, g_world[258].z, g_world[258].w);
    fxo_shader_fxo_cb_1[259] = float4(g_world[259].x, g_world[259].y, g_world[259].z, g_world[259].w);
    fxo_shader_fxo_cb_1[260] = float4(g_world[260].x, g_world[260].y, g_world[260].z, g_world[260].w);
    fxo_shader_fxo_cb_1[261] = float4(g_world[261].x, g_world[261].y, g_world[261].z, g_world[261].w);
    fxo_shader_fxo_cb_1[262] = float4(g_world[262].x, g_world[262].y, g_world[262].z, g_world[262].w);
    fxo_shader_fxo_cb_1[263] = float4(g_world[263].x, g_world[263].y, g_world[263].z, g_world[263].w);
    fxo_shader_fxo_cb_1[264] = float4(g_world[264].x, g_world[264].y, g_world[264].z, g_world[264].w);
    fxo_shader_fxo_cb_1[265] = float4(g_world[265].x, g_world[265].y, g_world[265].z, g_world[265].w);
    fxo_shader_fxo_cb_1[266] = float4(g_world[266].x, g_world[266].y, g_world[266].z, g_world[266].w);
    fxo_shader_fxo_cb_1[267] = float4(g_world[267].x, g_world[267].y, g_world[267].z, g_world[267].w);
    fxo_shader_fxo_cb_1[268] = float4(g_world[268].x, g_world[268].y, g_world[268].z, g_world[268].w);
    fxo_shader_fxo_cb_1[269] = float4(g_world[269].x, g_world[269].y, g_world[269].z, g_world[269].w);
    fxo_shader_fxo_cb_1[270] = float4(g_world[270].x, g_world[270].y, g_world[270].z, g_world[270].w);
    fxo_shader_fxo_cb_1[271] = float4(g_world[271].x, g_world[271].y, g_world[271].z, g_world[271].w);
    fxo_shader_fxo_cb_1[272] = float4(g_world[272].x, g_world[272].y, g_world[272].z, g_world[272].w);
    fxo_shader_fxo_cb_1[273] = float4(g_world[273].x, g_world[273].y, g_world[273].z, g_world[273].w);
    fxo_shader_fxo_cb_1[274] = float4(g_world[274].x, g_world[274].y, g_world[274].z, g_world[274].w);
    fxo_shader_fxo_cb_1[275] = float4(g_world[275].x, g_world[275].y, g_world[275].z, g_world[275].w);
    fxo_shader_fxo_cb_1[276] = float4(g_world[276].x, g_world[276].y, g_world[276].z, g_world[276].w);
    fxo_shader_fxo_cb_1[277] = float4(g_world[277].x, g_world[277].y, g_world[277].z, g_world[277].w);
    fxo_shader_fxo_cb_1[278] = float4(g_world[278].x, g_world[278].y, g_world[278].z, g_world[278].w);
    fxo_shader_fxo_cb_1[279] = float4(g_world[279].x, g_world[279].y, g_world[279].z, g_world[279].w);
    fxo_shader_fxo_cb_1[280] = float4(g_world[280].x, g_world[280].y, g_world[280].z, g_world[280].w);
    fxo_shader_fxo_cb_1[281] = float4(g_world[281].x, g_world[281].y, g_world[281].z, g_world[281].w);
    fxo_shader_fxo_cb_1[282] = float4(g_world[282].x, g_world[282].y, g_world[282].z, g_world[282].w);
    fxo_shader_fxo_cb_1[283] = float4(g_world[283].x, g_world[283].y, g_world[283].z, g_world[283].w);
    fxo_shader_fxo_cb_1[284] = float4(g_world[284].x, g_world[284].y, g_world[284].z, g_world[284].w);
    fxo_shader_fxo_cb_1[285] = float4(g_world[285].x, g_world[285].y, g_world[285].z, g_world[285].w);
    fxo_shader_fxo_cb_1[286] = float4(g_world[286].x, g_world[286].y, g_world[286].z, g_world[286].w);
    fxo_shader_fxo_cb_1[287] = float4(g_world[287].x, g_world[287].y, g_world[287].z, g_world[287].w);
    fxo_shader_fxo_cb_1[288] = float4(g_world[288].x, g_world[288].y, g_world[288].z, g_world[288].w);
    fxo_shader_fxo_cb_1[289] = float4(g_world[289].x, g_world[289].y, g_world[289].z, g_world[289].w);
    fxo_shader_fxo_cb_1[290] = float4(g_world[290].x, g_world[290].y, g_world[290].z, g_world[290].w);
    fxo_shader_fxo_cb_1[291] = float4(g_world[291].x, g_world[291].y, g_world[291].z, g_world[291].w);
    fxo_shader_fxo_cb_1[292] = float4(g_world[292].x, g_world[292].y, g_world[292].z, g_world[292].w);
    fxo_shader_fxo_cb_1[293] = float4(g_world[293].x, g_world[293].y, g_world[293].z, g_world[293].w);
    fxo_shader_fxo_cb_1[294] = float4(g_world[294].x, g_world[294].y, g_world[294].z, g_world[294].w);
    fxo_shader_fxo_cb_1[295] = float4(g_world[295].x, g_world[295].y, g_world[295].z, g_world[295].w);
    fxo_shader_fxo_cb_1[296] = float4(g_world[296].x, g_world[296].y, g_world[296].z, g_world[296].w);
    fxo_shader_fxo_cb_1[297] = float4(g_world[297].x, g_world[297].y, g_world[297].z, g_world[297].w);
    fxo_shader_fxo_cb_1[298] = float4(g_world[298].x, g_world[298].y, g_world[298].z, g_world[298].w);
    fxo_shader_fxo_cb_1[299] = float4(g_world[299].x, g_world[299].y, g_world[299].z, g_world[299].w);
    fxo_shader_fxo_cb_1[300] = float4(g_world[300].x, g_world[300].y, g_world[300].z, g_world[300].w);
    fxo_shader_fxo_cb_1[301] = float4(g_world[301].x, g_world[301].y, g_world[301].z, g_world[301].w);
    fxo_shader_fxo_cb_1[302] = float4(g_world[302].x, g_world[302].y, g_world[302].z, g_world[302].w);
    fxo_shader_fxo_cb_1[303] = float4(g_world[303].x, g_world[303].y, g_world[303].z, g_world[303].w);
    fxo_shader_fxo_cb_1[304] = float4(g_world[304].x, g_world[304].y, g_world[304].z, g_world[304].w);
    fxo_shader_fxo_cb_1[305] = float4(g_world[305].x, g_world[305].y, g_world[305].z, g_world[305].w);
    fxo_shader_fxo_cb_1[306] = float4(g_world[306].x, g_world[306].y, g_world[306].z, g_world[306].w);
    fxo_shader_fxo_cb_1[307] = float4(g_world[307].x, g_world[307].y, g_world[307].z, g_world[307].w);
    fxo_shader_fxo_cb_1[308] = float4(g_world[308].x, g_world[308].y, g_world[308].z, g_world[308].w);
    fxo_shader_fxo_cb_1[309] = float4(g_world[309].x, g_world[309].y, g_world[309].z, g_world[309].w);
    fxo_shader_fxo_cb_1[310] = float4(g_world[310].x, g_world[310].y, g_world[310].z, g_world[310].w);
    fxo_shader_fxo_cb_1[311] = float4(g_world[311].x, g_world[311].y, g_world[311].z, g_world[311].w);
    fxo_shader_fxo_cb_1[312] = float4(g_world[312].x, g_world[312].y, g_world[312].z, g_world[312].w);
    fxo_shader_fxo_cb_1[313] = float4(g_world[313].x, g_world[313].y, g_world[313].z, g_world[313].w);
    fxo_shader_fxo_cb_1[314] = float4(g_world[314].x, g_world[314].y, g_world[314].z, g_world[314].w);
    fxo_shader_fxo_cb_1[315] = float4(g_world[315].x, g_world[315].y, g_world[315].z, g_world[315].w);
    fxo_shader_fxo_cb_1[316] = float4(g_world[316].x, g_world[316].y, g_world[316].z, g_world[316].w);
    fxo_shader_fxo_cb_1[317] = float4(g_world[317].x, g_world[317].y, g_world[317].z, g_world[317].w);
    fxo_shader_fxo_cb_1[318] = float4(g_world[318].x, g_world[318].y, g_world[318].z, g_world[318].w);
    fxo_shader_fxo_cb_1[319] = float4(g_world[319].x, g_world[319].y, g_world[319].z, g_world[319].w);
    fxo_shader_fxo_cb_1[320] = float4(g_world[320].x, g_world[320].y, g_world[320].z, g_world[320].w);
    fxo_shader_fxo_cb_1[321] = float4(g_world[321].x, g_world[321].y, g_world[321].z, g_world[321].w);
    fxo_shader_fxo_cb_1[322] = float4(g_world[322].x, g_world[322].y, g_world[322].z, g_world[322].w);
    fxo_shader_fxo_cb_1[323] = float4(g_world[323].x, g_world[323].y, g_world[323].z, g_world[323].w);
    fxo_shader_fxo_cb_1[324] = float4(g_world[324].x, g_world[324].y, g_world[324].z, g_world[324].w);
    fxo_shader_fxo_cb_1[325] = float4(g_world[325].x, g_world[325].y, g_world[325].z, g_world[325].w);
    fxo_shader_fxo_cb_1[326] = float4(g_world[326].x, g_world[326].y, g_world[326].z, g_world[326].w);
    fxo_shader_fxo_cb_1[327] = float4(g_world[327].x, g_world[327].y, g_world[327].z, g_world[327].w);
    fxo_shader_fxo_cb_1[328] = float4(g_world[328].x, g_world[328].y, g_world[328].z, g_world[328].w);
    fxo_shader_fxo_cb_1[329] = float4(g_world[329].x, g_world[329].y, g_world[329].z, g_world[329].w);
    fxo_shader_fxo_cb_1[330] = float4(g_world[330].x, g_world[330].y, g_world[330].z, g_world[330].w);
    fxo_shader_fxo_cb_1[331] = float4(g_world[331].x, g_world[331].y, g_world[331].z, g_world[331].w);
    fxo_shader_fxo_cb_1[332] = float4(g_world[332].x, g_world[332].y, g_world[332].z, g_world[332].w);
    fxo_shader_fxo_cb_1[333] = float4(g_world[333].x, g_world[333].y, g_world[333].z, g_world[333].w);
    fxo_shader_fxo_cb_1[334] = float4(g_world[334].x, g_world[334].y, g_world[334].z, g_world[334].w);
    fxo_shader_fxo_cb_1[335] = float4(g_world[335].x, g_world[335].y, g_world[335].z, g_world[335].w);
    fxo_shader_fxo_cb_1[336] = float4(g_world[336].x, g_world[336].y, g_world[336].z, g_world[336].w);
    fxo_shader_fxo_cb_1[337] = float4(g_world[337].x, g_world[337].y, g_world[337].z, g_world[337].w);
    fxo_shader_fxo_cb_1[338] = float4(g_world[338].x, g_world[338].y, g_world[338].z, g_world[338].w);
    fxo_shader_fxo_cb_1[339] = float4(g_world[339].x, g_world[339].y, g_world[339].z, g_world[339].w);
    fxo_shader_fxo_cb_1[340] = float4(g_world[340].x, g_world[340].y, g_world[340].z, g_world[340].w);
    fxo_shader_fxo_cb_1[341] = float4(g_world[341].x, g_world[341].y, g_world[341].z, g_world[341].w);
    fxo_shader_fxo_cb_1[342] = float4(g_world[342].x, g_world[342].y, g_world[342].z, g_world[342].w);
    fxo_shader_fxo_cb_1[343] = float4(g_world[343].x, g_world[343].y, g_world[343].z, g_world[343].w);
    fxo_shader_fxo_cb_1[344] = float4(g_world[344].x, g_world[344].y, g_world[344].z, g_world[344].w);
    fxo_shader_fxo_cb_1[345] = float4(g_world[345].x, g_world[345].y, g_world[345].z, g_world[345].w);
    fxo_shader_fxo_cb_1[346] = float4(g_world[346].x, g_world[346].y, g_world[346].z, g_world[346].w);
    fxo_shader_fxo_cb_1[347] = float4(g_world[347].x, g_world[347].y, g_world[347].z, g_world[347].w);
    fxo_shader_fxo_cb_1[348] = float4(g_world[348].x, g_world[348].y, g_world[348].z, g_world[348].w);
    fxo_shader_fxo_cb_1[349] = float4(g_world[349].x, g_world[349].y, g_world[349].z, g_world[349].w);
    fxo_shader_fxo_cb_1[350] = float4(g_world[350].x, g_world[350].y, g_world[350].z, g_world[350].w);
    fxo_shader_fxo_cb_1[351] = float4(g_world[351].x, g_world[351].y, g_world[351].z, g_world[351].w);
    fxo_shader_fxo_cb_1[352] = float4(g_world[352].x, g_world[352].y, g_world[352].z, g_world[352].w);
    fxo_shader_fxo_cb_1[353] = float4(g_world[353].x, g_world[353].y, g_world[353].z, g_world[353].w);
    fxo_shader_fxo_cb_1[354] = float4(g_world[354].x, g_world[354].y, g_world[354].z, g_world[354].w);
    fxo_shader_fxo_cb_1[355] = float4(g_world[355].x, g_world[355].y, g_world[355].z, g_world[355].w);
    fxo_shader_fxo_cb_1[356] = float4(g_world[356].x, g_world[356].y, g_world[356].z, g_world[356].w);
    fxo_shader_fxo_cb_1[357] = float4(g_world[357].x, g_world[357].y, g_world[357].z, g_world[357].w);
    fxo_shader_fxo_cb_1[358] = float4(g_world[358].x, g_world[358].y, g_world[358].z, g_world[358].w);
    fxo_shader_fxo_cb_1[359] = float4(g_world[359].x, g_world[359].y, g_world[359].z, g_world[359].w);
    fxo_shader_fxo_cb_1[360] = float4(g_world[360].x, g_world[360].y, g_world[360].z, g_world[360].w);
    fxo_shader_fxo_cb_1[361] = float4(g_world[361].x, g_world[361].y, g_world[361].z, g_world[361].w);
    fxo_shader_fxo_cb_1[362] = float4(g_world[362].x, g_world[362].y, g_world[362].z, g_world[362].w);
    fxo_shader_fxo_cb_1[363] = float4(g_world[363].x, g_world[363].y, g_world[363].z, g_world[363].w);
    fxo_shader_fxo_cb_1[364] = float4(g_world[364].x, g_world[364].y, g_world[364].z, g_world[364].w);
    fxo_shader_fxo_cb_1[365] = float4(g_world[365].x, g_world[365].y, g_world[365].z, g_world[365].w);
    fxo_shader_fxo_cb_1[366] = float4(g_world[366].x, g_world[366].y, g_world[366].z, g_world[366].w);
    fxo_shader_fxo_cb_1[367] = float4(g_world[367].x, g_world[367].y, g_world[367].z, g_world[367].w);
    fxo_shader_fxo_cb_1[368] = float4(g_world[368].x, g_world[368].y, g_world[368].z, g_world[368].w);
    fxo_shader_fxo_cb_1[369] = float4(g_world[369].x, g_world[369].y, g_world[369].z, g_world[369].w);
    fxo_shader_fxo_cb_1[370] = float4(g_world[370].x, g_world[370].y, g_world[370].z, g_world[370].w);
    fxo_shader_fxo_cb_1[371] = float4(g_world[371].x, g_world[371].y, g_world[371].z, g_world[371].w);
    fxo_shader_fxo_cb_1[372] = float4(g_world[372].x, g_world[372].y, g_world[372].z, g_world[372].w);
    fxo_shader_fxo_cb_1[373] = float4(g_world[373].x, g_world[373].y, g_world[373].z, g_world[373].w);
    fxo_shader_fxo_cb_1[374] = float4(g_world[374].x, g_world[374].y, g_world[374].z, g_world[374].w);
    fxo_shader_fxo_cb_1[375] = float4(g_world[375].x, g_world[375].y, g_world[375].z, g_world[375].w);
    fxo_shader_fxo_cb_1[376] = float4(g_world[376].x, g_world[376].y, g_world[376].z, g_world[376].w);
    fxo_shader_fxo_cb_1[377] = float4(g_world[377].x, g_world[377].y, g_world[377].z, g_world[377].w);
    fxo_shader_fxo_cb_1[378] = float4(g_world[378].x, g_world[378].y, g_world[378].z, g_world[378].w);
    fxo_shader_fxo_cb_1[379] = float4(g_world[379].x, g_world[379].y, g_world[379].z, g_world[379].w);
    fxo_shader_fxo_cb_1[380] = float4(g_world[380].x, g_world[380].y, g_world[380].z, g_world[380].w);
    fxo_shader_fxo_cb_1[381] = float4(g_world[381].x, g_world[381].y, g_world[381].z, g_world[381].w);
    fxo_shader_fxo_cb_1[382] = float4(g_world[382].x, g_world[382].y, g_world[382].z, g_world[382].w);
    fxo_shader_fxo_cb_1[383] = float4(g_world[383].x, g_world[383].y, g_world[383].z, g_world[383].w);
    fxo_shader_fxo_cb_1[384] = float4(g_world[384].x, g_world[384].y, g_world[384].z, g_world[384].w);
    fxo_shader_fxo_cb_1[385] = float4(g_world[385].x, g_world[385].y, g_world[385].z, g_world[385].w);
    fxo_shader_fxo_cb_1[386] = float4(g_world[386].x, g_world[386].y, g_world[386].z, g_world[386].w);
    fxo_shader_fxo_cb_1[387] = float4(g_world[387].x, g_world[387].y, g_world[387].z, g_world[387].w);
    fxo_shader_fxo_cb_1[388] = float4(g_world[388].x, g_world[388].y, g_world[388].z, g_world[388].w);
    fxo_shader_fxo_cb_1[389] = float4(g_world[389].x, g_world[389].y, g_world[389].z, g_world[389].w);
    fxo_shader_fxo_cb_1[390] = float4(g_world[390].x, g_world[390].y, g_world[390].z, g_world[390].w);
    fxo_shader_fxo_cb_1[391] = float4(g_world[391].x, g_world[391].y, g_world[391].z, g_world[391].w);
    fxo_shader_fxo_cb_1[392] = float4(g_world[392].x, g_world[392].y, g_world[392].z, g_world[392].w);
    fxo_shader_fxo_cb_1[393] = float4(g_world[393].x, g_world[393].y, g_world[393].z, g_world[393].w);
    fxo_shader_fxo_cb_1[394] = float4(g_world[394].x, g_world[394].y, g_world[394].z, g_world[394].w);
    fxo_shader_fxo_cb_1[395] = float4(g_world[395].x, g_world[395].y, g_world[395].z, g_world[395].w);
    fxo_shader_fxo_cb_1[396] = float4(g_world[396].x, g_world[396].y, g_world[396].z, g_world[396].w);
    fxo_shader_fxo_cb_1[397] = float4(g_world[397].x, g_world[397].y, g_world[397].z, g_world[397].w);
    fxo_shader_fxo_cb_1[398] = float4(g_world[398].x, g_world[398].y, g_world[398].z, g_world[398].w);
    fxo_shader_fxo_cb_1[399] = float4(g_world[399].x, g_world[399].y, g_world[399].z, g_world[399].w);
    fxo_shader_fxo_cb_1[400] = float4(g_world[400].x, g_world[400].y, g_world[400].z, g_world[400].w);
    fxo_shader_fxo_cb_1[401] = float4(g_world[401].x, g_world[401].y, g_world[401].z, g_world[401].w);
    fxo_shader_fxo_cb_1[402] = float4(g_world[402].x, g_world[402].y, g_world[402].z, g_world[402].w);
    fxo_shader_fxo_cb_1[403] = float4(g_world[403].x, g_world[403].y, g_world[403].z, g_world[403].w);
    fxo_shader_fxo_cb_1[404] = float4(g_world[404].x, g_world[404].y, g_world[404].z, g_world[404].w);
    fxo_shader_fxo_cb_1[405] = float4(g_world[405].x, g_world[405].y, g_world[405].z, g_world[405].w);
    fxo_shader_fxo_cb_1[406] = float4(g_world[406].x, g_world[406].y, g_world[406].z, g_world[406].w);
    fxo_shader_fxo_cb_1[407] = float4(g_world[407].x, g_world[407].y, g_world[407].z, g_world[407].w);
    fxo_shader_fxo_cb_1[408] = float4(g_world[408].x, g_world[408].y, g_world[408].z, g_world[408].w);
    fxo_shader_fxo_cb_1[409] = float4(g_world[409].x, g_world[409].y, g_world[409].z, g_world[409].w);
    fxo_shader_fxo_cb_1[410] = float4(g_world[410].x, g_world[410].y, g_world[410].z, g_world[410].w);
    fxo_shader_fxo_cb_1[411] = float4(g_world[411].x, g_world[411].y, g_world[411].z, g_world[411].w);
    fxo_shader_fxo_cb_1[412] = float4(g_world[412].x, g_world[412].y, g_world[412].z, g_world[412].w);
    fxo_shader_fxo_cb_1[413] = float4(g_world[413].x, g_world[413].y, g_world[413].z, g_world[413].w);
    fxo_shader_fxo_cb_1[414] = float4(g_world[414].x, g_world[414].y, g_world[414].z, g_world[414].w);
    fxo_shader_fxo_cb_1[415] = float4(g_world[415].x, g_world[415].y, g_world[415].z, g_world[415].w);
    fxo_shader_fxo_cb_1[416] = float4(g_world[416].x, g_world[416].y, g_world[416].z, g_world[416].w);
    fxo_shader_fxo_cb_1[417] = float4(g_world[417].x, g_world[417].y, g_world[417].z, g_world[417].w);
    fxo_shader_fxo_cb_1[418] = float4(g_world[418].x, g_world[418].y, g_world[418].z, g_world[418].w);
    fxo_shader_fxo_cb_1[419] = float4(g_world[419].x, g_world[419].y, g_world[419].z, g_world[419].w);
    fxo_shader_fxo_cb_1[420] = float4(g_world[420].x, g_world[420].y, g_world[420].z, g_world[420].w);
    fxo_shader_fxo_cb_1[421] = float4(g_world[421].x, g_world[421].y, g_world[421].z, g_world[421].w);
    fxo_shader_fxo_cb_1[422] = float4(g_world[422].x, g_world[422].y, g_world[422].z, g_world[422].w);
    fxo_shader_fxo_cb_1[423] = float4(g_world[423].x, g_world[423].y, g_world[423].z, g_world[423].w);
    fxo_shader_fxo_cb_1[424] = float4(g_world[424].x, g_world[424].y, g_world[424].z, g_world[424].w);
    fxo_shader_fxo_cb_1[425] = float4(g_world[425].x, g_world[425].y, g_world[425].z, g_world[425].w);
    fxo_shader_fxo_cb_1[426] = float4(g_world[426].x, g_world[426].y, g_world[426].z, g_world[426].w);
    fxo_shader_fxo_cb_1[427] = float4(g_world[427].x, g_world[427].y, g_world[427].z, g_world[427].w);
    fxo_shader_fxo_cb_1[428] = float4(g_world[428].x, g_world[428].y, g_world[428].z, g_world[428].w);
    fxo_shader_fxo_cb_1[429] = float4(g_world[429].x, g_world[429].y, g_world[429].z, g_world[429].w);
    fxo_shader_fxo_cb_1[430] = float4(g_world[430].x, g_world[430].y, g_world[430].z, g_world[430].w);
    fxo_shader_fxo_cb_1[431] = float4(g_world[431].x, g_world[431].y, g_world[431].z, g_world[431].w);
    fxo_shader_fxo_cb_1[432] = float4(g_world[432].x, g_world[432].y, g_world[432].z, g_world[432].w);
    fxo_shader_fxo_cb_1[433] = float4(g_world[433].x, g_world[433].y, g_world[433].z, g_world[433].w);
    fxo_shader_fxo_cb_1[434] = float4(g_world[434].x, g_world[434].y, g_world[434].z, g_world[434].w);
    fxo_shader_fxo_cb_1[435] = float4(g_world[435].x, g_world[435].y, g_world[435].z, g_world[435].w);
    fxo_shader_fxo_cb_1[436] = float4(g_world[436].x, g_world[436].y, g_world[436].z, g_world[436].w);
    fxo_shader_fxo_cb_1[437] = float4(g_world[437].x, g_world[437].y, g_world[437].z, g_world[437].w);
    fxo_shader_fxo_cb_1[438] = float4(g_world[438].x, g_world[438].y, g_world[438].z, g_world[438].w);
    fxo_shader_fxo_cb_1[439] = float4(g_world[439].x, g_world[439].y, g_world[439].z, g_world[439].w);
    fxo_shader_fxo_cb_1[440] = float4(g_world[440].x, g_world[440].y, g_world[440].z, g_world[440].w);
    fxo_shader_fxo_cb_1[441] = float4(g_world[441].x, g_world[441].y, g_world[441].z, g_world[441].w);
    fxo_shader_fxo_cb_1[442] = float4(g_world[442].x, g_world[442].y, g_world[442].z, g_world[442].w);
    fxo_shader_fxo_cb_1[443] = float4(g_world[443].x, g_world[443].y, g_world[443].z, g_world[443].w);
    fxo_shader_fxo_cb_1[444] = float4(g_world[444].x, g_world[444].y, g_world[444].z, g_world[444].w);
    fxo_shader_fxo_cb_1[445] = float4(g_world[445].x, g_world[445].y, g_world[445].z, g_world[445].w);
    fxo_shader_fxo_cb_1[446] = float4(g_world[446].x, g_world[446].y, g_world[446].z, g_world[446].w);
    fxo_shader_fxo_cb_1[447] = float4(g_world[447].x, g_world[447].y, g_world[447].z, g_world[447].w);
    fxo_shader_fxo_cb_1[448] = float4(g_world[448].x, g_world[448].y, g_world[448].z, g_world[448].w);
    fxo_shader_fxo_cb_1[449] = float4(g_world[449].x, g_world[449].y, g_world[449].z, g_world[449].w);
    fxo_shader_fxo_cb_1[450] = float4(g_world[450].x, g_world[450].y, g_world[450].z, g_world[450].w);
    fxo_shader_fxo_cb_1[451] = float4(g_world[451].x, g_world[451].y, g_world[451].z, g_world[451].w);
    fxo_shader_fxo_cb_1[452] = float4(g_world[452].x, g_world[452].y, g_world[452].z, g_world[452].w);
    fxo_shader_fxo_cb_1[453] = float4(g_world[453].x, g_world[453].y, g_world[453].z, g_world[453].w);
    fxo_shader_fxo_cb_1[454] = float4(g_world[454].x, g_world[454].y, g_world[454].z, g_world[454].w);
    fxo_shader_fxo_cb_1[455] = float4(g_world[455].x, g_world[455].y, g_world[455].z, g_world[455].w);
    fxo_shader_fxo_cb_1[456] = float4(g_world[456].x, g_world[456].y, g_world[456].z, g_world[456].w);
    fxo_shader_fxo_cb_1[457] = float4(g_world[457].x, g_world[457].y, g_world[457].z, g_world[457].w);
    fxo_shader_fxo_cb_1[458] = float4(g_world[458].x, g_world[458].y, g_world[458].z, g_world[458].w);
    fxo_shader_fxo_cb_1[459] = float4(g_world[459].x, g_world[459].y, g_world[459].z, g_world[459].w);
    fxo_shader_fxo_cb_1[460] = float4(g_world[460].x, g_world[460].y, g_world[460].z, g_world[460].w);
    fxo_shader_fxo_cb_1[461] = float4(g_world[461].x, g_world[461].y, g_world[461].z, g_world[461].w);
    fxo_shader_fxo_cb_1[462] = float4(g_world[462].x, g_world[462].y, g_world[462].z, g_world[462].w);
    fxo_shader_fxo_cb_1[463] = float4(g_world[463].x, g_world[463].y, g_world[463].z, g_world[463].w);
    fxo_shader_fxo_cb_1[464] = float4(g_world[464].x, g_world[464].y, g_world[464].z, g_world[464].w);
    fxo_shader_fxo_cb_1[465] = float4(g_world[465].x, g_world[465].y, g_world[465].z, g_world[465].w);
    fxo_shader_fxo_cb_1[466] = float4(g_world[466].x, g_world[466].y, g_world[466].z, g_world[466].w);
    fxo_shader_fxo_cb_1[467] = float4(g_world[467].x, g_world[467].y, g_world[467].z, g_world[467].w);
    fxo_shader_fxo_cb_1[468] = float4(g_world[468].x, g_world[468].y, g_world[468].z, g_world[468].w);
    fxo_shader_fxo_cb_1[469] = float4(g_world[469].x, g_world[469].y, g_world[469].z, g_world[469].w);
    fxo_shader_fxo_cb_1[470] = float4(g_world[470].x, g_world[470].y, g_world[470].z, g_world[470].w);
    fxo_shader_fxo_cb_1[471] = float4(g_world[471].x, g_world[471].y, g_world[471].z, g_world[471].w);
    fxo_shader_fxo_cb_1[472] = float4(g_world[472].x, g_world[472].y, g_world[472].z, g_world[472].w);
    fxo_shader_fxo_cb_1[473] = float4(g_world[473].x, g_world[473].y, g_world[473].z, g_world[473].w);
    fxo_shader_fxo_cb_1[474] = float4(g_world[474].x, g_world[474].y, g_world[474].z, g_world[474].w);
    fxo_shader_fxo_cb_1[475] = float4(g_world[475].x, g_world[475].y, g_world[475].z, g_world[475].w);
    fxo_shader_fxo_cb_1[476] = float4(g_world[476].x, g_world[476].y, g_world[476].z, g_world[476].w);
    fxo_shader_fxo_cb_1[477] = float4(g_world[477].x, g_world[477].y, g_world[477].z, g_world[477].w);
    fxo_shader_fxo_cb_1[478] = float4(g_world[478].x, g_world[478].y, g_world[478].z, g_world[478].w);
    fxo_shader_fxo_cb_1[479] = float4(g_world[479].x, g_world[479].y, g_world[479].z, g_world[479].w);
    fxo_shader_fxo_cb_1[480] = float4(g_world[480].x, g_world[480].y, g_world[480].z, g_world[480].w);
    fxo_shader_fxo_cb_1[481] = float4(g_world[481].x, g_world[481].y, g_world[481].z, g_world[481].w);
    fxo_shader_fxo_cb_1[482] = float4(g_world[482].x, g_world[482].y, g_world[482].z, g_world[482].w);
    fxo_shader_fxo_cb_1[483] = float4(g_world[483].x, g_world[483].y, g_world[483].z, g_world[483].w);
    fxo_shader_fxo_cb_1[484] = float4(g_world[484].x, g_world[484].y, g_world[484].z, g_world[484].w);
    fxo_shader_fxo_cb_1[485] = float4(g_world[485].x, g_world[485].y, g_world[485].z, g_world[485].w);
    fxo_shader_fxo_cb_1[486] = float4(g_world[486].x, g_world[486].y, g_world[486].z, g_world[486].w);
    fxo_shader_fxo_cb_1[487] = float4(g_world[487].x, g_world[487].y, g_world[487].z, g_world[487].w);
    fxo_shader_fxo_cb_1[488] = float4(g_world[488].x, g_world[488].y, g_world[488].z, g_world[488].w);
    fxo_shader_fxo_cb_1[489] = float4(g_world[489].x, g_world[489].y, g_world[489].z, g_world[489].w);
    fxo_shader_fxo_cb_1[490] = float4(g_world[490].x, g_world[490].y, g_world[490].z, g_world[490].w);
    fxo_shader_fxo_cb_1[491] = float4(g_world[491].x, g_world[491].y, g_world[491].z, g_world[491].w);
    fxo_shader_fxo_cb_1[492] = float4(g_world[492].x, g_world[492].y, g_world[492].z, g_world[492].w);
    fxo_shader_fxo_cb_1[493] = float4(g_world[493].x, g_world[493].y, g_world[493].z, g_world[493].w);
    fxo_shader_fxo_cb_1[494] = float4(g_world[494].x, g_world[494].y, g_world[494].z, g_world[494].w);
    fxo_shader_fxo_cb_1[495] = float4(g_world[495].x, g_world[495].y, g_world[495].z, g_world[495].w);
    fxo_shader_fxo_cb_1[496] = float4(g_world[496].x, g_world[496].y, g_world[496].z, g_world[496].w);
    fxo_shader_fxo_cb_1[497] = float4(g_world[497].x, g_world[497].y, g_world[497].z, g_world[497].w);
    fxo_shader_fxo_cb_1[498] = float4(g_world[498].x, g_world[498].y, g_world[498].z, g_world[498].w);
    fxo_shader_fxo_cb_1[499] = float4(g_world[499].x, g_world[499].y, g_world[499].z, g_world[499].w);
    fxo_shader_fxo_cb_1[500] = float4(g_world[500].x, g_world[500].y, g_world[500].z, g_world[500].w);
    fxo_shader_fxo_cb_1[501] = float4(g_world[501].x, g_world[501].y, g_world[501].z, g_world[501].w);
    fxo_shader_fxo_cb_1[502] = float4(g_world[502].x, g_world[502].y, g_world[502].z, g_world[502].w);
    fxo_shader_fxo_cb_1[503] = float4(g_world[503].x, g_world[503].y, g_world[503].z, g_world[503].w);
    fxo_shader_fxo_cb_1[504] = float4(g_world[504].x, g_world[504].y, g_world[504].z, g_world[504].w);
    fxo_shader_fxo_cb_1[505] = float4(g_world[505].x, g_world[505].y, g_world[505].z, g_world[505].w);
    fxo_shader_fxo_cb_1[506] = float4(g_world[506].x, g_world[506].y, g_world[506].z, g_world[506].w);
    fxo_shader_fxo_cb_1[507] = float4(g_world[507].x, g_world[507].y, g_world[507].z, g_world[507].w);
    fxo_shader_fxo_cb_1[508] = float4(g_world[508].x, g_world[508].y, g_world[508].z, g_world[508].w);
    fxo_shader_fxo_cb_1[509] = float4(g_world[509].x, g_world[509].y, g_world[509].z, g_world[509].w);
    fxo_shader_fxo_cb_1[510] = float4(g_world[510].x, g_world[510].y, g_world[510].z, g_world[510].w);
    fxo_shader_fxo_cb_1[511] = float4(g_world[511].x, g_world[511].y, g_world[511].z, g_world[511].w);
    fxo_shader_fxo_cb_1[512] = float4(g_world[512].x, g_world[512].y, g_world[512].z, g_world[512].w);
    fxo_shader_fxo_cb_1[513] = float4(g_world[513].x, g_world[513].y, g_world[513].z, g_world[513].w);
    fxo_shader_fxo_cb_1[514] = float4(g_world[514].x, g_world[514].y, g_world[514].z, g_world[514].w);
    fxo_shader_fxo_cb_1[515] = float4(g_world[515].x, g_world[515].y, g_world[515].z, g_world[515].w);
    fxo_shader_fxo_cb_1[516] = float4(g_world[516].x, g_world[516].y, g_world[516].z, g_world[516].w);
    fxo_shader_fxo_cb_1[517] = float4(g_world[517].x, g_world[517].y, g_world[517].z, g_world[517].w);
    fxo_shader_fxo_cb_1[518] = float4(g_world[518].x, g_world[518].y, g_world[518].z, g_world[518].w);
    fxo_shader_fxo_cb_1[519] = float4(g_world[519].x, g_world[519].y, g_world[519].z, g_world[519].w);
    fxo_shader_fxo_cb_1[520] = float4(g_world[520].x, g_world[520].y, g_world[520].z, g_world[520].w);
    fxo_shader_fxo_cb_1[521] = float4(g_world[521].x, g_world[521].y, g_world[521].z, g_world[521].w);
    fxo_shader_fxo_cb_1[522] = float4(g_world[522].x, g_world[522].y, g_world[522].z, g_world[522].w);
    fxo_shader_fxo_cb_1[523] = float4(g_world[523].x, g_world[523].y, g_world[523].z, g_world[523].w);
    fxo_shader_fxo_cb_1[524] = float4(g_world[524].x, g_world[524].y, g_world[524].z, g_world[524].w);
    fxo_shader_fxo_cb_1[525] = float4(g_world[525].x, g_world[525].y, g_world[525].z, g_world[525].w);
    fxo_shader_fxo_cb_1[526] = float4(g_world[526].x, g_world[526].y, g_world[526].z, g_world[526].w);
    fxo_shader_fxo_cb_1[527] = float4(g_world[527].x, g_world[527].y, g_world[527].z, g_world[527].w);
    fxo_shader_fxo_cb_1[528] = float4(g_world[528].x, g_world[528].y, g_world[528].z, g_world[528].w);
    fxo_shader_fxo_cb_1[529] = float4(g_world[529].x, g_world[529].y, g_world[529].z, g_world[529].w);
    fxo_shader_fxo_cb_1[530] = float4(g_world[530].x, g_world[530].y, g_world[530].z, g_world[530].w);
    fxo_shader_fxo_cb_1[531] = float4(g_world[531].x, g_world[531].y, g_world[531].z, g_world[531].w);
    fxo_shader_fxo_cb_1[532] = float4(g_world[532].x, g_world[532].y, g_world[532].z, g_world[532].w);
    fxo_shader_fxo_cb_1[533] = float4(g_world[533].x, g_world[533].y, g_world[533].z, g_world[533].w);
    fxo_shader_fxo_cb_1[534] = float4(g_world[534].x, g_world[534].y, g_world[534].z, g_world[534].w);
    fxo_shader_fxo_cb_1[535] = float4(g_world[535].x, g_world[535].y, g_world[535].z, g_world[535].w);
    fxo_shader_fxo_cb_1[536] = float4(g_world[536].x, g_world[536].y, g_world[536].z, g_world[536].w);
    fxo_shader_fxo_cb_1[537] = float4(g_world[537].x, g_world[537].y, g_world[537].z, g_world[537].w);
    fxo_shader_fxo_cb_1[538] = float4(g_world[538].x, g_world[538].y, g_world[538].z, g_world[538].w);
    fxo_shader_fxo_cb_1[539] = float4(g_world[539].x, g_world[539].y, g_world[539].z, g_world[539].w);
    fxo_shader_fxo_cb_1[540] = float4(g_world[540].x, g_world[540].y, g_world[540].z, g_world[540].w);
    fxo_shader_fxo_cb_1[541] = float4(g_world[541].x, g_world[541].y, g_world[541].z, g_world[541].w);
    fxo_shader_fxo_cb_1[542] = float4(g_world[542].x, g_world[542].y, g_world[542].z, g_world[542].w);
    fxo_shader_fxo_cb_1[543] = float4(g_world[543].x, g_world[543].y, g_world[543].z, g_world[543].w);
    fxo_shader_fxo_cb_1[544] = float4(g_world[544].x, g_world[544].y, g_world[544].z, g_world[544].w);
    fxo_shader_fxo_cb_1[545] = float4(g_world[545].x, g_world[545].y, g_world[545].z, g_world[545].w);
    fxo_shader_fxo_cb_1[546] = float4(g_world[546].x, g_world[546].y, g_world[546].z, g_world[546].w);
    fxo_shader_fxo_cb_1[547] = float4(g_world[547].x, g_world[547].y, g_world[547].z, g_world[547].w);
    fxo_shader_fxo_cb_1[548] = float4(g_world[548].x, g_world[548].y, g_world[548].z, g_world[548].w);
    fxo_shader_fxo_cb_1[549] = float4(g_world[549].x, g_world[549].y, g_world[549].z, g_world[549].w);
    fxo_shader_fxo_cb_1[550] = float4(g_world[550].x, g_world[550].y, g_world[550].z, g_world[550].w);
    fxo_shader_fxo_cb_1[551] = float4(g_world[551].x, g_world[551].y, g_world[551].z, g_world[551].w);
    fxo_shader_fxo_cb_1[552] = float4(g_world[552].x, g_world[552].y, g_world[552].z, g_world[552].w);
    fxo_shader_fxo_cb_1[553] = float4(g_world[553].x, g_world[553].y, g_world[553].z, g_world[553].w);
    fxo_shader_fxo_cb_1[554] = float4(g_world[554].x, g_world[554].y, g_world[554].z, g_world[554].w);
    fxo_shader_fxo_cb_1[555] = float4(g_world[555].x, g_world[555].y, g_world[555].z, g_world[555].w);
    fxo_shader_fxo_cb_1[556] = float4(g_world[556].x, g_world[556].y, g_world[556].z, g_world[556].w);
    fxo_shader_fxo_cb_1[557] = float4(g_world[557].x, g_world[557].y, g_world[557].z, g_world[557].w);
    fxo_shader_fxo_cb_1[558] = float4(g_world[558].x, g_world[558].y, g_world[558].z, g_world[558].w);
    fxo_shader_fxo_cb_1[559] = float4(g_world[559].x, g_world[559].y, g_world[559].z, g_world[559].w);
    fxo_shader_fxo_cb_1[560] = float4(g_world[560].x, g_world[560].y, g_world[560].z, g_world[560].w);
    fxo_shader_fxo_cb_1[561] = float4(g_world[561].x, g_world[561].y, g_world[561].z, g_world[561].w);
    fxo_shader_fxo_cb_1[562] = float4(g_world[562].x, g_world[562].y, g_world[562].z, g_world[562].w);
    fxo_shader_fxo_cb_1[563] = float4(g_world[563].x, g_world[563].y, g_world[563].z, g_world[563].w);
    fxo_shader_fxo_cb_1[564] = float4(g_world[564].x, g_world[564].y, g_world[564].z, g_world[564].w);
    fxo_shader_fxo_cb_1[565] = float4(g_world[565].x, g_world[565].y, g_world[565].z, g_world[565].w);
    fxo_shader_fxo_cb_1[566] = float4(g_world[566].x, g_world[566].y, g_world[566].z, g_world[566].w);
    fxo_shader_fxo_cb_1[567] = float4(g_world[567].x, g_world[567].y, g_world[567].z, g_world[567].w);
    fxo_shader_fxo_cb_1[568] = float4(g_world[568].x, g_world[568].y, g_world[568].z, g_world[568].w);
    fxo_shader_fxo_cb_1[569] = float4(g_world[569].x, g_world[569].y, g_world[569].z, g_world[569].w);
    fxo_shader_fxo_cb_1[570] = float4(g_world[570].x, g_world[570].y, g_world[570].z, g_world[570].w);
    fxo_shader_fxo_cb_1[571] = float4(g_world[571].x, g_world[571].y, g_world[571].z, g_world[571].w);
    fxo_shader_fxo_cb_1[572] = float4(g_world[572].x, g_world[572].y, g_world[572].z, g_world[572].w);
    fxo_shader_fxo_cb_1[573] = float4(g_world[573].x, g_world[573].y, g_world[573].z, g_world[573].w);
    fxo_shader_fxo_cb_1[574] = float4(g_world[574].x, g_world[574].y, g_world[574].z, g_world[574].w);
    fxo_shader_fxo_cb_1[575] = float4(g_world[575].x, g_world[575].y, g_world[575].z, g_world[575].w);
    fxo_shader_fxo_cb_1[576] = float4(g_world[576].x, g_world[576].y, g_world[576].z, g_world[576].w);
    fxo_shader_fxo_cb_1[577] = float4(g_world[577].x, g_world[577].y, g_world[577].z, g_world[577].w);
    fxo_shader_fxo_cb_1[578] = float4(g_world[578].x, g_world[578].y, g_world[578].z, g_world[578].w);
    fxo_shader_fxo_cb_1[579] = float4(g_world[579].x, g_world[579].y, g_world[579].z, g_world[579].w);
    fxo_shader_fxo_cb_1[580] = float4(g_world[580].x, g_world[580].y, g_world[580].z, g_world[580].w);
    fxo_shader_fxo_cb_1[581] = float4(g_world[581].x, g_world[581].y, g_world[581].z, g_world[581].w);
    fxo_shader_fxo_cb_1[582] = float4(g_world[582].x, g_world[582].y, g_world[582].z, g_world[582].w);
    fxo_shader_fxo_cb_1[583] = float4(g_world[583].x, g_world[583].y, g_world[583].z, g_world[583].w);
    fxo_shader_fxo_cb_1[584] = float4(g_world[584].x, g_world[584].y, g_world[584].z, g_world[584].w);
    fxo_shader_fxo_cb_1[585] = float4(g_world[585].x, g_world[585].y, g_world[585].z, g_world[585].w);
    fxo_shader_fxo_cb_1[586] = float4(g_world[586].x, g_world[586].y, g_world[586].z, g_world[586].w);
    fxo_shader_fxo_cb_1[587] = float4(g_world[587].x, g_world[587].y, g_world[587].z, g_world[587].w);
    fxo_shader_fxo_cb_1[588] = float4(g_world[588].x, g_world[588].y, g_world[588].z, g_world[588].w);
    fxo_shader_fxo_cb_1[589] = float4(g_world[589].x, g_world[589].y, g_world[589].z, g_world[589].w);
    fxo_shader_fxo_cb_1[590] = float4(g_world[590].x, g_world[590].y, g_world[590].z, g_world[590].w);
    fxo_shader_fxo_cb_1[591] = float4(g_world[591].x, g_world[591].y, g_world[591].z, g_world[591].w);
    fxo_shader_fxo_cb_1[592] = float4(g_world[592].x, g_world[592].y, g_world[592].z, g_world[592].w);
    fxo_shader_fxo_cb_1[593] = float4(g_world[593].x, g_world[593].y, g_world[593].z, g_world[593].w);
    fxo_shader_fxo_cb_1[594] = float4(g_world[594].x, g_world[594].y, g_world[594].z, g_world[594].w);
    fxo_shader_fxo_cb_1[595] = float4(g_world[595].x, g_world[595].y, g_world[595].z, g_world[595].w);
    fxo_shader_fxo_cb_1[596] = float4(g_world[596].x, g_world[596].y, g_world[596].z, g_world[596].w);
    fxo_shader_fxo_cb_1[597] = float4(g_world[597].x, g_world[597].y, g_world[597].z, g_world[597].w);
    fxo_shader_fxo_cb_1[598] = float4(g_world[598].x, g_world[598].y, g_world[598].z, g_world[598].w);
    fxo_shader_fxo_cb_1[599] = float4(g_world[599].x, g_world[599].y, g_world[599].z, g_world[599].w);
    fxo_shader_fxo_cb_1[600] = float4(g_world[600].x, g_world[600].y, g_world[600].z, g_world[600].w);
    fxo_shader_fxo_cb_1[601] = float4(g_world[601].x, g_world[601].y, g_world[601].z, g_world[601].w);
    fxo_shader_fxo_cb_1[602] = float4(g_world[602].x, g_world[602].y, g_world[602].z, g_world[602].w);
    fxo_shader_fxo_cb_1[603] = float4(g_world[603].x, g_world[603].y, g_world[603].z, g_world[603].w);
    fxo_shader_fxo_cb_1[604] = float4(g_world[604].x, g_world[604].y, g_world[604].z, g_world[604].w);
    fxo_shader_fxo_cb_1[605] = float4(g_world[605].x, g_world[605].y, g_world[605].z, g_world[605].w);
    fxo_shader_fxo_cb_1[606] = float4(g_world[606].x, g_world[606].y, g_world[606].z, g_world[606].w);
    fxo_shader_fxo_cb_1[607] = float4(g_world[607].x, g_world[607].y, g_world[607].z, g_world[607].w);
    fxo_shader_fxo_cb_1[608] = float4(g_world[608].x, g_world[608].y, g_world[608].z, g_world[608].w);
    fxo_shader_fxo_cb_1[609] = float4(g_world[609].x, g_world[609].y, g_world[609].z, g_world[609].w);
    fxo_shader_fxo_cb_1[610] = float4(g_world[610].x, g_world[610].y, g_world[610].z, g_world[610].w);
    fxo_shader_fxo_cb_1[611] = float4(g_world[611].x, g_world[611].y, g_world[611].z, g_world[611].w);
    fxo_shader_fxo_cb_1[612] = float4(g_world[612].x, g_world[612].y, g_world[612].z, g_world[612].w);
    fxo_shader_fxo_cb_1[613] = float4(g_world[613].x, g_world[613].y, g_world[613].z, g_world[613].w);
    fxo_shader_fxo_cb_1[614] = float4(g_world[614].x, g_world[614].y, g_world[614].z, g_world[614].w);
    fxo_shader_fxo_cb_1[615] = float4(g_world[615].x, g_world[615].y, g_world[615].z, g_world[615].w);
    fxo_shader_fxo_cb_1[616] = float4(g_world[616].x, g_world[616].y, g_world[616].z, g_world[616].w);
    fxo_shader_fxo_cb_1[617] = float4(g_world[617].x, g_world[617].y, g_world[617].z, g_world[617].w);
    fxo_shader_fxo_cb_1[618] = float4(g_world[618].x, g_world[618].y, g_world[618].z, g_world[618].w);
    fxo_shader_fxo_cb_1[619] = float4(g_world[619].x, g_world[619].y, g_world[619].z, g_world[619].w);
    fxo_shader_fxo_cb_1[620] = float4(g_world[620].x, g_world[620].y, g_world[620].z, g_world[620].w);
    fxo_shader_fxo_cb_1[621] = float4(g_world[621].x, g_world[621].y, g_world[621].z, g_world[621].w);
    fxo_shader_fxo_cb_1[622] = float4(g_world[622].x, g_world[622].y, g_world[622].z, g_world[622].w);
    fxo_shader_fxo_cb_1[623] = float4(g_world[623].x, g_world[623].y, g_world[623].z, g_world[623].w);
    fxo_shader_fxo_cb_1[624] = float4(g_world[624].x, g_world[624].y, g_world[624].z, g_world[624].w);
    fxo_shader_fxo_cb_1[625] = float4(g_world[625].x, g_world[625].y, g_world[625].z, g_world[625].w);
    fxo_shader_fxo_cb_1[626] = float4(g_world[626].x, g_world[626].y, g_world[626].z, g_world[626].w);
    fxo_shader_fxo_cb_1[627] = float4(g_world[627].x, g_world[627].y, g_world[627].z, g_world[627].w);
    fxo_shader_fxo_cb_1[628] = float4(g_world[628].x, g_world[628].y, g_world[628].z, g_world[628].w);
    fxo_shader_fxo_cb_1[629] = float4(g_world[629].x, g_world[629].y, g_world[629].z, g_world[629].w);
    fxo_shader_fxo_cb_1[630] = float4(g_world[630].x, g_world[630].y, g_world[630].z, g_world[630].w);
    fxo_shader_fxo_cb_1[631] = float4(g_world[631].x, g_world[631].y, g_world[631].z, g_world[631].w);
    fxo_shader_fxo_cb_1[632] = float4(g_world[632].x, g_world[632].y, g_world[632].z, g_world[632].w);
    fxo_shader_fxo_cb_1[633] = float4(g_world[633].x, g_world[633].y, g_world[633].z, g_world[633].w);
    fxo_shader_fxo_cb_1[634] = float4(g_world[634].x, g_world[634].y, g_world[634].z, g_world[634].w);
    fxo_shader_fxo_cb_1[635] = float4(g_world[635].x, g_world[635].y, g_world[635].z, g_world[635].w);
    fxo_shader_fxo_cb_1[636] = float4(g_world[636].x, g_world[636].y, g_world[636].z, g_world[636].w);
    fxo_shader_fxo_cb_1[637] = float4(g_world[637].x, g_world[637].y, g_world[637].z, g_world[637].w);
    fxo_shader_fxo_cb_1[638] = float4(g_world[638].x, g_world[638].y, g_world[638].z, g_world[638].w);
    fxo_shader_fxo_cb_1[639] = float4(g_world[639].x, g_world[639].y, g_world[639].z, g_world[639].w);
    fxo_shader_fxo_cb_1[640] = float4(g_world[640].x, g_world[640].y, g_world[640].z, g_world[640].w);
    fxo_shader_fxo_cb_1[641] = float4(g_world[641].x, g_world[641].y, g_world[641].z, g_world[641].w);
    fxo_shader_fxo_cb_1[642] = float4(g_world[642].x, g_world[642].y, g_world[642].z, g_world[642].w);
    fxo_shader_fxo_cb_1[643] = float4(g_world[643].x, g_world[643].y, g_world[643].z, g_world[643].w);
    fxo_shader_fxo_cb_1[644] = float4(g_world[644].x, g_world[644].y, g_world[644].z, g_world[644].w);
    fxo_shader_fxo_cb_1[645] = float4(g_world[645].x, g_world[645].y, g_world[645].z, g_world[645].w);
    fxo_shader_fxo_cb_1[646] = float4(g_world[646].x, g_world[646].y, g_world[646].z, g_world[646].w);
    fxo_shader_fxo_cb_1[647] = float4(g_world[647].x, g_world[647].y, g_world[647].z, g_world[647].w);
    fxo_shader_fxo_cb_1[648] = float4(g_world[648].x, g_world[648].y, g_world[648].z, g_world[648].w);
    fxo_shader_fxo_cb_1[649] = float4(g_world[649].x, g_world[649].y, g_world[649].z, g_world[649].w);
    fxo_shader_fxo_cb_1[650] = float4(g_world[650].x, g_world[650].y, g_world[650].z, g_world[650].w);
    fxo_shader_fxo_cb_1[651] = float4(g_world[651].x, g_world[651].y, g_world[651].z, g_world[651].w);
    fxo_shader_fxo_cb_1[652] = float4(g_world[652].x, g_world[652].y, g_world[652].z, g_world[652].w);
    fxo_shader_fxo_cb_1[653] = float4(g_world[653].x, g_world[653].y, g_world[653].z, g_world[653].w);
    fxo_shader_fxo_cb_1[654] = float4(g_world[654].x, g_world[654].y, g_world[654].z, g_world[654].w);
    fxo_shader_fxo_cb_1[655] = float4(g_world[655].x, g_world[655].y, g_world[655].z, g_world[655].w);
    fxo_shader_fxo_cb_1[656] = float4(g_world[656].x, g_world[656].y, g_world[656].z, g_world[656].w);
    fxo_shader_fxo_cb_1[657] = float4(g_world[657].x, g_world[657].y, g_world[657].z, g_world[657].w);
    fxo_shader_fxo_cb_1[658] = float4(g_world[658].x, g_world[658].y, g_world[658].z, g_world[658].w);
    fxo_shader_fxo_cb_1[659] = float4(g_world[659].x, g_world[659].y, g_world[659].z, g_world[659].w);
    fxo_shader_fxo_cb_1[660] = float4(g_world[660].x, g_world[660].y, g_world[660].z, g_world[660].w);
    fxo_shader_fxo_cb_1[661] = float4(g_world[661].x, g_world[661].y, g_world[661].z, g_world[661].w);
    fxo_shader_fxo_cb_1[662] = float4(g_world[662].x, g_world[662].y, g_world[662].z, g_world[662].w);
    fxo_shader_fxo_cb_1[663] = float4(g_world[663].x, g_world[663].y, g_world[663].z, g_world[663].w);
    fxo_shader_fxo_cb_1[664] = float4(g_world[664].x, g_world[664].y, g_world[664].z, g_world[664].w);
    fxo_shader_fxo_cb_1[665] = float4(g_world[665].x, g_world[665].y, g_world[665].z, g_world[665].w);
    fxo_shader_fxo_cb_1[666] = float4(g_world[666].x, g_world[666].y, g_world[666].z, g_world[666].w);
    fxo_shader_fxo_cb_1[667] = float4(g_world[667].x, g_world[667].y, g_world[667].z, g_world[667].w);
    fxo_shader_fxo_cb_1[668] = float4(g_world[668].x, g_world[668].y, g_world[668].z, g_world[668].w);
    fxo_shader_fxo_cb_1[669] = float4(g_world[669].x, g_world[669].y, g_world[669].z, g_world[669].w);
    fxo_shader_fxo_cb_1[670] = float4(g_world[670].x, g_world[670].y, g_world[670].z, g_world[670].w);
    fxo_shader_fxo_cb_1[671] = float4(g_world[671].x, g_world[671].y, g_world[671].z, g_world[671].w);
    fxo_shader_fxo_cb_1[672] = float4(g_world[672].x, g_world[672].y, g_world[672].z, g_world[672].w);
    fxo_shader_fxo_cb_1[673] = float4(g_world[673].x, g_world[673].y, g_world[673].z, g_world[673].w);
    fxo_shader_fxo_cb_1[674] = float4(g_world[674].x, g_world[674].y, g_world[674].z, g_world[674].w);
    fxo_shader_fxo_cb_1[675] = float4(g_world[675].x, g_world[675].y, g_world[675].z, g_world[675].w);
    fxo_shader_fxo_cb_1[676] = float4(g_world[676].x, g_world[676].y, g_world[676].z, g_world[676].w);
    fxo_shader_fxo_cb_1[677] = float4(g_world[677].x, g_world[677].y, g_world[677].z, g_world[677].w);
    fxo_shader_fxo_cb_1[678] = float4(g_world[678].x, g_world[678].y, g_world[678].z, g_world[678].w);
    fxo_shader_fxo_cb_1[679] = float4(g_world[679].x, g_world[679].y, g_world[679].z, g_world[679].w);
    fxo_shader_fxo_cb_1[680] = float4(g_world[680].x, g_world[680].y, g_world[680].z, g_world[680].w);
    fxo_shader_fxo_cb_1[681] = float4(g_world[681].x, g_world[681].y, g_world[681].z, g_world[681].w);
    fxo_shader_fxo_cb_1[682] = float4(g_world[682].x, g_world[682].y, g_world[682].z, g_world[682].w);
    fxo_shader_fxo_cb_1[683] = float4(g_world[683].x, g_world[683].y, g_world[683].z, g_world[683].w);
    fxo_shader_fxo_cb_1[684] = float4(g_world[684].x, g_world[684].y, g_world[684].z, g_world[684].w);
    fxo_shader_fxo_cb_1[685] = float4(g_world[685].x, g_world[685].y, g_world[685].z, g_world[685].w);
    fxo_shader_fxo_cb_1[686] = float4(g_world[686].x, g_world[686].y, g_world[686].z, g_world[686].w);
    fxo_shader_fxo_cb_1[687] = float4(g_world[687].x, g_world[687].y, g_world[687].z, g_world[687].w);
    fxo_shader_fxo_cb_1[688] = float4(g_world[688].x, g_world[688].y, g_world[688].z, g_world[688].w);
    fxo_shader_fxo_cb_1[689] = float4(g_world[689].x, g_world[689].y, g_world[689].z, g_world[689].w);
    fxo_shader_fxo_cb_1[690] = float4(g_world[690].x, g_world[690].y, g_world[690].z, g_world[690].w);
    fxo_shader_fxo_cb_1[691] = float4(g_world[691].x, g_world[691].y, g_world[691].z, g_world[691].w);
    fxo_shader_fxo_cb_1[692] = float4(g_world[692].x, g_world[692].y, g_world[692].z, g_world[692].w);
    fxo_shader_fxo_cb_1[693] = float4(g_world[693].x, g_world[693].y, g_world[693].z, g_world[693].w);
    fxo_shader_fxo_cb_1[694] = float4(g_world[694].x, g_world[694].y, g_world[694].z, g_world[694].w);
    fxo_shader_fxo_cb_1[695] = float4(g_world[695].x, g_world[695].y, g_world[695].z, g_world[695].w);
    fxo_shader_fxo_cb_1[696] = float4(g_world[696].x, g_world[696].y, g_world[696].z, g_world[696].w);
    fxo_shader_fxo_cb_1[697] = float4(g_world[697].x, g_world[697].y, g_world[697].z, g_world[697].w);
    fxo_shader_fxo_cb_1[698] = float4(g_world[698].x, g_world[698].y, g_world[698].z, g_world[698].w);
    fxo_shader_fxo_cb_1[699] = float4(g_world[699].x, g_world[699].y, g_world[699].z, g_world[699].w);
    fxo_shader_fxo_cb_1[700] = float4(g_world[700].x, g_world[700].y, g_world[700].z, g_world[700].w);
    fxo_shader_fxo_cb_1[701] = float4(g_world[701].x, g_world[701].y, g_world[701].z, g_world[701].w);
    fxo_shader_fxo_cb_1[702] = float4(g_world[702].x, g_world[702].y, g_world[702].z, g_world[702].w);
    fxo_shader_fxo_cb_1[703] = float4(g_world[703].x, g_world[703].y, g_world[703].z, g_world[703].w);
    fxo_shader_fxo_cb_1[704] = float4(g_world[704].x, g_world[704].y, g_world[704].z, g_world[704].w);
    fxo_shader_fxo_cb_1[705] = float4(g_world[705].x, g_world[705].y, g_world[705].z, g_world[705].w);
    fxo_shader_fxo_cb_1[706] = float4(g_world[706].x, g_world[706].y, g_world[706].z, g_world[706].w);
    fxo_shader_fxo_cb_1[707] = float4(g_world[707].x, g_world[707].y, g_world[707].z, g_world[707].w);
    fxo_shader_fxo_cb_1[708] = float4(g_world[708].x, g_world[708].y, g_world[708].z, g_world[708].w);
    fxo_shader_fxo_cb_1[709] = float4(g_world[709].x, g_world[709].y, g_world[709].z, g_world[709].w);
    fxo_shader_fxo_cb_1[710] = float4(g_world[710].x, g_world[710].y, g_world[710].z, g_world[710].w);
    fxo_shader_fxo_cb_1[711] = float4(g_world[711].x, g_world[711].y, g_world[711].z, g_world[711].w);
    fxo_shader_fxo_cb_1[712] = float4(g_world[712].x, g_world[712].y, g_world[712].z, g_world[712].w);
    fxo_shader_fxo_cb_1[713] = float4(g_world[713].x, g_world[713].y, g_world[713].z, g_world[713].w);
    fxo_shader_fxo_cb_1[714] = float4(g_world[714].x, g_world[714].y, g_world[714].z, g_world[714].w);
    fxo_shader_fxo_cb_1[715] = float4(g_world[715].x, g_world[715].y, g_world[715].z, g_world[715].w);
    fxo_shader_fxo_cb_1[716] = float4(g_world[716].x, g_world[716].y, g_world[716].z, g_world[716].w);
    fxo_shader_fxo_cb_1[717] = float4(g_world[717].x, g_world[717].y, g_world[717].z, g_world[717].w);
    fxo_shader_fxo_cb_1[718] = float4(g_world[718].x, g_world[718].y, g_world[718].z, g_world[718].w);
    fxo_shader_fxo_cb_1[719] = float4(g_world[719].x, g_world[719].y, g_world[719].z, g_world[719].w);
    fxo_shader_fxo_cb_1[720] = float4(g_world[720].x, g_world[720].y, g_world[720].z, g_world[720].w);
    fxo_shader_fxo_cb_1[721] = float4(g_world[721].x, g_world[721].y, g_world[721].z, g_world[721].w);
    fxo_shader_fxo_cb_1[722] = float4(g_world[722].x, g_world[722].y, g_world[722].z, g_world[722].w);
    fxo_shader_fxo_cb_1[723] = float4(g_world[723].x, g_world[723].y, g_world[723].z, g_world[723].w);
    fxo_shader_fxo_cb_1[724] = float4(g_world[724].x, g_world[724].y, g_world[724].z, g_world[724].w);
    fxo_shader_fxo_cb_1[725] = float4(g_world[725].x, g_world[725].y, g_world[725].z, g_world[725].w);
    fxo_shader_fxo_cb_1[726] = float4(g_world[726].x, g_world[726].y, g_world[726].z, g_world[726].w);
    fxo_shader_fxo_cb_1[727] = float4(g_world[727].x, g_world[727].y, g_world[727].z, g_world[727].w);
    fxo_shader_fxo_cb_1[728] = float4(g_world[728].x, g_world[728].y, g_world[728].z, g_world[728].w);
    fxo_shader_fxo_cb_1[729] = float4(g_world[729].x, g_world[729].y, g_world[729].z, g_world[729].w);
    fxo_shader_fxo_cb_1[730] = float4(g_world[730].x, g_world[730].y, g_world[730].z, g_world[730].w);
    fxo_shader_fxo_cb_1[731] = float4(g_world[731].x, g_world[731].y, g_world[731].z, g_world[731].w);
    fxo_shader_fxo_cb_1[732] = float4(g_world[732].x, g_world[732].y, g_world[732].z, g_world[732].w);
    fxo_shader_fxo_cb_1[733] = float4(g_world[733].x, g_world[733].y, g_world[733].z, g_world[733].w);
    fxo_shader_fxo_cb_1[734] = float4(g_world[734].x, g_world[734].y, g_world[734].z, g_world[734].w);
    fxo_shader_fxo_cb_1[735] = float4(g_world[735].x, g_world[735].y, g_world[735].z, g_world[735].w);
    fxo_shader_fxo_cb_1[736] = float4(g_world[736].x, g_world[736].y, g_world[736].z, g_world[736].w);
    fxo_shader_fxo_cb_1[737] = float4(g_world[737].x, g_world[737].y, g_world[737].z, g_world[737].w);
    fxo_shader_fxo_cb_1[738] = float4(g_world[738].x, g_world[738].y, g_world[738].z, g_world[738].w);
    fxo_shader_fxo_cb_1[739] = float4(g_world[739].x, g_world[739].y, g_world[739].z, g_world[739].w);
    fxo_shader_fxo_cb_1[740] = float4(g_world[740].x, g_world[740].y, g_world[740].z, g_world[740].w);
    fxo_shader_fxo_cb_1[741] = float4(g_world[741].x, g_world[741].y, g_world[741].z, g_world[741].w);
    fxo_shader_fxo_cb_1[742] = float4(g_world[742].x, g_world[742].y, g_world[742].z, g_world[742].w);
    fxo_shader_fxo_cb_1[743] = float4(g_world[743].x, g_world[743].y, g_world[743].z, g_world[743].w);
    fxo_shader_fxo_cb_1[744] = float4(g_world[744].x, g_world[744].y, g_world[744].z, g_world[744].w);
    fxo_shader_fxo_cb_1[745] = float4(g_world[745].x, g_world[745].y, g_world[745].z, g_world[745].w);
    fxo_shader_fxo_cb_1[746] = float4(g_world[746].x, g_world[746].y, g_world[746].z, g_world[746].w);
    fxo_shader_fxo_cb_1[747] = float4(g_world[747].x, g_world[747].y, g_world[747].z, g_world[747].w);
    fxo_shader_fxo_cb_1[748] = float4(g_world[748].x, g_world[748].y, g_world[748].z, g_world[748].w);
    fxo_shader_fxo_cb_1[749] = float4(g_world[749].x, g_world[749].y, g_world[749].z, g_world[749].w);
    fxo_shader_fxo_cb_1[750] = float4(g_world[750].x, g_world[750].y, g_world[750].z, g_world[750].w);
    fxo_shader_fxo_cb_1[751] = float4(g_world[751].x, g_world[751].y, g_world[751].z, g_world[751].w);
    fxo_shader_fxo_cb_1[752] = float4(g_world[752].x, g_world[752].y, g_world[752].z, g_world[752].w);
    fxo_shader_fxo_cb_1[753] = float4(g_world[753].x, g_world[753].y, g_world[753].z, g_world[753].w);
    fxo_shader_fxo_cb_1[754] = float4(g_world[754].x, g_world[754].y, g_world[754].z, g_world[754].w);
    fxo_shader_fxo_cb_1[755] = float4(g_world[755].x, g_world[755].y, g_world[755].z, g_world[755].w);
    fxo_shader_fxo_cb_1[756] = float4(g_world[756].x, g_world[756].y, g_world[756].z, g_world[756].w);
    fxo_shader_fxo_cb_1[757] = float4(g_world[757].x, g_world[757].y, g_world[757].z, g_world[757].w);
    fxo_shader_fxo_cb_1[758] = float4(g_world[758].x, g_world[758].y, g_world[758].z, g_world[758].w);
    fxo_shader_fxo_cb_1[759] = float4(g_world[759].x, g_world[759].y, g_world[759].z, g_world[759].w);
    fxo_shader_fxo_cb_1[760] = float4(g_world[760].x, g_world[760].y, g_world[760].z, g_world[760].w);
    fxo_shader_fxo_cb_1[761] = float4(g_world[761].x, g_world[761].y, g_world[761].z, g_world[761].w);
    fxo_shader_fxo_cb_1[762] = float4(g_world[762].x, g_world[762].y, g_world[762].z, g_world[762].w);
    fxo_shader_fxo_cb_1[763] = float4(g_world[763].x, g_world[763].y, g_world[763].z, g_world[763].w);
    fxo_shader_fxo_cb_1[764] = float4(g_world[764].x, g_world[764].y, g_world[764].z, g_world[764].w);
    fxo_shader_fxo_cb_1[765] = float4(g_world[765].x, g_world[765].y, g_world[765].z, g_world[765].w);
    fxo_shader_fxo_cb_1[766] = float4(g_world[766].x, g_world[766].y, g_world[766].z, g_world[766].w);
    fxo_shader_fxo_cb_1[767] = float4(g_world[767].x, g_world[767].y, g_world[767].z, g_world[767].w);

    v0.xyzw = input.position0;
    v1.xyz = input.blendindices0;
    v2.xy = input.blendweight0;
    v3.x = asfloat(input.normal0);
    v4.xy = input.texcoord0;

    precise float4 fxo_shader_fxo_precise_0 = v1.xyzx * float4(255.0f, 255.0f, 255.0f, 0.0f);
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    r0.xyz = asuint((asfloat(int4(asfloat(r0.xyzx))))).xyz;
    r1.x = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r0.yyyy)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    r2.xyzw = (r0.xxyy + uint4(1u, 2u, 1u, 2u)).xyzw;
    r1.y = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r2.zzzz)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).y;
    r1.z = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r2.wwww)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_525 = asfloat(r1.xyzx) * v2.yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_525)).xyz;
    r3.x = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r0.xxxx)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    r3.y = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r2.xxxx)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).y;
    r3.z = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r2.yyyy)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_930 = mad(asfloat(r3.xyxz), v2.xxxx, asfloat(r1.xyxz));
    r0.xyw = asuint((fxo_shader_fxo_precise_930)).xyw;
    precise float4 fxo_shader_fxo_precise_1063 = (-v2.yyyy) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_1063)).x;
    precise float4 fxo_shader_fxo_precise_1169 = asfloat(r1.xxxx) + (-v2.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1169)).x;
    r1.yz = (r0.zzzz + uint4(0u, 1u, 2u, 0u)).yz;
    r2.x = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r0.zzzz)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    r2.y = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r1.yyyy)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).y;
    r2.z = asuint((dot(fxo_shader_fxo_cb_1[asuint((asfloat(r1.zzzz)).x)].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_1625 = mad(asfloat(r2.xyzx), asfloat(r1.xxxx), asfloat(r0.xywx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1625)).xyz;
    precise float4 fxo_shader_fxo_precise_1769 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1769)).xyzw;
    precise float4 fxo_shader_fxo_precise_2004 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2004)).xyzw;
    precise float4 fxo_shader_fxo_precise_2261 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_2261)).xyzw;
    precise float4 fxo_shader_fxo_precise_2518 = asfloat(r0.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_2518).xyzw;
    output.sv_position0 = o0.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 o0 = 0;

    v0.xyzw = input.sv_position0;

    o0.x = (float4(g_prevWorldOffset, g_edgeDrawerData, 0.0f, 0.0f).yyyy).x;
    output.sv_target0 = o0.x;
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; int skinned = 1; int instanced = 0; int dualUV = 0; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_COLOR : ((srcBlend == 4) ? INV_SRC_COLOR : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_COLOR : ((srcBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            DestBlend = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_COLOR : ((destBlend == 4) ? INV_SRC_COLOR : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_COLOR : ((destBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            BlendOp = ADD;
            SrcBlendAlpha = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_ALPHA : ((srcBlend == 4) ? INV_SRC_ALPHA : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_ALPHA : ((srcBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            DestBlendAlpha = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_ALPHA : ((destBlend == 4) ? INV_SRC_ALPHA : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_ALPHA : ((destBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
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

technique EdgeDrawer < int renderType = 3; int channelType = 0; int skinned = 1; int instanced = 0; int dualUV = 0; >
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
            DepthAccess = ((g_edgeDrawerMode == 0) ? READ_WRITE : READ);
            DepthBias = ((g_useBias) ? ((g_reverseDepthEnable) ? 0.002 : -0.002) : 0.0);
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? ((g_edgeDrawerMode == 0) ? GREATER : ((g_edgeDrawerMode == 1) ? LEQUAL : ((g_edgeDrawerMode == 2) ? GREATER : LEQUAL))) : ((g_edgeDrawerMode == 0) ? LESS : ((g_edgeDrawerMode == 1) ? GEQUAL : ((g_edgeDrawerMode == 2) ? LESS : GEQUAL))));
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = ((g_edgeDrawerMode == 0) ? ALWAYS : ((g_edgeDrawerMode == 1) ? NOTEQUAL : ((g_edgeDrawerMode == 2) ? DISABLE : EQUAL)));
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = ((g_edgeDrawerMode == 0) ? REPLACE : KEEP);
            StencilRef = ((g_edgeDrawerMode == 0) ? 0 : ((g_edgeDrawerMode == 1) ? 0 : ((g_edgeDrawerMode == 2) ? 0 : 8)));
            StencilMask = ((g_stencilUsageTerrain) ? ((g_edgeDrawerMode == 0) ? 176 : ((g_edgeDrawerMode == 1) ? 176 : ((g_edgeDrawerMode == 2) ? 176 : 15))) : ((g_edgeDrawerMode == 0) ? 160 : ((g_edgeDrawerMode == 1) ? 160 : ((g_edgeDrawerMode == 2) ? 160 : 15))));
            StencilWriteMask = ((g_edgeDrawerMode == 0) ? 255 : 0);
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

