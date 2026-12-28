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
    uint particlesStaticSample2 = g_particlesStatic.Load(value + g_fieldOffsets[1].z);
    float value2 = g_physicalBaseEffect ? g_physicsAccumulatedDeltaTime : 0.0;
    float2 product = value2 * 0.5 * asfloat(particlesStaticSample.xz);
    float sum = product.x + asfloat(g_particlesStatic.Load(value1.x));
    float sum1 = product.y + asfloat(g_particlesStatic.Load(value1.x + 8u));
    float2 sum2 = g_spaceBounds.zw - g_spaceBounds.xy;
    float factor = saturate((sum - g_spaceBounds.x) / sum2.x);
    float factor1 = saturate((sum1 - g_spaceBounds.y) / sum2.y);
    float value3 = float(particlesStaticSample1 >> 20u);
    float product1 = value3 * 0.024420027;
    float value4 = max(float(particlesStaticSample1 & 0xfffffu) * 0.000095367526 - value2, 0.0);
    float sum4 = 1.0 - saturate(rcp(product1) * value4);
    float particlesStaticX;

    if (g_useSizeOverlifetime)
    {
        particlesStaticX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum4 * 0.984375 + 0.0078125, 0.5, g_sizeOverLifetime), 0.0).x * asfloat(particlesStaticSample2);
    }
    else
    {
        particlesStaticX = asfloat(particlesStaticSample2);
    }

    float2 particleGradientsYw;

    if (g_useGradient)
    {
        particleGradientsYw = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(sum4, 0.5, g_colorOverLifetime), 0.0).yw;
    }
    else
    {
        particleGradientsYw = 1.0;
    }

    uint value6 = (asuint(product1) + 1u) * 0x19660du + 0x3c6ef35fu;
    uint2 value5 = asuint(product1) * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
    uint value7 = value6 * 0x19660du + value5.x;
    uint value8 = value7 * 0x19660du + value6;
    uint value9 = value8 >> 16u ^ value8;
    uint value10 = value9 * 0x19660du + (value7 >> 16u ^ value7);
    uint value11 = value10 * 0x19660du + value9;
    uint value12 = value11 >> 16u;
    uint value13 = value10 >> 16u;
    float2 tableValue = fxo_table0_0[input.sv_vertexid0 % 6u];
    float product2 = (g_uvFlip.y >= asfloat(((value11 ^ value12) >> 9u) + 0x3f800000u) - 1.0 ? -1.0 : 1.0)
        * tableValue.x;
    float product3 = (g_uvFlip.x >= asfloat(((value10 ^ value13) >> 9u) + 0x3f800000u) - 1.0 ? -1.0 : 1.0)
        * tableValue.y;
    uint value14 = (value5.y ^ value5.y >> (value5.y >> 28u) + 4u) * 0x108ef2d9u;
    uint value15 = (value14 ^ value14 >> 22u) * 0x2c9277b5u + 0xac564b05u;
    uint value16 = (value15 ^ value15 >> (value15 >> 28u) + 4u) * 0x108ef2d9u;
    uint value17 = value16 ^ value16 >> 22u;
    bool condition = asfloat((value17 >> 9u) + 0x3f800000u) - 1.0 < g_uvFlip.z;
    float sum5 = (condition ? product2 : product3) * 0.5 + 0.5;
    float sum6 = 0.5 - (condition ? product3 : product2) * 0.5;
    float2 product7 = particlesStaticX * tableValue * 0.5;
    float3 value57 = g_lookAtAxis ? g_mainAxis.xyz : asfloat(particlesStaticSample);
    float3 value58 = 0.99 < abs(value57.x) ? float3(0.0, 1.0, 0.0) : float3(0.0, 0.0, 1.0);
    float3 direction = normalize(value57.yzx * value58.yzx - value57.zxy * value58);
    float sum3;

    if (AnimationProgressModes == 0)
    {
        sum3 = value3 * 0.024420027 - value4;
    }

    float value31, value32, value33;

    if (g_flipbook)
    {
        uint value18 = value17 * 0x2c9277b5u + 0xac564b05u;
        uint value19 = (value18 ^ value18 >> (value18 >> 28u) + 4u) * 0x108ef2d9u;
        uint value20 = value19 ^ value19 >> 22u;
        float product4 = g_flipbookParams0.y * g_flipbookParams0.x;
        uint value23 = value20 * 0x2c9277b5u + 0xac564b05u;
        uint value24 = (value23 ^ value23 >> (value23 >> 28u) + 4u) * 0x108ef2d9u;
        uint value25 = value24 >> 22u;
        float2 ratio2 = rcp(g_flipbookParams0.xy);

        if (AnimationProgressModes != 2)
        {
            uint value21 = value20 >> 9u;
            float ratio = product4 / max(g_flipbookParams0.w < 0.001 ? g_flipbookParams0.z
                : lerp(g_flipbookParams0.z, g_flipbookParams0.w, asfloat(value21 + 0x3f800000u) - 1.0), 0.001);

            if (AnimationProgressModes == 1)
            {
                float ratio1 = g_time.x * g_particleSpeedFactor / ratio;
                float value22 = frac(abs(ratio1));

                sum3 = ratio * (ratio1 >= -ratio1 ? value22 : -value22);
            }

            sum4 = sum3 / ratio;
        }

        float sum7 = lerp(g_ranfomFramerange.x, g_ranfomFramerange.y,
            asfloat(((value24 ^ value25) >> 9u) + 0x3f800000u) - 1.0) * (g_randomFrame ? 1.0 : 0.0) + sum4;
        float particleCurvesX = sum7 >= 1.0 && !g_flipbookLoop ? 0.9999 : frac(sum7);

        if (g_useAnimationLifetime)
        {
            particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_animationOverLifetime), 0.0).x;
        }

        float product5 = product4 * particleCurvesX;
        float product6 = particleCurvesX * product4;
        float value26;

        if (AnimationProgressModes == 0)
        {
            value26 = frac(product5);
        }
        else
        {
            value26 = frac(product6);
        }

        float value27;

        if (AnimationProgressModes == 0)
        {
            value27 = product6 - value26;
        }
        else
        {
            value27 = product5 - value26;
        }

        float ratio3 = value27 / g_flipbookParams0.x;
        float value28 = frac(abs(ratio3));
        bool condition1 = g_flipbookLoop || value27 < g_flipbookParams0.x * g_flipbookParams0.y - 1.0;
        float sum8 = value27 + (condition1 ? 1.0 : 0.0);
        float value29 = g_flipbookLoop && sum8 >= product4 ? 0.0 : sum8;
        float ratio4 = value29 / g_flipbookParams0.x;
        float value30 = frac(abs(ratio4));

        value31 = condition1 ? value26 : 1.0;
        value32 = ratio2.x * (sum5 + (ratio4 >= -ratio4 ? value30 : -value30) * g_flipbookParams0.x);
        sum5 = ratio2.x * (sum5 + (ratio3 >= -ratio3 ? value28 : -value28) * g_flipbookParams0.x);
        value33 = ratio2.y * (sum6 + floor(ratio2.x * value29));
        sum6 = ratio2.y * (sum6 + floor(ratio2.x * value27));
    }
    else
    {
        value31 = asfloat(condition ? -1 : 0);
        value32 = sum5;
        value33 = sum6;
    }

    float value56;

    if (g_fieldOffsets[0].w != 0u)
    {
        uint2 particlesStaticSample3 = g_particlesStatic.Load2(value + g_fieldOffsets[0].w);
        float product8 = asfloat(particlesStaticSample3.y) * 3.1415927;
        float value34 = sin(product8);
        float value35 = cos(product8);
        float product9 = value34 * (f16tof32(((particlesStaticSample3.x & 1023u) << 5) | 0u) * 2.0 - 1.0);
        float2 product10 = value34 * (f16tof32(particlesStaticSample3.x >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0);
        float sum10 = value35 * 0.0 + (product10.x * product7.x - product7.y * product10.y);
        float2 product11 = value35 * product7;
        float sum9 = product11.x + (product9 * product7.y - 0.0 * product10.x);
        float sum11 = product11.y + (product10.y * 0.0 - product7.x * product9);

        value56 = (product10.x * sum9 - product10.y * sum11) * 2.0 + 0.0;
        product7 = float2((product9 * sum11 - product10.x * sum10) * 2.0 + product7.x,
            (product10.y * sum10 - product9 * sum9) * 2.0 + product7.y);
    }
    else if (g_rotate)
    {
        if (AnimationProgressModes != 0)
        {
            sum3 = value3 * 0.024420027 - value4;
        }

        uint2 value37 = (lastAliveList + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
        uint2 value36 = lastAliveList * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
        uint value38 = value37.x * value37.y + value36.x;
        uint value39 = value37.y * value38 + value37.x;
        uint value40 = value38 * value39 + value37.y;
        uint value41 = value39 ^ value39 >> 16u;
        uint value42 = value40 ^ value40 >> 16u;
        uint value43 = value41 * value42 + (value38 ^ value38 >> 16u);
        uint value44 = value42 * value43 + value41;
        uint value45 = value43 * value44 + value42 >> 9u;
        uint value46 = value43 >> 9u;
        uint value47 = value44 >> 9u;
        float3 value48 = g_randomAxis
            ? float3(asfloat(value46 + 0x3f800000u) - 1.0, asfloat(value47 + 0x3f800000u) - 1.0,
            asfloat(value45 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
        uint value49 = (value36.y ^ value36.y >> (value36.y >> 28u) + 4u) * 0x108ef2d9u;
        uint value50 = (value49 ^ value49 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value51 = (value50 ^ value50 >> (value50 >> 28u) + 4u) * 0x108ef2d9u;
        uint value52 = value51 ^ value51 >> 22u;
        float sum12 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.0;
        uint value53 = value52 * 0x2c9277b5u + 0xac564b05u;
        uint value54 = (value53 ^ value53 >> (value53 >> 28u) + 4u) * 0x108ef2d9u;
        float sum13 = asfloat(((value54 ^ value54 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
        float product12 = (lerp(g_rotationParams2.x, g_rotationParams2.y, sum12) * sum3
            + (g_randomAngle ? sum13 * 6.2831855 : lerp(g_rotationParams1.x, g_rotationParams1.y, sum13)
            * 0.017453292)) * 0.5;
        float value55 = cos(product12);
        float3 product13 = (dot(value48.zxy, value48.zxy) == 0.0 ? 0.0 : normalize(value48.zxy)) * sin(product12);
        float2 product14 = product7 * product13.xz;
        float2 product15 = product13.xy * product7.yx;
        float sum15 = value55 * 0.0 + (product15.y - product14.y);
        float2 product16 = value55 * product7;
        float sum14 = product16.x + (product15.x - 0.0 * product13.y);
        float sum16 = product16.y + (product13.z * 0.0 - product14.x);

        value56 = (product13.y * sum14 - product13.z * sum16) * 2.0 + 0.0;
        product7 = float2((product13.x * sum16 - product13.y * sum15) * 2.0 + product7.x,
            (product13.z * sum15 - product13.x * sum14) * 2.0 + product7.y);
    }
    else
    {
        value56 = 0.0;
    }

    float3 sum17 = value56 * value57
        + (product7.y * direction + product7.x * normalize(value57.yzx * direction.zxy - value57.zxy * direction.yzx));

    output.sv_position0 = mul(float4(float3(sum17.x + sum, sum17.y
        + tex2Dlod(g_waterDepthMapSampler, float4(float2(factor, 1.0 - factor1), 0.0, 0.0)).x, sum17.z + sum1), 1.0),
        g_jitteredViewProjMat);
    output.texcoord0 = float4(sum5, sum6, value32, value33);
    output.texcoord1 = f32tof16(particleGradientsYw.y * particleGradientsYw.x) * 0x10000u + f32tof16(value31);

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

