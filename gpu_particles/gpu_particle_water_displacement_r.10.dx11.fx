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
    float4 g_heightParams < bool exposed = true; string groupName = "Material"; string xyName = "Height scale (from / to)"; string zwName = "Height alpha (from / to)"; > = float4(0.1, 1.0, 0.0, 1.0);
    float4 g_mainAxis < bool exposed = true; string groupName = "Form"; string name = "Main axis"; > = float4(0.0, 1.0, 0.0, 0.0);
    float2 g_foamParams < bool exposed = true; string groupName = "Material"; string xyName = "Foam alpha (from / to)"; > = float2(0.1, 1.0);
    bool g_lookAtAxis < bool exposed = true; string groupName = "Form"; string name = "Look at axis"; string control = "CheckBox"; >;
    bool g_useSizeOverlifetime < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for size"; string control = "CheckBox"; >;
    bool g_useHeightlifetime < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for height"; string control = "CheckBox"; >;
    float g_sizeOverLifetime < string groupName = "Curves & gradients"; string name = "Size over lifetime"; bool curveSlice = true; string curveSwitch = "g_useSizeOverlifetime"; >;
    float g_heightOverLifetime < string groupName = "Curves & gradients"; string name = "Height over lifetime"; bool curveSlice = true; string curveSwitch = "g_useHeightlifetime"; >;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool g_useTAA;
bool g_visualizeSplits;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float4 g_heightMapDRRParams;
float4 flowMap0DRRParams;
float4 flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
float4x4 worldToPlane;
float4x4 world;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
float4 g_flowMapParameters;
float4 g_scaleParameters2;
float4 g_flowMapParameters2;
float4 g_scaleParameters;
float4x4 g_positionToTexture;
float4 g_scrollParameters;
float4 g_fogColorAndInvDepth;
float4 g_textureRotation;
float g_rampDepth;
float g_softDepth;
float4 g_outlandCorners;
float animationInterpolator;
float animationInterpolator2;
float4 bbCopy2DRRParams;
float4 reflectionMapDRRParams;
float4 g_underWaterDRRParams;
float4 reflectionTextureDRRParams;
float4 waterDepthDRRParams;
float4 g_foamParticlesDRRParams;
float4 g_underWaterParticlesDRRParams;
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
selection bool g_wireFrame = false : [true, false];
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];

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
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D smallWavesTexture;
Texture2D g_heightMap;
Texture2D flowMap0;
Texture2D flowMap1;
Texture2D g_deformationParticles;
Texture2D bbCopy2;
Texture2D reflectionMap;
Texture2D g_underWater;
Texture2D reflectionTexture;
Texture2D coastFoamMap;
Texture2D noiseMap;
Texture2D normalMap1;
Texture2D normalMap2;
Texture2D normalMap21;
Texture2D normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D waterDepth;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;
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

sampler foamTiledSampler = sampler_state
{
    Texture = g_foamTiled;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord2 : TEXCOORD2;
    float4 color0 : COLOR0;
    float3 texcoord1 : TEXCOORD1;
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
    float2(-1.0, 1.0), float2(1.0, 1.0), float2(-1.0, -1.0), float2(-1.0, -1.0), float2(1.0, 1.0),
    float2(1.0, -1.0)
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint lastAliveList = g_lastAliveList[input.sv_vertexid0 / 6u];
    uint value = lastAliveList * g_particleStride;
    uint3 value1 = value + g_fieldOffsets[0].xyz;
    uint3 particlesStaticSample = g_particlesStatic.Load3(value1.z);
    uint particlesStaticSample1 = g_particlesStatic.Load(value1.y);
    uint particlesStaticSample2 = g_particlesStatic.Load(value + g_fieldOffsets[1].z);
    float value2 = g_physicalBaseEffect ? g_physicsAccumulatedDeltaTime : 0.0;
    float3 sum = value2 * 0.5 * asfloat(particlesStaticSample) + asfloat(g_particlesStatic.Load3(value1.x));
    float value3 = float(particlesStaticSample1 >> 20u);
    float value4 = max(float(particlesStaticSample1 & 0xfffffu) * 0.000095367526 - value2, 0.0);
    float sum1 = 1.0 - saturate(rcp(value3 * 0.024420027) * value4);
    float particlesStaticX;

    if (g_useSizeOverlifetime)
    {
        particlesStaticX = asfloat(particlesStaticSample2)
            * g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum1 * 0.984375 + 0.0078125, 0.5, g_sizeOverLifetime), 0.0).x;
    }
    else
    {
        particlesStaticX = asfloat(particlesStaticSample2);
    }

    float2 tableValue = fxo_table0_0[input.sv_vertexid0 % 6u];
    float2 product = particlesStaticX * tableValue * 0.5;
    float value27;

    if (g_fieldOffsets[0].w != 0u)
    {
        uint2 particlesStaticSample3 = g_particlesStatic.Load2(value + g_fieldOffsets[0].w);
        float product1 = asfloat(particlesStaticSample3.y) * 3.1415927;
        float value5 = sin(product1);
        float value6 = cos(product1);
        float product2 = (f16tof32(((particlesStaticSample3.x & 1023u) << 5) | 0u) * 2.0 - 1.0) * value5;
        float2 product3 = (f16tof32(particlesStaticSample3.x >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * value5;
        float sum3 = value6 * 0.0 + (product3.x * product.y - product.x * product3.y);
        float2 product4 = value6 * product;
        float sum2 = product4.y + (product2 * product.x - 0.0 * product3.x);
        float sum4 = product4.x + (product3.y * 0.0 - product.y * product2);

        product = float2((product3.y * sum3 - product2 * sum2) * 2.0 + product.x, (product2 * sum4 - product3.x * sum3)
            * 2.0 + product.y);
        value27 = (product3.x * sum2 - product3.y * sum4) * 2.0 + 0.0;
    }
    else if (g_rotate)
    {
        float sum5 = value3 * 0.024420027 - value4;
        uint2 value8 = (lastAliveList + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
        uint2 value7 = lastAliveList * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
        uint value9 = value8.x * value8.y + value7.x;
        uint value10 = value8.y * value9 + value8.x;
        uint value11 = value9 * value10 + value8.y;
        uint value12 = value10 >> 16u ^ value10;
        uint value13 = value11 >> 16u ^ value11;
        uint value14 = value12 * value13 + (value9 >> 16u ^ value9);
        uint value15 = value13 * value14 + value12;
        uint value16 = value14 * value15 + value13 >> 9u;
        uint value17 = value14 >> 9u;
        uint value18 = value15 >> 9u;
        float3 value19 = g_randomAxis
            ? float3(asfloat(value17 + 0x3f800000u) - 1.0, asfloat(value18 + 0x3f800000u) - 1.0,
            asfloat(value16 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
        uint value20 = (value7.y ^ value7.y >> (value7.y >> 28u) + 4u) * 0x108ef2d9u;
        uint value21 = (value20 ^ value20 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value22 = (value21 ^ value21 >> (value21 >> 28u) + 4u) * 0x108ef2d9u;
        uint value23 = value22 ^ value22 >> 22u;
        float sum6 = asfloat((value23 >> 9u) + 0x3f800000u) - 1.0;
        uint value24 = value23 * 0x2c9277b5u + 0xac564b05u;
        uint value25 = (value24 ^ value24 >> (value24 >> 28u) + 4u) * 0x108ef2d9u;

        lastAliveList = value25 ^ value25 >> 22u;

        float sum7 = asfloat((lastAliveList >> 9u) + 0x3f800000u) - 1.0;
        float product5 = (lerp(g_rotationParams2.x, g_rotationParams2.y, sum6) * sum5
            + (g_randomAngle ? sum7 * 6.2831855 : lerp(g_rotationParams1.x, g_rotationParams1.y, sum7) * 0.017453292))
            * 0.5;
        float value26 = cos(product5);
        float3 product6 = (dot(value19.zxy, value19.zxy) == 0.0 ? 0.0 : normalize(value19.zxy)) * sin(product5);
        float2 product7 = product * product6.zx;
        float2 product8 = product6.xy * product;
        float sum9 = value26 * 0.0 + (product8.y - product7.x);
        float2 product9 = value26 * product;
        float sum8 = product9.y + (product8.x - 0.0 * product6.y);
        float sum10 = product9.x + (product6.z * 0.0 - product7.y);

        value27 = (product6.y * sum8 - product6.z * sum10) * 2.0 + 0.0;
        product = float2((product6.z * sum9 - product6.x * sum8) * 2.0 + product.x,
            (product6.x * sum10 - product6.y * sum9) * 2.0 + product.y);
    }
    else
    {
        value27 = 0.0;
    }

    float3 value28 = g_lookAtAxis ? g_mainAxis.xyz : asfloat(particlesStaticSample);
    float3 value29 = 0.99 < abs(value28.x) ? float3(0.0, 1.0, 0.0) : float3(0.0, 0.0, 1.0);
    float3 direction = normalize(value28.yzx * value29.yzx - value28.zxy * value29);
    float3 sum11 = value27 * value28
        + (product.x * direction + product.y * normalize(value28.yzx * direction.zxy - value28.zxy * direction.yzx))
        + sum;
    float particleCurvesX;

    if (g_useHeightlifetime)
    {
        particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum1 * 0.984375 + 0.0078125, 0.5, g_heightOverLifetime), 0.0).x;
    }
    else
    {
        particleCurvesX = 1.0;
    }

    uint value30 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
    uint value31 = (value30 ^ value30 >> (value30 >> 28u) + 4u) * 0x108ef2d9u;
    uint value32 = value31 ^ value31 >> 22u;
    uint value33 = value32 * 0x2c9277b5u + 0xac564b05u;
    uint value34 = (value33 ^ value33 >> (value33 >> 28u) + 4u) * 0x108ef2d9u;
    uint value35 = value34 ^ value34 >> 22u;
    float sum12 = asfloat((value35 >> 9u) + 0x3f800000u) - 1.0;
    uint value36 = value35 * 0x2c9277b5u + 0xac564b05u;
    uint value37 = (value36 ^ value36 >> (value36 >> 28u) + 4u) * 0x108ef2d9u;

    output.sv_position0 = mul(float4(sum11, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = tableValue * float2(0.5, -0.5) + 0.5;
    output.texcoord2 = particleCurvesX
        * lerp(g_heightParams.x, g_heightParams.y, asfloat((value32 >> 9u) + 0x3f800000u) - 1.0);
    output.color0 = float4(lerp(g_foamParams.x, g_foamParams.y,
        asfloat(((value37 ^ value37 >> 22u) >> 9u) + 0x3f800000u) - 1.0), 0.0, 0.0,
        lerp(g_heightParams.z, g_heightParams.w, sum12));
    output.texcoord1 = sum11;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 sum = saturate(1.0 - input.color0.x) * 0.95 + float2(-0.05, 0.15);
    float value = max(sum.x, 0.0);
    float value1 = max(min(sum.y, 1.0) - value, 0.00001);
    float2 product = input.texcoord1.xz * 0.25;
    float product1 = (tex2D(ColorSampler, input.texcoord0).w * 1.9921875 - 1.0) * input.color0.w;

    output.sv_target0 = float4(product1 * input.texcoord2,
        saturate(abs(product1 * 0.5) * tex2Dlod(foamTiledSampler, float4(product, 0.0, 0.0)).x - value) / value1, 0.0,
        0.0);

    return output;
}

technique PARTICLE_SEMITRANSPARENT < int fieldsMask = 71; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
}

technique PARTICLE_WATER_DISPLACEMENT < int fieldsMask = 71; int externalAttributes = 0; int dispatchOrderAttribute = 27; >
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
}

