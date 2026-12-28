// Decompiled by fxopack.

static const uint4 fxo_icb_2[8] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 0u, 0u),
        uint4(0u, 0u, 1065353216u, 0u),
        uint4(0u, 0u, 0u, 1065353216u),
        uint4(1030811889u, 1057458056u, 1043641525u, 1059431846u),
        uint4(1061405636u, 1050056343u, 1063379426u, 1054003923u),
        uint4(1047589105u, 1060418741u, 1039200497u, 1058444951u),
        uint4(1064366321u, 1055977713u, 1062392531u, 1052030133u)
    };
static const uint4 fxo_icb_4[8] =
    {
        uint4(1065353216u, 0u, 0u, 0u),
        uint4(0u, 1065353216u, 0u, 0u),
        uint4(0u, 0u, 1065353216u, 0u),
        uint4(0u, 0u, 0u, 1065353216u),
        uint4(1030811889u, 1057458056u, 1043641525u, 1059431846u),
        uint4(1061405636u, 1050056343u, 1063379426u, 1054003923u),
        uint4(1047589105u, 1060418741u, 1039200497u, 1058444951u),
        uint4(1064366321u, 1055977713u, 1062392531u, 1052030133u)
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
    float4 g_tintColor < bool exposed = true; string groupName = "Material"; string name = "Color tint"; string alphaMode = "Alpha"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
    float4 g_pbrParams < bool exposed = true; string groupName = "Material.Solid particles.PBS params"; string xName = "Default gloss"; string yName = "Default metallic"; string zName = "Transmission coefficient"; > = float4(0.15, 0.25, 0.0, 0.0);
    float4 g_lightingParams < bool exposed = true; string groupName = "Material.Lighting"; string xName = "Deferred color multiplier"; string yName = "Diffuse light multiplier"; string zName = "Indirect light multiplier"; > = float4(1.0, 1.0, 0.4, 0.0);
    float4 g_fadeParams0 < bool exposed = true; string groupName = "Material.Fade"; string zName = "Min fade(Visibility tunnel)"; string zControl = "Slider"; float4 zRange = {0, 1, 0.01, 2}; >;
    bool g_useGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Gradient: Color over lifetime"; string control = "CheckBox"; >;
    bool g_useTemperatureGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Ramp: Color over temperature shader"; string control = "CheckBox"; >;
    float g_colorOverLifetime < string groupName = "Curves & gradients"; string name = "Gradient: Color over lifetime (RGBA)"; bool gradientSlice = true; >;
    float g_colorOverTemperature < string groupName = "Curves & gradients"; string name = "Ramp: Color over temperature shader (RGBA)"; bool gradientSlice = true; >;
    bool g_useRandomGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Gradient: Random color"; string control = "CheckBox"; >;
    float g_randomGradientColor < string groupName = "Curves & gradients"; string name = "Gradient: Random color"; bool gradientSlice = true; >;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;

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
selection int g_cloudsShadowMode = 0 : [0, 1, 2];
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_shadingType < bool exposed = true; string groupName = "Material"; string name = "Enable clustered shading"; string control = "ComboBox"; string values = "
('None', 0);
('Direct light & Shadows', 1);
('Direct & SH Grid', 2);
('Clustered light + SH GRID', 3);
"; > = 0 : [0, 1, 2, 3];
selection bool g_enableDithering < bool exposed = true; string groupName = "Material.Solid particles.PBS params"; string name = "Enable dithering"; string control = "CheckBox"; > = false : [false, true];
selection bool g_excludeFromTaa < bool exposed = true; string groupName = "Material"; string name = "Exclude from TAA"; > = false : [false, true];
selection bool g_taaState = false : [false, true];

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
shared Texture3D<uint4> g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer<uint> g_lightIndexList : LightIndexList;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
shared Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
shared Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer<uint> g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

SamplerComparisonState SS_ASMDEPTHATLASSAMPLERLINEAR_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
        ComparisonFunc = LEQUAL;
};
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
SamplerState SS_FILTER_LINEAR_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState g_SH3DSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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

sampler g_cloudsShadowMap0SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap0;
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

sampler g_cloudsShadowMap1SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap1;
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

sampler g_vsmDepthAtlasTextureSampler = sampler_state
{
    Texture = g_vsmDepthAtlasTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

float4 fxo_size_g_shGrid3D(uint level)
{
    float fxo_width, fxo_height, fxo_depth, fxo_levels;
    g_shGrid3D.GetDimensions(level, fxo_width, fxo_height, fxo_depth, fxo_levels);
    return float4(fxo_width, fxo_height, fxo_depth, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    nointerpolation float4 texcoord1 : TEXCOORD1;
    uint3 texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float2 sv_target1 : SV_Target1;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float sv_target1 : SV_Target1;
    float sv_target2 : SV_Target2;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct PS_OUTPUT_3
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint lastAliveList = g_lastAliveList[input.sv_vertexid0];
    uint3 value = lastAliveList * g_particleStride + g_fieldOffsets[0].xyz;
    float value1 = g_physicalBaseEffect ? g_physicsAccumulatedDeltaTime : 0.0;
    uint3 particlesStaticSample = g_particlesStatic.Load3(value.x);
    uint particlesStaticSample1 = g_particlesStatic.Load(value.y);
    float3 value2 = g_physicalBaseEffect ? value1
        * asfloat(0u < g_fieldOffsets[0].z ? g_particlesStatic.Load3(value.z) : 0u) + asfloat(particlesStaticSample)
        : asfloat(particlesStaticSample);
    uint value3 = particlesStaticSample1 & 0xfffffu;
    float product = float(particlesStaticSample1 >> 20u) * 0.024420027;

    output.sv_position0 = mul(float4(value2, 1.0), g_viewProjMat);
    output.texcoord1 = float4(value2, 1.0 - saturate(rcp(product) * max(float(value3) * 0.000095367526 - value1, 0.0)));
    output.texcoord2 = uint3(lastAliveList, asuint(product),
        asuint(saturate(length(value2 - g_lodCameraPos.xyz) * g_lodCameraPos.w
        / g_visTunnelParticlesParams.workingDistance)));

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int CloudsShadowMode, uniform int ParticleQuality,
    uniform int ShadingType)
{
    PS_OUTPUT output;
    float3 product = g_tintColor.xyz * g_lightingParams.x;
    float value;

    if (g_useGradient)
    {
        float4 particleGradientsSample = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord1.w, 0.5, g_colorOverLifetime), 0.0);

        product *= particleGradientsSample.xyz;
        value = g_tintColor.w * particleGradientsSample.w;
    }
    else
    {
        value = g_tintColor.w;
    }

    if (g_useRandomGradient)
    {
        uint value1 = input.texcoord2.y * 0x2c9277b5u + 0xac564b05u;
        uint value2 = (value1 ^ value1 >> (value1 >> 28u) + 4u) * 0x108ef2d9u;
        float4 particleGradientsSample1 = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(((value2 ^ value2 >> 22u) >> 9u) + 0x3f800000u) - 1.0, 0.5, g_randomGradientColor), 0.0);

        product *= particleGradientsSample1.xyz;
        value *= particleGradientsSample1.w;
    }

    if (g_useTemperatureGradient)
    {
        bool condition = 0u < g_fieldOffsets[3].x;
        float4 particleGradientsSample2 = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(condition
            ? g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[3].x) : 0u), 0.5,
            g_colorOverTemperature), 0.0);

        product *= particleGradientsSample2.xyz;
        value *= particleGradientsSample2.w;
    }

    bool condition1 = 0u < g_fieldOffsets[2].w;
    uint value3 = condition1 ? g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[2].w) : 0u;
    float value4 = float(value3 >> 24u);
    float3 value5 = condition1
        ? float3(product.x * value4 * 0.003921569, product.yz * float2(value3 >> uint2(16u, 8u) & 255u) * 0.003921569)
        : product;
    float value6 = condition1 ? value * float(value3 & 255u) * 0.003921569 : value;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float2 ratio = (product1 / g_DRRParams.xy - 0.5)
        / (pow(1.0 - asfloat(input.texcoord2.z), g_visTunnelParticlesParams.opacityPower)
        * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
    float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
        float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y + 0.5));
    float product2 = value6 * max(saturate(asfloat(input.texcoord2.z)),
        max(max(g_visTunnelParticlesParams.minimumFade, g_fadeParams0.z),
        min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));
    float4 opticalDepthSample = g_opticalDepth.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product1, 0.0);
    float value42;

    if (opticalDepthSample.x != 0.0)
    {
        float sum28 = log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0;
        float4 blended2 = lerp(g_moments.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product1, 0.0)
            / max(opticalDepthSample.x, 0.001), float4(0.0, 0.0675, 0.0, 0.0675), 0.01);
        float3 sum29 = blended2.zyw - blended2.xxy * blended2.yxy;
        float ratio3 = 1.0 / sum29.y;
        float product37 = ratio3 * sum29.x;
        float sum30 = sum28 - blended2.x;
        float product38 = sum29.y / dot(float2(-sum29.x, sum29.z), sum29.xy)
            * (sum28 * sum28 - (product37 * sum30 + blended2.y));
        float sum31 = sum30 * ratio3 - product37 * product38;
        float ratio4 = sum31 / product38;
        float product39 = ratio4 * -0.5;
        float value38 = sqrt(max(product39 * product39 - (1.0 - dot(float2(sum31, product38), blended2.xy))
            / product38, 0.0));
        float product40 = ratio4 * -0.5;
        float sum32 = product40 - value38;
        float sum33 = product40 + value38;
        bool condition13 = sum33 < sum28;
        bool condition14 = sum32 < sum28;
        float value39 = condition13 ? sum32 : condition14 ? sum28 : 0.0;
        int value40 = condition13 ? 1065353216 : condition14 && false ? -1 : 0;
        float value41 = condition13 ? 1.0 : condition14 ? 1.0 : 0.0;
        float sum34 = value39 * sum33 + blended2.y - blended2.x * (sum33 + value39);
        float product41 = (sum28 - sum32) * (sum33 - (condition13 ? sum28 : condition14 ? sum32 : 0.0));

        value42 = min(exp2(opticalDepthSample.x * -saturate(value41 * (sum34 / product41) + asfloat(value40))
            * 1.442695), 1.0);
    }
    else
    {
        value42 = 1.0;
    }

    output.sv_target1 = product2;

    float3 direction;
    uint value8, value9, value10, value20;

    if (ShadingType >= 2)
    {
        direction = normalize(-g_cameraDir);

        if (ShadingType == 3)
        {
            float sum2 = g_clusterShadingParams.z * 0.06 + 1.0;
            float product7 = rcp(log2(sum2) * 0.6931472) * log2(input.sv_position0.w * 0.06 + 1.0) * 0.6931472;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(product1 * g_clusterShadingParams.xy),
                int(uint(saturate(product7) * 16.0)), 0));

            value8 = localLightsFrustumSample.x & 0x3ffffu;
            value9 = localLightsFrustumSample.x >> 18u & 127u;
            value10 = localLightsFrustumSample.x >> 25u;
            value20 = value9 + value8;
        }
    }

    float3 product5, product6;

    if (ShadingType != 0)
    {
        product5 = value5 * (g_HDRParams.y * g_sunLight.m_color.xyz);

        if (ParticleQuality == 4)
        {
            bool condition2 = 0.0 < g_asmParams.x;
            float product3;

            if (condition2)
            {
                float3 transformed = mul(float4(input.texcoord1.xyz, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed.xy, 0.0, 0.0));
                float2 sum = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                    + asmDistantIndexTextureSample.xy;
                float sum1 = transformed.z + asmDistantIndexTextureSample.z;
                float4 factor = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor.xy, sum1);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor.zw, sum1);

                product3 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum), sum1)
                    + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;

                if (CloudsShadowMode != 0)
                {
                    float product4 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                        float4(mul(float4(input.texcoord1.xyz, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w
                        * g_cloudsShadowParams.x;
                    float value7;

                    if (CloudsShadowMode == 1)
                    {
                        value7 = saturate(product4);
                    }
                    else
                    {
                        value7 = saturate(product4
                            + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                            float4(mul(float4(input.texcoord1.xyz, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                            * g_cloudsShadowParams.y);
                    }

                    product3 *= 1.0 - value7;
                }
            }
            else
            {
                product3 = 0.0;
            }

            product6 = (condition2 ? product3 : 1.0) * product5;
        }
    }

    float blended, value37;
    float2 sum24;
    float3 product36;
    float4 product20;

    if (ParticleQuality != 5)
    {
        float4 factor2 = saturate((input.texcoord1.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value34 = max(factor2.yw, factor2.xz);
        float value35 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord1.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value34.y, value34.x) : 0.0;
        float3 sum25 = input.texcoord1.xyz - g_cameraPos.xyz;
        float dotProduct4 = dot(sum25, sum25);
        float product31 = (0.001 < abs(sum25.y) ? sum25.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio2 = (1.0 - exp2(-product31)) * g_fogParamsView.x / product31;
        float product32 = dotProduct4 * rsqrt(dotProduct4);
        float3 product33 = pow(saturate(dot(normalize(sum25), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product34 = max(product32 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
        float blended1 = lerp(1.0
            - min(exp2(-(max(product32 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0), 1.0,
            value35);
        float3 product35 = (g_fogParams.m_colorEdgeFog.xyz * blended1
            + lerp(1.0 - min(exp2(-product34), 1.0), 1.0, value35) * product33) * g_fogParams.m_scatterStartEnabled.y;
        float sum26 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed1 = mul(float4(input.texcoord1.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor3 = saturate(transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5);
            float value36 = float(g_volumetricFogParams.fogTextureDepth);
            float sum27 = length(sum25) / g_volumetricFogParams.fogDistance * value36
                / g_volumetricFogParams.curveCConst + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor3, saturate(log2(sum27) * g_volumetricFogParams.curvePConst * 1.0000002 / value36)), 0.0);

            product35 = product35 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum26 *= volumetricFogTextureSample.w;
        }

        bool condition12 = 0.0 != g_localFogForwardEnable.x;

        value37 = condition12 ? sum26 * g_localFogForwardParams.w : sum26;
        product36 = product2 * (condition12 ? product35 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product35);

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShadingType >= 2)
        {
            sum24 = input.texcoord1.xz * g_shGridSize.zw - g_shGridSize.xy;
            product20 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

            float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.w), 0.0);
            bool2 condition9 = sum24 < 0.0;
            bool condition10 = condition9.y || condition9.x;
            bool2 condition11 = 1.0 < sum24;

            blended = lerp(saturate((input.texcoord1.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition11.y
                || condition11.x || condition10 ? 1.0 : 0.0);
        }
    }

    float4 value29;

    if ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
        && ShadingType >= 2)
    {
        value29 = g_sh9[0];
    }
    else if (ShadingType >= 2)
    {
        value29 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.x), 0.0), g_sh9[0], blended);
    }

    float4 value30;

    if ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
        && ShadingType >= 2)
    {
        value30 = g_sh9[1];
    }
    else if (ShadingType >= 2)
    {
        value30 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.y), 0.0), g_sh9[1], blended);
    }

    float4 value31;

    if ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
        && ShadingType >= 2)
    {
        value31 = g_sh9[2];
    }
    else if (ShadingType >= 2)
    {
        value31 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.z), 0.0), g_sh9[2], blended);
    }

    float dotProduct1, dotProduct2, dotProduct3;
    uint index;

    if (ShadingType >= 2)
    {
        dotProduct1 = dot(value29, float4(1.0, direction.yzx));
        dotProduct2 = dot(value30, float4(1.0, direction.yzx));
        dotProduct3 = dot(value31, float4(1.0, direction.yzx));

        if (ShadingType == 3)
        {
            index = 0u;
        }
    }

    float2 value12;

    if (ParticleQuality != 4 && ShadingType != 0)
    {
        value12 = product5.yz;
    }
    else if (ShadingType != 0)
    {
        value12 = product6.yz;
    }

    float value11;

    if (ParticleQuality != 4 && ShadingType != 0)
    {
        value11 = product5.x;
    }
    else if (ShadingType != 0)
    {
        value11 = product6.x;
    }

    if (ShadingType == 3)
    {
        [loop]
        while (index < value9)
        {
            uint lightIndexList = g_lightIndexList[value8 + index];
            float3 sum3 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord1.xyz;
            float dotProduct = dot(sum3.yxz, sum3.yxz);
            float vectorLength = length(sum3.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value13 = asuint(lightmaskParams) >> 16u;
            uint value14 = 65535u & asuint(lightmaskParams);

            if (value13 != 65535u)
            {
                float3 direction1 = normalize(sum3.yxz);
                float sum4 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value15 = sqrt(1.0 - abs(direction1.x));
                bool2 condition3 = 0.0 < direction1.xz;
                float value16 = condition3.x ? sum4 * value15 : 3.1415925 - sum4 * value15;
                bool condition4 = abs(direction1.z) < abs(direction1.y);
                float2 product8 = direction1.yz * rcp(direction1.zy);
                float value17 = condition4 ? product8.y : product8.x;
                float sum5 = 1.0584 - abs(value17) * 0.273;
                float2 value18 = condition3.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum6 = value17 * sum5 + (direction1.y < 0.0 ? value18.x : 0.0);
                float sum7 = value18.y - value17 * sum5;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value16 * 0.3183099, (condition4 ? sum6 : sum7) * 0.15915495 + 0.5, float(value13)), 0.0).x;
            }

            if (value14 != 65535u)
            {
                bool4 condition5 = abs(sum3.xxyy) >= abs(sum3.yzxz);
                float3 ratio1 = rcp(abs(sum3));
                bool2 condition6 = condition5.yw && condition5.xz;
                float4 product9 = sum3.zyxz * ratio1.xxyy;
                float2 sum8 = (condition6.x ? product9.xy : condition6.y ? product9.zw : sum3.xy * ratio1.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value19 = float(65535u & asuint(lightmaskParams1));
                float product10 = sum8.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product10 * 0.01 + lightmaskParams2.x, sum8.y * value19 * 0.01 + lightmaskParams2.y,
                    float(value14)), 0.0).x;
            }

            float3 product11 = value5 * g_globalOmniLights[lightIndexList].colour.xyz * factor1;

            index += 1u;
            value12 += product11.yz;
            value11 += product11.x;
        }

        uint index1 = 0u;

        [loop]
        while (index1 < value10)
        {
            uint lightIndexList1 = g_lightIndexList[index1 + value20];
            float3 sum9 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord1.xyz;
            float vectorLength1 = length(sum9);
            float3 direction2 = normalize(sum9);
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product12 = 0.0 * orientation.yz;
            float2 product13 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product14 = orientation1 * 0.0;
            float sum10 = product14 + (product13.y - orientation.x);
            float sum11 = orientation1 + (product13.x - product12.x);
            float sum12 = product14 + (orientation.y - product12.y);
            float sum13 = (orientation.y * sum11 - sum10 * orientation.z) * 2.0 + 0.0;
            float sum14 = (orientation.z * sum12 - sum11 * orientation.x) * 2.0 + 0.0;
            float sum15 = (orientation.x * sum10 - sum12 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value21 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum9, sum9) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product15 = saturate(value21)
                * saturate((dot(float3(-sum13, -sum14, -sum15), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value22 = asuint(lightmaskParams3) >> 16u;
            uint value23 = 65535u & asuint(lightmaskParams3);

            if (value22 != 65535u)
            {
                float3 sum16 = orientation1 * sum9 + (-orientation.yzx * sum9.zxy - sum9.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum16.yzx - sum16 * -orientation.yzx) * 2.0 + sum9.zxy);
                float sum17 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value24 = sqrt(1.0 - abs(direction3.x));
                bool2 condition7 = 0.0 < direction3.xy;
                float value25 = condition7.x ? value24 * sum17 : 3.1415925 - sum17 * value24;
                bool condition8 = abs(direction3.y) < abs(direction3.z);
                float2 product16 = direction3.yz * rcp(direction3.zy);
                float value26 = condition8 ? product16.x : product16.y;
                float sum18 = 1.0584 - abs(value26) * 0.273;
                float2 value27 = condition7.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum19 = value26 * sum18 + (direction3.z < 0.0 ? value27.x : 0.0);
                float sum20 = value27.y - value26 * sum18;

                product15 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value25 * 0.3183099, (condition8 ? sum19 : sum20) * 0.15915495 + 0.5, float(value22)),
                    0.0).x;
            }

            if (value23 != 65535u)
            {
                float product17 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum21 = orientation1 * sum9 + (-orientation.yzx * sum9.zxy - sum9.yzx * -orientation.zxy);
                float3 sum22 = (-orientation * sum21.yzx - sum21 * -orientation.yzx) * 2.0 + sum9.zxy;
                float2 sum23 = 0.5 - rcp(rcp(attenuation) * sum22.x) * (rcp(product17) * sum22.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value28 = float(65535u & asuint(lightmaskParams4));
                float product18 = sum23.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product15 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product18 * 0.01 + lightmaskParams5.x, sum23.y * value28 * 0.01 + lightmaskParams5.y,
                    float(value23)), 0.0).x;
            }

            float3 product19 = value5 * g_globalSpotLights[lightIndexList1].colour.xyz * product15;

            index1 += 1u;
            value12 += product19.yz;
            value11 += product19.x;
        }
    }

    float product23;
    float2 product24;

    if (ShadingType != 0)
    {
        product23 = value11 * g_lightingParams.y;
        product24 = value12 * g_lightingParams.y;

        if (ParticleQuality != 4 && ShadingType >= 2)
        {
            float4 product21 = direction.yzzx * direction.xyzz;
            float3 product22 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);

            dotProduct1 += product22.x + dot(g_sh9[3], product21);
            dotProduct2 += product22.y + dot(g_sh9[4], product21);
            dotProduct3 += product22.z + dot(g_sh9[5], product21);
        }
    }
    else
    {
        product23 = value5.x;
    }

    float value32;

    if (ShadingType >= 2)
    {
        product23 += max(dotProduct1, 0.0001) * g_lightingParams.z;
    }
    else if (ShadingType == 0)
    {
        value32 = value5.y;
    }
    else
    {
        value32 = product24.x;
    }

    float value33;

    if (ShadingType >= 2)
    {
        value32 = product24.x + max(dotProduct2, 0.0001) * g_lightingParams.z;
    }
    else if (ShadingType == 0)
    {
        value33 = value5.z;
    }
    else
    {
        value33 = product24.y;
    }

    if (ShadingType >= 2)
    {
        value33 = product24.y + max(dotProduct3, 0.0001) * g_lightingParams.z;
    }

    float product25 = product23 * product2;
    float product26 = value32 * product2;
    float product27 = value33 * product2;
    float product28 = product25 * product25 * g_envLumMultipliers.z;
    float product29 = product26 * product26 * g_envLumMultipliers.z;
    float product30 = product27 * product27 * g_envLumMultipliers.z;

    if (ParticleQuality != 5)
    {
        product28 = product28 * value37 + product36.x;
        product29 = product29 * value37 + product36.y;
        product30 = product30 * value37 + product36.z;
    }

    output.sv_target0 = float4(value42 * product28, value42 * product29, value42 * product30, value42 * product2);

    return output;
}

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input, uniform int CloudsShadowMode, uniform int ParticleQuality,
    uniform int ShadingType)
{
    PS_OUTPUT_1 output;
    float value;

    if (g_useGradient)
    {
        value = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord1.w, 0.5, g_colorOverLifetime), 0.0).w * g_tintColor.w;
    }
    else
    {
        value = g_tintColor.w;
    }

    if (g_useRandomGradient)
    {
        uint value1 = input.texcoord2.y * 0x2c9277b5u + 0xac564b05u;
        uint value2 = (value1 ^ value1 >> (value1 >> 28u) + 4u) * 0x108ef2d9u;
        uint value3 = value2 >> 22u;

        value *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(((value2 ^ value3) >> 9u) + 0x3f800000u) - 1.0, 0.5, g_randomGradientColor), 0.0).w;
    }

    if (g_useTemperatureGradient)
    {
        bool condition = 0u < g_fieldOffsets[3].x;
        uint value4 = input.texcoord2.x * g_particleStride;

        value *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(condition ? g_particlesStatic.Load(value4 + g_fieldOffsets[3].x) : 0u), 0.5,
            g_colorOverTemperature), 0.0).w;
    }

    bool condition1 = 0u < g_fieldOffsets[2].w;
    uint particlesStaticSample = g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[2].w);
    float value5 = condition1 ? value * float((condition1 ? particlesStaticSample : 0u) & 255u) * 0.003921569 : value;
    float product = g_screen.w * g_screen.x;
    float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
        / (pow(1.0 - asfloat(input.texcoord2.z), g_visTunnelParticlesParams.opacityPower)
        * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
    float power = pow(tex2D(g_visTunnelParticlesSampler,
        float2(min(product, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y + 0.5)).w,
        g_visTunnelParticlesParams.screenSpaceFactor);
    float value6 = max(max(saturate(asfloat(input.texcoord2.z)),
        max(max(g_visTunnelParticlesParams.minimumFade, g_fadeParams0.z), min(power, 1.0))) * value5, 0.0);

    if (value6 - 0.00001 < 0.0)
    {
        discard;
    }

    float product1 = log2(1.0 - min(value6, 0.9980469)) * 0.6931472;
    float sum = log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0;
    float product2 = sum * sum;

    output.sv_target0 = float4(-product1 * sum, -product1 * product2, -product1 * (sum * product2), -product1
        * (product2 * product2));
    output.sv_target1 = -product1;
    output.sv_target2 = 1.0;

    return output;
}

static const float4 fxo_table3_0[4] = {
    float4(0.05882353, 0.5294118, 0.1764706, 0.64705884), float4(0.7647059, 0.29411766, 0.88235295, 0.4117647),
    float4(0.23529412, 0.7058824, 0.11764706, 0.5882353), float4(0.9411765, 0.47058824, 0.8235294, 0.3529412)
};
static const float4 fxo_table3_1[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

PS_OUTPUT_2 fxo_entry3(VS_OUTPUT input, uniform bool EnableDithering, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT_2 output;
    float3 product = g_tintColor.xyz * g_lightingParams.x;
    float value;

    if (g_useGradient)
    {
        float4 particleGradientsSample = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord1.w, 0.5, g_colorOverLifetime), 0.0);

        product *= particleGradientsSample.xyz;
        value = g_tintColor.w * particleGradientsSample.w;
    }
    else
    {
        value = g_tintColor.w;
    }

    if (g_useRandomGradient)
    {
        uint value1 = input.texcoord2.y * 0x2c9277b5u + 0xac564b05u;
        uint value2 = (value1 ^ value1 >> (value1 >> 28u) + 4u) * 0x108ef2d9u;
        float4 particleGradientsSample1 = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(((value2 ^ value2 >> 22u) >> 9u) + 0x3f800000u) - 1.0, 0.5, g_randomGradientColor), 0.0);

        product *= particleGradientsSample1.xyz;
        value *= particleGradientsSample1.w;
    }

    if (g_useTemperatureGradient)
    {
        bool condition = 0u < g_fieldOffsets[3].x;
        float4 particleGradientsSample2 = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(condition
            ? g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[3].x) : 0u), 0.5,
            g_colorOverTemperature), 0.0);

        product *= particleGradientsSample2.xyz;
        value *= particleGradientsSample2.w;
    }

    bool condition1 = 0u < g_fieldOffsets[2].w;
    uint value3 = condition1 ? g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[2].w) : 0u;
    float value4 = float(value3 >> 24u);
    float3 value5 = condition1
        ? float3(product.x * value4 * 0.003921569, product.yz * float2(value3 >> uint2(16u, 8u) & 255u) * 0.003921569)
        : product;
    float value6 = condition1 ? value * float(value3 & 255u) * 0.003921569 : value;

    output.sv_target0 = float4(g_pbrParams.yxz, 0.019607844);
    output.sv_target1 = float4(normalize(-g_cameraDir) * 0.5 + 0.5, 0.0);
    output.sv_target2 = float4(value5, 0.0);
    output.sv_target3 = 0.0;
    output.sv_target4 = float4(min(value5 * g_lightingParams.z, 5.0) * 0.2, 0.0);

    uint2 value8;

    if (EnableDithering)
    {
        float2 product1 = input.sv_position0.xy * 4.0;
        float4 value7 = product1.yyxx >= -product1.yyxx ? float4(4.0, 0.25, 4.0, 0.25)
            : float4(-4.0, -0.25, -4.0, -0.25);

        value8 = uint2(frac(value7.yw * input.sv_position0.yx) * value7.xz);
    }
    else if (value6 - 0.0001 < 0.0)
    {
        discard;
    }

    if (EnableDithering)
    {
        if (saturate(value6 - dot(fxo_table3_0[value8.y], fxo_table3_1[value8.x])) - 0.0001 < 0.0)
        {
            discard;
        }
    }

    return output;
}

PS_OUTPUT_3 fxo_entry4(VS_OUTPUT input, uniform int CloudsShadowMode, uniform int ParticleQuality,
    uniform int ShadingType)
{
    PS_OUTPUT_3 output;
    float3 product = g_tintColor.xyz * g_lightingParams.x;
    float value;

    if (g_useGradient)
    {
        float4 particleGradientsSample = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord1.w, 0.5, g_colorOverLifetime), 0.0);

        product *= particleGradientsSample.xyz;
        value = g_tintColor.w * particleGradientsSample.w;
    }
    else
    {
        value = g_tintColor.w;
    }

    if (g_useRandomGradient)
    {
        uint value1 = input.texcoord2.y * 0x2c9277b5u + 0xac564b05u;
        uint value2 = (value1 ^ value1 >> (value1 >> 28u) + 4u) * 0x108ef2d9u;
        float4 particleGradientsSample1 = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(((value2 ^ value2 >> 22u) >> 9u) + 0x3f800000u) - 1.0, 0.5, g_randomGradientColor), 0.0);

        product *= particleGradientsSample1.xyz;
        value *= particleGradientsSample1.w;
    }

    if (g_useTemperatureGradient)
    {
        bool condition = 0u < g_fieldOffsets[3].x;
        float4 particleGradientsSample2 = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(condition
            ? g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[3].x) : 0u), 0.5,
            g_colorOverTemperature), 0.0);

        product *= particleGradientsSample2.xyz;
        value *= particleGradientsSample2.w;
    }

    bool condition1 = 0u < g_fieldOffsets[2].w;
    uint value3 = condition1 ? g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[2].w) : 0u;
    float value4 = float(value3 >> 24u);
    float3 value5 = condition1
        ? float3(product.x * value4 * 0.003921569, product.yz * float2(value3 >> uint2(16u, 8u) & 255u) * 0.003921569)
        : product;
    float value6 = condition1 ? value * float(value3 & 255u) * 0.003921569 : value;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float2 ratio = (product1 / g_DRRParams.xy - 0.5)
        / (pow(1.0 - asfloat(input.texcoord2.z), g_visTunnelParticlesParams.opacityPower)
        * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
    float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
        float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y + 0.5));
    float product2 = value6 * max(saturate(asfloat(input.texcoord2.z)),
        max(max(g_visTunnelParticlesParams.minimumFade, g_fadeParams0.z),
        min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

    output.sv_target0.w = product2;

    float3 direction;
    uint value8, value9, value10, value20;

    if (ShadingType >= 2)
    {
        direction = normalize(-g_cameraDir);

        if (ShadingType == 3)
        {
            float sum2 = g_clusterShadingParams.z * 0.06 + 1.0;
            float product7 = log2(input.sv_position0.w * 0.06 + 1.0) * rcp(log2(sum2) * 0.6931472) * 0.6931472;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(product1 * g_clusterShadingParams.xy),
                int(uint(saturate(product7) * 16.0)), 0));

            value8 = localLightsFrustumSample.x & 0x3ffffu;
            value9 = localLightsFrustumSample.x >> 18u & 127u;
            value10 = localLightsFrustumSample.x >> 25u;
            value20 = value9 + value8;
        }
    }

    float3 product5, product6;

    if (ShadingType != 0)
    {
        product5 = value5 * (g_HDRParams.y * g_sunLight.m_color.xyz);

        if (ParticleQuality == 4)
        {
            bool condition2 = 0.0 < g_asmParams.x;
            float product3;

            if (condition2)
            {
                float3 transformed = mul(float4(input.texcoord1.xyz, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed.xy, 0.0, 0.0));
                float2 sum = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                    + asmDistantIndexTextureSample.xy;
                float sum1 = transformed.z + asmDistantIndexTextureSample.z;
                float4 factor = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum.xyxy);
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor.xy, sum1);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor.zw, sum1);

                product3 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum), sum1)
                    + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;

                if (CloudsShadowMode != 0)
                {
                    float product4 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                        float4(mul(float4(input.texcoord1.xyz, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w
                        * g_cloudsShadowParams.x;
                    float value7;

                    if (CloudsShadowMode == 1)
                    {
                        value7 = saturate(product4);
                    }
                    else
                    {
                        value7 = saturate(product4
                            + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                            float4(mul(float4(input.texcoord1.xyz, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                            * g_cloudsShadowParams.y);
                    }

                    product3 *= 1.0 - value7;
                }
            }
            else
            {
                product3 = 0.0;
            }

            product6 = (condition2 ? product3 : 1.0) * product5;
        }
    }

    float blended, value37;
    float2 sum24;
    float3 product36;
    float4 product20;

    if (ParticleQuality != 5)
    {
        float4 factor2 = saturate((input.texcoord1.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value34 = max(factor2.yw, factor2.xz);
        float value35 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord1.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value34.y, value34.x) : 0.0;
        float3 sum25 = input.texcoord1.xyz - g_cameraPos.xyz;
        float dotProduct4 = dot(sum25, sum25);
        float product31 = (0.001 < abs(sum25.y) ? sum25.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio2 = (1.0 - exp2(-product31)) * g_fogParamsView.x / product31;
        float product32 = dotProduct4 * rsqrt(dotProduct4);
        float3 product33 = pow(saturate(dot(normalize(sum25), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product34 = max(product32 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
        float blended1 = lerp(1.0
            - min(exp2(-(ratio2 * max(product32 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
            value35);
        float3 product35 = (g_fogParams.m_colorEdgeFog.xyz * blended1
            + lerp(1.0 - min(exp2(-product34), 1.0), 1.0, value35) * product33) * g_fogParams.m_scatterStartEnabled.y;
        float sum26 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed1 = mul(float4(input.texcoord1.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor3 = saturate(transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5);
            float value36 = float(g_volumetricFogParams.fogTextureDepth);
            float sum27 = value36 * (length(sum25) / g_volumetricFogParams.fogDistance)
                / g_volumetricFogParams.curveCConst + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor3, saturate(log2(sum27) * g_volumetricFogParams.curvePConst * 1.0000002 / value36)), 0.0);

            product35 = product35 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum26 *= volumetricFogTextureSample.w;
        }

        bool condition12 = 0.0 != g_localFogForwardEnable.x;

        value37 = condition12 ? sum26 * g_localFogForwardParams.w : sum26;
        product36 = product2 * (condition12 ? product35 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product35);

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShadingType >= 2)
        {
            sum24 = input.texcoord1.xz * g_shGridSize.zw - g_shGridSize.xy;
            product20 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

            float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.w), 0.0);
            bool2 condition9 = sum24 < 0.0;
            bool condition10 = condition9.y || condition9.x;
            bool2 condition11 = 1.0 < sum24;

            blended = lerp(saturate((input.texcoord1.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition11.y
                || condition11.x || condition10 ? 1.0 : 0.0);
        }
    }

    float4 value29;

    if ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
        && ShadingType >= 2)
    {
        value29 = g_sh9[0];
    }
    else if (ShadingType >= 2)
    {
        value29 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.x), 0.0), g_sh9[0], blended);
    }

    float4 value30;

    if ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
        && ShadingType >= 2)
    {
        value30 = g_sh9[1];
    }
    else if (ShadingType >= 2)
    {
        value30 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.y), 0.0), g_sh9[1], blended);
    }

    float4 value31;

    if ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2)
        && ShadingType >= 2)
    {
        value31 = g_sh9[2];
    }
    else if (ShadingType >= 2)
    {
        value31 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum24, product20.z), 0.0), g_sh9[2], blended);
    }

    float dotProduct1, dotProduct2, dotProduct3;
    uint index;

    if (ShadingType >= 2)
    {
        dotProduct1 = dot(value29, float4(1.0, direction.yzx));
        dotProduct2 = dot(value30, float4(1.0, direction.yzx));
        dotProduct3 = dot(value31, float4(1.0, direction.yzx));

        if (ShadingType == 3)
        {
            index = 0u;
        }
    }

    float2 value12;

    if (ParticleQuality != 4 && ShadingType != 0)
    {
        value12 = product5.yz;
    }
    else if (ShadingType != 0)
    {
        value12 = product6.yz;
    }

    float value11;

    if (ParticleQuality != 4 && ShadingType != 0)
    {
        value11 = product5.x;
    }
    else if (ShadingType != 0)
    {
        value11 = product6.x;
    }

    if (ShadingType == 3)
    {
        [loop]
        while (index < value9)
        {
            uint lightIndexList = g_lightIndexList[index + value8];
            float3 sum3 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord1.xyz;
            float dotProduct = dot(sum3.yxz, sum3.yxz);
            float vectorLength = length(sum3.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;
            float factor1 = saturate(vectorLength < 0.6666667 * colour ? 1.0 / dotProduct : position * vectorLength
                - position * colour);
            float lightmaskParams = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value13 = asuint(lightmaskParams) >> 16u;
            uint value14 = 65535u & asuint(lightmaskParams);

            if (value13 != 65535u)
            {
                float3 direction1 = normalize(sum3.yxz);
                float sum4 = 1.5707963 - abs(direction1.x) * 0.156583;
                float value15 = sqrt(1.0 - abs(direction1.x));
                bool2 condition3 = 0.0 < direction1.xz;
                float value16 = condition3.x ? sum4 * value15 : 3.1415925 - sum4 * value15;
                bool condition4 = abs(direction1.z) < abs(direction1.y);
                float2 product8 = rcp(direction1.yz) * direction1.zy;
                float value17 = condition4 ? product8.x : product8.y;
                float sum5 = 1.0584 - abs(value17) * 0.273;
                float2 value18 = condition3.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum6 = value17 * sum5 + (direction1.y < 0.0 ? value18.x : 0.0);
                float sum7 = value18.y - value17 * sum5;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value16 * 0.3183099, (condition4 ? sum6 : sum7) * 0.15915495 + 0.5, float(value13)), 0.0).x;
            }

            if (value14 != 65535u)
            {
                bool4 condition5 = abs(sum3.xxyy) >= abs(sum3.yzxz);
                float3 ratio1 = rcp(abs(sum3));
                bool2 condition6 = condition5.yw && condition5.xz;
                float4 product9 = sum3.zyxz * ratio1.xxyy;
                float2 sum8 = (condition6.x ? product9.xy : condition6.y ? product9.zw : sum3.xy * ratio1.z) * 0.5
                    + 0.5;
                float lightmaskParams1 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value19 = float(65535u & asuint(lightmaskParams1));
                float product10 = sum8.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                factor1 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product10 * 0.01 + lightmaskParams2.x, sum8.y * value19 * 0.01 + lightmaskParams2.y,
                    float(value14)), 0.0).x;
            }

            float3 product11 = value5 * g_globalOmniLights[lightIndexList].colour.xyz * factor1;

            index += 1u;
            value12 += product11.yz;
            value11 += product11.x;
        }

        uint index1 = 0u;

        [loop]
        while (index1 < value10)
        {
            uint lightIndexList1 = g_lightIndexList[index1 + value20];
            float3 sum9 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord1.xyz;
            float vectorLength1 = length(sum9);
            float3 direction2 = normalize(sum9);
            float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
            float2 product12 = 0.0 * orientation.yz;
            float2 product13 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
            float product14 = orientation1 * 0.0;
            float sum10 = product14 + (product13.y - orientation.x);
            float sum11 = orientation1 + (product13.x - product12.x);
            float sum12 = product14 + (orientation.y - product12.y);
            float sum13 = (orientation.y * sum11 - sum10 * orientation.z) * 2.0 + 0.0;
            float sum14 = (orientation.z * sum12 - sum11 * orientation.x) * 2.0 + 0.0;
            float sum15 = (orientation.x * sum10 - sum12 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
            float value21 = vectorLength1 < 0.6666667 * attenuation ? 1.0 / dot(sum9, sum9) : attenuation1
                * vectorLength1 - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
            float product15 = saturate(value21)
                * saturate((dot(float3(-sum13, -sum14, -sum15), direction2) - attenuation2) / (1.0 - attenuation2));
            float lightmaskParams3 = g_globalSpotLights[lightIndexList1].lightmaskParams.x;
            uint value22 = asuint(lightmaskParams3) >> 16u;
            uint value23 = 65535u & asuint(lightmaskParams3);

            if (value22 != 65535u)
            {
                float3 sum16 = orientation1 * sum9 + (-orientation.yzx * sum9.zxy - sum9.yzx * -orientation.zxy);
                float3 direction3 = normalize((-orientation * sum16.yzx - sum16 * -orientation.yzx) * 2.0 + sum9.zxy);
                float sum17 = 1.5707963 - abs(direction3.x) * 0.156583;
                float value24 = sqrt(1.0 - abs(direction3.x));
                bool2 condition7 = 0.0 < direction3.xy;
                float value25 = condition7.x ? sum17 * value24 : 3.1415925 - sum17 * value24;
                bool condition8 = abs(direction3.y) < abs(direction3.z);
                float2 product16 = direction3.yz * rcp(direction3.zy);
                float value26 = condition8 ? product16.x : product16.y;
                float sum18 = 1.0584 - abs(value26) * 0.273;
                float2 value27 = condition7.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum19 = value26 * sum18 + (direction3.z < 0.0 ? value27.x : 0.0);
                float sum20 = value27.y - value26 * sum18;

                product15 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value25 * 0.3183099, (condition8 ? sum19 : sum20) * 0.15915495 + 0.5, float(value22)),
                    0.0).x;
            }

            if (value23 != 65535u)
            {
                float product17 = 1.1 * g_globalSpotLights[lightIndexList1].attenuation.w;
                float3 sum21 = orientation1 * sum9 + (-orientation.yzx * sum9.zxy - sum9.yzx * -orientation.zxy);
                float3 sum22 = (-orientation * sum21.yzx - sum21 * -orientation.yzx) * 2.0 + sum9.zxy;
                float2 sum23 = 0.5 - rcp(rcp(attenuation) * sum22.x) * (rcp(product17) * sum22.yz) * 0.5;
                float lightmaskParams4 = g_globalSpotLights[lightIndexList1].lightmaskParams.y;
                float value28 = float(65535u & asuint(lightmaskParams4));
                float product18 = sum23.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalSpotLights[lightIndexList1].lightmaskParams.zw;

                product15 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product18 * 0.01 + lightmaskParams5.x, sum23.y * value28 * 0.01 + lightmaskParams5.y,
                    float(value23)), 0.0).x;
            }

            float3 product19 = value5 * g_globalSpotLights[lightIndexList1].colour.xyz * product15;

            index1 += 1u;
            value12 += product19.yz;
            value11 += product19.x;
        }
    }

    float product23;
    float2 product24;

    if (ShadingType != 0)
    {
        product23 = value11 * g_lightingParams.y;
        product24 = value12 * g_lightingParams.y;

        if (ParticleQuality != 4 && ShadingType >= 2)
        {
            float4 product21 = direction.yzzx * direction.xyzz;
            float3 product22 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);

            dotProduct1 += product22.x + dot(g_sh9[3], product21);
            dotProduct2 += product22.y + dot(g_sh9[4], product21);
            dotProduct3 += product22.z + dot(g_sh9[5], product21);
        }
    }
    else
    {
        product23 = value5.x;
    }

    float value32;

    if (ShadingType >= 2)
    {
        product23 += max(dotProduct1, 0.0001) * g_lightingParams.z;
    }
    else if (ShadingType == 0)
    {
        value32 = value5.y;
    }
    else
    {
        value32 = product24.x;
    }

    float value33;

    if (ShadingType >= 2)
    {
        value32 = product24.x + max(dotProduct2, 0.0001) * g_lightingParams.z;
    }
    else if (ShadingType == 0)
    {
        value33 = value5.z;
    }
    else
    {
        value33 = product24.y;
    }

    if (ShadingType >= 2)
    {
        value33 = product24.y + max(dotProduct3, 0.0001) * g_lightingParams.z;
    }

    float product25 = product2 * product23;
    float product26 = product2 * value32;
    float product27 = product2 * value33;
    float product28 = product25 * product25 * g_envLumMultipliers.z;
    float product29 = product26 * product26 * g_envLumMultipliers.z;
    float product30 = product27 * product27 * g_envLumMultipliers.z;

    if (ParticleQuality == 5)
    {
        output.sv_target0.xyz = float3(product28, product29, product30);
    }
    else
    {
        output.sv_target0.xyz = float3(product28 * value37 + product36.x, product29 * value37 + product36.y, product30
            * value37 + product36.z);
    }

    return output;
}

void fxo_entry5(VS_OUTPUT input)
{
}

PS_OUTPUT_3 fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT_3 output;
    float value;

    if (g_useGradient)
    {
        value = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord1.w, 0.5, g_colorOverLifetime), 0.0).w * g_tintColor.w;
    }
    else
    {
        value = g_tintColor.w;
    }

    if (g_useRandomGradient)
    {
        uint value1 = input.texcoord2.y * 0x2c9277b5u + 0xac564b05u;
        uint value2 = (value1 ^ value1 >> (value1 >> 28u) + 4u) * 0x108ef2d9u;
        uint value3 = value2 >> 22u;

        value *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(((value2 ^ value3) >> 9u) + 0x3f800000u) - 1.0, 0.5, g_randomGradientColor), 0.0).w;
    }

    if (g_useTemperatureGradient)
    {
        bool condition = 0u < g_fieldOffsets[3].x;
        uint value4 = input.texcoord2.x * g_particleStride;

        value *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(condition ? g_particlesStatic.Load(value4 + g_fieldOffsets[3].x) : 0u), 0.5,
            g_colorOverTemperature), 0.0).w;
    }

    bool condition1 = 0u < g_fieldOffsets[2].w;
    uint particlesStaticSample = g_particlesStatic.Load(input.texcoord2.x * g_particleStride + g_fieldOffsets[2].w);
    float value5 = condition1 ? value * float((condition1 ? particlesStaticSample : 0u) & 255u) * 0.003921569 : value;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float2 ratio = (product / g_DRRParams.xy - 0.5)
        / (pow(1.0 - asfloat(input.texcoord2.z), g_visTunnelParticlesParams.opacityPower)
        * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
    float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
        float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y + 0.5));
    float product1 = max(max(min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor),
        1.0), max(g_visTunnelParticlesParams.minimumFade, g_fadeParams0.z)), saturate(asfloat(input.texcoord2.z)))
        * value5;
    float ratio1 = rcp(g_projMat[2].z);
    float product2 = ratio1 * input.sv_position0.z;
    float4 vsmDepthAtlasTextureSample = tex2Dlod(g_vsmDepthAtlasTextureSampler, float4(product, 0.0, 0.0));
    float2 product3 = input.sv_position0.xy * g_screen.zw;
    float2 sum1 = product3 + 0.0;
    float4 vsmDepthAtlasTextureSample2 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(product3.x - g_screen.z, sum1.y), 0.0, 0.0));
    float2 sum = product3 + g_screen.zw;
    float4 vsmDepthAtlasTextureSample1 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum.x, sum1.y), 0.0, 0.0));
    float4 vsmDepthAtlasTextureSample3 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum1.x, sum.y), 0.0, 0.0));
    float4 vsmDepthAtlasTextureSample4 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum1.x, product3.y - g_screen.w), 0.0, 0.0));
    float factor = saturate((min(abs(vsmDepthAtlasTextureSample4.x),
        min(abs(vsmDepthAtlasTextureSample3.x),
        min(abs(vsmDepthAtlasTextureSample2.x),
        min(abs(vsmDepthAtlasTextureSample1.x), abs(vsmDepthAtlasTextureSample.x))))) * ratio1 - product2)
        * asfloat(0x7f800000));

    output.sv_target0 = float4(factor,
        saturate((max(abs(vsmDepthAtlasTextureSample4.x),
        max(abs(vsmDepthAtlasTextureSample3.x),
        max(abs(vsmDepthAtlasTextureSample2.x),
        max(abs(vsmDepthAtlasTextureSample1.x), abs(vsmDepthAtlasTextureSample.x))))) * ratio1 - product2)
        * asfloat(0x7f800000)), 0.0, product1);

    return output;
}

technique PARTICLE_OIT_COLOR < int fieldsMask = 67; int externalAttributes = 64; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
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
            StencilFunc = (g_taaState) ? (g_excludeFromTaa) ? ALWAYS : DISABLE : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 11;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_cloudsShadowMode, g_particleQuality, g_shadingType);
    }
}

technique PARTICLE_OIT_TRANSMITTANCE < int fieldsMask = 67; int externalAttributes = 64; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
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
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2(g_cloudsShadowMode, g_particleQuality, g_shadingType);
    }
}

technique PARTICLE_OPAQUE < int fieldsMask = 67; int externalAttributes = 64; int dispatchOrderAttribute = 25; >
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
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry3(g_enableDithering, g_writeGBufferVelocity);
    }
}

technique PARTICLE_SEMITRANSPARENT < int fieldsMask = 67; int externalAttributes = 64; int dispatchOrderAttribute = 26; >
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
        PixelShader = compile ps_5 fxo_entry4(g_cloudsShadowMode, g_particleQuality, g_shadingType);
    }
}

technique PARTICLE_SHADOW_DEPTH < int fieldsMask = 67; int externalAttributes = 64; int dispatchOrderAttribute = 29; >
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = LESS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry5();
    }
}

technique PARTICLE_SHADOW_OPACITY < int fieldsMask = 67; int externalAttributes = 64; int dispatchOrderAttribute = 29; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry6();
    }
}

