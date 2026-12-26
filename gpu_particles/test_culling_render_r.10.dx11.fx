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
MeshParticleInstance g_meshParticlesInstancingStream[16];
float4 g_tintColor < bool exposed = true; string xyzName = "Color Tint"; string groupName = "Common"; string alphaMode = "Alpha"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);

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
struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord3 : TEXCOORD3;
    uint texcoord1 : TEXCOORD1;
    nointerpolation float4 texcoord2 : TEXCOORD2;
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

struct PS_OUTPUT_4
{
    float2 sv_target0 : SV_Target0;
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

    v0.x = asfloat(input.sv_vertexid0);

    uint4 fxo_tmp_ssa_s1 = asuint(((0.5f).xxxx));
    const uint4 fxo_dividend_71 = asuint(v0.xxxx);
    const uint4 fxo_divisor_71 = asuint((6u).xxxx);
    const uint4 fxo_safe_divisor_71 = max(fxo_divisor_71, 1u);
    uint4 fxo_ssa_80_0 = fxo_icb_0[asuint((asfloat(uint4((fxo_dividend_71 % fxo_divisor_71).x, (fxo_dividend_71 % fxo_divisor_71).x, (fxo_dividend_71 % fxo_divisor_71).x, (fxo_dividend_71 % fxo_divisor_71).x))).x)].xyxx;
    precise float4 fxo_precise_86 = (asfloat(uint4(fxo_ssa_80_0.x, fxo_ssa_80_0.y, fxo_tmp_ssa_s1.z, fxo_ssa_80_0.x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_ssa_86_0 = asuint((fxo_precise_86));
    uint4 fxo_ssa_96_0 = asuint((asfloat(g_lastAliveList[asuint(uint4((fxo_dividend_71 / fxo_divisor_71).x, (fxo_dividend_71 / fxo_divisor_71).x, (fxo_dividend_71 / fxo_divisor_71).x, (fxo_dividend_71 / fxo_divisor_71).x)).x]).xxxx.xxxx));
    precise float4 fxo_precise_107 = mad(asfloat(fxo_icb_0[asuint((asfloat(uint4((fxo_dividend_71 % fxo_divisor_71).x, (fxo_dividend_71 % fxo_divisor_71).x, (fxo_dividend_71 % fxo_divisor_71).x, (fxo_dividend_71 % fxo_divisor_71).x))).x)]).xyxx, float4(0.25f, -0.25f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
    o1.xy = (fxo_precise_107).xy;
    uint4 fxo_ssa_123_0 = (((uint4(fxo_ssa_96_0.w, fxo_ssa_96_0.w, fxo_ssa_96_0.w, fxo_ssa_96_0.w) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xyxx)));
    uint4 fxo_ssa_134_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_123_0.x, fxo_ssa_123_0.x, fxo_ssa_123_0.x, fxo_ssa_123_0.x)).x)).xxyz));
    uint4 fxo_ssa_143_0 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_ssa_123_0.y, fxo_ssa_123_0.y, fxo_ssa_123_0.y, fxo_ssa_123_0.y)).x)).xxxx));
    uint4 fxo_ssa_152_0 = (uint4(fxo_ssa_143_0.y, fxo_ssa_143_0.y, fxo_ssa_143_0.y, fxo_ssa_143_0.y) >> ((20u).xxxx & 31u));
    uint4 fxo_ssa_159_0 = asuint((float4(uint4(fxo_ssa_152_0.y, fxo_ssa_152_0.y, fxo_ssa_152_0.y, fxo_ssa_152_0.y))));
    precise float4 fxo_precise_164 = (asfloat(uint4(fxo_ssa_159_0.y, fxo_ssa_159_0.y, fxo_ssa_159_0.y, fxo_ssa_159_0.y)) * (0.024420027f).xxxx);
    uint4 fxo_ssa_164_0 = asuint((fxo_precise_164));
    uint fxo_expr_0 = asuint(fxo_ssa_164_0).y;
    o3.w = ((1.0f / asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)))).w;
    precise float4 fxo_precise_176 = (asfloat(uint4(fxo_ssa_134_0.z, fxo_ssa_134_0.z, fxo_ssa_134_0.z, fxo_ssa_134_0.z)) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx);
    uint4 fxo_ssa_176_0 = asuint((fxo_precise_176));
    precise float4 fxo_precise_184 = mad(asfloat(uint4(fxo_ssa_134_0.x, fxo_ssa_134_0.x, fxo_ssa_134_0.x, fxo_ssa_134_0.x)), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_176_0).x, asuint(fxo_ssa_176_0).y, asuint(fxo_ssa_176_0).z, asuint(fxo_ssa_176_0).x)));
    uint4 fxo_ssa_184_0 = asuint((fxo_precise_184));
    precise float4 fxo_precise_194 = mad(asfloat(uint4(fxo_ssa_134_0.w, fxo_ssa_134_0.w, fxo_ssa_134_0.w, fxo_ssa_134_0.w)), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_184_0).x, asuint(fxo_ssa_184_0).y, asuint(fxo_ssa_184_0).z, asuint(fxo_ssa_184_0).x)));
    uint4 fxo_ssa_194_0 = asuint((fxo_precise_194));
    r0.xyz = asuint(fxo_ssa_86_0).xyz;
    r0.w = fxo_ssa_96_0.w;
    r1.x = fxo_ssa_134_0.x;
    r1.y = asuint(fxo_ssa_164_0).y;
    r1.zw = fxo_ssa_134_0.zw;
    r2.xyz = asuint(fxo_ssa_194_0).xyz;
    o3.xyz = (asfloat(r1.xzwx)).xyz;
    precise float4 fxo_tmp_precise_s2 = (asfloat(r2.xyzx) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyzx);
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    uint4 fxo_tmp_ssa_s4 = (((r0.wwww * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
    r1.xyz = asuint(fxo_tmp_ssa_s3).xyz;
    r1.w = fxo_tmp_ssa_s4.w;
    o2.x = (asfloat(r0.wwww)).x;
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particlesStatic.Load4(asuint(r1.wwww).x)).xxxx));
    precise float4 fxo_tmp_precise_s6 = mad(asfloat(uint4(r0.x, r0.y, r0.z, r0.x)), asfloat(uint4(fxo_tmp_ssa_s5.w, fxo_tmp_ssa_s5.w, fxo_tmp_ssa_s5.w, fxo_tmp_ssa_s5.w)), asfloat(r1.xyzx));
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint fxo_tmp_expr_s8 = asuint(fxo_tmp_ssa_s7).y;
    precise float4 fxo_tmp_precise_s9 = (asfloat(uint4(fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8, fxo_tmp_expr_s8)) * float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]));
    uint fxo_tmp_expr_s10 = asuint(fxo_tmp_ssa_s7).x;
    precise float4 fxo_tmp_precise_s11 = mad(asfloat(uint4(fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10)), float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]), fxo_tmp_precise_s9);
    uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s7).z;
    precise float4 fxo_tmp_precise_s13 = mad(asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)), float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]), fxo_tmp_precise_s11);
    r0.xyz = asuint(fxo_tmp_ssa_s7).xyz;
    r0.w = fxo_tmp_ssa_s5.w;
    r1.xyzw = asuint(fxo_tmp_precise_s13).xyzw;
    o1.z = (asfloat(r0.zzzz)).z;
    precise float4 fxo_tmp_precise_s14 = (asfloat(r1) + float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]));
    o0.xyzw = (fxo_tmp_precise_s14).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord3 = o1.z;
    output.texcoord1 = asuint(o2.x);
    output.texcoord2 = o3.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    if (g_tintColor.w - 0.00001 < 0.0)
    {
        discard;
    }
    uint value = asuint(input.texcoord2.w) * 0x2c9277b5u + 0xac564b05u;
    uint value1 = (value ^ value >> (value >> 28u) + 4u) * 0x108ef2d9u;
    uint value2 = value1 ^ value1 >> 22u;
    uint value3 = value2 >> 24u;
    float sum = (log2(max(input.texcoord3, 0.1) * 10.0) * 0.15051499 - 1.0) * 0.5 + 0.5;
    float ratio = rcp(sum * sum * 10.0 + 1.0);
    float product = ratio * g_tintColor.w;
    output.sv_target0 = float4(ratio * (float(value3) * 0.003921569), ratio
        * (float2(value2 >> uint2(16u, 8u) & 255u) * 0.003921569), product);
    output.sv_target1 = float2(-(log2(1.0 - min(g_tintColor.w, 0.9980469)) * 0.6931472), product);
    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    uint value = asuint(input.texcoord2.w) * 0x2c9277b5u + 0xac564b05u;
    uint value1 = (value ^ value >> (value >> 28u) + 4u) * 0x108ef2d9u;
    uint value2 = value1 ^ value1 >> 22u;
    uint value3 = value2 >> 24u;
    float2 product = rcp(g_DRRParams.xy) * (input.sv_position0.xy * g_screen.zw);
    float value4 = max(g_tintColor.w, 0.0);
    if (value4 - 0.00001 < 0.0)
    {
        discard;
    }
    float4 opticalDepthSample = g_opticalDepth.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, 0.0);
    float value9;
    if (opticalDepthSample.x != 0.0)
    {
        float sum = log2(max(input.texcoord3, 0.1) * 10.0) * 0.15051499 - 1.0;
        float4 blended = lerp(g_moments.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product, 0.0)
            / max(opticalDepthSample.x, 0.001), float4(0.0, 0.0675, 0.0, 0.0675), 0.01);
        float3 sum1 = blended.zyw - blended.xxy * blended.yxy;
        float ratio = 1.0 / sum1.y;
        float product1 = ratio * sum1.x;
        float sum2 = sum - blended.x;
        float product2 = sum1.y / dot(float2(-sum1.x, sum1.z), sum1.xy) * (sum * sum - (product1 * sum2 + blended.y));
        float sum3 = sum2 * ratio - product1 * product2;
        float ratio1 = sum3 / product2;
        float product3 = ratio1 * -0.5;
        float value5 = sqrt(max(product3 * product3 - (1.0 - dot(float2(sum3, product2), blended.xy)) / product2, 0.0));
        float product4 = ratio1 * -0.5;
        float sum4 = product4 - value5;
        float sum5 = product4 + value5;
        bool condition = sum5 < sum;
        bool condition1 = sum4 < sum;
        float value6 = condition ? sum4 : condition1 ? sum : 0.0;
        int value7 = condition ? 1065353216 : condition1 && false ? -1 : 0;
        float value8 = condition ? 1.0 : condition1 ? 1.0 : 0.0;
        float sum6 = value6 * sum5 + blended.y - blended.x * (sum5 + value6);
        float product5 = (sum - sum4) * (sum5 - (condition ? sum : condition1 ? sum4 : 0.0));
        value9 = min(exp2(opticalDepthSample.x * -saturate(value8 * (sum6 / product5) + asfloat(value7)) * 1.442695),
            1.0);
    }
    else
    {
        value9 = 1.0;
    }
    float product6 = value9 * value4;
    output.sv_target0 = float4(value9 * (float(value3) * 0.003921569), value9
        * (float2(value2 >> uint2(16u, 8u) & 255u) * 0.003921569), product6);
    output.sv_target1 = float2(-(log2(1.0 - min(value4, 0.9980469)) * 0.6931472), product6);
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float value = max(g_tintColor.w, 0.0);
    if (value - 0.00001 < 0.0)
    {
        discard;
    }
    float product = log2(1.0 - min(value, 0.9980469)) * 0.6931472;
    float sum = log2(max(input.texcoord3, 0.1) * 10.0) * 0.15051499 - 1.0;
    float product1 = sum * sum;
    output.sv_target0 = float4(-product * sum, -product * product1, -product * (sum * product1), -product
        * (product1 * product1));
    output.sv_target1 = -product;
    output.sv_target2 = 1.0;
    return output;
}

PS_OUTPUT_2 fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT_2 output;
    uint value = asuint(input.texcoord2.w) * 0x2c9277b5u + 0xac564b05u;
    uint value1 = (value ^ value >> (value >> 28u) + 4u) * 0x108ef2d9u;
    uint value2 = value1 ^ value1 >> 22u;
    output.sv_target0 = float4(0.25, 0.15, 0.0, 0.015686275);
    output.sv_target1 = float4(normalize(g_viewMat[2].xyz) * 0.5 + 0.5, 0.0);
    output.sv_target2 = float4(float(value2 >> 24u) * 0.003921569, float2(value2 >> uint2(16u, 8u) & 255u)
        * 0.003921569, 0.0);
    output.sv_target3 = 0.0;
    output.sv_target4 = 0.0;
    return output;
}

PS_OUTPUT_3 fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT_3 output;
    uint value = asuint(input.texcoord2.w) * 0x2c9277b5u + 0xac564b05u;
    uint value1 = (value ^ value >> (value >> 28u) + 4u) * 0x108ef2d9u;
    uint value2 = value1 ^ value1 >> 22u;
    output.sv_target0 = float4(float(value2 >> 24u) * 0.003921569, float2(value2 >> uint2(16u, 8u) & 255u)
        * 0.003921569, g_tintColor.w);
    return output;
}

PS_OUTPUT_4 fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT_4 output;
    float sum = (log2(max(input.texcoord3, 0.1) * 10.0) * 0.15051499 - 1.0) * 0.5 + 0.5;
    float product = log2(1.0 - min(max(g_tintColor.w, 0.0), 0.9980469)) * 0.6931472;
    bool condition = g_tintColor.w >= 0.00001;
    output.sv_target0 = float2(condition ? -product : 0.0, condition ? rcp(sum * sum * 10.0 + 1.0) * -product : 0.0);
    return output;
}

technique PARTICLE_COLOR_LOW < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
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

technique PARTICLE_OIT_COLOR < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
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
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 11;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry2();
    }
}

technique PARTICLE_OIT_TRANSMITTANCE < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = RED;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry3();
    }
}

technique PARTICLE_OPAQUE < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 25; >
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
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
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique PARTICLE_SEMITRANSPARENT < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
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
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry5();
    }
}

technique PARTICLE_TRANSMITTANCE_LOW < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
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

