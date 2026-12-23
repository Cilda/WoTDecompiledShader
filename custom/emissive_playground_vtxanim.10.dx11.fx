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

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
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
float4 vtxAnimX < int exposed = 1; string GroupName = "Vertex Animation Settings.X"; string xName = "X amp"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "X freq"; string yControl = "Slider"; float4 yRange = {-10, 10, 0.01, 2}; string zName = "X offset"; string zControl = "Slider"; float4 zRange = {0, 3.14, 0.01, 2}; string wName = "X wlen"; string wControl = "Slider"; float4 wRange = {0, 10, 0.01, 2}; >;
float4 vtxAnimY < int exposed = 1; string GroupName = "Vertex Animation Settings.Y"; string xName = "Y amp"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Y freq"; string yControl = "Slider"; float4 yRange = {-10, 10, 0.01, 2}; string zName = "Y offset"; string zControl = "Slider"; float4 zRange = {0, 3.14, 0.01, 2}; string wName = "Y wlen"; string wControl = "Slider"; float4 wRange = {0, 10, 0.01, 2}; >;
float4 vtxAnimZ < int exposed = 1; string GroupName = "Vertex Animation Settings.Z"; string xName = "Z amp"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Z freq"; string yControl = "Slider"; float4 yRange = {-10, 10, 0.01, 2}; string zName = "Z offset"; string zControl = "Slider"; float4 zRange = {0, 3.14, 0.01, 2}; string wName = "Z wlen"; string wControl = "Slider"; float4 wRange = {0, 10, 0.01, 2}; >;
float g_fadeMin < int exposed = 1; string groupName = "Camera Fade"; string Name = "Min Fade Distance"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; >;
float g_fadeMax < int exposed = 1; string groupName = "Camera Fade"; string Name = "Max Fade Distance"; string Control = "Slider"; float4 Range = {0, 50, 0.01, 2}; >;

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
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(vtxAnimX.x, vtxAnimX.y, vtxAnimX.z, vtxAnimX.w).wwww;
    r0.x = asuint((fxo_shader_fxo_precise_0)).x;
    precise float4 fxo_shader_fxo_precise_146 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(vtxAnimX.x, vtxAnimX.y, vtxAnimX.z, vtxAnimX.w).yyyy, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_146)).x;
    precise float4 fxo_shader_fxo_precise_362 = mad(v0.zzzz, float4(vtxAnimX.x, vtxAnimX.y, vtxAnimX.z, vtxAnimX.w).wwww, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_362)).x;
    precise float4 fxo_shader_fxo_precise_534 = asfloat(r0.xxxx) + float4(vtxAnimX.x, vtxAnimX.y, vtxAnimX.z, vtxAnimX.w).zzzz;
    r0.x = asuint((fxo_shader_fxo_precise_534)).x;
    r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_739 = mad(asfloat(r0.xxxx), float4(vtxAnimX.x, vtxAnimX.y, vtxAnimX.z, vtxAnimX.w).xxxx, v0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_739)).x;
    precise float4 fxo_shader_fxo_precise_911 = asfloat(r0.xxxx) * float4(vtxAnimY.x, vtxAnimY.y, vtxAnimY.z, vtxAnimY.w).wwww;
    r0.y = asuint((fxo_shader_fxo_precise_911)).y;
    precise float4 fxo_shader_fxo_precise_1070 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(vtxAnimY.x, vtxAnimY.y, vtxAnimY.z, vtxAnimY.w).yyyy, asfloat(r0.yyyy));
    r0.y = asuint((fxo_shader_fxo_precise_1070)).y;
    precise float4 fxo_shader_fxo_precise_1288 = mad(v0.zzzz, float4(vtxAnimX.x, vtxAnimX.y, vtxAnimX.z, vtxAnimX.w).wwww, asfloat(r0.yyyy));
    r0.y = asuint((fxo_shader_fxo_precise_1288)).y;
    precise float4 fxo_shader_fxo_precise_1462 = asfloat(r0.yyyy) + float4(vtxAnimY.x, vtxAnimY.y, vtxAnimY.z, vtxAnimY.w).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_1462)).y;
    r0.y = asuint((sin(asfloat(r0.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_1669 = mad(asfloat(r0.yyyy), float4(vtxAnimY.x, vtxAnimY.y, vtxAnimY.z, vtxAnimY.w).xxxx, v0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_1669)).y;
    precise float4 fxo_shader_fxo_precise_1843 = asfloat(r0.xxxx) * float4(vtxAnimZ.x, vtxAnimZ.y, vtxAnimZ.z, vtxAnimZ.w).wwww;
    r0.z = asuint((fxo_shader_fxo_precise_1843)).z;
    precise float4 fxo_shader_fxo_precise_2004 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(vtxAnimZ.x, vtxAnimZ.y, vtxAnimZ.z, vtxAnimZ.w).yyyy, asfloat(r0.zzzz));
    r0.z = asuint((fxo_shader_fxo_precise_2004)).z;
    precise float4 fxo_shader_fxo_precise_2222 = mad(asfloat(r0.yyyy), float4(vtxAnimX.x, vtxAnimX.y, vtxAnimX.z, vtxAnimX.w).wwww, asfloat(r0.zzzz));
    r0.z = asuint((fxo_shader_fxo_precise_2222)).z;
    precise float4 fxo_shader_fxo_precise_2405 = asfloat(r0.zzzz) + float4(vtxAnimZ.x, vtxAnimZ.y, vtxAnimZ.z, vtxAnimZ.w).zzzz;
    r0.z = asuint((fxo_shader_fxo_precise_2405)).z;
    r0.z = asuint((sin(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_2612 = mad(asfloat(r0.zzzz), float4(vtxAnimZ.x, vtxAnimZ.y, vtxAnimZ.z, vtxAnimZ.w).xxxx, v0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_2612)).z;
    precise float4 fxo_shader_fxo_precise_2786 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_2786)).xyz;
    precise float4 fxo_shader_fxo_precise_2963 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r1.xyxz));
    r0.xyw = asuint((fxo_shader_fxo_precise_2963)).xyw;
    precise float4 fxo_shader_fxo_precise_3162 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xywx));
    r0.xyz = asuint((fxo_shader_fxo_precise_3162)).xyz;
    precise float4 fxo_shader_fxo_precise_3361 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_3361)).xyz;
    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_3827 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_3827)).xyz;
    precise float4 fxo_shader_fxo_precise_3991 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_3991)).xyz;
    precise float4 fxo_shader_fxo_precise_4168 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_4168)).xyw;
    precise float4 fxo_shader_fxo_precise_4367 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_4367)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_4691 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_4691)).xyz;
    precise float4 fxo_shader_fxo_precise_4813 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_4813)).xyzw;
    precise float4 fxo_shader_fxo_precise_5048 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_5048)).xyzw;
    precise float4 fxo_shader_fxo_precise_5305 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_5305)).xyzw;
    precise float4 fxo_shader_fxo_precise_5562 = asfloat(r2.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_5562).xyzw;
    precise float4 fxo_shader_fxo_precise_5789 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_5789)).xyz;
    r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
    r1.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_6094 = asfloat(r1.wwww) * asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_6094)).xyz;
    r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_6263 = asfloat(r0.wwww) + (-float4(g_fadeMin, g_fadeMax, 0.0f, 0.0f).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_6263)).w;
    precise float4 fxo_shader_fxo_precise_6413 = (-float4(g_fadeMin, g_fadeMax, 0.0f, 0.0f).xxxx) + float4(g_fadeMin, g_fadeMax, 0.0f, 0.0f).yyyy;
    r1.w = asuint((fxo_shader_fxo_precise_6413)).w;
    precise float4 fxo_shader_fxo_precise_6592 = saturate(asfloat(r0.wwww) / asfloat(r1.wwww));
    r0.w = asuint((fxo_shader_fxo_precise_6592)).w;
    r1.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_6797 = (-abs(asfloat(r1.xxxx))) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_6797)).x;
    r1.y = asuint((trunc(float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).zzzz))).y;
    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_7095 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
    r1.x = asuint((fxo_shader_fxo_precise_7095)).x;
    r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_7260 = (-float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).xxxx) + float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).yyyy;
    r1.y = asuint((fxo_shader_fxo_precise_7260)).y;
    precise float4 fxo_shader_fxo_precise_7547 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), float4(angleFalloffParams.x, angleFalloffParams.y, angleFalloffParams.z, angleFalloffParams.w).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_7547)).x;
    precise float4 fxo_shader_fxo_precise_7770 = asfloat(r0.wwww) * float4(g_deferredMult, g_forwardMult, g_chromaOffsetGreen, g_chromaOffsetBlue).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_7770)).w;
    precise float4 fxo_shader_fxo_precise_7955 = asfloat(r0.wwww) * asfloat(r1.xxxx);
    o2.xyz = (fxo_shader_fxo_precise_7955).xyz;
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_8288 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_8288)).xyzw;
    precise float4 fxo_shader_fxo_precise_8510 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_8510)).xyzw;
    r1.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
    r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_8869 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.z = asuint((fxo_shader_fxo_precise_8869)).z;
    precise float4 fxo_shader_fxo_precise_9150 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.z = asuint((fxo_shader_fxo_precise_9150)).z;
    precise float4 fxo_shader_fxo_precise_9421 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_9421)).y;
    r0.w = (r0.wwww & r1.yyyy).w;
    r1.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_9771 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_9771)).xyz;
    r1.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
    r1.w = asuint((rsqrt(asfloat(r1.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_10076 = asfloat(r1.wwww) * asfloat(r2.xxyz);
    r2.xzw = asuint((fxo_shader_fxo_precise_10076)).xzw;
    r3.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
    r2.y = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_10378 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r2.y = asuint((fxo_shader_fxo_precise_10378)).y;
    r3.x = asuint((exp2((-asfloat(r2.yyyy))))).x;
    precise float4 fxo_shader_fxo_precise_10727 = (-asfloat(r3.xxxx)) + (1.0f).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_10727)).x;
    precise float4 fxo_shader_fxo_precise_10845 = asfloat(r3.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_10845)).x;
    precise float4 fxo_shader_fxo_precise_11036 = asfloat(r3.xxxx) / asfloat(r2.yyyy);
    r2.y = asuint((fxo_shader_fxo_precise_11036)).y;
    precise float4 fxo_shader_fxo_precise_11156 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r3.x = asuint((fxo_shader_fxo_precise_11156)).x;
    r3.x = asuint((max(asfloat(r3.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_11539 = asfloat(r2.yyyy) * asfloat(r3.xxxx);
    r3.x = asuint((fxo_shader_fxo_precise_11539)).x;
    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_11857 = asfloat(r1.yyyy) * asfloat(r2.xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_11857)).y;
    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_12024 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
    r2.xzw = asuint((fxo_shader_fxo_precise_12024)).xzw;
    precise float4 fxo_shader_fxo_precise_12287 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r1.y = asuint((fxo_shader_fxo_precise_12287)).y;
    r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_12634 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_12634)).y;
    r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
    r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_12863 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_12863)).y;
    precise float4 fxo_shader_fxo_precise_12981 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_12981)).w;
    precise float4 fxo_shader_fxo_precise_13099 = mad(asfloat(r0.wwww), asfloat(r1.wwww), asfloat(r1.yyyy));
    r1.y = asuint((fxo_shader_fxo_precise_13099)).y;
    precise float4 fxo_shader_fxo_precise_13241 = asfloat(r1.yyyy) * asfloat(r2.xzwx);
    r2.xyz = asuint((fxo_shader_fxo_precise_13241)).xyz;
    r1.y = asuint((exp2((-asfloat(r3.xxxx))))).y;
    r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_13474 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_13474)).y;
    precise float4 fxo_shader_fxo_precise_13592 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_13592)).w;
    precise float4 fxo_shader_fxo_precise_13710 = mad(asfloat(r0.wwww), asfloat(r1.wwww), asfloat(r1.yyyy));
    r0.w = asuint((fxo_shader_fxo_precise_13710)).w;
    precise float4 fxo_shader_fxo_precise_13852 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r2.xyzx));
    r2.xyz = asuint((fxo_shader_fxo_precise_13852)).xyz;
    precise float4 fxo_shader_fxo_precise_14113 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r2.xyz = asuint((fxo_shader_fxo_precise_14113)).xyz;
    precise float4 fxo_shader_fxo_precise_14380 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_14380)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r0.w = asuint((sqrt(asfloat(r1.zzzz)))).w;
        precise float4 fxo_shader_fxo_precise_14913 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_14913)).w;
        precise float4 fxo_shader_fxo_precise_15194 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xxyw;
        r1.yzw = asuint((fxo_shader_fxo_precise_15194)).yzw;
        precise float4 fxo_shader_fxo_precise_15437 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xxyw, asfloat(r1.yyzw));
        r1.yzw = asuint((fxo_shader_fxo_precise_15437)).yzw;
        precise float4 fxo_shader_fxo_precise_15702 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xxyw, asfloat(r1.yyzw));
        r1.yzw = asuint((fxo_shader_fxo_precise_15702)).yzw;
        precise float4 fxo_shader_fxo_precise_15967 = asfloat(r1.yyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xxyw;
        r1.yzw = asuint((fxo_shader_fxo_precise_15967)).yzw;
        precise float4 fxo_shader_fxo_precise_16210 = asfloat(r1.yyzy) / asfloat(r1.wwww);
        r1.yz = asuint((fxo_shader_fxo_precise_16210)).yz;
        precise float4 fxo_shader_fxo_precise_16340 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r3.xy = asuint((fxo_shader_fxo_precise_16340)).xy;
        r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
        precise float4 fxo_shader_fxo_precise_16744 = asfloat(r0.wwww) * asfloat(r1.yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_16744)).w;
        precise float4 fxo_shader_fxo_precise_16872 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_16872)).w;
        precise float4 fxo_shader_fxo_precise_17077 = asfloat(r0.wwww) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_17077)).w;
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_17251 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_17251)).w;
        precise float4 fxo_shader_fxo_precise_17456 = asfloat(r0.wwww) * (1.0000002f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_17456)).w;
        precise float4 fxo_shader_fxo_precise_17579 = saturate(asfloat(r0.wwww) / asfloat(r1.yyyy));
        r3.z = asuint((fxo_shader_fxo_precise_17579)).z;
        r3.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_17867 = mad(asfloat(r2.xyzx), asfloat(r3.wwww), asfloat(r3.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_17867)).xyz;
        precise float4 fxo_shader_fxo_precise_18021 = asfloat(r2.wwww) * asfloat(r3.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_18021)).w;
    }
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_18363 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_18363)).xyz;
    precise float4 fxo_shader_fxo_precise_18715 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r3.w = asuint((fxo_shader_fxo_precise_18715)).w;
    o3.xyzw = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r3.xyzw) : asfloat(r2.xyzw)).xyzw;
    o1.xy = (v2.xyxx).xy;
    o1.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
    o2.w = (asfloat(r1.xxxx)).w;
    o4.xyz = (asfloat(r0.xyzx)).xyz;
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
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
    precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
    precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
    precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
    precise float4 fxo_shader_fxo_precise_946 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_946)).xyzw;
    precise float4 fxo_shader_fxo_precise_1201 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_1201)).xyzw;
    precise float4 fxo_shader_fxo_precise_1458 = asfloat(r0.xyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_1458).xyzw;
    output.sv_position0 = o0.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 o0 = 0;

    v0.xyzw = input.sv_position0;

    o0.x = (float4(g_edgeDrawerData, 0.0f, 0.0f, 0.0f).xxxx).x;
    output.sv_target0 = o0.x;
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; int skinned = 0; int instanced = 0; int dualUV = 0; >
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

technique EdgeDrawer < int renderType = 3; int channelType = 0; int skinned = 0; int instanced = 0; int dualUV = 0; >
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

