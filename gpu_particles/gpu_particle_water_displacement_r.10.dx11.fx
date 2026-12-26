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

VS_OUTPUT fxo_entry0(VS_INPUT input)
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

    v0.x = asfloat(input.sv_vertexid0);

    const uint4 fxo_dividend_81 = asuint(v0.xxxx);
    const uint4 fxo_divisor_81 = asuint((6u).xxxx);
    const uint4 fxo_safe_divisor_81 = max(fxo_divisor_81, 1u);
    uint4 fxo_ssa_90_0 = asuint((asfloat(g_lastAliveList[asuint(uint4((fxo_dividend_81 / fxo_divisor_81).x, (fxo_dividend_81 / fxo_divisor_81).x, (fxo_dividend_81 / fxo_divisor_81).x, (fxo_dividend_81 / fxo_divisor_81).x)).x]).xxxx.xxxx));
    uint4 fxo_ssa_101_0 = (((uint4(fxo_ssa_90_0.x, fxo_ssa_90_0.x, fxo_ssa_90_0.x, fxo_ssa_90_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
    uint4 fxo_ssa_112_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_101_0.y, fxo_ssa_101_0.y, fxo_ssa_101_0.y, fxo_ssa_101_0.y)).x)).xyzx));
    uint4 fxo_ssa_121_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_101_0.z, fxo_ssa_101_0.z, fxo_ssa_101_0.z, fxo_ssa_101_0.z)).x)).xyzx));
    uint4 fxo_ssa_130_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_101_0.w, fxo_ssa_101_0.w, fxo_ssa_101_0.w, fxo_ssa_101_0.w)).x)).xxxx));
    uint4 fxo_ssa_139_0 = (((uint4(fxo_ssa_90_0.x, fxo_ssa_90_0.x, fxo_ssa_90_0.x, fxo_ssa_90_0.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
    uint4 fxo_ssa_150_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_139_0.y, fxo_ssa_139_0.y, fxo_ssa_139_0.y, fxo_ssa_139_0.y)).x)).xxxx));
    uint4 fxo_tmp_ssa_s1 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
    precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z)) * (0.5f).xxxx);
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    uint fxo_tmp_expr_s4 = asuint(fxo_tmp_ssa_s3).w;
    precise float4 fxo_precise_177 = mad(asfloat(uint4(fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4, fxo_tmp_expr_s4)), asfloat(uint4(fxo_ssa_121_0.x, fxo_ssa_121_0.y, fxo_ssa_121_0.z, fxo_ssa_121_0.x)), asfloat(uint4(fxo_ssa_112_0.x, fxo_ssa_112_0.y, fxo_ssa_112_0.z, fxo_ssa_112_0.x)));
    uint4 fxo_ssa_177_0 = asuint((fxo_precise_177));
    uint fxo_expr_1 = fxo_ssa_130_0.w;
    uint4 fxo_expr_2 = uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1);
    uint4 fxo_expr_3 = (fxo_expr_2 & (1048575u).xxxx);
    uint4 fxo_ssa_193_0 = asuint((float4(uint4(fxo_expr_3.w, fxo_expr_3.w, fxo_expr_3.w, fxo_expr_3.w))));
    uint4 fxo_ssa_198_0 = (uint4(fxo_ssa_130_0.w, fxo_ssa_130_0.w, fxo_ssa_130_0.w, fxo_ssa_130_0.w) >> ((20u).xxxx & 31u));
    uint4 fxo_ssa_205_0 = asuint((float4(uint4(fxo_ssa_198_0.w, fxo_ssa_198_0.w, fxo_ssa_198_0.w, fxo_ssa_198_0.w))));
    precise float4 fxo_precise_210 = (asfloat(uint4(fxo_ssa_205_0.w, fxo_ssa_205_0.w, fxo_ssa_205_0.w, fxo_ssa_205_0.w)) * (0.024420027f).xxxx);
    uint4 fxo_ssa_210_0 = asuint((fxo_precise_210));
    precise float4 fxo_precise_217 = mad(asfloat(uint4(fxo_ssa_193_0.w, fxo_ssa_193_0.w, fxo_ssa_193_0.w, fxo_ssa_193_0.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.z))));
    uint4 fxo_ssa_217_0 = asuint((fxo_precise_217));
    uint fxo_expr_4 = asuint(fxo_ssa_217_0).z;
    uint4 fxo_ssa_227_0 = asuint((max(asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)), (0.0f).xxxx)));
    uint fxo_expr_5 = asuint(fxo_ssa_210_0).w;
    uint4 fxo_ssa_234_0 = asuint(((1.0f / asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)))));
    precise float4 fxo_precise_239 = saturate((asfloat(uint4(fxo_ssa_234_0.w, fxo_ssa_234_0.w, fxo_ssa_234_0.w, fxo_ssa_234_0.w)) * asfloat(uint4(fxo_ssa_227_0.z, fxo_ssa_227_0.z, fxo_ssa_227_0.z, fxo_ssa_227_0.z))));
    uint4 fxo_ssa_239_0 = asuint((fxo_precise_239));
    uint fxo_expr_6 = asuint(fxo_ssa_239_0).w;
    precise float4 fxo_precise_246 = ((-asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6))) + (1.0f).xxxx);
    uint4 fxo_ssa_246_0 = asuint((fxo_precise_246));
    r0.x = fxo_ssa_90_0.x;
    r0.w = fxo_ssa_205_0.w;
    r1.x = (fxo_dividend_81 % fxo_divisor_81).x;
    r1.y = fxo_ssa_150_0.y;
    r1.z = fxo_ssa_227_0.z;
    r1.w = asuint(fxo_ssa_246_0).w;
    r2.xyz = asuint(fxo_ssa_177_0).xyz;
    r2.w = asuint(fxo_ssa_210_0).w;
    r3.xyz = fxo_ssa_121_0.xyz;
    if (asuint((asuint(float4(g_foamParams.x, g_foamParams.y, asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        precise float4 fxo_tmp_precise_s141 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
        r4.x = fxo_tmp_ssa_s142.x;
        r4.y = asuint(((0.5f).xxxx)).y;
        r4.z = asuint((float4(asfloat((g_useHeightlifetime) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_heightOverLifetime, 0.0f).yyyy)).z;
        r2.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        precise float4 fxo_tmp_precise_s143 = (asfloat(r1.yyyy) * asfloat(r2.wwww));
        uint4 fxo_tmp_ssa_s144 = asuint((fxo_tmp_precise_s143));
        r1.y = fxo_tmp_ssa_s144.y;
    }
    precise float4 fxo_tmp_precise_s5 = (asfloat(r1.yyyy) * asfloat(fxo_icb_0[asuint((asfloat(r1.xxxx)).x)]).xyxx);
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    precise float4 fxo_tmp_precise_s7 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
    uint4 fxo_tmp_ssa_s9 = asuint(((0.0f).xxxx));
    r4.xy = asuint(fxo_tmp_ssa_s8).xy;
    r4.z = fxo_tmp_ssa_s9.z;
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        r1.y = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).y;
        r5.xy = asuint((asfloat(g_particlesStatic.Load4(asuint(r1.yyyy).x)).xyxx)).xy;
        r5.zw = (r5.xxxx >> (uint4(0u, 0u, 17u, 6u) & 31u)).zw;
        r5.zw = ((r5.zzzw & uint4(0u, 0u, 32752u, 32752u))).zw;
        r6.yz = asuint((float4(f16tof32(asuint(r5.zzwz).x), f16tof32(asuint(r5.zzwz).y), f16tof32(asuint(r5.zzwz).z), f16tof32(asuint(r5.zzwz).w)))).yz;
        r1.y = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r5.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).y;
        r6.x = asuint((float4(f16tof32(asuint(r1.yyyy).x), f16tof32(asuint(r1.yyyy).y), f16tof32(asuint(r1.yyyy).z), f16tof32(asuint(r1.yyyy).w)))).x;
        precise float4 fxo_tmp_precise_s145 = mad(asfloat(r6.xxyz), float4(2.0f, 0.0f, 2.0f, 2.0f), float4(-1.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s146 = asuint((fxo_tmp_precise_s145));
        r5.xzw = fxo_tmp_ssa_s146.xzw;
        precise float4 fxo_tmp_precise_s147 = (asfloat(r5.yyyy) * (3.1415927f).xxxx);
        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
        r1.y = fxo_tmp_ssa_s148.y;
        r6.x = asuint((sin(asfloat(r1.yyyy)))).x;
        r7.x = asuint((cos(asfloat(r1.yyyy)))).x;
        precise float4 fxo_tmp_precise_s149 = (asfloat(r5.xzwx) * asfloat(r6.xxxx));
        uint4 fxo_tmp_ssa_s150 = asuint((fxo_tmp_precise_s149));
        r5.xyz = fxo_tmp_ssa_s150.xyz;
        precise float4 fxo_tmp_precise_s151 = (asfloat(r4.zxyz) * asfloat(r5.yzxy));
        uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
        r6.xyz = fxo_tmp_ssa_s152.xyz;
        precise float4 fxo_tmp_precise_s153 = mad(asfloat(r5.xyzx), asfloat(r4.xyzx), (-asfloat(r6.xyzx)));
        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
        r6.xyz = fxo_tmp_ssa_s154.xyz;
        precise float4 fxo_tmp_precise_s155 = mad(asfloat(r7.xxxx), asfloat(r4.yzxy), asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s156 = asuint((fxo_tmp_precise_s155));
        r6.xyz = fxo_tmp_ssa_s156.xyz;
        precise float4 fxo_tmp_precise_s157 = (asfloat(r5.xyzx) * asfloat(r6.xyzx));
        uint4 fxo_tmp_ssa_s158 = asuint((fxo_tmp_precise_s157));
        r7.xyz = fxo_tmp_ssa_s158.xyz;
        precise float4 fxo_tmp_precise_s159 = mad(asfloat(r5.zxyz), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
        uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
        r5.xyz = fxo_tmp_ssa_s160.xyz;
        precise float4 fxo_tmp_precise_s161 = mad(asfloat(r5.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
        r4.xyz = fxo_tmp_ssa_s162.xyz;
    }
    else {
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx)).x) != 0u) {
            precise float4 fxo_tmp_precise_s163 = mad(asfloat(r0.wwww), (0.024420027f).xxxx, (-asfloat(r1.zzzz)));
            uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
            r0.w = fxo_tmp_ssa_s164.w;
            r0.yz = (asint((r0.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
            r5.xyzw = (((r0.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
            r6.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
            r6.y = (((r5.zzzz * r6.xxxx) + r5.yyyy)).y;
            r6.z = (((r6.xxxx * r6.yyyy) + r5.zzzz)).z;
            r5.xyz = (r6.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
            r5.xyz = ((uint4)((asuint(r5.xyzx) ^ asuint(r6.xyzx)))).xyz;
            r6.y = (((r5.yyyy * r5.zzzz) + r5.xxxx)).y;
            r6.z = (((r5.zzzz * r6.yyyy) + r5.yyyy)).z;
            r6.x = (((r6.yyyy * r6.zzzz) + r5.zzzz)).x;
            r5.xyz = (r6.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
            r5.xyz = (asint((r5.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
            precise float4 fxo_tmp_precise_s165 = (asfloat(r5.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
            r5.xyz = fxo_tmp_ssa_s166.xyz;
            r5.xyz = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r5.xyzx) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).zxyz)).xyz;
            r0.y = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).y;
            r0.z = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_tmp_precise_s167 = (asfloat(r0.yyyy) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
            r5.xyz = fxo_tmp_ssa_s168.xyz;
            r5.xyz = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r5.xyzx))).xyz;
            r0.y = (r5.wwww >> ((28u).xxxx & 31u)).y;
            r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
            r0.y = (r5.wwww >> (r0.yyyy & 31u)).y;
            r0.y = ((uint4)((asuint(r5.wwww) ^ asuint(r0.yyyy)))).y;
            r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
            r0.z = (r0.yyyy >> ((22u).xxxx & 31u)).z;
            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.zzzz)))).y;
            r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
            r0.z = (r0.yyyy >> ((28u).xxxx & 31u)).z;
            r0.z = (asint((r0.zzzz + (4u).xxxx))).z;
            r0.z = (r0.yyyy >> (r0.zzzz & 31u)).z;
            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.zzzz)))).y;
            r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
            r0.z = (r0.yyyy >> ((22u).xxxx & 31u)).z;
            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.zzzz)))).y;
            r0.z = (r0.yyyy >> ((9u).xxxx & 31u)).z;
            r0.z = (asint((r0.zzzz + (1065353216u).xxxx))).z;
            precise float4 fxo_tmp_precise_s169 = (asfloat(r0.zzzz) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
            r0.z = fxo_tmp_ssa_s170.z;
            precise float4 fxo_tmp_expr_s171 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
            precise float4 fxo_tmp_precise_s172 = ((-fxo_tmp_expr_s171.xxxx) + fxo_tmp_expr_s171.yyyy);
            uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
            r1.y = fxo_tmp_ssa_s173.y;
            precise float4 fxo_tmp_precise_s174 = mad(asfloat(r0.zzzz), asfloat(r1.yyyy), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
            uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
            r0.z = fxo_tmp_ssa_s175.z;
            r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
            r1.y = (r0.yyyy >> ((28u).xxxx & 31u)).y;
            r1.y = (asint((r1.yyyy + (4u).xxxx))).y;
            r1.y = (r0.yyyy >> (r1.yyyy & 31u)).y;
            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r1.yyyy)))).y;
            r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
            r1.y = (r0.yyyy >> ((22u).xxxx & 31u)).y;
            r0.x = ((uint4)((asuint(r0.yyyy) ^ asuint(r1.yyyy)))).x;
            r0.y = (r0.xxxx >> ((9u).xxxx & 31u)).y;
            r0.y = (asint((r0.yyyy + (1065353216u).xxxx))).y;
            precise float4 fxo_tmp_precise_s176 = (asfloat(r0.yyyy) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
            r0.y = fxo_tmp_ssa_s177.y;
            precise float4 fxo_tmp_precise_s178 = (asfloat(r0.yyyy) * (6.2831855f).xxxx);
            uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
            r1.y = fxo_tmp_ssa_s179.y;
            precise float4 fxo_tmp_expr_s180 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
            precise float4 fxo_tmp_precise_s181 = ((-fxo_tmp_expr_s180.xxxx) + fxo_tmp_expr_s180.yyyy);
            uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
            r1.z = fxo_tmp_ssa_s182.z;
            precise float4 fxo_tmp_precise_s183 = mad(asfloat(r0.yyyy), asfloat(r1.zzzz), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
            uint4 fxo_tmp_ssa_s184 = asuint((fxo_tmp_precise_s183));
            r0.y = fxo_tmp_ssa_s184.y;
            precise float4 fxo_tmp_precise_s185 = (asfloat(r0.yyyy) * (0.017453292f).xxxx);
            uint4 fxo_tmp_ssa_s186 = asuint((fxo_tmp_precise_s185));
            r0.y = fxo_tmp_ssa_s186.y;
            r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).y;
            precise float4 fxo_tmp_precise_s187 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), asfloat(r0.yyyy));
            uint4 fxo_tmp_ssa_s188 = asuint((fxo_tmp_precise_s187));
            r0.y = fxo_tmp_ssa_s188.y;
            precise float4 fxo_tmp_precise_s189 = (asfloat(r0.yyyy) * (0.5f).xxxx);
            uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
            r0.y = fxo_tmp_ssa_s190.y;
            r6.x = asuint((sin(asfloat(r0.yyyy)))).x;
            r7.x = asuint((cos(asfloat(r0.yyyy)))).x;
            precise float4 fxo_tmp_precise_s191 = (asfloat(r5.xxyz) * asfloat(r6.xxxx));
            uint4 fxo_tmp_ssa_s192 = asuint((fxo_tmp_precise_s191));
            r0.yzw = fxo_tmp_ssa_s192.yzw;
            precise float4 fxo_tmp_precise_s193 = (asfloat(r4.zxyz) * asfloat(r0.zwyz));
            uint4 fxo_tmp_ssa_s194 = asuint((fxo_tmp_precise_s193));
            r5.xyz = fxo_tmp_ssa_s194.xyz;
            precise float4 fxo_tmp_precise_s195 = mad(asfloat(r0.yzwy), asfloat(r4.xyzx), (-asfloat(r5.xyzx)));
            uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
            r5.xyz = fxo_tmp_ssa_s196.xyz;
            precise float4 fxo_tmp_precise_s197 = mad(asfloat(r7.xxxx), asfloat(r4.yzxy), asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
            r5.xyz = fxo_tmp_ssa_s198.xyz;
            precise float4 fxo_tmp_precise_s199 = (asfloat(r0.yzwy) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s200 = asuint((fxo_tmp_precise_s199));
            r6.xyz = fxo_tmp_ssa_s200.xyz;
            precise float4 fxo_tmp_precise_s201 = mad(asfloat(r0.wwyz), asfloat(r5.yyzx), (-asfloat(r6.xxyz)));
            uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
            r0.yzw = fxo_tmp_ssa_s202.yzw;
            precise float4 fxo_tmp_precise_s203 = mad(asfloat(r0.yzwy), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r4.xyzx));
            uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
            r4.xyz = fxo_tmp_ssa_s204.xyz;
        }
        else {
            r4.z = asuint(((0.0f).xxxx)).z;
        }
    }
    uint4 fxo_tmp_ssa_s10 = asuint((asuint(float4(g_foamParams.x, g_foamParams.y, asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).zzzz) != 0u ? float4(g_mainAxis.x, g_mainAxis.y, g_mainAxis.z, g_mainAxis.w).xxyz : asfloat(r3.xxyz)));
    uint fxo_tmp_expr_s11 = fxo_tmp_ssa_s10.y;
    uint4 fxo_tmp_expr_s12 = uint4(fxo_tmp_expr_s11, fxo_tmp_expr_s11, fxo_tmp_expr_s11, fxo_tmp_expr_s11);
    float4 fxo_tmp_expr_s13 = abs(asfloat(fxo_tmp_expr_s12));
    bool4 fxo_tmp_expr_s14 = ((0.99f).xxxx < fxo_tmp_expr_s13);
    float4 fxo_tmp_expr_s15 = asfloat((fxo_tmp_expr_s14) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s16 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s15).y, asuint(fxo_tmp_expr_s15).y, asuint(fxo_tmp_expr_s15).y, asuint(fxo_tmp_expr_s15).y))) != 0u ? float4(0.0f, 1.0f, 0.0f, 0.0f) : float4(0.0f, 0.0f, 1.0f, 0.0f)));
    precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.w)) * asfloat(uint4(fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.y, fxo_tmp_ssa_s16.z, fxo_tmp_ssa_s16.x)));
    uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
    precise float4 fxo_tmp_precise_s19 = mad(asfloat(uint4(fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.z)), asfloat(uint4(fxo_tmp_ssa_s16.y, fxo_tmp_ssa_s16.z, fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).z, asuint(fxo_tmp_ssa_s18).x))));
    uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
    uint4 fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s20);
    uint4 fxo_tmp_expr_s22 = uint4(fxo_tmp_expr_s21.x, fxo_tmp_expr_s21.y, fxo_tmp_expr_s21.z, fxo_tmp_expr_s21.x);
    float4 fxo_tmp_expr_s23 = asfloat(fxo_tmp_expr_s22);
    float4 fxo_tmp_expr_s24 = dot(fxo_tmp_expr_s23.xyz, fxo_tmp_expr_s23.xyz).xxxx;
    uint4 fxo_tmp_ssa_s25 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y)))));
    precise float4 fxo_tmp_precise_s26 = (asfloat(uint4(fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).z, asuint(fxo_tmp_ssa_s20).x)));
    uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
    precise float4 fxo_tmp_precise_s28 = (asfloat(uint4(fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).z, asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).y)));
    uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
    precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s27).z, asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s29).x, asuint(fxo_tmp_ssa_s29).y, asuint(fxo_tmp_ssa_s29).z, asuint(fxo_tmp_ssa_s29).x))));
    uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
    uint4 fxo_tmp_expr_s32 = asuint(fxo_tmp_ssa_s31);
    uint4 fxo_tmp_expr_s33 = uint4(fxo_tmp_expr_s32.x, fxo_tmp_expr_s32.y, fxo_tmp_expr_s32.z, fxo_tmp_expr_s32.x);
    float4 fxo_tmp_expr_s34 = asfloat(fxo_tmp_expr_s33);
    float4 fxo_tmp_expr_s35 = dot(fxo_tmp_expr_s34.xyz, fxo_tmp_expr_s34.xyz).xxxx;
    uint4 fxo_tmp_ssa_s36 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s35).y, asuint(fxo_tmp_expr_s35).y, asuint(fxo_tmp_expr_s35).y, asuint(fxo_tmp_expr_s35).y)))));
    precise float4 fxo_tmp_precise_s37 = (asfloat(uint4(fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s31).x, asuint(fxo_tmp_ssa_s31).y, asuint(fxo_tmp_ssa_s31).z, asuint(fxo_tmp_ssa_s31).x)));
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    precise float4 fxo_tmp_precise_s39 = (asfloat(r4.yyyy) * asfloat(uint4(asuint(fxo_tmp_ssa_s38).x, asuint(fxo_tmp_ssa_s38).y, asuint(fxo_tmp_ssa_s38).z, asuint(fxo_tmp_ssa_s38).x)));
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    precise float4 fxo_tmp_precise_s41 = mad(asfloat(r4.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).z, asuint(fxo_tmp_ssa_s27).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).z, asuint(fxo_tmp_ssa_s40).x)));
    uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
    precise float4 fxo_tmp_precise_s43 = mad(asfloat(r4.zzzz), asfloat(uint4(fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).z)));
    uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
    precise float4 fxo_tmp_precise_s45 = (asfloat(uint4(asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).z, asuint(fxo_tmp_ssa_s44).w)) + asfloat(r2.xxyz));
    uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
    r0.yzw = asuint(fxo_tmp_ssa_s46).yzw;
    r1.y = fxo_tmp_ssa_s36.y;
    r3.xyz = asuint(fxo_tmp_ssa_s42).xyz;
    r5.xyz = asuint(fxo_tmp_ssa_s40).xyz;
    if (asuint((asuint(float4(asfloat((g_useHeightlifetime) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_heightOverLifetime, 0.0f).xxxx)).x) != 0u) {
        precise float4 fxo_tmp_precise_s205 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s206 = asuint((fxo_tmp_precise_s205));
        r2.x = fxo_tmp_ssa_s206.x;
        r2.y = asuint(((0.5f).xxxx)).y;
        r2.z = asuint((float4(asfloat((g_useHeightlifetime) ? 0xffffffffu : 0u), g_sizeOverLifetime, g_heightOverLifetime, 0.0f).zzzz)).z;
        r1.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
    }
    else {
        r1.y = asuint(((1.0f).xxxx)).y;
    }
    int4 fxo_expr_22 = (r0.xxxx * (747796405u).xxxx);
    int4 fxo_expr_23 = (fxo_expr_22 + (2891336453u).xxxx);
    uint4 fxo_ssa_1226_0 = (uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x) >> ((28u).xxxx & 31u));
    int4 fxo_expr_24 = (r0.xxxx * (747796405u).xxxx);
    int4 fxo_expr_25 = (fxo_expr_24 + (2891336453u).xxxx);
    uint fxo_expr_26 = fxo_ssa_1226_0.z;
    uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
    uint4 fxo_expr_28 = (fxo_expr_27 + (4u).xxxx);
    uint4 fxo_ssa_1240_0 = (uint4(fxo_expr_25.x, fxo_expr_25.x, fxo_expr_25.x, fxo_expr_25.x) >> (uint4(asint(fxo_expr_28).z, asint(fxo_expr_28).z, asint(fxo_expr_28).z, asint(fxo_expr_28).z) & 31u));
    int4 fxo_expr_29 = (r0.xxxx * (747796405u).xxxx);
    int4 fxo_expr_30 = (fxo_expr_29 + (2891336453u).xxxx);
    uint4 fxo_expr_31 = uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x);
    uint fxo_expr_32 = fxo_ssa_1240_0.z;
    uint4 fxo_expr_33 = uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32);
    uint4 fxo_expr_34 = (asuint(fxo_expr_31) ^ asuint(fxo_expr_33));
    uint4 fxo_expr_35 = uint4(fxo_expr_34.x, fxo_expr_34.x, fxo_expr_34.x, fxo_expr_34.x);
    uint4 fxo_expr_36 = (fxo_expr_35 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_ssa_1262_0 = (uint4(fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x, fxo_expr_36.x) >> ((22u).xxxx & 31u));
    uint4 fxo_expr_37 = uint4(fxo_expr_34.x, fxo_expr_34.x, fxo_expr_34.x, fxo_expr_34.x);
    uint4 fxo_expr_38 = (fxo_expr_37 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_expr_39 = uint4(fxo_expr_38.x, fxo_expr_38.x, fxo_expr_38.x, fxo_expr_38.x);
    uint fxo_expr_40 = fxo_ssa_1262_0.z;
    uint4 fxo_expr_41 = uint4(fxo_expr_40, fxo_expr_40, fxo_expr_40, fxo_expr_40);
    uint4 fxo_expr_42 = (asuint(fxo_expr_39) ^ asuint(fxo_expr_41));
    uint4 fxo_ssa_1276_0 = (uint4(fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x, fxo_expr_42.x) >> ((9u).xxxx & 31u));
    uint fxo_expr_43 = fxo_ssa_1276_0.z;
    uint4 fxo_expr_44 = uint4(fxo_expr_43, fxo_expr_43, fxo_expr_43, fxo_expr_43);
    uint4 fxo_expr_45 = (fxo_expr_44 + (1065353216u).xxxx);
    precise float4 fxo_precise_1290 = (asfloat(uint4(asint(fxo_expr_45).z, asint(fxo_expr_45).z, asint(fxo_expr_45).z, asint(fxo_expr_45).z)) + (-1.0f).xxxx);
    uint4 fxo_ssa_1290_0 = asuint((fxo_precise_1290));
    precise float4 fxo_tmp_expr_s71 = float4(g_heightParams.x, g_heightParams.y, g_heightParams.z, g_heightParams.w);
    precise float4 fxo_tmp_precise_s72 = ((-fxo_tmp_expr_s71.xzxx) + fxo_tmp_expr_s71.ywyy);
    uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
    uint fxo_expr_47 = asuint(fxo_ssa_1290_0).z;
    uint fxo_tmp_expr_s75 = asuint(fxo_tmp_ssa_s73).x;
    precise float4 fxo_precise_1307 = mad(asfloat(uint4(fxo_expr_47, fxo_expr_47, fxo_expr_47, fxo_expr_47)), asfloat(uint4(fxo_tmp_expr_s75, fxo_tmp_expr_s75, fxo_tmp_expr_s75, fxo_tmp_expr_s75)), float4(g_heightParams.x, g_heightParams.y, g_heightParams.z, g_heightParams.w).xxxx);
    uint4 fxo_ssa_1307_0 = asuint((fxo_precise_1307));
    uint fxo_expr_49 = asuint(fxo_ssa_1307_0).z;
    precise float4 fxo_precise_1317 = (asfloat(uint4(r1.y, r1.y, r1.y, r1.y)) * asfloat(uint4(fxo_expr_49, fxo_expr_49, fxo_expr_49, fxo_expr_49)));
    o1.z = (fxo_precise_1317).z;
    uint4 fxo_expr_50 = uint4(fxo_expr_38.x, fxo_expr_38.x, fxo_expr_38.x, fxo_expr_38.x);
    uint fxo_expr_51 = fxo_ssa_1262_0.z;
    uint4 fxo_expr_52 = uint4(fxo_expr_51, fxo_expr_51, fxo_expr_51, fxo_expr_51);
    uint4 fxo_expr_53 = (asuint(fxo_expr_50) ^ asuint(fxo_expr_52));
    uint4 fxo_expr_54 = uint4(fxo_expr_53.x, fxo_expr_53.x, fxo_expr_53.x, fxo_expr_53.x);
    int4 fxo_expr_55 = (fxo_expr_54 * (747796405u).xxxx);
    int4 fxo_expr_56 = (fxo_expr_55 + (2891336453u).xxxx);
    uint4 fxo_ssa_1333_0 = (uint4(fxo_expr_56.x, fxo_expr_56.x, fxo_expr_56.x, fxo_expr_56.x) >> ((28u).xxxx & 31u));
    uint4 fxo_expr_57 = uint4(fxo_expr_53.x, fxo_expr_53.x, fxo_expr_53.x, fxo_expr_53.x);
    int4 fxo_expr_58 = (fxo_expr_57 * (747796405u).xxxx);
    int4 fxo_expr_59 = (fxo_expr_58 + (2891336453u).xxxx);
    uint fxo_expr_60 = fxo_ssa_1333_0.y;
    uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
    uint4 fxo_expr_62 = (fxo_expr_61 + (4u).xxxx);
    uint4 fxo_ssa_1347_0 = (uint4(fxo_expr_59.x, fxo_expr_59.x, fxo_expr_59.x, fxo_expr_59.x) >> (uint4(asint(fxo_expr_62).y, asint(fxo_expr_62).y, asint(fxo_expr_62).y, asint(fxo_expr_62).y) & 31u));
    uint4 fxo_expr_63 = uint4(fxo_expr_53.x, fxo_expr_53.x, fxo_expr_53.x, fxo_expr_53.x);
    int4 fxo_expr_64 = (fxo_expr_63 * (747796405u).xxxx);
    int4 fxo_expr_65 = (fxo_expr_64 + (2891336453u).xxxx);
    uint4 fxo_expr_66 = uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x);
    uint fxo_expr_67 = fxo_ssa_1347_0.y;
    uint4 fxo_expr_68 = uint4(fxo_expr_67, fxo_expr_67, fxo_expr_67, fxo_expr_67);
    uint4 fxo_expr_69 = (asuint(fxo_expr_66) ^ asuint(fxo_expr_68));
    uint4 fxo_expr_70 = uint4(fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x);
    uint4 fxo_expr_71 = (fxo_expr_70 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_ssa_1369_0 = (uint4(fxo_expr_71.x, fxo_expr_71.x, fxo_expr_71.x, fxo_expr_71.x) >> ((22u).xxxx & 31u));
    uint4 fxo_expr_72 = uint4(fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x);
    uint4 fxo_expr_73 = (fxo_expr_72 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_expr_74 = uint4(fxo_expr_73.x, fxo_expr_73.x, fxo_expr_73.x, fxo_expr_73.x);
    uint fxo_expr_75 = fxo_ssa_1369_0.y;
    uint4 fxo_expr_76 = uint4(fxo_expr_75, fxo_expr_75, fxo_expr_75, fxo_expr_75);
    uint4 fxo_expr_77 = (asuint(fxo_expr_74) ^ asuint(fxo_expr_76));
    uint4 fxo_ssa_1383_0 = (uint4(fxo_expr_77.x, fxo_expr_77.x, fxo_expr_77.x, fxo_expr_77.x) >> ((9u).xxxx & 31u));
    uint fxo_expr_78 = fxo_ssa_1383_0.y;
    uint4 fxo_expr_79 = uint4(fxo_expr_78, fxo_expr_78, fxo_expr_78, fxo_expr_78);
    uint4 fxo_expr_80 = (fxo_expr_79 + (1065353216u).xxxx);
    precise float4 fxo_precise_1397 = (asfloat(uint4(asint(fxo_expr_80).y, asint(fxo_expr_80).y, asint(fxo_expr_80).y, asint(fxo_expr_80).y)) + (-1.0f).xxxx);
    uint4 fxo_ssa_1397_0 = asuint((fxo_precise_1397));
    uint fxo_expr_81 = asuint(fxo_ssa_1397_0).y;
    uint fxo_tmp_expr_s106 = asuint(fxo_tmp_ssa_s73).y;
    precise float4 fxo_precise_1404 = mad(asfloat(uint4(fxo_expr_81, fxo_expr_81, fxo_expr_81, fxo_expr_81)), asfloat(uint4(fxo_tmp_expr_s106, fxo_tmp_expr_s106, fxo_tmp_expr_s106, fxo_tmp_expr_s106)), float4(g_heightParams.x, g_heightParams.y, g_heightParams.z, g_heightParams.w).zzzz);
    o2.w = (fxo_precise_1404).w;
    uint4 fxo_expr_83 = uint4(fxo_expr_73.x, fxo_expr_73.x, fxo_expr_73.x, fxo_expr_73.x);
    uint fxo_expr_84 = fxo_ssa_1369_0.y;
    uint4 fxo_expr_85 = uint4(fxo_expr_84, fxo_expr_84, fxo_expr_84, fxo_expr_84);
    uint4 fxo_expr_86 = (asuint(fxo_expr_83) ^ asuint(fxo_expr_85));
    uint4 fxo_expr_87 = uint4(fxo_expr_86.x, fxo_expr_86.x, fxo_expr_86.x, fxo_expr_86.x);
    int4 fxo_expr_88 = (fxo_expr_87 * (747796405u).xxxx);
    int4 fxo_expr_89 = (fxo_expr_88 + (2891336453u).xxxx);
    uint4 fxo_ssa_1423_0 = (uint4(fxo_expr_89.x, fxo_expr_89.x, fxo_expr_89.x, fxo_expr_89.x) >> ((28u).xxxx & 31u));
    uint4 fxo_expr_90 = uint4(fxo_expr_86.x, fxo_expr_86.x, fxo_expr_86.x, fxo_expr_86.x);
    int4 fxo_expr_91 = (fxo_expr_90 * (747796405u).xxxx);
    int4 fxo_expr_92 = (fxo_expr_91 + (2891336453u).xxxx);
    uint fxo_expr_93 = fxo_ssa_1423_0.y;
    uint4 fxo_expr_94 = uint4(fxo_expr_93, fxo_expr_93, fxo_expr_93, fxo_expr_93);
    uint4 fxo_expr_95 = (fxo_expr_94 + (4u).xxxx);
    uint4 fxo_ssa_1437_0 = (uint4(fxo_expr_92.x, fxo_expr_92.x, fxo_expr_92.x, fxo_expr_92.x) >> (uint4(asint(fxo_expr_95).y, asint(fxo_expr_95).y, asint(fxo_expr_95).y, asint(fxo_expr_95).y) & 31u));
    uint4 fxo_expr_96 = uint4(fxo_expr_86.x, fxo_expr_86.x, fxo_expr_86.x, fxo_expr_86.x);
    int4 fxo_expr_97 = (fxo_expr_96 * (747796405u).xxxx);
    int4 fxo_expr_98 = (fxo_expr_97 + (2891336453u).xxxx);
    uint4 fxo_expr_99 = uint4(fxo_expr_98.x, fxo_expr_98.x, fxo_expr_98.x, fxo_expr_98.x);
    uint fxo_expr_100 = fxo_ssa_1437_0.y;
    uint4 fxo_expr_101 = uint4(fxo_expr_100, fxo_expr_100, fxo_expr_100, fxo_expr_100);
    uint4 fxo_expr_102 = (asuint(fxo_expr_99) ^ asuint(fxo_expr_101));
    uint4 fxo_expr_103 = uint4(fxo_expr_102.x, fxo_expr_102.x, fxo_expr_102.x, fxo_expr_102.x);
    uint4 fxo_expr_104 = (fxo_expr_103 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_ssa_1459_0 = (uint4(fxo_expr_104.x, fxo_expr_104.x, fxo_expr_104.x, fxo_expr_104.x) >> ((22u).xxxx & 31u));
    uint4 fxo_expr_105 = uint4(fxo_expr_102.x, fxo_expr_102.x, fxo_expr_102.x, fxo_expr_102.x);
    uint4 fxo_expr_106 = (fxo_expr_105 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_expr_107 = uint4(fxo_expr_106.x, fxo_expr_106.x, fxo_expr_106.x, fxo_expr_106.x);
    uint fxo_expr_108 = fxo_ssa_1459_0.y;
    uint4 fxo_expr_109 = uint4(fxo_expr_108, fxo_expr_108, fxo_expr_108, fxo_expr_108);
    uint4 fxo_expr_110 = (asuint(fxo_expr_107) ^ asuint(fxo_expr_109));
    uint4 fxo_ssa_1473_0 = (uint4(fxo_expr_110.x, fxo_expr_110.x, fxo_expr_110.x, fxo_expr_110.x) >> ((9u).xxxx & 31u));
    uint fxo_expr_111 = fxo_ssa_1473_0.x;
    uint4 fxo_expr_112 = uint4(fxo_expr_111, fxo_expr_111, fxo_expr_111, fxo_expr_111);
    uint4 fxo_expr_113 = (fxo_expr_112 + (1065353216u).xxxx);
    precise float4 fxo_precise_1487 = (asfloat(uint4(asint(fxo_expr_113).x, asint(fxo_expr_113).x, asint(fxo_expr_113).x, asint(fxo_expr_113).x)) + (-1.0f).xxxx);
    uint4 fxo_ssa_1487_0 = asuint((fxo_precise_1487));
    precise float4 fxo_tmp_precise_s133 = ((-float4(g_foamParams.x, g_foamParams.y, asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).xxxx) + float4(g_foamParams.x, g_foamParams.y, asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).yyyy);
    uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
    precise float4 fxo_precise_1504 = mad(asfloat(uint4(asuint(fxo_ssa_1487_0).x, asuint(fxo_ssa_1487_0).x, asuint(fxo_ssa_1487_0).x, asuint(fxo_ssa_1487_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).y)), float4(g_foamParams.x, g_foamParams.y, asfloat((g_lookAtAxis) ? 0xffffffffu : 0u), asfloat((g_useSizeOverlifetime) ? 0xffffffffu : 0u)).xxxx);
    o2.x = (fxo_precise_1504).x;
    precise float4 fxo_tmp_precise_s136 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
    precise float4 fxo_tmp_precise_s137 = mad(asfloat(uint4(r0.y, r0.y, r0.y, r0.y)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s136);
    precise float4 fxo_tmp_precise_s138 = mad(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s137);
    precise float4 fxo_tmp_precise_s139 = (fxo_tmp_precise_s138 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
    o0.xyzw = (fxo_tmp_precise_s139).xyzw;
    o2.yz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).yz;
    precise float4 fxo_tmp_precise_s140 = mad(asfloat(fxo_icb_0[asuint((asfloat(uint4(r1.x, r1.x, r1.x, r1.x))).x)]).xyxx, float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
    o1.xy = (fxo_tmp_precise_s140).xy;
    r0.x = asuint(fxo_ssa_1487_0).x;
    r1.y = asuint(fxo_tmp_ssa_s134).y;
    r1.z = asuint(fxo_ssa_1307_0).z;
    r2.xyzw = asuint(fxo_tmp_precise_s138).xyzw;
    o3.xyz = (asfloat(r0.yzwy)).xyz;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord2 = o1.z;
    output.color0 = o2.xyzw;
    output.texcoord1 = o3.xyz;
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

