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

static const float2 fxo_table0_0[6] = {
    float2(1.0, -1.0), float2(1.0, 1.0), float2(-1.0, -1.0), float2(-1.0, -1.0), float2(1.0, 1.0),
    float2(-1.0, 1.0)
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int AnimationProgressModes)
{
    VS_OUTPUT output;
    uint lastAliveList = g_lastAliveList[input.sv_vertexid0 / 6u];
    uint value = lastAliveList * g_particleStride;
    uint3 value1 = value + g_fieldOffsets[0].xyz;
    uint3 particlesStaticSample = g_particlesStatic.Load3(value1.z);
    uint particlesStaticSample1 = g_particlesStatic.Load(value1.y);
    float value2 = g_physicalBaseEffect ? g_physicsAccumulatedDeltaTime : 0.0;
    float3 sum = value2 * 0.5 * asfloat(particlesStaticSample) + asfloat(g_particlesStatic.Load3(value1.x));
    float value3 = float(particlesStaticSample1 >> 20u);
    float product = value3 * 0.024420027;
    float value4 = max(float(particlesStaticSample1 & 0xfffffu) * 0.000095367526 - value2, 0.0);
    float sum1 = value3 * 0.024420027 - value4;
    float sum2 = 1.0 - saturate(rcp(product) * value4);
    float particleCurvesX;

    if (g_useInfluenceOverlifetime)
    {
        particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum2 * 0.984375 + 0.0078125, 0.5, g_influenceOverLifetime), 0.0).x;
    }
    else
    {
        particleCurvesX = 1.0;
    }

    uint value6 = (asuint(product) + 1u) * 0x19660du + 0x3c6ef35fu;
    uint2 value5 = asuint(product) * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
    uint value7 = value6 * 0x19660du + value5.x;
    uint value8 = value7 * 0x19660du + value6;
    uint value9 = value8 >> 16u ^ value8;
    uint value10 = value9 * 0x19660du + (value7 >> 16u ^ value7);
    uint value11 = value10 * 0x19660du + value9;
    uint value12 = value11 >> 16u;
    uint value13 = value10 >> 16u;
    float2 tableValue = fxo_table0_0[input.sv_vertexid0 % 6u];
    float product1 = (g_uvFlip.y >= asfloat(((value11 ^ value12) >> 9u) + 0x3f800000u) - 1.0 ? -1.0 : 1.0)
        * tableValue.x;
    float product2 = (g_uvFlip.x >= asfloat(((value10 ^ value13) >> 9u) + 0x3f800000u) - 1.0 ? -1.0 : 1.0)
        * tableValue.y;
    uint value14 = (value5.y ^ value5.y >> (value5.y >> 28u) + 4u) * 0x108ef2d9u;
    uint value15 = value14 ^ value14 >> 22u;
    uint value16 = value15 * 0x2c9277b5u + 0xac564b05u;
    uint value17 = (value16 ^ value16 >> (value16 >> 28u) + 4u) * 0x108ef2d9u;
    uint value18 = value17 ^ value17 >> 22u;
    bool condition = asfloat((value18 >> 9u) + 0x3f800000u) - 1.0 < g_uvFlip.z;
    float sum3 = (condition ? product1 : product2) * 0.5 + 0.5;
    float sum4 = 0.5 - (condition ? product2 : product1) * 0.5;
    float value34, value35;

    if (g_flipbook)
    {
        uint value19 = value18 * 0x2c9277b5u + 0xac564b05u;
        uint value20 = (value19 ^ value19 >> (value19 >> 28u) + 4u) * 0x108ef2d9u;
        uint value21 = value20 ^ value20 >> 22u;
        float product3 = g_flipbookParams0.y * g_flipbookParams0.x;
        uint value26 = value21 * 0x2c9277b5u + 0xac564b05u;
        uint value27 = (value26 ^ value26 >> (value26 >> 28u) + 4u) * 0x108ef2d9u;
        uint value28 = value27 >> 22u;
        float2 ratio2 = rcp(g_flipbookParams0.xy);
        float value25;

        if (AnimationProgressModes != 2)
        {
            uint value22 = value21 >> 9u;
            float ratio = product3 / max(g_flipbookParams0.w < 0.001 ? g_flipbookParams0.z
                : lerp(g_flipbookParams0.z, g_flipbookParams0.w, asfloat(value22 + 0x3f800000u) - 1.0), 0.001);
            float ratio1, value23, value24;

            if (AnimationProgressModes == 1)
            {
                ratio1 = g_time.x * g_particleSpeedFactor / ratio;
                value23 = frac(abs(ratio1));
            }
            else
            {
                value24 = sum1;
            }

            if (AnimationProgressModes == 1)
            {
                value24 = ratio * (ratio1 >= -ratio1 ? value23 : -value23);
            }

            value25 = value24 / ratio;
        }
        else
        {
            value25 = sum2;
        }

        float sum5 = lerp(g_ranfomFramerange.x, g_ranfomFramerange.y,
            asfloat(((value27 ^ value28) >> 9u) + 0x3f800000u) - 1.0) * (g_randomFrame ? 1.0 : 0.0) + value25;
        float particleCurvesX1 = sum5 >= 1.0 && !g_flipbookLoop ? 0.9999 : frac(sum5);

        if (g_useAnimationLifetime)
        {
            particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_animationOverLifetime), 0.0).x;
        }

        float product4 = product3 * particleCurvesX1;
        float product5 = particleCurvesX1 * product3;
        float value29;

        if (AnimationProgressModes == 0)
        {
            value29 = frac(product4);
        }
        else
        {
            value29 = frac(product5);
        }

        float value30;

        if (AnimationProgressModes == 0)
        {
            value30 = product5 - value29;
        }
        else
        {
            value30 = product4 - value29;
        }

        float ratio3 = value30 / g_flipbookParams0.x;
        float value31 = frac(abs(ratio3));
        bool condition1 = value30 < g_flipbookParams0.x * g_flipbookParams0.y - 1.0 || g_flipbookLoop;
        float sum6 = value30 + (condition1 ? 1.0 : 0.0);
        float value32 = sum6 >= product3 && g_flipbookLoop ? 0.0 : sum6;
        float ratio4 = value32 / g_flipbookParams0.x;
        float value33 = frac(abs(ratio4));

        product1 = condition1 ? value29 : 1.0;
        value34 = ratio2.x * (sum3 + (ratio4 >= -ratio4 ? value33 : -value33) * g_flipbookParams0.x);
        sum3 = ratio2.x * (sum3 + (ratio3 >= -ratio3 ? value31 : -value31) * g_flipbookParams0.x);
        value35 = ratio2.y * (sum4 + floor(ratio2.x * value32));
        sum4 = ratio2.y * (sum4 + floor(ratio2.x * value30));
    }
    else
    {
        value34 = sum3;
        value35 = sum4;
    }

    float2 product6 = tableValue * asfloat(g_particlesStatic.Load(value + g_fieldOffsets[1].z)) * 0.5;

    if (g_useSizeOverlifetime)
    {
        product6 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum2 * 0.984375 + 0.0078125, 0.5, g_sizeOverLifetime), 0.0).x;
    }

    float2 sum7 = g_pivotOffset * 2.0 * abs(product6.yx) + product6.yx;
    float value58;

    if (g_fieldOffsets[0].w != 0u)
    {
        uint2 particlesStaticSample2 = g_particlesStatic.Load2(value + g_fieldOffsets[0].w);
        float product7 = asfloat(particlesStaticSample2.y) * 3.1415927;
        float value36 = sin(product7);
        float value37 = cos(product7);
        float product8 = value36 * (f16tof32(((particlesStaticSample2.x & 1023u) << 5) | 0u) * 2.0 - 1.0);
        float2 product9 = value36 * (f16tof32(particlesStaticSample2.x >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0);
        float sum9 = value37 * 0.0 + (product9.x * sum7.y - sum7.x * product9.y);
        float2 product10 = value37 * sum7;
        float sum8 = product10.y + (product8 * sum7.x - 0.0 * product9.x);
        float sum10 = product10.x + (product9.y * 0.0 - sum7.y * product8);

        value58 = (product9.x * sum8 - product9.y * sum10) * 2.0 + 0.0;
        sum7 = float2((product9.y * sum9 - product8 * sum8) * 2.0 + sum7.x, (product8 * sum10 - product9.x * sum9)
            * 2.0 + sum7.y);
    }
    else if (g_rotate)
    {
        uint2 value39 = (lastAliveList + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
        uint2 value38 = lastAliveList * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
        uint value40 = value39.x * value39.y + value38.x;
        uint value41 = value39.y * value40 + value39.x;
        uint value42 = value40 * value41 + value39.y;
        uint value43 = value41 ^ value41 >> 16u;
        uint value44 = value42 ^ value42 >> 16u;
        uint value45 = value43 * value44 + (value40 ^ value40 >> 16u);
        uint value46 = value44 * value45 + value43;
        uint value47 = value45 * value46 + value44 >> 9u;
        uint value48 = value45 >> 9u;
        uint value49 = value46 >> 9u;
        float3 value50 = g_randomAxis
            ? float3(asfloat(value48 + 0x3f800000u) - 1.0, asfloat(value49 + 0x3f800000u) - 1.0,
            asfloat(value47 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
        uint value51 = (value38.y ^ value38.y >> (value38.y >> 28u) + 4u) * 0x108ef2d9u;
        uint value52 = (value51 ^ value51 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value53 = (value52 ^ value52 >> (value52 >> 28u) + 4u) * 0x108ef2d9u;
        uint value54 = value53 ^ value53 >> 22u;
        float sum11 = asfloat((value54 >> 9u) + 0x3f800000u) - 1.0;
        uint value55 = value54 * 0x2c9277b5u + 0xac564b05u;
        uint value56 = (value55 ^ value55 >> (value55 >> 28u) + 4u) * 0x108ef2d9u;
        float sum12 = asfloat(((value56 ^ value56 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
        float product11 = (lerp(g_rotationParams2.x, g_rotationParams2.y, sum11) * sum1
            + (g_randomAngle ? sum12 * 6.2831855 : lerp(g_rotationParams1.x, g_rotationParams1.y, sum12)
            * 0.017453292)) * 0.5;
        float value57 = cos(product11);
        float3 product12 = (dot(value50.zxy, value50.zxy) == 0.0 ? 0.0 : normalize(value50.zxy)) * sin(product11);
        float2 product13 = sum7 * product12.zx;
        float2 product14 = product12.xy * sum7;
        float sum14 = value57 * 0.0 + (product14.y - product13.x);
        float2 product15 = value57 * sum7;
        float sum13 = product15.y + (product14.x - 0.0 * product12.y);
        float sum15 = product15.x + (product12.z * 0.0 - product13.y);

        value58 = (product12.y * sum13 - product12.z * sum15) * 2.0 + 0.0;
        sum7 = float2((product12.z * sum14 - product12.x * sum13) * 2.0 + sum7.x,
            (product12.x * sum15 - product12.y * sum14) * 2.0 + sum7.y);
    }
    else
    {
        value58 = 0.0;
    }

    float3 value59 = dot(asfloat(particlesStaticSample), asfloat(particlesStaticSample)) == 0.0 ? 0.0
        : normalize(asfloat(particlesStaticSample));
    float3 direction = normalize(sum.yzx - g_cameraPos.yzx);
    float3 direction1 = normalize(value59.yzx * direction.yzx - value59.zxy * direction);
    float3 direction2 = normalize(value59.yzx * direction1.zxy - value59.zxy * direction1.yzx);
    float3 sum16 = sum7.x * direction1 + value59 * sum7.y;
    float3 transformed = mul(float4(sum, 1.0), g_viewMat).xyz;
    float4 value60 = g_alignWithDirection ? mul(float4(value58 * direction2 + sum16 + sum, 1.0), g_viewProjMat)
        : mul(float4(float3(sum7 + transformed.xy, value58 + transformed.z), 1.0), g_projMat);
    float factor = saturate(length(sum - g_lodCameraPos.xyz) * g_lodCameraPos.w
        / g_visTunnelParticlesParams.workingDistance);
    uint value61 = (value15 << 16) | (f32tof16(product1) & 65535u);
    uint value62 = f32tof16(sum2);

    output.sv_position0 = value60;
    output.texcoord0 = float4(sum3, sum4, value34, value35);
    output.texcoord1 = value60.w;
    output.texcoord2 = uint3(value61, f32tof16(particleCurvesX) * 0x10000u + value62, f32tof16(sum1) * 0x10000u
        + f32tof16(factor));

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

