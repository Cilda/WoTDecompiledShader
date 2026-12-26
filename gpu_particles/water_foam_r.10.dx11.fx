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
    float4 g_spaceBounds;
    float4 g_tintColor < bool exposed = true; string groupName = "Material"; string name = "Color tint"; string alphaMode = "Alpha"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
    float4 g_flipbookParams0 < bool exposed = true; string groupName = "Flipbook animation"; string xyName = "Frames count"; string zwName = "FPS (from / to)"; > = float4(1.0, 1.0, 30.0, 30.0);
    float4 g_uvFlip < bool exposed = true; string groupName = "Flipbook animation"; string xName = "Flip X chance"; string yName = "Flip Y chance"; string zName = "Swap XY chance"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
    float4 g_mainAxis < bool exposed = true; string groupName = "Form"; string name = "Main axis"; > = float4(0.0, 1.0, 0.0, 0.0);
    float2 g_ranfomFramerange < bool exposed = true; string groupName = "Flipbook animation"; string name = "Random frame range"; > = float2(0.0, 1000.0);
    bool g_flipbook < bool exposed = true; string groupName = "Flipbook animation"; string name = "Animate"; string control = "CheckBox"; >;
    bool g_flipbookLoop < bool exposed = true; string groupName = "Flipbook animation"; string name = "Loop"; string control = "CheckBox"; > = true;
    bool g_randomFrame < bool exposed = true; string groupName = "Flipbook animation"; string name = "Random frame"; string control = "CheckBox"; >;
    bool g_lookAtAxis < bool exposed = true; string groupName = "Form"; string name = "Look at axis"; string control = "CheckBox"; > = true;
    float g_sizeOverLifetime < string groupName = "Curves & gradients"; string name = "Size over lifetime"; bool curveSlice = true; string curveSwitch = "g_useSizeOverlifetime"; >;
    float g_colorOverLifetime < string groupName = "Curves & gradients"; string name = "Color over lifetime"; bool gradientSlice = true; >;
    float g_animationOverLifetime < string groupName = "Curves & gradients"; string name = "Animation progress over lifetime"; bool curveSlice = true; string curveSwitch = "g_useAnimationLifetime"; >;
    bool g_useSizeOverlifetime < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for size"; string control = "CheckBox"; >;
    bool g_useGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Use gradient"; string control = "CheckBox"; >;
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
Texture2D g_waterDepthMap;
Texture2D g_diffuseMap < bool exposed = true; string groupName = "Material"; string name = "Albedo map"; >;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

SamplerState SS_FILTER_AUTO_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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
sampler ColorSampler = sampler_state
{
    Texture = g_diffuseMap;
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

sampler g_waterDepthMapSampler = sampler_state
{
    Texture = g_waterDepthMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    uint texcoord1 : TEXCOORD1;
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    if (AnimationProgressModes == 0) {
    }
    else if (AnimationProgressModes == 1) {
        uint4 r8 = 0u;

        v0.x = asfloat(input.sv_vertexid0);

        const uint4 fxo_dividend_93 = asuint(v0.xxxx);
        const uint4 fxo_divisor_93 = asuint((6u).xxxx);
        const uint4 fxo_safe_divisor_93 = max(fxo_divisor_93, 1u);
        uint4 fxo_ssa_102_0 = asuint((asfloat(g_lastAliveList[asuint(uint4((fxo_dividend_93 / fxo_divisor_93).x, (fxo_dividend_93 / fxo_divisor_93).x, (fxo_dividend_93 / fxo_divisor_93).x, (fxo_dividend_93 / fxo_divisor_93).x)).x]).xxxx.xxxx));
        uint4 fxo_ssa_113_0 = (((uint4(fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
        uint4 fxo_ssa_124_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y)).x)).xxxx));
        uint4 fxo_ssa_140_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(asint((uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y) + (8u).xxxx)).w)).x)).xxxx));
        uint4 fxo_ssa_149_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_113_0.z, fxo_ssa_113_0.z, fxo_ssa_113_0.z, fxo_ssa_113_0.z)).x)).xyzx));
        uint4 fxo_ssa_158_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_113_0.w, fxo_ssa_113_0.w, fxo_ssa_113_0.w, fxo_ssa_113_0.w)).x)).xxxx));
        uint4 fxo_ssa_167_0 = (((uint4(fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_ssa_178_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_167_0.y, fxo_ssa_167_0.y, fxo_ssa_167_0.y, fxo_ssa_167_0.y)).x)).xxxx));
        uint4 fxo_tmp_ssa_s1 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
        precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z)) * (0.5f).xxxx);
        uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
        uint fxo_tmp_expr_s4 = asuint(fxo_tmp_ssa_s3).w;
        precise float4 fxo_precise_205 = mad(asfloat(uint4(fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4)), asfloat(uint4(fxo_ssa_149_0.x, fxo_ssa_149_0.x, fxo_ssa_149_0.z, fxo_ssa_149_0.x)), asfloat(uint4(fxo_ssa_124_0.x, fxo_ssa_124_0.x, fxo_ssa_140_0.z, fxo_ssa_124_0.x)));
        uint4 fxo_ssa_205_0 = asuint((fxo_precise_205));
        precise float4 fxo_precise_214 = (asfloat(uint4(asuint(fxo_ssa_205_0).x, asuint(fxo_ssa_205_0).z, asuint(fxo_ssa_205_0).x, asuint(fxo_ssa_205_0).x)) + (-float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w).xyxx));
        uint4 fxo_ssa_214_0 = asuint((fxo_precise_214));
        precise float4 fxo_tmp_expr_s5 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
        precise float4 fxo_tmp_precise_s6 = ((-fxo_tmp_expr_s5.xxxy) + fxo_tmp_expr_s5.zzzw);
        uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
        precise float4 fxo_precise_233 = saturate((asfloat(uint4(asuint(fxo_ssa_214_0).x, asuint(fxo_ssa_214_0).y, asuint(fxo_ssa_214_0).x, asuint(fxo_ssa_214_0).x)) / asfloat(uint4(asuint(fxo_tmp_ssa_s7).z, asuint(fxo_tmp_ssa_s7).w, asuint(fxo_tmp_ssa_s7).z, asuint(fxo_tmp_ssa_s7).z))));
        uint4 fxo_ssa_233_0 = asuint((fxo_precise_233));
        uint fxo_expr_2 = asuint(fxo_ssa_233_0).y;
        precise float4 fxo_precise_240 = ((-asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2))) + (1.0f).xxxx);
        uint4 fxo_ssa_240_0 = asuint((fxo_precise_240));
        uint4 fxo_ssa_248_0 = asuint((tex2Dlod(g_waterDepthMapSampler, float4(asfloat(uint4(asuint(fxo_ssa_233_0).x, asuint(fxo_ssa_240_0).z, asuint(fxo_ssa_233_0).x, asuint(fxo_ssa_233_0).x)).xy, 0.0f, (0.0f).xxxx.x)).yxzw));
        uint fxo_expr_3 = fxo_ssa_158_0.w;
        uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
        uint4 fxo_expr_5 = (fxo_expr_4 & (1048575u).xxxx);
        uint4 fxo_ssa_268_0 = asuint((float4(uint4(fxo_expr_5.w, fxo_expr_5.w, fxo_expr_5.w, fxo_expr_5.w))));
        uint4 fxo_ssa_273_0 = (uint4(fxo_ssa_158_0.w, fxo_ssa_158_0.w, fxo_ssa_158_0.w, fxo_ssa_158_0.w) >> ((20u).xxxx & 31u));
        uint4 fxo_ssa_280_0 = asuint((float4(uint4(fxo_ssa_273_0.w, fxo_ssa_273_0.w, fxo_ssa_273_0.w, fxo_ssa_273_0.w))));
        precise float4 fxo_precise_285 = (asfloat(uint4(fxo_ssa_280_0.w, fxo_ssa_280_0.w, fxo_ssa_280_0.w, fxo_ssa_280_0.w)) * (0.024420027f).xxxx);
        uint4 fxo_ssa_285_0 = asuint((fxo_precise_285));
        precise float4 fxo_precise_292 = mad(asfloat(uint4(fxo_ssa_268_0.w, fxo_ssa_268_0.w, fxo_ssa_268_0.w, fxo_ssa_268_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z))));
        uint4 fxo_ssa_292_0 = asuint((fxo_precise_292));
        uint fxo_expr_6 = asuint(fxo_ssa_292_0).z;
        uint4 fxo_ssa_302_0 = asuint((max(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), (0.0f).xxxx)));
        uint fxo_expr_7 = asuint(fxo_ssa_285_0).x;
        uint4 fxo_ssa_309_0 = asuint(((1.0f / asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)))));
        precise float4 fxo_precise_314 = saturate((asfloat(uint4(fxo_ssa_309_0.w, fxo_ssa_309_0.w, fxo_ssa_309_0.w, fxo_ssa_309_0.w)) * asfloat(uint4(fxo_ssa_302_0.z, fxo_ssa_302_0.z, fxo_ssa_302_0.z, fxo_ssa_302_0.z))));
        uint4 fxo_ssa_314_0 = asuint((fxo_precise_314));
        uint fxo_expr_8 = asuint(fxo_ssa_314_0).w;
        precise float4 fxo_precise_321 = ((-asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8))) + (1.0f).xxxx);
        uint4 fxo_ssa_321_0 = asuint((fxo_precise_321));
        r0.x = fxo_ssa_102_0.x;
        r0.w = fxo_ssa_280_0.w;
        r1.x = (fxo_dividend_93 % fxo_divisor_93).x;
        r1.y = fxo_ssa_178_0.y;
        r1.z = fxo_ssa_302_0.z;
        r1.w = asuint(fxo_ssa_314_0).w;
        r2.x = asuint(fxo_ssa_205_0).x;
        r2.y = fxo_ssa_248_0.y;
        r2.z = asuint(fxo_ssa_205_0).z;
        r3.xyz = fxo_ssa_149_0.xyz;
        r4.x = asuint(fxo_ssa_285_0).x;
        r4.y = asuint(fxo_ssa_233_0).y;
        r4.z = asuint(fxo_ssa_240_0).z;
        r4.w = asuint(fxo_tmp_ssa_s7).w;
        r5.x = asuint(fxo_ssa_321_0).x;
        if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).yyyy)).x) != 0u) {
            precise float4 fxo_tmp_precise_s272 = mad(asfloat(r5.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
            r6.x = fxo_tmp_ssa_s273.x;
            r6.y = asuint(((0.5f).xxxx)).y;
            r6.z = asuint((float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).zzzz)).z;
            r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_tmp_precise_s274 = (asfloat(r1.wwww) * asfloat(r1.yyyy));
            uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
            r1.y = fxo_tmp_ssa_s275.y;
        }
        if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).wwww)).z;
            r4.zw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xzyw)).zw;
        }
        else {
            r4.zw = asuint((float4(0.0f, 0.0f, 1.0f, 1.0f))).zw;
        }
        uint4 fxo_tmp_expr_s8 = (r4.xxxx + (1u).xxxx);
        int4 fxo_tmp_expr_s9 = asint(fxo_tmp_expr_s8);
        uint4 fxo_tmp_expr_s10 = uint4(r4.x, fxo_tmp_expr_s9.y, r4.x, r4.x);
        int4 fxo_tmp_expr_s11 = (fxo_tmp_expr_s10 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_tmp_expr_s12 = (fxo_tmp_expr_s11 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_14 = uint4(fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y);
        int4 fxo_expr_15 = (fxo_expr_14 * (1664525u).xxxx);
        uint4 fxo_expr_16 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x);
        int4 fxo_expr_17 = (fxo_expr_15 + fxo_expr_16);
        int4 fxo_expr_18 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_19 = uint4(r4.x, fxo_expr_18.y, r4.x, r4.x);
        int4 fxo_expr_20 = (fxo_expr_19 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_21 = (fxo_expr_20 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_22 = uint4(fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y);
        int4 fxo_expr_23 = (fxo_expr_22 * (1664525u).xxxx);
        uint4 fxo_expr_24 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x);
        int fxo_expr_25 = (fxo_expr_23 + fxo_expr_24).x;
        uint4 fxo_ssa_452_0 = (uint4(fxo_expr_25, ((uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) * (1664525u).xxxx) + uint4(fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y)).y, fxo_expr_25, fxo_expr_25) >> (uint4(16u, 16u, 0u, 0u) & 31u));
        uint4 fxo_expr_26 = uint4(fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y);
        int4 fxo_expr_27 = (fxo_expr_26 * (1664525u).xxxx);
        uint4 fxo_expr_28 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x);
        int fxo_expr_29 = (fxo_expr_27 + fxo_expr_28).x;
        uint4 fxo_ssa_462_0 = ((uint4)((asuint(uint4(fxo_expr_29, ((uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) * (1664525u).xxxx) + uint4(fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y)).y, fxo_expr_29, fxo_expr_29)) ^ asuint(uint4(fxo_ssa_452_0.x, fxo_ssa_452_0.y, fxo_ssa_452_0.x, fxo_ssa_452_0.x)))));
        uint fxo_expr_30 = fxo_ssa_462_0.y;
        uint4 fxo_expr_31 = uint4(fxo_expr_30, fxo_expr_30, fxo_expr_30, fxo_expr_30);
        int4 fxo_expr_32 = (fxo_expr_31 * uint4(0u, 1664525u, 0u, 1664525u));
        uint fxo_expr_33 = fxo_ssa_462_0.x;
        uint4 fxo_expr_34 = uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33);
        int4 fxo_expr_35 = (fxo_expr_32 + fxo_expr_34);
        uint4 fxo_expr_36 = uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w);
        int4 fxo_expr_37 = (fxo_expr_36 * uint4(1664525u, 0u, 1664525u, 0u));
        uint4 fxo_expr_38 = uint4(fxo_ssa_462_0.y, fxo_ssa_462_0.y, fxo_ssa_462_0.y, fxo_ssa_462_0.y);
        int4 fxo_expr_39 = (fxo_expr_38 * uint4(0u, 1664525u, 0u, 1664525u));
        uint4 fxo_expr_40 = uint4(fxo_ssa_462_0.x, fxo_ssa_462_0.x, fxo_ssa_462_0.x, fxo_ssa_462_0.x);
        uint4 fxo_ssa_493_0 = (uint4((fxo_expr_37 + fxo_expr_31).z, (fxo_expr_39 + fxo_expr_40).w, (fxo_expr_37 + fxo_expr_31).z, (fxo_expr_39 + fxo_expr_40).w) >> (uint4(16u, 16u, 16u, 16u) & 31u));
        uint4 fxo_expr_41 = uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w);
        int4 fxo_expr_42 = (fxo_expr_41 * uint4(1664525u, 0u, 1664525u, 0u));
        uint4 fxo_expr_43 = uint4(fxo_ssa_462_0.y, fxo_ssa_462_0.y, fxo_ssa_462_0.y, fxo_ssa_462_0.y);
        int4 fxo_expr_44 = (fxo_expr_43 * uint4(0u, 1664525u, 0u, 1664525u));
        uint4 fxo_expr_45 = uint4(fxo_ssa_462_0.x, fxo_ssa_462_0.x, fxo_ssa_462_0.x, fxo_ssa_462_0.x);
        uint4 fxo_ssa_510_0 = ((asuint(uint4((fxo_expr_42 + fxo_expr_31).x, (fxo_expr_44 + fxo_expr_45).y, (fxo_expr_42 + fxo_expr_31).z, (fxo_expr_44 + fxo_expr_45).w)) ^ asuint(fxo_ssa_493_0)) >> (uint4(9u, 9u, 9u, 9u) & 31u));
        precise float4 fxo_precise_530 = (asfloat(asint((fxo_ssa_510_0 + uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)))) + float4(-1.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_ssa_548_0 = asuint((asuint(asfloat(((float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).yxyx >= fxo_precise_530)) ? 0xffffffffu : 0u)) != 0u ? float4(-1.0f, -1.0f, -1.0f, -1.0f) : float4(1.0f, 1.0f, 1.0f, 1.0f)));
        precise float4 fxo_precise_563 = (asfloat(fxo_ssa_548_0) * asfloat(fxo_icb_1[asuint((asfloat(r1.xxxx)).x)]).yxyx);
        int4 fxo_expr_46 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_47 = uint4(r4.x, fxo_expr_46.y, r4.x, r4.x);
        int4 fxo_expr_48 = (fxo_expr_47 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_49 = (fxo_expr_48 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_ssa_571_0 = (uint4(fxo_expr_49.z, fxo_expr_49.z, fxo_expr_49.z, fxo_expr_49.z) >> ((28u).xxxx & 31u));
        int4 fxo_expr_50 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_51 = uint4(r4.x, fxo_expr_50.y, r4.x, r4.x);
        int4 fxo_expr_52 = (fxo_expr_51 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_53 = (fxo_expr_52 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint fxo_expr_54 = fxo_ssa_571_0.w;
        uint4 fxo_expr_55 = uint4(fxo_expr_54, fxo_expr_54, fxo_expr_54, fxo_expr_54);
        uint4 fxo_expr_56 = (fxo_expr_55 + (4u).xxxx);
        uint4 fxo_ssa_585_0 = (uint4(fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z) >> (uint4(asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w) & 31u));
        int4 fxo_expr_57 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_58 = uint4(r4.x, fxo_expr_57.y, r4.x, r4.x);
        int4 fxo_expr_59 = (fxo_expr_58 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_60 = (fxo_expr_59 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_61 = uint4(fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z);
        uint fxo_expr_62 = fxo_ssa_585_0.w;
        uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
        uint4 fxo_expr_64 = (asuint(fxo_expr_61) ^ asuint(fxo_expr_63));
        uint4 fxo_expr_65 = uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w);
        uint4 fxo_expr_66 = (fxo_expr_65 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_607_0 = (uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_67 = uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w);
        uint4 fxo_expr_68 = (fxo_expr_67 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_69 = uint4(fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w);
        uint fxo_expr_70 = fxo_ssa_607_0.w;
        uint4 fxo_expr_71 = uint4(fxo_expr_70, fxo_expr_70, fxo_expr_70, fxo_expr_70);
        uint4 fxo_expr_72 = (asuint(fxo_expr_69) ^ asuint(fxo_expr_71));
        uint4 fxo_expr_73 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_74 = (fxo_expr_73 * (747796405u).xxxx);
        int4 fxo_expr_75 = (fxo_expr_74 + (2891336453u).xxxx);
        uint4 fxo_ssa_630_0 = (uint4(fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w) >> ((28u).xxxx & 31u));
        uint4 fxo_expr_76 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_77 = (fxo_expr_76 * (747796405u).xxxx);
        int4 fxo_expr_78 = (fxo_expr_77 + (2891336453u).xxxx);
        uint fxo_expr_79 = fxo_ssa_630_0.w;
        uint4 fxo_expr_80 = uint4(fxo_expr_79, fxo_expr_79, fxo_expr_79, fxo_expr_79);
        uint4 fxo_expr_81 = (fxo_expr_80 + (4u).xxxx);
        uint4 fxo_ssa_644_0 = (uint4(fxo_expr_78.w, fxo_expr_78.w, fxo_expr_78.w, fxo_expr_78.w) >> (uint4(asint(fxo_expr_81).w, asint(fxo_expr_81).w, asint(fxo_expr_81).w, asint(fxo_expr_81).w) & 31u));
        uint4 fxo_expr_82 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_83 = (fxo_expr_82 * (747796405u).xxxx);
        int4 fxo_expr_84 = (fxo_expr_83 + (2891336453u).xxxx);
        uint4 fxo_expr_85 = uint4(fxo_expr_84.w, fxo_expr_84.w, fxo_expr_84.w, fxo_expr_84.w);
        uint fxo_expr_86 = fxo_ssa_644_0.w;
        uint4 fxo_expr_87 = uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86);
        uint4 fxo_expr_88 = (asuint(fxo_expr_85) ^ asuint(fxo_expr_87));
        uint4 fxo_expr_89 = uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w);
        uint4 fxo_expr_90 = (fxo_expr_89 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_666_0 = (uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_91 = uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w);
        uint4 fxo_expr_92 = (fxo_expr_91 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_93 = uint4(fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w);
        uint fxo_expr_94 = fxo_ssa_666_0.w;
        uint4 fxo_expr_95 = uint4(fxo_expr_94, fxo_expr_94, fxo_expr_94, fxo_expr_94);
        uint4 fxo_expr_96 = (asuint(fxo_expr_93) ^ asuint(fxo_expr_95));
        uint4 fxo_ssa_680_0 = (uint4(fxo_expr_96.w, fxo_expr_96.w, fxo_expr_96.w, fxo_expr_96.w) >> ((9u).xxxx & 31u));
        uint fxo_expr_97 = fxo_ssa_680_0.w;
        uint4 fxo_expr_98 = uint4(fxo_expr_97, fxo_expr_97, fxo_expr_97, fxo_expr_97);
        uint4 fxo_expr_99 = (fxo_expr_98 + (1065353216u).xxxx);
        precise float4 fxo_precise_694 = (asfloat(uint4(asint(fxo_expr_99).w, asint(fxo_expr_99).w, asint(fxo_expr_99).w, asint(fxo_expr_99).w)) + (-1.0f).xxxx);
        uint4 fxo_ssa_694_0 = asuint((fxo_precise_694));
        uint4 fxo_ssa_701_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_694_0).w, asuint(fxo_ssa_694_0).w, asuint(fxo_ssa_694_0).w, asuint(fxo_ssa_694_0).w)) < float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).zzzz)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_718 = mad((asuint(asfloat(uint4(fxo_ssa_701_0.w, fxo_ssa_701_0.w, fxo_ssa_701_0.w, fxo_ssa_701_0.w))) != 0u ? fxo_precise_563 : fxo_precise_563.wzwz), float4(0.5f, -0.5f, 0.5f, -0.5f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        r1.w = (asuint(uint4(fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w)) ^ asuint(uint4(fxo_ssa_666_0.w, fxo_ssa_666_0.w, fxo_ssa_666_0.w, fxo_ssa_666_0.w))).w;
        r2.w = fxo_ssa_701_0.w;
        r4.xy = fxo_ssa_462_0.xy;
        r5.xyzw = asuint(fxo_precise_718).xyzw;
        r6.xyzw = asuint(fxo_precise_563).xyzw;
        r7.xyzw = fxo_ssa_493_0.xyzw;
        if (asuint((asuint(float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            r1.w = (((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r2.w = (r1.wwww >> ((28u).xxxx & 31u)).w;
            r2.w = (asint((r2.wwww + (4u).xxxx))).w;
            r2.w = (r1.wwww >> (r2.wwww & 31u)).w;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r2.wwww)))).w;
            r1.w = ((r1.wwww * asuint((5.638329e-29f).xxxx))).w;
            r2.w = (r1.wwww >> ((22u).xxxx & 31u)).w;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r2.wwww)))).w;
            r2.w = (r1.wwww >> ((9u).xxxx & 31u)).w;
            r2.w = (asint((r2.wwww + (1065353216u).xxxx))).w;
            precise float4 fxo_tmp_precise_s150 = (asfloat(r2.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s151 = asuint((fxo_tmp_precise_s150));
            r2.w = fxo_tmp_ssa_s151.w;
            precise float4 fxo_expr_100 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_817 = ((-fxo_expr_100.zzzz) + fxo_expr_100.wwww);
            uint4 fxo_ssa_817_0 = asuint((fxo_precise_817));
            r3.w = fxo_ssa_817_0.w;
            precise float4 fxo_tmp_precise_s276 = mad(asfloat(r2.wwww), asfloat(r3.wwww), float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz);
            uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
            r2.w = fxo_tmp_ssa_s277.w;
            r3.w = asuint((asfloat(((float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).wwww < (0.001f).xxxx)) ? 0xffffffffu : 0u))).w;
            r2.w = asuint((asuint(asfloat(r3.wwww)) != 0u ? float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz : asfloat(r2.wwww))).w;
            precise float4 fxo_expr_101 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_855 = (fxo_expr_101.yyyy * fxo_expr_101.xxxx);
            uint4 fxo_ssa_855_0 = asuint((fxo_precise_855));
            r3.w = fxo_ssa_855_0.w;
            r2.w = asuint((max(asfloat(r2.wwww), (0.001f).xxxx))).w;
            precise float4 fxo_tmp_precise_s278 = (asfloat(r3.wwww) / asfloat(r2.wwww));
            uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
            r2.w = fxo_tmp_ssa_s279.w;
            precise float4 fxo_tmp_precise_s280 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx * float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).xxxx);
            uint4 fxo_tmp_ssa_s281 = asuint((fxo_tmp_precise_s280));
            r4.x = fxo_tmp_ssa_s281.x;
            precise float4 fxo_precise_887 = (asfloat(r4.xxxx) / asfloat(r2.wwww));
            uint4 fxo_ssa_887_0 = asuint((fxo_precise_887));
            r4.x = fxo_ssa_887_0.x;
            r4.y = asuint((asfloat(((asfloat(r4.xxxx) >= (-asfloat(r4.xxxx)))) ? 0xffffffffu : 0u))).y;
            r4.x = asuint((frac(abs(asfloat(r4.xxxx))))).x;
            r4.x = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r4.xxxx) : (-asfloat(r4.xxxx)))).x;
            precise float4 fxo_tmp_precise_s284 = (asfloat(r2.wwww) * asfloat(r4.xxxx));
            uint4 fxo_tmp_ssa_s285 = asuint((fxo_tmp_precise_s284));
            r4.x = fxo_tmp_ssa_s285.x;
            precise float4 fxo_precise_925 = (asfloat(r4.xxxx) / asfloat(r2.wwww));
            uint4 fxo_ssa_925_0 = asuint((fxo_precise_925));
            r2.w = fxo_ssa_925_0.w;
            r1.w = (((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r4.x = (r1.wwww >> ((28u).xxxx & 31u)).x;
            r4.x = (asint((r4.xxxx + (4u).xxxx))).x;
            r4.x = (r1.wwww >> (r4.xxxx & 31u)).x;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r4.xxxx)))).w;
            r1.w = ((r1.wwww * asuint((5.638329e-29f).xxxx))).w;
            r4.x = (r1.wwww >> ((22u).xxxx & 31u)).x;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r4.xxxx)))).w;
            r1.w = (r1.wwww >> ((9u).xxxx & 31u)).w;
            r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
            precise float4 fxo_tmp_precise_s286 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s287 = asuint((fxo_tmp_precise_s286));
            r1.w = fxo_tmp_ssa_s287.w;
            precise float4 fxo_tmp_precise_s152 = ((-float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).xxxx) + float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).yyyy);
            uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
            r4.x = fxo_tmp_ssa_s153.x;
            precise float4 fxo_tmp_precise_s288 = mad(asfloat(r1.wwww), asfloat(r4.xxxx), float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).xxxx);
            uint4 fxo_tmp_ssa_s289 = asuint((fxo_tmp_precise_s288));
            r1.w = fxo_tmp_ssa_s289.w;
            r4.x = asuint((asuint(float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).xxxx) != 0u ? (1.0f).xxxx : (0.0f).xxxx)).x;
            precise float4 fxo_tmp_precise_s290 = mad(asfloat(r1.wwww), asfloat(r4.xxxx), asfloat(r2.wwww));
            uint4 fxo_tmp_ssa_s291 = asuint((fxo_tmp_precise_s290));
            r1.w = fxo_tmp_ssa_s291.w;
            r2.w = asuint((asfloat(((asint(asuint(float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).wwww)) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).w;
            r4.x = ((uint4)(~asuint(r2.wwww))).x;
            r4.y = asuint((asfloat(((asfloat(r1.wwww) >= (1.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r4.x = ((r4.yyyy & r4.xxxx)).x;
            r1.w = asuint((frac(asfloat(r1.wwww)))).w;
            r1.w = asuint((asuint(asfloat(r4.xxxx)) != 0u ? (0.9999f).xxxx : asfloat(r1.wwww))).w;
            if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
                precise float4 fxo_tmp_precise_s308 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s309 = asuint((fxo_tmp_precise_s308));
                r6.x = fxo_tmp_ssa_s309.x;
                r6.y = asuint(((0.5f).xxxx)).y;
                r6.z = asuint((float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).xxxx)).z;
                r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            }
            r6.xyzw = asuint(((1.0f / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xyxy))).xyzw;
            precise float4 fxo_tmp_precise_s292 = (asfloat(r3.wwww) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
            r4.x = fxo_tmp_ssa_s293.x;
            r4.x = asuint((frac(asfloat(r4.xxxx)))).x;
            precise float4 fxo_tmp_precise_s294 = mad(asfloat(r1.wwww), asfloat(r3.wwww), (-asfloat(r4.xxxx)));
            uint4 fxo_tmp_ssa_s295 = asuint((fxo_tmp_precise_s294));
            r1.w = fxo_tmp_ssa_s295.w;
            precise float4 fxo_precise_1158 = (asfloat(r1.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1158_0 = asuint((fxo_precise_1158));
            r4.y = fxo_ssa_1158_0.y;
            r7.x = asuint((asfloat(((asfloat(r4.yyyy) >= (-asfloat(r4.yyyy)))) ? 0xffffffffu : 0u))).x;
            r4.y = asuint((frac(abs(asfloat(r4.yyyy))))).y;
            r4.y = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r4.yyyy) : (-asfloat(r4.yyyy)))).y;
            precise float4 fxo_tmp_precise_s298 = (asfloat(r4.yyyy) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_tmp_ssa_s299 = asuint((fxo_tmp_precise_s298));
            r7.x = fxo_tmp_ssa_s299.x;
            precise float4 fxo_precise_1198 = (asfloat(r6.zzzz) * asfloat(r1.wwww));
            uint4 fxo_ssa_1198_0 = asuint((fxo_precise_1198));
            r4.y = fxo_ssa_1198_0.y;
            r7.y = asuint((floor(asfloat(r4.yyyy)))).y;
            precise float4 fxo_tmp_precise_s168 = mad(float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx, float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).yyyy, (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
            r4.y = fxo_tmp_ssa_s169.y;
            r4.y = asuint((asfloat(((asfloat(r1.wwww) < asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).y;
            r4.y = ((uint4)((asuint(r2.wwww) | asuint(r4.yyyy)))).y;
            r8.x = ((r4.yyyy & (1065353216u).xxxx)).x;
            precise float4 fxo_tmp_precise_s302 = (asfloat(r1.wwww) + asfloat(r8.xxxx));
            uint4 fxo_tmp_ssa_s303 = asuint((fxo_tmp_precise_s302));
            r1.w = fxo_tmp_ssa_s303.w;
            r3.w = asuint((asfloat(((asfloat(r1.wwww) >= asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
            r2.w = ((r2.wwww & r3.wwww)).w;
            r1.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? (0.0f).xxxx : asfloat(r1.wwww))).w;
            r2.w = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r4.xxxx) : (1.0f).xxxx)).w;
            precise float4 fxo_precise_1281 = (asfloat(r1.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1281_0 = asuint((fxo_precise_1281));
            r3.w = fxo_ssa_1281_0.w;
            r4.x = asuint((asfloat(((asfloat(r3.wwww) >= (-asfloat(r3.wwww)))) ? 0xffffffffu : 0u))).x;
            r3.w = asuint((frac(abs(asfloat(r3.wwww))))).w;
            r3.w = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.wwww) : (-asfloat(r3.wwww)))).w;
            precise float4 fxo_tmp_precise_s304 = (asfloat(r3.wwww) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_tmp_ssa_s305 = asuint((fxo_tmp_precise_s304));
            r7.z = fxo_tmp_ssa_s305.z;
            precise float4 fxo_precise_1321 = (asfloat(r6.zzzz) * asfloat(r1.wwww));
            uint4 fxo_ssa_1321_0 = asuint((fxo_precise_1321));
            r1.w = fxo_ssa_1321_0.w;
            r7.w = asuint((floor(asfloat(r1.wwww)))).w;
            precise float4 fxo_tmp_precise_s306 = (asfloat(r5) + asfloat(r7));
            r7.xyzw = asuint((fxo_tmp_precise_s306)).xyzw;
            precise float4 fxo_tmp_precise_s307 = (asfloat(r6) * asfloat(r7));
            o1.xyzw = (fxo_tmp_precise_s307).xyzw;
        }
        else {
            o1.xyzw = (asfloat(r5)).xyzw;
        }
    }
    else {
        uint4 r8 = 0u;

        v0.x = asfloat(input.sv_vertexid0);

        const uint4 fxo_dividend_89 = asuint(v0.xxxx);
        const uint4 fxo_divisor_89 = asuint((6u).xxxx);
        const uint4 fxo_safe_divisor_89 = max(fxo_divisor_89, 1u);
        uint4 fxo_ssa_98_0 = asuint((asfloat(g_lastAliveList[asuint(uint4((fxo_dividend_89 / fxo_divisor_89).x, (fxo_dividend_89 / fxo_divisor_89).x, (fxo_dividend_89 / fxo_divisor_89).x, (fxo_dividend_89 / fxo_divisor_89).x)).x]).xxxx.xxxx));
        uint4 fxo_ssa_109_0 = (((uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
        uint4 fxo_ssa_120_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y)).x)).xxxx));
        uint4 fxo_ssa_136_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w)).x)).xxxx));
        uint4 fxo_ssa_145_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z)).x)).xyzx));
        uint4 fxo_ssa_154_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_109_0.w, fxo_ssa_109_0.w, fxo_ssa_109_0.w, fxo_ssa_109_0.w)).x)).xxxx));
        uint4 fxo_ssa_163_0 = (((uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_ssa_174_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_163_0.y, fxo_ssa_163_0.y, fxo_ssa_163_0.y, fxo_ssa_163_0.y)).x)).xxxx));
        uint4 fxo_tmp_ssa_s1 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
        precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z)) * (0.5f).xxxx);
        uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
        uint fxo_tmp_expr_s4 = asuint(fxo_tmp_ssa_s3).w;
        precise float4 fxo_precise_201 = mad(asfloat(uint4(fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4)), asfloat(uint4(fxo_ssa_145_0.x, fxo_ssa_145_0.x, fxo_ssa_145_0.z, fxo_ssa_145_0.x)), asfloat(uint4(fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_136_0.z, fxo_ssa_120_0.x)));
        uint4 fxo_ssa_201_0 = asuint((fxo_precise_201));
        precise float4 fxo_precise_210 = (asfloat(uint4(asuint(fxo_ssa_201_0).x, asuint(fxo_ssa_201_0).z, asuint(fxo_ssa_201_0).x, asuint(fxo_ssa_201_0).x)) + (-float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w).xyxx));
        uint4 fxo_ssa_210_0 = asuint((fxo_precise_210));
        precise float4 fxo_tmp_expr_s5 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
        precise float4 fxo_tmp_precise_s6 = ((-fxo_tmp_expr_s5.xxxy) + fxo_tmp_expr_s5.zzzw);
        uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
        precise float4 fxo_precise_229 = saturate((asfloat(uint4(asuint(fxo_ssa_210_0).x, asuint(fxo_ssa_210_0).y, asuint(fxo_ssa_210_0).x, asuint(fxo_ssa_210_0).x)) / asfloat(uint4(asuint(fxo_tmp_ssa_s7).z, asuint(fxo_tmp_ssa_s7).w, asuint(fxo_tmp_ssa_s7).z, asuint(fxo_tmp_ssa_s7).z))));
        uint4 fxo_ssa_229_0 = asuint((fxo_precise_229));
        uint fxo_expr_2 = asuint(fxo_ssa_229_0).y;
        precise float4 fxo_precise_236 = ((-asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2))) + (1.0f).xxxx);
        uint4 fxo_ssa_236_0 = asuint((fxo_precise_236));
        uint4 fxo_ssa_244_0 = asuint((tex2Dlod(g_waterDepthMapSampler, float4(asfloat(uint4(asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_236_0).z, asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).x)).xy, 0.0f, (0.0f).xxxx.x)).yxzw));
        uint fxo_expr_3 = fxo_ssa_154_0.w;
        uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
        uint4 fxo_expr_5 = (fxo_expr_4 & (1048575u).xxxx);
        uint4 fxo_ssa_264_0 = asuint((float4(uint4(fxo_expr_5.w, fxo_expr_5.w, fxo_expr_5.w, fxo_expr_5.w))));
        uint4 fxo_ssa_269_0 = (uint4(fxo_ssa_154_0.w, fxo_ssa_154_0.w, fxo_ssa_154_0.w, fxo_ssa_154_0.w) >> ((20u).xxxx & 31u));
        uint4 fxo_ssa_276_0 = asuint((float4(uint4(fxo_ssa_269_0.w, fxo_ssa_269_0.w, fxo_ssa_269_0.w, fxo_ssa_269_0.w))));
        precise float4 fxo_precise_281 = (asfloat(uint4(fxo_ssa_276_0.w, fxo_ssa_276_0.w, fxo_ssa_276_0.w, fxo_ssa_276_0.w)) * (0.024420027f).xxxx);
        uint4 fxo_ssa_281_0 = asuint((fxo_precise_281));
        precise float4 fxo_precise_288 = mad(asfloat(uint4(fxo_ssa_264_0.w, fxo_ssa_264_0.w, fxo_ssa_264_0.w, fxo_ssa_264_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z))));
        uint4 fxo_ssa_288_0 = asuint((fxo_precise_288));
        uint fxo_expr_6 = asuint(fxo_ssa_288_0).z;
        uint4 fxo_ssa_298_0 = asuint((max(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), (0.0f).xxxx)));
        uint fxo_expr_7 = asuint(fxo_ssa_281_0).x;
        uint4 fxo_ssa_305_0 = asuint(((1.0f / asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)))));
        precise float4 fxo_precise_310 = saturate((asfloat(uint4(fxo_ssa_305_0.w, fxo_ssa_305_0.w, fxo_ssa_305_0.w, fxo_ssa_305_0.w)) * asfloat(uint4(fxo_ssa_298_0.z, fxo_ssa_298_0.z, fxo_ssa_298_0.z, fxo_ssa_298_0.z))));
        uint4 fxo_ssa_310_0 = asuint((fxo_precise_310));
        uint fxo_expr_8 = asuint(fxo_ssa_310_0).w;
        precise float4 fxo_precise_317 = ((-asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8))) + (1.0f).xxxx);
        uint4 fxo_ssa_317_0 = asuint((fxo_precise_317));
        r0.x = fxo_ssa_98_0.x;
        r0.w = fxo_ssa_276_0.w;
        r1.x = (fxo_dividend_89 % fxo_divisor_89).x;
        r1.y = fxo_ssa_174_0.y;
        r1.z = fxo_ssa_298_0.z;
        r1.w = asuint(fxo_ssa_310_0).w;
        r2.x = asuint(fxo_ssa_201_0).x;
        r2.y = fxo_ssa_244_0.y;
        r2.z = asuint(fxo_ssa_201_0).z;
        r3.xyz = fxo_ssa_145_0.xyz;
        r4.x = asuint(fxo_ssa_281_0).x;
        r4.y = asuint(fxo_ssa_229_0).y;
        r4.z = asuint(fxo_ssa_236_0).z;
        r4.w = asuint(fxo_tmp_ssa_s7).w;
        r5.x = asuint(fxo_ssa_317_0).x;
        if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).yyyy)).x) != 0u) {
            precise float4 fxo_tmp_precise_s272 = mad(asfloat(r5.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
            r6.x = fxo_tmp_ssa_s273.x;
            r6.y = asuint(((0.5f).xxxx)).y;
            r6.z = asuint((float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).zzzz)).z;
            r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_tmp_precise_s274 = (asfloat(r1.wwww) * asfloat(r1.yyyy));
            uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
            r1.y = fxo_tmp_ssa_s275.y;
        }
        if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).wwww)).z;
            r4.zw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xzyw)).zw;
        }
        else {
            r4.zw = asuint((float4(0.0f, 0.0f, 1.0f, 1.0f))).zw;
        }
        uint4 fxo_tmp_expr_s8 = (r4.xxxx + (1u).xxxx);
        int4 fxo_tmp_expr_s9 = asint(fxo_tmp_expr_s8);
        uint4 fxo_tmp_expr_s370 = uint4(r4.x, r4.x, fxo_tmp_expr_s9.y, r4.x);
        int4 fxo_tmp_expr_s371 = (fxo_tmp_expr_s370 * uint4(0u, 1664525u, 1664525u, 747796405u));
        int4 fxo_tmp_expr_s372 = (fxo_tmp_expr_s371 + uint4(0u, 1013904223u, 1013904223u, 2891336453u));
        uint4 fxo_expr_14 = uint4(fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z);
        int4 fxo_expr_15 = (fxo_expr_14 * (1664525u).xxxx);
        uint4 fxo_expr_16 = uint4(fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y);
        int4 fxo_expr_17 = (fxo_expr_15 + fxo_expr_16);
        int4 fxo_expr_18 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_19 = uint4(r4.x, r4.x, fxo_expr_18.y, r4.x);
        int4 fxo_expr_20 = (fxo_expr_19 * uint4(0u, 1664525u, 1664525u, 747796405u));
        int4 fxo_expr_21 = (fxo_expr_20 + uint4(0u, 1013904223u, 1013904223u, 2891336453u));
        uint4 fxo_expr_22 = uint4(fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z);
        int4 fxo_expr_23 = (fxo_expr_22 * (1664525u).xxxx);
        uint4 fxo_expr_24 = uint4(fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y);
        int fxo_expr_25 = (fxo_expr_23 + fxo_expr_24).x;
        uint4 fxo_ssa_448_0 = (uint4(fxo_expr_25, fxo_expr_25, ((uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) * (1664525u).xxxx) + uint4(fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z)).y, fxo_expr_25) >> (uint4(0u, 16u, 16u, 0u) & 31u));
        uint4 fxo_expr_26 = uint4(fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z, fxo_tmp_expr_s372.z);
        int4 fxo_expr_27 = (fxo_expr_26 * (1664525u).xxxx);
        uint4 fxo_expr_28 = uint4(fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y, fxo_tmp_expr_s372.y);
        int fxo_expr_29 = (fxo_expr_27 + fxo_expr_28).x;
        uint4 fxo_ssa_458_0 = ((uint4)((asuint(uint4(fxo_expr_29, ((uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) * (1664525u).xxxx) + uint4(fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z)).y, fxo_expr_29, fxo_expr_29)) ^ asuint(uint4(fxo_ssa_448_0.y, fxo_ssa_448_0.z, fxo_ssa_448_0.y, fxo_ssa_448_0.y)))));
        uint fxo_expr_30 = fxo_ssa_458_0.y;
        uint4 fxo_expr_31 = uint4(fxo_expr_30, fxo_expr_30, fxo_expr_30, fxo_expr_30);
        int4 fxo_expr_32 = (fxo_expr_31 * uint4(0u, 1664525u, 0u, 1664525u));
        uint fxo_expr_33 = fxo_ssa_458_0.x;
        uint4 fxo_expr_34 = uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33);
        int4 fxo_expr_35 = (fxo_expr_32 + fxo_expr_34);
        uint4 fxo_expr_36 = uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w);
        int4 fxo_expr_37 = (fxo_expr_36 * uint4(1664525u, 0u, 1664525u, 0u));
        uint4 fxo_expr_38 = uint4(fxo_ssa_458_0.y, fxo_ssa_458_0.y, fxo_ssa_458_0.y, fxo_ssa_458_0.y);
        int4 fxo_expr_39 = (fxo_expr_38 * uint4(0u, 1664525u, 0u, 1664525u));
        uint4 fxo_expr_40 = uint4(fxo_ssa_458_0.x, fxo_ssa_458_0.x, fxo_ssa_458_0.x, fxo_ssa_458_0.x);
        uint4 fxo_ssa_489_0 = (uint4((fxo_expr_37 + fxo_expr_31).z, (fxo_expr_39 + fxo_expr_40).w, (fxo_expr_37 + fxo_expr_31).z, (fxo_expr_39 + fxo_expr_40).w) >> (uint4(16u, 16u, 16u, 16u) & 31u));
        uint4 fxo_expr_41 = uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w);
        int4 fxo_expr_42 = (fxo_expr_41 * uint4(1664525u, 0u, 1664525u, 0u));
        uint4 fxo_expr_43 = uint4(fxo_ssa_458_0.y, fxo_ssa_458_0.y, fxo_ssa_458_0.y, fxo_ssa_458_0.y);
        int4 fxo_expr_44 = (fxo_expr_43 * uint4(0u, 1664525u, 0u, 1664525u));
        uint4 fxo_expr_45 = uint4(fxo_ssa_458_0.x, fxo_ssa_458_0.x, fxo_ssa_458_0.x, fxo_ssa_458_0.x);
        uint4 fxo_ssa_506_0 = ((asuint(uint4((fxo_expr_42 + fxo_expr_31).x, (fxo_expr_44 + fxo_expr_45).y, (fxo_expr_42 + fxo_expr_31).z, (fxo_expr_44 + fxo_expr_45).w)) ^ asuint(fxo_ssa_489_0)) >> (uint4(9u, 9u, 9u, 9u) & 31u));
        precise float4 fxo_precise_526 = (asfloat(asint((fxo_ssa_506_0 + uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)))) + float4(-1.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_ssa_544_0 = asuint((asuint(asfloat(((float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).yxyx >= fxo_precise_526)) ? 0xffffffffu : 0u)) != 0u ? float4(-1.0f, -1.0f, -1.0f, -1.0f) : float4(1.0f, 1.0f, 1.0f, 1.0f)));
        precise float4 fxo_precise_559 = (asfloat(fxo_ssa_544_0) * asfloat(fxo_icb_2[asuint((asfloat(r1.xxxx)).x)]).yxyx);
        int4 fxo_expr_46 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_47 = uint4(r4.x, r4.x, fxo_expr_46.y, r4.x);
        int4 fxo_expr_48 = (fxo_expr_47 * uint4(0u, 1664525u, 1664525u, 747796405u));
        int4 fxo_expr_49 = (fxo_expr_48 + uint4(0u, 1013904223u, 1013904223u, 2891336453u));
        uint4 fxo_ssa_567_0 = (uint4(fxo_expr_49.w, fxo_expr_49.w, fxo_expr_49.w, fxo_expr_49.w) >> ((28u).xxxx & 31u));
        int4 fxo_expr_50 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_51 = uint4(r4.x, r4.x, fxo_expr_50.y, r4.x);
        int4 fxo_expr_52 = (fxo_expr_51 * uint4(0u, 1664525u, 1664525u, 747796405u));
        int4 fxo_expr_53 = (fxo_expr_52 + uint4(0u, 1013904223u, 1013904223u, 2891336453u));
        uint fxo_expr_54 = fxo_ssa_567_0.w;
        uint4 fxo_expr_55 = uint4(fxo_expr_54, fxo_expr_54, fxo_expr_54, fxo_expr_54);
        uint4 fxo_expr_56 = (fxo_expr_55 + (4u).xxxx);
        uint4 fxo_ssa_581_0 = (uint4(fxo_expr_53.w, fxo_expr_53.w, fxo_expr_53.w, fxo_expr_53.w) >> (uint4(asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w) & 31u));
        int4 fxo_expr_57 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_58 = uint4(r4.x, r4.x, fxo_expr_57.y, r4.x);
        int4 fxo_expr_59 = (fxo_expr_58 * uint4(0u, 1664525u, 1664525u, 747796405u));
        int4 fxo_expr_60 = (fxo_expr_59 + uint4(0u, 1013904223u, 1013904223u, 2891336453u));
        uint4 fxo_expr_61 = uint4(fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w);
        uint fxo_expr_62 = fxo_ssa_581_0.w;
        uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
        uint4 fxo_expr_64 = (asuint(fxo_expr_61) ^ asuint(fxo_expr_63));
        uint4 fxo_expr_65 = uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w);
        uint4 fxo_expr_66 = (fxo_expr_65 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_603_0 = (uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_67 = uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w);
        uint4 fxo_expr_68 = (fxo_expr_67 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_69 = uint4(fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w);
        uint fxo_expr_70 = fxo_ssa_603_0.w;
        uint4 fxo_expr_71 = uint4(fxo_expr_70, fxo_expr_70, fxo_expr_70, fxo_expr_70);
        uint4 fxo_expr_72 = (asuint(fxo_expr_69) ^ asuint(fxo_expr_71));
        uint4 fxo_expr_73 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_74 = (fxo_expr_73 * (747796405u).xxxx);
        int4 fxo_expr_75 = (fxo_expr_74 + (2891336453u).xxxx);
        uint4 fxo_ssa_626_0 = (uint4(fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w) >> ((28u).xxxx & 31u));
        uint4 fxo_expr_76 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_77 = (fxo_expr_76 * (747796405u).xxxx);
        int4 fxo_expr_78 = (fxo_expr_77 + (2891336453u).xxxx);
        uint fxo_expr_79 = fxo_ssa_626_0.w;
        uint4 fxo_expr_80 = uint4(fxo_expr_79, fxo_expr_79, fxo_expr_79, fxo_expr_79);
        uint4 fxo_expr_81 = (fxo_expr_80 + (4u).xxxx);
        uint4 fxo_ssa_640_0 = (uint4(fxo_expr_78.w, fxo_expr_78.w, fxo_expr_78.w, fxo_expr_78.w) >> (uint4(asint(fxo_expr_81).w, asint(fxo_expr_81).w, asint(fxo_expr_81).w, asint(fxo_expr_81).w) & 31u));
        uint4 fxo_expr_82 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_83 = (fxo_expr_82 * (747796405u).xxxx);
        int4 fxo_expr_84 = (fxo_expr_83 + (2891336453u).xxxx);
        uint4 fxo_expr_85 = uint4(fxo_expr_84.w, fxo_expr_84.w, fxo_expr_84.w, fxo_expr_84.w);
        uint fxo_expr_86 = fxo_ssa_640_0.w;
        uint4 fxo_expr_87 = uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86);
        uint4 fxo_expr_88 = (asuint(fxo_expr_85) ^ asuint(fxo_expr_87));
        uint4 fxo_expr_89 = uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w);
        uint4 fxo_expr_90 = (fxo_expr_89 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_662_0 = (uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_91 = uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w);
        uint4 fxo_expr_92 = (fxo_expr_91 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_93 = uint4(fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w);
        uint fxo_expr_94 = fxo_ssa_662_0.w;
        uint4 fxo_expr_95 = uint4(fxo_expr_94, fxo_expr_94, fxo_expr_94, fxo_expr_94);
        uint4 fxo_expr_96 = (asuint(fxo_expr_93) ^ asuint(fxo_expr_95));
        uint4 fxo_ssa_676_0 = (uint4(fxo_expr_96.w, fxo_expr_96.w, fxo_expr_96.w, fxo_expr_96.w) >> ((9u).xxxx & 31u));
        uint fxo_expr_97 = fxo_ssa_676_0.w;
        uint4 fxo_expr_98 = uint4(fxo_expr_97, fxo_expr_97, fxo_expr_97, fxo_expr_97);
        uint4 fxo_expr_99 = (fxo_expr_98 + (1065353216u).xxxx);
        precise float4 fxo_precise_690 = (asfloat(uint4(asint(fxo_expr_99).w, asint(fxo_expr_99).w, asint(fxo_expr_99).w, asint(fxo_expr_99).w)) + (-1.0f).xxxx);
        uint4 fxo_ssa_690_0 = asuint((fxo_precise_690));
        uint4 fxo_ssa_697_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_690_0).w, asuint(fxo_ssa_690_0).w, asuint(fxo_ssa_690_0).w, asuint(fxo_ssa_690_0).w)) < float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).zzzz)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_714 = mad((asuint(asfloat(uint4(fxo_ssa_697_0.w, fxo_ssa_697_0.w, fxo_ssa_697_0.w, fxo_ssa_697_0.w))) != 0u ? fxo_precise_559 : fxo_precise_559.wzwz), float4(0.5f, -0.5f, 0.5f, -0.5f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_tmp_ssa_s442 = ((uint4(r4.x, r4.x, asint((r4.xxxx + (1u).xxxx)).y, r4.x) * uint4(0u, 1664525u, 1664525u, 747796405u)) + uint4(0u, 1013904223u, 1013904223u, 2891336453u));
        r1.w = (asuint(uint4(fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w)) ^ asuint(uint4(fxo_ssa_662_0.w, fxo_ssa_662_0.w, fxo_ssa_662_0.w, fxo_ssa_662_0.w))).w;
        r2.w = fxo_ssa_697_0.w;
        r4.xy = fxo_ssa_458_0.xy;
        r5.yz = fxo_ssa_448_0.yz;
        r5.w = asuint(fxo_tmp_ssa_s442).w;
        r6.xyzw = asuint(fxo_precise_714).xyzw;
        r7.xyzw = fxo_ssa_489_0.xyzw;
        if (asuint((asuint(float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            r1.w = (((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r2.w = (r1.wwww >> ((28u).xxxx & 31u)).w;
            r2.w = (asint((r2.wwww + (4u).xxxx))).w;
            r2.w = (r1.wwww >> (r2.wwww & 31u)).w;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r2.wwww)))).w;
            r1.w = ((r1.wwww * asuint((5.638329e-29f).xxxx))).w;
            r2.w = (r1.wwww >> ((22u).xxxx & 31u)).w;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r2.wwww)))).w;
            precise float4 fxo_tmp_expr_s447 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_tmp_precise_s448 = (fxo_tmp_expr_s447.yyyy * fxo_tmp_expr_s447.xxxx);
            uint4 fxo_tmp_ssa_s449 = asuint((fxo_tmp_precise_s448));
            r2.w = fxo_tmp_ssa_s449.w;
            r1.w = (((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r3.w = (r1.wwww >> ((28u).xxxx & 31u)).w;
            r3.w = (asint((r3.wwww + (4u).xxxx))).w;
            r3.w = (r1.wwww >> (r3.wwww & 31u)).w;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r3.wwww)))).w;
            r1.w = ((r1.wwww * asuint((5.638329e-29f).xxxx))).w;
            r3.w = (r1.wwww >> ((22u).xxxx & 31u)).w;
            r1.w = ((uint4)((asuint(r1.wwww) ^ asuint(r3.wwww)))).w;
            r1.w = (r1.wwww >> ((9u).xxxx & 31u)).w;
            r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
            precise float4 fxo_tmp_precise_s450 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s451 = asuint((fxo_tmp_precise_s450));
            r1.w = fxo_tmp_ssa_s451.w;
            precise float4 fxo_tmp_precise_s452 = ((-float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).xxxx) + float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).yyyy);
            uint4 fxo_tmp_ssa_s453 = asuint((fxo_tmp_precise_s452));
            r3.w = fxo_tmp_ssa_s453.w;
            precise float4 fxo_tmp_precise_s454 = mad(asfloat(r1.wwww), asfloat(r3.wwww), float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).xxxx);
            uint4 fxo_tmp_ssa_s455 = asuint((fxo_tmp_precise_s454));
            r1.w = fxo_tmp_ssa_s455.w;
            r3.w = asuint((asuint(float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).xxxx) != 0u ? (1.0f).xxxx : (0.0f).xxxx)).w;
            precise float4 fxo_tmp_precise_s456 = mad(asfloat(r1.wwww), asfloat(r3.wwww), asfloat(r5.xxxx));
            uint4 fxo_tmp_ssa_s457 = asuint((fxo_tmp_precise_s456));
            r1.w = fxo_tmp_ssa_s457.w;
            r3.w = asuint((asfloat(((asint(asuint(float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).wwww)) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).w;
            r4.x = ((uint4)(~asuint(r3.wwww))).x;
            r4.y = asuint((asfloat(((asfloat(r1.wwww) >= (1.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r4.x = ((r4.yyyy & r4.xxxx)).x;
            r1.w = asuint((frac(asfloat(r1.wwww)))).w;
            r1.w = asuint((asuint(asfloat(r4.xxxx)) != 0u ? (0.9999f).xxxx : asfloat(r1.wwww))).w;
            if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
                precise float4 fxo_tmp_precise_s476 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s477 = asuint((fxo_tmp_precise_s476));
                r5.x = fxo_tmp_ssa_s477.x;
                r5.y = asuint(((0.5f).xxxx)).y;
                r5.z = asuint((float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).xxxx)).z;
                r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            }
            r5.xyzw = asuint(((1.0f / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xyxy))).xyzw;
            precise float4 fxo_tmp_precise_s458 = (asfloat(r2.wwww) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s459 = asuint((fxo_tmp_precise_s458));
            r4.x = fxo_tmp_ssa_s459.x;
            r4.x = asuint((frac(asfloat(r4.xxxx)))).x;
            precise float4 fxo_tmp_precise_s460 = mad(asfloat(r1.wwww), asfloat(r2.wwww), (-asfloat(r4.xxxx)));
            uint4 fxo_tmp_ssa_s461 = asuint((fxo_tmp_precise_s460));
            r1.w = fxo_tmp_ssa_s461.w;
            precise float4 fxo_precise_1027 = (asfloat(r1.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1027_0 = asuint((fxo_precise_1027));
            r4.y = fxo_ssa_1027_0.y;
            r7.x = asuint((asfloat(((asfloat(r4.yyyy) >= (-asfloat(r4.yyyy)))) ? 0xffffffffu : 0u))).x;
            r4.y = asuint((frac(abs(asfloat(r4.yyyy))))).y;
            r4.y = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r4.yyyy) : (-asfloat(r4.yyyy)))).y;
            precise float4 fxo_tmp_precise_s464 = (asfloat(r4.yyyy) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_tmp_ssa_s465 = asuint((fxo_tmp_precise_s464));
            r7.x = fxo_tmp_ssa_s465.x;
            precise float4 fxo_precise_1067 = (asfloat(r5.zzzz) * asfloat(r1.wwww));
            uint4 fxo_ssa_1067_0 = asuint((fxo_precise_1067));
            r4.y = fxo_ssa_1067_0.y;
            r7.y = asuint((floor(asfloat(r4.yyyy)))).y;
            precise float4 fxo_tmp_precise_s468 = mad(float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx, float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).yyyy, (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s469 = asuint((fxo_tmp_precise_s468));
            r4.y = fxo_tmp_ssa_s469.y;
            r4.y = asuint((asfloat(((asfloat(r1.wwww) < asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).y;
            r4.y = ((uint4)((asuint(r3.wwww) | asuint(r4.yyyy)))).y;
            r8.x = ((r4.yyyy & (1065353216u).xxxx)).x;
            precise float4 fxo_tmp_precise_s470 = (asfloat(r1.wwww) + asfloat(r8.xxxx));
            uint4 fxo_tmp_ssa_s471 = asuint((fxo_tmp_precise_s470));
            r1.w = fxo_tmp_ssa_s471.w;
            r2.w = asuint((asfloat(((asfloat(r1.wwww) >= asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
            r2.w = ((r2.wwww & r3.wwww)).w;
            r1.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? (0.0f).xxxx : asfloat(r1.wwww))).w;
            r2.w = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r4.xxxx) : (1.0f).xxxx)).w;
            precise float4 fxo_precise_1150 = (asfloat(r1.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1150_0 = asuint((fxo_precise_1150));
            r3.w = fxo_ssa_1150_0.w;
            r4.x = asuint((asfloat(((asfloat(r3.wwww) >= (-asfloat(r3.wwww)))) ? 0xffffffffu : 0u))).x;
            r3.w = asuint((frac(abs(asfloat(r3.wwww))))).w;
            r3.w = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.wwww) : (-asfloat(r3.wwww)))).w;
            precise float4 fxo_tmp_precise_s472 = (asfloat(r3.wwww) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_tmp_ssa_s473 = asuint((fxo_tmp_precise_s472));
            r7.z = fxo_tmp_ssa_s473.z;
            precise float4 fxo_precise_1190 = (asfloat(r5.zzzz) * asfloat(r1.wwww));
            uint4 fxo_ssa_1190_0 = asuint((fxo_precise_1190));
            r1.w = fxo_ssa_1190_0.w;
            r7.w = asuint((floor(asfloat(r1.wwww)))).w;
            precise float4 fxo_tmp_precise_s474 = (asfloat(r6) + asfloat(r7));
            r7.xyzw = asuint((fxo_tmp_precise_s474)).xyzw;
            precise float4 fxo_tmp_precise_s475 = (asfloat(r5) * asfloat(r7));
            o1.xyzw = (fxo_tmp_precise_s475).xyzw;
        }
        else {
            o1.xyzw = (asfloat(r6)).xyzw;
        }
    }
    if (AnimationProgressModes == 0) {

        v0.x = asfloat(input.sv_vertexid0);

        const uint4 fxo_dividend_89 = asuint(v0.xxxx);
        const uint4 fxo_divisor_89 = asuint((6u).xxxx);
        const uint4 fxo_safe_divisor_89 = max(fxo_divisor_89, 1u);
        uint4 fxo_ssa_98_0 = asuint((asfloat(g_lastAliveList[asuint(uint4((fxo_dividend_89 / fxo_divisor_89).x, (fxo_dividend_89 / fxo_divisor_89).x, (fxo_dividend_89 / fxo_divisor_89).x, (fxo_dividend_89 / fxo_divisor_89).x)).x]).xxxx.xxxx));
        uint4 fxo_ssa_109_0 = (((uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
        uint4 fxo_ssa_120_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y)).x)).xxxx));
        uint4 fxo_ssa_136_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w, asint((uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y) + (8u).xxxx)).w)).x)).xxxx));
        uint4 fxo_ssa_145_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z)).x)).xyzx));
        uint4 fxo_ssa_154_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_109_0.w, fxo_ssa_109_0.w, fxo_ssa_109_0.w, fxo_ssa_109_0.w)).x)).xxxx));
        uint4 fxo_ssa_163_0 = (((uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_ssa_174_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_163_0.y, fxo_ssa_163_0.y, fxo_ssa_163_0.y, fxo_ssa_163_0.y)).x)).xxxx));
        uint4 fxo_tmp_ssa_s1 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
        precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z)) * (0.5f).xxxx);
        uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
        uint fxo_tmp_expr_s4 = asuint(fxo_tmp_ssa_s3).w;
        precise float4 fxo_precise_201 = mad(asfloat(uint4(fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4)), asfloat(uint4(fxo_ssa_145_0.x, fxo_ssa_145_0.x, fxo_ssa_145_0.z, fxo_ssa_145_0.x)), asfloat(uint4(fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_136_0.z, fxo_ssa_120_0.x)));
        uint4 fxo_ssa_201_0 = asuint((fxo_precise_201));
        precise float4 fxo_precise_210 = (asfloat(uint4(asuint(fxo_ssa_201_0).x, asuint(fxo_ssa_201_0).z, asuint(fxo_ssa_201_0).x, asuint(fxo_ssa_201_0).x)) + (-float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w).xyxx));
        uint4 fxo_ssa_210_0 = asuint((fxo_precise_210));
        precise float4 fxo_tmp_expr_s5 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
        precise float4 fxo_tmp_precise_s6 = ((-fxo_tmp_expr_s5.xxxy) + fxo_tmp_expr_s5.zzzw);
        uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
        precise float4 fxo_precise_229 = saturate((asfloat(uint4(asuint(fxo_ssa_210_0).x, asuint(fxo_ssa_210_0).y, asuint(fxo_ssa_210_0).x, asuint(fxo_ssa_210_0).x)) / asfloat(uint4(asuint(fxo_tmp_ssa_s7).z, asuint(fxo_tmp_ssa_s7).w, asuint(fxo_tmp_ssa_s7).z, asuint(fxo_tmp_ssa_s7).z))));
        uint4 fxo_ssa_229_0 = asuint((fxo_precise_229));
        uint fxo_expr_2 = asuint(fxo_ssa_229_0).y;
        precise float4 fxo_precise_236 = ((-asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2))) + (1.0f).xxxx);
        uint4 fxo_ssa_236_0 = asuint((fxo_precise_236));
        uint4 fxo_ssa_244_0 = asuint((tex2Dlod(g_waterDepthMapSampler, float4(asfloat(uint4(asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_236_0).z, asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).x)).xy, 0.0f, (0.0f).xxxx.x)).yxzw));
        uint fxo_expr_3 = fxo_ssa_154_0.w;
        uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
        uint4 fxo_expr_5 = (fxo_expr_4 & (1048575u).xxxx);
        uint4 fxo_ssa_264_0 = asuint((float4(uint4(fxo_expr_5.w, fxo_expr_5.w, fxo_expr_5.w, fxo_expr_5.w))));
        uint4 fxo_ssa_269_0 = (uint4(fxo_ssa_154_0.w, fxo_ssa_154_0.w, fxo_ssa_154_0.w, fxo_ssa_154_0.w) >> ((20u).xxxx & 31u));
        uint4 fxo_ssa_276_0 = asuint((float4(uint4(fxo_ssa_269_0.w, fxo_ssa_269_0.w, fxo_ssa_269_0.w, fxo_ssa_269_0.w))));
        precise float4 fxo_precise_281 = (asfloat(uint4(fxo_ssa_276_0.w, fxo_ssa_276_0.w, fxo_ssa_276_0.w, fxo_ssa_276_0.w)) * (0.024420027f).xxxx);
        uint4 fxo_ssa_281_0 = asuint((fxo_precise_281));
        precise float4 fxo_precise_288 = mad(asfloat(uint4(fxo_ssa_264_0.w, fxo_ssa_264_0.w, fxo_ssa_264_0.w, fxo_ssa_264_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z))));
        uint4 fxo_ssa_288_0 = asuint((fxo_precise_288));
        uint fxo_expr_6 = asuint(fxo_ssa_288_0).z;
        uint4 fxo_ssa_298_0 = asuint((max(asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)), (0.0f).xxxx)));
        precise float4 fxo_precise_305 = mad(asfloat(uint4(fxo_ssa_276_0.w, fxo_ssa_276_0.w, fxo_ssa_276_0.w, fxo_ssa_276_0.w)), (0.024420027f).xxxx, (-asfloat(uint4(fxo_ssa_298_0.z, fxo_ssa_298_0.z, fxo_ssa_298_0.z, fxo_ssa_298_0.z))));
        uint4 fxo_ssa_305_0 = asuint((fxo_precise_305));
        uint fxo_expr_7 = asuint(fxo_ssa_281_0).x;
        uint4 fxo_ssa_315_0 = asuint(((1.0f / asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)))));
        precise float4 fxo_precise_320 = saturate((asfloat(uint4(fxo_ssa_315_0.w, fxo_ssa_315_0.w, fxo_ssa_315_0.w, fxo_ssa_315_0.w)) * asfloat(uint4(fxo_ssa_298_0.z, fxo_ssa_298_0.z, fxo_ssa_298_0.z, fxo_ssa_298_0.z))));
        uint4 fxo_ssa_320_0 = asuint((fxo_precise_320));
        uint fxo_expr_8 = asuint(fxo_ssa_320_0).z;
        precise float4 fxo_precise_327 = ((-asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8))) + (1.0f).xxxx);
        uint4 fxo_ssa_327_0 = asuint((fxo_precise_327));
        r0.x = fxo_ssa_98_0.x;
        r0.w = asuint(fxo_ssa_305_0).w;
        r1.x = (fxo_dividend_89 % fxo_divisor_89).x;
        r1.y = fxo_ssa_174_0.y;
        r1.z = asuint(fxo_ssa_320_0).z;
        r1.w = fxo_ssa_315_0.w;
        r2.x = asuint(fxo_ssa_201_0).x;
        r2.y = fxo_ssa_244_0.y;
        r2.z = asuint(fxo_ssa_201_0).z;
        r3.xyz = fxo_ssa_145_0.xyz;
        r4.x = asuint(fxo_ssa_281_0).x;
        r4.y = asuint(fxo_ssa_229_0).y;
        r4.z = asuint(fxo_ssa_236_0).z;
        r4.w = asuint(fxo_tmp_ssa_s7).w;
        r5.x = asuint(fxo_ssa_327_0).x;
        if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).yyyy)).x) != 0u) {
            precise float4 fxo_tmp_precise_s133 = mad(asfloat(r5.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
            r6.x = fxo_tmp_ssa_s134.x;
            r6.y = asuint(((0.5f).xxxx)).y;
            r6.z = asuint((float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).zzzz)).z;
            r1.z = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzxw)).z;
            precise float4 fxo_tmp_precise_s135 = (asfloat(r1.zzzz) * asfloat(r1.yyyy));
            uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
            r1.y = fxo_tmp_ssa_s136.y;
        }
        if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).wwww)).z;
            r1.zw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xzyw)).zw;
        }
        else {
            r1.zw = asuint((float4(0.0f, 0.0f, 1.0f, 1.0f))).zw;
        }
        uint4 fxo_tmp_expr_s8 = (r4.xxxx + (1u).xxxx);
        int4 fxo_tmp_expr_s9 = asint(fxo_tmp_expr_s8);
        uint4 fxo_tmp_expr_s10 = uint4(r4.x, fxo_tmp_expr_s9.y, r4.x, r4.x);
        int4 fxo_tmp_expr_s11 = (fxo_tmp_expr_s10 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_tmp_expr_s12 = (fxo_tmp_expr_s11 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_14 = uint4(fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y);
        int4 fxo_expr_15 = (fxo_expr_14 * (1664525u).xxxx);
        uint4 fxo_expr_16 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x);
        int4 fxo_expr_17 = (fxo_expr_15 + fxo_expr_16);
        int4 fxo_expr_18 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_19 = uint4(r4.x, fxo_expr_18.y, r4.x, r4.x);
        int4 fxo_expr_20 = (fxo_expr_19 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_21 = (fxo_expr_20 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_22 = uint4(fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y);
        int4 fxo_expr_23 = (fxo_expr_22 * (1664525u).xxxx);
        uint4 fxo_expr_24 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x);
        int fxo_expr_25 = (fxo_expr_23 + fxo_expr_24).x;
        uint4 fxo_ssa_458_0 = (uint4(fxo_expr_25, ((uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) * (1664525u).xxxx) + uint4(fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y)).y, fxo_expr_25, fxo_expr_25) >> (uint4(16u, 16u, 0u, 0u) & 31u));
        uint4 fxo_expr_26 = uint4(fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.y);
        int4 fxo_expr_27 = (fxo_expr_26 * (1664525u).xxxx);
        uint4 fxo_expr_28 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.x);
        int fxo_expr_29 = (fxo_expr_27 + fxo_expr_28).x;
        uint4 fxo_ssa_468_0 = ((uint4)((asuint(uint4(fxo_ssa_458_0.x, fxo_ssa_458_0.y, fxo_ssa_458_0.x, fxo_ssa_458_0.x)) ^ asuint(uint4(fxo_expr_29, ((uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x) * (1664525u).xxxx) + uint4(fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y, fxo_expr_21.y)).y, fxo_expr_29, fxo_expr_29)))));
        uint fxo_expr_30 = fxo_ssa_468_0.y;
        uint4 fxo_expr_31 = uint4(fxo_expr_30, fxo_expr_30, fxo_expr_30, fxo_expr_30);
        int4 fxo_expr_32 = (fxo_expr_31 * uint4(0u, 1664525u, 0u, 1664525u));
        uint fxo_expr_33 = fxo_ssa_468_0.x;
        uint4 fxo_expr_34 = uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33);
        int4 fxo_expr_35 = (fxo_expr_32 + fxo_expr_34);
        uint4 fxo_expr_36 = uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w);
        int4 fxo_expr_37 = (fxo_expr_36 * uint4(1664525u, 0u, 1664525u, 0u));
        uint4 fxo_expr_38 = uint4(fxo_ssa_468_0.y, fxo_ssa_468_0.y, fxo_ssa_468_0.y, fxo_ssa_468_0.y);
        int4 fxo_expr_39 = (fxo_expr_38 * uint4(0u, 1664525u, 0u, 1664525u));
        uint4 fxo_expr_40 = uint4(fxo_ssa_468_0.x, fxo_ssa_468_0.x, fxo_ssa_468_0.x, fxo_ssa_468_0.x);
        uint4 fxo_ssa_499_0 = (uint4((fxo_expr_37 + fxo_expr_31).z, (fxo_expr_39 + fxo_expr_40).w, (fxo_expr_37 + fxo_expr_31).z, (fxo_expr_39 + fxo_expr_40).w) >> (uint4(16u, 16u, 16u, 16u) & 31u));
        uint4 fxo_expr_41 = uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w);
        int4 fxo_expr_42 = (fxo_expr_41 * uint4(1664525u, 0u, 1664525u, 0u));
        uint4 fxo_expr_43 = uint4(fxo_ssa_468_0.y, fxo_ssa_468_0.y, fxo_ssa_468_0.y, fxo_ssa_468_0.y);
        int4 fxo_expr_44 = (fxo_expr_43 * uint4(0u, 1664525u, 0u, 1664525u));
        uint4 fxo_expr_45 = uint4(fxo_ssa_468_0.x, fxo_ssa_468_0.x, fxo_ssa_468_0.x, fxo_ssa_468_0.x);
        uint4 fxo_ssa_516_0 = ((asuint(uint4((fxo_expr_42 + fxo_expr_31).x, (fxo_expr_44 + fxo_expr_45).y, (fxo_expr_42 + fxo_expr_31).z, (fxo_expr_44 + fxo_expr_45).w)) ^ asuint(fxo_ssa_499_0)) >> (uint4(9u, 9u, 9u, 9u) & 31u));
        precise float4 fxo_precise_536 = (asfloat(asint((fxo_ssa_516_0 + uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)))) + float4(-1.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_ssa_554_0 = asuint((asuint(asfloat(((float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).yxyx >= fxo_precise_536)) ? 0xffffffffu : 0u)) != 0u ? float4(-1.0f, -1.0f, -1.0f, -1.0f) : float4(1.0f, 1.0f, 1.0f, 1.0f)));
        precise float4 fxo_precise_569 = (asfloat(fxo_ssa_554_0) * asfloat(fxo_icb_0[asuint((asfloat(r1.xxxx)).x)]).yxyx);
        int4 fxo_expr_46 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_47 = uint4(r4.x, fxo_expr_46.y, r4.x, r4.x);
        int4 fxo_expr_48 = (fxo_expr_47 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_49 = (fxo_expr_48 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_ssa_577_0 = (uint4(fxo_expr_49.z, fxo_expr_49.z, fxo_expr_49.z, fxo_expr_49.z) >> ((28u).xxxx & 31u));
        int4 fxo_expr_50 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_51 = uint4(r4.x, fxo_expr_50.y, r4.x, r4.x);
        int4 fxo_expr_52 = (fxo_expr_51 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_53 = (fxo_expr_52 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint fxo_expr_54 = fxo_ssa_577_0.w;
        uint4 fxo_expr_55 = uint4(fxo_expr_54, fxo_expr_54, fxo_expr_54, fxo_expr_54);
        uint4 fxo_expr_56 = (fxo_expr_55 + (4u).xxxx);
        uint4 fxo_ssa_591_0 = (uint4(fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z) >> (uint4(asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w) & 31u));
        int4 fxo_expr_57 = asint((r4.xxxx + (1u).xxxx));
        uint4 fxo_expr_58 = uint4(r4.x, fxo_expr_57.y, r4.x, r4.x);
        int4 fxo_expr_59 = (fxo_expr_58 * uint4(1664525u, 1664525u, 747796405u, 0u));
        int4 fxo_expr_60 = (fxo_expr_59 + uint4(1013904223u, 1013904223u, 2891336453u, 0u));
        uint4 fxo_expr_61 = uint4(fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z);
        uint fxo_expr_62 = fxo_ssa_591_0.w;
        uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
        uint4 fxo_expr_64 = (asuint(fxo_expr_61) ^ asuint(fxo_expr_63));
        uint4 fxo_expr_65 = uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w);
        uint4 fxo_expr_66 = (fxo_expr_65 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_613_0 = (uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_67 = uint4(fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w, fxo_expr_64.w);
        uint4 fxo_expr_68 = (fxo_expr_67 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_69 = uint4(fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w);
        uint fxo_expr_70 = fxo_ssa_613_0.w;
        uint4 fxo_expr_71 = uint4(fxo_expr_70, fxo_expr_70, fxo_expr_70, fxo_expr_70);
        uint4 fxo_expr_72 = (asuint(fxo_expr_69) ^ asuint(fxo_expr_71));
        uint4 fxo_expr_73 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_74 = (fxo_expr_73 * (747796405u).xxxx);
        int4 fxo_expr_75 = (fxo_expr_74 + (2891336453u).xxxx);
        uint4 fxo_ssa_636_0 = (uint4(fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w) >> ((28u).xxxx & 31u));
        uint4 fxo_expr_76 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_77 = (fxo_expr_76 * (747796405u).xxxx);
        int4 fxo_expr_78 = (fxo_expr_77 + (2891336453u).xxxx);
        uint fxo_expr_79 = fxo_ssa_636_0.w;
        uint4 fxo_expr_80 = uint4(fxo_expr_79, fxo_expr_79, fxo_expr_79, fxo_expr_79);
        uint4 fxo_expr_81 = (fxo_expr_80 + (4u).xxxx);
        uint4 fxo_ssa_650_0 = (uint4(fxo_expr_78.w, fxo_expr_78.w, fxo_expr_78.w, fxo_expr_78.w) >> (uint4(asint(fxo_expr_81).w, asint(fxo_expr_81).w, asint(fxo_expr_81).w, asint(fxo_expr_81).w) & 31u));
        uint4 fxo_expr_82 = uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w);
        int4 fxo_expr_83 = (fxo_expr_82 * (747796405u).xxxx);
        int4 fxo_expr_84 = (fxo_expr_83 + (2891336453u).xxxx);
        uint4 fxo_expr_85 = uint4(fxo_expr_84.w, fxo_expr_84.w, fxo_expr_84.w, fxo_expr_84.w);
        uint fxo_expr_86 = fxo_ssa_650_0.w;
        uint4 fxo_expr_87 = uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86);
        uint4 fxo_expr_88 = (asuint(fxo_expr_85) ^ asuint(fxo_expr_87));
        uint4 fxo_expr_89 = uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w);
        uint4 fxo_expr_90 = (fxo_expr_89 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_672_0 = (uint4(fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w, fxo_expr_90.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_91 = uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w);
        uint4 fxo_expr_92 = (fxo_expr_91 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_93 = uint4(fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w);
        uint fxo_expr_94 = fxo_ssa_672_0.w;
        uint4 fxo_expr_95 = uint4(fxo_expr_94, fxo_expr_94, fxo_expr_94, fxo_expr_94);
        uint4 fxo_expr_96 = (asuint(fxo_expr_93) ^ asuint(fxo_expr_95));
        uint4 fxo_ssa_686_0 = (uint4(fxo_expr_96.w, fxo_expr_96.w, fxo_expr_96.w, fxo_expr_96.w) >> ((9u).xxxx & 31u));
        uint fxo_expr_97 = fxo_ssa_686_0.w;
        uint4 fxo_expr_98 = uint4(fxo_expr_97, fxo_expr_97, fxo_expr_97, fxo_expr_97);
        uint4 fxo_expr_99 = (fxo_expr_98 + (1065353216u).xxxx);
        precise float4 fxo_precise_700 = (asfloat(uint4(asint(fxo_expr_99).w, asint(fxo_expr_99).w, asint(fxo_expr_99).w, asint(fxo_expr_99).w)) + (-1.0f).xxxx);
        uint4 fxo_ssa_700_0 = asuint((fxo_precise_700));
        uint4 fxo_ssa_707_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_700_0).w, asuint(fxo_ssa_700_0).w, asuint(fxo_ssa_700_0).w, asuint(fxo_ssa_700_0).w)) < float4(g_uvFlip.x, g_uvFlip.y, g_uvFlip.z, g_uvFlip.w).zzzz)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_724 = mad((asuint(asfloat(uint4(fxo_ssa_707_0.w, fxo_ssa_707_0.w, fxo_ssa_707_0.w, fxo_ssa_707_0.w))) != 0u ? fxo_precise_569 : fxo_precise_569.wzwz), float4(0.5f, -0.5f, 0.5f, -0.5f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        r2.w = (asuint(uint4(fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w, fxo_expr_92.w)) ^ asuint(uint4(fxo_ssa_672_0.w, fxo_ssa_672_0.w, fxo_ssa_672_0.w, fxo_ssa_672_0.w))).w;
        r3.w = fxo_ssa_707_0.w;
        r4.xyzw = asuint(fxo_precise_724).xyzw;
        r5.xyzw = asuint(fxo_precise_569).xyzw;
        r6.xyzw = fxo_ssa_499_0.xyzw;
        if (asuint((asuint(float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
            r2.w = (((r2.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r3.w = (r2.wwww >> ((28u).xxxx & 31u)).w;
            r3.w = (asint((r3.wwww + (4u).xxxx))).w;
            r3.w = (r2.wwww >> (r3.wwww & 31u)).w;
            r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r3.wwww)))).w;
            r2.w = ((r2.wwww * asuint((5.638329e-29f).xxxx))).w;
            r3.w = (r2.wwww >> ((22u).xxxx & 31u)).w;
            r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r3.wwww)))).w;
            r3.w = (r2.wwww >> ((9u).xxxx & 31u)).w;
            r3.w = (asint((r3.wwww + (1065353216u).xxxx))).w;
            precise float4 fxo_tmp_precise_s137 = (asfloat(r3.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s138 = asuint((fxo_tmp_precise_s137));
            r3.w = fxo_tmp_ssa_s138.w;
            precise float4 fxo_expr_100 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_823 = ((-fxo_expr_100.zzzz) + fxo_expr_100.wwww);
            uint4 fxo_ssa_823_0 = asuint((fxo_precise_823));
            r5.x = fxo_ssa_823_0.x;
            precise float4 fxo_tmp_precise_s142 = mad(asfloat(r3.wwww), asfloat(r5.xxxx), float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz);
            uint4 fxo_tmp_ssa_s143 = asuint((fxo_tmp_precise_s142));
            r3.w = fxo_tmp_ssa_s143.w;
            r5.x = asuint((asfloat(((float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).wwww < (0.001f).xxxx)) ? 0xffffffffu : 0u))).x;
            r3.w = asuint((asuint(asfloat(r5.xxxx)) != 0u ? float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).zzzz : asfloat(r3.wwww))).w;
            precise float4 fxo_expr_101 = float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w);
            precise float4 fxo_precise_861 = (fxo_expr_101.yyyy * fxo_expr_101.xxxx);
            uint4 fxo_ssa_861_0 = asuint((fxo_precise_861));
            r5.x = fxo_ssa_861_0.x;
            r3.w = asuint((max(asfloat(r3.wwww), (0.001f).xxxx))).w;
            precise float4 fxo_tmp_precise_s146 = (asfloat(r5.xxxx) / asfloat(r3.wwww));
            uint4 fxo_tmp_ssa_s147 = asuint((fxo_tmp_precise_s146));
            r3.w = fxo_tmp_ssa_s147.w;
            precise float4 fxo_tmp_precise_s148 = (asfloat(r0.wwww) / asfloat(r3.wwww));
            uint4 fxo_tmp_ssa_s149 = asuint((fxo_tmp_precise_s148));
            r3.w = fxo_tmp_ssa_s149.w;
            r2.w = (((r2.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r5.y = (r2.wwww >> ((28u).xxxx & 31u)).y;
            r5.y = (asint((r5.yyyy + (4u).xxxx))).y;
            r5.y = (r2.wwww >> (r5.yyyy & 31u)).y;
            r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r5.yyyy)))).w;
            r2.w = ((r2.wwww * asuint((5.638329e-29f).xxxx))).w;
            r5.y = (r2.wwww >> ((22u).xxxx & 31u)).y;
            r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r5.yyyy)))).w;
            r2.w = (r2.wwww >> ((9u).xxxx & 31u)).w;
            r2.w = (asint((r2.wwww + (1065353216u).xxxx))).w;
            precise float4 fxo_tmp_precise_s150 = (asfloat(r2.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s151 = asuint((fxo_tmp_precise_s150));
            r2.w = fxo_tmp_ssa_s151.w;
            precise float4 fxo_tmp_precise_s152 = ((-float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).xxxx) + float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).yyyy);
            uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
            r5.y = fxo_tmp_ssa_s153.y;
            precise float4 fxo_tmp_precise_s154 = mad(asfloat(r2.wwww), asfloat(r5.yyyy), float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).xxxx);
            uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
            r2.w = fxo_tmp_ssa_s155.w;
            r5.y = asuint((asuint(float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).xxxx) != 0u ? (1.0f).xxxx : (0.0f).xxxx)).y;
            precise float4 fxo_tmp_precise_s156 = mad(asfloat(r2.wwww), asfloat(r5.yyyy), asfloat(r3.wwww));
            uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
            r2.w = fxo_tmp_ssa_s157.w;
            r3.w = asuint((asfloat(((asint(asuint(float4(g_ranfomFramerange.x, g_ranfomFramerange.y, asfloat((g_flipbook) ? 0xffffffffu : 0u), asfloat((g_flipbookLoop) ? 0xffffffffu : 0u)).wwww)) != asint((0u).xxxx))) ? 0xffffffffu : 0u))).w;
            r5.y = ((uint4)(~asuint(r3.wwww))).y;
            r5.z = asuint((asfloat(((asfloat(r2.wwww) >= (1.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            r5.y = ((r5.zzzz & r5.yyyy)).y;
            r2.w = asuint((frac(asfloat(r2.wwww)))).w;
            r2.w = asuint((asuint(asfloat(r5.yyyy)) != 0u ? (0.9999f).xxxx : asfloat(r2.wwww))).w;
            if (asuint((asuint(float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
                precise float4 fxo_tmp_precise_s176 = mad(asfloat(r2.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
                r6.x = fxo_tmp_ssa_s177.x;
                r6.y = asuint(((0.5f).xxxx)).y;
                r6.z = asuint((float4(g_animationOverLifetime, asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useAnimationLifetime) ? 0xffffffffu : 0u)).xxxx)).z;
                r2.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            }
            r6.xyzw = asuint(((1.0f / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xyxy))).xyzw;
            precise float4 fxo_tmp_precise_s158 = (asfloat(r5.xxxx) * asfloat(r2.wwww));
            uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
            r5.y = fxo_tmp_ssa_s159.y;
            r5.y = asuint((frac(asfloat(r5.yyyy)))).y;
            precise float4 fxo_tmp_precise_s160 = mad(asfloat(r2.wwww), asfloat(r5.xxxx), (-asfloat(r5.yyyy)));
            uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
            r2.w = fxo_tmp_ssa_s161.w;
            precise float4 fxo_precise_1117 = (asfloat(r2.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1117_0 = asuint((fxo_precise_1117));
            r5.z = fxo_ssa_1117_0.z;
            r5.w = asuint((asfloat(((asfloat(r5.zzzz) >= (-asfloat(r5.zzzz)))) ? 0xffffffffu : 0u))).w;
            r5.z = asuint((frac(abs(asfloat(r5.zzzz))))).z;
            r5.z = asuint((asuint(asfloat(r5.wwww)) != 0u ? asfloat(r5.zzzz) : (-asfloat(r5.zzzz)))).z;
            precise float4 fxo_tmp_precise_s164 = (asfloat(r5.zzzz) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
            r7.x = fxo_tmp_ssa_s165.x;
            precise float4 fxo_precise_1157 = (asfloat(r6.zzzz) * asfloat(r2.wwww));
            uint4 fxo_ssa_1157_0 = asuint((fxo_precise_1157));
            r5.z = fxo_ssa_1157_0.z;
            r7.y = asuint((floor(asfloat(r5.zzzz)))).y;
            precise float4 fxo_tmp_precise_s168 = mad(float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx, float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).yyyy, (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
            r5.z = fxo_tmp_ssa_s169.z;
            r5.z = asuint((asfloat(((asfloat(r2.wwww) < asfloat(r5.zzzz))) ? 0xffffffffu : 0u))).z;
            r5.z = ((uint4)((asuint(r3.wwww) | asuint(r5.zzzz)))).z;
            r5.w = ((r5.zzzz & (1065353216u).xxxx)).w;
            precise float4 fxo_tmp_precise_s170 = (asfloat(r2.wwww) + asfloat(r5.wwww));
            uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
            r2.w = fxo_tmp_ssa_s171.w;
            r5.x = asuint((asfloat(((asfloat(r2.wwww) >= asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).x;
            r3.w = ((r3.wwww & r5.xxxx)).w;
            r2.w = asuint((asuint(asfloat(r3.wwww)) != 0u ? (0.0f).xxxx : asfloat(r2.wwww))).w;
            r3.w = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r5.yyyy) : (1.0f).xxxx)).w;
            precise float4 fxo_precise_1240 = (asfloat(r2.wwww) / float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_ssa_1240_0 = asuint((fxo_precise_1240));
            r5.x = fxo_ssa_1240_0.x;
            r5.y = asuint((asfloat(((asfloat(r5.xxxx) >= (-asfloat(r5.xxxx)))) ? 0xffffffffu : 0u))).y;
            r5.x = asuint((frac(abs(asfloat(r5.xxxx))))).x;
            r5.x = asuint((asuint(asfloat(r5.yyyy)) != 0u ? asfloat(r5.xxxx) : (-asfloat(r5.xxxx)))).x;
            precise float4 fxo_tmp_precise_s172 = (asfloat(r5.xxxx) * float4(g_flipbookParams0.x, g_flipbookParams0.y, g_flipbookParams0.z, g_flipbookParams0.w).xxxx);
            uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
            r7.z = fxo_tmp_ssa_s173.z;
            precise float4 fxo_precise_1280 = (asfloat(r6.zzzz) * asfloat(r2.wwww));
            uint4 fxo_ssa_1280_0 = asuint((fxo_precise_1280));
            r2.w = fxo_ssa_1280_0.w;
            r7.w = asuint((floor(asfloat(r2.wwww)))).w;
            precise float4 fxo_tmp_precise_s174 = (asfloat(r4) + asfloat(r7));
            r5.xyzw = asuint((fxo_tmp_precise_s174)).xyzw;
            precise float4 fxo_tmp_precise_s175 = (asfloat(r6) * asfloat(r5));
            o1.xyzw = (fxo_tmp_precise_s175).xyzw;
        }
        else {
            o1.xyzw = (asfloat(r4)).xyzw;
        }
        precise float4 fxo_tmp_precise_s83 = (asfloat(r1.yyyy) * asfloat(fxo_icb_0[asuint((asfloat(r1.xxxx)).x)]).xyxx);
        uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
        precise float4 fxo_tmp_precise_s85 = (asfloat(uint4(asuint(fxo_tmp_ssa_s84).x, asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).x, asuint(fxo_tmp_ssa_s84).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
        uint4 fxo_tmp_ssa_s87 = asuint(((0.0f).xxxx));
        r1.xy = asuint(fxo_tmp_ssa_s84).xy;
        r4.xy = asuint(fxo_tmp_ssa_s86).xy;
        r4.z = fxo_tmp_ssa_s87.z;
    }
    else if (AnimationProgressModes == 1) {
        precise float4 fxo_tmp_precise_s252 = (asfloat(r1.yyyy) * asfloat(fxo_icb_1[asuint((asfloat(r1.xxxx)).x)]).xyxx);
        uint4 fxo_tmp_ssa_s253 = asuint((fxo_tmp_precise_s252));
        precise float4 fxo_tmp_precise_s254 = (asfloat(uint4(asuint(fxo_tmp_ssa_s253).x, asuint(fxo_tmp_ssa_s253).y, asuint(fxo_tmp_ssa_s253).x, asuint(fxo_tmp_ssa_s253).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s255 = asuint((fxo_tmp_precise_s254));
        uint4 fxo_tmp_ssa_s87 = asuint(((0.0f).xxxx));
        r1.xy = asuint(fxo_tmp_ssa_s255).xy;
        r1.w = fxo_tmp_ssa_s87.w;
    }
    else {
        precise float4 fxo_tmp_precise_s443 = (asfloat(r1.yyyy) * asfloat(fxo_icb_2[asuint((asfloat(r1.xxxx)).x)]).xyxx);
        uint4 fxo_tmp_ssa_s444 = asuint((fxo_tmp_precise_s443));
        precise float4 fxo_tmp_precise_s445 = (asfloat(uint4(asuint(fxo_tmp_ssa_s444).x, asuint(fxo_tmp_ssa_s444).y, asuint(fxo_tmp_ssa_s444).x, asuint(fxo_tmp_ssa_s444).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s446 = asuint((fxo_tmp_precise_s445));
        uint4 fxo_tmp_ssa_s87 = asuint(((0.0f).xxxx));
        r1.xy = asuint(fxo_tmp_ssa_s446).xy;
        r1.w = fxo_tmp_ssa_s87.w;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        if (AnimationProgressModes == 0) {
            r1.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
            r1.xy = asuint((asfloat(g_particlesStatic.Load4(asuint(r1.xxxx).x)).xyxx)).xy;
            r5.xy = (r1.xxxx >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
        }
        else {
            r3.w = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).w;
            r4.xy = asuint((asfloat(g_particlesStatic.Load4(asuint(r3.wwww).x)).xyxx)).xy;
            r5.xy = (r4.xxxx >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
        }
        r5.xy = ((r5.xyxx & uint4(32752u, 32752u, 0u, 0u))).xy;
        r5.yz = asuint((float4(f16tof32(asuint(r5.xxyx).x), f16tof32(asuint(r5.xxyx).y), f16tof32(asuint(r5.xxyx).z), f16tof32(asuint(r5.xxyx).w)))).yz;
        if (AnimationProgressModes == 0) {
            r1.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r1.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
            r5.x = asuint((float4(f16tof32(asuint(r1.xxxx).x), f16tof32(asuint(r1.xxxx).y), f16tof32(asuint(r1.xxxx).z), f16tof32(asuint(r1.xxxx).w)))).x;
            precise float4 fxo_tmp_precise_s178 = mad(asfloat(r5.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
            r5.xyz = fxo_tmp_ssa_s179.xyz;
            precise float4 fxo_tmp_precise_s180 = (asfloat(r1.yyyy) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
            r1.x = fxo_tmp_ssa_s181.x;
            r1.x = asuint((sin(asfloat(r1.xxxx)))).x;
            r6.x = asuint((cos(asfloat(r1.xxxx)))).x;
            precise float4 fxo_tmp_precise_s182 = (asfloat(r1.xxxx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
            r5.xyz = fxo_tmp_ssa_s183.xyz;
            precise float4 fxo_tmp_precise_s184 = (asfloat(r4.zzxy) * asfloat(r5.yyzx));
            uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
            r6.yzw = fxo_tmp_ssa_s185.yzw;
            precise float4 fxo_tmp_precise_s186 = mad(asfloat(r5.xxyz), asfloat(r4.xxyz), (-asfloat(r6.yyzw)));
            uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
            r6.yzw = fxo_tmp_ssa_s187.yzw;
            precise float4 fxo_tmp_precise_s188 = mad(asfloat(r6.xxxx), asfloat(r4.yzxy), asfloat(r6.yzwy));
            uint4 fxo_tmp_ssa_s189 = asuint((fxo_tmp_precise_s188));
            r6.xyz = fxo_tmp_ssa_s189.xyz;
            precise float4 fxo_tmp_precise_s190 = (asfloat(r5.xyzx) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
            r7.xyz = fxo_tmp_ssa_s191.xyz;
            precise float4 fxo_tmp_precise_s192 = mad(asfloat(r5.zxyz), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
            uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
            r5.xyz = fxo_tmp_ssa_s193.xyz;
            precise float4 fxo_tmp_precise_s194 = mad(asfloat(r5.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r4.xyzx));
            uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
            r4.xyz = fxo_tmp_ssa_s195.xyz;
        }
        else if (AnimationProgressModes == 1) {
            r3.w = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r4.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).w;
            r5.x = asuint((float4(f16tof32(asuint(r3.wwww).x), f16tof32(asuint(r3.wwww).y), f16tof32(asuint(r3.wwww).z), f16tof32(asuint(r3.wwww).w)))).x;
            precise float4 fxo_tmp_precise_s310 = mad(asfloat(r5.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
            r5.xyz = fxo_tmp_ssa_s311.xyz;
            precise float4 fxo_tmp_precise_s312 = (asfloat(r4.yyyy) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s313 = asuint((fxo_tmp_precise_s312));
            r3.w = fxo_tmp_ssa_s313.w;
            r4.x = asuint((sin(asfloat(r3.wwww)))).x;
            r6.x = asuint((cos(asfloat(r3.wwww)))).x;
            precise float4 fxo_tmp_precise_s314 = (asfloat(r4.xxxx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s315 = asuint((fxo_tmp_precise_s314));
            r5.xyz = fxo_tmp_ssa_s315.xyz;
            precise float4 fxo_tmp_precise_s316 = (asfloat(r1.wwxy) * asfloat(r5.yyzx));
            uint4 fxo_tmp_ssa_s317 = asuint((fxo_tmp_precise_s316));
            r6.yzw = fxo_tmp_ssa_s317.yzw;
            precise float4 fxo_tmp_precise_s318 = mad(asfloat(r5.xxyz), asfloat(r1.xxyw), (-asfloat(r6.yyzw)));
            uint4 fxo_tmp_ssa_s319 = asuint((fxo_tmp_precise_s318));
            r6.yzw = fxo_tmp_ssa_s319.yzw;
            precise float4 fxo_tmp_precise_s320 = mad(asfloat(r6.xxxx), asfloat(r1.ywxy), asfloat(r6.yzwy));
            uint4 fxo_tmp_ssa_s321 = asuint((fxo_tmp_precise_s320));
            r6.xyz = fxo_tmp_ssa_s321.xyz;
            precise float4 fxo_tmp_precise_s322 = (asfloat(r5.xyzx) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s323 = asuint((fxo_tmp_precise_s322));
            r7.xyz = fxo_tmp_ssa_s323.xyz;
            precise float4 fxo_tmp_precise_s324 = mad(asfloat(r5.zxyz), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
            uint4 fxo_tmp_ssa_s325 = asuint((fxo_tmp_precise_s324));
            r5.xyz = fxo_tmp_ssa_s325.xyz;
            precise float4 fxo_tmp_precise_s326 = mad(asfloat(r5.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), asfloat(r1.xyxw));
            uint4 fxo_tmp_ssa_s327 = asuint((fxo_tmp_precise_s326));
            r1.xyw = fxo_tmp_ssa_s327.xyw;
        }
        else {
            r3.w = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r4.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).w;
            r5.x = asuint((float4(f16tof32(asuint(r3.wwww).x), f16tof32(asuint(r3.wwww).y), f16tof32(asuint(r3.wwww).z), f16tof32(asuint(r3.wwww).w)))).x;
            precise float4 fxo_tmp_precise_s478 = mad(asfloat(r5.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s479 = asuint((fxo_tmp_precise_s478));
            r5.xyz = fxo_tmp_ssa_s479.xyz;
            precise float4 fxo_tmp_precise_s480 = (asfloat(r4.yyyy) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s481 = asuint((fxo_tmp_precise_s480));
            r3.w = fxo_tmp_ssa_s481.w;
            r4.x = asuint((sin(asfloat(r3.wwww)))).x;
            r6.x = asuint((cos(asfloat(r3.wwww)))).x;
            precise float4 fxo_tmp_precise_s482 = (asfloat(r4.xxxx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s483 = asuint((fxo_tmp_precise_s482));
            r5.xyz = fxo_tmp_ssa_s483.xyz;
            precise float4 fxo_tmp_precise_s484 = (asfloat(r1.wwxy) * asfloat(r5.yyzx));
            uint4 fxo_tmp_ssa_s485 = asuint((fxo_tmp_precise_s484));
            r6.yzw = fxo_tmp_ssa_s485.yzw;
            precise float4 fxo_tmp_precise_s486 = mad(asfloat(r5.xxyz), asfloat(r1.xxyw), (-asfloat(r6.yyzw)));
            uint4 fxo_tmp_ssa_s487 = asuint((fxo_tmp_precise_s486));
            r6.yzw = fxo_tmp_ssa_s487.yzw;
            precise float4 fxo_tmp_precise_s488 = mad(asfloat(r6.xxxx), asfloat(r1.ywxy), asfloat(r6.yzwy));
            uint4 fxo_tmp_ssa_s489 = asuint((fxo_tmp_precise_s488));
            r6.xyz = fxo_tmp_ssa_s489.xyz;
            precise float4 fxo_tmp_precise_s490 = (asfloat(r5.xyzx) * asfloat(r6.xyzx));
            uint4 fxo_tmp_ssa_s491 = asuint((fxo_tmp_precise_s490));
            r7.xyz = fxo_tmp_ssa_s491.xyz;
            precise float4 fxo_tmp_precise_s492 = mad(asfloat(r5.zxyz), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
            uint4 fxo_tmp_ssa_s493 = asuint((fxo_tmp_precise_s492));
            r5.xyz = fxo_tmp_ssa_s493.xyz;
            precise float4 fxo_tmp_precise_s494 = mad(asfloat(r5.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), asfloat(r1.xyxw));
            uint4 fxo_tmp_ssa_s495 = asuint((fxo_tmp_precise_s494));
            r1.xyw = fxo_tmp_ssa_s495.xyw;
        }
    }
    else {
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx)).x) != 0u) {
            if (AnimationProgressModes == 0) {
            }
            else if (AnimationProgressModes == 1) {
                precise float4 fxo_tmp_precise_s328 = mad(asfloat(r0.wwww), (0.024420027f).xxxx, (-asfloat(r1.zzzz)));
                uint4 fxo_tmp_ssa_s329 = asuint((fxo_tmp_precise_s328));
                r0.w = fxo_tmp_ssa_s329.w;
            }
            else {
                precise float4 fxo_tmp_precise_s496 = mad(asfloat(r0.wwww), (0.024420027f).xxxx, (-asfloat(r1.zzzz)));
                uint4 fxo_tmp_ssa_s497 = asuint((fxo_tmp_precise_s496));
                r0.w = fxo_tmp_ssa_s497.w;
            }
            r0.yz = (asint((r0.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
            r5.xyzw = (((r0.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
            r0.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
            r0.y = (((r5.zzzz * r0.xxxx) + r5.yyyy)).y;
            r0.z = (((r0.xxxx * r0.yyyy) + r5.zzzz)).z;
            r5.xyz = (r0.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
            r0.xyz = ((uint4)((asuint(r0.xyzx) ^ asuint(r5.xyzx)))).xyz;
            r5.y = (((r0.yyyy * r0.zzzz) + r0.xxxx)).y;
            r5.z = (((r0.zzzz * r5.yyyy) + r0.yyyy)).z;
            r5.x = (((r5.yyyy * r5.zzzz) + r0.zzzz)).x;
            r0.xyz = (r5.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
            r0.xyz = (asint((r0.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
            if (AnimationProgressModes == 0) {
                precise float4 fxo_tmp_precise_s196 = (asfloat(r0.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
                r0.xyz = fxo_tmp_ssa_s197.xyz;
            }
            else if (AnimationProgressModes == 1) {
                precise float4 fxo_tmp_precise_s330 = (asfloat(r0.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s331 = asuint((fxo_tmp_precise_s330));
                r0.xyz = fxo_tmp_ssa_s331.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s498 = (asfloat(r0.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s499 = asuint((fxo_tmp_precise_s498));
                r0.xyz = fxo_tmp_ssa_s499.xyz;
            }
            r0.xyz = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r0.xyzx) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).zxyz)).xyz;
            if (AnimationProgressModes == 0) {
                r1.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
                r1.y = asuint((asfloat(((asfloat(r1.xxxx) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                r1.x = asuint((rsqrt(asfloat(r1.xxxx)))).x;
                precise float4 fxo_precise_1653 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1653_0 = asuint((fxo_precise_1653));
                r0.xyz = fxo_ssa_1653_0.xyz;
                r0.xyz = asuint((asuint(asfloat(r1.yyyy)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r0.xyzx))).xyz;
                r1.x = (r5.wwww >> ((28u).xxxx & 31u)).x;
                r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
                r1.x = (r5.wwww >> (r1.xxxx & 31u)).x;
                r1.x = ((uint4)((asuint(r5.wwww) ^ asuint(r1.xxxx)))).x;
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
                precise float4 fxo_tmp_precise_s200 = (asfloat(r1.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
                r1.y = fxo_tmp_ssa_s201.y;
                precise float4 fxo_tmp_expr_s202 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s203 = ((-fxo_tmp_expr_s202.xxxx) + fxo_tmp_expr_s202.yyyy);
                uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
                r2.w = fxo_tmp_ssa_s204.w;
                precise float4 fxo_tmp_precise_s205 = mad(asfloat(r1.yyyy), asfloat(r2.wwww), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s206 = asuint((fxo_tmp_precise_s205));
                r1.y = fxo_tmp_ssa_s206.y;
                r1.x = (((r1.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                r2.w = (r1.xxxx >> ((28u).xxxx & 31u)).w;
                r2.w = (asint((r2.wwww + (4u).xxxx))).w;
                r2.w = (r1.xxxx >> (r2.wwww & 31u)).w;
                r1.x = ((uint4)((asuint(r1.xxxx) ^ asuint(r2.wwww)))).x;
                r1.x = ((r1.xxxx * asuint((5.638329e-29f).xxxx))).x;
                r2.w = (r1.xxxx >> ((22u).xxxx & 31u)).w;
                r1.x = ((uint4)((asuint(r1.xxxx) ^ asuint(r2.wwww)))).x;
                r1.x = (r1.xxxx >> ((9u).xxxx & 31u)).x;
                r1.x = (asint((r1.xxxx + (1065353216u).xxxx))).x;
                precise float4 fxo_tmp_precise_s207 = (asfloat(r1.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s208 = asuint((fxo_tmp_precise_s207));
                r1.x = fxo_tmp_ssa_s208.x;
                precise float4 fxo_tmp_precise_s209 = (asfloat(r1.xxxx) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                r2.w = fxo_tmp_ssa_s210.w;
                precise float4 fxo_tmp_expr_s211 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s212 = ((-fxo_tmp_expr_s211.xxxx) + fxo_tmp_expr_s211.yyyy);
                uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
                r4.w = fxo_tmp_ssa_s213.w;
                precise float4 fxo_tmp_precise_s214 = mad(asfloat(r1.xxxx), asfloat(r4.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                r1.x = fxo_tmp_ssa_s215.x;
                precise float4 fxo_tmp_precise_s216 = (asfloat(r1.xxxx) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                r1.x = fxo_tmp_ssa_s217.x;
                r1.x = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r2.wwww) : asfloat(r1.xxxx))).x;
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(r1.yyyy), asfloat(r0.wwww), asfloat(r1.xxxx));
                uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                r0.w = fxo_tmp_ssa_s219.w;
                precise float4 fxo_tmp_precise_s220 = (asfloat(r0.wwww) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                r0.w = fxo_tmp_ssa_s221.w;
                r1.x = asuint((sin(asfloat(r0.wwww)))).x;
            }
            else if (AnimationProgressModes == 1) {
                r1.z = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).z;
                r3.w = asuint((asfloat(((asfloat(r1.zzzz) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
                precise float4 fxo_tmp_precise_s332 = (asfloat(r0.xyzx) * asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s333 = asuint((fxo_tmp_precise_s332));
                r0.xyz = fxo_tmp_ssa_s333.xyz;
                r0.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r0.xyzx))).xyz;
                r1.z = (r5.wwww >> ((28u).xxxx & 31u)).z;
                r1.z = (asint((r1.zzzz + (4u).xxxx))).z;
                r1.z = (r5.wwww >> (r1.zzzz & 31u)).z;
                r1.z = ((uint4)((asuint(r5.wwww) ^ asuint(r1.zzzz)))).z;
                r1.z = ((r1.zzzz * asuint((5.638329e-29f).xxxx))).z;
                r3.w = (r1.zzzz >> ((22u).xxxx & 31u)).w;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r3.wwww)))).z;
                r1.z = (((r1.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).z;
                r3.w = (r1.zzzz >> ((28u).xxxx & 31u)).w;
                r3.w = (asint((r3.wwww + (4u).xxxx))).w;
                r3.w = (r1.zzzz >> (r3.wwww & 31u)).w;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r3.wwww)))).z;
                r1.z = ((r1.zzzz * asuint((5.638329e-29f).xxxx))).z;
                r3.w = (r1.zzzz >> ((22u).xxxx & 31u)).w;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r3.wwww)))).z;
                r3.w = (r1.zzzz >> ((9u).xxxx & 31u)).w;
                r3.w = (asint((r3.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s334 = (asfloat(r3.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s335 = asuint((fxo_tmp_precise_s334));
                r3.w = fxo_tmp_ssa_s335.w;
                precise float4 fxo_tmp_expr_s336 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s337 = ((-fxo_tmp_expr_s336.xxxx) + fxo_tmp_expr_s336.yyyy);
                uint4 fxo_tmp_ssa_s338 = asuint((fxo_tmp_precise_s337));
                r4.x = fxo_tmp_ssa_s338.x;
                precise float4 fxo_tmp_precise_s339 = mad(asfloat(r3.wwww), asfloat(r4.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
                r3.w = fxo_tmp_ssa_s340.w;
                r1.z = (((r1.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).z;
                r4.x = (r1.zzzz >> ((28u).xxxx & 31u)).x;
                r4.x = (asint((r4.xxxx + (4u).xxxx))).x;
                r4.x = (r1.zzzz >> (r4.xxxx & 31u)).x;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r4.xxxx)))).z;
                r1.z = ((r1.zzzz * asuint((5.638329e-29f).xxxx))).z;
                r4.x = (r1.zzzz >> ((22u).xxxx & 31u)).x;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r4.xxxx)))).z;
                r1.z = (r1.zzzz >> ((9u).xxxx & 31u)).z;
                r1.z = (asint((r1.zzzz + (1065353216u).xxxx))).z;
                precise float4 fxo_tmp_precise_s341 = (asfloat(r1.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s342 = asuint((fxo_tmp_precise_s341));
                r1.z = fxo_tmp_ssa_s342.z;
                precise float4 fxo_tmp_precise_s343 = (asfloat(r1.zzzz) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s344 = asuint((fxo_tmp_precise_s343));
                r4.x = fxo_tmp_ssa_s344.x;
                precise float4 fxo_tmp_expr_s345 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s346 = ((-fxo_tmp_expr_s345.xxxx) + fxo_tmp_expr_s345.yyyy);
                uint4 fxo_tmp_ssa_s347 = asuint((fxo_tmp_precise_s346));
                r4.y = fxo_tmp_ssa_s347.y;
                precise float4 fxo_tmp_precise_s348 = mad(asfloat(r1.zzzz), asfloat(r4.yyyy), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s349 = asuint((fxo_tmp_precise_s348));
                r1.z = fxo_tmp_ssa_s349.z;
                precise float4 fxo_tmp_precise_s350 = (asfloat(r1.zzzz) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s351 = asuint((fxo_tmp_precise_s350));
                r1.z = fxo_tmp_ssa_s351.z;
                r1.z = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r4.xxxx) : asfloat(r1.zzzz))).z;
                precise float4 fxo_tmp_precise_s352 = mad(asfloat(r3.wwww), asfloat(r0.wwww), asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s353 = asuint((fxo_tmp_precise_s352));
                r0.w = fxo_tmp_ssa_s353.w;
                precise float4 fxo_tmp_precise_s354 = (asfloat(r0.wwww) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s355 = asuint((fxo_tmp_precise_s354));
                r0.w = fxo_tmp_ssa_s355.w;
                r4.x = asuint((sin(asfloat(r0.wwww)))).x;
            }
            else {
                r1.z = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).z;
                r3.w = asuint((asfloat(((asfloat(r1.zzzz) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
                precise float4 fxo_tmp_precise_s500 = (asfloat(r0.xyzx) * asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s501 = asuint((fxo_tmp_precise_s500));
                r0.xyz = fxo_tmp_ssa_s501.xyz;
                r0.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r0.xyzx))).xyz;
                r1.z = (r5.wwww >> ((28u).xxxx & 31u)).z;
                r1.z = (asint((r1.zzzz + (4u).xxxx))).z;
                r1.z = (r5.wwww >> (r1.zzzz & 31u)).z;
                r1.z = ((uint4)((asuint(r5.wwww) ^ asuint(r1.zzzz)))).z;
                r1.z = ((r1.zzzz * asuint((5.638329e-29f).xxxx))).z;
                r3.w = (r1.zzzz >> ((22u).xxxx & 31u)).w;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r3.wwww)))).z;
                r1.z = (((r1.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).z;
                r3.w = (r1.zzzz >> ((28u).xxxx & 31u)).w;
                r3.w = (asint((r3.wwww + (4u).xxxx))).w;
                r3.w = (r1.zzzz >> (r3.wwww & 31u)).w;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r3.wwww)))).z;
                r1.z = ((r1.zzzz * asuint((5.638329e-29f).xxxx))).z;
                r3.w = (r1.zzzz >> ((22u).xxxx & 31u)).w;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r3.wwww)))).z;
                r3.w = (r1.zzzz >> ((9u).xxxx & 31u)).w;
                r3.w = (asint((r3.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s502 = (asfloat(r3.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s503 = asuint((fxo_tmp_precise_s502));
                r3.w = fxo_tmp_ssa_s503.w;
                precise float4 fxo_tmp_expr_s504 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s505 = ((-fxo_tmp_expr_s504.xxxx) + fxo_tmp_expr_s504.yyyy);
                uint4 fxo_tmp_ssa_s506 = asuint((fxo_tmp_precise_s505));
                r4.x = fxo_tmp_ssa_s506.x;
                precise float4 fxo_tmp_precise_s507 = mad(asfloat(r3.wwww), asfloat(r4.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s508 = asuint((fxo_tmp_precise_s507));
                r3.w = fxo_tmp_ssa_s508.w;
                r1.z = (((r1.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).z;
                r4.x = (r1.zzzz >> ((28u).xxxx & 31u)).x;
                r4.x = (asint((r4.xxxx + (4u).xxxx))).x;
                r4.x = (r1.zzzz >> (r4.xxxx & 31u)).x;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r4.xxxx)))).z;
                r1.z = ((r1.zzzz * asuint((5.638329e-29f).xxxx))).z;
                r4.x = (r1.zzzz >> ((22u).xxxx & 31u)).x;
                r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r4.xxxx)))).z;
                r1.z = (r1.zzzz >> ((9u).xxxx & 31u)).z;
                r1.z = (asint((r1.zzzz + (1065353216u).xxxx))).z;
                precise float4 fxo_tmp_precise_s509 = (asfloat(r1.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s510 = asuint((fxo_tmp_precise_s509));
                r1.z = fxo_tmp_ssa_s510.z;
                precise float4 fxo_tmp_precise_s511 = (asfloat(r1.zzzz) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s512 = asuint((fxo_tmp_precise_s511));
                r4.x = fxo_tmp_ssa_s512.x;
                precise float4 fxo_tmp_expr_s513 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s514 = ((-fxo_tmp_expr_s513.xxxx) + fxo_tmp_expr_s513.yyyy);
                uint4 fxo_tmp_ssa_s515 = asuint((fxo_tmp_precise_s514));
                r4.y = fxo_tmp_ssa_s515.y;
                precise float4 fxo_tmp_precise_s516 = mad(asfloat(r1.zzzz), asfloat(r4.yyyy), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s517 = asuint((fxo_tmp_precise_s516));
                r1.z = fxo_tmp_ssa_s517.z;
                precise float4 fxo_tmp_precise_s518 = (asfloat(r1.zzzz) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s519 = asuint((fxo_tmp_precise_s518));
                r1.z = fxo_tmp_ssa_s519.z;
                r1.z = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r4.xxxx) : asfloat(r1.zzzz))).z;
                precise float4 fxo_tmp_precise_s520 = mad(asfloat(r3.wwww), asfloat(r0.wwww), asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s521 = asuint((fxo_tmp_precise_s520));
                r0.w = fxo_tmp_ssa_s521.w;
                precise float4 fxo_tmp_precise_s522 = (asfloat(r0.wwww) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s523 = asuint((fxo_tmp_precise_s522));
                r0.w = fxo_tmp_ssa_s523.w;
                r4.x = asuint((sin(asfloat(r0.wwww)))).x;
            }
            r5.x = asuint((cos(asfloat(r0.wwww)))).x;
            if (AnimationProgressModes == 0) {
                precise float4 fxo_precise_1969 = (asfloat(r0.xyzx) * asfloat(r1.xxxx));
                uint4 fxo_ssa_1969_0 = asuint((fxo_precise_1969));
                r0.xyz = fxo_ssa_1969_0.xyz;
                precise float4 fxo_tmp_precise_s222 = (asfloat(r4.zzxy) * asfloat(r0.yyzx));
                uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
                r5.yzw = fxo_tmp_ssa_s223.yzw;
                precise float4 fxo_tmp_precise_s224 = mad(asfloat(r0.xxyz), asfloat(r4.xxyz), (-asfloat(r5.yyzw)));
                uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
                r5.yzw = fxo_tmp_ssa_s225.yzw;
                precise float4 fxo_tmp_precise_s226 = mad(asfloat(r5.xxxx), asfloat(r4.yzxy), asfloat(r5.yzwy));
                uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
                r5.xyz = fxo_tmp_ssa_s227.xyz;
                precise float4 fxo_tmp_precise_s228 = (asfloat(r0.xyzx) * asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s229 = asuint((fxo_tmp_precise_s228));
                r6.xyz = fxo_tmp_ssa_s229.xyz;
                precise float4 fxo_tmp_precise_s230 = mad(asfloat(r0.zxyz), asfloat(r5.yzxy), (-asfloat(r6.xyzx)));
                uint4 fxo_tmp_ssa_s231 = asuint((fxo_tmp_precise_s230));
                r0.xyz = fxo_tmp_ssa_s231.xyz;
                precise float4 fxo_tmp_precise_s232 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r4.xyzx));
                uint4 fxo_tmp_ssa_s233 = asuint((fxo_tmp_precise_s232));
                r4.xyz = fxo_tmp_ssa_s233.xyz;
            }
            else if (AnimationProgressModes == 1) {
                precise float4 fxo_tmp_precise_s356 = (asfloat(r0.xyzx) * asfloat(r4.xxxx));
                uint4 fxo_tmp_ssa_s357 = asuint((fxo_tmp_precise_s356));
                r0.xyz = fxo_tmp_ssa_s357.xyz;
                precise float4 fxo_tmp_precise_s358 = (asfloat(r1.wwxy) * asfloat(r0.yyzx));
                uint4 fxo_tmp_ssa_s359 = asuint((fxo_tmp_precise_s358));
                r5.yzw = fxo_tmp_ssa_s359.yzw;
                precise float4 fxo_tmp_precise_s360 = mad(asfloat(r0.xxyz), asfloat(r1.xxyw), (-asfloat(r5.yyzw)));
                uint4 fxo_tmp_ssa_s361 = asuint((fxo_tmp_precise_s360));
                r5.yzw = fxo_tmp_ssa_s361.yzw;
                precise float4 fxo_tmp_precise_s362 = mad(asfloat(r5.xxxx), asfloat(r1.ywxy), asfloat(r5.yzwy));
                uint4 fxo_tmp_ssa_s363 = asuint((fxo_tmp_precise_s362));
                r5.xyz = fxo_tmp_ssa_s363.xyz;
                precise float4 fxo_tmp_precise_s364 = (asfloat(r0.xyzx) * asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s365 = asuint((fxo_tmp_precise_s364));
                r6.xyz = fxo_tmp_ssa_s365.xyz;
                precise float4 fxo_tmp_precise_s366 = mad(asfloat(r0.zxyz), asfloat(r5.yzxy), (-asfloat(r6.xyzx)));
                uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));
                r0.xyz = fxo_tmp_ssa_s367.xyz;
                precise float4 fxo_tmp_precise_s368 = mad(asfloat(r0.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), asfloat(r1.xyxw));
                uint4 fxo_tmp_ssa_s369 = asuint((fxo_tmp_precise_s368));
                r1.xyw = fxo_tmp_ssa_s369.xyw;
            }
            else {
                precise float4 fxo_tmp_precise_s524 = (asfloat(r0.xyzx) * asfloat(r4.xxxx));
                uint4 fxo_tmp_ssa_s525 = asuint((fxo_tmp_precise_s524));
                r0.xyz = fxo_tmp_ssa_s525.xyz;
                precise float4 fxo_tmp_precise_s526 = (asfloat(r1.wwxy) * asfloat(r0.yyzx));
                uint4 fxo_tmp_ssa_s527 = asuint((fxo_tmp_precise_s526));
                r5.yzw = fxo_tmp_ssa_s527.yzw;
                precise float4 fxo_tmp_precise_s528 = mad(asfloat(r0.xxyz), asfloat(r1.xxyw), (-asfloat(r5.yyzw)));
                uint4 fxo_tmp_ssa_s529 = asuint((fxo_tmp_precise_s528));
                r5.yzw = fxo_tmp_ssa_s529.yzw;
                precise float4 fxo_tmp_precise_s530 = mad(asfloat(r5.xxxx), asfloat(r1.ywxy), asfloat(r5.yzwy));
                uint4 fxo_tmp_ssa_s531 = asuint((fxo_tmp_precise_s530));
                r5.xyz = fxo_tmp_ssa_s531.xyz;
                precise float4 fxo_tmp_precise_s532 = (asfloat(r0.xyzx) * asfloat(r5.xyzx));
                uint4 fxo_tmp_ssa_s533 = asuint((fxo_tmp_precise_s532));
                r6.xyz = fxo_tmp_ssa_s533.xyz;
                precise float4 fxo_tmp_precise_s534 = mad(asfloat(r0.zxyz), asfloat(r5.yzxy), (-asfloat(r6.xyzx)));
                uint4 fxo_tmp_ssa_s535 = asuint((fxo_tmp_precise_s534));
                r0.xyz = fxo_tmp_ssa_s535.xyz;
                precise float4 fxo_tmp_precise_s536 = mad(asfloat(r0.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), asfloat(r1.xyxw));
                uint4 fxo_tmp_ssa_s537 = asuint((fxo_tmp_precise_s536));
                r1.xyw = fxo_tmp_ssa_s537.xyw;
            }
        }
        else {
            if (AnimationProgressModes == 0) {
                r4.z = asuint(((0.0f).xxxx)).z;
            }
            else {
                r1.w = asuint(((0.0f).xxxx)).w;
            }
        }
    }
    uint4 fxo_tmp_ssa_s88 = asuint((asuint(float4(asfloat((g_randomFrame) ? 0xffffffffu : 0u), asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_colorOverLifetime).yyyy) != 0u ? float4(g_mainAxis.x, g_mainAxis.y, g_mainAxis.z, g_mainAxis.w).xyzx : asfloat(r3.xyzx)));
    uint fxo_tmp_expr_s89 = fxo_tmp_ssa_s88.x;
    uint4 fxo_tmp_expr_s90 = uint4(fxo_tmp_expr_s89, fxo_tmp_expr_s89, fxo_tmp_expr_s89, fxo_tmp_expr_s89);
    float4 fxo_tmp_expr_s91 = abs(asfloat(fxo_tmp_expr_s90));
    bool4 fxo_tmp_expr_s92 = ((0.99f).xxxx < fxo_tmp_expr_s91);
    float4 fxo_tmp_expr_s93 = asfloat((fxo_tmp_expr_s92) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s94 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s93).w, asuint(fxo_tmp_expr_s93).w, asuint(fxo_tmp_expr_s93).w, asuint(fxo_tmp_expr_s93).w))) != 0u ? float4(0.0f, 1.0f, 0.0f, 0.0f) : float4(0.0f, 0.0f, 1.0f, 0.0f)));
    precise float4 fxo_tmp_precise_s95 = (asfloat(uint4(fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z)) * asfloat(uint4(fxo_tmp_ssa_s94.x, fxo_tmp_ssa_s94.y, fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.x)));
    uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
    precise float4 fxo_tmp_precise_s97 = mad(asfloat(uint4(fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y)), asfloat(uint4(fxo_tmp_ssa_s94.y, fxo_tmp_ssa_s94.z, fxo_tmp_ssa_s94.x, fxo_tmp_ssa_s94.y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s96).x, asuint(fxo_tmp_ssa_s96).y, asuint(fxo_tmp_ssa_s96).z, asuint(fxo_tmp_ssa_s96).x))));
    uint4 fxo_tmp_ssa_s98 = asuint((fxo_tmp_precise_s97));
    uint4 fxo_tmp_expr_s99 = asuint(fxo_tmp_ssa_s98);
    uint4 fxo_tmp_expr_s100 = uint4(fxo_tmp_expr_s99.x, fxo_tmp_expr_s99.y, fxo_tmp_expr_s99.z, fxo_tmp_expr_s99.x);
    float4 fxo_tmp_expr_s101 = asfloat(fxo_tmp_expr_s100);
    float4 fxo_tmp_expr_s102 = dot(fxo_tmp_expr_s101.xyz, fxo_tmp_expr_s101.xyz).xxxx;
    uint4 fxo_tmp_ssa_s103 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s102).w, asuint(fxo_tmp_expr_s102).w, asuint(fxo_tmp_expr_s102).w, asuint(fxo_tmp_expr_s102).w)))));
    precise float4 fxo_tmp_precise_s104 = (asfloat(uint4(fxo_tmp_ssa_s103.w, fxo_tmp_ssa_s103.w, fxo_tmp_ssa_s103.w, fxo_tmp_ssa_s103.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s98).x, asuint(fxo_tmp_ssa_s98).y, asuint(fxo_tmp_ssa_s98).z, asuint(fxo_tmp_ssa_s98).x)));
    uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
    precise float4 fxo_tmp_precise_s106 = (asfloat(uint4(fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s105).y, asuint(fxo_tmp_ssa_s105).z, asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).y)));
    uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
    precise float4 fxo_tmp_precise_s108 = mad(asfloat(uint4(fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s105).z, asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).y, asuint(fxo_tmp_ssa_s105).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s107).x, asuint(fxo_tmp_ssa_s107).y, asuint(fxo_tmp_ssa_s107).z, asuint(fxo_tmp_ssa_s107).x))));
    uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
    uint4 fxo_tmp_expr_s110 = asuint(fxo_tmp_ssa_s109);
    uint4 fxo_tmp_expr_s111 = uint4(fxo_tmp_expr_s110.x, fxo_tmp_expr_s110.y, fxo_tmp_expr_s110.z, fxo_tmp_expr_s110.x);
    float4 fxo_tmp_expr_s112 = asfloat(fxo_tmp_expr_s111);
    float4 fxo_tmp_expr_s113 = dot(fxo_tmp_expr_s112.xyz, fxo_tmp_expr_s112.xyz).xxxx;
    uint4 fxo_tmp_ssa_s114 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s113).w, asuint(fxo_tmp_expr_s113).w, asuint(fxo_tmp_expr_s113).w, asuint(fxo_tmp_expr_s113).w)))));
    precise float4 fxo_tmp_precise_s115 = (asfloat(uint4(fxo_tmp_ssa_s114.w, fxo_tmp_ssa_s114.w, fxo_tmp_ssa_s114.w, fxo_tmp_ssa_s114.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s109).x, asuint(fxo_tmp_ssa_s109).y, asuint(fxo_tmp_ssa_s109).z, asuint(fxo_tmp_ssa_s109).x)));
    uint4 fxo_tmp_ssa_s116 = asuint((fxo_tmp_precise_s115));
    if (AnimationProgressModes == 0) {
        precise float4 fxo_tmp_precise_s117 = (asfloat(r4.yyyy) * asfloat(uint4(asuint(fxo_tmp_ssa_s116).x, asuint(fxo_tmp_ssa_s116).y, asuint(fxo_tmp_ssa_s116).z, asuint(fxo_tmp_ssa_s116).x)));
        uint4 fxo_tmp_ssa_s118 = asuint((fxo_tmp_precise_s117));
        precise float4 fxo_tmp_precise_s119 = mad(asfloat(r4.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).y, asuint(fxo_tmp_ssa_s105).z, asuint(fxo_tmp_ssa_s105).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s118).x, asuint(fxo_tmp_ssa_s118).y, asuint(fxo_tmp_ssa_s118).z, asuint(fxo_tmp_ssa_s118).x)));
        uint4 fxo_tmp_ssa_s120 = asuint((fxo_tmp_precise_s119));
        precise float4 fxo_tmp_precise_s121 = mad(asfloat(r4.zzzz), asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s120).x, asuint(fxo_tmp_ssa_s120).y, asuint(fxo_tmp_ssa_s120).z, asuint(fxo_tmp_ssa_s120).x)));
        uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
        precise float4 fxo_tmp_precise_s123 = (asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x)) + asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
        precise float4 fxo_tmp_precise_s125 = (asfloat(uint4(asuint(fxo_tmp_ssa_s124).y, asuint(fxo_tmp_ssa_s124).y, asuint(fxo_tmp_ssa_s124).y, asuint(fxo_tmp_ssa_s124).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_tmp_precise_s126 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s124).x, asuint(fxo_tmp_ssa_s124).x, asuint(fxo_tmp_ssa_s124).x, asuint(fxo_tmp_ssa_s124).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s125);
        precise float4 fxo_tmp_precise_s127 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s124).z, asuint(fxo_tmp_ssa_s124).z, asuint(fxo_tmp_ssa_s124).z, asuint(fxo_tmp_ssa_s124).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s126);
        precise float4 fxo_tmp_precise_s128 = (fxo_tmp_precise_s127 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_tmp_precise_s128).xyzw;
        precise float4 fxo_tmp_precise_s129 = (asfloat(r1.wwww) * asfloat(r1.zzzz));
        uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
        uint4 fxo_tmp_ssa_s131 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(r3.w, r3.w, r3.w, r3.w)).x), f32tof16(asfloat(uint4(r3.w, r3.w, r3.w, r3.w)).y), f32tof16(asfloat(uint4(r3.w, r3.w, r3.w, r3.w)).z), f32tof16(asfloat(uint4(r3.w, r3.w, r3.w, r3.w)).w)))));
        uint4 fxo_tmp_ssa_s132 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x)).x), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x)).y), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x)).z), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x, asuint(fxo_tmp_ssa_s130).x)).w)))));
        o2.x = asfloat((((uint4(fxo_tmp_ssa_s132.x, fxo_tmp_ssa_s132.x, fxo_tmp_ssa_s132.x, fxo_tmp_ssa_s132.x) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s131.y, fxo_tmp_ssa_s131.y, fxo_tmp_ssa_s131.y, fxo_tmp_ssa_s131.y)))).x;
        r0.x = fxo_tmp_ssa_s132.x;
        r0.y = fxo_tmp_ssa_s131.y;
        r0.zw = asuint(fxo_tmp_precise_s127).zw;
        r2.xyzw = asuint(fxo_tmp_precise_s126).xyzw;
        r3.xyz = asuint(fxo_tmp_ssa_s120).xyz;
        r5.xyz = asuint(fxo_tmp_ssa_s118).xyz;
    }
    else {
        precise float4 fxo_tmp_precise_s256 = (asfloat(r1.yyyy) * asfloat(uint4(asuint(fxo_tmp_ssa_s116).x, asuint(fxo_tmp_ssa_s116).y, asuint(fxo_tmp_ssa_s116).z, asuint(fxo_tmp_ssa_s116).x)));
        uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
        precise float4 fxo_tmp_precise_s258 = mad(asfloat(r1.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).y, asuint(fxo_tmp_ssa_s105).z, asuint(fxo_tmp_ssa_s105).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s257).x, asuint(fxo_tmp_ssa_s257).y, asuint(fxo_tmp_ssa_s257).z, asuint(fxo_tmp_ssa_s257).x)));
        uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
        precise float4 fxo_tmp_precise_s260 = mad(asfloat(uint4(r1.w, r1.w, r1.w, r1.w)), asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s259).x, asuint(fxo_tmp_ssa_s259).y, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).x)));
        uint4 fxo_tmp_ssa_s261 = asuint((fxo_tmp_precise_s260));
        precise float4 fxo_tmp_precise_s262 = (asfloat(uint4(asuint(fxo_tmp_ssa_s261).x, asuint(fxo_tmp_ssa_s261).y, asuint(fxo_tmp_ssa_s261).z, asuint(fxo_tmp_ssa_s261).x)) + asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
        precise float4 fxo_tmp_precise_s264 = (asfloat(uint4(asuint(fxo_tmp_ssa_s263).y, asuint(fxo_tmp_ssa_s263).y, asuint(fxo_tmp_ssa_s263).y, asuint(fxo_tmp_ssa_s263).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_tmp_precise_s265 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s263).x, asuint(fxo_tmp_ssa_s263).x, asuint(fxo_tmp_ssa_s263).x, asuint(fxo_tmp_ssa_s263).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s264);
        precise float4 fxo_tmp_precise_s266 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).z, asuint(fxo_tmp_ssa_s263).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s265);
        precise float4 fxo_tmp_precise_s267 = (fxo_tmp_precise_s266 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_tmp_precise_s267).xyzw;
        precise float4 fxo_tmp_precise_s268 = (asfloat(r4.wwww) * asfloat(r4.zzzz));
        uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
        uint4 fxo_tmp_ssa_s270 = asuint((asfloat(uint4(f32tof16(asfloat(r2.wwww).x), f32tof16(asfloat(r2.wwww).y), f32tof16(asfloat(r2.wwww).z), f32tof16(asfloat(r2.wwww).w)))));
        uint4 fxo_tmp_ssa_s271 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x)).x), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x)).y), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x)).z), f32tof16(asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).x)).w)))));
        o2.x = asfloat((((uint4(fxo_tmp_ssa_s271.x, fxo_tmp_ssa_s271.x, fxo_tmp_ssa_s271.x, fxo_tmp_ssa_s271.x) * (65536u).xxxx) + uint4(fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.y, fxo_tmp_ssa_s270.y)))).x;
        r0.x = fxo_tmp_ssa_s271.x;
        r0.y = fxo_tmp_ssa_s270.y;
        r0.zw = asuint(fxo_tmp_precise_s266).zw;
        r1.xyzw = asuint(fxo_tmp_precise_s265).xyzw;
        r3.xyz = asuint(fxo_tmp_ssa_s105).xyz;
        r5.xyz = asuint(fxo_tmp_ssa_s257).xyz;
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = asuint(o2.x);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    output.sv_target0 = tex2D(ColorSampler, input.texcoord0.xy);
    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float value = f16tof32(input.texcoord1 & 65535u);
    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.zw);
    output.sv_target0 = lerp(tex2D(ColorSampler, input.texcoord0.xy), diffuseMapSample, value) * g_tintColor
        * f16tof32(input.texcoord1 >> 16u);
    return output;
}

technique PARTICLE_SEMITRANSPARENT < int fieldsMask = 71; int externalAttributes = 4; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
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
        PixelShader = compile ps_5 fxo_entry1();
    }
}

technique PARTICLE_WATER_FOAM < int fieldsMask = 71; int externalAttributes = 4; int dispatchOrderAttribute = 27; >
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask0 = ALL;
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

