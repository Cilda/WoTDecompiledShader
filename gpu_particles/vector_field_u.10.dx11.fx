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

ubuffer WindSamplingParams
{
    float4 g_worldCenter;
    float4 g_worldCorner;
    float4 g_worldBounds;
    float4 g_worldBoundsInv;
    uint4 g_windMapDimensions;
    int4 g_cameraShift;
    float g_windDeltaTime;
    float g_windGrassInfluence;
    float g_windPadding2;
    float g_windPadding3;
};

ubuffer GPUParticlesPerInstance
{
    float4 g_fieldOffset < bool exposed = true; string groupName = "Field"; string xyzName = "Field offset"; >;
    float4 g_fieldOffsetDest < bool exposed = true; string groupName = "Field"; string xyzName = "Field offset dest"; string wName = "Transition Duration"; >;
    float4 g_fieldExtends < bool exposed = true; string groupName = "Field"; string xyzName = "Field size"; > = float4(1.0, 1.0, 1.0, 0.0);
    float4 g_fieldExtendsMax < bool exposed = true; string groupName = "Field"; string xyzName = "Field size max"; > = float4(1.0, 1.0, 1.0, 0.0);
    float4 g_fieldParams < bool exposed = true; string groupName = "Field"; string xyName = "Force multiplier"; string zName = "Tile field"; string zControl = "CheckBox"; string wName = "Affect direction"; string wControl = "CheckBox"; > = float4(1.0, 1.0, 0.0, 1.0);
    bool g_useFieldAffectionTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for vector field affection"; string control = "CheckBox"; >;
    float g_fieldAffectionOverLifetime < string groupName = "Curves & gradients"; string name = "Vector field affection coefficient"; bool curveSlice = true; string curveSwitch = "g_useFieldAffectionTimeline"; >;
    float4 g_forceMultiplier < bool exposed = true; string groupName = "Wind"; string xyName = "Direction multiplier from/to"; string zwName = "Wind muiltiplier from/to"; > = float4(1.0, 1.0, 1.0, 1.0);
    bool g_sizeParametrization < bool exposed = true; string groupName = "Field"; string name = "Field size parametrization"; string control = "CheckBox"; >;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;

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
selection bool g_localSpaceParticles = false : [true, false];
selection bool g_injectWind < bool exposed = true; string groupName = "Wind"; string name = "Enable"; > = false : [true, false];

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
Texture3D g_windMap;
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_emiterModelMatrices;
StructuredBuffer g_emiterInvModelMatrices;
Texture3D g_vectorField < bool exposed = true; string groupName = "Field"; string name = "Vector field"; >;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWTexture3D<int> g_windInputXRW;
RWTexture3D<int> g_windInputYRW;
RWTexture3D<int> g_windInputZRW;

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
[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool InjectWind, uniform bool LocalSpaceParticles)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    if (InjectWind == true) {
        uint4 r8 = 0u;
        if (LocalSpaceParticles == true) {
            uint4 r9 = 0u;
            uint4 r10 = 0u;

            uint4 fxo_tmp_ssa_s1 = (((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) * (32u).xxxx) + (4u).xxxx));
            uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
            r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
            if (asuint((r0.xxxx).x) != 0u) {
                return;
            }
            uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
            uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
            uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
            uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxxx));
            uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xyzx));
            uint4 fxo_tmp_ssa_s8 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
            uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)).x)).xxxx));
            uint4 fxo_tmp_ssa_s10 = asuint((float4(asuint(float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).wwww))));
            precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y)) * float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).yyyy);
            uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
            uint fxo_tmp_expr_s13 = asuint(fxo_tmp_ssa_s12).y;
            uint4 fxo_tmp_ssa_s14 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13)) : float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz));
            r0.x = fxo_tmp_ssa_s3.x;
            r0.yzw = fxo_tmp_ssa_s4.yzw;
            r1.xyz = fxo_tmp_ssa_s5.xyz;
            r1.w = fxo_tmp_ssa_s6.w;
            r2.xyz = fxo_tmp_ssa_s7.xyz;
            r2.w = fxo_tmp_ssa_s8.w;
            r3.x = fxo_tmp_ssa_s9.x;
            r3.y = fxo_tmp_ssa_s14.y;
            r3.z = ((r1.wwww & (1048575u).xxxx)).z;
            uint4 fxo_tmp_ssa_s15 = asuint((float4(r3.zzzz)));
            r3.z = fxo_tmp_ssa_s15.z;
            r3.w = (r1.wwww >> ((20u).xxxx & 31u)).w;
            uint4 fxo_tmp_ssa_s16 = asuint((float4(r3.wwww)));
            precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(r3.z, r3.z, r3.z, fxo_tmp_ssa_s16.w)) * float4(0.0f, 0.0f, 9.5367526e-05f, 0.00024420026f));
            uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
            uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s18).w;
            precise float4 fxo_tmp_precise_s20 = (asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)) * (100.0f).xxxx);
            uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
            uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s18).z;
            uint fxo_tmp_expr_s23 = asuint(fxo_tmp_ssa_s21).w;
            precise float4 fxo_tmp_precise_s24 = ((-asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22))) + asfloat(uint4(fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23)));
            uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
            r3.z = asuint(fxo_tmp_ssa_s18).z;
            r3.w = asuint(fxo_tmp_ssa_s21).w;
            r4.x = asuint(fxo_tmp_ssa_s25).x;
            if (asuint((asuint(float4(asfloat((g_useFieldAffectionTimeline) ? 0xffffffffu : 0u), g_fieldAffectionOverLifetime, 0.0f, 0.0f).xxxx)).x) != 0u) {
                r3.w = asuint(((1.0f / asfloat(r3.wwww)))).w;
                precise float4 fxo_tmp_precise_s114 = saturate((asfloat(r3.wwww) * asfloat(r3.zzzz)));
                uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
                r3.z = fxo_tmp_ssa_s115.z;
                precise float4 fxo_tmp_precise_s116 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
                r3.z = fxo_tmp_ssa_s117.z;
                precise float4 fxo_tmp_precise_s118 = mad(asfloat(r3.zzzz), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
                r5.x = fxo_tmp_ssa_s119.x;
                r5.y = asuint(((0.5f).xxxx)).y;
                r5.z = asuint((float4(asfloat((g_useFieldAffectionTimeline) ? 0xffffffffu : 0u), g_fieldAffectionOverLifetime, 0.0f, 0.0f).yyyy)).z;
                r3.z = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yzxw)).z;
            }
            else {
                r3.z = asuint(((1.0f).xxxx)).z;
            }
            r3.w = asuint(((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r4.y = (r3.wwww >> ((28u).xxxx & 31u)).y;
            r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
            r4.y = (r3.wwww >> (r4.yyyy & 31u)).y;
            uint4 fxo_tmp_expr_s26 = (asuint(r3.wwww) ^ asuint(r4.yyyy));
            r3.w = (uint4(fxo_tmp_expr_s26.w, fxo_tmp_expr_s26.w, fxo_tmp_expr_s26.w, fxo_tmp_expr_s26.w) * asuint((5.638329e-29f).xxxx)).w;
            r4.y = (r3.wwww >> ((22u).xxxx & 31u)).y;
            r5.x = (asuint(r3.wwww) ^ asuint(r4.yyyy)).x;
            r3.w = (r5.xxxx >> ((9u).xxxx & 31u)).w;
            r3.w = (asint((r3.wwww + (1065353216u).xxxx))).w;
            precise float4 fxo_tmp_precise_s27 = (asfloat(r3.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
            precise float4 fxo_tmp_expr_s29 = float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w);
            precise float4 fxo_tmp_precise_s30 = ((-fxo_tmp_expr_s29.xxxx) + fxo_tmp_expr_s29.yyyy);
            uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
            uint fxo_tmp_expr_s32 = asuint(fxo_tmp_ssa_s28).w;
            uint fxo_tmp_expr_s33 = asuint(fxo_tmp_ssa_s31).y;
            precise float4 fxo_tmp_precise_s34 = (asfloat(uint4(fxo_tmp_expr_s32, fxo_tmp_expr_s32, fxo_tmp_expr_s32, fxo_tmp_expr_s32)) * asfloat(uint4(fxo_tmp_expr_s33, fxo_tmp_expr_s33, fxo_tmp_expr_s33, fxo_tmp_expr_s33)));
            uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
            uint fxo_tmp_expr_s36 = asuint(fxo_tmp_ssa_s35).w;
            precise float4 fxo_tmp_precise_s37 = (asfloat(uint4(fxo_tmp_expr_s36, fxo_tmp_expr_s36, fxo_tmp_expr_s36, fxo_tmp_expr_s36)) + float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).xxxx);
            uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
            uint fxo_tmp_expr_s39 = asuint(fxo_tmp_ssa_s38).w;
            precise float4 fxo_tmp_precise_s40 = (asfloat(uint4(fxo_tmp_expr_s39, fxo_tmp_expr_s39, fxo_tmp_expr_s39, fxo_tmp_expr_s39)) * asfloat(uint4(r3.z, r3.z, r3.z, r3.z)));
            uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
            uint4 fxo_tmp_ssa_s42 = asuint((asuint(float4(asfloat((g_sizeParametrization) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(uint4(r3.x, r3.x, r3.x, r3.x)) : (1.0f).xxxx));
            uint4 fxo_tmp_ssa_s43 = asuint((max(float4(g_fieldOffsetDest.x, g_fieldOffsetDest.y, g_fieldOffsetDest.z, g_fieldOffsetDest.w).wwww, (0.001f).xxxx)));
            uint4 fxo_tmp_ssa_s44 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s43.z, fxo_tmp_ssa_s43.z, fxo_tmp_ssa_s43.z, fxo_tmp_ssa_s43.z)))));
            precise float4 fxo_tmp_precise_s45 = saturate((asfloat(uint4(fxo_tmp_ssa_s44.z, fxo_tmp_ssa_s44.z, fxo_tmp_ssa_s44.z, fxo_tmp_ssa_s44.z)) * asfloat(uint4(r4.x, r4.x, r4.x, r4.x))));
            uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
            precise float4 fxo_tmp_precise_s47 = ((-float4(g_fieldOffset.x, g_fieldOffset.y, g_fieldOffset.z, g_fieldOffset.w).xyzx) + float4(g_fieldOffsetDest.x, g_fieldOffsetDest.y, g_fieldOffsetDest.z, g_fieldOffsetDest.w).xyzx);
            uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
            precise float4 fxo_tmp_precise_s49 = (asfloat(uint4(fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).x)));
            uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
            precise float4 fxo_tmp_precise_s51 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).z, asuint(fxo_tmp_ssa_s48).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s50).z, asuint(fxo_tmp_ssa_s50).z, asuint(fxo_tmp_ssa_s50).z, asuint(fxo_tmp_ssa_s50).z)), float4(g_fieldOffset.x, g_fieldOffset.y, g_fieldOffset.z, g_fieldOffset.w).xyzx);
            uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));
            precise float4 fxo_tmp_precise_s53 = ((-float4(g_fieldExtends.x, g_fieldExtends.y, g_fieldExtends.z, g_fieldExtends.w).xyzx) + float4(g_fieldExtendsMax.x, g_fieldExtendsMax.y, g_fieldExtendsMax.z, g_fieldExtendsMax.w).xyzx);
            uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
            precise float4 fxo_tmp_precise_s55 = (asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).z)));
            uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
            precise float4 fxo_tmp_precise_s57 = (asfloat(uint4(asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).w)) + float4(g_fieldExtends.x, g_fieldExtends.y, g_fieldExtends.z, g_fieldExtends.w).xxyz);
            uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
            precise float4 fxo_tmp_precise_s59 = (asfloat(uint4(fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.y)) * (2.0f).xxxx);
            uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
            precise float4 fxo_tmp_precise_s61 = (asfloat(uint4(asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).z, asuint(fxo_tmp_ssa_s58).w, asuint(fxo_tmp_ssa_s58).x)));
            uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
            precise float4 fxo_tmp_precise_s63 = (asfloat(r1.xyzx) + (-asfloat(uint4(asuint(fxo_tmp_ssa_s52).x, asuint(fxo_tmp_ssa_s52).y, asuint(fxo_tmp_ssa_s52).z, asuint(fxo_tmp_ssa_s52).x))));
            uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
            precise float4 fxo_tmp_precise_s65 = (asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).z, asuint(fxo_tmp_ssa_s64).x)) / asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).x)));
            uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
            uint4 fxo_tmp_expr_s67 = asuint(fxo_tmp_ssa_s66);
            uint4 fxo_tmp_expr_s68 = uint4(fxo_tmp_expr_s67.x, fxo_tmp_expr_s67.y, fxo_tmp_expr_s67.z, fxo_tmp_expr_s67.x);
            uint4 fxo_tmp_ssa_s69 = asuint((frac(abs(asfloat(uint4(asuint(fxo_tmp_ssa_s66).x, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).z, asuint(fxo_tmp_ssa_s66).x))))));
            float4 fxo_tmp_expr_s70 = asfloat(fxo_tmp_expr_s68);
            bool4 fxo_tmp_expr_s71 = (fxo_tmp_expr_s70 >= (-fxo_tmp_expr_s70));
            float4 fxo_tmp_expr_s72 = asfloat((fxo_tmp_expr_s71) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s73 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s72).x, asuint(fxo_tmp_expr_s72).y, asuint(fxo_tmp_expr_s72).z, asuint(fxo_tmp_expr_s72).x))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.z, fxo_tmp_ssa_s69.x)) : (-asfloat(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.z, fxo_tmp_ssa_s69.x)))));
            precise float4 fxo_tmp_precise_s74 = (asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).x)) * asfloat(uint4(fxo_tmp_ssa_s73.x, fxo_tmp_ssa_s73.y, fxo_tmp_ssa_s73.z, fxo_tmp_ssa_s73.x)));
            uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
            float4 fxo_tmp_expr_s76 = float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w);
            bool4 fxo_tmp_expr_s77 = (float4(0.0f, 0.0f, 0.0f, 0.0f) != fxo_tmp_expr_s76.zzzz);
            float4 fxo_tmp_expr_s78 = asfloat((fxo_tmp_expr_s77) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s79 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s78).w, asuint(fxo_tmp_expr_s78).w, asuint(fxo_tmp_expr_s78).w, asuint(fxo_tmp_expr_s78).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s75).x, asuint(fxo_tmp_ssa_s75).y, asuint(fxo_tmp_ssa_s75).z, asuint(fxo_tmp_ssa_s75).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).z, asuint(fxo_tmp_ssa_s64).x))));
            uint4 fxo_tmp_ssa_s80 = asuint(((1.0f / asfloat(uint4(asuint(fxo_tmp_ssa_s62).x, asuint(fxo_tmp_ssa_s62).y, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).x)))));
            precise float4 fxo_tmp_precise_s81 = mad(asfloat(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.y, fxo_tmp_ssa_s79.z, fxo_tmp_ssa_s79.x)), asfloat(uint4(fxo_tmp_ssa_s80.x, fxo_tmp_ssa_s80.y, fxo_tmp_ssa_s80.z, fxo_tmp_ssa_s80.x)), float4(0.5f, 0.5f, 0.5f, 0.0f));
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
            r3.w = asuint(fxo_tmp_ssa_s41).w;
            r4.xyz = asuint(fxo_tmp_ssa_s82).xyz;
            r4.w = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).zzzz)) ? 0xffffffffu : 0u)).w;
            r6.xyz = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s82).x, asuint(fxo_tmp_ssa_s82).y, asuint(fxo_tmp_ssa_s82).z, asuint(fxo_tmp_ssa_s82).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).xyz;
            r7.xyz = asuint(fxo_tmp_ssa_s75).xyz;
            r8.xyz = asuint(asfloat(((asfloat(fxo_tmp_expr_s68) >= (-asfloat(fxo_tmp_expr_s68)))) ? 0xffffffffu : 0u)).xyz;
            r4.w = ((r6.yyyy & r6.xxxx)).w;
            r4.w = ((r6.zzzz & r4.wwww)).w;
            r6.xyz = asuint(asfloat(((float4(1.0f, 1.0f, 1.0f, 0.0f) >= asfloat(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
            r5.z = ((r6.yyyy & r6.xxxx)).z;
            r5.z = ((r6.zzzz & r5.zzzz)).z;
            r4.w = ((r4.wwww & r5.zzzz)).w;
            uint4 fxo_tmp_ssa_s83 = asuint((g_vectorField.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw));
            r4.xyz = fxo_tmp_ssa_s83.xyz;
            r4.xyz = ((r4.xyzx & r4.wwww)).xyz;
            precise float4 fxo_tmp_precise_s84 = (asfloat(r3.yyyy) * asfloat(r4.xyzx));
            uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
            precise float4 fxo_tmp_precise_s86 = (asfloat(r3.wwww) * asfloat(uint4(asuint(fxo_tmp_ssa_s85).x, asuint(fxo_tmp_ssa_s85).y, asuint(fxo_tmp_ssa_s85).z, asuint(fxo_tmp_ssa_s85).x)));
            uint4 fxo_tmp_ssa_s87 = asuint((fxo_tmp_precise_s86));
            precise float4 fxo_tmp_precise_s88 = ((-float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).wwww) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
            precise float4 fxo_tmp_precise_s90 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s87).x, asuint(fxo_tmp_ssa_s87).y, asuint(fxo_tmp_ssa_s87).z, asuint(fxo_tmp_ssa_s87).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).w, asuint(fxo_tmp_ssa_s89).w)), asfloat(r1.xyzx));
            uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
            precise float4 fxo_tmp_precise_s92 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s87).x, asuint(fxo_tmp_ssa_s87).y, asuint(fxo_tmp_ssa_s87).z, asuint(fxo_tmp_ssa_s87).x)), float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).wwww, asfloat(r2.xyzx));
            uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
            uint4 fxo_tmp_ssa_s94 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).yyyy)))) ? 0xffffffffu : 0u)));
            uint4 fxo_tmp_ssa_s95 = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).yyyy)));
            uint4 fxo_tmp_ssa_s96 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x)).x)).xxxx));
            r0.x = fxo_tmp_ssa_s96.x;
            r1.xyz = asuint(fxo_tmp_ssa_s93).xyz;
            r2.x = fxo_tmp_ssa_s94.x;
            r3.w = asuint(fxo_tmp_ssa_s89).w;
            r4.xyz = asuint(fxo_tmp_ssa_s85).xyz;
            r6.xyz = asuint(fxo_tmp_ssa_s87).xyz;
            r7.xyz = asuint(fxo_tmp_ssa_s91).xyz;
            r0.x = ((r0.xxxx & r2.xxxx)).x;
            uint4 fxo_tmp_ssa_s97 = asuint((asfloat(uint4(g_emiterModelMatrices[asuint(uint4((r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_emiterModelMatrices[asuint(uint4((r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_emiterModelMatrices[asuint(uint4((r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_emiterModelMatrices[asuint(uint4((r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x, (r0.xxxx * asuint((asfloat(3u)).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
            uint4 fxo_tmp_ssa_s98 = asuint((asfloat(uint4(g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
            uint4 fxo_tmp_ssa_s99 = asuint((asfloat(uint4(g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_emiterModelMatrices[asuint(uint4(((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((r0.xxxx * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
            uint4 fxo_tmp_ssa_s100 = asuint(((1.0f).xxxx));
            uint4 fxo_tmp_expr_s101 = uint4(r7.x, r7.y, r7.z, fxo_tmp_ssa_s100.w);
            precise float4 fxo_tmp_expr_s102 = dot(asfloat(fxo_tmp_ssa_s97).xyzw, asfloat(fxo_tmp_expr_s101).xyzw).xxxx;
            precise float4 fxo_tmp_precise_s103 = (asfloat(uint4(asuint(fxo_tmp_expr_s102).x, asuint(dot(asfloat(fxo_tmp_ssa_s98).xyzw, asfloat(fxo_tmp_expr_s101).xyzw).xxxx).y, asuint(dot(asfloat(fxo_tmp_ssa_s99).xyzw, asfloat(fxo_tmp_expr_s101).xyzw).xxxx).z, asuint(fxo_tmp_expr_s102).x)) + (-float4(g_worldCorner.x, g_worldCorner.y, g_worldCorner.z, g_worldCorner.w).xyzx));
            uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
            precise float4 fxo_tmp_precise_s105 = (asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).z, asuint(fxo_tmp_ssa_s104).x)) + (-float4(g_worldCenter.x, g_worldCenter.y, g_worldCenter.z, g_worldCenter.w).xyzx));
            uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
            precise float4 fxo_tmp_precise_s107 = (asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)) * float4(g_worldBoundsInv.x, g_worldBoundsInv.y, g_worldBoundsInv.z, g_worldBoundsInv.w).xyzx);
            uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
            uint4 fxo_tmp_ssa_s109 = asuint((float4(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx))));
            precise float4 fxo_tmp_precise_s110 = (asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x)) * asfloat(uint4(fxo_tmp_ssa_s109.x, fxo_tmp_ssa_s109.y, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.x)));
            uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
            uint4 fxo_tmp_ssa_s112 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s111).x, asuint(fxo_tmp_ssa_s111).y, asuint(fxo_tmp_ssa_s111).z, asuint(fxo_tmp_ssa_s111).x))))));
            r2.xyz = fxo_tmp_ssa_s112.xyz;
            r6.xyzw = fxo_tmp_ssa_s97.xyzw;
            r7.w = fxo_tmp_ssa_s100.w;
            r8.xyzw = fxo_tmp_ssa_s98.xyzw;
            r9.xyzw = fxo_tmp_ssa_s99.xyzw;
            r10.xyz = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s112.x, fxo_tmp_ssa_s112.y, fxo_tmp_ssa_s112.z, fxo_tmp_ssa_s112.x)) >= asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)).xyz;
            r0.x = ((r10.yyyy & r10.xxxx)).x;
            r0.x = ((r10.zzzz & r0.xxxx)).x;
            uint4 fxo_tmp_ssa_s113 = asuint((asfloat(((asint(r2.xyzx) < asint(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx)))) ? 0xffffffffu : 0u)));
            r10.xyz = fxo_tmp_ssa_s113.xyz;
            r3.w = ((r10.yyyy & r10.xxxx)).w;
            r3.w = ((r10.zzzz & r3.wwww)).w;
            r0.x = ((r0.xxxx & r3.wwww)).x;
            if (asuint((r0.xxxx).x) != 0u) {
                r5.y = (asint((r5.xxxx + (1u).xxxx))).y;
                r5.xy = (((r5.xyxx * uint4(1664525u, 1664525u, 0u, 0u)) + uint4(1013904223u, 1013904223u, 0u, 0u))).xy;
                r10.x = (((r5.yyyy * (1664525u).xxxx) + r5.xxxx)).x;
                r10.y = (((r10.xxxx * (1664525u).xxxx) + r5.yyyy)).y;
                r5.xy = (r10.xyxx >> (uint4(16u, 16u, 0u, 0u) & 31u)).xy;
                r5.xy = ((uint4)((asuint(r5.xyxx) ^ asuint(r10.xyxx)))).xy;
                r10.x = (((r5.yyyy * (1664525u).xxxx) + r5.xxxx)).x;
                r10.y = (((r10.xxxx * (1664525u).xxxx) + r5.yyyy)).y;
                r5.xy = (r10.xyxx >> (uint4(16u, 16u, 0u, 0u) & 31u)).xy;
                r5.xy = ((uint4)((asuint(r5.xyxx) ^ asuint(r10.xyxx)))).xy;
                r5.xy = (r5.xyxx >> (uint4(9u, 9u, 0u, 0u) & 31u)).xy;
                r5.xy = (asint((r5.xyxx + uint4(1065353216u, 1065353216u, 0u, 0u)))).xy;
                precise float4 fxo_tmp_precise_s120 = (asfloat(r5.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s121 = asuint((fxo_tmp_precise_s120));
                r5.xy = fxo_tmp_ssa_s121.xy;
                precise float4 fxo_tmp_expr_s122 = float4(g_forceMultiplier.x, g_forceMultiplier.y, g_forceMultiplier.z, g_forceMultiplier.w);
                precise float4 fxo_tmp_precise_s123 = ((-fxo_tmp_expr_s122.xxxz) + fxo_tmp_expr_s122.yyyw);
                uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
                r5.zw = fxo_tmp_ssa_s124.zw;
                precise float4 fxo_tmp_precise_s125 = (asfloat(r5.zwzz) * asfloat(r5.xyxx));
                uint4 fxo_tmp_ssa_s126 = asuint((fxo_tmp_precise_s125));
                r5.xy = fxo_tmp_ssa_s126.xy;
                precise float4 fxo_tmp_precise_s127 = (asfloat(r5.xyxx) + float4(g_forceMultiplier.x, g_forceMultiplier.y, g_forceMultiplier.z, g_forceMultiplier.w).xzxx);
                uint4 fxo_tmp_ssa_s128 = asuint((fxo_tmp_precise_s127));
                r5.xy = fxo_tmp_ssa_s128.xy;
                precise float4 fxo_tmp_precise_s129 = (asfloat(r3.yyyy) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
                r0.x = fxo_tmp_ssa_s130.x;
                precise float4 fxo_tmp_precise_s131 = (asfloat(r3.zzzz) * asfloat(r5.yyyy));
                uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
                r3.y = fxo_tmp_ssa_s132.y;
                precise float4 fxo_tmp_precise_s133 = (asfloat(r3.yyyy) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
                r3.yzw = fxo_tmp_ssa_s134.yzw;
                precise float4 fxo_tmp_precise_s135 = (asfloat(r0.xxxx) * asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
                r4.xyz = fxo_tmp_ssa_s136.xyz;
                precise float4 fxo_tmp_precise_s137 = (asfloat(r3.yyzw) + asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s138 = asuint((fxo_tmp_precise_s137));
                r3.yzw = fxo_tmp_ssa_s138.yzw;
                r0.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r3.yzwy).xyz).xxxx)).x;
                r4.x = asuint((dot(asfloat(r8.xyzx).xyz, asfloat(r3.yzwy).xyz).xxxx)).x;
                r3.y = asuint((dot(asfloat(r9.xyzx).xyz, asfloat(r3.yzwy).xyz).xxxx)).y;
                precise float4 fxo_tmp_precise_s139 = (asfloat(r0.xxxx) * (4096.0f).xxxx);
                uint4 fxo_tmp_ssa_s140 = asuint((fxo_tmp_precise_s139));
                r0.x = fxo_tmp_ssa_s140.x;
                r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                InterlockedAdd(g_windInputXRW[asuint(r2.xyzx).xyz], asint(asuint(r0.xxxx)).x);
                precise float4 fxo_tmp_precise_s141 = (asfloat(r4.xxxx) * (4096.0f).xxxx);
                uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
                r0.x = fxo_tmp_ssa_s142.x;
                r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                InterlockedAdd(g_windInputYRW[asuint(r2.xyzx).xyz], asint(asuint(r0.xxxx)).x);
                precise float4 fxo_tmp_precise_s143 = (asfloat(r3.yyyy) * (4096.0f).xxxx);
                uint4 fxo_tmp_ssa_s144 = asuint((fxo_tmp_precise_s143));
                r0.x = fxo_tmp_ssa_s144.x;
                r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
                InterlockedAdd(g_windInputZRW[asuint(r2.xyzx).xyz], asint(asuint(r0.xxxx)).x);
            }
        }
        else {
        }
        if (LocalSpaceParticles == false) {

            uint4 fxo_tmp_ssa_s1 = (((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) * (32u).xxxx) + (4u).xxxx));
            uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
            r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
            if (asuint((r0.xxxx).x) != 0u) {
                return;
            }
            uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
            uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
            uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
            uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxxx));
            uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xyzx));
            uint4 fxo_tmp_ssa_s8 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
            uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)).x)).xxxx));
            uint4 fxo_tmp_ssa_s10 = asuint((float4(asuint(float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).wwww))));
            precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y)) * float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).yyyy);
            uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
            uint fxo_tmp_expr_s13 = asuint(fxo_tmp_ssa_s12).y;
            uint4 fxo_tmp_ssa_s14 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13)) : float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz));
            r0.x = fxo_tmp_ssa_s3.x;
            r0.yzw = fxo_tmp_ssa_s4.yzw;
            r1.xyz = fxo_tmp_ssa_s5.xyz;
            r1.w = fxo_tmp_ssa_s6.w;
            r2.xyz = fxo_tmp_ssa_s7.xyz;
            r2.w = fxo_tmp_ssa_s8.w;
            r3.x = fxo_tmp_ssa_s9.x;
            r3.y = fxo_tmp_ssa_s14.y;
            r3.z = ((r1.wwww & (1048575u).xxxx)).z;
            uint4 fxo_tmp_ssa_s15 = asuint((float4(r3.zzzz)));
            r3.z = fxo_tmp_ssa_s15.z;
            r3.w = (r1.wwww >> ((20u).xxxx & 31u)).w;
            uint4 fxo_tmp_ssa_s16 = asuint((float4(r3.wwww)));
            precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(r3.z, r3.z, r3.z, fxo_tmp_ssa_s16.w)) * float4(0.0f, 0.0f, 9.5367526e-05f, 0.00024420026f));
            uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
            uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s18).w;
            precise float4 fxo_tmp_precise_s20 = (asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)) * (100.0f).xxxx);
            uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
            uint fxo_tmp_expr_s22 = asuint(fxo_tmp_ssa_s18).z;
            uint fxo_tmp_expr_s23 = asuint(fxo_tmp_ssa_s21).w;
            precise float4 fxo_tmp_precise_s24 = ((-asfloat(uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22))) + asfloat(uint4(fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23)));
            uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
            r3.z = asuint(fxo_tmp_ssa_s18).z;
            r3.w = asuint(fxo_tmp_ssa_s21).w;
            r4.x = asuint(fxo_tmp_ssa_s25).x;
            if (asuint((asuint(float4(asfloat((g_useFieldAffectionTimeline) ? 0xffffffffu : 0u), g_fieldAffectionOverLifetime, 0.0f, 0.0f).xxxx)).x) != 0u) {
                r3.w = asuint(((1.0f / asfloat(r3.wwww)))).w;
                precise float4 fxo_tmp_precise_s274 = saturate((asfloat(r3.wwww) * asfloat(r3.zzzz)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                r3.z = fxo_tmp_ssa_s275.z;
                precise float4 fxo_tmp_precise_s276 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                r3.z = fxo_tmp_ssa_s277.z;
                precise float4 fxo_tmp_precise_s278 = mad(asfloat(r3.zzzz), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                r5.x = fxo_tmp_ssa_s279.x;
                r5.y = asuint(((0.5f).xxxx)).y;
                r5.z = asuint((float4(asfloat((g_useFieldAffectionTimeline) ? 0xffffffffu : 0u), g_fieldAffectionOverLifetime, 0.0f, 0.0f).yyyy)).z;
                r3.z = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yzxw)).z;
            }
            else {
                r3.z = asuint(((1.0f).xxxx)).z;
            }
            uint4 fxo_tmp_ssa_s153 = ((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.x = asuint(fxo_tmp_ssa_s153).x;
            r3.w = (r0.xxxx >> ((28u).xxxx & 31u)).w;
            r3.w = (asint((r3.wwww + (4u).xxxx))).w;
            r3.w = (r0.xxxx >> (r3.wwww & 31u)).w;
            uint4 fxo_tmp_expr_s214 = (asuint(r0.xxxx) ^ asuint(r3.wwww));
            r0.x = (uint4(fxo_tmp_expr_s214.x, fxo_tmp_expr_s214.x, fxo_tmp_expr_s214.x, fxo_tmp_expr_s214.x) * asuint((5.638329e-29f).xxxx)).x;
            r3.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
            r5.x = (asuint(r0.xxxx) ^ asuint(r3.wwww)).x;
            r0.x = (r5.xxxx >> ((9u).xxxx & 31u)).x;
            r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s156 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
            precise float4 fxo_tmp_expr_s29 = float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w);
            precise float4 fxo_tmp_precise_s30 = ((-fxo_tmp_expr_s29.xxxx) + fxo_tmp_expr_s29.yyyy);
            uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
            uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s157).x;
            uint fxo_tmp_expr_s215 = asuint(fxo_tmp_ssa_s31).w;
            precise float4 fxo_tmp_precise_s216 = (asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)) * asfloat(uint4(fxo_tmp_expr_s215, fxo_tmp_expr_s215, fxo_tmp_expr_s215, fxo_tmp_expr_s215)));
            uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
            uint fxo_tmp_expr_s218 = asuint(fxo_tmp_ssa_s217).x;
            precise float4 fxo_tmp_precise_s219 = (asfloat(uint4(fxo_tmp_expr_s218, fxo_tmp_expr_s218, fxo_tmp_expr_s218, fxo_tmp_expr_s218)) + float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).xxxx);
            uint4 fxo_tmp_ssa_s220 = asuint((fxo_tmp_precise_s219));
            uint fxo_tmp_expr_s221 = asuint(fxo_tmp_ssa_s220).x;
            precise float4 fxo_tmp_precise_s222 = (asfloat(uint4(fxo_tmp_expr_s221, fxo_tmp_expr_s221, fxo_tmp_expr_s221, fxo_tmp_expr_s221)) * asfloat(uint4(r3.z, r3.z, r3.z, r3.z)));
            uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
            uint4 fxo_tmp_ssa_s42 = asuint((asuint(float4(asfloat((g_sizeParametrization) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(uint4(r3.x, r3.x, r3.x, r3.x)) : (1.0f).xxxx));
            uint4 fxo_tmp_ssa_s43 = asuint((max(float4(g_fieldOffsetDest.x, g_fieldOffsetDest.y, g_fieldOffsetDest.z, g_fieldOffsetDest.w).wwww, (0.001f).xxxx)));
            uint4 fxo_tmp_ssa_s224 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.y)))));
            precise float4 fxo_tmp_precise_s225 = saturate((asfloat(uint4(fxo_tmp_ssa_s224.y, fxo_tmp_ssa_s224.y, fxo_tmp_ssa_s224.y, fxo_tmp_ssa_s224.y)) * asfloat(uint4(r4.x, r4.x, r4.x, r4.x))));
            uint4 fxo_tmp_ssa_s226 = asuint((fxo_tmp_precise_s225));
            precise float4 fxo_tmp_precise_s227 = ((-float4(g_fieldOffset.x, g_fieldOffset.y, g_fieldOffset.z, g_fieldOffset.w).xxyz) + float4(g_fieldOffsetDest.x, g_fieldOffsetDest.y, g_fieldOffsetDest.z, g_fieldOffsetDest.w).xxyz);
            uint4 fxo_tmp_ssa_s228 = asuint((fxo_tmp_precise_s227));
            precise float4 fxo_tmp_precise_s229 = (asfloat(uint4(fxo_tmp_ssa_s42.w, fxo_tmp_ssa_s42.w, fxo_tmp_ssa_s42.w, fxo_tmp_ssa_s42.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s226).x, asuint(fxo_tmp_ssa_s226).x, asuint(fxo_tmp_ssa_s226).x, asuint(fxo_tmp_ssa_s226).x)));
            uint4 fxo_tmp_ssa_s230 = asuint((fxo_tmp_precise_s229));
            precise float4 fxo_tmp_precise_s231 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s228).y, asuint(fxo_tmp_ssa_s228).y, asuint(fxo_tmp_ssa_s228).z, asuint(fxo_tmp_ssa_s228).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s230).z, asuint(fxo_tmp_ssa_s230).z, asuint(fxo_tmp_ssa_s230).z, asuint(fxo_tmp_ssa_s230).z)), float4(g_fieldOffset.x, g_fieldOffset.y, g_fieldOffset.z, g_fieldOffset.w).xxyz);
            uint4 fxo_tmp_ssa_s232 = asuint((fxo_tmp_precise_s231));
            precise float4 fxo_tmp_precise_s53 = ((-float4(g_fieldExtends.x, g_fieldExtends.y, g_fieldExtends.z, g_fieldExtends.w).xyzx) + float4(g_fieldExtendsMax.x, g_fieldExtendsMax.y, g_fieldExtendsMax.z, g_fieldExtendsMax.w).xyzx);
            uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
            precise float4 fxo_tmp_precise_s233 = (asfloat(uint4(asuint(fxo_tmp_ssa_s226).x, asuint(fxo_tmp_ssa_s226).x, asuint(fxo_tmp_ssa_s226).x, asuint(fxo_tmp_ssa_s226).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).z, asuint(fxo_tmp_ssa_s54).x)));
            uint4 fxo_tmp_ssa_s234 = asuint((fxo_tmp_precise_s233));
            precise float4 fxo_tmp_precise_s235 = (asfloat(uint4(asuint(fxo_tmp_ssa_s234).x, asuint(fxo_tmp_ssa_s234).y, asuint(fxo_tmp_ssa_s234).z, asuint(fxo_tmp_ssa_s234).x)) + float4(g_fieldExtends.x, g_fieldExtends.y, g_fieldExtends.z, g_fieldExtends.w).xyzx);
            uint4 fxo_tmp_ssa_s236 = asuint((fxo_tmp_precise_s235));
            precise float4 fxo_tmp_precise_s237 = (asfloat(uint4(fxo_tmp_ssa_s42.w, fxo_tmp_ssa_s42.w, fxo_tmp_ssa_s42.w, fxo_tmp_ssa_s42.w)) * (2.0f).xxxx);
            uint4 fxo_tmp_ssa_s238 = asuint((fxo_tmp_precise_s237));
            precise float4 fxo_tmp_precise_s239 = (asfloat(uint4(asuint(fxo_tmp_ssa_s238).w, asuint(fxo_tmp_ssa_s238).w, asuint(fxo_tmp_ssa_s238).w, asuint(fxo_tmp_ssa_s238).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s236).x, asuint(fxo_tmp_ssa_s236).y, asuint(fxo_tmp_ssa_s236).z, asuint(fxo_tmp_ssa_s236).x)));
            uint4 fxo_tmp_ssa_s240 = asuint((fxo_tmp_precise_s239));
            precise float4 fxo_tmp_precise_s241 = (asfloat(r1.xyzx) + (-asfloat(uint4(asuint(fxo_tmp_ssa_s232).y, asuint(fxo_tmp_ssa_s232).z, asuint(fxo_tmp_ssa_s232).w, asuint(fxo_tmp_ssa_s232).y))));
            uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
            precise float4 fxo_tmp_precise_s243 = (asfloat(uint4(asuint(fxo_tmp_ssa_s242).x, asuint(fxo_tmp_ssa_s242).y, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).x)) / asfloat(uint4(asuint(fxo_tmp_ssa_s240).x, asuint(fxo_tmp_ssa_s240).y, asuint(fxo_tmp_ssa_s240).z, asuint(fxo_tmp_ssa_s240).x)));
            uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
            uint4 fxo_tmp_expr_s245 = asuint(fxo_tmp_ssa_s244);
            uint4 fxo_tmp_expr_s246 = uint4(fxo_tmp_expr_s245.x, fxo_tmp_expr_s245.y, fxo_tmp_expr_s245.z, fxo_tmp_expr_s245.x);
            uint4 fxo_tmp_ssa_s247 = asuint((frac(abs(asfloat(uint4(asuint(fxo_tmp_ssa_s244).x, asuint(fxo_tmp_ssa_s244).y, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).x))))));
            float4 fxo_tmp_expr_s248 = asfloat(fxo_tmp_expr_s246);
            bool4 fxo_tmp_expr_s249 = (fxo_tmp_expr_s248 >= (-fxo_tmp_expr_s248));
            float4 fxo_tmp_expr_s250 = asfloat((fxo_tmp_expr_s249) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s251 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s250).x, asuint(fxo_tmp_expr_s250).y, asuint(fxo_tmp_expr_s250).z, asuint(fxo_tmp_expr_s250).x))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s247.x, fxo_tmp_ssa_s247.y, fxo_tmp_ssa_s247.z, fxo_tmp_ssa_s247.x)) : (-asfloat(uint4(fxo_tmp_ssa_s247.x, fxo_tmp_ssa_s247.y, fxo_tmp_ssa_s247.z, fxo_tmp_ssa_s247.x)))));
            precise float4 fxo_tmp_precise_s252 = (asfloat(uint4(asuint(fxo_tmp_ssa_s240).x, asuint(fxo_tmp_ssa_s240).y, asuint(fxo_tmp_ssa_s240).z, asuint(fxo_tmp_ssa_s240).x)) * asfloat(uint4(fxo_tmp_ssa_s251.x, fxo_tmp_ssa_s251.y, fxo_tmp_ssa_s251.z, fxo_tmp_ssa_s251.x)));
            uint4 fxo_tmp_ssa_s253 = asuint((fxo_tmp_precise_s252));
            float4 fxo_tmp_expr_s76 = float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w);
            bool4 fxo_tmp_expr_s77 = (float4(0.0f, 0.0f, 0.0f, 0.0f) != fxo_tmp_expr_s76.zzzz);
            float4 fxo_tmp_expr_s78 = asfloat((fxo_tmp_expr_s77) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s254 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s78).w, asuint(fxo_tmp_expr_s78).w, asuint(fxo_tmp_expr_s78).w, asuint(fxo_tmp_expr_s78).w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s253).x, asuint(fxo_tmp_ssa_s253).y, asuint(fxo_tmp_ssa_s253).z, asuint(fxo_tmp_ssa_s253).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s242).x, asuint(fxo_tmp_ssa_s242).y, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).x))));
            uint4 fxo_tmp_ssa_s255 = asuint(((1.0f / asfloat(uint4(asuint(fxo_tmp_ssa_s240).x, asuint(fxo_tmp_ssa_s240).y, asuint(fxo_tmp_ssa_s240).z, asuint(fxo_tmp_ssa_s240).x)))));
            precise float4 fxo_tmp_precise_s256 = mad(asfloat(uint4(fxo_tmp_ssa_s254.x, fxo_tmp_ssa_s254.y, fxo_tmp_ssa_s254.z, fxo_tmp_ssa_s254.x)), asfloat(uint4(fxo_tmp_ssa_s255.x, fxo_tmp_ssa_s255.y, fxo_tmp_ssa_s255.z, fxo_tmp_ssa_s255.x)), float4(0.5f, 0.5f, 0.5f, 0.0f));
            uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
            r0.x = asuint(fxo_tmp_ssa_s223).x;
            r3.w = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).zzzz)) ? 0xffffffffu : 0u)).w;
            r4.xyz = asuint(fxo_tmp_ssa_s257).xyz;
            r4.w = asuint(fxo_tmp_ssa_s232).w;
            r5.z = asuint(fxo_tmp_ssa_s230).z;
            r6.xyz = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s257).x, asuint(fxo_tmp_ssa_s257).y, asuint(fxo_tmp_ssa_s257).z, asuint(fxo_tmp_ssa_s257).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).xyz;
            r7.xyz = asuint(fxo_tmp_ssa_s253).xyz;
            r8.xyz = asuint(asfloat(((asfloat(fxo_tmp_expr_s246) >= (-asfloat(fxo_tmp_expr_s246)))) ? 0xffffffffu : 0u)).xyz;
        }
    }
    else {

        uint4 fxo_tmp_ssa_s145 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
        uint4 fxo_tmp_ssa_s146 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s145.x, fxo_tmp_ssa_s145.x, fxo_tmp_ssa_s145.x, fxo_tmp_ssa_s145.x)).x)).xxxx));
        r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s146.x, fxo_tmp_ssa_s146.x, fxo_tmp_ssa_s146.x, fxo_tmp_ssa_s146.x)))) ? 0xffffffffu : 0u)).x;
    }
    if (InjectWind == true) {
        if (LocalSpaceParticles == true) {
            g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r7.xyzx).x);
            g_particles.Store(asuint(r0.yyyy).x + 4u, asuint(r7.xyzx).y);
            g_particles.Store(asuint(r0.yyyy).x + 8u, asuint(r7.xyzx).z);
        }
        else {
            r3.w = ((r6.yyyy & r6.xxxx)).w;
            r3.w = ((r6.zzzz & r3.wwww)).w;
            r6.xyz = asuint(asfloat(((float4(1.0f, 1.0f, 1.0f, 0.0f) >= asfloat(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
            r4.w = ((r6.yyyy & r6.xxxx)).w;
            r4.w = ((r6.zzzz & r4.wwww)).w;
            r3.w = ((r3.wwww & r4.wwww)).w;
            uint4 fxo_tmp_ssa_s83 = asuint((g_vectorField.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw));
            r4.xyz = fxo_tmp_ssa_s83.xyz;
            r4.xyz = ((r3.wwww & r4.xyzx)).xyz;
            precise float4 fxo_tmp_precise_s84 = (asfloat(r3.yyyy) * asfloat(r4.xyzx));
            uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
            precise float4 fxo_tmp_precise_s258 = (asfloat(r0.xxxx) * asfloat(uint4(asuint(fxo_tmp_ssa_s85).x, asuint(fxo_tmp_ssa_s85).y, asuint(fxo_tmp_ssa_s85).z, asuint(fxo_tmp_ssa_s85).x)));
            uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
            precise float4 fxo_tmp_precise_s88 = ((-float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).wwww) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
            precise float4 fxo_tmp_precise_s260 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s259).x, asuint(fxo_tmp_ssa_s259).y, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s89).x, asuint(fxo_tmp_ssa_s89).x, asuint(fxo_tmp_ssa_s89).x, asuint(fxo_tmp_ssa_s89).x)), asfloat(r1.xyzx));
            uint4 fxo_tmp_ssa_s261 = asuint((fxo_tmp_precise_s260));
            precise float4 fxo_tmp_precise_s262 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s259).x, asuint(fxo_tmp_ssa_s259).y, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).x)), float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).wwww, asfloat(r2.xyzx));
            uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
            precise float4 fxo_tmp_precise_s264 = (asfloat(uint4(asuint(fxo_tmp_ssa_s261).x, asuint(fxo_tmp_ssa_s261).y, asuint(fxo_tmp_ssa_s261).z, asuint(fxo_tmp_ssa_s261).x)) + (-float4(g_worldCorner.x, g_worldCorner.y, g_worldCorner.z, g_worldCorner.w).xyzx));
            uint4 fxo_tmp_ssa_s265 = asuint((fxo_tmp_precise_s264));
            precise float4 fxo_tmp_precise_s266 = (asfloat(uint4(asuint(fxo_tmp_ssa_s265).x, asuint(fxo_tmp_ssa_s265).y, asuint(fxo_tmp_ssa_s265).z, asuint(fxo_tmp_ssa_s265).x)) + (-float4(g_worldCenter.x, g_worldCenter.y, g_worldCenter.z, g_worldCenter.w).xyzx));
            uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
            precise float4 fxo_tmp_precise_s268 = (asfloat(uint4(asuint(fxo_tmp_ssa_s267).x, asuint(fxo_tmp_ssa_s267).y, asuint(fxo_tmp_ssa_s267).z, asuint(fxo_tmp_ssa_s267).x)) * float4(g_worldBoundsInv.x, g_worldBoundsInv.y, g_worldBoundsInv.z, g_worldBoundsInv.w).xyzx);
            uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
            uint4 fxo_tmp_ssa_s109 = asuint((float4(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx))));
            precise float4 fxo_tmp_precise_s270 = (asfloat(uint4(asuint(fxo_tmp_ssa_s269).x, asuint(fxo_tmp_ssa_s269).y, asuint(fxo_tmp_ssa_s269).z, asuint(fxo_tmp_ssa_s269).x)) * asfloat(uint4(fxo_tmp_ssa_s109.x, fxo_tmp_ssa_s109.y, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.x)));
            uint4 fxo_tmp_ssa_s271 = asuint((fxo_tmp_precise_s270));
            uint4 fxo_tmp_ssa_s272 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s271).x, asuint(fxo_tmp_ssa_s271).y, asuint(fxo_tmp_ssa_s271).z, asuint(fxo_tmp_ssa_s271).x))))));
            r0.x = asuint(fxo_tmp_ssa_s89).x;
            r1.xyz = asuint(fxo_tmp_ssa_s261).xyz;
            r2.xyz = asuint(fxo_tmp_ssa_s263).xyz;
            r4.xyz = asuint(fxo_tmp_ssa_s85).xyz;
            r6.xyz = fxo_tmp_ssa_s272.xyz;
            r7.xyz = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s272.x, fxo_tmp_ssa_s272.y, fxo_tmp_ssa_s272.z, fxo_tmp_ssa_s272.x)) >= asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)).xyz;
            r0.x = ((r7.yyyy & r7.xxxx)).x;
            r0.x = ((r7.zzzz & r0.xxxx)).x;
            uint4 fxo_tmp_ssa_s273 = asuint((asfloat(((asint(r6.xyzx) < asint(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx)))) ? 0xffffffffu : 0u)));
            r7.xyz = fxo_tmp_ssa_s273.xyz;
            r3.w = ((r7.yyyy & r7.xxxx)).w;
            r3.w = ((r7.zzzz & r3.wwww)).w;
            r0.x = ((r0.xxxx & r3.wwww)).x;
            if (asuint((r0.xxxx).x) != 0u) {
                r5.y = (asint((r5.xxxx + (1u).xxxx))).y;
                r5.xy = (((r5.xyxx * uint4(1664525u, 1664525u, 0u, 0u)) + uint4(1013904223u, 1013904223u, 0u, 0u))).xy;
                r7.x = (((r5.yyyy * (1664525u).xxxx) + r5.xxxx)).x;
                r7.y = (((r7.xxxx * (1664525u).xxxx) + r5.yyyy)).y;
                r5.xy = (r7.xyxx >> (uint4(16u, 16u, 0u, 0u) & 31u)).xy;
                r5.xy = ((uint4)((asuint(r5.xyxx) ^ asuint(r7.xyxx)))).xy;
                r7.x = (((r5.yyyy * (1664525u).xxxx) + r5.xxxx)).x;
                r7.y = (((r7.xxxx * (1664525u).xxxx) + r5.yyyy)).y;
                r5.xy = (r7.xyxx >> (uint4(16u, 16u, 0u, 0u) & 31u)).xy;
                r5.xy = ((uint4)((asuint(r5.xyxx) ^ asuint(r7.xyxx)))).xy;
                r5.xy = (r5.xyxx >> (uint4(9u, 9u, 0u, 0u) & 31u)).xy;
                r5.xy = (asint((r5.xyxx + uint4(1065353216u, 1065353216u, 0u, 0u)))).xy;
                precise float4 fxo_tmp_precise_s280 = (asfloat(r5.xyxx) + float4(-1.0f, -1.0f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s281 = asuint((fxo_tmp_precise_s280));
                r5.xy = fxo_tmp_ssa_s281.xy;
                precise float4 fxo_tmp_expr_s282 = float4(g_forceMultiplier.x, g_forceMultiplier.y, g_forceMultiplier.z, g_forceMultiplier.w);
                precise float4 fxo_tmp_precise_s283 = ((-fxo_tmp_expr_s282.xxxz) + fxo_tmp_expr_s282.yyyw);
                uint4 fxo_tmp_ssa_s284 = asuint((fxo_tmp_precise_s283));
                r5.zw = fxo_tmp_ssa_s284.zw;
                precise float4 fxo_tmp_precise_s285 = (asfloat(r5.zwzz) * asfloat(r5.xyxx));
                uint4 fxo_tmp_ssa_s286 = asuint((fxo_tmp_precise_s285));
                r5.xy = fxo_tmp_ssa_s286.xy;
                precise float4 fxo_tmp_precise_s287 = (asfloat(r5.xyxx) + float4(g_forceMultiplier.x, g_forceMultiplier.y, g_forceMultiplier.z, g_forceMultiplier.w).xzxx);
                uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
                r5.xy = fxo_tmp_ssa_s288.xy;
                precise float4 fxo_tmp_precise_s289 = (asfloat(r3.yyyy) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
                r0.x = fxo_tmp_ssa_s290.x;
                precise float4 fxo_tmp_precise_s291 = (asfloat(r3.zzzz) * asfloat(r5.yyyy));
                uint4 fxo_tmp_ssa_s292 = asuint((fxo_tmp_precise_s291));
                r3.y = fxo_tmp_ssa_s292.y;
                precise float4 fxo_tmp_precise_s293 = (asfloat(r3.yyyy) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
                r3.yzw = fxo_tmp_ssa_s294.yzw;
                precise float4 fxo_tmp_precise_s295 = (asfloat(r0.xxxx) * asfloat(r2.xyzx));
                uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
                r4.xyz = fxo_tmp_ssa_s296.xyz;
                precise float4 fxo_tmp_precise_s297 = (asfloat(r3.yyzw) + asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
                r3.yzw = fxo_tmp_ssa_s298.yzw;
                precise float4 fxo_tmp_precise_s299 = (asfloat(r3.yyzw) * float4(0.0f, 4096.0f, 4096.0f, 4096.0f));
                uint4 fxo_tmp_ssa_s300 = asuint((fxo_tmp_precise_s299));
                r3.yzw = fxo_tmp_ssa_s300.yzw;
                r3.yzw = asuint((asfloat(int4(asfloat(r3.yyzw))))).yzw;
                InterlockedAdd(g_windInputXRW[asuint(r6.xyzx).xyz], asint(asuint(r3.yyyy)).x);
                InterlockedAdd(g_windInputYRW[asuint(r6.xyzx).xyz], asint(asuint(r3.zzzz)).x);
                InterlockedAdd(g_windInputZRW[asuint(r6.xyzx).xyz], asint(asuint(r3.wwww)).x);
            }
            g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r1.xyzx).x);
            g_particles.Store(asuint(r0.yyyy).x + 4u, asuint(r1.xyzx).y);
            g_particles.Store(asuint(r0.yyyy).x + 8u, asuint(r1.xyzx).z);
        }
        g_particles.Store(asuint(r0.zzzz).x + 0u, asuint(r1.wwww).x);
        if (LocalSpaceParticles == true) {
            g_particles.Store(asuint(r0.wwww).x + 0u, asuint(r1.xyzx).x);
            g_particles.Store(asuint(r0.wwww).x + 4u, asuint(r1.xyzx).y);
            g_particles.Store(asuint(r0.wwww).x + 8u, asuint(r1.xyzx).z);
        }
        else {
            g_particles.Store(asuint(r0.wwww).x + 0u, asuint(r2.xyzx).x);
            g_particles.Store(asuint(r0.wwww).x + 4u, asuint(r2.xyzx).y);
            g_particles.Store(asuint(r0.wwww).x + 8u, asuint(r2.xyzx).z);
        }
        g_particles.Store(asuint(r2.wwww).x + 0u, asuint(r3.xxxx).x);
    }
    else {
        if (asuint((r0.xxxx).x) != 0u) {
            return;
        }
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
        uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xyzx));
        uint4 fxo_tmp_ssa_s8 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)).x)).xxxx));
        uint4 fxo_tmp_ssa_s10 = asuint((float4(asuint(float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).wwww))));
        precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s10.y)) * float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).yyyy);
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
        uint fxo_tmp_expr_s13 = asuint(fxo_tmp_ssa_s12).y;
        uint4 fxo_tmp_ssa_s14 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13)) : float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz));
        r0.x = fxo_tmp_ssa_s3.x;
        r0.yzw = fxo_tmp_ssa_s4.yzw;
        r1.xyz = fxo_tmp_ssa_s5.xyz;
        r1.w = fxo_tmp_ssa_s6.w;
        r2.xyz = fxo_tmp_ssa_s7.xyz;
        r2.w = fxo_tmp_ssa_s8.w;
        r3.x = fxo_tmp_ssa_s9.x;
        r3.y = fxo_tmp_ssa_s14.y;
        r3.z = ((r1.wwww & (1048575u).xxxx)).z;
        uint4 fxo_tmp_ssa_s15 = asuint((float4(r3.zzzz)));
        precise float4 fxo_tmp_precise_s147 = (asfloat(uint4(fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.z)) * (9.5367526e-05f).xxxx);
        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
        r3.z = asuint(fxo_tmp_ssa_s148).z;
        r3.w = (r1.wwww >> ((20u).xxxx & 31u)).w;
        uint4 fxo_tmp_ssa_s16 = asuint((float4(r3.wwww)));
        precise float4 fxo_tmp_precise_s149 = (asfloat(uint4(fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s150 = asuint((fxo_tmp_precise_s149));
        precise float4 fxo_tmp_precise_s151 = mad(asfloat(uint4(fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w)), (0.024420027f).xxxx, (-asfloat(uint4(r3.z, r3.z, r3.z, r3.z))));
        uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
        r3.w = asuint(fxo_tmp_ssa_s152).w;
        r4.x = asuint(fxo_tmp_ssa_s150).x;
        if (asuint((asuint(float4(asfloat((g_useFieldAffectionTimeline) ? 0xffffffffu : 0u), g_fieldAffectionOverLifetime, 0.0f, 0.0f).xxxx)).x) != 0u) {
            r4.x = asuint(((1.0f / asfloat(r4.xxxx)))).x;
            precise float4 fxo_tmp_precise_s208 = saturate((asfloat(r3.zzzz) * asfloat(r4.xxxx)));
            uint4 fxo_tmp_ssa_s209 = asuint((fxo_tmp_precise_s208));
            r3.z = fxo_tmp_ssa_s209.z;
            precise float4 fxo_tmp_precise_s210 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
            r3.z = fxo_tmp_ssa_s211.z;
            precise float4 fxo_tmp_precise_s212 = mad(asfloat(r3.zzzz), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
            r4.x = fxo_tmp_ssa_s213.x;
            r4.y = asuint(((0.5f).xxxx)).y;
            r4.z = asuint((float4(asfloat((g_useFieldAffectionTimeline) ? 0xffffffffu : 0u), g_fieldAffectionOverLifetime, 0.0f, 0.0f).yyyy)).z;
            r3.z = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzxw)).z;
        }
        else {
            r3.z = asuint(((1.0f).xxxx)).z;
        }
        uint4 fxo_tmp_ssa_s153 = ((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx);
        r0.x = asuint(fxo_tmp_ssa_s153).x;
        r4.x = (r0.xxxx >> ((28u).xxxx & 31u)).x;
        r4.x = (asint((r4.xxxx + (4u).xxxx))).x;
        r4.x = (r0.xxxx >> (r4.xxxx & 31u)).x;
        uint4 fxo_tmp_expr_s154 = (asuint(r0.xxxx) ^ asuint(r4.xxxx));
        r0.x = (uint4(fxo_tmp_expr_s154.x, fxo_tmp_expr_s154.x, fxo_tmp_expr_s154.x, fxo_tmp_expr_s154.x) * asuint((5.638329e-29f).xxxx)).x;
        r4.x = (r0.xxxx >> ((22u).xxxx & 31u)).x;
        uint4 fxo_tmp_ssa_s155 = (asuint(r0.xxxx) ^ asuint(r4.xxxx));
        r0.x = fxo_tmp_ssa_s155.x;
        r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
        r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
        precise float4 fxo_tmp_precise_s156 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
        uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
        precise float4 fxo_tmp_expr_s29 = float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w);
        precise float4 fxo_tmp_precise_s30 = ((-fxo_tmp_expr_s29.xxxx) + fxo_tmp_expr_s29.yyyy);
        uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
        uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s157).x;
        uint fxo_tmp_expr_s159 = asuint(fxo_tmp_ssa_s31).x;
        precise float4 fxo_tmp_precise_s160 = mad(asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)), asfloat(uint4(fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159)), float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).xxxx);
        uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
        uint fxo_tmp_expr_s162 = asuint(fxo_tmp_ssa_s161).x;
        precise float4 fxo_tmp_precise_s163 = (asfloat(uint4(fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162)) * asfloat(r3.zzzz));
        uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
        uint4 fxo_tmp_ssa_s165 = asuint((asuint(float4(asfloat((g_sizeParametrization) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.xxxx) : (1.0f).xxxx));
        uint4 fxo_tmp_ssa_s43 = asuint((max(float4(g_fieldOffsetDest.x, g_fieldOffsetDest.y, g_fieldOffsetDest.z, g_fieldOffsetDest.w).wwww, (0.001f).xxxx)));
        uint4 fxo_tmp_ssa_s166 = asuint(((1.0f / asfloat(uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x)))));
        precise float4 fxo_tmp_precise_s167 = saturate((asfloat(uint4(r3.w, r3.w, r3.w, r3.w)) * asfloat(uint4(fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x, fxo_tmp_ssa_s166.x))));
        uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
        precise float4 fxo_tmp_precise_s47 = ((-float4(g_fieldOffset.x, g_fieldOffset.y, g_fieldOffset.z, g_fieldOffset.w).xyzx) + float4(g_fieldOffsetDest.x, g_fieldOffsetDest.y, g_fieldOffsetDest.z, g_fieldOffsetDest.w).xyzx);
        uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
        uint fxo_expr_6 = asuint(fxo_tmp_ssa_s168).w;
        precise float4 fxo_precise_431 = (asfloat(uint4(fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z, fxo_tmp_ssa_s165.z)) * asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)));
        uint4 fxo_ssa_431_0 = asuint((fxo_precise_431));
        uint fxo_expr_7 = asuint(fxo_ssa_431_0).w;
        precise float4 fxo_precise_438 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).z, asuint(fxo_tmp_ssa_s48).x)), asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)), float4(g_fieldOffset.x, g_fieldOffset.y, g_fieldOffset.z, g_fieldOffset.w).xyzx);
        uint4 fxo_ssa_438_0 = asuint((fxo_precise_438));
        precise float4 fxo_tmp_precise_s53 = ((-float4(g_fieldExtends.x, g_fieldExtends.y, g_fieldExtends.z, g_fieldExtends.w).xyzx) + float4(g_fieldExtendsMax.x, g_fieldExtendsMax.y, g_fieldExtendsMax.z, g_fieldExtendsMax.w).xyzx);
        uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
        uint fxo_expr_8 = asuint(fxo_tmp_ssa_s168).w;
        precise float4 fxo_precise_458 = mad(asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8)), asfloat(uint4(asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).z, asuint(fxo_tmp_ssa_s54).x)), float4(g_fieldExtends.x, g_fieldExtends.y, g_fieldExtends.z, g_fieldExtends.w).xyzx);
        uint4 fxo_ssa_458_0 = asuint((fxo_precise_458));
        uint fxo_tmp_expr_s177 = fxo_tmp_ssa_s165.z;
        uint4 fxo_tmp_expr_s178 = uint4(fxo_tmp_expr_s177, fxo_tmp_expr_s177, fxo_tmp_expr_s177, fxo_tmp_expr_s177);
        precise float4 fxo_tmp_precise_s179 = (asfloat(fxo_tmp_expr_s178) + asfloat(fxo_tmp_expr_s178));
        uint4 fxo_tmp_ssa_s180 = asuint((fxo_tmp_precise_s179));
        precise float4 fxo_precise_475 = (asfloat(uint4(asuint(fxo_tmp_ssa_s180).z, asuint(fxo_tmp_ssa_s180).z, asuint(fxo_tmp_ssa_s180).z, asuint(fxo_tmp_ssa_s180).z)) * asfloat(uint4(asuint(fxo_ssa_458_0).x, asuint(fxo_ssa_458_0).y, asuint(fxo_ssa_458_0).z, asuint(fxo_ssa_458_0).x)));
        uint4 fxo_ssa_475_0 = asuint((fxo_precise_475));
        precise float4 fxo_precise_482 = (asfloat(r1.xyzx) + (-asfloat(uint4(asuint(fxo_ssa_438_0).x, asuint(fxo_ssa_438_0).y, asuint(fxo_ssa_438_0).z, asuint(fxo_ssa_438_0).x))));
        uint4 fxo_ssa_482_0 = asuint((fxo_precise_482));
        precise float4 fxo_precise_490 = (asfloat(uint4(asuint(fxo_ssa_482_0).x, asuint(fxo_ssa_482_0).y, asuint(fxo_ssa_482_0).z, asuint(fxo_ssa_482_0).x)) / asfloat(uint4(asuint(fxo_ssa_475_0).x, asuint(fxo_ssa_475_0).y, asuint(fxo_ssa_475_0).z, asuint(fxo_ssa_475_0).x)));
        uint4 fxo_ssa_490_0 = asuint((fxo_precise_490));
        uint4 fxo_expr_11 = asuint(fxo_ssa_490_0);
        uint4 fxo_expr_12 = uint4(fxo_expr_11.x, fxo_expr_11.y, fxo_expr_11.z, fxo_expr_11.x);
        uint4 fxo_ssa_505_0 = asuint((frac(abs(asfloat(uint4(asuint(fxo_ssa_490_0).x, asuint(fxo_ssa_490_0).y, asuint(fxo_ssa_490_0).z, asuint(fxo_ssa_490_0).x))))));
        float4 fxo_expr_13 = asfloat(fxo_expr_12);
        bool4 fxo_expr_14 = (fxo_expr_13 >= (-fxo_expr_13));
        float4 fxo_expr_15 = asfloat((fxo_expr_14) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_511_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_15).x, asuint(fxo_expr_15).y, asuint(fxo_expr_15).z, asuint(fxo_expr_15).x))) != 0u ? asfloat(uint4(fxo_ssa_505_0.x, fxo_ssa_505_0.y, fxo_ssa_505_0.z, fxo_ssa_505_0.x)) : (-asfloat(uint4(fxo_ssa_505_0.x, fxo_ssa_505_0.y, fxo_ssa_505_0.z, fxo_ssa_505_0.x)))));
        precise float4 fxo_precise_521 = (asfloat(uint4(asuint(fxo_ssa_475_0).x, asuint(fxo_ssa_475_0).y, asuint(fxo_ssa_475_0).z, asuint(fxo_ssa_475_0).x)) * asfloat(uint4(fxo_ssa_511_0.x, fxo_ssa_511_0.y, fxo_ssa_511_0.z, fxo_ssa_511_0.x)));
        uint4 fxo_ssa_521_0 = asuint((fxo_precise_521));
        float4 fxo_tmp_expr_s76 = float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w);
        bool4 fxo_tmp_expr_s77 = (float4(0.0f, 0.0f, 0.0f, 0.0f) != fxo_tmp_expr_s76.zzzz);
        float4 fxo_tmp_expr_s78 = asfloat((fxo_tmp_expr_s77) ? 0xffffffffu : 0u);
        uint4 fxo_ssa_539_0 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s78).z, asuint(fxo_tmp_expr_s78).z, asuint(fxo_tmp_expr_s78).z, asuint(fxo_tmp_expr_s78).z))) != 0u ? asfloat(uint4(asuint(fxo_ssa_521_0).x, asuint(fxo_ssa_521_0).y, asuint(fxo_ssa_521_0).z, asuint(fxo_ssa_521_0).x)) : asfloat(uint4(asuint(fxo_ssa_482_0).x, asuint(fxo_ssa_482_0).y, asuint(fxo_ssa_482_0).z, asuint(fxo_ssa_482_0).x))));
        uint4 fxo_ssa_548_0 = asuint(((1.0f / asfloat(uint4(asuint(fxo_ssa_475_0).x, asuint(fxo_ssa_475_0).y, asuint(fxo_ssa_475_0).z, asuint(fxo_ssa_475_0).x)))));
        precise float4 fxo_precise_553 = mad(asfloat(uint4(fxo_ssa_539_0.x, fxo_ssa_539_0.y, fxo_ssa_539_0.z, fxo_ssa_539_0.x)), asfloat(uint4(fxo_ssa_548_0.x, fxo_ssa_548_0.y, fxo_ssa_548_0.z, fxo_ssa_548_0.x)), float4(0.5f, 0.5f, 0.5f, 0.0f));
        uint4 fxo_ssa_553_0 = asuint((fxo_precise_553));
        r0.x = asuint(fxo_tmp_ssa_s164).x;
        r3.z = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).zzzz)) ? 0xffffffffu : 0u)).z;
        r3.w = asuint(fxo_tmp_ssa_s168).w;
        r4.xyz = asuint(fxo_ssa_553_0).xyz;
        r4.w = asuint(fxo_ssa_431_0).w;
        r5.xyz = asuint(asfloat(((asfloat(uint4(asuint(fxo_ssa_553_0).x, asuint(fxo_ssa_553_0).y, asuint(fxo_ssa_553_0).z, asuint(fxo_ssa_553_0).x)) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).xyz;
        r6.xyz = asuint(fxo_ssa_521_0).xyz;
        r7.xyz = asuint(asfloat(((asfloat(fxo_expr_12) >= (-asfloat(fxo_expr_12)))) ? 0xffffffffu : 0u)).xyz;
        r3.z = ((r5.yyyy & r5.xxxx)).z;
        r3.z = ((r5.zzzz & r3.zzzz)).z;
        r5.xyz = asuint(asfloat(((float4(1.0f, 1.0f, 1.0f, 0.0f) >= asfloat(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
        r3.w = ((r5.yyyy & r5.xxxx)).w;
        r3.w = ((r5.zzzz & r3.wwww)).w;
        r3.z = ((r3.wwww & r3.zzzz)).z;
        uint4 fxo_tmp_ssa_s83 = asuint((g_vectorField.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw));
        r4.xyz = fxo_tmp_ssa_s83.xyz;
        r4.xyz = ((r3.zzzz & r4.xyzx)).xyz;
        precise float4 fxo_tmp_precise_s200 = (asfloat(r3.yyyy) * asfloat(r4.xxyz));
        uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
        precise float4 fxo_tmp_precise_s202 = (asfloat(r0.xxxx) * asfloat(uint4(asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).y, asuint(fxo_tmp_ssa_s201).z, asuint(fxo_tmp_ssa_s201).w)));
        uint4 fxo_tmp_ssa_s203 = asuint((fxo_tmp_precise_s202));
        precise float4 fxo_tmp_precise_s88 = ((-float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).wwww) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        precise float4 fxo_tmp_precise_s204 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s203).y, asuint(fxo_tmp_ssa_s203).z, asuint(fxo_tmp_ssa_s203).w, asuint(fxo_tmp_ssa_s203).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s89).x, asuint(fxo_tmp_ssa_s89).x, asuint(fxo_tmp_ssa_s89).x, asuint(fxo_tmp_ssa_s89).x)), asfloat(r1.xyzx));
        uint4 fxo_tmp_ssa_s205 = asuint((fxo_tmp_precise_s204));
        precise float4 fxo_tmp_precise_s206 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s203).y, asuint(fxo_tmp_ssa_s203).z, asuint(fxo_tmp_ssa_s203).w, asuint(fxo_tmp_ssa_s203).y)), float4(g_fieldParams.x, g_fieldParams.y, g_fieldParams.z, g_fieldParams.w).wwww, asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
        g_particles.Store(asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x + 0u, asuint(uint4(asuint(fxo_tmp_ssa_s205).x, asuint(fxo_tmp_ssa_s205).y, asuint(fxo_tmp_ssa_s205).z, asuint(fxo_tmp_ssa_s205).x)).x);
        g_particles.Store(asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x + 4u, asuint(uint4(asuint(fxo_tmp_ssa_s205).x, asuint(fxo_tmp_ssa_s205).y, asuint(fxo_tmp_ssa_s205).z, asuint(fxo_tmp_ssa_s205).x)).y);
        g_particles.Store(asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x + 8u, asuint(uint4(asuint(fxo_tmp_ssa_s205).x, asuint(fxo_tmp_ssa_s205).y, asuint(fxo_tmp_ssa_s205).z, asuint(fxo_tmp_ssa_s205).x)).z);
        g_particles.Store(asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x + 0u, asuint(uint4(r1.w, r1.w, r1.w, r1.w)).x);
        g_particles.Store(asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x + 0u, asuint(uint4(asuint(fxo_tmp_ssa_s207).x, asuint(fxo_tmp_ssa_s207).y, asuint(fxo_tmp_ssa_s207).z, asuint(fxo_tmp_ssa_s207).x)).x);
        g_particles.Store(asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x + 4u, asuint(uint4(asuint(fxo_tmp_ssa_s207).x, asuint(fxo_tmp_ssa_s207).y, asuint(fxo_tmp_ssa_s207).z, asuint(fxo_tmp_ssa_s207).x)).y);
        g_particles.Store(asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x + 8u, asuint(uint4(asuint(fxo_tmp_ssa_s207).x, asuint(fxo_tmp_ssa_s207).y, asuint(fxo_tmp_ssa_s207).z, asuint(fxo_tmp_ssa_s207).x)).z);
        g_particles.Store(asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x + 0u, asuint(uint4(r3.x, r3.x, r3.x, r3.x)).x);
        r0.x = asuint(fxo_tmp_ssa_s89).x;
        r1.xyz = asuint(fxo_tmp_ssa_s205).xyz;
        r2.xyz = asuint(fxo_tmp_ssa_s207).xyz;
        r3.yzw = asuint(fxo_tmp_ssa_s203).yzw;
    }
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 71; int externalAttributes = 16; int dispatchOrderAttribute = 16; >
{
    pass Pass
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
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry0(g_injectWind, g_localSpaceParticles);
    }
}

