// Decompiled by fxopack.

static const uint4 fxo_icb_0[6] =
    {
        uint4(3212836864u, 1065353216u, 0u, 0u),
        uint4(1065353216u, 1065353216u, 0u, 0u),
        uint4(3212836864u, 3212836864u, 0u, 0u),
        uint4(3212836864u, 3212836864u, 0u, 0u),
        uint4(1065353216u, 1065353216u, 0u, 0u),
        uint4(1065353216u, 3212836864u, 0u, 0u)
    };
static const uint4 fxo_icb_1[6] =
    {
        uint4(3212836864u, 1065353216u, 0u, 0u),
        uint4(1065353216u, 1065353216u, 0u, 0u),
        uint4(3212836864u, 3212836864u, 0u, 0u),
        uint4(3212836864u, 3212836864u, 0u, 0u),
        uint4(1065353216u, 1065353216u, 0u, 0u),
        uint4(1065353216u, 3212836864u, 0u, 0u)
    };
static const uint4 fxo_icb_2[6] =
    {
        uint4(3212836864u, 1065353216u, 0u, 0u),
        uint4(1065353216u, 1065353216u, 0u, 0u),
        uint4(3212836864u, 3212836864u, 0u, 0u),
        uint4(3212836864u, 3212836864u, 0u, 0u),
        uint4(1065353216u, 1065353216u, 0u, 0u),
        uint4(1065353216u, 3212836864u, 0u, 0u)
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

struct MeshParticleInstance
{
    float4 mulColor;
    float4 lightingParams;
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

ubuffer GPUParticlesPerSystem
{
    uint g_particleStride;
    uint g_systemGpuId;
    uint g_particleBufferCapacity;
    bool g_physicalBaseEffect;
    uint4x4 g_fieldOffsets;
};

ubuffer GPUParticlesPerFrame
{
    float g_particleSpeedFactor;
    float g_particleTime;
    float g_particleDeltaTime;
    uint g_physicsSimulationCount;
    float g_physicsAccumulatedDeltaTime;
    float g_physicsTickTime;
    bool g_sniperMode;
    float g_gpuParticlesPerFramepadding1;
};

ubuffer GPUParticlesPerInstance
{
    float4 g_rotationParams0 < bool exposed = true; string groupName = "Rotation"; string xyzName = "Axis of rotation (in respect to billboard)"; > = float4(0.0, 1.0, 0.0, 0.0);
    float4 g_rotationParams1 < bool exposed = true; string groupName = "Rotation"; string xyName = "Initial angle (from / to; in degrees)"; >;
    bool g_randomAngle < bool exposed = true; string groupName = "Rotation"; string name = "Random angle"; string control = "CheckBox"; >;
    bool g_randomAxis < bool exposed = true; string groupName = "Rotation"; string name = "Random axis"; string control = "CheckBox"; >;
    float4 g_rotationParams2 < bool exposed = true; string groupName = "Rotation"; string xyName = "Angular velocity (from / to)"; > = float4(5.0, 5.0, 0.0, 0.0);
    bool g_rotate < bool exposed = true; string groupName = "Rotation"; string name = "Rotate on render"; string desc = "You may choose between rotating during render and rotating during particle system update stage 								(within behavior shaders). The first option takes less memory occupation, but lacks of curves 								functionality and VSE modifiers."; string control = "CheckBox"; >;
    float4 g_common < bool exposed = true; string groupName = "Material"; string xyName = "Influence (from / to)"; > = float4(0.1, 1.0, 0.0, 0.0);
    float4 g_flipbookParams0 < bool exposed = true; string groupName = "Flipbook animation"; string xyName = "Frames count"; string zwName = "FPS (from / to)"; > = float4(1.0, 1.0, 30.0, 30.0);
    float4 g_uvFlip < bool exposed = true; string groupName = "Flipbook animation"; string xName = "Flip X chance"; string yName = "Flip Y chance"; string zName = "Swap XY chance"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
    float2 g_ranfomFramerange < bool exposed = true; string groupName = "Flipbook animation"; string name = "Random frame range"; > = float2(0.0, 1000.0);
    float2 g_pivotOffset < bool exposed = true; string groupName = "Form"; string xyName = "Pivot offset"; >;
    float4 g_cameraFade < bool exposed = true; string groupName = "Form"; string xName = "Soft factor"; string yName = "Distant fading"; string yControl = "CheckBox"; >;
    float4 g_cameraFade2 < bool exposed = true; string groupName = "Form"; string xyName = "Camera fade in (from / to)"; string zwName = "Sniper Camera fade in (from / to)"; >;
    float4 g_cameraFade3 < bool exposed = true; string groupName = "Form"; string xName = "Sniper zoom factor"; string yName = "Apply Zoom factor"; string yControl = "CheckBox"; > = float4(0.5, 0.0, 0.0, 0.0);
    float4 g_tunnelFadeParams < bool exposed = true; string groupName = "Material.Fade.Visibility Tunnel"; string xName = "Initial fade"; string xControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; string yName = "Min tunnel fade"; string zName = "Hard immune time"; string wName = "Soft immune time"; >;
    bool g_flipbook < bool exposed = true; string groupName = "Flipbook animation"; string name = "Animate"; string control = "CheckBox"; >;
    bool g_flipbookLoop < bool exposed = true; string groupName = "Flipbook animation"; string name = "Loop"; string control = "CheckBox"; > = true;
    bool g_randomFrame < bool exposed = true; string groupName = "Flipbook animation"; string name = "Random frame"; string control = "CheckBox"; >;
    bool g_alignWithDirection < bool exposed = true; string groupName = "Form"; string name = "Align with direction"; string control = "CheckBox"; >;
    float g_sizeOverLifetime < string groupName = "Curves & gradients"; string name = "Size over lifetime"; bool curveSlice = true; string curveSwitch = "g_useSizeOverlifetime"; >;
    float g_influenceOverLifetime < string groupName = "Curves & gradients"; string name = "Influence over lifetime"; bool curveSlice = true; string curveSwitch = "g_useInfluenceOverlifetime"; >;
    float g_animationOverLifetime < string groupName = "Curves & gradients"; string name = "Animation progress over lifetime"; bool curveSlice = true; string curveSwitch = "g_useAnimationLifetime"; >;
    bool g_useSizeOverlifetime < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Size over lifetime curve"; string control = "CheckBox"; >;
    bool g_useInfluenceOverlifetime < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Size over lifetime curve"; string control = "CheckBox"; >;
    bool g_useAnimationLifetime < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for animation progress"; string control = "CheckBox"; >;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
MeshParticleInstance g_meshParticlesInstancingStream[16];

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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_animationProgressModes < bool exposed = true; string groupName = "Flipbook animation"; string name = "Animation progress mode"; string control = "ComboBox"; string values = "
('Particle lifetime', 0);
('Application time', 1);
('Normalized time', 2);
"; > = 0 : [0, 1, 2];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer<uint> g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
Texture2D g_diffuseMap < bool exposed = true; string groupName = "Material"; string name = "Albedo map"; >;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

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
sampler ColorSampler = sampler_state
{
    Texture = g_diffuseMap;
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

sampler g_visTunnelParticlesSampler = sampler_state
{
    Texture = g_visTunnelParticlesTex;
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
    float4 texcoord0 : TEXCOORD0;
    float texcoord1 : TEXCOORD1;
    uint3 texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int AnimationProgressModes)
{
    VS_OUTPUT output;
    float4 v0 = 0;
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
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;

    v0.x = asfloat(input.sv_vertexid0);

    const uint4 fxo_dividend_82 = asuint(v0.xxxx);
    const uint4 fxo_divisor_82 = asuint((6u).xxxx);
    const uint4 fxo_safe_divisor_82 = max(fxo_divisor_82, 1u);
    uint4 fxo_ssa_91_0 = asuint((asfloat(g_lastAliveList[asuint(uint4((fxo_dividend_82 / fxo_divisor_82).x, (fxo_dividend_82 / fxo_divisor_82).x, (fxo_dividend_82 / fxo_divisor_82).x, (fxo_dividend_82 / fxo_divisor_82).x)).x]).xxxx.xxxx));
    uint4 fxo_ssa_102_0 = (((uint4(fxo_ssa_91_0.x, fxo_ssa_91_0.x, fxo_ssa_91_0.x, fxo_ssa_91_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
    uint4 fxo_ssa_113_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y)).x)).xyzx));
    uint4 fxo_ssa_122_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_102_0.z, fxo_ssa_102_0.z, fxo_ssa_102_0.z, fxo_ssa_102_0.z)).x)).xyzx));
    uint4 fxo_ssa_131_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_102_0.w, fxo_ssa_102_0.w, fxo_ssa_102_0.w, fxo_ssa_102_0.w)).x)).xxxx));
    uint4 fxo_ssa_140_0 = (((uint4(fxo_ssa_91_0.x, fxo_ssa_91_0.x, fxo_ssa_91_0.x, fxo_ssa_91_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
    uint4 fxo_ssa_151_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_140_0.y, fxo_ssa_140_0.y, fxo_ssa_140_0.y, fxo_ssa_140_0.y)).x)).xxxx));
    uint4 fxo_tmp_ssa_s1 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
    precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z)) * (0.5f).xxxx);
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    uint fxo_tmp_expr_s4 = asuint(fxo_tmp_ssa_s3).w;
    precise float4 fxo_precise_178 = mad(asfloat(uint4(fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4)), asfloat(uint4(fxo_ssa_122_0.x, fxo_ssa_122_0.y, fxo_ssa_122_0.z, fxo_ssa_122_0.x)), asfloat(uint4(fxo_ssa_113_0.x, fxo_ssa_113_0.y, fxo_ssa_113_0.z, fxo_ssa_113_0.x)));
    uint4 fxo_ssa_178_0 = asuint((fxo_precise_178));
    uint fxo_expr_1 = fxo_ssa_131_0.w;
    uint4 fxo_expr_2 = uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1);
    uint4 fxo_expr_3 = (fxo_expr_2 & (1048575u).xxxx);
    uint4 fxo_ssa_194_0 = asuint((float4(uint4(fxo_expr_3.w, fxo_expr_3.w, fxo_expr_3.w, fxo_expr_3.w))));
    uint4 fxo_ssa_199_0 = (uint4(fxo_ssa_131_0.w, fxo_ssa_131_0.w, fxo_ssa_131_0.w, fxo_ssa_131_0.w) >> ((20u).xxxx & 31u));
    uint4 fxo_ssa_206_0 = asuint((float4(uint4(fxo_ssa_199_0.w, fxo_ssa_199_0.w, fxo_ssa_199_0.w, fxo_ssa_199_0.w))));
    precise float4 fxo_precise_211 = (asfloat(uint4(fxo_ssa_206_0.w, fxo_ssa_206_0.w, fxo_ssa_206_0.w, fxo_ssa_206_0.w)) * (0.024420027f).xxxx);
    uint4 fxo_ssa_211_0 = asuint((fxo_precise_211));
    precise float4 fxo_precise_218 = mad(asfloat(uint4(fxo_ssa_194_0.w, fxo_ssa_194_0.w, fxo_ssa_194_0.w, fxo_ssa_194_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z))));
    uint4 fxo_ssa_218_0 = asuint((fxo_precise_218));
    uint fxo_expr_4 = asuint(fxo_ssa_218_0).z;
    uint4 fxo_ssa_228_0 = asuint((max(asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)), (0.0f).xxxx)));
    precise float4 fxo_precise_235 = mad(asfloat(uint4(fxo_ssa_206_0.w, fxo_ssa_206_0.w, fxo_ssa_206_0.w, fxo_ssa_206_0.w)), (0.024420027f).xxxx, (-asfloat(uint4(fxo_ssa_228_0.z, fxo_ssa_228_0.z, fxo_ssa_228_0.z, fxo_ssa_228_0.z))));
    uint4 fxo_ssa_235_0 = asuint((fxo_precise_235));
    uint fxo_expr_5 = asuint(fxo_ssa_211_0).x;
    uint4 fxo_ssa_245_0 = asuint(((1.0f / asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)))));
    precise float4 fxo_precise_250 = saturate((asfloat(uint4(fxo_ssa_245_0.w, fxo_ssa_245_0.w, fxo_ssa_245_0.w, fxo_ssa_245_0.w)) * asfloat(uint4(fxo_ssa_228_0.z, fxo_ssa_228_0.z, fxo_ssa_228_0.z, fxo_ssa_228_0.z))));
    uint4 fxo_ssa_250_0 = asuint((fxo_precise_250));
    uint fxo_expr_6 = asuint(fxo_ssa_250_0).z;
    precise float4 fxo_precise_257 = ((-asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6))) + (1.0f).xxxx);
    uint4 fxo_ssa_257_0 = asuint((fxo_precise_257));
    r0.x = fxo_ssa_91_0.x;
    r0.w = asuint(fxo_ssa_235_0).w;
    r1.x = (fxo_dividend_82 % fxo_divisor_82).x;
    r1.y = fxo_ssa_151_0.y;
    r1.z = asuint(fxo_ssa_257_0).z;
    r1.w = fxo_ssa_245_0.w;
    r2.xyz = asuint(fxo_ssa_178_0).xyz;
    r3.xyz = fxo_ssa_122_0.xyz;
    r4.x = asuint(fxo_ssa_211_0).x;
    if (asuint((asuint(float4(asfloat((g_useInfluenceOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx)).x) != 0u) {
        precise float4 fxo_tmp_precise_s168 = mad(asfloat(r1.zzzz), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
        r5.x = fxo_tmp_ssa_s169.x;
        r5.y = asuint(((0.5f).xxxx)).y;
        r5.z = asuint((float4(g_sizeOverLifetime, g_influenceOverLifetime, g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).yyyy)).z;
        r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
    }
    else {
        r1.w = asuint(((1.0f).xxxx)).w;
    }
    uint4 fxo_tmp_expr_s5 = (r4.xxxx + (1u).xxxx);
    int4 fxo_tmp_expr_s6 = asint(fxo_tmp_expr_s5);
    uint4 fxo_tmp_expr_s7 = uint4(r4.x, fxo_tmp_expr_s6.y, r4.x, r4.x);
    int4 fxo_tmp_expr_s8 = (fxo_tmp_expr_s7 * uint4(1664525u, 1664525u, 747796405u, 0u));
    int4 fxo_tmp_expr_s9 = (fxo_tmp_expr_s8 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
    uint4 fxo_expr_12 = uint4(fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y);
    int4 fxo_expr_13 = (fxo_expr_12 * (1664525u).xxxx);
    uint4 fxo_expr_14 = uint4(fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x);
    int4 fxo_expr_15 = (fxo_expr_13 + fxo_expr_14);
    int4 fxo_expr_16 = asint((r4.xxxx + (1u).xxxx));
    uint4 fxo_expr_17 = uint4(r4.x, fxo_expr_16.y, r4.x, r4.x);
    int4 fxo_expr_18 = (fxo_expr_17 * uint4(1664525u, 1664525u, 747796405u, 0u));
    int4 fxo_expr_19 = (fxo_expr_18 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
    uint4 fxo_expr_20 = uint4(fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y);
    int4 fxo_expr_21 = (fxo_expr_20 * (1664525u).xxxx);
    uint4 fxo_expr_22 = uint4(fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x);
    int fxo_expr_23 = (fxo_expr_21 + fxo_expr_22).x;
    uint4 fxo_ssa_349_0 = (uint4(fxo_expr_23, ((uint4(fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x) * (1664525u).xxxx) + uint4(fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y)).y, fxo_expr_23, fxo_expr_23) >> (uint4(16u, 16u, 0u, 0u) & 31u));
    uint4 fxo_expr_24 = uint4(fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y, fxo_tmp_expr_s9.y);
    int4 fxo_expr_25 = (fxo_expr_24 * (1664525u).xxxx);
    uint4 fxo_expr_26 = uint4(fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x, fxo_tmp_expr_s9.x);
    int fxo_expr_27 = (fxo_expr_25 + fxo_expr_26).x;
    uint4 fxo_ssa_359_0 = ((uint4)((asuint(uint4(fxo_ssa_349_0.x, fxo_ssa_349_0.y, fxo_ssa_349_0.x, fxo_ssa_349_0.x)) ^ asuint(uint4(fxo_expr_27, ((uint4(fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x) * (1664525u).xxxx) + uint4(fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y)).y, fxo_expr_27, fxo_expr_27)))));
    uint fxo_expr_28 = fxo_ssa_359_0.y;
    uint4 fxo_expr_29 = uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28);
    int4 fxo_expr_30 = (fxo_expr_29 * uint4(0u, 1664525u, 0u, 1664525u));
    uint fxo_expr_31 = fxo_ssa_359_0.x;
    uint4 fxo_expr_32 = uint4(fxo_expr_31, fxo_expr_31, fxo_expr_31, fxo_expr_31);
    int4 fxo_expr_33 = (fxo_expr_30 + fxo_expr_32);
    uint4 fxo_expr_34 = uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w);
    int4 fxo_expr_35 = (fxo_expr_34 * uint4(1664525u, 0u, 1664525u, 0u));
    uint4 fxo_expr_36 = uint4(fxo_ssa_359_0.y, fxo_ssa_359_0.y, fxo_ssa_359_0.y, fxo_ssa_359_0.y);
    int4 fxo_expr_37 = (fxo_expr_36 * uint4(0u, 1664525u, 0u, 1664525u));
    uint4 fxo_expr_38 = uint4(fxo_ssa_359_0.x, fxo_ssa_359_0.x, fxo_ssa_359_0.x, fxo_ssa_359_0.x);
    uint4 fxo_ssa_390_0 = (uint4((fxo_expr_35 + fxo_expr_29).z, (fxo_expr_37 + fxo_expr_38).w, (fxo_expr_35 + fxo_expr_29).z, (fxo_expr_37 + fxo_expr_38).w) >> (uint4(16u, 16u, 16u, 16u) & 31u));
    uint4 fxo_expr_39 = uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w);
    int4 fxo_expr_40 = (fxo_expr_39 * uint4(1664525u, 0u, 1664525u, 0u));
    uint4 fxo_expr_41 = uint4(fxo_ssa_359_0.y, fxo_ssa_359_0.y, fxo_ssa_359_0.y, fxo_ssa_359_0.y);
    int4 fxo_expr_42 = (fxo_expr_41 * uint4(0u, 1664525u, 0u, 1664525u));
    uint4 fxo_expr_43 = uint4(fxo_ssa_359_0.x, fxo_ssa_359_0.x, fxo_ssa_359_0.x, fxo_ssa_359_0.x);
    uint4 fxo_ssa_407_0 = ((asuint(uint4((fxo_expr_40 + fxo_expr_29).x, (fxo_expr_42 + fxo_expr_43).y, (fxo_expr_40 + fxo_expr_29).z, (fxo_expr_42 + fxo_expr_43).w)) ^ asuint(fxo_ssa_390_0)) >> (uint4(9u, 9u, 9u, 9u) & 31u));
    precise float4 fxo_precise_427 = (asfloat(asint((fxo_ssa_407_0 + uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)))) + float4(-1.0f, -1.0f, -1.0f, -1.0f));
    uint4 fxo_ssa_445_0 = asuint((asuint(asfloat(((float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).yxyx >= fxo_precise_427)) ? 0xffffffffu : 0u)) != 0u ? float4(-1.0f, -1.0f, -1.0f, -1.0f) : float4(1.0f, 1.0f, 1.0f, 1.0f)));
    if (AnimationProgressModes == 0) {
        precise float4 fxo_precise_460 = (asfloat(fxo_ssa_445_0) * asfloat(fxo_icb_0[asuint((asfloat(r1.xxxx)).x)]).yxyx);
        int4 fxo_expr_44 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_45 = uint4(r4.x, fxo_expr_44.y, r4.x, r4.x);
        int4 fxo_expr_46 = (fxo_expr_45 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_47 = (fxo_expr_46 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_ssa_468_0 = (uint4(fxo_expr_47.z, fxo_expr_47.z, fxo_expr_47.z, fxo_expr_47.z) >> ((28u).xxxx & 31u));
        int4 fxo_expr_48 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_49 = uint4(r4.x, fxo_expr_48.y, r4.x, r4.x);
        int4 fxo_expr_50 = (fxo_expr_49 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_51 = (fxo_expr_50 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint fxo_expr_52 = fxo_ssa_468_0.w;
        uint4 fxo_expr_53 = uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52);
        uint4 fxo_expr_54 = (fxo_expr_53 + (4u).xxxx);
        uint4 fxo_ssa_482_0 = (uint4(fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.z) >> (uint4(asint(fxo_expr_54).w, asint(fxo_expr_54).w, asint(fxo_expr_54).w, asint(fxo_expr_54).w) & 31u));
        int4 fxo_expr_55 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_56 = uint4(r4.x, fxo_expr_55.y, r4.x, r4.x);
        int4 fxo_expr_57 = (fxo_expr_56 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_58 = (fxo_expr_57 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_59 = uint4(fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z);
        uint fxo_expr_60 = fxo_ssa_482_0.w;
        uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
        uint4 fxo_expr_62 = (asuint(fxo_expr_59) ^ asuint(fxo_expr_61));
        uint4 fxo_expr_63 = uint4(fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w);
        uint4 fxo_expr_64 = (fxo_expr_63 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_504_0 = (uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_65 = uint4(fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w);
        uint4 fxo_expr_66 = (fxo_expr_65 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_67 = uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w);
        uint fxo_expr_68 = fxo_ssa_504_0.w;
        uint4 fxo_expr_69 = uint4(fxo_expr_68, fxo_expr_68, fxo_expr_68, fxo_expr_68);
        uint4 fxo_expr_70 = (asuint(fxo_expr_67) ^ asuint(fxo_expr_69));
        uint4 fxo_expr_71 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_72 = (fxo_expr_71 * (747796405u).xxxx);
        int4 fxo_expr_73 = (fxo_expr_72 + (2891336453u).xxxx);
        uint4 fxo_ssa_527_0 = (uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w) >> ((28u).xxxx & 31u));
        uint4 fxo_expr_74 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_75 = (fxo_expr_74 * (747796405u).xxxx);
        int4 fxo_expr_76 = (fxo_expr_75 + (2891336453u).xxxx);
        uint fxo_expr_77 = fxo_ssa_527_0.x;
        uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
        uint4 fxo_expr_79 = (fxo_expr_78 + (4u).xxxx);
        uint4 fxo_ssa_541_0 = (uint4(fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w) >> (uint4(asint(fxo_expr_79).x, asint(fxo_expr_79).x, asint(fxo_expr_79).x, asint(fxo_expr_79).x) & 31u));
        uint4 fxo_expr_80 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_81 = (fxo_expr_80 * (747796405u).xxxx);
        int4 fxo_expr_82 = (fxo_expr_81 + (2891336453u).xxxx);
        uint4 fxo_expr_83 = uint4(fxo_expr_82.w, fxo_expr_82.w, fxo_expr_82.w, fxo_expr_82.w);
        uint fxo_expr_84 = fxo_ssa_541_0.x;
        uint4 fxo_expr_85 = uint4(fxo_expr_84, fxo_expr_84, fxo_expr_84, fxo_expr_84);
        uint4 fxo_expr_86 = (asuint(fxo_expr_83) ^ asuint(fxo_expr_85));
        uint4 fxo_expr_87 = uint4(fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w);
        uint4 fxo_expr_88 = (fxo_expr_87 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_563_0 = (uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_89 = uint4(fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w);
        uint4 fxo_expr_90 = (fxo_expr_89 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_91 = uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w);
        uint fxo_expr_92 = fxo_ssa_563_0.x;
        uint4 fxo_expr_93 = uint4(fxo_expr_92, fxo_expr_92, fxo_expr_92, fxo_expr_92);
        uint4 fxo_expr_94 = (asuint(fxo_expr_91) ^ asuint(fxo_expr_93));
        uint4 fxo_ssa_577_0 = (uint4(fxo_expr_94.w, fxo_expr_94.w, fxo_expr_94.w, fxo_expr_94.w) >> ((9u).xxxx & 31u));
        uint fxo_expr_95 = fxo_ssa_577_0.x;
        uint4 fxo_expr_96 = uint4(fxo_expr_95, fxo_expr_95, fxo_expr_95, fxo_expr_95);
        uint4 fxo_expr_97 = (fxo_expr_96 + (1065353216u).xxxx);
        precise float4 fxo_precise_591 = (asfloat(uint4(asint(fxo_expr_97).x, asint(fxo_expr_97).x, asint(fxo_expr_97).x, asint(fxo_expr_97).x)) + (-1.0f).xxxx);
        uint4 fxo_ssa_591_0 = asuint((fxo_precise_591));
        uint4 fxo_ssa_598_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x)) < float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).zzzz)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_615 = mad((asuint(asfloat(uint4(fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x))) != 0u ? fxo_precise_460 : fxo_precise_460.wzwz), float4(0.5f, -0.5f, 0.5f, -0.5f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        r2.w = (asuint(uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w)) ^ asuint(uint4(fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w))).w;
        r3.w = (asuint(uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w)) ^ asuint(uint4(fxo_ssa_563_0.x, fxo_ssa_563_0.x, fxo_ssa_563_0.x, fxo_ssa_563_0.x))).w;
        r4.xyzw = asuint(fxo_precise_615).xyzw;
        r5.xyzw = asuint(fxo_precise_460).xyzw;
    }
    else if (AnimationProgressModes == 1) {
        precise float4 fxo_precise_460 = (asfloat(fxo_ssa_445_0) * asfloat(fxo_icb_1[asuint((asfloat(r1.xxxx)).x)]).yxyx);
        int4 fxo_expr_44 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_45 = uint4(r4.x, fxo_expr_44.y, r4.x, r4.x);
        int4 fxo_expr_46 = (fxo_expr_45 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_47 = (fxo_expr_46 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_ssa_468_0 = (uint4(fxo_expr_47.z, fxo_expr_47.z, fxo_expr_47.z, fxo_expr_47.z) >> ((28u).xxxx & 31u));
        int4 fxo_expr_48 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_49 = uint4(r4.x, fxo_expr_48.y, r4.x, r4.x);
        int4 fxo_expr_50 = (fxo_expr_49 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_51 = (fxo_expr_50 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint fxo_expr_52 = fxo_ssa_468_0.w;
        uint4 fxo_expr_53 = uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52);
        uint4 fxo_expr_54 = (fxo_expr_53 + (4u).xxxx);
        uint4 fxo_ssa_482_0 = (uint4(fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.z) >> (uint4(asint(fxo_expr_54).w, asint(fxo_expr_54).w, asint(fxo_expr_54).w, asint(fxo_expr_54).w) & 31u));
        int4 fxo_expr_55 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_56 = uint4(r4.x, fxo_expr_55.y, r4.x, r4.x);
        int4 fxo_expr_57 = (fxo_expr_56 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_58 = (fxo_expr_57 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_59 = uint4(fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z);
        uint fxo_expr_60 = fxo_ssa_482_0.w;
        uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
        uint4 fxo_expr_62 = (asuint(fxo_expr_59) ^ asuint(fxo_expr_61));
        uint4 fxo_expr_63 = uint4(fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w);
        uint4 fxo_expr_64 = (fxo_expr_63 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_504_0 = (uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_65 = uint4(fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w);
        uint4 fxo_expr_66 = (fxo_expr_65 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_67 = uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w);
        uint fxo_expr_68 = fxo_ssa_504_0.w;
        uint4 fxo_expr_69 = uint4(fxo_expr_68, fxo_expr_68, fxo_expr_68, fxo_expr_68);
        uint4 fxo_expr_70 = (asuint(fxo_expr_67) ^ asuint(fxo_expr_69));
        uint4 fxo_expr_71 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_72 = (fxo_expr_71 * (747796405u).xxxx);
        int4 fxo_expr_73 = (fxo_expr_72 + (2891336453u).xxxx);
        uint4 fxo_ssa_527_0 = (uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w) >> ((28u).xxxx & 31u));
        uint4 fxo_expr_74 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_75 = (fxo_expr_74 * (747796405u).xxxx);
        int4 fxo_expr_76 = (fxo_expr_75 + (2891336453u).xxxx);
        uint fxo_expr_77 = fxo_ssa_527_0.x;
        uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
        uint4 fxo_expr_79 = (fxo_expr_78 + (4u).xxxx);
        uint4 fxo_ssa_541_0 = (uint4(fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w) >> (uint4(asint(fxo_expr_79).x, asint(fxo_expr_79).x, asint(fxo_expr_79).x, asint(fxo_expr_79).x) & 31u));
        uint4 fxo_expr_80 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_81 = (fxo_expr_80 * (747796405u).xxxx);
        int4 fxo_expr_82 = (fxo_expr_81 + (2891336453u).xxxx);
        uint4 fxo_expr_83 = uint4(fxo_expr_82.w, fxo_expr_82.w, fxo_expr_82.w, fxo_expr_82.w);
        uint fxo_expr_84 = fxo_ssa_541_0.x;
        uint4 fxo_expr_85 = uint4(fxo_expr_84, fxo_expr_84, fxo_expr_84, fxo_expr_84);
        uint4 fxo_expr_86 = (asuint(fxo_expr_83) ^ asuint(fxo_expr_85));
        uint4 fxo_expr_87 = uint4(fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w);
        uint4 fxo_expr_88 = (fxo_expr_87 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_563_0 = (uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_89 = uint4(fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w);
        uint4 fxo_expr_90 = (fxo_expr_89 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_91 = uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w);
        uint fxo_expr_92 = fxo_ssa_563_0.x;
        uint4 fxo_expr_93 = uint4(fxo_expr_92, fxo_expr_92, fxo_expr_92, fxo_expr_92);
        uint4 fxo_expr_94 = (asuint(fxo_expr_91) ^ asuint(fxo_expr_93));
        uint4 fxo_ssa_577_0 = (uint4(fxo_expr_94.w, fxo_expr_94.w, fxo_expr_94.w, fxo_expr_94.w) >> ((9u).xxxx & 31u));
        uint fxo_expr_95 = fxo_ssa_577_0.x;
        uint4 fxo_expr_96 = uint4(fxo_expr_95, fxo_expr_95, fxo_expr_95, fxo_expr_95);
        uint4 fxo_expr_97 = (fxo_expr_96 + (1065353216u).xxxx);
        precise float4 fxo_precise_591 = (asfloat(uint4(asint(fxo_expr_97).x, asint(fxo_expr_97).x, asint(fxo_expr_97).x, asint(fxo_expr_97).x)) + (-1.0f).xxxx);
        uint4 fxo_ssa_591_0 = asuint((fxo_precise_591));
        uint4 fxo_ssa_598_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x)) < float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).zzzz)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_615 = mad((asuint(asfloat(uint4(fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x))) != 0u ? fxo_precise_460 : fxo_precise_460.wzwz), float4(0.5f, -0.5f, 0.5f, -0.5f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        r2.w = (asuint(uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w)) ^ asuint(uint4(fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w))).w;
        r3.w = (asuint(uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w)) ^ asuint(uint4(fxo_ssa_563_0.x, fxo_ssa_563_0.x, fxo_ssa_563_0.x, fxo_ssa_563_0.x))).w;
        r4.xyzw = asuint(fxo_precise_615).xyzw;
        r5.xyzw = asuint(fxo_precise_460).xyzw;
    }
    else {
        precise float4 fxo_precise_460 = (asfloat(fxo_ssa_445_0) * asfloat(fxo_icb_2[asuint((asfloat(r1.xxxx)).x)]).yxyx);
        int4 fxo_expr_44 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_45 = uint4(r4.x, fxo_expr_44.y, r4.x, r4.x);
        int4 fxo_expr_46 = (fxo_expr_45 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_47 = (fxo_expr_46 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_ssa_468_0 = (uint4(fxo_expr_47.z, fxo_expr_47.z, fxo_expr_47.z, fxo_expr_47.z) >> ((28u).xxxx & 31u));
        int4 fxo_expr_48 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_49 = uint4(r4.x, fxo_expr_48.y, r4.x, r4.x);
        int4 fxo_expr_50 = (fxo_expr_49 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_51 = (fxo_expr_50 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint fxo_expr_52 = fxo_ssa_468_0.w;
        uint4 fxo_expr_53 = uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52);
        uint4 fxo_expr_54 = (fxo_expr_53 + (4u).xxxx);
        uint4 fxo_ssa_482_0 = (uint4(fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.z, fxo_expr_51.z) >> (uint4(asint(fxo_expr_54).w, asint(fxo_expr_54).w, asint(fxo_expr_54).w, asint(fxo_expr_54).w) & 31u));
        int4 fxo_expr_55 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_56 = uint4(r4.x, fxo_expr_55.y, r4.x, r4.x);
        int4 fxo_expr_57 = (fxo_expr_56 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_58 = (fxo_expr_57 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_59 = uint4(fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z);
        uint fxo_expr_60 = fxo_ssa_482_0.w;
        uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
        uint4 fxo_expr_62 = (asuint(fxo_expr_59) ^ asuint(fxo_expr_61));
        uint4 fxo_expr_63 = uint4(fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w);
        uint4 fxo_expr_64 = (fxo_expr_63 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_504_0 = (uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_65 = uint4(fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w, fxo_expr_62.w);
        uint4 fxo_expr_66 = (fxo_expr_65 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_67 = uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w);
        uint fxo_expr_68 = fxo_ssa_504_0.w;
        uint4 fxo_expr_69 = uint4(fxo_expr_68, fxo_expr_68, fxo_expr_68, fxo_expr_68);
        uint4 fxo_expr_70 = (asuint(fxo_expr_67) ^ asuint(fxo_expr_69));
        uint4 fxo_expr_71 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_72 = (fxo_expr_71 * (747796405u).xxxx);
        int4 fxo_expr_73 = (fxo_expr_72 + (2891336453u).xxxx);
        uint4 fxo_ssa_527_0 = (uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w) >> ((28u).xxxx & 31u));
        uint4 fxo_expr_74 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_75 = (fxo_expr_74 * (747796405u).xxxx);
        int4 fxo_expr_76 = (fxo_expr_75 + (2891336453u).xxxx);
        uint fxo_expr_77 = fxo_ssa_527_0.x;
        uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
        uint4 fxo_expr_79 = (fxo_expr_78 + (4u).xxxx);
        uint4 fxo_ssa_541_0 = (uint4(fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w, fxo_expr_76.w) >> (uint4(asint(fxo_expr_79).x, asint(fxo_expr_79).x, asint(fxo_expr_79).x, asint(fxo_expr_79).x) & 31u));
        uint4 fxo_expr_80 = uint4(fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w, fxo_expr_70.w);
        int4 fxo_expr_81 = (fxo_expr_80 * (747796405u).xxxx);
        int4 fxo_expr_82 = (fxo_expr_81 + (2891336453u).xxxx);
        uint4 fxo_expr_83 = uint4(fxo_expr_82.w, fxo_expr_82.w, fxo_expr_82.w, fxo_expr_82.w);
        uint fxo_expr_84 = fxo_ssa_541_0.x;
        uint4 fxo_expr_85 = uint4(fxo_expr_84, fxo_expr_84, fxo_expr_84, fxo_expr_84);
        uint4 fxo_expr_86 = (asuint(fxo_expr_83) ^ asuint(fxo_expr_85));
        uint4 fxo_expr_87 = uint4(fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w);
        uint4 fxo_expr_88 = (fxo_expr_87 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_563_0 = (uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_89 = uint4(fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w);
        uint4 fxo_expr_90 = (fxo_expr_89 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_91 = uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w);
        uint fxo_expr_92 = fxo_ssa_563_0.x;
        uint4 fxo_expr_93 = uint4(fxo_expr_92, fxo_expr_92, fxo_expr_92, fxo_expr_92);
        uint4 fxo_expr_94 = (asuint(fxo_expr_91) ^ asuint(fxo_expr_93));
        uint4 fxo_ssa_577_0 = (uint4(fxo_expr_94.w, fxo_expr_94.w, fxo_expr_94.w, fxo_expr_94.w) >> ((9u).xxxx & 31u));
        uint fxo_expr_95 = fxo_ssa_577_0.x;
        uint4 fxo_expr_96 = uint4(fxo_expr_95, fxo_expr_95, fxo_expr_95, fxo_expr_95);
        uint4 fxo_expr_97 = (fxo_expr_96 + (1065353216u).xxxx);
        precise float4 fxo_precise_591 = (asfloat(uint4(asint(fxo_expr_97).x, asint(fxo_expr_97).x, asint(fxo_expr_97).x, asint(fxo_expr_97).x)) + (-1.0f).xxxx);
        uint4 fxo_ssa_591_0 = asuint((fxo_precise_591));
        uint4 fxo_ssa_598_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x, asuint(fxo_ssa_591_0).x)) < float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).zzzz)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_615 = mad((asuint(asfloat(uint4(fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x))) != 0u ? fxo_precise_460 : fxo_precise_460.wzwz), float4(0.5f, -0.5f, 0.5f, -0.5f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        r2.w = (asuint(uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w)) ^ asuint(uint4(fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w, fxo_ssa_504_0.w))).w;
        r3.w = (asuint(uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w)) ^ asuint(uint4(fxo_ssa_563_0.x, fxo_ssa_563_0.x, fxo_ssa_563_0.x, fxo_ssa_563_0.x))).w;
        r4.xyzw = asuint(fxo_precise_615).xyzw;
        r5.xyzw = asuint(fxo_precise_460).xyzw;
    }
    r6.xyzw = fxo_ssa_390_0.xyzw;
    if (asuint((asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).xxxx)).x) != 0u) {
        r3.w = (((r3.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r5.x = (r3.wwww >> ((28u).xxxx & 31u)).x;
        r5.x = (asint((r5.xxxx + (4u).xxxx))).x;
        r5.x = (r3.wwww >> (r5.xxxx & 31u)).x;
        r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r5.xxxx)))).w;
        r3.w = ((r3.wwww * asuint((5.638329e-29f).xxxx))).w;
        r5.x = (r3.wwww >> ((22u).xxxx & 31u)).x;
        r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r5.xxxx)))).w;
        if (AnimationProgressModes == 0) {
            r5.x = (r3.wwww >> ((9u).xxxx & 31u)).x;
            r5.x = (asint((r5.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s170 = (asfloat(r5.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
            r5.x = fxo_tmp_ssa_s171.x;
            precise float4 fxo_expr_98 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_714 = ((-fxo_expr_98.zzzz) + fxo_expr_98.wwww);
            uint4 fxo_ssa_714_0 = asuint((fxo_precise_714));
            r5.y = fxo_ssa_714_0.y;
            precise float4 fxo_tmp_precise_s175 = mad(asfloat(r5.xxxx), asfloat(r5.yyyy), float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz);
            uint4 fxo_tmp_ssa_s176 = asuint((fxo_tmp_precise_s175));
            r5.x = fxo_tmp_ssa_s176.x;
            r5.y = asuint((asfloat(((float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).wwww < (0.001f).xxxx)) ? 0xffffffffu : 0u))).y;
            r5.x = asuint((asuint(asfloat(r5.yyyy)) != 0u ? float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz : asfloat(r5.xxxx))).x;
            precise float4 fxo_expr_99 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_752 = (fxo_expr_99.yyyy * fxo_expr_99.xxxx);
            uint4 fxo_ssa_752_0 = asuint((fxo_precise_752));
            r5.y = fxo_ssa_752_0.y;
            r5.x = asuint((max(asfloat(r5.xxxx), (0.001f).xxxx))).x;
            precise float4 fxo_tmp_precise_s179 = (asfloat(r5.yyyy) / asfloat(r5.xxxx));
            uint4 fxo_tmp_ssa_s180 = asuint((fxo_tmp_precise_s179));
            r5.x = fxo_tmp_ssa_s180.x;
            precise float4 fxo_tmp_precise_s181 = (asfloat(r0.wwww) / asfloat(r5.xxxx));
            uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
            r5.x = fxo_tmp_ssa_s182.x;
        }
        else if (AnimationProgressModes == 1) {
            r5.x = (r3.wwww >> ((9u).xxxx & 31u)).x;
            r5.x = (asint((r5.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s170 = (asfloat(r5.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
            r5.x = fxo_tmp_ssa_s171.x;
            precise float4 fxo_expr_98 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_714 = ((-fxo_expr_98.zzzz) + fxo_expr_98.wwww);
            uint4 fxo_ssa_714_0 = asuint((fxo_precise_714));
            r5.y = fxo_ssa_714_0.y;
            precise float4 fxo_tmp_precise_s175 = mad(asfloat(r5.xxxx), asfloat(r5.yyyy), float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz);
            uint4 fxo_tmp_ssa_s176 = asuint((fxo_tmp_precise_s175));
            r5.x = fxo_tmp_ssa_s176.x;
            r5.y = asuint((asfloat(((float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).wwww < (0.001f).xxxx)) ? 0xffffffffu : 0u))).y;
            r5.x = asuint((asuint(asfloat(r5.yyyy)) != 0u ? float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz : asfloat(r5.xxxx))).x;
            precise float4 fxo_expr_99 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_752 = (fxo_expr_99.yyyy * fxo_expr_99.xxxx);
            uint4 fxo_ssa_752_0 = asuint((fxo_precise_752));
            r5.y = fxo_ssa_752_0.y;
            r5.x = asuint((max(asfloat(r5.xxxx), (0.001f).xxxx))).x;
            precise float4 fxo_tmp_precise_s179 = (asfloat(r5.yyyy) / asfloat(r5.xxxx));
            uint4 fxo_tmp_ssa_s180 = asuint((fxo_tmp_precise_s179));
            r5.x = fxo_tmp_ssa_s180.x;
            precise float4 fxo_tmp_precise_s278 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx * float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).xxxx);
            uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
            r5.z = fxo_tmp_ssa_s279.z;
            precise float4 fxo_precise_784 = (asfloat(r5.zzzz) / asfloat(r5.xxxx));
            uint4 fxo_ssa_784_0 = asuint((fxo_precise_784));
            r5.z = fxo_ssa_784_0.z;
            r5.w = asuint((asfloat(((asfloat(r5.zzzz) >= (-asfloat(r5.zzzz)))) ? 0xffffffffu : 0u))).w;
            r5.z = asuint((frac(abs(asfloat(r5.zzzz))))).z;
            r5.z = asuint((asuint(asfloat(r5.wwww)) != 0u ? asfloat(r5.zzzz) : (-asfloat(r5.zzzz)))).z;
            precise float4 fxo_tmp_precise_s282 = (asfloat(r5.xxxx) * asfloat(r5.zzzz));
            uint4 fxo_tmp_ssa_s283 = asuint((fxo_tmp_precise_s282));
            r5.z = fxo_tmp_ssa_s283.z;
            precise float4 fxo_precise_822 = (asfloat(r5.zzzz) / asfloat(r5.xxxx));
            uint4 fxo_ssa_822_0 = asuint((fxo_precise_822));
            r5.x = fxo_ssa_822_0.x;
        }
        else {
            precise float4 fxo_tmp_expr_s172 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_tmp_precise_s177 = (fxo_tmp_expr_s172.yyyy * fxo_tmp_expr_s172.xxxx);
            uint4 fxo_tmp_ssa_s178 = asuint((fxo_tmp_precise_s177));
            r5.x = fxo_tmp_ssa_s178.x;
        }
        r3.w = (((r3.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        if (AnimationProgressModes == 0 || AnimationProgressModes == 1) {
            r5.z = (r3.wwww >> ((28u).xxxx & 31u)).z;
            r5.z = (asint((r5.zzzz + (4u).xxxx))).z;
            r5.z = (r3.wwww >> (r5.zzzz & 31u)).z;
            r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r5.zzzz)))).w;
        }
        else {
            r5.y = (r3.wwww >> ((28u).xxxx & 31u)).y;
            r5.y = (asint((r5.yyyy + (4u).xxxx))).y;
            r5.y = (r3.wwww >> (r5.yyyy & 31u)).y;
            r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r5.yyyy)))).w;
        }
        r3.w = ((r3.wwww * asuint((5.638329e-29f).xxxx))).w;
        if (AnimationProgressModes == 0 || AnimationProgressModes == 1) {
            r5.z = (r3.wwww >> ((22u).xxxx & 31u)).z;
            r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r5.zzzz)))).w;
        }
        else {
            r5.y = (r3.wwww >> ((22u).xxxx & 31u)).y;
            r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r5.yyyy)))).w;
        }
        r3.w = (r3.wwww >> ((9u).xxxx & 31u)).w;
        r3.w = (asint((r3.wwww + (1065353216u).xxxx))).w;
        precise float4 fxo_tmp_precise_s183 = (asfloat(r3.wwww) + (-1.0f).xxxx);
        uint4 fxo_tmp_ssa_s184 = asuint((fxo_tmp_precise_s183));
        r3.w = fxo_tmp_ssa_s184.w;
        precise float4 fxo_tmp_expr_s185 = float4(g_ranfomFramerange.x, g_ranfomFramerange.y, g_pivotOffset.x, g_pivotOffset.y);
        precise float4 fxo_tmp_precise_s186 = ((-fxo_tmp_expr_s185.xxxx) + fxo_tmp_expr_s185.yyyy);
        uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
        if (AnimationProgressModes == 0 || AnimationProgressModes == 1) {
            r5.z = fxo_tmp_ssa_s187.z;
            precise float4 fxo_tmp_precise_s188 = mad(asfloat(r3.wwww), asfloat(r5.zzzz), float4(g_ranfomFramerange.x, g_ranfomFramerange.y, g_pivotOffset.x, g_pivotOffset.y).xxxx);
            uint4 fxo_tmp_ssa_s189 = asuint((fxo_tmp_precise_s188));
            r3.w = fxo_tmp_ssa_s189.w;
            r5.z = asuint((asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).zzzz) != 0u ? (1.0f).xxxx : (0.0f).xxxx)).z;
            precise float4 fxo_tmp_precise_s190 = mad(asfloat(r3.wwww), asfloat(r5.zzzz), asfloat(r5.xxxx));
            uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
            r3.w = fxo_tmp_ssa_s191.w;
            r5.x = asuint((asfloat(((asint(asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).yyyy)) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).x;
            r5.z = ((uint4)(~asuint(r5.xxxx))).z;
        }
        else {
            r5.y = fxo_tmp_ssa_s187.y;
            precise float4 fxo_tmp_precise_s292 = mad(asfloat(r3.wwww), asfloat(r5.yyyy), float4(g_ranfomFramerange.x, g_ranfomFramerange.y, g_pivotOffset.x, g_pivotOffset.y).xxxx);
            uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
            r3.w = fxo_tmp_ssa_s293.w;
            r5.y = asuint((asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).zzzz) != 0u ? (1.0f).xxxx : (0.0f).xxxx)).y;
            precise float4 fxo_tmp_precise_s294 = mad(asfloat(r3.wwww), asfloat(r5.yyyy), asfloat(r1.zzzz));
            uint4 fxo_tmp_ssa_s295 = asuint((fxo_tmp_precise_s294));
            r3.w = fxo_tmp_ssa_s295.w;
            r5.y = asuint((asfloat(((asint(asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).yyyy)) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
            r5.z = ((uint4)(~asuint(r5.yyyy))).z;
        }
        r5.w = asuint((asfloat(((asfloat(r3.wwww) >= (1.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r5.z = ((r5.wwww & r5.zzzz)).z;
        r3.w = asuint((frac(asfloat(r3.wwww)))).w;
        r3.w = asuint((asuint(asfloat(r5.zzzz)) != 0u ? (0.9999f).xxxx : asfloat(r3.wwww))).w;
        if (asuint((asuint(float4(asfloat((g_useInfluenceOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy)).x) != 0u) {
            if (AnimationProgressModes == 0) {
                precise float4 fxo_tmp_precise_s210 = mad(asfloat(r3.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
                r6.x = fxo_tmp_ssa_s211.x;
            }
            else if (AnimationProgressModes == 1) {
                precise float4 fxo_tmp_precise_s284 = mad(asfloat(r3.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s285 = asuint((fxo_tmp_precise_s284));
                r6.x = fxo_tmp_ssa_s285.x;
            }
            else {
                precise float4 fxo_tmp_precise_s300 = mad(asfloat(r3.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s301 = asuint((fxo_tmp_precise_s300));
                r6.x = fxo_tmp_ssa_s301.x;
            }
            r6.y = asuint(((0.5f).xxxx)).y;
            r6.z = asuint((float4(g_sizeOverLifetime, g_influenceOverLifetime, g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).zzzz)).z;
            r3.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        }
        r6.xyzw = asuint(((1.0f / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xyxy))).xyzw;
        if (AnimationProgressModes == 0 || AnimationProgressModes == 1) {
            precise float4 fxo_tmp_precise_s192 = (asfloat(r5.yyyy) * asfloat(r3.wwww));
            uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
            r5.z = fxo_tmp_ssa_s193.z;
        }
        else {
            precise float4 fxo_tmp_precise_s296 = (asfloat(r5.xxxx) * asfloat(r3.wwww));
            uint4 fxo_tmp_ssa_s297 = asuint((fxo_tmp_precise_s296));
            r5.z = fxo_tmp_ssa_s297.z;
        }
        r5.z = asuint((frac(asfloat(r5.zzzz)))).z;
        if (AnimationProgressModes == 0) {
            precise float4 fxo_tmp_precise_s194 = mad(asfloat(r3.wwww), asfloat(r5.yyyy), (-asfloat(r5.zzzz)));
            uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
            r3.w = fxo_tmp_ssa_s195.w;
            precise float4 fxo_precise_1008 = (asfloat(r3.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1008_0 = asuint((fxo_precise_1008));
            r5.w = fxo_ssa_1008_0.w;
        }
        else if (AnimationProgressModes == 1) {
            precise float4 fxo_tmp_precise_s194 = mad(asfloat(r3.wwww), asfloat(r5.yyyy), (-asfloat(r5.zzzz)));
            uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
            r3.w = fxo_tmp_ssa_s195.w;
            precise float4 fxo_precise_1055 = (asfloat(r3.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1055_0 = asuint((fxo_precise_1055));
            r5.w = fxo_ssa_1055_0.w;
        }
        else {
            precise float4 fxo_tmp_precise_s298 = mad(asfloat(r3.wwww), asfloat(r5.xxxx), (-asfloat(r5.zzzz)));
            uint4 fxo_tmp_ssa_s299 = asuint((fxo_tmp_precise_s298));
            r3.w = fxo_tmp_ssa_s299.w;
            precise float4 fxo_precise_928 = (asfloat(r3.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_928_0 = asuint((fxo_precise_928));
            r5.w = fxo_ssa_928_0.w;
        }
        r7.x = asuint((asfloat(((asfloat(r5.wwww) >= (-asfloat(r5.wwww)))) ? 0xffffffffu : 0u))).x;
        r5.w = asuint((frac(abs(asfloat(r5.wwww))))).w;
        r5.w = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r5.wwww) : (-asfloat(r5.wwww)))).w;
        precise float4 fxo_tmp_precise_s198 = (asfloat(r5.wwww) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
        uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
        r7.x = fxo_tmp_ssa_s199.x;
        if (AnimationProgressModes == 0) {
            precise float4 fxo_precise_1048 = (asfloat(r6.zzzz) * asfloat(r3.wwww));
            uint4 fxo_ssa_1048_0 = asuint((fxo_precise_1048));
            r5.w = fxo_ssa_1048_0.w;
        }
        else if (AnimationProgressModes == 1) {
            precise float4 fxo_precise_1095 = (asfloat(r6.zzzz) * asfloat(r3.wwww));
            uint4 fxo_ssa_1095_0 = asuint((fxo_precise_1095));
            r5.w = fxo_ssa_1095_0.w;
        }
        else {
            precise float4 fxo_precise_968 = (asfloat(r6.zzzz) * asfloat(r3.wwww));
            uint4 fxo_ssa_968_0 = asuint((fxo_precise_968));
            r5.w = fxo_ssa_968_0.w;
        }
        r7.y = asuint((floor(asfloat(r5.wwww)))).y;
        precise float4 fxo_tmp_precise_s202 = mad(float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx, float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).yyyy, (-1.0f).xxxx);
        uint4 fxo_tmp_ssa_s203 = asuint((fxo_tmp_precise_s202));
        r5.w = fxo_tmp_ssa_s203.w;
        r5.w = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
        if (AnimationProgressModes == 0 || AnimationProgressModes == 1) {
            r5.w = ((uint4)((asuint(r5.wwww) | asuint(r5.xxxx)))).w;
        }
        else {
            r5.w = ((uint4)((asuint(r5.wwww) | asuint(r5.yyyy)))).w;
        }
        r8.x = ((r5.wwww & (1065353216u).xxxx)).x;
        precise float4 fxo_tmp_precise_s204 = (asfloat(r3.wwww) + asfloat(r8.xxxx));
        uint4 fxo_tmp_ssa_s205 = asuint((fxo_tmp_precise_s204));
        r3.w = fxo_tmp_ssa_s205.w;
        if (AnimationProgressModes == 0 || AnimationProgressModes == 1) {
            r5.y = asuint((asfloat(((asfloat(r3.wwww) >= asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).y;
            r5.x = ((r5.yyyy & r5.xxxx)).x;
        }
        else {
            r5.x = asuint((asfloat(((asfloat(r3.wwww) >= asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).x;
            r5.x = ((r5.xxxx & r5.yyyy)).x;
        }
        r3.w = asuint((asuint(asfloat(r5.xxxx)) != 0u ? (0.0f).xxxx : asfloat(r3.wwww))).w;
        r5.x = asuint((asuint(asfloat(r5.wwww)) != 0u ? asfloat(r5.zzzz) : (1.0f).xxxx)).x;
        if (AnimationProgressModes == 0) {
            precise float4 fxo_precise_1131 = (asfloat(r3.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1131_0 = asuint((fxo_precise_1131));
            r5.y = fxo_ssa_1131_0.y;
        }
        else if (AnimationProgressModes == 1) {
            precise float4 fxo_precise_1178 = (asfloat(r3.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1178_0 = asuint((fxo_precise_1178));
            r5.y = fxo_ssa_1178_0.y;
        }
        else {
            precise float4 fxo_precise_1051 = (asfloat(r3.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1051_0 = asuint((fxo_precise_1051));
            r5.y = fxo_ssa_1051_0.y;
        }
        r5.z = asuint((asfloat(((asfloat(r5.yyyy) >= (-asfloat(r5.yyyy)))) ? 0xffffffffu : 0u))).z;
        r5.y = asuint((frac(abs(asfloat(r5.yyyy))))).y;
        r5.y = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r5.yyyy) : (-asfloat(r5.yyyy)))).y;
        precise float4 fxo_tmp_precise_s206 = (asfloat(r5.yyyy) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
        uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
        r7.z = fxo_tmp_ssa_s207.z;
        if (AnimationProgressModes == 0) {
            precise float4 fxo_precise_1171 = (asfloat(r6.zzzz) * asfloat(r3.wwww));
            uint4 fxo_ssa_1171_0 = asuint((fxo_precise_1171));
            r3.w = fxo_ssa_1171_0.w;
        }
        else if (AnimationProgressModes == 1) {
            precise float4 fxo_precise_1218 = (asfloat(r6.zzzz) * asfloat(r3.wwww));
            uint4 fxo_ssa_1218_0 = asuint((fxo_precise_1218));
            r3.w = fxo_ssa_1218_0.w;
        }
        else {
            precise float4 fxo_precise_1091 = (asfloat(r6.zzzz) * asfloat(r3.wwww));
            uint4 fxo_ssa_1091_0 = asuint((fxo_precise_1091));
            r3.w = fxo_ssa_1091_0.w;
        }
        r7.w = asuint((floor(asfloat(r3.wwww)))).w;
        precise float4 fxo_tmp_precise_s208 = (asfloat(r4) + asfloat(r7));
        r7.xyzw = asuint((fxo_tmp_precise_s208)).xyzw;
        precise float4 fxo_tmp_precise_s209 = (asfloat(r6) * asfloat(r7));
        o1.xyzw = (fxo_tmp_precise_s209).xyzw;
    }
    else {
        o1.xyzw = (asfloat(r4)).xyzw;
    }
    if (AnimationProgressModes == 0) {
        precise float4 fxo_tmp_precise_s80 = (float4(0.5f, 0.5f, 0.0f, 0.0f) * asfloat(fxo_icb_0[asuint((asfloat(r1.xxxx)).x)]).xyxx);
        uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
        precise float4 fxo_tmp_precise_s82 = (asfloat(r1.yyyy) * asfloat(uint4(asuint(fxo_tmp_ssa_s81).x, asuint(fxo_tmp_ssa_s81).y, asuint(fxo_tmp_ssa_s81).x, asuint(fxo_tmp_ssa_s81).x)));
        uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
        precise float4 fxo_tmp_precise_s84 = (asfloat(r2.yzxy) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yzxy));
        uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
        r1.xy = asuint(fxo_tmp_ssa_s83).xy;
        r4.xyz = asuint(fxo_tmp_ssa_s85).xyz;
    }
    else if (AnimationProgressModes == 1) {
        precise float4 fxo_tmp_precise_s274 = (float4(0.5f, 0.5f, 0.0f, 0.0f) * asfloat(fxo_icb_1[asuint((asfloat(r1.xxxx)).x)]).xyxx);
        uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
        precise float4 fxo_tmp_precise_s276 = (asfloat(r1.yyyy) * asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
        uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
        precise float4 fxo_tmp_precise_s84 = (asfloat(r2.yzxy) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yzxy));
        uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
        r1.xy = asuint(fxo_tmp_ssa_s277).xy;
        r4.xyz = asuint(fxo_tmp_ssa_s85).xyz;
    }
    else {
        precise float4 fxo_tmp_precise_s288 = (float4(0.5f, 0.5f, 0.0f, 0.0f) * asfloat(fxo_icb_2[asuint((asfloat(r1.xxxx)).x)]).xyxx);
        uint4 fxo_tmp_ssa_s289 = asuint((fxo_tmp_precise_s288));
        precise float4 fxo_tmp_precise_s290 = (asfloat(r1.yyyy) * asfloat(uint4(asuint(fxo_tmp_ssa_s289).x, asuint(fxo_tmp_ssa_s289).y, asuint(fxo_tmp_ssa_s289).x, asuint(fxo_tmp_ssa_s289).x)));
        uint4 fxo_tmp_ssa_s291 = asuint((fxo_tmp_precise_s290));
        precise float4 fxo_tmp_precise_s84 = (asfloat(r2.yzxy) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yzxy));
        uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
        r1.xy = asuint(fxo_tmp_ssa_s291).xy;
        r4.xyz = asuint(fxo_tmp_ssa_s85).xyz;
    }
    if (asuint((asuint(float4(g_sizeOverLifetime, g_influenceOverLifetime, g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        precise float4 fxo_tmp_precise_s212 = mad(asfloat(r1.zzzz), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
        r6.x = fxo_tmp_ssa_s213.x;
        r6.y = asuint(((0.5f).xxxx)).y;
        r6.z = asuint((float4(g_sizeOverLifetime, g_influenceOverLifetime, g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).xxxx)).z;
        r3.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        precise float4 fxo_tmp_precise_s214 = (asfloat(r1.xyxx) * asfloat(r3.wwww));
        uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
        r1.xy = fxo_tmp_ssa_s215.xy;
    }
    precise float4 fxo_tmp_expr_s86 = float4(g_ranfomFramerange.x, g_ranfomFramerange.y, g_pivotOffset.x, g_pivotOffset.y);
    precise float4 fxo_tmp_precise_s87 = (fxo_tmp_expr_s86.zzwz + fxo_tmp_expr_s86.zzwz);
    uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
    precise float4 fxo_tmp_precise_s89 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s88).y, asuint(fxo_tmp_ssa_s88).z, asuint(fxo_tmp_ssa_s88).y, asuint(fxo_tmp_ssa_s88).y)), abs(asfloat(r1.xyxx)), asfloat(r1.xyxx));
    uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
    r5.yz = asuint(fxo_tmp_ssa_s88).yz;
    r6.xy = asuint(fxo_tmp_ssa_s90).xy;
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        r1.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
        r1.xy = asuint((asfloat(g_particlesStatic.Load4(asuint(r1.xxxx).x)).xyxx)).xy;
        r5.yz = (r1.xxxx >> (uint4(0u, 17u, 6u, 0u) & 31u)).yz;
        r5.yz = ((r5.yyzy & uint4(0u, 32752u, 32752u, 0u))).yz;
        r7.yz = asuint((float4(f16tof32(asuint(r5.yyzy).x), f16tof32(asuint(r5.yyzy).y), f16tof32(asuint(r5.yyzy).z), f16tof32(asuint(r5.yyzy).w)))).yz;
        r1.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r1.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
        r7.x = asuint((float4(f16tof32(asuint(r1.xxxx).x), f16tof32(asuint(r1.xxxx).y), f16tof32(asuint(r1.xxxx).z), f16tof32(asuint(r1.xxxx).w)))).x;
        precise float4 fxo_tmp_precise_s216 = mad(asfloat(r7.xxyz), float4(0.0f, 2.0f, 2.0f, 2.0f), float4(0.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
        r5.yzw = fxo_tmp_ssa_s217.yzw;
        precise float4 fxo_tmp_precise_s218 = (asfloat(r1.yyyy) * (3.1415927f).xxxx);
        uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
        r1.x = fxo_tmp_ssa_s219.x;
        r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
        r7.x = asuint((cos(asfloat(r1.xxxx)))).x;
        precise float4 fxo_tmp_precise_s220 = (asfloat(r1.xxxx) * asfloat(r5.yyzw));
        uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
        r5.yzw = fxo_tmp_ssa_s221.yzw;
        r6.z = asuint(((0.0f).xxxx)).z;
        precise float4 fxo_tmp_precise_s222 = (asfloat(r6.zzxy) * asfloat(r5.zzwy));
        uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
        r7.yzw = fxo_tmp_ssa_s223.yzw;
        precise float4 fxo_tmp_precise_s224 = mad(asfloat(r5.yyzw), asfloat(r6.xxyz), (-asfloat(r7.yyzw)));
        uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
        r7.yzw = fxo_tmp_ssa_s225.yzw;
        precise float4 fxo_tmp_precise_s226 = mad(asfloat(r7.xxxx), asfloat(r6.yzxy), asfloat(r7.yzwy));
        uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
        r7.xyz = fxo_tmp_ssa_s227.xyz;
        precise float4 fxo_tmp_precise_s228 = (asfloat(r5.yzwy) * asfloat(r7.xyzx));
        uint4 fxo_tmp_ssa_s229 = asuint((fxo_tmp_precise_s228));
        r8.xyz = fxo_tmp_ssa_s229.xyz;
        precise float4 fxo_tmp_precise_s230 = mad(asfloat(r5.wwyz), asfloat(r7.yyzx), (-asfloat(r8.xxyz)));
        uint4 fxo_tmp_ssa_s231 = asuint((fxo_tmp_precise_s230));
        r5.yzw = fxo_tmp_ssa_s231.yzw;
        precise float4 fxo_tmp_precise_s232 = mad(asfloat(r5.yzwy), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s233 = asuint((fxo_tmp_precise_s232));
        r6.xyz = fxo_tmp_ssa_s233.xyz;
    }
    else {
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx)).x) != 0u) {
            r0.yz = (asint((r0.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
            r7.xyzw = (((r0.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
            r0.x = (((r7.yyyy * r7.zzzz) + r7.xxxx)).x;
            r0.y = (((r7.zzzz * r0.xxxx) + r7.yyyy)).y;
            r0.z = (((r0.xxxx * r0.yyyy) + r7.zzzz)).z;
            r5.yzw = (r0.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
            r0.xyz = ((uint4)((asuint(r0.xyzx) ^ asuint(r5.yzwy)))).xyz;
            r7.y = (((r0.yyyy * r0.zzzz) + r0.xxxx)).y;
            r7.z = (((r0.zzzz * r7.yyyy) + r0.yyyy)).z;
            r7.x = (((r7.yyyy * r7.zzzz) + r0.zzzz)).x;
            r0.xyz = (r7.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
            r0.xyz = (asint((r0.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
            precise float4 fxo_tmp_precise_s234 = (asfloat(r0.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
            r0.xyz = fxo_tmp_ssa_s235.xyz;
            r0.xyz = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r0.xyzx) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).zxyz)).xyz;
            r1.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
            r1.y = asuint((asfloat(((asfloat(r1.xxxx) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r1.x = asuint((rsqrt(asfloat(r1.xxxx)))).x;
            if (AnimationProgressModes == 0) {
                precise float4 fxo_precise_1617 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1617_0 = asuint((fxo_precise_1617));
                r0.xyz = fxo_ssa_1617_0.xyz;
            }
            else if (AnimationProgressModes == 1) {
                precise float4 fxo_precise_1664 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1664_0 = asuint((fxo_precise_1664));
                r0.xyz = fxo_ssa_1664_0.xyz;
            }
            else {
                precise float4 fxo_precise_1537 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1537_0 = asuint((fxo_precise_1537));
                r0.xyz = fxo_ssa_1537_0.xyz;
            }
            r0.xyz = asuint((asuint(asfloat(r1.yyyy)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r0.xyzx))).xyz;
            r1.x = (r7.wwww >> ((28u).xxxx & 31u)).x;
            r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
            r1.x = (r7.wwww >> (r1.xxxx & 31u)).x;
            r1.x = ((uint4)((asuint(r7.wwww) ^ asuint(r1.xxxx)))).x;
            r1.x = ((r1.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r1.y = (r1.xxxx >> ((22u).xxxx & 31u)).y;
            r1.x = ((uint4)((asuint(r1.xxxx) ^ asuint(r1.yyyy)))).x;
            r1.x = (((r1.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r1.y = (r1.xxxx >> ((28u).xxxx & 31u)).y;
            r1.y = (asint((r1.yyyy + (4u).xxxx))).y;
            r1.y = (r1.xxxx >> (r1.yyyy & 31u)).y;
            r1.x = ((uint4)((asuint(r1.xxxx) ^ asuint(r1.yyyy)))).x;
            r1.x = ((r1.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r1.y = (r1.xxxx >> ((22u).xxxx & 31u)).y;
            r1.x = ((uint4)((asuint(r1.xxxx) ^ asuint(r1.yyyy)))).x;
            r1.y = (r1.xxxx >> ((9u).xxxx & 31u)).y;
            r1.y = (asint((r1.yyyy + (1065353216u).xxxx))).y;
            precise float4 fxo_tmp_precise_s238 = (asfloat(r1.yyyy) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
            r1.y = fxo_tmp_ssa_s239.y;
            precise float4 fxo_tmp_expr_s240 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
            precise float4 fxo_tmp_precise_s241 = ((-fxo_tmp_expr_s240.xxxx) + fxo_tmp_expr_s240.yyyy);
            uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
            r3.w = fxo_tmp_ssa_s242.w;
            precise float4 fxo_tmp_precise_s243 = mad(asfloat(r1.yyyy), asfloat(r3.wwww), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
            uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
            r1.y = fxo_tmp_ssa_s244.y;
            r1.x = (((r1.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r3.w = (r1.xxxx >> ((28u).xxxx & 31u)).w;
            r3.w = (asint((r3.wwww + (4u).xxxx))).w;
            r3.w = (r1.xxxx >> (r3.wwww & 31u)).w;
            r1.x = ((uint4)((asuint(r1.xxxx) ^ asuint(r3.wwww)))).x;
            r1.x = ((r1.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r3.w = (r1.xxxx >> ((22u).xxxx & 31u)).w;
            r1.x = ((uint4)((asuint(r1.xxxx) ^ asuint(r3.wwww)))).x;
            r1.x = (r1.xxxx >> ((9u).xxxx & 31u)).x;
            r1.x = (asint((r1.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s245 = (asfloat(r1.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s246 = asuint((fxo_tmp_precise_s245));
            r1.x = fxo_tmp_ssa_s246.x;
            precise float4 fxo_tmp_precise_s247 = (asfloat(r1.xxxx) * (6.2831855f).xxxx);
            uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
            r3.w = fxo_tmp_ssa_s248.w;
            precise float4 fxo_tmp_expr_s249 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
            precise float4 fxo_tmp_precise_s250 = ((-fxo_tmp_expr_s249.xxxx) + fxo_tmp_expr_s249.yyyy);
            uint4 fxo_tmp_ssa_s251 = asuint((fxo_tmp_precise_s250));
            r4.w = fxo_tmp_ssa_s251.w;
            precise float4 fxo_tmp_precise_s252 = mad(asfloat(r1.xxxx), asfloat(r4.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
            uint4 fxo_tmp_ssa_s253 = asuint((fxo_tmp_precise_s252));
            r1.x = fxo_tmp_ssa_s253.x;
            precise float4 fxo_tmp_precise_s254 = (asfloat(r1.xxxx) * (0.017453292f).xxxx);
            uint4 fxo_tmp_ssa_s255 = asuint((fxo_tmp_precise_s254));
            r1.x = fxo_tmp_ssa_s255.x;
            r1.x = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.wwww) : asfloat(r1.xxxx))).x;
            precise float4 fxo_tmp_precise_s256 = mad(asfloat(r1.yyyy), asfloat(r0.wwww), asfloat(r1.xxxx));
            uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
            r1.x = fxo_tmp_ssa_s257.x;
            precise float4 fxo_tmp_precise_s258 = (asfloat(r1.xxxx) * (0.5f).xxxx);
            uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
            r1.x = fxo_tmp_ssa_s259.x;
            r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
            r7.x = asuint((cos(asfloat(r1.xxxx)))).x;
            if (AnimationProgressModes == 0) {
                precise float4 fxo_precise_1933 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1933_0 = asuint((fxo_precise_1933));
                r0.xyz = fxo_ssa_1933_0.xyz;
            }
            else if (AnimationProgressModes == 1) {
                precise float4 fxo_precise_1980 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1980_0 = asuint((fxo_precise_1980));
                r0.xyz = fxo_ssa_1980_0.xyz;
            }
            else {
                precise float4 fxo_precise_1853 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1853_0 = asuint((fxo_precise_1853));
                r0.xyz = fxo_ssa_1853_0.xyz;
            }
            r6.w = asuint(((0.0f).xxxx)).w;
            precise float4 fxo_tmp_precise_s260 = (asfloat(r6.wwxy) * asfloat(r0.yyzx));
            uint4 fxo_tmp_ssa_s261 = asuint((fxo_tmp_precise_s260));
            r5.yzw = fxo_tmp_ssa_s261.yzw;
            precise float4 fxo_tmp_precise_s262 = mad(asfloat(r0.xxyz), asfloat(r6.xxyw), (-asfloat(r5.yyzw)));
            uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
            r5.yzw = fxo_tmp_ssa_s263.yzw;
            precise float4 fxo_tmp_precise_s264 = mad(asfloat(r7.xxxx), asfloat(r6.yywx), asfloat(r5.yyzw));
            uint4 fxo_tmp_ssa_s265 = asuint((fxo_tmp_precise_s264));
            r5.yzw = fxo_tmp_ssa_s265.yzw;
            precise float4 fxo_tmp_precise_s266 = (asfloat(r0.xyzx) * asfloat(r5.yzwy));
            uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
            r7.xyz = fxo_tmp_ssa_s267.xyz;
            precise float4 fxo_tmp_precise_s268 = mad(asfloat(r0.zxyz), asfloat(r5.zwyz), (-asfloat(r7.xyzx)));
            uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
            r0.xyz = fxo_tmp_ssa_s269.xyz;
            precise float4 fxo_tmp_precise_s270 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r6.xywx));
            uint4 fxo_tmp_ssa_s271 = asuint((fxo_tmp_precise_s270));
            r6.xyz = fxo_tmp_ssa_s271.xyz;
        }
        else {
            r6.z = asuint(((0.0f).xxxx)).z;
        }
    }
    if (AnimationProgressModes == 0 || AnimationProgressModes == 1) {
    }
    else {
        float4 fxo_expr_103 = dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx;
        float4 fxo_expr_104 = dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx;
        uint4 fxo_ssa_1942_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_104).x, asuint(fxo_expr_104).x, asuint(fxo_expr_104).x, asuint(fxo_expr_104).x)))));
        precise float4 fxo_precise_1947 = (asfloat(uint4(fxo_ssa_1942_0.x, fxo_ssa_1942_0.x, fxo_ssa_1942_0.x, fxo_ssa_1942_0.x)) * asfloat(r3.xyzx));
        uint4 fxo_ssa_1947_0 = asuint((fxo_precise_1947));
        uint4 fxo_expr_105 = asuint(fxo_expr_103);
        uint4 fxo_expr_106 = uint4(fxo_expr_105.x, fxo_expr_105.x, fxo_expr_105.x, fxo_expr_105.x);
        bool4 fxo_expr_107 = (asfloat(fxo_expr_106) == (0.0f).xxxx);
        float4 fxo_expr_108 = asfloat((fxo_expr_107) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_1954_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_108).y, asuint(fxo_expr_108).y, asuint(fxo_expr_108).y, asuint(fxo_expr_108).y))) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(asuint(fxo_ssa_1947_0).x, asuint(fxo_ssa_1947_0).y, asuint(fxo_ssa_1947_0).z, asuint(fxo_ssa_1947_0).x))));
        float4 fxo_tmp_expr_s100 = dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx;
        uint4 fxo_tmp_ssa_s101 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x)))));
        precise float4 fxo_tmp_precise_s102 = (asfloat(uint4(fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
        precise float4 fxo_precise_1985 = (asfloat(uint4(fxo_ssa_1954_0.z, fxo_ssa_1954_0.x, fxo_ssa_1954_0.y, fxo_ssa_1954_0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x)));
        uint4 fxo_ssa_1985_0 = asuint((fxo_precise_1985));
        precise float4 fxo_precise_1992 = mad(asfloat(uint4(fxo_ssa_1954_0.y, fxo_ssa_1954_0.z, fxo_ssa_1954_0.x, fxo_ssa_1954_0.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y)), (-asfloat(uint4(asuint(fxo_ssa_1985_0).x, asuint(fxo_ssa_1985_0).y, asuint(fxo_ssa_1985_0).z, asuint(fxo_ssa_1985_0).x))));
        uint4 fxo_ssa_1992_0 = asuint((fxo_precise_1992));
        uint4 fxo_expr_110 = asuint(fxo_ssa_1992_0);
        uint4 fxo_expr_111 = uint4(fxo_expr_110.x, fxo_expr_110.y, fxo_expr_110.z, fxo_expr_110.x);
        float4 fxo_expr_112 = asfloat(fxo_expr_111);
        float4 fxo_expr_113 = dot(fxo_expr_112.xyz, fxo_expr_112.xyz).xxxx;
        uint4 fxo_ssa_2009_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_113).x, asuint(fxo_expr_113).x, asuint(fxo_expr_113).x, asuint(fxo_expr_113).x)))));
        precise float4 fxo_precise_2014 = (asfloat(uint4(fxo_ssa_2009_0.x, fxo_ssa_2009_0.x, fxo_ssa_2009_0.x, fxo_ssa_2009_0.x)) * asfloat(uint4(asuint(fxo_ssa_1992_0).x, asuint(fxo_ssa_1992_0).y, asuint(fxo_ssa_1992_0).z, asuint(fxo_ssa_1992_0).x)));
        uint4 fxo_ssa_2014_0 = asuint((fxo_precise_2014));
        precise float4 fxo_precise_2021 = (asfloat(uint4(fxo_ssa_1954_0.z, fxo_ssa_1954_0.x, fxo_ssa_1954_0.y, fxo_ssa_1954_0.z)) * asfloat(uint4(asuint(fxo_ssa_2014_0).y, asuint(fxo_ssa_2014_0).z, asuint(fxo_ssa_2014_0).x, asuint(fxo_ssa_2014_0).y)));
        uint4 fxo_ssa_2021_0 = asuint((fxo_precise_2021));
        precise float4 fxo_precise_2028 = mad(asfloat(uint4(fxo_ssa_1954_0.y, fxo_ssa_1954_0.z, fxo_ssa_1954_0.x, fxo_ssa_1954_0.y)), asfloat(uint4(asuint(fxo_ssa_2014_0).z, asuint(fxo_ssa_2014_0).x, asuint(fxo_ssa_2014_0).y, asuint(fxo_ssa_2014_0).z)), (-asfloat(uint4(asuint(fxo_ssa_2021_0).x, asuint(fxo_ssa_2021_0).y, asuint(fxo_ssa_2021_0).z, asuint(fxo_ssa_2021_0).x))));
        uint4 fxo_ssa_2028_0 = asuint((fxo_precise_2028));
        uint4 fxo_expr_114 = asuint(fxo_ssa_2028_0);
        uint4 fxo_expr_115 = uint4(fxo_expr_114.x, fxo_expr_114.y, fxo_expr_114.z, fxo_expr_114.x);
        float4 fxo_expr_116 = asfloat(fxo_expr_115);
        float4 fxo_expr_117 = dot(fxo_expr_116.xyz, fxo_expr_116.xyz).xxxx;
        uint4 fxo_ssa_2045_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_117).x, asuint(fxo_expr_117).x, asuint(fxo_expr_117).x, asuint(fxo_expr_117).x)))));
        precise float4 fxo_precise_2050 = (asfloat(uint4(fxo_ssa_2045_0.x, fxo_ssa_2045_0.x, fxo_ssa_2045_0.x, fxo_ssa_2045_0.x)) * asfloat(uint4(asuint(fxo_ssa_2028_0).x, asuint(fxo_ssa_2028_0).y, asuint(fxo_ssa_2028_0).z, asuint(fxo_ssa_2028_0).x)));
        uint4 fxo_ssa_2050_0 = asuint((fxo_precise_2050));
        precise float4 fxo_precise_2057 = (asfloat(uint4(fxo_ssa_1954_0.x, fxo_ssa_1954_0.y, fxo_ssa_1954_0.z, fxo_ssa_1954_0.x)) * asfloat(r6.yyyy));
        uint4 fxo_ssa_2057_0 = asuint((fxo_precise_2057));
        precise float4 fxo_precise_2064 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_ssa_2014_0).x, asuint(fxo_ssa_2014_0).y, asuint(fxo_ssa_2014_0).z, asuint(fxo_ssa_2014_0).x)), asfloat(uint4(asuint(fxo_ssa_2057_0).x, asuint(fxo_ssa_2057_0).y, asuint(fxo_ssa_2057_0).z, asuint(fxo_ssa_2057_0).x)));
        uint4 fxo_ssa_2064_0 = asuint((fxo_precise_2064));
        precise float4 fxo_precise_2073 = mad(asfloat(r6.zzzz), asfloat(uint4(asuint(fxo_ssa_2050_0).x, asuint(fxo_ssa_2050_0).y, asuint(fxo_ssa_2050_0).z, asuint(fxo_ssa_2050_0).x)), asfloat(uint4(asuint(fxo_ssa_2064_0).x, asuint(fxo_ssa_2064_0).y, asuint(fxo_ssa_2064_0).z, asuint(fxo_ssa_2064_0).x)));
        uint4 fxo_ssa_2073_0 = asuint((fxo_precise_2073));
        precise float4 fxo_precise_2082 = (asfloat(uint4(asuint(fxo_ssa_2073_0).x, asuint(fxo_ssa_2073_0).y, asuint(fxo_ssa_2073_0).z, asuint(fxo_ssa_2073_0).x)) + asfloat(r2.xyzx));
        uint4 fxo_ssa_2082_0 = asuint((fxo_precise_2082));
        precise float4 fxo_precise_2089 = (asfloat(uint4(asuint(fxo_ssa_2082_0).y, asuint(fxo_ssa_2082_0).y, asuint(fxo_ssa_2082_0).y, asuint(fxo_ssa_2082_0).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
        precise float4 fxo_precise_2097 = mad(asfloat(uint4(asuint(fxo_ssa_2082_0).x, asuint(fxo_ssa_2082_0).x, asuint(fxo_ssa_2082_0).x, asuint(fxo_ssa_2082_0).x)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), fxo_precise_2089);
        precise float4 fxo_precise_2107 = mad(asfloat(uint4(asuint(fxo_ssa_2082_0).z, asuint(fxo_ssa_2082_0).z, asuint(fxo_ssa_2082_0).z, asuint(fxo_ssa_2082_0).z)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_precise_2097);
        precise float4 fxo_precise_2117 = (fxo_precise_2107 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
        precise float4 fxo_tmp_precise_s138 = (asfloat(r2.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
        precise float4 fxo_tmp_precise_s140 = mad(asfloat(r2.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s139).x, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).x)));
        uint4 fxo_tmp_ssa_s141 = asuint((fxo_tmp_precise_s140));
        precise float4 fxo_tmp_precise_s142 = mad(asfloat(r2.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s141).x, asuint(fxo_tmp_ssa_s141).y, asuint(fxo_tmp_ssa_s141).z, asuint(fxo_tmp_ssa_s141).x)));
        uint4 fxo_tmp_ssa_s143 = asuint((fxo_tmp_precise_s142));
        precise float4 fxo_tmp_precise_s144 = (asfloat(uint4(asuint(fxo_tmp_ssa_s143).x, asuint(fxo_tmp_ssa_s143).y, asuint(fxo_tmp_ssa_s143).z, asuint(fxo_tmp_ssa_s143).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s145 = asuint((fxo_tmp_precise_s144));
        precise float4 fxo_tmp_precise_s146 = (asfloat(r6.xyzx) + asfloat(uint4(asuint(fxo_tmp_ssa_s145).x, asuint(fxo_tmp_ssa_s145).y, asuint(fxo_tmp_ssa_s145).z, asuint(fxo_tmp_ssa_s145).x)));
        uint4 fxo_tmp_ssa_s147 = asuint((fxo_tmp_precise_s146));
        precise float4 fxo_tmp_precise_s148 = (asfloat(uint4(asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y)) * float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]));
        precise float4 fxo_tmp_precise_s149 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x)), float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]), fxo_tmp_precise_s148);
        precise float4 fxo_tmp_precise_s150 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z)), float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]), fxo_tmp_precise_s149);
        precise float4 fxo_tmp_precise_s151 = (fxo_tmp_precise_s150 + float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]));
        uint4 fxo_ssa_2204_0 = asuint((asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).wwww) != 0u ? fxo_precise_2117 : fxo_tmp_precise_s151));
        precise float4 fxo_tmp_precise_s153 = (asfloat(r2.xyzx) + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
        uint4 fxo_tmp_expr_s155 = asuint(fxo_tmp_ssa_s154);
        uint4 fxo_tmp_expr_s156 = uint4(fxo_tmp_expr_s155.x, fxo_tmp_expr_s155.y, fxo_tmp_expr_s155.z, fxo_tmp_expr_s155.x);
        float4 fxo_tmp_expr_s157 = asfloat(fxo_tmp_expr_s156);
        float4 fxo_tmp_expr_s158 = dot(fxo_tmp_expr_s157.xyz, fxo_tmp_expr_s157.xyz).xxxx;
        uint4 fxo_tmp_ssa_s159 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x)))));
        precise float4 fxo_tmp_precise_s160 = (asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x)) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww);
        uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
        precise float4 fxo_tmp_precise_s162 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x)) / float4(g_visTunnelParticlesParams.workingDistance, g_visTunnelParticlesParams.screenSpaceFactor, g_visTunnelParticlesParams.nearConeRadius, g_visTunnelParticlesParams.farConeRadius).xxxx));
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        uint4 fxo_tmp_ssa_s164 = asuint((asfloat(uint4(f32tof16(asfloat(r5.xxxx).x), f32tof16(asfloat(r5.xxxx).y), f32tof16(asfloat(r5.xxxx).z), f32tof16(asfloat(r5.xxxx).w)))));
        o3.x = (asfloat((asuint(uint4(fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y)) & ~(((0xffffffffu >> ((32u - min(asuint((16u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((16u).xxxx), 32u) != 0u))) << (asuint((16u).xxxx) & 31u))) | ((asuint(r2.wwww) << (asuint((16u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((16u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((16u).xxxx), 32u) != 0u))) << (asuint((16u).xxxx) & 31u))))).x;
        uint4 fxo_tmp_ssa_s165 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).x), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).y), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).z), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).w)))));
        o3.y = asfloat((((uint4(fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y)))).y;
        uint4 fxo_tmp_ssa_s166 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).x), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).y), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).z), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).w)))));
        uint4 fxo_tmp_ssa_s167 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).x), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).y), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).z), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).w)))));
        o3.z = asfloat((((uint4(fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x)))).z;
        r0.x = fxo_tmp_ssa_s166.x;
        r0.y = fxo_tmp_ssa_s167.y;
        r0.z = fxo_tmp_ssa_s165.z;
        r1.x = fxo_ssa_2045_0.x;
        r3.xyzw = fxo_ssa_2204_0.xyzw;
        r4.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
    }
    if (AnimationProgressModes == 0) {
        float4 fxo_expr_104 = dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx;
        float4 fxo_expr_105 = dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx;
        uint4 fxo_ssa_2022_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_105).x, asuint(fxo_expr_105).x, asuint(fxo_expr_105).x, asuint(fxo_expr_105).x)))));
        precise float4 fxo_precise_2027 = (asfloat(uint4(fxo_ssa_2022_0.x, fxo_ssa_2022_0.x, fxo_ssa_2022_0.x, fxo_ssa_2022_0.x)) * asfloat(r3.xyzx));
        uint4 fxo_ssa_2027_0 = asuint((fxo_precise_2027));
        uint4 fxo_expr_106 = asuint(fxo_expr_104);
        uint4 fxo_expr_107 = uint4(fxo_expr_106.x, fxo_expr_106.x, fxo_expr_106.x, fxo_expr_106.x);
        bool4 fxo_expr_108 = (asfloat(fxo_expr_107) == (0.0f).xxxx);
        float4 fxo_expr_109 = asfloat((fxo_expr_108) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_2034_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_109).y, asuint(fxo_expr_109).y, asuint(fxo_expr_109).y, asuint(fxo_expr_109).y))) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(asuint(fxo_ssa_2027_0).x, asuint(fxo_ssa_2027_0).y, asuint(fxo_ssa_2027_0).z, asuint(fxo_ssa_2027_0).x))));
        float4 fxo_tmp_expr_s100 = dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx;
        uint4 fxo_tmp_ssa_s101 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x)))));
        precise float4 fxo_tmp_precise_s102 = (asfloat(uint4(fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
        precise float4 fxo_precise_2065 = (asfloat(uint4(fxo_ssa_2034_0.z, fxo_ssa_2034_0.x, fxo_ssa_2034_0.y, fxo_ssa_2034_0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x)));
        uint4 fxo_ssa_2065_0 = asuint((fxo_precise_2065));
        precise float4 fxo_precise_2072 = mad(asfloat(uint4(fxo_ssa_2034_0.y, fxo_ssa_2034_0.z, fxo_ssa_2034_0.x, fxo_ssa_2034_0.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y)), (-asfloat(uint4(asuint(fxo_ssa_2065_0).x, asuint(fxo_ssa_2065_0).y, asuint(fxo_ssa_2065_0).z, asuint(fxo_ssa_2065_0).x))));
        uint4 fxo_ssa_2072_0 = asuint((fxo_precise_2072));
        uint4 fxo_expr_111 = asuint(fxo_ssa_2072_0);
        uint4 fxo_expr_112 = uint4(fxo_expr_111.x, fxo_expr_111.y, fxo_expr_111.z, fxo_expr_111.x);
        float4 fxo_expr_113 = asfloat(fxo_expr_112);
        float4 fxo_expr_114 = dot(fxo_expr_113.xyz, fxo_expr_113.xyz).xxxx;
        uint4 fxo_ssa_2089_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_114).x, asuint(fxo_expr_114).x, asuint(fxo_expr_114).x, asuint(fxo_expr_114).x)))));
        precise float4 fxo_precise_2094 = (asfloat(uint4(fxo_ssa_2089_0.x, fxo_ssa_2089_0.x, fxo_ssa_2089_0.x, fxo_ssa_2089_0.x)) * asfloat(uint4(asuint(fxo_ssa_2072_0).x, asuint(fxo_ssa_2072_0).y, asuint(fxo_ssa_2072_0).z, asuint(fxo_ssa_2072_0).x)));
        uint4 fxo_ssa_2094_0 = asuint((fxo_precise_2094));
        precise float4 fxo_precise_2101 = (asfloat(uint4(fxo_ssa_2034_0.z, fxo_ssa_2034_0.x, fxo_ssa_2034_0.y, fxo_ssa_2034_0.z)) * asfloat(uint4(asuint(fxo_ssa_2094_0).y, asuint(fxo_ssa_2094_0).z, asuint(fxo_ssa_2094_0).x, asuint(fxo_ssa_2094_0).y)));
        uint4 fxo_ssa_2101_0 = asuint((fxo_precise_2101));
        precise float4 fxo_precise_2108 = mad(asfloat(uint4(fxo_ssa_2034_0.y, fxo_ssa_2034_0.z, fxo_ssa_2034_0.x, fxo_ssa_2034_0.y)), asfloat(uint4(asuint(fxo_ssa_2094_0).z, asuint(fxo_ssa_2094_0).x, asuint(fxo_ssa_2094_0).y, asuint(fxo_ssa_2094_0).z)), (-asfloat(uint4(asuint(fxo_ssa_2101_0).x, asuint(fxo_ssa_2101_0).y, asuint(fxo_ssa_2101_0).z, asuint(fxo_ssa_2101_0).x))));
        uint4 fxo_ssa_2108_0 = asuint((fxo_precise_2108));
        uint4 fxo_expr_115 = asuint(fxo_ssa_2108_0);
        uint4 fxo_expr_116 = uint4(fxo_expr_115.x, fxo_expr_115.y, fxo_expr_115.z, fxo_expr_115.x);
        float4 fxo_expr_117 = asfloat(fxo_expr_116);
        float4 fxo_expr_118 = dot(fxo_expr_117.xyz, fxo_expr_117.xyz).xxxx;
        uint4 fxo_ssa_2125_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_118).x, asuint(fxo_expr_118).x, asuint(fxo_expr_118).x, asuint(fxo_expr_118).x)))));
        precise float4 fxo_precise_2130 = (asfloat(uint4(fxo_ssa_2125_0.x, fxo_ssa_2125_0.x, fxo_ssa_2125_0.x, fxo_ssa_2125_0.x)) * asfloat(uint4(asuint(fxo_ssa_2108_0).x, asuint(fxo_ssa_2108_0).y, asuint(fxo_ssa_2108_0).z, asuint(fxo_ssa_2108_0).x)));
        uint4 fxo_ssa_2130_0 = asuint((fxo_precise_2130));
        precise float4 fxo_precise_2137 = (asfloat(uint4(fxo_ssa_2034_0.x, fxo_ssa_2034_0.y, fxo_ssa_2034_0.z, fxo_ssa_2034_0.x)) * asfloat(r6.yyyy));
        uint4 fxo_ssa_2137_0 = asuint((fxo_precise_2137));
        precise float4 fxo_precise_2144 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_ssa_2094_0).x, asuint(fxo_ssa_2094_0).y, asuint(fxo_ssa_2094_0).z, asuint(fxo_ssa_2094_0).x)), asfloat(uint4(asuint(fxo_ssa_2137_0).x, asuint(fxo_ssa_2137_0).y, asuint(fxo_ssa_2137_0).z, asuint(fxo_ssa_2137_0).x)));
        uint4 fxo_ssa_2144_0 = asuint((fxo_precise_2144));
        precise float4 fxo_precise_2153 = mad(asfloat(r6.zzzz), asfloat(uint4(asuint(fxo_ssa_2130_0).x, asuint(fxo_ssa_2130_0).y, asuint(fxo_ssa_2130_0).z, asuint(fxo_ssa_2130_0).x)), asfloat(uint4(asuint(fxo_ssa_2144_0).x, asuint(fxo_ssa_2144_0).y, asuint(fxo_ssa_2144_0).z, asuint(fxo_ssa_2144_0).x)));
        uint4 fxo_ssa_2153_0 = asuint((fxo_precise_2153));
        precise float4 fxo_precise_2162 = (asfloat(uint4(asuint(fxo_ssa_2153_0).x, asuint(fxo_ssa_2153_0).y, asuint(fxo_ssa_2153_0).z, asuint(fxo_ssa_2153_0).x)) + asfloat(r2.xyzx));
        uint4 fxo_ssa_2162_0 = asuint((fxo_precise_2162));
        precise float4 fxo_precise_2169 = (asfloat(uint4(asuint(fxo_ssa_2162_0).y, asuint(fxo_ssa_2162_0).y, asuint(fxo_ssa_2162_0).y, asuint(fxo_ssa_2162_0).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
        precise float4 fxo_precise_2177 = mad(asfloat(uint4(asuint(fxo_ssa_2162_0).x, asuint(fxo_ssa_2162_0).x, asuint(fxo_ssa_2162_0).x, asuint(fxo_ssa_2162_0).x)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), fxo_precise_2169);
        precise float4 fxo_precise_2187 = mad(asfloat(uint4(asuint(fxo_ssa_2162_0).z, asuint(fxo_ssa_2162_0).z, asuint(fxo_ssa_2162_0).z, asuint(fxo_ssa_2162_0).z)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_precise_2177);
        precise float4 fxo_precise_2197 = (fxo_precise_2187 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
        precise float4 fxo_tmp_precise_s138 = (asfloat(r2.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
        precise float4 fxo_tmp_precise_s140 = mad(asfloat(r2.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s139).x, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).x)));
        uint4 fxo_tmp_ssa_s141 = asuint((fxo_tmp_precise_s140));
        precise float4 fxo_tmp_precise_s142 = mad(asfloat(r2.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s141).x, asuint(fxo_tmp_ssa_s141).y, asuint(fxo_tmp_ssa_s141).z, asuint(fxo_tmp_ssa_s141).x)));
        uint4 fxo_tmp_ssa_s143 = asuint((fxo_tmp_precise_s142));
        precise float4 fxo_tmp_precise_s144 = (asfloat(uint4(asuint(fxo_tmp_ssa_s143).x, asuint(fxo_tmp_ssa_s143).y, asuint(fxo_tmp_ssa_s143).z, asuint(fxo_tmp_ssa_s143).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s145 = asuint((fxo_tmp_precise_s144));
        precise float4 fxo_tmp_precise_s146 = (asfloat(r6.xyzx) + asfloat(uint4(asuint(fxo_tmp_ssa_s145).x, asuint(fxo_tmp_ssa_s145).y, asuint(fxo_tmp_ssa_s145).z, asuint(fxo_tmp_ssa_s145).x)));
        uint4 fxo_tmp_ssa_s147 = asuint((fxo_tmp_precise_s146));
        precise float4 fxo_tmp_precise_s148 = (asfloat(uint4(asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y)) * float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]));
        precise float4 fxo_tmp_precise_s149 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x)), float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]), fxo_tmp_precise_s148);
        precise float4 fxo_tmp_precise_s150 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z)), float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]), fxo_tmp_precise_s149);
        precise float4 fxo_tmp_precise_s151 = (fxo_tmp_precise_s150 + float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]));
        uint4 fxo_ssa_2284_0 = asuint((asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).wwww) != 0u ? fxo_precise_2197 : fxo_tmp_precise_s151));
        precise float4 fxo_tmp_precise_s153 = (asfloat(r2.xyzx) + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
        uint4 fxo_tmp_expr_s155 = asuint(fxo_tmp_ssa_s154);
        uint4 fxo_tmp_expr_s156 = uint4(fxo_tmp_expr_s155.x, fxo_tmp_expr_s155.y, fxo_tmp_expr_s155.z, fxo_tmp_expr_s155.x);
        float4 fxo_tmp_expr_s157 = asfloat(fxo_tmp_expr_s156);
        float4 fxo_tmp_expr_s158 = dot(fxo_tmp_expr_s157.xyz, fxo_tmp_expr_s157.xyz).xxxx;
        uint4 fxo_tmp_ssa_s159 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x)))));
        precise float4 fxo_tmp_precise_s160 = (asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x)) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww);
        uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
        precise float4 fxo_tmp_precise_s162 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x)) / float4(g_visTunnelParticlesParams.workingDistance, g_visTunnelParticlesParams.screenSpaceFactor, g_visTunnelParticlesParams.nearConeRadius, g_visTunnelParticlesParams.farConeRadius).xxxx));
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        uint4 fxo_tmp_ssa_s164 = asuint((asfloat(uint4(f32tof16(asfloat(r5.xxxx).x), f32tof16(asfloat(r5.xxxx).y), f32tof16(asfloat(r5.xxxx).z), f32tof16(asfloat(r5.xxxx).w)))));
        o3.x = (asfloat((asuint(uint4(fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y)) & ~(((0xffffffffu >> ((32u - min(asuint((16u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((16u).xxxx), 32u) != 0u))) << (asuint((16u).xxxx) & 31u))) | ((asuint(r2.wwww) << (asuint((16u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((16u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((16u).xxxx), 32u) != 0u))) << (asuint((16u).xxxx) & 31u))))).x;
        uint4 fxo_tmp_ssa_s165 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).x), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).y), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).z), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).w)))));
        o3.y = asfloat((((uint4(fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y)))).y;
        uint4 fxo_tmp_ssa_s166 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).x), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).y), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).z), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).w)))));
        uint4 fxo_tmp_ssa_s167 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).x), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).y), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).z), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).w)))));
        o3.z = asfloat((((uint4(fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x)))).z;
        r0.x = fxo_tmp_ssa_s166.x;
        r0.y = fxo_tmp_ssa_s167.y;
        r0.z = fxo_tmp_ssa_s165.z;
        r1.x = fxo_ssa_2125_0.x;
        r3.xyzw = fxo_ssa_2284_0.xyzw;
        r4.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
    }
    else if (AnimationProgressModes == 1) {
        float4 fxo_expr_104 = dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx;
        float4 fxo_expr_105 = dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx;
        uint4 fxo_ssa_2069_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_105).x, asuint(fxo_expr_105).x, asuint(fxo_expr_105).x, asuint(fxo_expr_105).x)))));
        precise float4 fxo_precise_2074 = (asfloat(uint4(fxo_ssa_2069_0.x, fxo_ssa_2069_0.x, fxo_ssa_2069_0.x, fxo_ssa_2069_0.x)) * asfloat(r3.xyzx));
        uint4 fxo_ssa_2074_0 = asuint((fxo_precise_2074));
        uint4 fxo_expr_106 = asuint(fxo_expr_104);
        uint4 fxo_expr_107 = uint4(fxo_expr_106.x, fxo_expr_106.x, fxo_expr_106.x, fxo_expr_106.x);
        bool4 fxo_expr_108 = (asfloat(fxo_expr_107) == (0.0f).xxxx);
        float4 fxo_expr_109 = asfloat((fxo_expr_108) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_2081_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_109).y, asuint(fxo_expr_109).y, asuint(fxo_expr_109).y, asuint(fxo_expr_109).y))) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(asuint(fxo_ssa_2074_0).x, asuint(fxo_ssa_2074_0).y, asuint(fxo_ssa_2074_0).z, asuint(fxo_ssa_2074_0).x))));
        float4 fxo_tmp_expr_s100 = dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx;
        uint4 fxo_tmp_ssa_s101 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x, asuint(fxo_tmp_expr_s100).x)))));
        precise float4 fxo_tmp_precise_s102 = (asfloat(uint4(fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x, fxo_tmp_ssa_s101.x)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
        precise float4 fxo_precise_2112 = (asfloat(uint4(fxo_ssa_2081_0.z, fxo_ssa_2081_0.x, fxo_ssa_2081_0.y, fxo_ssa_2081_0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x)));
        uint4 fxo_ssa_2112_0 = asuint((fxo_precise_2112));
        precise float4 fxo_precise_2119 = mad(asfloat(uint4(fxo_ssa_2081_0.y, fxo_ssa_2081_0.z, fxo_ssa_2081_0.x, fxo_ssa_2081_0.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s103).y, asuint(fxo_tmp_ssa_s103).z, asuint(fxo_tmp_ssa_s103).x, asuint(fxo_tmp_ssa_s103).y)), (-asfloat(uint4(asuint(fxo_ssa_2112_0).x, asuint(fxo_ssa_2112_0).y, asuint(fxo_ssa_2112_0).z, asuint(fxo_ssa_2112_0).x))));
        uint4 fxo_ssa_2119_0 = asuint((fxo_precise_2119));
        uint4 fxo_expr_111 = asuint(fxo_ssa_2119_0);
        uint4 fxo_expr_112 = uint4(fxo_expr_111.x, fxo_expr_111.y, fxo_expr_111.z, fxo_expr_111.x);
        float4 fxo_expr_113 = asfloat(fxo_expr_112);
        float4 fxo_expr_114 = dot(fxo_expr_113.xyz, fxo_expr_113.xyz).xxxx;
        uint4 fxo_ssa_2136_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_114).x, asuint(fxo_expr_114).x, asuint(fxo_expr_114).x, asuint(fxo_expr_114).x)))));
        precise float4 fxo_precise_2141 = (asfloat(uint4(fxo_ssa_2136_0.x, fxo_ssa_2136_0.x, fxo_ssa_2136_0.x, fxo_ssa_2136_0.x)) * asfloat(uint4(asuint(fxo_ssa_2119_0).x, asuint(fxo_ssa_2119_0).y, asuint(fxo_ssa_2119_0).z, asuint(fxo_ssa_2119_0).x)));
        uint4 fxo_ssa_2141_0 = asuint((fxo_precise_2141));
        precise float4 fxo_precise_2148 = (asfloat(uint4(fxo_ssa_2081_0.z, fxo_ssa_2081_0.x, fxo_ssa_2081_0.y, fxo_ssa_2081_0.z)) * asfloat(uint4(asuint(fxo_ssa_2141_0).y, asuint(fxo_ssa_2141_0).z, asuint(fxo_ssa_2141_0).x, asuint(fxo_ssa_2141_0).y)));
        uint4 fxo_ssa_2148_0 = asuint((fxo_precise_2148));
        precise float4 fxo_precise_2155 = mad(asfloat(uint4(fxo_ssa_2081_0.y, fxo_ssa_2081_0.z, fxo_ssa_2081_0.x, fxo_ssa_2081_0.y)), asfloat(uint4(asuint(fxo_ssa_2141_0).z, asuint(fxo_ssa_2141_0).x, asuint(fxo_ssa_2141_0).y, asuint(fxo_ssa_2141_0).z)), (-asfloat(uint4(asuint(fxo_ssa_2148_0).x, asuint(fxo_ssa_2148_0).y, asuint(fxo_ssa_2148_0).z, asuint(fxo_ssa_2148_0).x))));
        uint4 fxo_ssa_2155_0 = asuint((fxo_precise_2155));
        uint4 fxo_expr_115 = asuint(fxo_ssa_2155_0);
        uint4 fxo_expr_116 = uint4(fxo_expr_115.x, fxo_expr_115.y, fxo_expr_115.z, fxo_expr_115.x);
        float4 fxo_expr_117 = asfloat(fxo_expr_116);
        float4 fxo_expr_118 = dot(fxo_expr_117.xyz, fxo_expr_117.xyz).xxxx;
        uint4 fxo_ssa_2172_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_118).x, asuint(fxo_expr_118).x, asuint(fxo_expr_118).x, asuint(fxo_expr_118).x)))));
        precise float4 fxo_precise_2177 = (asfloat(uint4(fxo_ssa_2172_0.x, fxo_ssa_2172_0.x, fxo_ssa_2172_0.x, fxo_ssa_2172_0.x)) * asfloat(uint4(asuint(fxo_ssa_2155_0).x, asuint(fxo_ssa_2155_0).y, asuint(fxo_ssa_2155_0).z, asuint(fxo_ssa_2155_0).x)));
        uint4 fxo_ssa_2177_0 = asuint((fxo_precise_2177));
        precise float4 fxo_precise_2184 = (asfloat(uint4(fxo_ssa_2081_0.x, fxo_ssa_2081_0.y, fxo_ssa_2081_0.z, fxo_ssa_2081_0.x)) * asfloat(r6.yyyy));
        uint4 fxo_ssa_2184_0 = asuint((fxo_precise_2184));
        precise float4 fxo_precise_2191 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_ssa_2141_0).x, asuint(fxo_ssa_2141_0).y, asuint(fxo_ssa_2141_0).z, asuint(fxo_ssa_2141_0).x)), asfloat(uint4(asuint(fxo_ssa_2184_0).x, asuint(fxo_ssa_2184_0).y, asuint(fxo_ssa_2184_0).z, asuint(fxo_ssa_2184_0).x)));
        uint4 fxo_ssa_2191_0 = asuint((fxo_precise_2191));
        precise float4 fxo_precise_2200 = mad(asfloat(r6.zzzz), asfloat(uint4(asuint(fxo_ssa_2177_0).x, asuint(fxo_ssa_2177_0).y, asuint(fxo_ssa_2177_0).z, asuint(fxo_ssa_2177_0).x)), asfloat(uint4(asuint(fxo_ssa_2191_0).x, asuint(fxo_ssa_2191_0).y, asuint(fxo_ssa_2191_0).z, asuint(fxo_ssa_2191_0).x)));
        uint4 fxo_ssa_2200_0 = asuint((fxo_precise_2200));
        precise float4 fxo_precise_2209 = (asfloat(uint4(asuint(fxo_ssa_2200_0).x, asuint(fxo_ssa_2200_0).y, asuint(fxo_ssa_2200_0).z, asuint(fxo_ssa_2200_0).x)) + asfloat(r2.xyzx));
        uint4 fxo_ssa_2209_0 = asuint((fxo_precise_2209));
        precise float4 fxo_precise_2216 = (asfloat(uint4(asuint(fxo_ssa_2209_0).y, asuint(fxo_ssa_2209_0).y, asuint(fxo_ssa_2209_0).y, asuint(fxo_ssa_2209_0).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
        precise float4 fxo_precise_2224 = mad(asfloat(uint4(asuint(fxo_ssa_2209_0).x, asuint(fxo_ssa_2209_0).x, asuint(fxo_ssa_2209_0).x, asuint(fxo_ssa_2209_0).x)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), fxo_precise_2216);
        precise float4 fxo_precise_2234 = mad(asfloat(uint4(asuint(fxo_ssa_2209_0).z, asuint(fxo_ssa_2209_0).z, asuint(fxo_ssa_2209_0).z, asuint(fxo_ssa_2209_0).z)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_precise_2224);
        precise float4 fxo_precise_2244 = (fxo_precise_2234 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
        precise float4 fxo_tmp_precise_s138 = (asfloat(r2.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
        uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
        precise float4 fxo_tmp_precise_s140 = mad(asfloat(r2.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s139).x, asuint(fxo_tmp_ssa_s139).y, asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).x)));
        uint4 fxo_tmp_ssa_s141 = asuint((fxo_tmp_precise_s140));
        precise float4 fxo_tmp_precise_s142 = mad(asfloat(r2.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s141).x, asuint(fxo_tmp_ssa_s141).y, asuint(fxo_tmp_ssa_s141).z, asuint(fxo_tmp_ssa_s141).x)));
        uint4 fxo_tmp_ssa_s143 = asuint((fxo_tmp_precise_s142));
        precise float4 fxo_tmp_precise_s144 = (asfloat(uint4(asuint(fxo_tmp_ssa_s143).x, asuint(fxo_tmp_ssa_s143).y, asuint(fxo_tmp_ssa_s143).z, asuint(fxo_tmp_ssa_s143).x)) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s145 = asuint((fxo_tmp_precise_s144));
        precise float4 fxo_tmp_precise_s146 = (asfloat(r6.xyzx) + asfloat(uint4(asuint(fxo_tmp_ssa_s145).x, asuint(fxo_tmp_ssa_s145).y, asuint(fxo_tmp_ssa_s145).z, asuint(fxo_tmp_ssa_s145).x)));
        uint4 fxo_tmp_ssa_s147 = asuint((fxo_tmp_precise_s146));
        precise float4 fxo_tmp_precise_s148 = (asfloat(uint4(asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y, asuint(fxo_tmp_ssa_s147).y)) * float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]));
        precise float4 fxo_tmp_precise_s149 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x, asuint(fxo_tmp_ssa_s147).x)), float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]), fxo_tmp_precise_s148);
        precise float4 fxo_tmp_precise_s150 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z, asuint(fxo_tmp_ssa_s147).z)), float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]), fxo_tmp_precise_s149);
        precise float4 fxo_tmp_precise_s151 = (fxo_tmp_precise_s150 + float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]));
        uint4 fxo_ssa_2331_0 = asuint((asuint(float4(asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u), asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_alignWithDirection) ? 0xffffffffu : 0u)).wwww) != 0u ? fxo_precise_2244 : fxo_tmp_precise_s151));
        precise float4 fxo_tmp_precise_s153 = (asfloat(r2.xyzx) + (-float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
        uint4 fxo_tmp_expr_s155 = asuint(fxo_tmp_ssa_s154);
        uint4 fxo_tmp_expr_s156 = uint4(fxo_tmp_expr_s155.x, fxo_tmp_expr_s155.y, fxo_tmp_expr_s155.z, fxo_tmp_expr_s155.x);
        float4 fxo_tmp_expr_s157 = asfloat(fxo_tmp_expr_s156);
        float4 fxo_tmp_expr_s158 = dot(fxo_tmp_expr_s157.xyz, fxo_tmp_expr_s157.xyz).xxxx;
        uint4 fxo_tmp_ssa_s159 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x, asuint(fxo_tmp_expr_s158).x)))));
        precise float4 fxo_tmp_precise_s160 = (asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s159.x)) * float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww);
        uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
        precise float4 fxo_tmp_precise_s162 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x)) / float4(g_visTunnelParticlesParams.workingDistance, g_visTunnelParticlesParams.screenSpaceFactor, g_visTunnelParticlesParams.nearConeRadius, g_visTunnelParticlesParams.farConeRadius).xxxx));
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        uint4 fxo_tmp_ssa_s164 = asuint((asfloat(uint4(f32tof16(asfloat(r5.xxxx).x), f32tof16(asfloat(r5.xxxx).y), f32tof16(asfloat(r5.xxxx).z), f32tof16(asfloat(r5.xxxx).w)))));
        o3.x = (asfloat((asuint(uint4(fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y, fxo_tmp_ssa_s164.y)) & ~(((0xffffffffu >> ((32u - min(asuint((16u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((16u).xxxx), 32u) != 0u))) << (asuint((16u).xxxx) & 31u))) | ((asuint(r2.wwww) << (asuint((16u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((16u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((16u).xxxx), 32u) != 0u))) << (asuint((16u).xxxx) & 31u))))).x;
        uint4 fxo_tmp_ssa_s165 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).x), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).y), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).z), f32tof16(asfloat(uint4(r1.z, r1.z, r1.w, r1.z)).w)))));
        o3.y = asfloat((((uint4(fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y, fxo_tmp_ssa_s165.y)))).y;
        uint4 fxo_tmp_ssa_s166 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).x), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).y), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).z), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).x)).w)))));
        uint4 fxo_tmp_ssa_s167 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).x), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).y), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).z), f32tof16(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)).w)))));
        o3.z = asfloat((((uint4(fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y, fxo_tmp_ssa_s167.y) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x)))).z;
        r0.x = fxo_tmp_ssa_s166.x;
        r0.y = fxo_tmp_ssa_s167.y;
        r0.z = fxo_tmp_ssa_s165.z;
        r1.x = fxo_ssa_2172_0.x;
        r3.xyzw = fxo_ssa_2331_0.xyzw;
        r4.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
    }
    else {
    }
    o0.xyzw = (asfloat(r3)).xyzw;
    o2.x = (asfloat(r3.wwww)).x;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.x;
    output.texcoord2 = asuint(o3.xyz);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 value = f16tof32(input.texcoord2.xz & 65535u);
    uint3 value1 = input.texcoord2 >> 16u;
    uint value2 = value1.x * 0x2c9277b5u + 0xac564b05u;
    uint value3 = (value2 ^ value2 >> (value2 >> 28u) + 4u) * 0x108ef2d9u;
    float2 value4 = f16tof32(value1.yz);
    float product = lerp(g_common.x, g_common.y, asfloat(((value3 ^ value3 >> 22u) >> 9u) + 0x3f800000u) - 1.0)
        * value4.x;
    float4 sum = lerp(tex2D(ColorSampler, input.texcoord0.xy), tex2D(ColorSampler, input.texcoord0.zw), value.x)
        * float4(2.0, 2.0, 1.0, 1.0) + float4(-1.0, -1.0, 0.0, 0.0);
    float4 product1 = product * sum;
    if (sum.w * product - 0.001 < 0.0)
    {
        discard;
    }
    bool2 condition = float2(0.001, 0.5) < g_cameraFade.xy;
    float2 product2 = (condition.y ? rcp(input.sv_position0.w + 0.0001) : 1.0) * product1.xy;
    float value5;
    if (condition.x)
    {
        float sum1 = g_cameraFade.x * 2.0;
        float2 product3 = input.sv_position0.xy * g_screen.zw;
        value5 = saturate(rcp(sum1)
            * (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product3, 0.0, 0.0)).x) * g_farNearPlane.x
            - input.sv_position0.w)) * product1.w;
    }
    else
    {
        value5 = product1.w;
    }
    float value6 = g_sniperMode && 0.5 < g_cameraFade3.y ? rcp(g_lodCameraPos.w) * g_cameraFade3.x : 1.0;
    float2 value7 = g_sniperMode ? g_cameraFade2.zw : g_cameraFade2.xy;
    float product4 = saturate((input.sv_position0.w - value6 * value7.x) / (value6 * value7.y - value6 * value7.x))
        * value5;
    float blended = lerp(g_tunnelFadeParams.x, g_tunnelFadeParams.y,
        saturate(rcp(max(g_tunnelFadeParams.w - g_tunnelFadeParams.z, 0.001)) * (value4.y - g_tunnelFadeParams.z)));
    float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
        / (pow(1.0 - value.y, g_visTunnelParticlesParams.opacityPower) * g_visTunnelParticlesParams.nearConeRadius
        + g_visTunnelParticlesParams.farConeRadius);
    float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
        float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y + 0.5));
    output.sv_target0 = float4(product2, product1.z,
        max(saturate(value.y), max(max(blended, g_visTunnelParticlesParams.minimumFade),
        min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0))) * product4);
    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    output.sv_target0 = tex2D(ColorSampler, input.texcoord0.xy);
    return output;
}

technique PARTICLE_HEAT_HAZE < int fieldsMask = 71; int externalAttributes = 0; int dispatchOrderAttribute = 27; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0(g_animationProgressModes);
        PixelShader = compile ps_5 fxo_entry1();
    }
}

technique PARTICLE_SEMITRANSPARENT < int fieldsMask = 71; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0(g_animationProgressModes);
        PixelShader = compile ps_5 fxo_entry2();
    }
}

